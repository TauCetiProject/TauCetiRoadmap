#!/usr/bin/env python3
"""Regression tests for `gen_goals.py`, run on throwaway repository trees.

    python3 .github/scripts/test_gen_goals.py
"""

from __future__ import annotations

import pathlib
import re
import shutil
import subprocess
import sys
import tempfile
import unittest

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import gen_goals as gg

ITEM = re.compile(r"^- \[(?P<mark>[ x~])\] `(?P<slug>[^`]+)` — (?P<desc>[^()]*) \((?P<clauses>[^()]*)\)$")
COMPARISON = "Comparison with the standard theory"

SUPPLIERS = {
    "Alpha": "# Roadmap: alpha\n\n## Layer 1: base\n\n### 1.1 First\n\n### 1.2 Base\n\n*Needs:* 1.1.\n\n"
             "## Layer 9: elsewhere\n\n### 9.1 Never needed\n",
    "Gamma": "# Roadmap: gamma\n\n### 2.1 Cited only in the excluded layer\n",
    "Zeta": "# Roadmap: zeta\n\n### 1.1 Needed only by the comparison\n",
}
# a layer stated in one piece whose only child is a comparison layer
ROUTE = f"""# Roadmap: route

## Layer 1: the route

A construction stated in one piece.

*Needs:* Alpha §1.2.

### Layer 2: {COMPARISON}

#### 2.1 The standard objects

*Needs:* Layer 1; Zeta §1.1.

#### Dependencies

Gamma §2.1.
"""
LATTICES_OLD = "# Roadmap: lattices with forms\n\n## Layer 1: lattices with forms\n\n### 1.1 Lattices with a form\n\n" \
               "### 1.2 The dual lattice\n\n*Needs:* 1.1; Alpha §1.1.\n"
LATTICES_NEW = "# Roadmap: integral quadratic forms\n\n## Layer 1: finite quadratic forms\n\n" \
               "### 1.1 Finite quadratic forms\n\n### 1.2 Signature mod 8\n\n*Needs:* 1.1; Alpha §1.2.\n"


def goal(*roots: tuple[str, list[str] | None], exclude=(), description="A goal.") -> str:
    out = [f'description = "{description}"']
    if exclude:
        out.append("exclude = [" + ", ".join(f'{{ roadmap = "{r}", layer = "{lay}" }}' for r, lay in exclude) + "]")
    for roadmap, sections in roots:
        out += ["", "[[root]]", f'roadmap = "{roadmap}"']
        if sections is not None:
            out.append("sections = [" + ", ".join(f'"{s}"' for s in sections) + "]")
    return "\n".join(out) + "\n"


class GenGoalsTest(unittest.TestCase):
    def setUp(self) -> None:
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.base = pathlib.Path(tmp.name)

    def tree(self, name: str, active: dict[str, str], completed: dict[str, str] = None,
             goals: dict[str, str] = None, metadata: dict[str, str] = None) -> pathlib.Path:
        root = self.base / name
        for top, roadmaps in (("TauCetiRoadmap", active), ("Completed", completed or {})):
            for rel, text in roadmaps.items():
                d = root / top / rel
                d.mkdir(parents=True, exist_ok=True)
                (d / "README.md").write_text(text, encoding="utf-8")
        for rel, text in (metadata or {}).items():
            (root / rel / "metadata.toml").write_text(text, encoding="utf-8")
        (root / "goals").mkdir()
        for stem, text in (goals or {}).items():
            (root / "goals" / f"{stem}.toml").write_text(text, encoding="utf-8")
        return root

    @staticmethod
    def items(text: str) -> dict[str, dict]:
        out, area = {}, None
        for line in text.splitlines():
            if line.startswith("## "):
                area = line[3:]
            elif line.startswith("- ["):
                m = ITEM.match(line)
                assert m, line
                clauses = dict(c.split(": ", 1) for c in m.group("clauses").split("; "))
                needs = [] if clauses["needs"] == "none" else clauses["needs"].split(", ")
                out[m.group("slug")] = {"area": area, "mark": m.group("mark"), "needs": needs, "clauses": clauses,
                                        "desc": m.group("desc")}
        return out

    def generate(self, root: pathlib.Path, stem: str) -> str:
        tree = gg.GoalTree(root)
        return gg.GoalFile(tree, root / "goals" / f"{stem}.toml").text()

    def error(self, root: pathlib.Path, stem: str) -> str:
        with self.assertRaises(gg.GoalError) as cm:
            self.generate(root, stem)
        return str(cm.exception)

    def test_several_roots_and_section_selection(self) -> None:
        client = "# Roadmap: client\n\n## Layer 1: uses\n\n### 1.1 One\n\n*Needs:* Alpha §1.2.\n\n### 1.2 Two\n\n" \
                 "### 1.3 Three\n\n*Needs:* 1.2; Zeta §1.1.\n"
        root = self.tree("roots", {**SUPPLIERS, "Client": client}, goals={
            "Pick": goal(("Client", ["1.1", "1.3"]), ("Gamma", None))})
        text = self.generate(root, "Pick")
        self.assertNotIn("<!--", text)
        self.assertIn("not yet a work list", text)
        items = self.items(text)
        self.assertEqual({s: i["needs"] for s, i in items.items()}, {
            "Alpha.1.1": [], "Alpha.1.2": ["Alpha.1.1"], "Zeta.1.1": [],
            "Client.1.1": ["Alpha.1.2"], "Client.1.2": [], "Client.1.3": ["Zeta.1.1", "Client.1.2"],
            "Gamma.2.1": []})
        # the root areas come last, in the order of the goal file
        self.assertEqual(list(dict.fromkeys(i["area"] for i in items.values())), ["Alpha", "Zeta", "Client", "Gamma"])
        self.assertEqual(items["Alpha.1.2"]["clauses"].get("serves"), "Client")
        # a layer by its id
        (root / "goals" / "Layer.toml").write_text(goal(("Alpha", ["Layer 1"])), encoding="utf-8")
        self.assertEqual(sorted(self.items(self.generate(root, "Layer"))), ["Alpha.1.1", "Alpha.1.2"])

    def test_lettered_layer_roots(self) -> None:
        # a lettered layer, which no unit carries, stands for its sections, active or archived
        beta = "# Roadmap: beta\n\n## Layer A: first\n\n### A.1 One\n\n### A.2 Two\n\n*Needs:* A.1.\n\n" \
               "## Layer B: second\n\n### B.1 Three\n\n*Needs:* A.2.\n\n## Layer C: empty\n\nProse only.\n"
        goals = {"One": goal(("Beta", ["Layer A"])), "Two": goal(("Beta", ["Layer A", "LayerB"])),
                 "Empty": goal(("Beta", ["Layer C"]))}
        for completed in (False, True):
            root = self.tree(f"lettered{completed}", {} if completed else {"Beta": beta},
                             {"Beta": beta} if completed else {}, goals)
            one = self.items(self.generate(root, "One"))
            self.assertEqual({s: (i["mark"], i["needs"]) for s, i in one.items()},
                             {"Beta.A.1": ("x", []), "Beta.A.2": ("x", [])} if completed else
                             {"Beta.A.1": (" ", []), "Beta.A.2": (" ", ["Beta.A.1"])})
            self.assertEqual(sorted(self.items(self.generate(root, "Two"))), ["Beta.A.1", "Beta.A.2", "Beta.B.1"])
            self.assertIn("layer 'Layer C' holds no section", self.error(root, "Empty"))

    def test_goal_files_that_do_not_resolve(self) -> None:
        cases = {
            "Owner": ('owner = "o"\n' + goal(("Alpha", None)), "unknown key owner"),
            "Extra": ('weight = 3\n' + goal(("Alpha", None)), "unknown key weight"),
            "RootKey": (goal(("Alpha", None)) + 'weight = 3\n', "a `[[root]]` has a string `roadmap`"),
            "NoRoot": ('description = "d"\n', "at least one `[[root]]`"),
            "EmptySections": (goal(("Alpha", [])), "must be a non-empty list"),
            "Unknown": (goal(("Omega", None)), "'Omega' names no roadmap"),
            "Section": (goal(("Alpha", ["7.7"])), "defines no section or layer '7.7'"),
            "Layer": (goal(("Alpha", None), exclude=[("Alpha", "4")]), "has no heading `Layer 4`"),
            "BadExclude": ('description = "d"\nexclude = ["Alpha"]\n[[root]]\nroadmap = "Alpha"\n',
                           "`exclude` must be a list"),
        }
        root = self.tree("bad", SUPPLIERS, goals={k: v for k, (v, _) in cases.items()})
        for stem, (_, message) in cases.items():
            self.assertIn(message, self.error(root, stem), stem)
            self.assertTrue(self.error(root, stem).startswith(f"goals/{stem}.toml"), stem)

    def test_archived_roadmaps(self) -> None:
        # Lattices is archived and a new roadmap takes its directory name; the archived one has an explicit id
        goals = {"Old": goal(("LatticesWithForms", None)), "New": goal(("TauCetiRoadmap/Lattices", None)),
                 "Bare": goal(("Lattices", ["1.1"]))}
        root = self.tree("archived", {**SUPPLIERS, "Lattices": LATTICES_NEW}, {"Lattices": LATTICES_OLD}, goals,
                         {"Completed/Lattices": 'topic = "math.NT"\nid = "LatticesWithForms"\n'})
        old = self.items(self.generate(root, "Old"))
        self.assertEqual(old, {
            "LatticesWithForms.1.1": {"area": "Completed/Lattices", "mark": "x", "needs": [],
                                      "clauses": {"archived": "Completed/Lattices", "needs": "none"},
                                      "desc": "§1.1 Lattices with a form"},
            "LatticesWithForms.1.2": {"area": "Completed/Lattices", "mark": "x", "needs": [],
                                      "clauses": {"archived": "Completed/Lattices", "needs": "none"},
                                      "desc": "§1.2 The dual lattice"}})
        self.assertIn("ambiguous", self.error(root, "Bare"))
        # the active namesake's items are what they are without the archive
        alone = self.tree("alone", {**SUPPLIERS, "Lattices": LATTICES_NEW}, goals={"New": goal(("Lattices", None))})
        self.assertEqual(self.items(self.generate(root, "New")), self.items(self.generate(alone, "New")))
        self.assertEqual(self.items(self.generate(alone, "New"))["Lattices.1.2"]["needs"],
                         ["Alpha.1.2", "Lattices.1.1"])
        # an id survives the move: a goal rooted at a roadmap still resolves once it is archived, done
        moved = self.tree("moved", SUPPLIERS, {"Lattices": LATTICES_OLD}, {"Old": goal(("Lattices", ["1.2"]))})
        self.assertEqual({s: i["mark"] for s, i in self.items(self.generate(moved, "Old")).items()},
                         {"Lattices.1.2": "x"})

    def test_archived_dependency(self) -> None:
        # Alpha's §1.1 needs Beta's §1.1; once Beta is archived, Beta.1.1 stays in the goal, done, and is in
        # the stated graph, but no `needs:` names it; an umbrella's reading is unchanged
        alpha = "# Roadmap: alpha\n\n### 1.1 First\n\n*Needs:* Beta §1.1.\n"
        beta = "# Roadmap: beta\n\n### 1.1 Base\n\n### 1.2 Other\n"
        goals = {"G": goal(("Alpha", ["1.1"]))}
        before = self.tree("before", {"Alpha": alpha, "Beta": beta}, goals=goals)
        self.assertEqual({s: (i["mark"], i["needs"]) for s, i in self.items(self.generate(before, "G")).items()},
                         {"Beta.1.1": (" ", []), "Alpha.1.1": (" ", ["Beta.1.1"])})
        after = self.tree("after", {"Alpha": alpha}, {"Beta": beta}, goals)
        items = self.items(self.generate(after, "G"))
        self.assertEqual({s: (i["area"], i["mark"], i["needs"]) for s, i in items.items()},
                         {"Beta.1.1": ("Completed/Beta", "x", []), "Alpha.1.1": ("Alpha", " ", [])})
        self.assertEqual(items["Beta.1.1"]["clauses"]["archived"], "Completed/Beta")
        tree = gg.GoalTree(after)
        graph = gg.stated_graph(tree)
        by_slug = {s: u for u, s in graph.slug.items()}
        self.assertEqual(graph.stated_edges[by_slug["Alpha.1.1"]], [by_slug["Beta.1.1"]])
        self.assertEqual(graph.edges[by_slug["Alpha.1.1"]], [])
        (after / "umbrellas").mkdir()
        (after / "umbrellas" / "U.toml").write_text('root = "Alpha"\n', encoding="utf-8")
        for t in (tree, gg.gu.Tree(after)):
            umbrella = gg.gu.Goal(t, after / "umbrellas" / "U.toml", {"root": "Alpha"})
            self.assertEqual(sorted(umbrella.slug.values()), ["Alpha.1.1"])

    def test_archived_range(self) -> None:
        # a range keeps its interior member once its roadmap is archived: §1.2 stays in the goal, done
        alpha = "# Roadmap: alpha\n\n### 1.1 First\n\n*Needs:* Beta §§1.1–1.3.\n"
        beta = "# Roadmap: beta\n\n### 1.1 Base\n\n### 1.2 Middle\n\n### 1.3 Top\n\n### 1.4 Other\n"
        goals = {"G": goal(("Alpha", ["1.1"]))}
        before = self.tree("before", {"Alpha": alpha, "Beta": beta}, goals=goals)
        self.assertEqual({s: (i["mark"], i["needs"]) for s, i in self.items(self.generate(before, "G")).items()},
                         {"Beta.1.1": (" ", []), "Beta.1.2": (" ", []), "Beta.1.3": (" ", []),
                          "Alpha.1.1": (" ", ["Beta.1.1", "Beta.1.2", "Beta.1.3"])})
        after = self.tree("after", {"Alpha": alpha}, {"Beta": beta}, goals)
        self.assertEqual({s: (i["area"], i["mark"], i["needs"]) for s, i in self.items(self.generate(after, "G")).items()},
                         {"Beta.1.1": ("Completed/Beta", "x", []), "Beta.1.2": ("Completed/Beta", "x", []),
                          "Beta.1.3": ("Completed/Beta", "x", []), "Alpha.1.1": ("Alpha", " ", [])})
        graph = gg.stated_graph(gg.GoalTree(after))
        by_slug = {s: u for u, s in graph.slug.items()}
        self.assertEqual(graph.stated_edges[by_slug["Alpha.1.1"]],
                         [by_slug["Beta.1.1"], by_slug["Beta.1.2"], by_slug["Beta.1.3"]])
        self.assertEqual(graph.edges[by_slug["Alpha.1.1"]], [])

    def test_exclusion_through_two_goals(self) -> None:
        # FamClient.1.1 needs FamRoute Layer 1, whose only child, Layer 2, is a comparison layer. In both goals
        # the child is outside and the layer's own construction is the layer's item, which needs Alpha §1.2. The
        # second goal excludes another layer too and asks for §2.1 itself: §2.1 comes back with its own
        # prerequisites (Zeta §1.1; not Gamma §2.1, which only its layer's Dependencies cite, nor Layer 1,
        # which holds it), and nothing else changes.
        client = "# Roadmap: client\n\n### 1.1 Needs the route\n\n*Needs:* FamRoute Layer 1.\n"
        root = self.tree("exclusion", {**SUPPLIERS, "Fam/FamRoute": ROUTE, "Fam/FamClient": client}, goals={
            "Plain": goal(("FamClient", None), exclude=[("FamRoute", "2")]),
            "Comparing": goal(("FamClient", None), ("FamRoute", ["2.1"]),
                              exclude=[("FamRoute", "2"), ("Alpha", "9")]),
        })
        chain = {"Alpha.1.1": [], "Alpha.1.2": ["Alpha.1.1"], "FamRoute.Layer1": ["Alpha.1.2"],
                 "FamClient.1.1": ["FamRoute.Layer1"]}
        plain = {s: i["needs"] for s, i in self.items(self.generate(root, "Plain")).items()}
        self.assertEqual(plain, chain)
        comparing = {s: i["needs"] for s, i in self.items(self.generate(root, "Comparing")).items()}
        self.assertEqual(comparing, {**chain, "FamRoute.2.1": ["Zeta.1.1"], "Zeta.1.1": []})

    def test_membership_before_cycles(self) -> None:
        # Alpha2.1.1 needs Beta2.1.1 and Beta2.1.1 needs Alpha2.1.1; the cycle is broken by setting aside the
        # need of the earlier unit, Alpha2's, on Beta2's. Beta2's section, and Gamma's, which only it needs, are
        # reached only through that need, and stay in the goal.
        root = self.tree("cycle", {
            "Client": "# Roadmap: c\n\n### 1.1 C\n\n*Needs:* Alpha2 §1.1.\n",
            "Alpha2": "# Roadmap: a\n\n### 1.1 A\n\n*Needs:* Beta2 §1.1.\n",
            "Beta2": "# Roadmap: b\n\n### 1.1 B\n\n*Needs:* Alpha2 §1.1; Gamma §2.1.\n",
            **SUPPLIERS}, goals={"Cycle": goal(("Client", ["1.1"]))})
        text = self.generate(root, "Cycle")
        self.assertEqual({s: i["needs"] for s, i in self.items(text).items()},
                         {"Alpha2.1.1": [], "Beta2.1.1": ["Alpha2.1.1", "Gamma.2.1"], "Gamma.2.1": [],
                          "Client.1.1": ["Alpha2.1.1"]})
        self.assertIn("> Set aside to order the work: `Alpha2.1.1` needs `Beta2.1.1`.", text)

    def test_members_cut_from_the_stated_graph(self) -> None:
        client = "# Roadmap: client\n\n### 1.1 Needs the route\n\n*Needs:* FamRoute Layer 1.\n"
        root = self.tree("graph", {**SUPPLIERS, "Fam/FamRoute": ROUTE, "Fam/FamClient": client,
                                   "Alpha2": "# Roadmap: a\n\n### 1.1 A\n\n*Needs:* Beta2 §1.1.\n",
                                   "Beta2": "# Roadmap: b\n\n### 1.1 B\n\n*Needs:* Alpha2 §1.1.\n"})
        tree = gg.GoalTree(root)
        rm = tree.roadmaps
        for roots, exclude in ((("FamClient", None),), [(rm["FamRoute"], "2")]), \
                              ((("Alpha2", ["1.1"]), ("Gamma", None)), []):
            roots = [(rm[n], s) for n, s in roots]
            closure = gg.Closure(tree, roots, exclude)
            graph = gg.stated_graph(tree, exclude)
            self.assertEqual({(u.roadmap.name, u.line) for u in gg.members(graph, closure.root_units)},
                             {(u.roadmap.name, u.line) for u in closure.units})

    def test_state_is_kept(self) -> None:
        root = self.tree("state", SUPPLIERS, goals={"Keep": goal(("Alpha", ["1.2"]))})
        text = self.generate(root, "Keep")
        (root / "goals" / "Keep-items.md").write_text(
            text.replace("- [ ] `Alpha.1.1` — §1.1 First (", "- [x] `Alpha.1.1` — §1.1 First (partial: #17; "),
            encoding="utf-8")
        items = self.items(self.generate(root, "Keep"))
        self.assertEqual((items["Alpha.1.1"]["mark"], items["Alpha.1.1"]["clauses"].get("partial")), ("x", "#17"))

    def test_state_is_kept_through_archival(self) -> None:
        # once Alpha is archived its item is done and keeps the clauses the file recorded for it
        root = self.tree("archival", {"Alpha": "# Roadmap: alpha\n\n### 1.1 Target\n"},
                         goals={"Keep": goal(("Alpha", None))})
        text = self.generate(root, "Keep").replace("(needs: none)", "(note: checked proof; partial: #17; needs: none)")
        (root / "goals" / "Keep-items.md").write_text(text, encoding="utf-8")
        (root / "Completed").mkdir()
        shutil.move(root / "TauCetiRoadmap" / "Alpha", root / "Completed" / "Alpha")
        self.assertIn("- [x] `Alpha.1.1` — §1.1 Target (archived: Completed/Alpha; note: checked proof; "
                      "partial: #17; needs: none)", self.generate(root, "Keep"))

    def test_command(self) -> None:
        root = self.tree("command", SUPPLIERS, goals={"Small": goal(("Alpha", ["1.2"]))})
        scripts = root / ".github" / "scripts"
        scripts.mkdir(parents=True)
        for name in ("gen_goals.py", "gen_umbrella.py", "roadmap_ids.py"):
            shutil.copy(HERE / name, scripts)

        def run(*args):
            r = subprocess.run([sys.executable, "-B", str(scripts / "gen_goals.py"), *args],
                               capture_output=True, text=True)
            return r.returncode, r.stdout + r.stderr

        code, output = run()
        self.assertEqual(code, 1, output)
        self.assertIn("goals/Small-items.md: missing", output)
        code, output = run("--fix")
        self.assertEqual(code, 0, output)
        code, output = run()
        self.assertEqual(code, 0, output)
        self.assertIn("Goals in sync: Small (2 items).", output)
        (root / "goals" / "Gone-items.md").write_text("# stale\n", encoding="utf-8")
        (root / "goals" / "Broken.toml").write_text(goal(("Omega", None)), encoding="utf-8")
        code, output = run()
        self.assertEqual(code, 1, output)
        self.assertIn("goals/Broken.toml: 'Omega' names no roadmap", output)
        self.assertIn("goals/Gone-items.md: no goal file generates it", output)

    def test_items_of_a_file_anywhere(self) -> None:
        root = self.tree("anywhere", SUPPLIERS)
        scripts = root / ".github" / "scripts"
        scripts.mkdir(parents=True)
        for name in ("gen_goals.py", "gen_umbrella.py", "roadmap_ids.py"):
            shutil.copy(HERE / name, scripts)
        elsewhere = self.base / "elsewhere"
        elsewhere.mkdir()
        (elsewhere / "Small.toml").write_text(goal(("Alpha", ["1.2"])), encoding="utf-8")

        def items(path):
            return subprocess.run([sys.executable, "-B", str(scripts / "gen_goals.py"), "--items", str(path)],
                                  capture_output=True, text=True)

        r = items(elsewhere / "Small.toml")
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertEqual(r.stdout, gg.GoalFile(gg.GoalTree(root), elsewhere / "Small.toml").text())
        self.assertEqual(sorted(self.items(r.stdout)), ["Alpha.1.1", "Alpha.1.2"])
        self.assertEqual(sorted(p.name for p in elsewhere.iterdir()), ["Small.toml"])
        self.assertEqual(list((root / "goals").iterdir()), [])
        (elsewhere / "Broken.toml").write_text(goal(("Omega", None)), encoding="utf-8")
        r = items(elsewhere / "Broken.toml")
        self.assertEqual((r.returncode, r.stdout), (1, ""))
        self.assertIn("'Omega' names no roadmap", r.stderr)

    def test_readme_example(self) -> None:
        # the example of goals/README.md resolves in this checkout; what it generates is not compared
        readme = (gg.ROOT / gg.GOAL_DIR / "README.md").read_text(encoding="utf-8")
        block = re.search(r"^## An example\n.*?^```toml\n(.*?)^```$", readme, re.M | re.S)
        self.assertIsNotNone(block)
        path = self.base / "Example.toml"
        path.write_text(block.group(1), encoding="utf-8")
        g = gg.GoalFile(gg.GoalTree(gg.ROOT), path)
        self.assertTrue(g.closure.root_units)
        self.assertEqual(g.closure.unread, [])

    def test_this_repository(self) -> None:
        tree = gg.GoalTree(gg.ROOT)
        for path in gg.goal_paths(gg.ROOT):
            g = gg.GoalFile(tree, path)
            self.assertNotIn("<!--", g.text(), path.name)


if __name__ == "__main__":
    unittest.main()
