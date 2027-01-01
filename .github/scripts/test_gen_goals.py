#!/usr/bin/env python3
"""Regression tests for `gen_goals.py`, run on throwaway repository trees.

    python3 .github/scripts/test_gen_goals.py
"""

from __future__ import annotations

import hashlib
import json
import os
import pathlib
import re
import shutil
import subprocess
import sys
import tempfile
import unittest
from unittest import mock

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


FINGERPRINTED = """# Roadmap: fingerprints

## Conventions

Rings are commutative.

## Layer 1: units

Units first.

### 1.1 The ring

A ring.

### 1.2 Units

A unit of the ring.

### Dependencies

None.

## Layer 2: norms

### 2.1 Norms

`unit_eq` holds.

### 2.2 Norms of units

Norms.

### Dependencies

Layer 1 throughout.
"""
SUGGESTED = """import Mathlib

/-! The targets. A docstring that says theorem fake : False := sorry. -/

namespace Fp

/-- Every unit is itself. -/
theorem unit_eq {R : Type} [CommRing R] (u : R) : u = u := rfl

def norm (x : ℕ) (k : ℕ := 2) : ℕ := x ^ k

structure Wrapped (R : Type) where
  val : R

lemma Unit.self_eq : True := trivial

theorem _root_.TopLevel.tail : True := trivial

instance : Inhabited (Wrapped ℕ) := ⟨⟨0⟩⟩

end Fp
"""


def markers(text: str) -> list[str]:
    """The format each target-list marker of `text` names, found by the worker's rule: anywhere in the text, with
    any white space inside."""
    return re.findall(r"<!--\s*tauceti-targets:v([^\s>]+)\s*-->", text)


def worker_read(text: str, version: int = 1) -> tuple[dict[str, tuple[str, list[str], list[str]]], list[str]]:
    """A target list read by the rules of a worker for format `version`: slug -> (area, needs, other clauses) of the
    items it loads, and what makes it refuse the file. The worker looks for its marker anywhere in the text
    (`markers`); one for format 1 looks for no other, and one for format 2 refuses markers of two formats. Areas
    are `## <name>` headings with a name of `[A-Za-z0-9_-]`; the items under any other heading are not loaded. An
    item is `- [ ] `slug` — text (clause; ...)`, the clauses being the last parenthesis of the line, with exactly
    one `needs:` clause, `none` or slugs of the file."""
    problems, items, area, started = [], {}, None, False
    if str(version) not in markers(text):
        problems.append("no target-list marker")
    elif version > 1 and len(set(markers(text))) > 1:
        problems.append("markers of several formats")
    for n, line in enumerate(text.splitlines(), 1):
        heading = re.match(r"^##\s+(.*?)\s*$", line)
        if heading:
            started = True
            area = heading.group(1) if re.fullmatch(r"[A-Za-z0-9_-]+", heading.group(1)) else None
            continue
        if not started or area is None or not re.match(r"\s*-\s*\[", line):
            continue
        m = re.match(r"^\s*-\s*\[([ xX~])\]\s*`([^`]+)`\s*[—–-]\s+(.*?)\s*$", line)
        group = re.search(r"\(([^()]*)\)\s*$", m.group(3)) if m else None
        if group is None:
            problems.append(f"line {n}: not an item with clauses")
            continue
        slug = m.group(2)
        if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._-]*", slug) or ".." in slug or slug.endswith((".", ".lock")):
            problems.append(f"line {n}: invalid slug {slug}")
        clauses = [c.strip() for c in group.group(1).split(";") if c.strip()]
        needs = [c.partition(":")[2].strip() for c in clauses if c.partition(":")[0].strip().lower() == "needs"]
        if len(needs) != 1 or not needs[0]:
            problems.append(f"line {n}: needs one `needs:` clause")
            continue
        listed = [] if needs[0].lower() == "none" else [x.strip().strip("`") for x in needs[0].split(",")]
        if slug in items:
            problems.append(f"line {n}: duplicate slug {slug}")
        items[slug] = (area, listed, [c for c in clauses if c.partition(":")[0].strip().lower() != "needs"])
    for slug, (_a, needs, _c) in items.items():
        problems += [f"{slug} needs {x}, which the file does not load" for x in needs if x not in items]
    left = {s: set(i[1]) & set(items) for s, i in items.items()}
    while left:
        ready = [s for s, n in left.items() if not n]
        if not ready:
            problems.append("a dependency cycle: " + ", ".join(sorted(left)))
            break
        for s in ready:
            del left[s]
        for n in left.values():
            n.difference_update(ready)
    return items, problems


def fp_from_material(data: dict) -> str:
    """`fp` recomputed from a `--material` object alone, by the recipe of goals/README.md, after checking
    each piece against the SHA-256 its `parts` entry gives."""
    ctx = data["context"]
    layer = ctx["layer_introduction"] + ("\n\n" + ctx["dependencies"] if ctx["dependencies"] else "")
    pieces = [("rule", str(data["fp_rule"])), ("opening", ctx["opening"]), ("layer", layer), ("text", data["text"])]
    pieces += [(f"lean {d['name']}", d["signature"]) for d in data["lean"]]
    assert [p["label"] for p in data["parts"]] == [label for label, _t in pieces], data["parts"]
    for part, (_label, text) in zip(data["parts"], pieces):
        assert part["sha256"] == hashlib.sha256(text.encode("utf-8")).hexdigest(), part
    return hashlib.sha256("\n\x1e\n".join(t for _l, t in pieces).encode("utf-8")).hexdigest()


def goal(*roots: tuple[str, list[str] | None], exclude=(), description="A goal.",
         assignable: bool | None = None) -> str:
    out = [f'description = "{description}"']
    if assignable is not None:
        out.append(f"assignable = {str(assignable).lower()}")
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
                                        "desc": m.group("desc"), "fp": clauses.pop("fp", None)}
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
        self.assertNotIn("tauceti-targets", text)
        self.assertIn("\n<!-- fingerprint-rule: 1 -->\n", text)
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

    def test_a_root_at_a_line_that_names_no_id(self) -> None:
        # `**(iii) ...**` and the item `1.` under a heading that is a word name no id of their own: a list names such a
        # line by a citation that reaches it, so a root alone gives the item no key, and the goal does not resolve
        # (it stopped the generator with a ValueError)
        alpha = ("# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n**(iii) First.** Prove first.\n\n"
                 "### Remarks\n\n1. Prove the bound.\n\n2. Prove the converse.\n")
        beta = "# Roadmap: beta\n\n### 1.1 Base\n\n*Needs:* Alpha §Remarks.1, Alpha §iii.\n"
        root = self.tree("unnamed", {"Alpha": alpha, "Beta": beta}, goals={
            "Lettered": goal(("Alpha", ["iii"])), "Numbered": goal(("Alpha", ["1.1", "1"])),
            "Cited": goal(("Alpha", ["1", "iii"]), ("Beta", None))})
        for stem, line in (("Lettered", 7), ("Numbered", 11)):
            self.assertEqual(self.error(root, stem), f"goals/{stem}.toml: TauCetiRoadmap/Alpha/README.md:{line} names no "
                             "id of its own and no citation the goal reads names it, so its list has no key for it: "
                             "reach it through a section that cites it, or give the line a label of its own")
        # a citation among the goal's items names it
        self.assertEqual(sorted(self.items(self.generate(root, "Cited"))), ["Alpha.Remarks.1", "Alpha.iii", "Beta.1.1"])
        # the check reports the goal, and writes the other lists
        code, output = self.command(root)()
        self.assertEqual(code, 1, output)
        self.assertIn("goals/Numbered.toml: TauCetiRoadmap/Alpha/README.md:11 names no id of its own", output)

    def test_archived_roadmaps(self) -> None:
        # Lattices is archived and a new roadmap takes its directory name; the archived one has an explicit id
        goals = {"Old": goal(("LatticesWithForms", None)), "New": goal(("TauCetiRoadmap/Lattices", None)),
                 "Bare": goal(("Lattices", ["1.1"]))}
        root = self.tree("archived", {**SUPPLIERS, "Lattices": LATTICES_NEW}, {"Lattices": LATTICES_OLD}, goals,
                         {"Completed/Lattices": 'topic = "math.NT"\nid = "LatticesWithForms"\n'})
        old = self.items(self.generate(root, "Old"))
        for i in old.values():
            self.assertRegex(i.pop("fp"), r"^[0-9a-f]{12}$")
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
        # with the child in the goal the layer is still the item of its own text, beside the child's section
        (root / "goals" / "Whole.toml").write_text(goal(("FamClient", None)), encoding="utf-8")
        whole = {s: i["needs"] for s, i in self.items(self.generate(root, "Whole")).items()}
        self.assertEqual(whole, {**chain, "FamClient.1.1": ["FamRoute.Layer1", "FamRoute.2.1"],
                                 "FamRoute.2.1": ["Zeta.1.1"], "Zeta.1.1": []})

    def test_membership_before_cycles(self) -> None:
        # Alpha2.1.1 needs Beta2.1.1 and Beta2.1.1 needs Alpha2.1.1. Without an exception the cycle is reported,
        # with its edges; `goals/cycle-exceptions.toml` sets Alpha2's need of Beta2 aside. Beta2's section, and
        # Gamma's, which only it needs, are reached only through that need, and stay in the goal.
        root = self.tree("cycle", {
            "Client": "# Roadmap: c\n\n### 1.1 C\n\n*Needs:* Alpha2 §1.1.\n",
            "Alpha2": "# Roadmap: a\n\n### 1.1 A\n\n*Needs:* Beta2 §1.1.\n",
            "Beta2": "# Roadmap: b\n\n### 1.1 B\n\n*Needs:* Alpha2 §1.1; Gamma §2.1.\n",
            **SUPPLIERS}, goals={"Cycle": goal(("Client", ["1.1"]))})
        tree = gg.GoalTree(root)
        bare = gg.GoalFile(tree, root / "goals" / "Cycle.toml").closure
        self.assertEqual([[bare.slug[u] for u in c] for c in bare.uncovered], [["Alpha2.1.1", "Beta2.1.1", "Alpha2.1.1"]])
        (root / "goals" / gg.EXCEPTIONS).write_text(gg.exceptions_text([("Alpha2.1.1", "Beta2.1.1")]), encoding="utf-8")
        g = gg.GoalFile(gg.GoalTree(root), root / "goals" / "Cycle.toml", gg.load_exceptions(root))
        text = g.text()
        self.assertEqual(g.closure.uncovered, [])
        self.assertEqual({s: i["needs"] for s, i in self.items(text).items()},
                         {"Alpha2.1.1": [], "Beta2.1.1": ["Alpha2.1.1", "Gamma.2.1"], "Gamma.2.1": [],
                          "Client.1.1": ["Alpha2.1.1"]})
        self.assertIn("> Set aside to order the work: `Alpha2.1.1` needs `Beta2.1.1`.", text)
        self.assertNotIn(gg.EXCEPTIONS, [p.name for p in gg.goal_paths(root)])

    def test_scoped_dependencies(self) -> None:
        # Layer 2 of a roadmap shaped as RestrictedPowerSeries: a sentence about §§2.1–2.3, one about §2.4 (whose
        # second clause, naming no section, is about §2.4 too) and one about every section. §2.2 needs Layers 0–1
        # and Alpha §1.2, never §3.2 or §3.3; §2.4 needs §3.2, §3.3 and Alpha §1.2. A clause naming the layer's
        # sections in two lists holds them, and its other references stay needs.
        series = """# Roadmap: series

## Layer 0: coefficients

### 0.1 Coefficients

## Layer 1: norms

### 1.1 Norms

## Layer 2: evaluation

### 2.1 Evaluation

### 2.2 Substitution

### 2.3 Derivatives

### 2.4 Principles

### Dependencies

§§2.1–2.3 use Layers 0–1. The bound in §2.4 uses §3.2; the maximum principle uses §3.3. Mathlib
substitution; Alpha §1.2 for the topology.

## Layer 3: units

### 3.2 Units

### 3.3 Integral structure

## Layer 4: ordered

### 4.1 First

### 4.2 Second

### Dependencies

§4.2 uses §4.1 and Alpha §1.1.
"""
        root = self.tree("scoped", {**SUPPLIERS, "Series": series}, goals={
            "Scoped": goal(("Series", ["2.2", "2.4", "4.1", "4.2"]))})
        items = self.items(self.generate(root, "Scoped"))
        self.assertEqual(items["Series.2.2"]["needs"], ["Alpha.1.2", "Series.0.1", "Series.1.1"])
        self.assertEqual(items["Series.2.4"]["needs"], ["Alpha.1.2", "Series.3.2", "Series.3.3"])
        self.assertEqual((items["Series.2.2"]["mark"], items["Series.2.4"]["mark"]), (" ", " "))
        held = "Dependencies line 39 names sections of the layer in more than one place"
        for slug in ("Series.4.1", "Series.4.2"):
            self.assertEqual((items[slug]["mark"], items[slug]["clauses"].get("held"), items[slug]["needs"]),
                             ("~", held, ["Alpha.1.1"]), slug)

    def test_scoped_dependencies_with_colon_ids(self) -> None:
        # a clause names its sections by their whole ids, colon suffix and all: each takes only its own supplier
        work = "# Roadmap: work\n\n## Layer 2: work\n\n### 2.1:alpha First\n\n### 2.2:beta Second\n\n" \
               "### Dependencies\n\n§2.1:alpha uses Alpha §1.1. §2.2:beta uses Zeta §1.1.\n"
        root = self.tree("colon", {**SUPPLIERS, "Work": work}, goals={"Colon": goal(("Work", None))})
        items = self.items(self.generate(root, "Colon"))
        self.assertEqual({s: (i["mark"], i["needs"]) for s, i in items.items() if s.startswith("Work.")},
                         {"Work.2.1-alpha": (" ", ["Alpha.1.1"]), "Work.2.2-beta": (" ", ["Zeta.1.1"])})

    def test_a_cited_section_id_is_no_local_scope(self) -> None:
        # the ids of a citation, resolved or not, never say which sections of the layer a clause is about
        work = "# Roadmap: work\n\n## Layer 1: work\n\n### 1.1 First\n\n### 1.2 Second\n\n### Dependencies\n\n{}\n"
        missing = "unresolved reference Missing §1.1"
        for n, (text, first, second) in enumerate((
                ("TauCetiRoadmap.Missing §1.1.", (missing, []), (missing, [])),
                ("MissingRoadmap §1.1.", ("unresolved reference MissingRoadmap §1.1", []),
                 ("unresolved reference MissingRoadmap §1.1", [])),
                ("TauCetiRoadmap.Missing §§1.1, 1.2.", (missing + ", unresolved reference Missing §1.2", []),
                 (missing + ", unresolved reference Missing §1.2", [])),
                ("TauCetiRoadmap.Missing §1.1; Alpha §1.2.", (missing, ["Alpha.1.2"]), (missing, ["Alpha.1.2"])),
                ("Alpha §1.1.", (None, ["Alpha.1.1"]), (None, ["Alpha.1.1"])),
                ("§1.1 uses TauCetiRoadmap.Missing §1.2.", ("unresolved reference Missing §1.2", []), (None, [])))):
            with self.subTest(text=text):
                root = self.tree(f"cited{n}", {**SUPPLIERS, "Work": work.format(text)},
                                 goals={"Cited": goal(("Work", None))})
                items = self.items(self.generate(root, "Cited"))
                self.assertEqual([(items[s]["clauses"].get("held"), items[s]["needs"]) for s in ("Work.1.1", "Work.1.2")],
                                 [first, second])

    def test_route_choice(self) -> None:
        # A needs B or C, B needs A, C is done: A is held for the choice, which creates no need, so no cycle is
        # reported; B needs A. A recorded `[x]` outranks the hold; once the README chooses, the hold goes.
        route = "# Roadmap: route\n\n### 1.1 A\n\n*Needs:* 1.2 or 1.3; Alpha §1.1.\n\n### 1.2 B\n\n" \
                "*Needs:* 1.1.\n\n### 1.3 C\n"
        root = self.tree("route", {**SUPPLIERS, "Route": route}, goals={"Choice": goal(("Route", ["1.1", "1.2"]))})
        g = gg.GoalFile(gg.GoalTree(root), root / "goals" / "Choice.toml")
        self.assertEqual(g.closure.uncovered, [])
        text = g.text()
        items = self.items(text)
        self.assertEqual((items["Route.1.1"]["mark"], items["Route.1.1"]["clauses"].get("held"),
                          items["Route.1.1"]["needs"]), ("~", "route choice Route §1.2 or Route §1.3", ["Alpha.1.1"]))
        self.assertEqual(items["Route.1.2"]["needs"], ["Route.1.1"])
        self.assertNotIn("Route.1.3", items)
        items_path = root / "goals" / "Choice-items.md"
        items_path.write_text(text, encoding="utf-8")
        self.assertEqual(self.items(self.generate(root, "Choice"))["Route.1.1"]["mark"], "~")
        items_path.write_text(text.replace("- [~] `Route.1.1`", "- [x] `Route.1.1`"), encoding="utf-8")
        done = self.items(self.generate(root, "Choice"))["Route.1.1"]
        self.assertEqual((done["mark"], "held" in done["clauses"]), ("x", False))
        items_path.write_text(text, encoding="utf-8")
        (root / "TauCetiRoadmap" / "Route" / "README.md").write_text(route.replace("1.2 or 1.3", "1.3"),
                                                                     encoding="utf-8")
        chosen = self.items(self.generate(root, "Choice"))["Route.1.1"]
        self.assertEqual((chosen["mark"], "held" in chosen["clauses"], chosen["needs"]),
                         (" ", False, ["Alpha.1.1", "Route.1.3"]))

    def test_unresolved_reference_holds(self) -> None:
        # Alpha's §1.1 needs Beta §9.9, which Beta does not define: the item is held, with the reference and
        # where it is written; a citation of an archived roadmap and library material are no such reference,
        # and a recorded `[x]` outranks the hold
        alpha = ("# Roadmap: alpha\n\n### 1.1 First\n\n*Needs:* Beta §9.9.\n\n### 1.2 Second\n\n"
                 "*Needs:* Mathlib `Finset.sum_comm`; Old §1.1.\n\n## Layer 2: more\n\n### 2.1 Third\n\n"
                 "### Dependencies\n\n§2.1 uses Beta §7.7.\n")
        beta = "# Roadmap: beta\n\n### 1.1 Base\n"
        old = "# Roadmap: old\n\n### 1.1 Done\n"
        root = self.tree("unresolved", {"Alpha": alpha, "Beta": beta}, {"Old": old},
                         goals={"G": goal(("Alpha", None))})
        g = gg.GoalFile(gg.GoalTree(root), root / "goals" / "G.toml")
        text = g.text()
        items = self.items(text)
        self.assertEqual({s: (i["mark"], i["clauses"].get("held"), i["needs"]) for s, i in items.items()}, {
            "Old.1.1": ("x", None, []),
            "Alpha.1.1": ("~", "unresolved reference Beta §9.9", []),
            "Alpha.1.2": (" ", None, []),
            "Alpha.2.1": ("~", "unresolved reference Beta §7.7", [])})
        diagnostics = gg.diagnostics_text(g.tree, [g])
        self.assertIn("- `Alpha.1.1` (TauCetiRoadmap/Alpha/README.md:3): unresolved reference Beta §9.9. Goals: G.",
                      diagnostics)
        self.assertIn("- TauCetiRoadmap/Alpha/README.md:5: Beta §9.9: ", diagnostics)
        items_path = root / "goals" / "G-items.md"
        items_path.write_text(text.replace("- [~] `Alpha.1.1`", "- [x] `Alpha.1.1`"), encoding="utf-8")
        done = self.items(self.generate(root, "G"))["Alpha.1.1"]
        self.assertEqual((done["mark"], "held" in done["clauses"]), ("x", False))

    def test_recorded_hold_outlives_a_generated_one(self) -> None:
        # Alpha §1.1 is recorded `[~]`, §1.2 is not: a reference that resolves to nothing holds both, and once
        # it is corrected §1.1 is still `[~]` with what was recorded for it, while §1.2's hold clears
        alpha = "# Roadmap: alpha\n\n### 1.1 First\n\n*Needs:* Beta §1.1.\n\n### 1.2 Second\n\n*Needs:* Beta §1.1.\n"
        root = self.tree("recorded", {"Alpha": alpha, "Beta": "# Roadmap: beta\n\n### 1.1 Base\n"},
                         goals={"G": goal(("Alpha", None))})
        items_path, readme = root / "goals" / "G-items.md", root / "TauCetiRoadmap" / "Alpha" / "README.md"
        items_path.write_text(self.generate(root, "G").replace("- [ ] `Alpha.1.1` — §1.1 First (",
                                                               "- [~] `Alpha.1.1` — §1.1 First (partial: #17; "),
                              encoding="utf-8")
        for text, held in ((alpha.replace("Beta §1.1", "Beta §9.9"), "unresolved reference Beta §9.9"), (alpha, None)):
            readme.write_text(text, encoding="utf-8")
            items_path.write_text(self.generate(root, "G"), encoding="utf-8")
            items = self.items(items_path.read_text(encoding="utf-8"))
            self.assertEqual((items["Alpha.1.1"]["mark"], items["Alpha.1.1"]["clauses"].get("partial"),
                              items["Alpha.1.1"]["clauses"].get("held")), ("~", "#17", None), held)
            self.assertEqual((items["Alpha.1.2"]["mark"], items["Alpha.1.2"]["clauses"].get("held")),
                             ("~" if held else " ", held))

    def test_missing_roadmap_holds(self) -> None:
        # a CamelCase name cited as a roadmap's, with a sign and an id, that no roadmap has holds the item;
        # a source (an author, a bibliography key, a name before a locator), library material and a Lean
        # name in code font are not read as roadmaps
        alpha = ("# Roadmap: alpha\n\n### 1.1 First\n\n*Needs:* MissingRoadmap §1.1.\n\n### 1.2 Second\n\n"
                 "*Needs:* Kato §12.10; Mathlib `Finset.sum_comm`; Tau Ceti `Foo.bar`; BrionFlags §1.3; "
                 "KnutsonBottSamelson §4, p. 4.\n\n"
                 "### 2.1 Third\n\n*Needs:* Beta §1.1.\n\n## References\n\n- **[BrionFlags]** M. Brion, Flag varieties.\n")
        beta = "# Roadmap: beta\n\n### 1.1 Base\n"
        root = self.tree("missing", {"Alpha": alpha, "Beta": beta}, goals={"G": goal(("Alpha", None))})
        held = {s: (i["mark"], i["clauses"].get("held"), i["needs"]) for s, i in self.items(self.generate(root, "G")).items()}
        self.assertEqual(held, {"Beta.1.1": (" ", None, []),
                                "Alpha.1.1": ("~", "unresolved reference MissingRoadmap §1.1", []),
                                "Alpha.1.2": (" ", None, []), "Alpha.2.1": (" ", None, ["Beta.1.1"])})
        g = gg.GoalFile(gg.GoalTree(root), root / "goals" / "G.toml")
        self.assertIn("MissingRoadmap §1.1: no roadmap has that name", gg.diagnostics_text(g.tree, [g]))
        text = "*Needs:* `ToroidalSpace` §2.1; McGerty2006 §2; TauCetiRoadmap.OtherMissing Layer 3."
        self.assertEqual(gg.gu.unknown_names(text, [(0, len(text))], set()), {"OtherMissing"})
        # a supplier deleted: a name another commit had (`gone`) is read as a roadmap's and holds its citer
        shutil.rmtree(root / "TauCetiRoadmap" / "Beta")
        (root / "goals" / "G-items.md").unlink(missing_ok=True)
        g = gg.GoalFile(gg.GoalTree(root, gone={"Beta", "Alpha"}), root / "goals" / "G.toml")
        self.assertEqual(self.items(g.text())["Alpha.2.1"]["clauses"].get("held"), "unresolved reference Beta §1.1")

    def test_ambiguous_slug_holds(self) -> None:
        # a slug two units of the README define holds its citer, which an assignable goal does not offer as open
        alpha = ("# Roadmap: alpha\n\n### 1.1 Consumer\n\n*Needs:* *same-target*.\n\n"
                 "### 1.2 First (*same-target*)\n\n*Needs:* none.\n\n### 1.3 Second (*same-target*)\n\n*Needs:* none.\n")
        root = self.tree("ambiguous-slug", {"Alpha": alpha}, goals={"G": goal(("Alpha", ["1.1"]), assignable=True)})
        item = self.items(self.generate(root, "G"))["Alpha.1.1"]
        self.assertEqual((item["mark"], item["clauses"].get("held"), item["needs"]),
                         ("~", "unresolved reference Alpha *same-target*", []))

    def test_links_to_own_sections(self) -> None:
        # a link to a heading of the README whose text starts with the id is a need, wherever an id with its sign
        # would be one and past any name before it, whatever follows the id in the text; under a cue or in an aside it
        # is none, nor is one to another file or whose text is no id; a disagreement of text and anchor holds. A
        # heading that is no section stands for the section it is in, which the text may also name by its layer
        cases = [
            ("[§1.1](#11-first-gl₂)", ["1.1"], None),
            ("[1.1](#11-first-gl), [1.2 The *second*, with `code`](#12-second)", ["1.1", "1.2"], None),
            ("[§1.1 A title\nover a line break](#11-first-gl₂).", ["1.1"], None),
            ("[Section 1.2](#12-second) and [Layer 2](#layer-2-two)", ["1.2", "2.1", "2.2"], None),
            ("Layers [1](#layer-1-one) and [2](#layer-2-two)", ["1.1", "1.2", "1.3", "2.1", "2.2"], None),
            ("([§1.1](#11-first-gl₂)), [2.2](#second)", ["1.1", "2.2"], None),
            ("[§1.1–§1.3](#11-first-gl₂)", ["1.1", "1.2", "1.3"], None),
            ("[1.3.2 An item of 1.3](#13-second)", ["1.3.2"], None),
            ("[§1.2](#12-second-1)", ["1.2"], None),                         # an anchor no heading has: the id
            ("[§1.3](#13-second); [1.2](#12-second), 1.1.", ["1.1", "1.2", "1.3"], None),
            ("Mathlib groups and [§1.1](#11-first-gl₂); Beta §1.1, [§1.2](#12-second)", ["Beta", "1.1", "1.2"], None),
            ("no [§1.1](#11-first-gl₂) input; independently of [1.2](#12-second); [1.3](#13-second) is not needed",
             [], None),
            ("[1.1](#11-first-gl₂); used by [§1.2](#12-second) and [§1.3](#13-second)", ["1.1"], None),
            ("[§1.2](#12-second) consumes it; 1.1 (compare [§1.3](#13-second))", ["1.1"], None),
            ("[1.1](#11-first-gl₂), whose [§1.2 Uses not used by](#12-second) and 1.3", ["1.1", "1.2", "1.3"], None),
            ("[§1.1](../Beta/README.md#11-base); [1.2](https://example.org/#12-second)", [], None),
            ("[Second](#12-second); [2 lemmas](#12-second); [2 lemmas](#key-lemma); ![1.1](#11-first-gl₂)", [], None),
            ("[§1.1(i)](#11-first-gl₂) only; [§1.2](#12-second)", ["1.1", "1.2"], None),
            ("[§1.1's bound](#11-first-gl₂), [§1.2’s](#12-second) and [1.3/slug](#13-second)", ["1.1", "1.2", "1.3"], None),
            ("[§1.1-bound](#11-first-gl₂); [(§1.2)](#12-second); [layer 2](#layer-2-two)", ["1.1", "1.2", "2.1", "2.2"],
             None),
            ("[§1.1_a](#11-first-gl₂)", [], "unresolved reference Alpha §1.1_a"),
            ("[§2.1, the key lemma](#key-lemma)", ["2.1"], None),
            ("[Layer 2/key-lemma](#key-lemma), [§2.2](#second-facts)", ["2.1", "2.2"], None),
            ("[Layer 2](#key-lemma)", ["2.1", "2.2"], None),
            ("[§2.2](#key-lemma); 1.1", ["1.1"], "unresolved reference Alpha §2.2"),
            ("[Layer 1, the key lemma](#key-lemma)", [], "unresolved reference Alpha Layer 1"),
            ("[§1.2](#conventions)", [], "unresolved reference Alpha §1.2"),
            ("`[§1.1](#11-first-gl₂)`", [], None),
            ("[§1.1](#11-first-gl₂) or [§1.2](#12-second)", [], "route choice Alpha §1.1 or Alpha §1.2"),
            ("[§1.3](#12-second); 1.1", ["1.1"], "unresolved reference Alpha §1.3"),
            ("[1.9 Second](#12-second)", [], "unresolved reference Alpha §1.9"),
            ("[§1.9](#19-gone)", [], "unresolved reference Alpha §1.9"),
        ]
        rest = ("## Conventions\n\nText.\n\n## Layer 1: One\n\n### 1.1 First, `GL₂`\n\n*Needs:* none.\n\n"
                "### 1.2 Second\n\n*Needs:* none.\n\n### 1.3 Second\n\n*Needs:* none.\n\n1. A.\n2. B.\n\n"
                "## Layer 2: Two\n\n### 2.1 Third\n\n*Needs:* none.\n\n#### Key lemma\n\nText.\n\n"
                "### 2.2 Fourth\n\n*Needs:* none.\n\n#### Second facts\n\nText.\n\n## Layer 3: Three\n\n")
        uses = "".join(f"### 3.{i} Consumer\n\n*Needs:* {line}\n\n" for i, (line, *_r) in enumerate(cases, 1))
        root = self.tree("own-links", {"Alpha": "# Roadmap: alpha\n\n" + rest + uses,
                                       "Beta": "# Roadmap: beta\n\n### 1.1 Base\n"}, goals={"G": goal(("Alpha", None))})
        items = self.items(self.generate(root, "G"))
        for i, (line, needs, held) in enumerate(cases, 1):
            with self.subTest(line=line):
                item = items[f"Alpha.3.{i}"]
                self.assertEqual((item["needs"], item["clauses"].get("held")),
                                 (["Beta.1.1" if n == "Beta" else f"Alpha.{n}" for n in needs], held))
        g = gg.GoalFile(gg.GoalTree(root), root / "goals" / "G.toml")
        diagnostics = gg.diagnostics_text(g.tree, [g])
        for reason in ("the link's anchor names §1.2 (line 13), its text a unit at line 17",
                       "the link's anchor names the heading at line 30, in §2.1, its text a unit at line 34",
                       "the link's anchor names the heading at line 3, in no section, its text a unit at line 13"):
            self.assertIn(reason, diagnostics)

    def test_ranges_with_linked_ends(self) -> None:
        # a range is its ends and the ids between them, whether an end is an id or a link and whether the two are in
        # one link: after a name as before one, in a list, and set aside whole under a cue. An end that does not
        # resolve holds the item; what no dash joins, or another roadmap's id, ends no range. With a space before the
        # dash neither does an id that is a source's, nor a number that no list of layers makes a layer
        a, b, c, e = "[§1.1](#11-first)", "[1.2 Second](#12-second)", "[§1.3](#13-third)", "[§1.5](#15-fifth)"
        gone = "unresolved reference Alpha §1.9"
        cases = [
            (f"{a}–{c}", ["1.1", "1.2", "1.3"], None),
            ("[1.1 First](#11-first) – [1.3 Third](#13-third)", ["1.1", "1.2", "1.3"], None),
            ("§§[1.1](#11-first)-[1.3](#13-third).", ["1.1", "1.2", "1.3"], None),
            (f"({a} (its first part)–{c})", ["1.1", "1.2", "1.3"], None),
            (f"{a}–§1.3", ["1.1", "1.2", "1.3"], None),
            (f"{a}–1.3, 1.5", ["1.1", "1.2", "1.3", "1.5"], None),
            (f"§1.1–{c}", ["1.1", "1.2", "1.3"], None),
            (f"§§1.1, {c}–1.5", ["1.1", "1.3", "1.4", "1.5"], None),
            (f"{a}–{b}–1.4", ["1.1", "1.2", "1.3", "1.4"], None),
            ("[§1.1–§1.2](#11-first)–[1.4 Fourth](#14-fourth)", ["1.1", "1.2", "1.3", "1.4"], None),
            (f"Mathlib groups, {a}–{c}", ["1.1", "1.2", "1.3"], None),
            (f"Mathlib groups, {a}–1.3", ["1.1", "1.2", "1.3"], None),
            (f"Mathlib groups, §1.1–{c} and 1.5", ["1.1", "1.2", "1.3", "1.5"], None),
            (f"The result uses 1.1–{c} or 1.5", [],
             "route choice Alpha §1.1 or Alpha §1.2 or Alpha §1.3 or Alpha §1.5"),
            (f"Mathlib groups, §1.1 – {c}", ["1.1", "1.2", "1.3"], None),
            (f"Mathlib groups, §1.1 –{c} and 1.5", ["1.1", "1.2", "1.3", "1.5"], None),
            (f"Mathlib groups, §1.1\n– {c}", ["1.1", "1.2", "1.3"], None),
            (f"Mathlib groups, 1.1 -- §{c}", ["1.1", "1.2", "1.3"], None),
            (f"Mathlib, §1.1 ({'what of it is used here, and why; ' * 3})–{c}", ["1.1", "1.2", "1.3"], None),
            (f"The result uses 1.1 – {c} or 1.5", [],
             "route choice Alpha §1.1 or Alpha §1.2 or Alpha §1.3 or Alpha §1.5"),
            (f"Mathlib groups, no §1.1 – {c} input; 1.4", ["1.4"], None),
            (f"Mathlib groups, §1.9 – {c}", ["1.3"], gone),
            ("Mathlib groups, Layer 2 – [Layer 4](#layer-4-four)", ["2.1", "3.1", "4.1"], None),
            ("Mathlib groups, Layers 1 (§1.1), 2 – [Layer 4](#layer-4-four)", ["2.1", "3.1", "4.1"], None),
            ("Mathlib groups in degree 2 – [Layer 4](#layer-4-four)", ["4.1"], None),
            (f"Kato §1.1 – {c}", ["1.3"], None),
            (f"Mathlib groups, Kato §§9.1 and 9.2 – {c}", ["1.3"], None),
            (f"Mathlib groups, Kato §9.1, §1.1 – {c}", ["1.1", "1.2", "1.3"], None),
            (f"The result uses Theorem 1.1 – {c}; Mathlib groups, [HB] §9.1 – {c}", ["1.3"], None),
            (f"Peterson, §9.2 – {c}", ["1.3"], None),                    # a name locates it, and no section has the id
            (f"Hecke algebras of §1.1 – {c}", ["1.1", "1.2", "1.3"], None),
            (f"The result uses {a}--1.3", ["1.1", "1.2", "1.3"], None),
            ("[Layer 2](#layer-2-two)–[Layer 4](#layer-4-four)", ["2.1", "3.1", "4.1"], None),
            ("[Layer 2](#layer-2-two)–4", ["2.1", "3.1", "4.1"], None),
            ("Layers 2–[4](#layer-4-four)", ["2.1", "3.1", "4.1"], None),
            (f"no {a}–{c} input; 1.4", ["1.4"], None),
            (f"{a}–{c} are not needed; 1.4; used by {c}–{e}", ["1.4"], None),
            (f"{a}–{c} or {e}", [], "route choice Alpha §1.1 or Alpha §1.2 or Alpha §1.3 or Alpha §1.5"),
            (f"{a}–{b} or {c}", [], "route choice Alpha §1.1 or Alpha §1.2 or Alpha §1.3"),       # nothing between
            (f"{c} or {a}–1.2; 1.5", ["1.5"], "route choice Alpha §1.3 or Alpha §1.1 or Alpha §1.2"),
            ("§§1.1–1.2 or 1.3", [], "route choice Alpha §1.1 or Alpha §1.2 or Alpha §1.3"),
            (f"{a}–{b}–{c} or {e}", [], "route choice Alpha §1.1 or Alpha §1.2 or Alpha §1.3 or Alpha §1.5"),
            (f"{a}–[§1.9](#19-gone) or {c}", [], "route choice Alpha §1.1 or Alpha §1.9 or Alpha §1.3"),
            ("[§1.1–§1.9](#11-first)", ["1.1"], gone),
            ("[§1.1–§1.9](#11-old)", ["1.1"], gone),
            ("[§1.9–§1.3](#19-gone)", ["1.3"], gone),
            (f"{a}–[§1.9](#19-gone)", ["1.1"], gone),
            (f"{a}–§1.9", ["1.1"], gone),
            ("[§1.2](#11-first)–[§1.4](#14-fourth)", ["1.4"], "unresolved reference Alpha §1.2"),
            ("[§1.1–§1.9](#11-first) is not needed", [], None),
            (f"{a} — {c}", ["1.1", "1.3"], None),
            (f"{a} – 3 lemmas; {b}–2-adic", ["1.1", "1.2"], None),
            ("[Layer 2](#layer-2-two) – 3 lemmas", ["2.1"], None),
            (f"The result uses {a} – K3 surfaces", ["1.1"], None),
            (f"{a}–§1.3 of Beta", ["Beta", "1.1"], None),
            (f"Beta §1.3–{c}", ["Beta", "1.3"], None),
            (f"Beta §1.3 – {c}; Mathlib groups, §1.3 of Beta – {c}", ["Beta", "1.3"], None),
        ]
        rest = "## Layer 1: One\n\n" + "".join(f"### 1.{i} {t}\n\n*Needs:* none.\n\n" for i, t in enumerate(
            ("First", "Second", "Third", "Fourth", "Fifth"), 1))
        rest += "".join(f"## Layer {i}: {t}\n\n### {i}.1 In {t}\n\n*Needs:* none.\n\n" for i, t in (
            (2, "Two"), (3, "Three"), (4, "Four")))
        uses = "".join(f"### 5.{i} Consumer\n\n*Needs:* {line}\n\n" for i, (line, *_r) in enumerate(cases, 1))
        root = self.tree("linked-ranges", {"Alpha": f"# Roadmap: alpha\n\n{rest}## Layer 5: Five\n\n{uses}",
                                           "Beta": "# Roadmap: beta\n\n### 1.3 Base\n"},
                         goals={"G": goal(("Alpha", None))})
        items = self.items(self.generate(root, "G"))
        for i, (line, needs, held) in enumerate(cases, 1):
            with self.subTest(line=line):
                item = items[f"Alpha.5.{i}"]
                self.assertEqual((item["needs"], item["clauses"].get("held")),
                                 (["Beta.1.3" if n == "Beta" else f"Alpha.{n}" for n in needs], held))

    def test_a_list_goes_on_past_a_link(self) -> None:
        # what goes on from a link is read as after an id with its sign, after a sentence opener too: each line gives
        # the item its control gives, with ids for the links. Past a name or a stop, where ids are not the README's
        # own, the list that a link opens still is, up to its end
        a, b, layer = "[§1.1](#11-first)", "[1.2 Second](#12-second)", "[Layer 2](#layer-2-two)"
        choice = "route choice Alpha §1.1 or Alpha §1.3"
        cases = [
            (f"The result uses {a} or 1.3.", "The result uses §1.1 or 1.3.", [], choice),
            (f"The result uses {a} and 1.3.", "The result uses §1.1 and 1.3.", ["1.1", "1.3"], None),
            (f"This uses {b}, 1.3–1.5 and §1.1", "This uses §1.2, 1.3–1.5 and §1.1",
             ["1.1", "1.2", "1.3", "1.4", "1.5"], None),
            (f"The result uses {a}–1.3 or 1.5", "The result uses §§1.1–1.3 or 1.5", [],
             "route choice Alpha §1.1 or Alpha §1.2 or Alpha §1.3 or Alpha §1.5"),
            (f"The bound in {layer}, 3 and 4", "The bound in Layers 2, 3 and 4", ["2.1", "3.1", "4.1"], None),
            (f"The bounds of {a} and 1.3 are not needed; 1.4", "The bounds of §1.1 and 1.3 are not needed; 1.4",
             ["1.4"], None),
            (f"The result uses {a} and the 1.3 of it", "The result uses §1.1 and the 1.3 of it", ["1.1"], None),
            (f"Mathlib groups, {a} or 1.3", None, [], choice),
            (f"Mathlib groups, {a} and §1.3, Mathlib rings, 1.4", None, ["1.1", "1.3"], None),
            (f"Peterson, {a}, 1.3 in Chapter 1.4", None, ["1.1", "1.3"], None),
            (f"[Third](#13-third), {layer}, 3 and 1.1–1.3 with 1.4", None, ["1.1", "1.2", "1.3", "2.1", "3.1"], None),
            (f"Beta §1.3, {a}, 1.4", None, ["Beta", "1.1", "1.4"], None),
            (f"The proof of {a}, 1.3 of Beta", None, ["1.1"], None),
            (f"The result uses {layer} (2.1), 3 (3.1) and 4", "The result uses Layers 2 (2.1), 3 (3.1) and 4",
             ["2.1", "3.1", "4.1"], None),
            (f"The result uses {layer}, 1.1 and 4 for it", "The result uses Layers 2, 1.1 and 4 for it",
             ["1.1", "2.1", "4.1"], None),
            (f"The result uses {a} (1.3, 1.4)", "The result uses §1.1 (1.3, 1.4)", ["1.1", "1.3", "1.4"], None),
            # after an id with its sign the list is read as any other
            (f"{a}, Layers 2 (2.1) and 3", "§1.1, Layers 2 (2.1) and 3", ["1.1", "2.1", "3.1"], None),
            (f"{a}, Layers 2, 3.1 and 4", "§1.1, Layers 2, 3.1 and 4", ["1.1", "2.1", "3.1", "4.1"], None),
            # a list inside one link is read whole, the anchor being that of any of its sections; what its text says
            # past the list is not
            ("[§§1.1 and 1.2](#11-first)", "§§1.1 and 1.2", ["1.1", "1.2"], None),
            ("[§1.1(i), §1.2's and 1.3–1.5 only](#12-second)", "§1.1(i), §1.2 and 1.3–1.5 only",
             ["1.1", "1.2", "1.3", "1.4", "1.5"], None),
            ("[Layers 2 and 3](#layer-2-two)", "Layers 2 and 3", ["2.1", "3.1"], None),
            ("Mathlib groups, [Layers 2,3,4](#layer-2-two); 1.1", "Layers 2,3,4; 1.1", ["1.1", "2.1", "3.1", "4.1"], None),
            ("([§§1.1, 1.2 and 1.3](#11-first))", "(§§1.1, 1.2 and 1.3)", ["1.1", "1.2", "1.3"], None),
            ("[§1.1 or §1.3](#11-first)", "§1.1 or §1.3", [], choice),
            ("[§1.1](#11-first) or [1.3](#13-third)", "[§§1.1 or 1.3](#11-first)", [], choice),
            ("[`§1.1` or `§1.3`](#11-first)", "[§1.1's or **§1.3**](#11-first)", [], choice),
            ("[Layers 2 (§2.1) and 3](#layer-2-two)", "Layers 2 (§2.1) and 3", ["2.1", "3.1"], None),
            ("no [§§1.1 and 1.2](#11-first) input; 1.3", "no §§1.1 and 1.2 input; 1.3", ["1.3"], None),
            ("[§§1.1 and 1.9](#11-first)", "§§1.1 and 1.9", ["1.1"], "unresolved reference Alpha §1.9"),
            ("[§1.1, 2-adic and 3 lemmas](#11-first)", "[1.1 The bound of §1.3 and 1.4](#11-first)", ["1.1"], None),
        ]
        rest = "## Layer 1: One\n\n" + "".join(f"### 1.{i} {t}\n\n*Needs:* none.\n\n" for i, t in enumerate(
            ("First", "Second", "Third", "Fourth", "Fifth"), 1))
        rest += "".join(f"## Layer {i}: {t}\n\n### {i}.1 In {t}\n\n*Needs:* none.\n\n" for i, t in (
            (2, "Two"), (3, "Three"), (4, "Four")))
        lines = [(line, needs, held) for linked, plain, needs, held in cases for line in (linked, plain) if line]
        uses = "".join(f"### 5.{i} Consumer\n\n*Needs:* {line}\n\n" for i, (line, *_r) in enumerate(lines, 1))
        root = self.tree("linked-lists", {"Alpha": f"# Roadmap: alpha\n\n{rest}## Layer 5: Five\n\n{uses}",
                                          "Beta": "# Roadmap: beta\n\n### 1.3 Base\n"},
                         goals={"G": goal(("Alpha", None))})
        items = self.items(self.generate(root, "G"))
        for i, (line, needs, held) in enumerate(lines, 1):
            with self.subTest(line=line):
                item = items[f"Alpha.5.{i}"]
                self.assertEqual((item["needs"], item["clauses"].get("held")),
                                 (["Beta.1.3" if n == "Beta" else f"Alpha.{n}" for n in needs], held))

    def test_a_number_of_the_sentence_ends_the_list_of_a_link(self) -> None:
        # a number that no sign makes an id does not go on from a link: a word with a hyphen, a count, a year, a
        # formula, a name with a number, an item of the section or a source's; after an opener or a name too
        a, layer = "[§1.1](#11-first)", "[Layer 2](#layer-2-two)"
        cases = [(f"{before}{a}{after}", ["1.1"]) for before in ("", "The result uses ", "Mathlib groups, ")
                 for after in (" and 2-adic Hodge theory", " and 2-torsion", ", 3-manifolds", " or 3 lemmas", ", 2024",
                               " and 3 × 3 matrices", " (2) and 3", " and Lean 3.1")]
        cases += [(f"The result uses {a} and {what}", ["1.1"]) for what in (
            "K3 surfaces", "GL_2 theory", "2D theory", "Lean 1.3")]
        cases += [(f"{layer} and {what}", ["2.1"]) for what in (
            "2-adic Hodge theory", "3-torsion", "3 lemmas", "3\nlemmas", "3 × 3 matrices", "SGA 3.1",
            "SGA theorem 3.1", "2024")]
        cases += [(f"Mathlib groups, {a}, §1.2 and 3 lemmas", ["1.1", "1.2"]),
                  (f"The result uses {a}, 1.2 and 3-torsion, 1.3", ["1.1", "1.2"]),
                  (f"{a}, 1.2-raw and 1.3", ["1.1", "1.2", "1.3"]),              # an item named after its section
                  (f"{layer} and 3 radical theory", ["2.1", "3.1"])]             # as `Layers 2 and 3 radical theory`
        rest = "".join(f"### 1.{i} {t}\n\n*Needs:* none.\n\n" for i, t in enumerate(("First", "Second", "Third"), 1))
        rest += "".join(f"## Layer {i}: {t}\n\n### {i}.1 In {t}\n\n*Needs:* none.\n\n" for i, t in (
            (2, "Two"), (3, "Three")))
        uses = "".join(f"### 5.{i} Consumer\n\n*Needs:* {line}\n\n" for i, (line, _n) in enumerate(cases, 1))
        root = self.tree("prose-numbers", {"Alpha": f"# Roadmap: alpha\n\n## Layer 1: One\n\n{rest}## Layer 5: Five\n\n"
                                                    f"{uses}"}, goals={"G": goal(("Alpha", None))})
        items = self.items(self.generate(root, "G"))
        for i, (line, needs) in enumerate(cases, 1):
            with self.subTest(line=line):
                item = items[f"Alpha.5.{i}"]
                self.assertEqual((item["needs"], item["clauses"].get("held")), ([f"Alpha.{n}" for n in needs], None))
        # the layer of such a number needs the section that names it: no cycle, and the list keeps its marker
        text = "# Roadmap: alpha\n\n## Layer 1: One\n\n### 1.1 First\n\n*Needs:* none.\n\n## Layer 2: Two\n\n" \
               "### 2.1 Second\n\n*Needs:* §3.1.\n\n## Layer 3: Three\n\n### 3.1 Third\n\n" \
               "*Needs:* [§1.1](#11-first) and 2-adic Hodge theory.\n"
        root = self.tree("prose-number-cycle", {"Alpha": text}, goals={"G": goal(("Alpha", None), assignable=True)})
        code, output = self.command(root)("--fix")
        self.assertEqual(code, 0, output)
        text = (root / "goals" / "G-items.md").read_text(encoding="utf-8")
        self.assertEqual(worker_read(text)[1], [])
        self.assertEqual({k: v["needs"] for k, v in self.items(text).items()},
                         {"Alpha.1.1": [], "Alpha.2.1": ["Alpha.3.1"], "Alpha.3.1": ["Alpha.1.1"]})

    def test_links_scope_dependencies(self) -> None:
        # a clause of a Dependencies subsection is about the sections of the layer its links name, with a sign or
        # not, as about those it names by `§`; but links that nothing follows, in a clause with no reference outside
        # the layer, are items of a list of inputs, and the rest of the list is still every section's
        one, two, three = "[2.1 First](#21-first)", "[2.2 Second](#22-second)", "[§2.3](#23-third)"
        base, other = "[§1.1](#11-base)", "[1.2 Other](#12-other)"
        every = (["1.1", "1.2"],) * 3
        held = "Dependencies line 18 names sections of the layer in more than one place"
        cases = [
            (f"{one} uses {base}; {two} uses {other}.", (["1.1"], ["1.2"], []), None),
            ("§2.1 uses §1.1; §2.2 uses §1.2.", (["1.1"], ["1.2"], []), None),
            (f"{one}: {base}; {other}. {three} uses {other}.", (["1.1", "1.2"], [], ["1.2"]), None),
            (f"{one}–{three} use {base}. {one}–2.2 use {other}.", (["1.1", "1.2"], ["1.1", "1.2"], ["1.1"]), None),
            (f"§§2.1, {two} and 2.3 use {base}–{other}.", every, None),
            (f"[§§2.1 and 2.3](#21-first) use {base}; [§2.2(i)](#22-second) uses {other}.",
             (["1.1"], ["1.2"], ["1.1"]), None),
            ("[2.1 First, as in §2.3](#21-first) uses §1.1.", (["1.1"], [], []), None),
            (f"{base} is used in {two}.", ([], ["1.1"], []), None),
            (f"The bound in {two} is standard; the principle uses {other}.", ([], ["1.2"], []), None),
            (f"The inputs are {one}; {base}; {other}.", every, None),
            (f"{base}; {one}, {two} and {three} (the notation); {other}.", every, None),
            (f"\n- Mathlib groups, §1.1\n- {other}", (["1.2"],) * 3, None),      # the hyphen of an item is no range's
            (f"{two} uses {one}.", ([], [], []), (held, held, None)),
            ("[2.1 First](#22-second) uses §1.1.", (["1.1"],) * 3, ("unresolved reference Work §2.1",) * 3),
        ]
        work = "# Roadmap: work\n\n## Layer 1: base\n\n### 1.1 Base\n\n### 1.2 Other\n\n## Layer 2: work\n\n" \
               "### 2.1 First\n\n### 2.2 Second\n\n### 2.3 Third\n\n### Dependencies\n\n{}\n"
        for n, (text, needs, holds) in enumerate(cases):
            with self.subTest(text=text):
                root = self.tree(f"linked-scope{n}", {"Work": work.format(text)}, goals={"G": goal(("Work", None))})
                items = self.items(self.generate(root, "G"))
                got = [items[f"Work.2.{i}"] for i in (1, 2, 3)]
                self.assertEqual([[need.removeprefix("Work.") for need in item["needs"]] for item in got], list(needs))
                self.assertEqual(tuple(item["clauses"].get("held") for item in got), holds or (None,) * 3)

    def test_missing_qualified_roadmap_holds(self) -> None:
        # with the package prefix any name is a roadmap's, a single word or an acronym too, in code font or not
        for line, what in (("TauCetiRoadmap.Missing §1.1", "Missing §1.1"), ("TauCetiRoadmap.PDE §1.1", "PDE §1.1"),
                           ("`TauCetiRoadmap.PDE` §1.1", "PDE §1.1"), ("TauCetiRoadmap.PDE Layer 2", "PDE Layer 2"),
                           ("TauCetiRoadmap.Missing2006 §1.1", "Missing2006 §1.1"),
                           ("TauCetiRoadmap.Missing §P1.18", "Missing §P1.18"),
                           ("TauCetiRoadmap.Missing Layer A", "Missing Layer A")):
            with self.subTest(line=line):
                alpha = f"# Roadmap: alpha\n\n### 1.1 First\n\n*Needs:* {line}.\n"
                root = self.tree("qualified", {"Alpha": alpha}, goals={"G": goal(("Alpha", None))})
                g = gg.GoalFile(gg.GoalTree(root), root / "goals" / "G.toml")
                self.assertEqual(self.items(g.text())["Alpha.1.1"]["clauses"].get("held"), f"unresolved reference {what}")
                self.assertIn(f"{what}: no roadmap has that name", gg.diagnostics_text(g.tree, [g]))
                shutil.rmtree(root)
        # outside a statement of dependency, or a Lean name under the prefix, it is no citation
        text = "*Needs:* `TauCetiRoadmap.Foo.bar` §1; TauCetiRoadmap.Foo.Suggested §2; Mathlib.PDE §3."
        self.assertEqual(gg.gu.unknown_names(text, [(0, len(text))], set()), set())
        self.assertEqual(gg.gu.unknown_names("TauCetiRoadmap.PDE §1.1", [], set()), set())

    def test_archived_section_that_does_not_exist(self) -> None:
        # Completed/Beta defines §1.1 only: a citation of its §9.9 is unresolved and holds, its §1.1 is done
        alpha = "# Roadmap: alpha\n\n### 1.1 First\n\n*Needs:* Beta §9.9.\n\n### 1.2 Second\n\n*Needs:* Beta §1.1.\n"
        root = self.tree("archived9", {"Alpha": alpha}, {"Beta": "# Roadmap: beta\n\n### 1.1 Base\n"},
                         goals={"G": goal(("Alpha", None))})
        self.assertEqual({s: (i["mark"], i["clauses"].get("held"), i["needs"])
                          for s, i in self.items(self.generate(root, "G")).items()},
                         {"Beta.1.1": ("x", None, []), "Alpha.1.1": ("~", "unresolved reference Beta §9.9", []),
                          "Alpha.1.2": (" ", None, [])})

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
        text = self.generate(root, "Keep").replace("(fp: ", "(note: checked proof; partial: #17; fp: ")
        (root / "goals" / "Keep-items.md").write_text(text, encoding="utf-8")
        (root / "Completed").mkdir()
        shutil.move(root / "TauCetiRoadmap" / "Alpha", root / "Completed" / "Alpha")
        self.assertRegex(self.generate(root, "Keep"),
                         r"- \[x\] `Alpha\.1\.1` — §1\.1 Target \(archived: Completed/Alpha; note: checked proof; "
                         r"partial: #17; fp: [0-9a-f]{12}; needs: none\)")

    @staticmethod
    def command(root: pathlib.Path):
        """`gen_goals.py` copied into `root`, as a function of its arguments giving (exit status, output)."""
        scripts = root / ".github" / "scripts"
        scripts.mkdir(parents=True)
        for name in ("gen_goals.py", "gen_umbrella.py", "roadmap_ids.py", "section_fingerprints.py"):
            shutil.copy(HERE / name, scripts)

        def run(*args):
            r = subprocess.run([sys.executable, "-B", str(scripts / "gen_goals.py"), *args],
                               capture_output=True, text=True)
            return r.returncode, r.stdout + r.stderr
        return run

    def test_a_worker_key_names_one_section_in_every_list(self) -> None:
        # `A1` and `Aα1` both serialize to `Fam.A1`: one goal holding both stops at its own check; two goals
        # holding one each pass their own, and the check across the lists fails
        root = self.tree("keys", {"Fam": "# Roadmap: clash\n\n### A1 First\n### Aα1 Second\n"}, goals={
            "One": goal(("Fam", ["A1"])), "Two": goal(("Fam", ["Aα1"]))})
        tree = gg.GoalTree(root)
        goals = [gg.GoalFile(tree, root / "goals" / f"{stem}.toml") for stem in ("One", "Two")]
        self.assertEqual([sorted(g.closure.slug.values()) for g in goals], [["Fam.A1"], ["Fam.A1"]])
        problems = gg.shared_state([(f"goals/{g.items_path.name}", g.closure, g.closure.area_of) for g in goals])
        self.assertEqual(problems, ["the worker key `Fam.A1` under `## Fam` names TauCetiRoadmap/Fam/README.md:3 "
                                    "(in goals/One-items.md) and TauCetiRoadmap/Fam/README.md:4 (in "
                                    "goals/Two-items.md); a key must name one section in every list"])
        (root / "goals" / "Both.toml").write_text(goal(("Fam", ["A1", "Aα1"])), encoding="utf-8")
        self.assertIn("two items would be named Fam.A1", self.error(root, "Both"))

    def test_a_section_has_one_key_in_every_list(self) -> None:
        # the active roadmap Alpha has the id StableAlpha: an umbrella rooted at its area and a goal rooted at
        # StableAlpha give its sections the same key, `StableAlpha.1.1` under `## Alpha`; a list that names a
        # section under another key fails the check
        alpha = "# Roadmap: alpha\n\n### 1.1 First\n"
        root = self.tree("stable", {"Alpha": alpha}, goals={"G": goal(("StableAlpha", None))},
                         metadata={"TauCetiRoadmap/Alpha": 'topic = "math.NT"\nid = "StableAlpha"\n'})
        (root / "umbrellas").mkdir()
        (root / "umbrellas" / "U.toml").write_text('root = "Alpha"\n', encoding="utf-8")
        tree = gg.GoalTree(root)
        g = gg.GoalFile(tree, root / "goals" / "G.toml")
        umbrella = gg.gu.Goal(tree, root / "umbrellas" / "U.toml", {"root": "Alpha"})
        self.assertEqual(list(g.closure.slug.values()), ["StableAlpha.1.1"])
        self.assertEqual(list(umbrella.slug.values()), ["StableAlpha.1.1"])
        lists = [("umbrellas/U-targets.md", umbrella, lambda u: u.roadmap.area),
                 ("goals/G-items.md", g.closure, g.closure.area_of)]
        self.assertEqual(gg.shared_state(lists), [])
        lists[1] = ("goals/G-items.md", g.closure, lambda u: "Elsewhere")
        self.assertEqual(gg.shared_state(lists), [
            "the worker keys of TauCetiRoadmap/Alpha/README.md:3 differ: `StableAlpha.1.1` under `## Alpha` (in "
            "umbrellas/U-targets.md) and `StableAlpha.1.1` under `## Elsewhere` (in goals/G-items.md); a section "
            "must have one key in every list"])

    def test_an_active_roadmap_with_an_id_beside_its_archived_namesake(self) -> None:
        # the archived Lattices keeps its default id; the active one of the same directory name sets
        # NewLattices: a goal naming both by path, and gen_umbrella.py over the active one, key each by its id
        goals = {"Both": goal(("Completed/Lattices", ["1.1"]), ("TauCetiRoadmap/Lattices", ["1.1"]))}
        root = self.tree("namesake", {**SUPPLIERS, "Lattices": LATTICES_NEW}, {"Lattices": LATTICES_OLD}, goals,
                         {"TauCetiRoadmap/Lattices": 'topic = "math.NT"\nid = "NewLattices"\n'})
        self.assertEqual({s: (i["area"], i["mark"]) for s, i in self.items(self.generate(root, "Both")).items()},
                         {"NewLattices.1.1": ("Lattices", " "), "Lattices.1.1": ("Completed/Lattices", "x")})
        umbrella = gg.gu.Goal(gg.gu.Tree(root), root / "umbrellas" / "U.toml", {"root": "Lattices"})
        self.assertEqual(sorted(umbrella.slug.values()),
                         ["Alpha.1.1", "Alpha.1.2", "NewLattices.1.1", "NewLattices.1.2"])

    def test_one_state_per_section_across_lists(self) -> None:
        # goals A and B both contain Alpha.1.1 and an umbrella does too: `partial: #17`, recorded in A, is
        # carried into B and into the umbrella's target list; a list's own record stays; B recording
        # `partial: #18` conflicts, and the check names both records
        fam = "# Roadmap: fam\n\n### 1.1 Uses\n\n*Needs:* Alpha §1.2.\n"
        root = self.tree("shared", {**SUPPLIERS, "Fam": fam},
                         goals={"A": goal(("Alpha", ["1.2"])), "B": goal(("Alpha", ["1.1"]))})
        (root / "umbrellas").mkdir()
        (root / "umbrellas" / "U.toml").write_text('root = "Fam"\n', encoding="utf-8")
        run = self.command(root)
        subprocess.run([sys.executable, "-B", str(root / ".github" / "scripts" / "gen_umbrella.py"), "--fix"],
                       capture_output=True, check=True)
        code, output = run("--fix")
        self.assertEqual(code, 0, output)
        a = root / "goals" / "A-items.md"
        a.write_text(a.read_text(encoding="utf-8").replace("- [ ] `Alpha.1.1` — §1.1 First (",
                                                           "- [ ] `Alpha.1.1` — §1.1 First (partial: #17; "),
                     encoding="utf-8")
        code, output = run()
        self.assertEqual(code, 1, output)
        self.assertIn("goals/B-items.md: differs from the generated file", output)
        self.assertIn("umbrellas/U-targets.md: differs from the generated file", output)
        code, output = run("--fix")
        self.assertEqual(code, 0, output)
        for path in ("goals/B-items.md", "umbrellas/U-targets.md"):
            item = next(line for line in (root / path).read_text(encoding="utf-8").splitlines()
                        if line.startswith("- [ ] `Alpha.1.1`"))
            self.assertRegex(item, r"\(partial: #17; (fp: [0-9a-f]{12}; )?needs: none\)$", path)
        code, output = run()
        self.assertEqual(code, 0, output)
        b = root / "goals" / "B-items.md"
        b.write_text(b.read_text(encoding="utf-8").replace("partial: #17", "partial: #18"), encoding="utf-8")
        code, output = run()
        self.assertEqual(code, gg.PROBLEMS_ONLY, output)
        self.assertIn("TauCetiRoadmap/Alpha/README.md:5: the lists record different state for it: "
                      "umbrellas/U-targets.md [ ] partial: #17, goals/A-items.md [ ] partial: #17, "
                      "goals/B-items.md [ ] partial: #18", output)
        # a clause is compared by its key and value: `Partial:  #17` agrees with `partial: #17` and the agreed
        # state reaches the umbrella's list again, `Partial: #18` does not
        b.write_text(b.read_text(encoding="utf-8").replace("partial: #18", "Partial: #18"), encoding="utf-8")
        code, output = run()
        self.assertEqual(code, gg.PROBLEMS_ONLY, output)
        self.assertIn("goals/B-items.md [ ] Partial: #18", output)
        b.write_text(b.read_text(encoding="utf-8").replace("Partial: #18", "Partial:  #17"), encoding="utf-8")
        u = root / "umbrellas" / "U-targets.md"
        u.write_text(u.read_text(encoding="utf-8").replace("(partial: #17; ", "("), encoding="utf-8")
        self.assertNotIn("partial: #17", u.read_text(encoding="utf-8"))
        code, output = run("--fix")
        self.assertEqual(code, 0, output)
        item = next(line for line in u.read_text(encoding="utf-8").splitlines() if line.startswith("- [ ] `Alpha.1.1`"))
        self.assertRegex(item, r"\(partial: #17; (fp: [0-9a-f]{12}; )?needs: none\)$")
        # a mark another list records is carried too: `[x]` in the umbrella's list, `[ ]` in the goals'
        b.write_text(b.read_text(encoding="utf-8").replace("Partial:  #17", "partial: #17"), encoding="utf-8")
        u.write_text(u.read_text(encoding="utf-8").replace("- [ ] `Alpha.1.1`", "- [x] `Alpha.1.1`"), encoding="utf-8")
        code, output = run("--fix")
        self.assertEqual(code, 0, output)
        self.assertRegex(b.read_text(encoding="utf-8"),
                         r"\n- \[x\] `Alpha\.1\.1` — §1\.1 First \(partial: #17; fp: [0-9a-f]{12}; needs: none\)\n")

    @staticmethod
    def sync_step(step_id: str) -> tuple[dict, str]:
        """The `env` and `run` script of the step `step_id` of the job in `sync-main.yml`."""
        lines = (HERE.parent / "workflows" / "sync-main.yml").read_text(encoding="utf-8").splitlines()
        i = lines.index(f"        id: {step_id}")
        env, run, in_env = {}, [], False
        while not lines[i].startswith("        run: |"):
            if lines[i].startswith("          "):
                if in_env:
                    key, value = lines[i].strip().split(": ", 1)
                    env[key] = value
            else:
                in_env = lines[i] == "        env:"
            i += 1
        for line in lines[i + 1:]:
            if line.strip() and not line.startswith("          "):
                break
            run.append(line[10:])
        return env, "\n".join(run)

    def test_the_sync_stages_what_the_goals_carry_into_an_umbrella(self) -> None:
        # main has a goal's `[x]` the umbrella's list does not: the umbrellas and goals steps of sync-main, run
        # as written, stage the umbrella's list with the `[x]`; after a failed umbrella step they stage only goals
        fam = "# Roadmap: fam\n\n### 1.1 Uses\n\n*Needs:* Alpha §1.2.\n"
        for outcome, staged in (("success", ["goals/B-items.md", "umbrellas/U-targets.md"]),
                                ("failure", ["goals/B-items.md"])):
            root = self.tree(f"sync-{outcome}", {**SUPPLIERS, "Fam": fam},
                             goals={"A": goal(("Alpha", ["1.2"])), "B": goal(("Alpha", ["1.1"]))})
            (root / "umbrellas").mkdir()
            (root / "umbrellas" / "U.toml").write_text('root = "Fam"\n', encoding="utf-8")
            run = self.command(root)
            subprocess.run([sys.executable, "-B", str(root / ".github" / "scripts" / "gen_umbrella.py"), "--fix"],
                           capture_output=True, check=True)
            self.assertEqual(run("--fix")[0], 0)
            a = root / "goals" / "A-items.md"
            a.write_text(a.read_text(encoding="utf-8").replace("- [ ] `Alpha.1.1`", "- [x] `Alpha.1.1`"),
                         encoding="utf-8")
            shim = root.parent / f"bin-{outcome}"
            shim.mkdir()
            (shim / "python3").symlink_to(sys.executable)
            env = {**os.environ, "PATH": f"{shim}{os.pathsep}{os.environ['PATH']}", "PYTHONDONTWRITEBYTECODE": "1",
                   "GIT_AUTHOR_NAME": "t", "GIT_AUTHOR_EMAIL": "t@example.com",
                   "GIT_COMMITTER_NAME": "t", "GIT_COMMITTER_EMAIL": "t@example.com"}
            git = lambda *args: subprocess.run(["git", *args], cwd=root, env=env, capture_output=True, text=True,
                                               check=True).stdout
            git("init", "-q")
            git("add", "-A")
            git("commit", "-q", "-m", "main")
            outputs = {}
            for step_id in ("umbrellas", "goals"):
                step_env, script = self.sync_step(step_id)
                self.assertEqual(step_env, {"UMBRELLAS": "${{ steps.umbrellas.outcome }}"} if step_id == "goals"
                                 else {})
                out = root.parent / f"out-{outcome}-{step_id}"
                out.touch()
                r = subprocess.run(["bash", "-c", script], cwd=root, capture_output=True, text=True,
                                   env={**env, "GITHUB_OUTPUT": str(out), "UMBRELLAS": outcome})
                self.assertEqual(r.returncode, 0, r.stdout + r.stderr)
                outputs[step_id] = out.read_text(encoding="utf-8")
            self.assertEqual(git("diff", "--cached", "--name-only").split(), staged, outcome)
            self.assertEqual(outputs, {"umbrellas": "", "goals": "changed=true\n"}, outcome)
            if outcome == "success":
                self.assertIn("- [x] `Alpha.1.1`", git("show", ":umbrellas/U-targets.md"))

    def test_the_goals_check_runs_on_an_umbrella_edit(self) -> None:
        # an umbrella's target list is an input of the cross-list check, so an edit of it alone runs that check
        lines = (HERE.parent / "workflows" / "goals.yml").read_text(encoding="utf-8").splitlines()
        paths = lines[lines.index("    paths:") + 1:]
        paths = [line.strip()[2:].strip('"') for line in paths[:next(i for i, l in enumerate(paths)
                                                                   if not l.startswith("      - "))]]
        self.assertIn("umbrellas/**", paths)
        self.assertIn("python3 .github/scripts/gen_goals.py", [line.strip()[5:] for line in lines
                                                               if line.strip().startswith("run: ")])

    def test_command(self) -> None:
        root = self.tree("command", SUPPLIERS, goals={"Small": goal(("Alpha", ["1.2"]))})
        run = self.command(root)

        code, output = run()
        self.assertEqual(code, 1, output)
        self.assertIn("goals/Small-items.md: missing", output)
        self.assertIn("goals/DIAGNOSTICS.md: missing", output)
        code, output = run("--fix")
        self.assertEqual(code, 0, output)
        code, output = run()
        self.assertEqual(code, 0, output)
        self.assertIn("Goals in sync: Small (2 items).", output)
        # the stated graph of every roadmap, each edge with its place
        code, output = run("--graph", str(root / "graph.json"))
        self.assertEqual(code, 0, output)
        graph = json.loads((root / "graph.json").read_text(encoding="utf-8"))
        self.assertIn({"unit": "Alpha.1.2", "needs": "Alpha.1.1", "rank": 1,
                       "at": ["TauCetiRoadmap/Alpha/README.md:9"]}, graph["edges"])
        self.assertEqual(set(graph), {"units", "edges", "holds", "set_aside", "cycles", "unresolved"})
        # a cycle among a goal's items that nothing sets aside fails, naming its edges; an exception that is
        # not a stated dependency fails; with the edge set aside the check passes and the diagnostics list it
        alpha = root / "TauCetiRoadmap" / "Alpha" / "README.md"
        alpha.write_text(alpha.read_text(encoding="utf-8").replace("### 1.1 First\n", "### 1.1 First\n\n*Needs:* 1.2.\n"),
                         encoding="utf-8")
        code, output = run("--fix")
        self.assertEqual(code, gg.PROBLEMS_ONLY, output)
        self.assertIn("goals/Small.toml: a cycle among its items that goals/cycle-exceptions.toml does not break: "
                      "Alpha.1.1 -> Alpha.1.2 -> Alpha.1.1", output)
        exceptions = root / "goals" / gg.EXCEPTIONS
        exceptions.write_text(gg.exceptions_text([("Alpha.1.1", "Alpha.1.2"), ("Alpha.1.1", "Gamma.2.1")]),
                              encoding="utf-8")
        code, output = run("--fix")
        self.assertEqual(code, gg.PROBLEMS_ONLY, output)
        self.assertIn("`Alpha.1.1` needs `Gamma.2.1` is not a stated dependency of the goal Small", output)
        exceptions.write_text(gg.exceptions_text([("Alpha.1.1", "Alpha.1.2")]), encoding="utf-8")
        code, output = run("--fix")
        self.assertEqual(code, 0, output)
        code, output = run()
        self.assertEqual(code, 0, output)
        self.assertIn("- `Alpha.1.1` needs `Alpha.1.2` (TauCetiRoadmap/Alpha/README.md:7). Goals: Small.",
                      (root / "goals" / gg.DIAGNOSTICS).read_text(encoding="utf-8"))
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
        for name in ("gen_goals.py", "gen_umbrella.py", "roadmap_ids.py", "section_fingerprints.py"):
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
    def fingerprints(self, root: pathlib.Path, stem: str) -> dict[str, str]:
        return {slug: i["fp"] for slug, i in self.items(self.generate(root, stem)).items()}

    def test_fingerprints(self) -> None:
        readme = FINGERPRINTED
        root = self.tree("fp", {"Fp": readme}, goals={"All": goal(("Fp", None))})
        lean = root / "TauCetiRoadmap" / "Fp" / "Suggested.lean"
        lean.write_text(SUGGESTED, encoding="utf-8")
        path = root / "TauCetiRoadmap" / "Fp" / "README.md"
        first = self.fingerprints(root, "All")
        self.assertEqual(sorted(first), ["Fp.1.1", "Fp.1.2", "Fp.2.1", "Fp.2.2"])
        self.assertTrue(all(re.fullmatch(r"[0-9a-f]{12}", v) for v in first.values()), first)
        self.assertEqual(len(set(first.values())), 4)

        def after(old: str, new: str, text: str = readme) -> dict[str, str]:
            self.assertIn(old, text)
            path.write_text(text.replace(old, new), encoding="utf-8")
            try:
                return self.fingerprints(root, "All")
            finally:
                path.write_text(readme, encoding="utf-8")

        def changed(fps: dict[str, str]) -> list[str]:
            return sorted(s for s in first if fps[s] != first[s])

        # one section's text: its fingerprint alone
        self.assertEqual(changed(after("A unit of the ring.", "A unit of the ring, nonzero.")), ["Fp.1.2"])
        # the conventions: every one
        self.assertEqual(changed(after("Rings are commutative.", "Rings are commutative and noetherian.")),
                         sorted(first))
        # a layer's introduction or Dependencies: its sections
        self.assertEqual(changed(after("Units first.", "Units first, then norms.")), ["Fp.1.1", "Fp.1.2"])
        self.assertEqual(changed(after("Layer 1 throughout.", "Layer 1 throughout, §1.2 above all.")),
                         ["Fp.2.1", "Fp.2.2"])
        # line endings and white space at the end of lines do not count
        self.assertEqual(changed(after("\n", "  \r\n")), [])
        # the signature of a declaration a section names in code font
        lean.write_text(SUGGESTED.replace("(u : R) : u = u", "(u : R) (h : u ≠ 0) : u = u"), encoding="utf-8")
        self.assertEqual(changed(self.fingerprints(root, "All")), ["Fp.2.1"])
        lean.write_text(SUGGESTED.replace("rfl", "by rfl"), encoding="utf-8")
        self.assertEqual(changed(self.fingerprints(root, "All")), [])
        # fp is the generator's: it is not read back as a recorded clause
        items = root / "goals" / "All-items.md"
        items.write_text(self.generate(root, "All"), encoding="utf-8")
        self.assertEqual(gg.read_state(items)["Fp.1.1"], (" ", []))

    def test_fingerprints_of_lettered_layers(self) -> None:
        # a lettered layer's introduction and Dependencies are its sections' alone, and the opening material
        # ends at the first layer heading, lettered or not
        readme = "# Roadmap: lettered\n\nOpening.\n\n## Layer A: finite\n\nEvery object here is finite.\n\n" \
                 "### A.1 First\n\nA thing.\n\n### Dependencies\n\nNone.\n\n## Layer B: separable\n\n" \
                 "Every object here is separable.\n\n### B.1 Second\n\nAnother thing.\n\n## Layer 1: numbered\n\n" \
                 "### 1.1 Third\n\nA third thing.\n"
        root = self.tree("lettered", {"Let": readme}, goals={"All": goal(("Let", None))})
        path = root / "TauCetiRoadmap" / "Let" / "README.md"
        first = self.fingerprints(root, "All")
        self.assertEqual(sorted(first), ["Let.1.1", "Let.A.1", "Let.B.1"])

        def changed(old: str, new: str) -> list[str]:
            self.assertIn(old, readme)
            path.write_text(readme.replace(old, new), encoding="utf-8")
            try:
                fps = self.fingerprints(root, "All")
            finally:
                path.write_text(readme, encoding="utf-8")
            return sorted(s for s in first if fps[s] != first[s])

        self.assertEqual(changed("is separable.", "is Galois."), ["Let.B.1"])
        self.assertEqual(changed("is finite.", "is finite and flat."), ["Let.A.1"])
        self.assertEqual(changed("None.", "Layer 1."), ["Let.A.1"])
        self.assertEqual(changed("Opening.", "Opening, revised."), sorted(first))

    def test_lean_signatures(self) -> None:
        sigs = gg.lean_signatures(SUGGESTED)
        self.assertEqual(sorted(sigs), ["Fp.Unit.self_eq", "Fp.Wrapped", "Fp.norm", "Fp.unit_eq",
                                        "TopLevel.tail"])
        self.assertEqual(sigs["Fp.unit_eq"], ("namespace Fp\ntheorem unit_eq {R : Type} [CommRing R] (u : R) : u = u", 1))
        self.assertEqual(sigs["Fp.norm"][0], "namespace Fp\ndef norm (x : ℕ) (k : ℕ := 2) : ℕ")
        self.assertEqual(sigs["Fp.Wrapped"][0], "namespace Fp\nstructure Wrapped (R : Type) where\n  val : R")
        self.assertEqual(sigs["Fp.Unit.self_eq"][0], "namespace Fp\nlemma Unit.self_eq : True")
        self.assertEqual(sigs["TopLevel.tail"][0], "namespace Fp\ntheorem _root_.TopLevel.tail : True")
        # a name in code font names a declaration by a tail at least as long as the name it declares
        (self.base / "Fp").mkdir()
        (self.base / "Fp" / "Suggested.lean").write_text(SUGGESTED, encoding="utf-8")

        class Stub:
            rel = "Fp"
        _sigs, tails = gg.Fingerprints(self.base).lean(Stub())
        self.assertEqual(tails["Unit.self_eq"], ["Fp.Unit.self_eq"])
        self.assertEqual(tails["Fp.unit_eq"], tails["unit_eq"])
        self.assertNotIn("self_eq", tails)
        self.assertNotIn("tail", tails)
        # a `_root_` declaration writes its whole full name
        self.assertEqual(sigs["TopLevel.tail"][1], 2)
        self.assertEqual(tails["TopLevel.tail"], ["TopLevel.tail"])

    def test_lean_root_declaration_in_fingerprint(self) -> None:
        # a section that names a `_root_` declaration by its full name carries its statement, not its proof
        readme = "# Roadmap: lean\n\n## Layer 1: pins\n\n### 1.1 Full\n\n`TopLevel.tail` holds.\n\n" \
                 "### 1.2 Short\n\n`tail` holds.\n"
        lean = "namespace Fp\ntheorem _root_.TopLevel.tail (n : Nat) : n = n := rfl\nend Fp\n"
        root = self.tree("root-name", {"Lean": readme}, goals={"All": goal(("Lean", None))})
        path = root / "TauCetiRoadmap" / "Lean" / "Suggested.lean"
        path.write_text(lean, encoding="utf-8")
        first = self.fingerprints(root, "All")

        def changed(old: str, new: str) -> list[str]:
            self.assertIn(old, lean)
            path.write_text(lean.replace(old, new), encoding="utf-8")
            try:
                fps = self.fingerprints(root, "All")
            finally:
                path.write_text(lean, encoding="utf-8")
            return sorted(s for s in first if fps[s] != first[s])

        self.assertEqual(changed("(n : Nat)", "(n : Int)"), ["Lean.1.1"])
        self.assertEqual(changed(":= rfl", ":= by rfl"), [])

    def test_lean_obligation_in_fingerprint(self) -> None:
        # §1.1 names a theorem whose statement binds a `variable`, §1.2 a structure: a changed variable, an
        # added field or a new `open` changes the fingerprint of the section that names the declaration; a
        # proof, or a context command in a section already closed, does not
        readme = "# Roadmap: lean\n\n## Layer 1: pins\n\n### 1.1 Same\n\n`same` holds.\n\n### 1.2 Wrapped\n\n" \
                 "The structure `Same`.\n"
        lean = """import Mathlib

structure Same where
  val : Nat

section
variable {m : Nat}
end

variable {n : Nat}
theorem same : n = n := rfl

theorem other : True := by
  open Nat in
  trivial
"""
        root = self.tree("lean", {"Lean": readme}, goals={"All": goal(("Lean", None))})
        path = root / "TauCetiRoadmap" / "Lean" / "Suggested.lean"
        path.write_text(lean, encoding="utf-8")
        first = self.fingerprints(root, "All")

        def changed(old: str, new: str) -> list[str]:
            self.assertIn(old, lean)
            path.write_text(lean.replace(old, new), encoding="utf-8")
            try:
                fps = self.fingerprints(root, "All")
            finally:
                path.write_text(lean, encoding="utf-8")
            return sorted(s for s in first if fps[s] != first[s])

        self.assertEqual(changed("variable {n : Nat}", "variable {n : Int}"), ["Lean.1.1"])
        self.assertEqual(changed("  val : Nat\n", "  val : Nat\n  positive : val > 0\n"), ["Lean.1.2"])
        self.assertEqual(changed("  val : Nat\n", "  val : Int\n"), ["Lean.1.2"])
        self.assertEqual(changed("variable {n : Nat}\n", "variable {n : Nat}\nopen Real\n"), ["Lean.1.1"])
        self.assertEqual(changed("n = n := rfl", "n = n := by rfl"), [])
        self.assertEqual(changed("  open Nat in\n  trivial", "  exact trivial"), [])
        self.assertEqual(changed("variable {m : Nat}", "variable {m : Int}"), [])
        # a proof's wrapper whose `in` is on the next line is no context for the declarations after it
        for wrapper in ("open Nat\n ", "set_option maxRecDepth 600\n ", "open Nat renaming succ -> next",
                        "open Nat renaming succ → next, pred → prev", "open Nat hiding succ\n   pred"):
            lean = f"theorem seed : True := by\n  {wrapper} in trivial\n\ntheorem same : True := trivial\n"
            path.write_text(lean, encoding="utf-8")
            first = self.fingerprints(root, "All")
            self.assertEqual(changed(wrapper, wrapper.replace("Nat", "Int").replace("600", "700").replace("next", "after")), [])
            self.assertEqual(gg.lean_signatures(lean)["same"][0], "theorem same : True")
        # a command-level `open` stays context when a later command holds a wrapper of its own
        for later in ("#check (open Nat in 1)", "example := open Nat in 1", "open Nat in\nexample := 1",
                      "unseal foo in\n#check 1"):
            lean = f"open N1\n{later}\n\ntheorem same (x : T) : x = x := rfl\n"
            path.write_text(lean, encoding="utf-8")
            first = self.fingerprints(root, "All")
            self.assertEqual(changed("open N1", "open N2"), ["Lean.1.1"], later)
        # a command that ends in `in` scopes the command after it and no later one
        for wrapper, after in (("open N1 in", "theorem earlier (x : T) : x = x := rfl"),
                               ("open N1 in\nset_option maxRecDepth 600 in", "theorem earlier : True := trivial"),
                               ("variable (y : N1) in", "theorem earlier : y = y := rfl"),
                               ("open N1 in", "example : T := 1"), ("open N1 in", "instance : Inhabited T := ⟨1⟩")):
            lean = f"{wrapper}\n{after}\n\ntheorem same : True := trivial\n\n{wrapper}\ntheorem other : True := trivial\n"
            path.write_text(lean, encoding="utf-8")
            first = self.fingerprints(root, "All")
            self.assertEqual(changed(wrapper + "\n" + after, wrapper.replace("N1", "N2") + "\n" + after), [], wrapper + after)
            self.assertEqual(gg.lean_signatures(lean)["same"][0], "theorem same : True")
            self.assertEqual(gg.lean_signatures(lean)["other"][0], wrapper + "\ntheorem other : True")
        # an `example`, a `#check` or another command that gives no signature ends the command before it, a
        # context command, a scope or a structure, and is in no signature
        for lean, old, new, full, sig in (
                ("variable {n : Nat}\nexample : True := trivial\ntheorem same : n = n := rfl\n",
                 "trivial", "by trivial", "same", "variable {n : Nat}\ntheorem same : n = n"),
                ("open Nat\n@[simp] example : True :=\n  trivial\n\ntheorem same : True := trivial\n",
                 "  trivial\n\n", "  by trivial\n\n", "same", "open Nat\ntheorem same : True"),
                ("section\nvariable {n : Nat}\n#check (1 : Nat)\ntheorem same : n = n := rfl\nend\n",
                 "(1 : Nat)", "(2 : Nat)", "same", "section\nvariable {n : Nat}\ntheorem same : n = n"),
                ("namespace N\nexample : True := trivial\ntheorem same : True := rfl\nend N\n",
                 "trivial", "by trivial", "N.same", "namespace N\ntheorem same : True"),
                ("structure Same where\n  val : Nat\nexample : Same := ⟨1⟩\n",
                 "⟨1⟩", "⟨2⟩", "Same", "structure Same where\n  val : Nat")):
            path.write_text(lean, encoding="utf-8")
            first = self.fingerprints(root, "All")
            self.assertEqual(changed(old, new), [], lean)
            self.assertEqual(gg.lean_signatures(lean)[full][0], sig)
        # a `mutual` block's `end` closes the block, not the section around it
        lean = "namespace Demo\nsection\nvariable {n : Nat}\nmutual\ndef f : Nat → Nat\n  | 0 => 0\n  | k + 1 => g k\n" \
               "def g : Nat → Nat\n  | 0 => 0\n  | k + 1 => f k\nend\ntheorem same : n = n := rfl\nend\nend Demo\n"
        path.write_text(lean, encoding="utf-8")
        first = self.fingerprints(root, "All")
        self.assertEqual(changed("variable {n : Nat}", "variable {n : Int}"), ["Lean.1.1"])
        self.assertEqual(gg.lean_signatures(lean)["Demo.same"][0],
                         "namespace Demo\nsection\nvariable {n : Nat}\ntheorem same : n = n")
        # the same inside an indented namespace: a context command after a declaration at its indentation is
        # in scope for the next one, while a tactic block's `open ... in`, indented past its theorem, is not
        lean = """import Mathlib

namespace Demo
  theorem seed : True := trivial
  variable {n : Nat}
  theorem same : n = n := rfl

  theorem other : True := by
    open Nat in
    trivial
end Demo
"""
        path.write_text(lean, encoding="utf-8")
        first = self.fingerprints(root, "All")
        self.assertEqual(changed("variable {n : Nat}", "variable {n : Int}"), ["Lean.1.1"])
        self.assertEqual(changed("n = n := rfl", "n = n := by rfl"), [])
        self.assertEqual(changed("    open Nat in\n    trivial", "    exact trivial"), [])
        self.assertEqual(gg.lean_signatures(lean)["Demo.same"][0],
                         "namespace Demo\n  variable {n : Nat}\n  theorem same : n = n")
        # a context command indented deeper than the command before it, or than column zero, is still in scope
        for lean in ("  variable {n : Nat}\n  theorem same : n = n := rfl\n",
                     "namespace Demo\ntheorem seed : True := trivial\n  variable {n : Nat}\n"
                     "  theorem same : n = n := rfl\nend Demo\n"):
            path.write_text(lean, encoding="utf-8")
            first = self.fingerprints(root, "All")
            self.assertEqual(changed("variable {n : Nat}", "variable {n : Int}"), ["Lean.1.1"])

    def test_lean_headers_with_priority_or_visibility(self) -> None:
        # an instance's priority before its name, and `public`, leave the declaration named
        readme = "# Roadmap: lean\n\n## Layer 1: pins\n\n### 1.1 Huber\n\n`IsAdicRing.isHuberRing` holds.\n\n" \
                 "### 1.2 Same\n\n`same` holds.\n"
        lean = """namespace IsAdicRing
instance (priority := 100) isHuberRing [IsAdicRing A] : IsHuberRing A := by
  exact inferInstance
end IsAdicRing

public theorem same (n : Nat) : n = n := rfl
"""
        sigs = gg.lean_signatures(lean)
        self.assertEqual(sigs["IsAdicRing.isHuberRing"][0], "namespace IsAdicRing\n"
                         "instance (priority := 100) isHuberRing [IsAdicRing A] : IsHuberRing A")
        self.assertEqual(sigs["same"][0], "public theorem same (n : Nat) : n = n")
        root = self.tree("headers", {"Lean": readme}, goals={"All": goal(("Lean", None))})
        path = root / "TauCetiRoadmap" / "Lean" / "Suggested.lean"
        path.write_text(lean, encoding="utf-8")
        first = self.fingerprints(root, "All")

        def changed(old: str, new: str) -> list[str]:
            self.assertIn(old, lean)
            path.write_text(lean.replace(old, new), encoding="utf-8")
            try:
                fps = self.fingerprints(root, "All")
            finally:
                path.write_text(lean, encoding="utf-8")
            return sorted(s for s in first if fps[s] != first[s])

        self.assertEqual(changed("[IsAdicRing A] :", "[IsAdicRing A] [IsNoetherianRing A] :"), ["Lean.1.1"])
        self.assertEqual(changed("exact inferInstance", "infer_instance"), [])
        self.assertEqual(changed("(n : Nat)", "(n : Int)"), ["Lean.1.2"])

    def test_umbrella_and_goal_share_fingerprints(self) -> None:
        # an umbrella's target list and a goal's items file give one section one fingerprint, under one rule
        root = self.tree("shared-fp", {"Fp": FINGERPRINTED}, goals={"All": goal(("Fp", None))})
        (root / "TauCetiRoadmap" / "Fp" / "Suggested.lean").write_text(SUGGESTED, encoding="utf-8")
        (root / "umbrellas").mkdir()
        (root / "umbrellas" / "U.toml").write_text('root = "Fp"\n', encoding="utf-8")
        umbrella = gg.gu.Goal(gg.gu.Tree(root), root / "umbrellas" / "U.toml", {"root": "Fp"}).targets_text()
        self.assertIn(gg.FP_RULE_LINE, umbrella.splitlines())
        from_umbrella = {slug: i["fp"] for slug, i in self.items(umbrella).items()}
        self.assertEqual(sorted(from_umbrella), ["Fp.1.1", "Fp.1.2", "Fp.2.1", "Fp.2.2"])
        self.assertEqual(from_umbrella, self.fingerprints(root, "All"))
        # read back, the umbrella's `fp:` is the generator's clause, not a recorded one
        (root / "umbrellas" / "U-targets.md").write_text(umbrella, encoding="utf-8")
        self.assertEqual(gg.gu.read_state(root / "umbrellas" / "U-targets.md")["Fp.1.1"], (" ", []))

    def test_changed(self) -> None:
        root = self.tree("changed", {"Fp": FINGERPRINTED, "Alpha": SUPPLIERS["Alpha"]}, goals={})
        (root / "TauCetiRoadmap" / "Fp" / "Suggested.lean").write_text(SUGGESTED, encoding="utf-8")
        git = ["git", "-C", str(root), "-c", "user.name=t", "-c", "user.email=t@example.invalid"]
        subprocess.run(git + ["init", "-q"], check=True)
        subprocess.run(git + ["add", "-A"], check=True)
        subprocess.run(git + ["commit", "-qm", "base"], check=True)
        path = root / "TauCetiRoadmap" / "Fp" / "README.md"
        # §1.2 renumbered to §1.3 under a new §1.2; §2.2 removed; §2.1 edited
        path.write_text(FINGERPRINTED.replace("### 1.2 Units\n", "### 1.2 Ideals of the ring\n\nIdeals.\n\n"
                                              "### 1.3 Units\n")
                        .replace("### 2.2 Norms of units\n\nNorms.\n", "")
                        .replace("`unit_eq` holds.", "`unit_eq` holds, and more."), encoding="utf-8")
        found = gg.changed_sections(*(gg.GoalTree(r, strict=False) for r in (self.checkout(root), root)))
        text = "\n".join(found)
        self.assertEqual(found[0], "- TauCetiRoadmap/Fp")
        self.assertIn("`Fp.1.2` (TauCetiRoadmap/Fp/README.md:15): reassigned, “Units” → “Ideals of the ring”; "
                      "that title is now `Fp.1.3`", text)
        self.assertIn("`Fp.2.2` (TauCetiRoadmap/Fp/README.md:", text)
        self.assertIn("removed (was “Norms of units”)", text)
        self.assertRegex(text, r"`Fp\.2\.1` \(TauCetiRoadmap/Fp/README\.md:\d+\): fp [0-9a-f]{12} → [0-9a-f]{12}, "
                               r"changed: own text\n")
        self.assertNotIn("Alpha", text)
        self.assertNotIn("Fp.1.1", text)
        # the command reads BASE from the repository; a title edited, not replaced, is a change, not a reassignment
        path.write_text(FINGERPRINTED.replace("### 1.2 Units", "### 1.2 Units of the ring")
                        .replace("Rings are commutative.", "Rings are commutative and reduced."), encoding="utf-8")
        run = self.command(root)
        code, output = run("--changed", "HEAD")
        self.assertEqual(code, 0, output)
        self.assertIn("  - the opening material changed: every fingerprint of Fp changes\n", output)
        self.assertIn("changed: own text; title “Units” → “Units of the ring”", output)
        self.assertNotIn("reassigned", output)
        code, output = run("--changed", "no-such-commit")
        self.assertEqual(code, 1, output)

    def test_validate(self) -> None:
        # `--validate BASE` fails on what a change makes invalid, and not on generated files gone stale or on a
        # problem BASE already has
        alpha = "# Roadmap: alpha\n\n### 1.1 First\n\n*Needs:* Beta §1.1; Beta §8.8.\n\n### 1.2 Second\n"
        beta = "# Roadmap: beta\n\n### 1.1 Base\n"
        root = self.tree("validate", {"Alpha": alpha, "Beta": beta}, goals={"G": goal(("Alpha", ["1.1"]))})
        run = self.command(root)
        self.assertEqual(run("--fix")[0], 0)
        git = ["git", "-C", str(root), "-c", "user.name=t", "-c", "user.email=t@example.invalid"]
        subprocess.run(git + ["init", "-q"], check=True)
        subprocess.run(git + ["add", "-A"], check=True)
        subprocess.run(git + ["commit", "-qm", "base"], check=True)
        readme = root / "TauCetiRoadmap" / "Alpha" / "README.md"

        def validate(text: str) -> tuple[int, str]:
            readme.write_text(text, encoding="utf-8")
            try:
                return run("--validate", "HEAD")
            finally:
                readme.write_text(alpha, encoding="utf-8")

        self.assertEqual(run("--validate", "HEAD"), (0, "The goals are valid, and no item is newly held against "
                                                         "HEAD.\n"))
        # an edit that leaves the items file stale: the check fails, validation does not
        code, output = validate(alpha.replace("### 1.1 First\n", "### 1.1 First\n\nMore text.\n"))
        self.assertEqual(code, 0, output)
        readme.write_text(alpha.replace("### 1.1 First\n", "### 1.1 First\n\nMore text.\n"), encoding="utf-8")
        self.assertIn("goals/G-items.md: differs from the generated file", run()[1])
        readme.write_text(alpha, encoding="utf-8")
        # a newly unresolved reference; the one BASE has (Beta §8.8) is not new
        code, output = validate(alpha.replace("*Needs:* Beta §1.1;", "*Needs:* Beta §9.9;"))
        self.assertEqual(code, 1, output)
        self.assertIn("  - G: `Alpha.1.1`: unresolved reference Beta §9.9\n", output)
        self.assertNotIn("§8.8", output)
        # a root that no longer resolves, and a cycle nothing sets aside
        code, output = validate(alpha.replace("### 1.1 First", "### 1.3 First"))
        self.assertEqual(code, 1, output)
        self.assertIn("  - new: goals/G.toml: root Alpha: TauCetiRoadmap/Alpha/README.md defines no section or "
                      "layer '1.1'", output)
        code, output = validate(alpha.replace("*Needs:* Beta §1.1;", "*Needs:* 1.2; Beta §1.1;") + "\n*Needs:* 1.1.\n")
        self.assertEqual(code, 1, output)
        self.assertIn("new: goals/G.toml: a cycle among its items", output)
        # a new goal that holds an item for a reference BASE already could not resolve is not newly invalid
        (root / "goals" / "H.toml").write_text(goal(("Alpha", ["1.1"])), encoding="utf-8")
        self.assertEqual(run("--validate", "HEAD")[0], 0)
        (root / "goals" / "H.toml").unlink()
        # without BASE, every problem fails it
        readme.write_text(alpha.replace("### 1.1 First", "### 1.3 First"), encoding="utf-8")
        self.assertEqual(run("--validate")[0], 1)
        readme.write_text(alpha, encoding="utf-8")
        # a supplier deleted: what cited it is newly held
        shutil.rmtree(root / "TauCetiRoadmap" / "Beta")
        code, output = run("--validate", "HEAD")
        self.assertEqual(code, 1, output)
        self.assertIn("  - G: `Alpha.1.1`: unresolved reference Beta §1.1\n", output)
        # a citation of a roadmap no commit has, in canonical form, is newly unresolved too
        subprocess.run(git + ["checkout", "-q", "--", "."], check=True)
        code, output = validate(alpha.replace("*Needs:* Beta §1.1;", "*Needs:* Beta §1.1; MissingRoadmap §1.1;"))
        self.assertEqual(code, 1, output)
        self.assertIn("  - G: `Alpha.1.1`: unresolved reference MissingRoadmap §1.1\n", output)
        # so is one of a single word or an acronym under the package prefix
        for name, ident in (("Missing", "1.1"), ("PDE", "1.1"), ("Missing", "P1.18")):
            code, output = validate(alpha.replace("*Needs:* Beta §1.1;",
                                                  f"*Needs:* Beta §1.1; TauCetiRoadmap.{name} §{ident};"))
            self.assertEqual(code, 1, output)
            self.assertIn(f"  - G: `Alpha.1.1`: unresolved reference {name} §{ident}\n", output)

    def test_validate_compares_the_section(self) -> None:
        # a reference BASE could not resolve exempts a hold only where that section was held for it at BASE
        alpha = "# Roadmap: alpha\n\nFor background, see Beta §9.9.\n\n### 1.1 First\n\n### 1.2 Second\n\n" \
                "*Needs:* Beta §7.7.\n"
        root = self.tree("validate-section", {"Alpha": alpha, "Beta": "# Roadmap: beta\n\n### 1.1 Base\n"},
                         goals={"G": goal(("Alpha", ["1.1"]))})
        run = self.command(root)
        self.assertEqual(run("--fix")[0], 0)
        git = ["git", "-C", str(root), "-c", "user.name=t", "-c", "user.email=t@example.invalid"]
        subprocess.run(git + ["init", "-q"], check=True)
        subprocess.run(git + ["add", "-A"], check=True)
        subprocess.run(git + ["commit", "-qm", "base"], check=True)
        readme = root / "TauCetiRoadmap" / "Alpha" / "README.md"
        # cited in prose, needed by another section, mentioned nowhere: each is newly held in §1.1
        for ident in ("9.9", "7.7", "8.8"):
            readme.write_text(alpha.replace("### 1.1 First\n", f"### 1.1 First\n\n*Needs:* Beta §{ident}.\n"),
                              encoding="utf-8")
            code, output = run("--validate", "HEAD")
            self.assertEqual(code, 1, output)
            self.assertIn(f"  - G: `Alpha.1.1`: unresolved reference Beta §{ident}\n", output)
        readme.write_text(alpha, encoding="utf-8")
        # a new goal that brings in §1.2, held at BASE for its own need, is not newly held
        (root / "goals" / "H.toml").write_text(goal(("Alpha", ["1.2"])), encoding="utf-8")
        self.assertEqual(run("--validate", "HEAD"), (0, "The goals are valid, and no item is newly held against "
                                                         "HEAD.\n"))

    def list_formats(self) -> tuple[pathlib.Path, pathlib.Path]:
        """A tree whose goal Work, a work list, has saved marks and a `partial:` clause, a held item, an edge set
        aside, an operator's clause and an archived root; and its items file, regenerated in format 1 by the
        scripts copied into the tree."""
        route = "# Roadmap: route\n\n### 1.1 A\n\n*Needs:* 1.2 or 1.3; Alpha §1.2.\n\n### 1.2 B\n\n" \
                "*Needs:* 1.1.\n\n### 1.3 C\n\n### 1.4 D\n\n*Needs:* 1.3 or 1.2.\n"
        alpha = SUPPLIERS["Alpha"].replace("### 1.1 First\n", "### 1.1 First\n\n*Needs:* 1.2.\n")
        root = self.tree("formats", {**SUPPLIERS, "Alpha": alpha, "Route": route}, {"Lattices": LATTICES_OLD},
                         {"Work": goal(("Route", None), ("LatticesWithForms", None), assignable=True),
                          "Read": goal(("Route", ["1.1"]))},
                         {"Completed/Lattices": 'topic = "math.NT"\nid = "LatticesWithForms"\n'})
        (root / "goals" / gg.EXCEPTIONS).write_text(gg.exceptions_text([("Alpha.1.1", "Alpha.1.2")]), encoding="utf-8")
        run = self.command(root)
        items_path = root / "goals" / "Work-items.md"
        self.assertEqual(run("--fix")[0], 0)
        text = items_path.read_text(encoding="utf-8")
        for was, now in (("[ ] `Alpha.1.1`", "[~] `Alpha.1.1`"), ("[ ] `Alpha.1.2`", "[x] `Alpha.1.2`"),
                         ("[~] `Route.1.1`", "[x] `Route.1.1`"),
                         ("§1.3 C (", "§1.3 C (note: read twice; partial: #3; ")):
            self.assertIn(was, text)
            text = text.replace(was, now)
        items_path.write_text(text, encoding="utf-8")
        self.assertEqual(run("--fix")[0], 0)
        return root, items_path

    def test_list_format_1_is_what_is_written(self) -> None:
        # the digest is of the file that the generator wrote for this tree before it could write format 2: while
        # LIST_FORMAT is 1 not a byte may differ. A change to format 1's own text updates it
        self.assertEqual(gg.LIST_FORMAT, 1)
        _root, items_path = self.list_formats()
        text = items_path.read_text(encoding="utf-8")
        self.assertEqual({s: i["mark"] for s, i in self.items(text).items()},
                         {"Alpha.1.1": "~", "Alpha.1.2": "x", "Route.1.1": "x", "Route.1.2": " ", "Route.1.3": " ",
                          "Route.1.4": "~", "LatticesWithForms.1.1": "x", "LatticesWithForms.1.2": "x"})
        self.assertIn("(note: read twice; partial: #3; fp: ", text)
        self.assertEqual(hashlib.sha256(text.encode("utf-8")).hexdigest(),
                         "ee06f23f3e0b24e45b95ccc72d8dc9ed9f771c15ff21c461414be1f8be3b3e20")

    def test_list_format_2_saves_no_completion(self) -> None:
        root, items_path = self.list_formats()
        before = self.items(items_path.read_text(encoding="utf-8"))
        script = root / ".github" / "scripts" / "gen_goals.py"
        source = script.read_text(encoding="utf-8")
        self.assertEqual(source.count("\nLIST_FORMAT = 1\n"), 1)
        script.write_text(source.replace("\nLIST_FORMAT = 1\n", "\nLIST_FORMAT = 2\n"), encoding="utf-8")

        def run(*args: str) -> tuple[int, str]:
            r = subprocess.run([sys.executable, "-B", str(script), *args], capture_output=True, text=True)
            return r.returncode, r.stdout + r.stderr
        # what is dropped is named, by the check before and by the command that drops it
        for args, status in (((), 1), (("--fix",), 0)):
            code, output = run(*args)
            self.assertEqual(code, status, output)
            for dropped in ("Alpha.1.1 [~]", "Alpha.1.2 [x]", "Route.1.1 [x]", "Route.1.3 [ ] (partial: #3)"):
                self.assertIn(f"goals/Work-items.md: {dropped} is saved state, which list format 2 does not have; it is "
                              "dropped", output)
            self.assertNotIn("LatticesWithForms.1.1 [", output)
        text = items_path.read_text(encoding="utf-8")
        self.assertEqual(text.splitlines()[1:3], ["<!-- tauceti-targets:v2 -->", "<!-- fingerprint-rule: 1 -->"])
        self.assertEqual(worker_read(text, 2)[1], [])
        self.assertEqual(worker_read(text)[1], ["no target-list marker"])      # an older worker stops
        items = self.items(text)
        self.assertEqual({s: (i["mark"], "held" in i["clauses"], "archived" in i["clauses"]) for s, i in items.items()},
                         {"Alpha.1.1": (" ", False, False), "Alpha.1.2": (" ", False, False),
                          "Route.1.1": ("~", True, False), "Route.1.2": (" ", False, False),
                          "Route.1.3": (" ", False, False), "Route.1.4": ("~", True, False),
                          "LatticesWithForms.1.1": ("x", False, True), "LatticesWithForms.1.2": ("x", False, True)})
        self.assertNotIn("partial:", text)
        self.assertEqual(items["Route.1.3"]["clauses"]["note"], "read twice")
        self.assertNotIn("A recorded `[x]`", text)
        for part in ("fp", "needs", "area", "desc"):
            self.assertEqual({s: i[part] for s, i in items.items()}, {s: i[part] for s, i in before.items()}, part)
        # a goal that is not assignable has no marker in either format
        self.assertNotIn("tauceti-targets", (root / "goals" / "Read-items.md").read_text(encoding="utf-8"))
        self.assertEqual(run()[0], 0)
        self.assertEqual(run("--fix"), (0, ""))
        # a goal that no longer resolves loses the marker of either format
        (root / "goals" / "Work.toml").write_text(goal(("Omega", None), assignable=True), encoding="utf-8")
        self.assertEqual(run("--fix")[0], gg.PROBLEMS_ONLY)
        self.assertNotIn("tauceti-targets", items_path.read_text(encoding="utf-8"))

    def test_saved_state_of_an_item_that_leaves_the_goal_is_named_in_either_format(self) -> None:
        # the goal loses the items in the regeneration that also changes the format
        for fmt in gg.LIST_MARKERS:
            with self.subTest(list_format=fmt):
                root = self.tree(f"leaves{fmt}", {"Alpha": SUPPLIERS["Alpha"]}, goals={"G": goal(("Alpha", None))})
                run = self.command(root)
                self.assertEqual(run("--fix")[0], 0)
                items_path = root / "goals" / "G-items.md"
                text = items_path.read_text(encoding="utf-8")
                for was, now in (("[ ] `Alpha.1.2` — §1.2 Base (", "[x] `Alpha.1.2` — §1.2 Base (partial: #17; "),
                                 ("[ ] `Alpha.9.1`", "[~] `Alpha.9.1`")):
                    self.assertIn(was, text)
                    text = text.replace(was, now)
                items_path.write_text(text, encoding="utf-8")
                script = root / ".github" / "scripts" / "gen_goals.py"
                script.write_text(script.read_text(encoding="utf-8").replace(
                    "\nLIST_FORMAT = 1\n", f"\nLIST_FORMAT = {fmt}\n"), encoding="utf-8")
                (root / "goals" / "G.toml").write_text(goal(("Alpha", ["1.1"])), encoding="utf-8")
                for args, status in (((), 1), (("--fix",), 0)):
                    code, output = run(*args)
                    self.assertEqual(code, status, output)
                    for dropped in ("Alpha.1.2 [x] (partial: #17)", "Alpha.9.1 [~]"):
                        self.assertEqual(output.count(f"goals/G-items.md: {dropped} is no longer an item; what the file "
                                                      "recorded for it is dropped"), 1, output)
                self.assertEqual(list(self.items(items_path.read_text(encoding="utf-8"))), ["Alpha.1.1"])
                self.assertEqual(run("--fix"), (0, ""))

    def test_a_mark_recorded_before_archival_is_named(self) -> None:
        # Alpha is archived in the regeneration that also changes the format: its items become `[x]` by archival, and
        # the marks a list had saved for them are named all the same; once the generator wrote the `[x]`, it is not
        root = self.tree("archived-mark", {"Alpha": SUPPLIERS["Alpha"]}, goals={"G": goal(("Alpha", None))})
        run = self.command(root)
        self.assertEqual(run("--fix")[0], 0)
        items_path = root / "goals" / "G-items.md"
        text = items_path.read_text(encoding="utf-8")
        for was, now in (("[ ] `Alpha.1.1`", "[~] `Alpha.1.1`"), ("[ ] `Alpha.1.2`", "[x] `Alpha.1.2`")):
            self.assertIn(was, text)
            text = text.replace(was, now)
        items_path.write_text(text, encoding="utf-8")
        self.assertEqual(run()[0], 0)
        (root / "Completed").mkdir()
        shutil.move(root / "TauCetiRoadmap" / "Alpha", root / "Completed" / "Alpha")
        script = root / ".github" / "scripts" / "gen_goals.py"
        script.write_text(script.read_text(encoding="utf-8").replace("\nLIST_FORMAT = 1\n", "\nLIST_FORMAT = 2\n"),
                          encoding="utf-8")
        for args, status in (((), 1), (("--fix",), 0)):
            code, output = run(*args)
            self.assertEqual(code, status, output)
            for dropped in ("Alpha.1.1 [~]", "Alpha.1.2 [x]"):
                self.assertEqual(output.count(f"goals/G-items.md: {dropped} is saved state, which list format 2 does not "
                                              "have; it is dropped"), 1, output)
            self.assertNotIn("Alpha.9.1", output)                    # nothing was recorded for it
        self.assertEqual({(i["mark"], i["clauses"].get("archived")) for i in
                          self.items(items_path.read_text(encoding="utf-8")).values()}, {("x", "Completed/Alpha")})
        self.assertEqual(run(), (0, "Goals in sync: G (3 items).\n"))
        self.assertEqual(run("--fix"), (0, ""))

    def test_the_marker_line_is_the_only_marker_a_worker_finds(self) -> None:
        # a worker looks for a marker anywhere in the file: one that a goal's description or a recorded clause
        # holds, whatever its spacing or its line breaks, is written without its delimiters (a title loses it whole)
        v1, v2 = "<!-- tauceti-targets:v1 -->", "<!--tauceti-targets:v2-->"
        nested = "<!-- <!-- tauceti-targets:v1 --> -->"
        about = f"This goal used to carry {v1}, then {v2}, <!--\\n  tauceti-targets:v1\\n--> or {nested}."
        title = f"### 1.1 First {v1}\n"
        alpha = SUPPLIERS["Alpha"].replace("### 1.1 First\n", title)
        for fmt in gg.LIST_MARKERS:
            with self.subTest(list_format=fmt):
                other = 3 - fmt
                work = goal(("Alpha", None), description=about, assignable=True)
                root = self.tree(f"markers{fmt}", {"Alpha": alpha}, goals={
                    "Work": work, "Read": goal(("Alpha", ["1.2"]), description=about)})
                (root / "umbrellas").mkdir()
                (root / "umbrellas" / "U.toml").write_text(f'description = "About {v2}."\nroot = "Alpha"\n',
                                                           encoding="utf-8")
                run = self.command(root)
                scripts = root / ".github" / "scripts"
                script = scripts / "gen_goals.py"
                script.write_text(script.read_text(encoding="utf-8").replace(
                    "\nLIST_FORMAT = 1\n", f"\nLIST_FORMAT = {fmt}\n"), encoding="utf-8")

                def umbrella(*args: str) -> int:
                    return subprocess.run([sys.executable, "-B", str(scripts / "gen_umbrella.py"), *args],
                                          capture_output=True).returncode
                work_items, read_items = (root / "goals" / f"{g}-items.md" for g in ("Work", "Read"))
                targets = root / "umbrellas" / "U-targets.md"
                self.assertEqual(umbrella("--fix"), 0)
                note = targets.read_text(encoding="utf-8")
                self.assertEqual(note.count("§1.2 Base (fp: "), 1)
                targets.write_text(note.replace("§1.2 Base (fp: ", f"§1.2 Base (note: was {v1}; fp: "), encoding="utf-8")
                # what publish_lists.sh runs: the lists agree on the clause, and a second run changes nothing
                self.assertEqual((umbrella("--fix"), run("--fix")[0], umbrella(), run()[0]), (0, 0, 0, 0))
                text = work_items.read_text(encoding="utf-8")
                self.assertEqual(text.splitlines()[1:3], [gg.LIST_MARKERS[fmt], "<!-- fingerprint-rule: 1 -->"])
                self.assertEqual(markers(text), [str(fmt)])
                loaded, problems = worker_read(text, fmt)
                self.assertEqual((sorted(loaded), problems), (["Alpha.1.1", "Alpha.1.2", "Alpha.9.1"], []))
                self.assertEqual(worker_read(text, other)[1], ["no target-list marker"])
                self.assertIn("Goal: This goal used to carry tauceti-targets:v1, then tauceti-targets:v2, "
                              "tauceti-targets:v1 or tauceti-targets:v1.", " ".join(text.split()))
                self.assertIn("`Alpha.1.1` — §1.1 First (fp: ", text)
                self.assertIn("(note: was tauceti-targets:v1; fp: ", text)
                self.assertEqual(markers(read_items.read_text(encoding="utf-8")), [])
                self.assertEqual(markers(targets.read_text(encoding="utf-8")), ["1"])
                self.assertIn("(note: was tauceti-targets:v1; fp: ", targets.read_text(encoding="utf-8"))

                # a goal that is refused is written with no marker
                readme = root / "TauCetiRoadmap" / "Alpha" / "README.md"
                readme.write_text(alpha.replace(title, title + "\n*Needs:* 1.2.\n"), encoding="utf-8")
                code, output = run("--fix")
                self.assertEqual(code, gg.PROBLEMS_ONLY, output)
                self.assertIn("refused while the goal has a cycle nothing sets aside", output)
                self.assertEqual(markers(work_items.read_text(encoding="utf-8")), [])
                readme.write_text(alpha, encoding="utf-8")
                self.assertEqual(run("--fix")[0], 0)
                self.assertEqual(markers(work_items.read_text(encoding="utf-8")), [str(fmt)])

                # a goal that no longer resolves loses every marker its list has, one in the text of a list that
                # another generator or a hand wrote included
                written = work_items.read_text(encoding="utf-8")
                (root / "goals" / "Work.toml").write_text(work.replace('"Alpha"', '"Omega"'), encoding="utf-8")
                for held in (v1, v2, "<!--\ntauceti-targets:v1 -->", nested):
                    for line in (gg.LIST_MARKERS[fmt] + "\n", ""):
                        work_items.write_text(written.replace(gg.LIST_MARKERS[fmt] + "\n", line).replace(
                            "This goal used to carry tauceti-targets:v1,", f"This goal used to carry {held},"),
                            encoding="utf-8")
                        code, output = run("--fix")
                        self.assertEqual(code, gg.PROBLEMS_ONLY, output)
                        self.assertIn("goals/Work-items.md loses its target-list marker", output)
                        text = work_items.read_text(encoding="utf-8")
                        self.assertEqual(markers(text), [])
                        self.assertEqual([worker_read(text, v)[1] for v in (1, 2)], [["no target-list marker"]] * 2)
                        self.assertIn("This goal used to carry tauceti-targets:v", text)
                        self.assertEqual(list(self.items(text)), list(self.items(written)))
                        code, output = run("--fix")
                        self.assertEqual((code, "wrote" in output, "loses its" in output),
                                         (gg.PROBLEMS_ONLY, False, False), output)

    def test_an_umbrella_s_saved_state_is_not_shown_in_format_2(self) -> None:
        # the umbrella's list keeps format 1 and what it saves, which the goal's list does not take
        root = self.tree("umbrella2", {"Alpha": SUPPLIERS["Alpha"]}, goals={"G": goal(("Alpha", None))})
        (root / "umbrellas").mkdir()
        (root / "umbrellas" / "U.toml").write_text('root = "Alpha"\n', encoding="utf-8")
        with mock.patch.object(gg, "LIST_FORMAT", 2):
            tree = gg.GoalTree(root)
            own = gg.gu.Goal(tree, root / "umbrellas" / "U.toml", {"root": "Alpha"}).targets_text()
            targets = root / "umbrellas" / "U-targets.md"
            targets.write_text(re.sub(r"- \[ \] (`Alpha\.1\.1`[^(]*\()", r"- [x] \1partial: #7; ", own), encoding="utf-8")
            goals, problems, _w, umbrellas, _u = gg.assess(root, gg.GoalTree(root), frozenset())
            self.assertEqual(problems, [])
            item = self.items(goals[0].text())["Alpha.1.1"]
            self.assertEqual((item["mark"], "partial" in item["clauses"]), (" ", False))
            self.assertRegex(umbrellas[0][0].targets_text(), r"- \[x\] `Alpha\.1\.1` — [^(]*\(partial: #7; ")
            self.assertIn(gg.gu.MARKER, umbrellas[0][0].targets_text())

    def test_assignable(self) -> None:
        # an assignable goal with a held route choice, a cycle set aside, an archived root and a recorded clause
        route = "# Roadmap: route\n\n### 1.1 A\n\n*Needs:* 1.2 or 1.3; Alpha §1.2.\n\n### 1.2 B\n\n" \
                "*Needs:* 1.1.\n\n### 1.3 C\n"
        alpha = SUPPLIERS["Alpha"].replace("### 1.1 First\n", "### 1.1 First\n\n*Needs:* 1.2.\n")
        work = goal(("Route", ["1.1", "1.2"]), ("LatticesWithForms", None), assignable=True)
        root = self.tree("assignable", {**SUPPLIERS, "Alpha": alpha, "Route": route}, {"Lattices": LATTICES_OLD},
                         {"Work": work}, {"Completed/Lattices": 'topic = "math.NT"\nid = "LatticesWithForms"\n'})
        exceptions = root / "goals" / gg.EXCEPTIONS
        exceptions.write_text(gg.exceptions_text([("Alpha.1.1", "Alpha.1.2")]), encoding="utf-8")
        run = self.command(root)
        items_path = root / "goals" / "Work-items.md"
        code, output = run("--fix")
        self.assertEqual(code, 0, output)
        items_path.write_text(items_path.read_text(encoding="utf-8").replace("§1.2 Base (", "§1.2 Base (partial: #3; "),
                              encoding="utf-8")
        code, output = run("--fix")
        self.assertEqual(code, 0, output)
        text = items_path.read_text(encoding="utf-8")
        self.assertEqual(text.splitlines()[1:3], ["<!-- tauceti-targets:v1 -->", "<!-- fingerprint-rule: 1 -->"])
        self.assertIn("This list is a work list: `tauceti work --goal Work`", text)
        self.assertNotIn("not yet a work list", text)
        loaded, problems = worker_read(text)
        self.assertEqual(problems, [])
        self.assertEqual(loaded["Route.1.1"][1:], (["Alpha.1.2"], ["held: route choice Route §1.2 or Route §1.3",
                                                                   loaded["Route.1.1"][2][1]]))
        self.assertIn("partial: #3", loaded["Alpha.1.2"][2])
        self.assertEqual(loaded["Alpha.1.1"][1], [])                  # the edge set aside is not a need
        self.assertNotIn("LatticesWithForms.1.1", loaded)             # under `## Completed/...`, skipped
        self.assertIn("\n## Completed/Lattices\n- [x] `LatticesWithForms.1.1`", text)
        self.assertEqual(sorted(loaded), ["Alpha.1.1", "Alpha.1.2", "Route.1.1", "Route.1.2"])

        def refused(why: str) -> None:
            code, output = run()
            self.assertEqual(code, 1, output)
            self.assertIn(f"goals/Work.toml: `assignable = true` is refused while the goal has {why}; its items file "
                          "carries no target-list marker until then", output)
            self.assertIn("goals/Work-items.md: differs from the generated file", output)
            code, output = run("--fix")
            self.assertEqual(code, gg.PROBLEMS_ONLY, output)
            self.assertEqual(worker_read(items_path.read_text(encoding="utf-8"))[1][:1], ["no target-list marker"])
            self.assertIn("not yet a work list", items_path.read_text(encoding="utf-8"))

        def passes() -> None:
            code, output = run("--fix")
            self.assertEqual(code, 0, output)
            self.assertEqual(worker_read(items_path.read_text(encoding="utf-8"))[1], [])

        # a cycle nothing sets aside
        exceptions.write_text(gg.exceptions_text([]), encoding="utf-8")
        refused("a cycle nothing sets aside")
        exceptions.write_text(gg.exceptions_text([("Alpha.1.1", "Alpha.1.2")]), encoding="utf-8")
        passes()
        # an exception the goal does not state
        exceptions.write_text(gg.exceptions_text([("Alpha.1.1", "Alpha.1.2"), ("Alpha.1.2", "Route.1.1")]),
                              encoding="utf-8")
        refused("an edge of goals/cycle-exceptions.toml it does not state")
        exceptions.write_text(gg.exceptions_text([("Alpha.1.1", "Alpha.1.2")]), encoding="utf-8")
        passes()
        # another list records other state for one of its sections
        (root / "goals" / "Other.toml").write_text(goal(("Alpha", ["1.2"])), encoding="utf-8")
        passes()
        other = root / "goals" / "Other-items.md"
        other.write_text(other.read_text(encoding="utf-8").replace("partial: #3", "partial: #4"), encoding="utf-8")
        refused("conflicting recorded state")
        other.unlink()
        (root / "goals" / "Other.toml").unlink()
        passes()
        # a root that no longer resolves: the list loses its marker
        (root / "goals" / "Work.toml").write_text(work.replace('"Route"', '"Omega"'), encoding="utf-8")
        code, output = run("--fix")
        self.assertEqual(code, gg.PROBLEMS_ONLY, output)
        self.assertIn("goals/Work.toml: `assignable = true` is refused while the goal does not resolve; "
                      "goals/Work-items.md loses its target-list marker", output)
        self.assertEqual(worker_read(items_path.read_text(encoding="utf-8"))[1][:1], ["no target-list marker"])
        # without `assignable`, nothing changes
        (root / "goals" / "Work.toml").write_text(work.replace("assignable = true\n", ""), encoding="utf-8")
        code, output = run("--fix")
        self.assertEqual(code, 0, output)
        self.assertIn("not yet a work list", items_path.read_text(encoding="utf-8"))
        (root / "goals" / "Work.toml").write_text(work.replace("assignable = true", 'assignable = "yes"'),
                                                  encoding="utf-8")
        code, output = run()
        self.assertIn("goals/Work.toml: `assignable` must be `true` or `false`", output)

    def test_assignable_unwritable(self) -> None:
        # an archived root moved to a directory whose name the `archived:` clause cannot hold: the list cannot be
        # written, validation says so, and the old list loses its marker
        root = self.tree("unwritable", {"Work": "# Roadmap: work\n\n### 1.1 One\n"},
                         {"Alpha": "# Roadmap: alpha\n\n### 1.1 Done\n"},
                         {"W": goal(("Work", None), ("Alpha", None), assignable=True)},
                         {"Completed/Alpha": 'topic = "math.NT"\nid = "Alpha"\n'})
        run = self.command(root)
        items_path = root / "goals" / "W-items.md"
        self.assertEqual(run("--fix")[0], 0)
        self.assertEqual(worker_read(items_path.read_text(encoding="utf-8"))[1], [])
        (root / "Completed" / "Alpha").rename(root / "Completed" / "Alpha (old)")
        refusal = ("goals/W.toml: `assignable = true` is refused while its items file cannot be written; "
                   "goals/W-items.md loses its target-list marker")
        code, output = run("--validate")
        self.assertEqual(code, 1, output)
        self.assertIn("holds a parenthesis or `;`", output)
        self.assertIn(refusal, output)
        code, output = run("--fix")
        self.assertEqual(code, 1, output)
        self.assertIn(refusal, output)
        self.assertEqual(worker_read(items_path.read_text(encoding="utf-8"))[1][:1], ["no target-list marker"])

    def test_assignable_keys(self) -> None:
        # `Fam.A1` names two sections across the lists: the assignable goal is refused, the other is not
        root = self.tree("keys-work", {"Fam": "# Roadmap: clash\n\n### A1 First\n### Aα1 Second\n"}, goals={
            "One": goal(("Fam", ["A1"]), assignable=True), "Two": goal(("Fam", ["Aα1"]))})
        code, output = self.command(root)("--fix")
        self.assertEqual(code, gg.PROBLEMS_ONLY, output)
        self.assertIn("goals/One.toml: `assignable = true` is refused while the goal has a worker key that names "
                      "two sections;", output)
        self.assertNotIn("Two.toml: `assignable", output)
        self.assertNotIn("tauceti-targets", (root / "goals" / "One-items.md").read_text(encoding="utf-8"))

    def test_clauses_read_back(self) -> None:
        # the worker reads an item's last parenthesis as its clauses: a clause holding one is refused
        root = self.tree("clauses", SUPPLIERS, goals={"Small": goal(("Alpha", ["1.2"]))})
        g = gg.GoalFile(gg.GoalTree(root), root / "goals" / "Small.toml")
        u = next(u for u, s in g.closure.slug.items() if s == "Alpha.1.2")
        g.closure.holds[u] = ["route choice (one of two)"]
        with self.assertRaises(gg.GoalError) as cm:
            g.text()
        self.assertIn("'route choice (one of two)' holds a parenthesis or `;`", str(cm.exception))
        g.closure.holds[u] = []
        g.closure.state["Alpha.1.2"] = (" ", ["note: a; b"])
        with self.assertRaises(gg.GoalError):
            g.text()

    def test_changed_follows_the_id_before_the_path(self) -> None:
        # Alpha is archived with its id and a strengthened §1.1, and a new roadmap takes its directory name:
        # the archived one is Alpha's successor, the new one is not
        alpha = SUPPLIERS["Alpha"]
        old = self.tree("ids-old", {"Alpha": alpha},
                        metadata={"TauCetiRoadmap/Alpha": 'topic = "math.NT"\nid = "OriginalAlpha"\n'})
        new = self.tree("ids-new", {"Alpha": alpha}, {"Alpha": alpha.replace("### 1.1 First\n", "### 1.1 First\n\nMore.\n")},
                        metadata={"TauCetiRoadmap/Alpha": 'topic = "math.NT"\nid = "NewAlpha"\n',
                                  "Completed/Alpha": 'topic = "math.NT"\nid = "OriginalAlpha"\n'})
        found = gg.changed_sections(*(gg.GoalTree(r, strict=False) for r in (old, new)))
        self.assertEqual(found[0], "- Completed/Alpha (was TauCetiRoadmap/Alpha)")
        self.assertRegex(found[1], r"^  - `OriginalAlpha\.1\.1` \(Completed/Alpha/README\.md:5\): fp [0-9a-f]{12} → "
                                   r"[0-9a-f]{12}, changed: own text$")
        self.assertEqual(len(found), 2, found)

    def checkout(self, root: pathlib.Path) -> pathlib.Path:
        out = self.base / "at-head"
        gg.checkout_at(root, "HEAD", out)
        return out

    def material_tree(self, name: str) -> pathlib.Path:
        """Fp (layer introductions, Dependencies, `Suggested.lean`), a lettered roadmap, a numbered item that
        only a citation names, and an archived roadmap beside its active namesake."""
        lettered = "# Roadmap: lettered\n\nOpening.\n\n## Layer A: finite\n\nEvery object here is finite.\n\n" \
                   "### A.1 First\n\nA thing.\n\n### Dependencies\n\nNone.\n"
        alpha = "# Roadmap: alpha\n\n## Layer 1: base\n\n### 1.1 First\n\n1. The first claim.\n" \
                "2. The second claim.\n\n### 1.2 Base\n\n*Needs:* 1.1.\n"
        client = "# Roadmap: client\n\n### 1.1 Uses\n\n*Needs:* Alpha §1.1.2.\n\n### 1.2 Other (C7)\n"
        root = self.tree(name, {"Fp": FINGERPRINTED, "Let": lettered, "Alpha": alpha, "Client": client,
                                "Lattices": LATTICES_NEW}, {"Lattices": LATTICES_OLD},
                         metadata={"Completed/Lattices": 'topic = "math.NT"\nid = "LatticesWithForms"\n'})
        (root / "TauCetiRoadmap" / "Fp" / "Suggested.lean").write_text(SUGGESTED, encoding="utf-8")
        return root

    def test_section_material(self) -> None:
        root = self.material_tree("material")
        tree = gg.GoalTree(root)

        def material(key: str) -> dict:
            return gg.section_material(tree, *gg.find_item(tree, key), "c0ffee")

        fp = material("Fp.2.1")
        self.assertEqual(fp["schema"], "tauceti-section-material/v1")
        self.assertEqual((fp["key"], fp["section"], fp["roadmap"], fp["roadmap_commit"], fp["title"], fp["line"]),
                         ("Fp.2.1", {"focus": "Fp", "id": "Fp.2.1"},
                          {"id": "Fp", "path": "TauCetiRoadmap/Fp", "archived": False}, "c0ffee", "Norms", 25))
        self.assertEqual(fp["text"], "### 2.1 Norms\n\n`unit_eq` holds.")
        self.assertEqual(fp["context"], {
            "opening": "# Roadmap: fingerprints\n\n## Conventions\n\nRings are commutative.",
            "layer_introduction": "## Layer 2: norms",
            "dependencies": "### Dependencies\n\nLayer 1 throughout."})
        self.assertEqual(fp["lean"], [{"name": "Fp.unit_eq", "signature": "namespace Fp\ntheorem unit_eq {R : Type} "
                                                                           "[CommRing R] (u : R) : u = u"}])
        self.assertEqual((fp["needs"], fp["held"], fp["pins_exhaustive"]), (["Fp.1.1", "Fp.1.2"], [], False))
        self.assertEqual([p["label"] for p in fp["parts"]], ["rule", "opening", "layer", "text", "lean Fp.unit_eq"])
        self.assertEqual((fp["fp_rule"], fp["fp_shown"]), (1, fp["fp"][:12]))
        items = self.items(gg.items_text(gg.Closure(tree, [(tree.roadmap("Fp"), None)]), "Fp", {"description": "d"}))
        self.assertEqual(items["Fp.2.1"]["fp"], fp["fp_shown"])
        # a section of a layer with an introduction of its own; a section under a lettered layer
        self.assertEqual(material("Fp.1.2")["context"]["layer_introduction"], "## Layer 1: units\n\nUnits first.")
        self.assertEqual(material("Let.A.1")["context"], {
            "opening": "# Roadmap: lettered\n\nOpening.",
            "layer_introduction": "## Layer A: finite\n\nEvery object here is finite.",
            "dependencies": "### Dependencies\n\nNone."})
        # an item of a numbered list that only a citation names owns no lines of its own: its text is its span
        cited = material("Alpha.1.1.2")
        self.assertEqual((cited["text"], cited["line"], cited["needs"]), ("2. The second claim.", 8, []))
        self.assertEqual(material("Client.1.1")["needs"], ["Alpha.1.1.2"])
        # an archived roadmap: done by archival, needing nothing, under its own area heading
        old = material("LatticesWithForms.1.2")
        self.assertEqual((old["section"], old["roadmap"], old["needs"]),
                         ({"focus": "Completed/Lattices", "id": "LatticesWithForms.1.2"},
                          {"id": "LatticesWithForms", "path": "Completed/Lattices", "archived": True}, []))
        self.assertEqual(material("Lattices.1.2")["needs"], ["Alpha.1.2", "Lattices.1.1"])
        # the JSON alone gives `fp`, for every item
        graph = gg.stated_graph(tree)
        units = [(graph, u) for u in graph.units]
        archived = gg.Closure(tree, [(tree.roadmap("LatticesWithForms"), None)])
        units += [(archived, u) for u in archived.units]
        for g, u in units:
            data = gg.section_material(tree, g, u, None)
            self.assertEqual(fp_from_material(data), data["fp"], data["key"])
            self.assertEqual(data["fp"], tree.fingerprint(u), data["key"])
        self.assertEqual(len(units), 14)
        # the recipe of goals/README.md, as written there
        readme = (gg.ROOT / gg.GOAL_DIR / "README.md").read_text(encoding="utf-8")
        recipe = re.search(r"^## What a section asks for\n.*?^```python\n(.*?)^```$", readme, re.M | re.S)
        exec(recipe.group(1), {"m": fp, "sha256": hashlib.sha256})

    def test_section_material_command(self) -> None:
        root = self.material_tree("material-command")
        git = ["git", "-C", str(root), "-c", "user.name=t", "-c", "user.email=t@example.invalid"]
        subprocess.run(git + ["init", "-q"], check=True)
        subprocess.run(git + ["add", "-A"], check=True)
        subprocess.run(git + ["commit", "-qm", "base"], check=True)
        head = subprocess.run(git + ["rev-parse", "HEAD"], check=True, capture_output=True, text=True).stdout.strip()
        run = self.command(root)
        before = sorted(p for p in root.rglob("*") if ".git" not in p.parts)

        def export(*args) -> tuple[str, dict]:
            code, output = run("--material", "Fp.2.1", *args)
            self.assertEqual(code, 0, output)
            return output, json.loads(output)

        # a clean tree: every form names HEAD and gives what it holds
        committed, then = export("--at", "HEAD")
        self.assertEqual((then["roadmap_commit"], then["text"]), (head, "### 2.1 Norms\n\n`unit_eq` holds."))
        self.assertEqual(fp_from_material(then), then["fp"])
        self.assertEqual(export()[0], committed)
        self.assertEqual(export("--worktree")[0], committed)
        # an uncommitted edit: the default still reads HEAD; `--worktree` reads the edit and names no commit
        readme = root / "TauCetiRoadmap" / "Fp" / "README.md"
        readme.write_text(FINGERPRINTED.replace("`unit_eq` holds.", "`unit_eq` holds, and more."), encoding="utf-8")
        self.assertEqual(export()[0], committed)
        self.assertEqual(export("--at", "HEAD")[0], committed)
        _output, now = export("--worktree")
        self.assertEqual((now["roadmap_commit"], now["text"]), (None, "### 2.1 Norms\n\n`unit_eq` holds, and more."))
        self.assertNotEqual(now["fp"], then["fp"])
        self.assertEqual(fp_from_material(now), now["fp"])
        # what an audit relies on: an export that names a commit has that commit's fingerprint, so a preview
        # of edited text can only reach it with a null commit, which it refuses
        readme.write_text(FINGERPRINTED, encoding="utf-8")
        for dirty in (root / "TauCetiRoadmap" / "Fp" / "metadata.toml", root / "TauCetiRoadmap" / "New" / "README.md",
                      root / "Completed" / "Lattices" / "Suggested.lean"):
            dirty.parent.mkdir(exist_ok=True)
            dirty.write_text("# Roadmap: new\n" if dirty.name == "README.md" else "\n", encoding="utf-8")
            self.assertIsNone(export("--worktree")[1]["roadmap_commit"], dirty)
            dirty.unlink()
        (root / "TauCetiRoadmap" / "New").rmdir()
        subprocess.run(git + ["add", "TauCetiRoadmap/Fp/README.md"], check=True)
        for args in ((), ("--at", "HEAD"), ("--worktree",)):
            data = export(*args)[1]
            self.assertEqual(data["roadmap_commit"], head, args)
            self.assertEqual(data["fp"], then["fp"], args)
        readme.write_text(FINGERPRINTED.replace("`unit_eq` holds.", "`unit_eq` holds, and more."), encoding="utf-8")
        subprocess.run(git + ["add", "TauCetiRoadmap/Fp/README.md"], check=True)
        self.assertIsNone(export("--worktree")[1]["roadmap_commit"])
        self.assertEqual(export()[0], committed)
        self.assertEqual(json.loads(run("--material", "LatticesWithForms.1.1", "--at", head[:10])[1])["roadmap"],
                         {"id": "LatticesWithForms", "path": "Completed/Lattices", "archived": True})
        # `--at` and `--worktree` together are a usage error
        self.assertEqual(run("--material", "Fp.2.1", "--at", "HEAD", "--worktree")[0], 2)
        self.assertEqual(run("--material", "Fp.2.1", "--worktree", "--at", "HEAD")[0], 2)
        # an unknown key, a key that names no item or only an alias, a commit the repository lacks: one
        # line, exit 1
        for args, message in ((["Omega.1.1"], "error: Omega.1.1: no roadmap has the id 'Omega'"),
                              (["Fp.7.7"], "error: Fp.7.7: TauCetiRoadmap/Fp/README.md defines no section or layer '7.7'"),
                              (["Fp.Layer1"], "error: Fp.Layer1: TauCetiRoadmap/Fp/README.md:7 is not an item the "
                                              "generator publishes"),
                              (["Fp"], "error: Fp: a key is the roadmap's id and the item's id, `Area.1.1`"),
                              (["Client.C7"], "error: Client.C7 is not an item's key: it is an alias of Client.1.2"),
                              (["Fp.2.1", "--at", "no-such-commit"],
                               "error: --at no-such-commit: not a commit of this repository")):
            self.assertEqual(run("--material", *args), (1, message + "\n"), args)
        self.assertEqual(run("--material")[0], 2)
        self.assertEqual(sorted(p for p in root.rglob("*") if ".git" not in p.parts), before)
        # outside a repository only the working tree can be read, and it names no commit
        run = self.command(self.tree("material-norepo", {"One": "# Roadmap: one\n\n### 1.1 First\n"}))
        self.assertEqual(run("--material", "One.1.1"),
                         (1, "error: HEAD is not a commit of this repository; --worktree reads the working tree\n"))
        code, output = run("--material", "One.1.1", "--worktree")
        self.assertEqual(code, 0, output)
        self.assertIsNone(json.loads(output)["roadmap_commit"])
        # `A1` and `Aα1` both serialize to `Fam.A1`
        twice = self.tree("material-twice", {"Fam": "# Roadmap: fam\n\n### A1 One\n\n### Aα1 Two\n"})
        code, output = self.command(twice)("--material", "Fam.A1", "--worktree")
        self.assertEqual((code, output), (1, "error: Fam.A1 is ambiguous: it names TauCetiRoadmap/Fam/README.md:3 and "
                                             "TauCetiRoadmap/Fam/README.md:5\n"))

    def test_section_material_of_an_item_only_a_root_names(self) -> None:
        # an item of a numbered list, or a bold label, that no section cites is an item only of a goal that
        # names it as a root: its material is exported under the key the goal's list gives it, with the
        # fingerprint of its row
        alpha = "# Roadmap: alpha\n\n### 1.1 A list (C7)\n\n1. First statement.\n2. Second statement.\n\n" \
                "*Needs:* none.\n\n### 1.2 Labels\n\n**A. The bound.** It holds.\n\n## Layer 2: later\n\n" \
                "### 2.1 Last\n"
        root = self.tree("material-root", {"Alpha": alpha}, goals={
            "Numbered": goal(("Alpha", ["1.1.2"]), assignable=True), "Labelled": goal(("Alpha", ["A"]))})
        tree = gg.GoalTree(root)
        for stem, key, text, line in (("Numbered", "Alpha.1.1.2", "2. Second statement.\n\n*Needs:* none.", 6),
                                      ("Labelled", "Alpha.A", "**A. The bound.** It holds.", 12)):
            rows = self.items(self.generate(root, stem))
            self.assertEqual(list(rows), [key])
            graph, u = gg.find_item(tree, key)
            data = gg.section_material(tree, graph, u, None)
            self.assertEqual((data["key"], data["text"], data["line"], data["needs"]), (key, text, line, []))
            self.assertEqual(data["fp_shown"], rows[key]["fp"])
            self.assertEqual(fp_from_material(data), data["fp"])
        # the stated graph names neither, and still names what it did
        self.assertEqual(sorted(gg.stated_graph(tree).slug.values()), ["Alpha.1.1", "Alpha.1.2", "Alpha.2.1"])
        self.assertEqual(gg.find_item(tree, "Alpha.1.1")[1].line, 3)
        # an alias, and a layer that stands for its sections, stay no item's key
        for key, message in (("Alpha.C7", "Alpha.C7 is not an item's key: it is an alias of Alpha.1.1"),
                             ("Alpha.Layer2", "Alpha.Layer2: TauCetiRoadmap/Alpha/README.md:14 is not an item the "
                                              "generator publishes"),
                             ("Alpha.1.1.3", "Alpha.1.1.3: TauCetiRoadmap/Alpha/README.md defines no section or "
                                             "layer '1.1.3'")):
            with self.assertRaises(gg.GoalError) as cm:
                gg.find_item(tree, key)
            self.assertEqual(str(cm.exception), message)
        # a key is a slug, which need not be the id it was made from (`A1:foo` is written `A1-foo`, `Aα1`
        # `A1`): the root is found by the id of the README that is written as the key, and a key that two
        # such ids are written as names no item
        def labels(*ids: str) -> str:
            return "# Roadmap: alpha\n\n### 1.2 Labels\n\n" + "".join(
                f"**{i}. Bound {n}.** It holds.\n\n" for n, i in enumerate(ids)) + "## Layer 2: later\n\n### 2.1 Last\n"
        slugged = self.tree("material-slug", {"Colon": labels("A1:foo"), "Greek": labels("Aα1"),
                                              "Both": labels("A1", "Aα1"), "Hyphen": labels("A1-foo", "A1:foo")},
                            goals={"Colon": goal(("Colon", ["A1:foo"]), assignable=True),
                                   "Greek": goal(("Greek", ["Aα1"]), assignable=True)})
        stree = gg.GoalTree(slugged)
        for stem, key in (("Colon", "Colon.A1-foo"), ("Greek", "Greek.A1")):
            rows = self.items(self.generate(slugged, stem))
            self.assertEqual(list(rows), [key])
            graph, u = gg.find_item(stree, key)
            data = gg.section_material(stree, graph, u, None)
            self.assertEqual((data["key"], data["line"], data["fp_shown"]), (key, 5, rows[key]["fp"]))
            self.assertEqual(fp_from_material(data), data["fp"])
        for key, message in (("Both.A1", "Both.A1 is ambiguous: it names TauCetiRoadmap/Both/README.md:5 and "
                                         "TauCetiRoadmap/Both/README.md:7"),
                             ("Hyphen.A1-foo", "Hyphen.A1-foo is ambiguous: it names TauCetiRoadmap/Hyphen/README.md:5 "
                                               "and TauCetiRoadmap/Hyphen/README.md:7"),
                             ("Colon.A1foo", "Colon.A1foo: TauCetiRoadmap/Colon/README.md defines no section or layer "
                                             "'A1foo'")):
            with self.assertRaises(gg.GoalError) as cm:
                gg.find_item(stree, key)
            self.assertEqual(str(cm.exception), message)
        # the command, at a commit and in the working tree
        row = self.items(self.generate(root, "Numbered"))["Alpha.1.1.2"]["fp"]
        git = ["git", "-C", str(root), "-c", "user.name=t", "-c", "user.email=t@example.invalid"]
        subprocess.run(git + ["init", "-q"], check=True)
        subprocess.run(git + ["add", "-A"], check=True)
        subprocess.run(git + ["commit", "-qm", "base"], check=True)
        run = self.command(root)
        for args in ((), ("--at", "HEAD"), ("--worktree",)):
            code, output = run("--material", "Alpha.1.1.2", *args)
            self.assertEqual(code, 0, output)
            self.assertEqual(json.loads(output)["fp_shown"], row, args)
        self.assertEqual(run("--material", "Alpha.C7"),
                         (1, "error: Alpha.C7 is not an item's key: it is an alias of Alpha.1.1\n"))

    def test_section_material_of_a_key_a_graph_and_a_root_both_give(self) -> None:
        # `### A1` is in the stated graph; the bold label `Aα1`, which no section cites, is not, and a goal that
        # names it as a root lists it as `A1` too, with its own fingerprint. The key then names two sections and
        # is refused: whether the goal names the label by its id or by an alias, for an archived roadmap as for
        # an active one, and when a citation brings the label into the stated graph beside an archived roadmap's
        # own closure. A root no goal names publishes nothing, so an id that is only written as the key (the
        # reader takes `(§3.4):` for an id `§3.4`) leaves the graph's section its key until a goal names it.
        mixed = ("# Roadmap: alpha\n\n### A1 Existing\n\n*Needs:* none.\n\n### 1.2 Labels\n\n"
                 "**Aα1. Selected bound (Z9).** This is a different statement.\n\n*Needs:* none.\n\n"
                 "### 3.4 Head\n\n*Needs:* none.\n\n- CL3 (§3.4): a pointer back to the heading.\n\n"
                 "## Layer 2: later\n\n### 2.1 Last\n\n*Needs:* none.\n")
        root = self.tree("material-mixed", {
            "Alpha": mixed, "Aliased": mixed, "Unpicked": mixed, "Signed": mixed,
            "Citer": "# Roadmap: citer\n\n### 1.1 Uses\n\n*Needs:* Cited §Aα1.\n"}, {
            "Old": mixed, "Cited": mixed, "Plain": "# Roadmap: plain\n\n### 1.1 One\n\n### 1.2 Two\n"}, goals={
            "Picked": goal(("Alpha", ["Aα1"]), assignable=True), "ByAlias": goal(("Aliased", ["Z9"])),
            "Whole": goal(("Unpicked", None)), "Named": goal(("Unpicked", ["A1", "3.4"])),
            "Sign": goal(("Signed", ["§3.4"])), "OldPicked": goal(("Old", ["Aα1"])), "Citing": goal(("Citer", None))})
        tree = gg.GoalTree(root)
        rows = {}
        for stem in ("Picked", "ByAlias", "Whole", "Named", "Sign", "OldPicked", "Citing"):
            rows.update(self.items(self.generate(root, stem)))
        self.assertEqual({k: rows[k]["area"] for k in ("Alpha.A1", "Aliased.A1", "Signed.3.4", "Old.A1", "Cited.A1")},
                         {"Alpha.A1": "Alpha", "Aliased.A1": "Aliased", "Signed.3.4": "Signed",
                          "Old.A1": "Completed/Old", "Cited.A1": "Completed/Cited"})
        for key, line, other in (("Alpha.A1", 3, 9), ("Aliased.A1", 3, 9), ("Signed.3.4", 13, 17), ("Old.A1", 3, 9),
                                 ("Cited.A1", 3, 9)):
            rm = tree.roadmap(key.split(".")[0])
            graph = gg.stated_graph(tree) if not rm.completed else gg.Closure(tree, [(rm, None)])
            self.assertEqual(next(u.line for u, s in graph.slug.items() if s == key), line, key)
            with self.assertRaises(gg.GoalError) as cm:
                gg.find_item(tree, key)
            self.assertEqual(str(cm.exception), f"{key} is ambiguous: it names {rm.rel}/README.md:{line} and "
                                                 f"{rm.rel}/README.md:{other}")
        # what the old lookup exported for `Alpha.A1`, the heading, is not what the goal's list gives that key
        self.assertNotEqual(rows["Alpha.A1"]["fp"], rows["Unpicked.A1"]["fp"])
        # no goal names the label or `§3.4` in `Unpicked`: the heading keeps its key, a root naming it adds nothing
        for key, line in (("Unpicked.A1", 3), ("Unpicked.3.4", 13), ("Unpicked.2.1", 21)):
            data = gg.section_material(tree, *gg.find_item(tree, key), None)
            self.assertEqual((data["key"], data["line"], data["fp_shown"]), (key, line, rows[key]["fp"]))
        # the alias and the layer that stands for its sections stay refused
        for key, message in (("Unpicked.Z9", "Unpicked.Z9: TauCetiRoadmap/Unpicked/README.md:9 is not an item the "
                                             "generator publishes"),
                             ("Unpicked.Layer2", "Unpicked.Layer2: TauCetiRoadmap/Unpicked/README.md:19 is not an item "
                                                 "the generator publishes")):
            with self.assertRaises(gg.GoalError) as cm:
                gg.find_item(tree, key)
            self.assertEqual(str(cm.exception), message)
        # an archived roadmap's own closure settles a key without the stated graph when no id written as the key
        # names a unit outside the roadmap's structure
        with mock.patch.object(gg, "stated_graph", side_effect=AssertionError("the stated graph was read")):
            self.assertEqual(gg.find_item(tree, "Plain.1.2")[1].line, 5)
            self.assertEqual(gg.find_item(tree, "Old.2.1")[1].line, 21)
        # the command reads the goal files of the commit it reads
        git = ["git", "-C", str(root), "-c", "user.name=t", "-c", "user.email=t@example.invalid"]
        subprocess.run(git + ["init", "-q"], check=True)
        subprocess.run(git + ["add", "-A"], check=True)
        subprocess.run(git + ["commit", "-qm", "base"], check=True)
        run = self.command(root)
        for args in ((), ("--at", "HEAD"), ("--worktree",)):
            self.assertEqual(run("--material", "Alpha.A1", *args),
                             (1, "error: Alpha.A1 is ambiguous: it names TauCetiRoadmap/Alpha/README.md:3 and "
                                 "TauCetiRoadmap/Alpha/README.md:9\n"), args)
            code, output = run("--material", "Unpicked.A1", *args)
            self.assertEqual((code, json.loads(output)["fp_shown"]), (0, rows["Unpicked.A1"]["fp"]), args)

    def test_section_material_of_this_repository(self) -> None:
        # every unit of every tenth roadmap of this checkout: the JSON alone gives the fingerprint
        tree = gg.GoalTree(gg.ROOT)
        every = sorted(tree.by_rel.values(), key=lambda rm: rm.rel)
        count = 0
        for rm in every[::10]:
            for u in rm.units().values():
                data = gg.fingerprint_material(tree.fingerprint, u)
                self.assertEqual(fp_from_material(data), tree.fingerprint(u), f"{rm.rel}:{u.line}")
                count += 1
        self.assertGreater(count, 1000)

    def test_this_repository(self) -> None:
        tree = gg.GoalTree(gg.ROOT)
        for path in gg.goal_paths(gg.ROOT):
            g = gg.GoalFile(tree, path)
            self.assertEqual("tauceti-targets" in g.text(), bool(g.config.get("assignable")), path.name)


if __name__ == "__main__":
    unittest.main()
