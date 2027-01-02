#!/usr/bin/env python3
"""Regression tests for `check_fingerprint_changes.py`, run on throwaway repository trees.

    python3 .github/scripts/test_check_fingerprint_changes.py
"""

from __future__ import annotations

import importlib
import os
import pathlib
import re
import shutil
import subprocess
import sys
import tempfile
import tomllib
import unittest

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import check_fingerprint_changes as cf

SCRIPTS = ("check_fingerprint_changes.py", "gen_goals.py", "gen_umbrella.py", "roadmap_ids.py",
           "section_fingerprints.py", "convert_fingerprints.py")

ALPHA = """# Roadmap: alpha

## Conventions

Rings are commutative.

## Layer 1: base

### 1.1 First

*Needs:* none.

State the first result, as in [Serre, §3.2].

### 1.2 Second

*Needs:* 1.1.

### 1.3 Third

*Needs:* 1.2.
"""
BETA = "# Roadmap: beta\n\n### 1.1 Base\n\n*Needs:* none.\n"
RECORDS = "goals/fingerprint-changes"
CHOOSE = '"editorial or strengthened"'
ENTRY = re.compile(r"^\[\[(section|roadmap)\]\]\n(?:\w+ = .*\n?)+", re.M)


def aux(ident: str = "aux") -> str:
    """Alpha with a bold label `ident` inside §1.1: no section's shape for most words, a title until named."""
    return (f"# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n**{ident}. Auxiliary bound.**\n\n"
            "Prove the bound over a field.\n\n*Needs:* none.\n")


def cites(ident: str, name: str = "beta") -> str:
    """A README whose only section needs Alpha's `ident`."""
    return f"# Roadmap: {name}\n\n### 1.1 Base\n\n*Needs:* Alpha §{ident}.\n"


EDIT = ("over a field", "over every commutative ring")


class CheckFingerprintChangesTest(unittest.TestCase):
    def setUp(self) -> None:
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = pathlib.Path(tmp.name) / "repo"
        for rel, text in (("Alpha", ALPHA), ("Beta", BETA)):
            self.write(rel, text)
        (self.root / "goals").mkdir()
        scripts = self.root / ".github" / "scripts"
        scripts.mkdir(parents=True)
        for name in SCRIPTS:
            shutil.copy(HERE / name, scripts)
        self.env = {k: v for k, v in os.environ.items() if not k.startswith("GIT_")}
        self.env.update(HOME=str(self.root), GIT_CONFIG_NOSYSTEM="1", GIT_CONFIG_GLOBAL=os.devnull)
        self.commit()

    def write(self, rel: str, text: str) -> None:
        d = self.root / "TauCetiRoadmap" / rel
        d.mkdir(parents=True, exist_ok=True)
        (d / "README.md").write_text(text, encoding="utf-8")

    def record(self, text: str, name: str = "change.toml") -> None:
        d = self.root / RECORDS
        d.mkdir(parents=True, exist_ok=True)
        (d / name).write_text(text, encoding="utf-8")

    @staticmethod
    def chosen(entry: str, kind: str) -> str:
        return entry.replace(CHOOSE, f'"{kind}"')

    def commit(self) -> None:
        git = ["git", "-C", str(self.root), "-c", "user.name=t", "-c", "user.email=t@example.invalid"]
        if not (self.root / ".git").exists():
            subprocess.run(git + ["init", "-q"], check=True, env=self.env)
        subprocess.run(git + ["add", "-A"], check=True, env=self.env)
        subprocess.run(git + ["commit", "-qm", "base"], check=True, env=self.env)

    def run_check(self) -> tuple[int, str]:
        r = subprocess.run([sys.executable, "-B", str(self.root / ".github/scripts/check_fingerprint_changes.py"),
                            "--base", "HEAD"], capture_output=True, text=True, env=self.env, cwd=self.root)
        return r.returncode, r.stdout + r.stderr

    @staticmethod
    def suggested(output: str, table: str) -> list[str]:
        return [m.group(0).strip() for m in ENTRY.finditer(output) if m.group(1) == table]

    def test_unchanged(self) -> None:
        code, output = self.run_check()
        self.assertEqual(code, 0, output)
        self.assertIn("0 sections of 0 roadmaps change fingerprint against HEAD", output)

    def test_section_entry(self) -> None:
        self.write("Alpha", ALPHA.replace("[Serre, §3.2]", "[Serre, §3.4]"))
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertRegex(output, r"UNCLASSIFIED: TauCetiRoadmap/Alpha/README\.md:9: Alpha\.1\.1: "
                                 r"fp [0-9a-f]{12} → [0-9a-f]{12} \(own text\)\n")
        self.assertNotIn("Alpha.1.2", output)
        self.assertRegex(output, r"write a new file, such as goals/fingerprint-changes/Alpha-[0-9a-f]{8}\.toml,")
        [entry] = self.suggested(output, "section")
        self.assertIn(f"kind = {CHOOSE}", entry)
        # an entry pasted as printed classifies nothing: its author has not chosen
        self.record(entry + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("ERROR: goals/fingerprint-changes/change.toml: [[section]] #1: choose its kind: "
                      "\"editorial\" or \"strengthened\"", output)
        self.assertNotIn("1 editorial", output)
        for kind in ("editorial", "strengthened"):
            self.record(self.chosen(entry, kind) + "\n")
            code, output = self.run_check()
            self.assertEqual(code, 0, output)
            self.assertIn(f"1 section of 1 roadmap change fingerprint against HEAD: "
                          f"{int(kind == 'editorial')} editorial, {int(kind == 'strengthened')} strengthened, "
                          "0 unclassified; 0 problems", output)
        # landed, the file classifies nothing later: a further edit of the same section starts elsewhere
        self.commit()
        self.write("Alpha", ALPHA.replace("[Serre, §3.2]", "[Serre, §3.4], over any field"))
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("UNCLASSIFIED: TauCetiRoadmap/Alpha/README.md:9: Alpha.1.1", output)
        [later] = self.suggested(output, "section")
        self.assertIn(re.search(r"to_fp = \"\w+\"", entry).group(0).replace("to_fp", "from_fp"), later)
        self.record(self.chosen(later, "strengthened") + "\n", "later.toml")
        self.assertEqual(self.run_check()[0], 0)

    def test_stale_target(self) -> None:
        self.write("Alpha", ALPHA.replace("[Serre, §3.2]", "[Serre, §3.4]"))
        [entry] = self.suggested(self.run_check()[1], "section")
        self.write("Alpha", ALPHA.replace("[Serre, §3.2]", "[Serre, §3.5]"))
        self.record(self.chosen(entry, "editorial") + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("UNCLASSIFIED: TauCetiRoadmap/Alpha/README.md:9: Alpha.1.1", output)
        self.assertIn("ERROR: goals/fingerprint-changes/change.toml: an entry this change adds classifies nothing "
                      "in it: [[section]] Alpha.1.1", output)

    def test_bulk_entry(self) -> None:
        # an edit made throughout a roadmap changes every section of it, and one entry records it
        throughout = ALPHA.replace("*Needs:*", "Over rings. *Needs:*").replace("Layer 1: base", "Layer 1: basics")
        self.write("Alpha", throughout)
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        for n, line in (("Layer1", 7), ("1.1", 9), ("1.2", 15), ("1.3", 19)):
            self.assertIn(f"UNCLASSIFIED: TauCetiRoadmap/Alpha/README.md:{line}: Alpha.{n}: ", output)
        [bulk] = self.suggested(output, "roadmap")
        self.assertIn('roadmap = "Alpha"', bulk)
        self.assertIn("sections = 4", bulk)
        self.record(bulk + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("[[roadmap]] #1: choose its kind", output)
        self.record(self.chosen(bulk, "editorial") + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 0, output)
        self.assertIn("4 sections of 1 roadmap change fingerprint against HEAD: 4 editorial", output)
        # the set has grown since the digest was computed: nothing is classified by it
        self.write("Alpha", throughout.replace("*Needs:* 1.2.", "*Needs:* 1.2.\n\nAlso for modules."))
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("4 unclassified", output)
        self.assertIn("an entry this change adds classifies nothing in it: [[roadmap]] Alpha", output)
        # a [[section]] entry takes one section out of the set, and the bulk entry covers the rest
        [section] = [e for e in self.suggested(output, "section") if "Alpha.1.3" in e]
        section = self.chosen(section, "strengthened")
        self.record(section + "\n")
        code, output = self.run_check()
        [rest] = self.suggested(output, "roadmap")
        self.assertIn("sections = 3", rest)
        self.record(section + "\n\n" + self.chosen(rest, "editorial") + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 0, output)
        self.assertIn("3 editorial, 1 strengthened, 0 unclassified", output)
        # a wrong count beside the right digest
        self.record(section + "\n\n" + self.chosen(rest, "editorial").replace("sections = 3", "sections = 4") + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("says sections = 4; its digest is of 3", output)

    def test_long_listing(self) -> None:
        # past ten sections of a roadmap, the listing counts the rest and the bulk entry is the only one offered
        many = "# Roadmap: many\n\n" + "".join(f"### 1.{n} S{n}\n\n*Needs:* none.\n\n"
                                              for n in range(1, 13))
        self.write("Many", many)
        self.commit()
        self.write("Many", many.replace("none.", "none at all."))
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertEqual(output.count("UNCLASSIFIED: TauCetiRoadmap/Many/"), 10)
        self.assertIn("UNCLASSIFIED: … and 2 more sections of Many\n", output)
        self.assertEqual(self.suggested(output, "section"), [])
        [bulk] = self.suggested(output, "roadmap")
        self.assertIn("sections = 12", bulk)

    def test_record_problems(self) -> None:
        self.write("Alpha", ALPHA.replace("[Serre, §3.2]", "[Serre, §3.4]"))
        [entry] = self.suggested(self.run_check()[1], "section")
        self.record(self.chosen(entry, "cosmetic") + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("kind 'cosmetic' is neither \"editorial\" nor \"strengthened\"", output)
        # classified both ways, in one file or in two
        self.record(self.chosen(entry, "strengthened") + "\n")
        self.record(self.chosen(entry, "editorial") + "\n", "other.toml")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("`Alpha.1.1`", output)
        self.assertIn("is classified both editorial and strengthened, in goals/fingerprint-changes/change.toml, "
                      "goals/fingerprint-changes/other.toml", output)
        (self.root / RECORDS / "other.toml").unlink()
        self.record(self.chosen(entry, "editorial") + "\nreviewer = \"someone\"\n")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("wants fp_rule, from_fp, key, kind, to_fp and optionally note", output)
        self.record(self.chosen(entry, "editorial") + '\nnote = "moved citation"\n')
        self.assertEqual(self.run_check()[0], 0)
        # only NAME.toml directly in the directory is a record; its README is not read
        self.record("", "notes.txt")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("goals/fingerprint-changes/notes.txt: not a record file", output)
        (self.root / RECORDS / "notes.txt").unlink()
        self.record("Anything.\n", "README.md")
        self.assertEqual(self.run_check()[0], 0)

    def test_landed_files_are_kept(self) -> None:
        self.write("Alpha", ALPHA.replace("[Serre, §3.2]", "[Serre, §3.4]"))
        [entry] = self.suggested(self.run_check()[1], "section")
        self.record(self.chosen(entry, "strengthened") + "\n")
        self.commit()
        self.record(self.chosen(entry, "editorial") + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("ERROR: goals/fingerprint-changes/change.toml: the change edits a record file HEAD has", output)
        (self.root / RECORDS / "change.toml").unlink()
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("the change removes a record file HEAD has", output)

    def test_new_removed_and_archived(self) -> None:
        # a new section and a new roadmap need no entry; a removed section is check_sections.py's business
        self.write("Alpha", ALPHA.replace("### 1.3 Third\n\n*Needs:* 1.2.\n", "### 1.4 Fourth\n\n*Needs:* 1.2.\n"))
        self.write("Gamma", "# Roadmap: gamma\n\n### 1.1 New\n\n*Needs:* none.\n")
        code, output = self.run_check()
        self.assertEqual(code, 0, output)
        self.assertIn("0 sections of 0 roadmaps", output)
        # moving Beta to Completed/ while editing it asks for nothing: archived sections are done
        self.write("Alpha", ALPHA)
        shutil.rmtree(self.root / "TauCetiRoadmap" / "Beta")
        (self.root / "Completed" / "Beta").mkdir(parents=True)
        (self.root / "Completed" / "Beta" / "README.md").write_text(BETA + "\nMore.\n", encoding="utf-8")
        code, output = self.run_check()
        self.assertEqual(code, 0, output)

    def test_retitled(self) -> None:
        # a title is part of the text: an edited title is a change to classify, a new one says so
        self.write("Alpha", ALPHA.replace("### 1.2 Second", "### 1.2 The second"))
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertRegex(output, r"Alpha\.1\.2: fp \w+ → \w+ \(own text\)\n")
        self.write("Alpha", ALPHA.replace("### 1.2 Second", "### 1.2 Quadratic reciprocity"))
        code, output = self.run_check()
        self.assertIn("the id now names another section, “Second” → “Quadratic reciprocity”", output)

    def test_items_inside_a_section(self) -> None:
        # a numbered item and a labelled paragraph are work items of their own, with their own key and
        # fingerprint, whether or not a goal cites them; an edit to one changes its section's too
        items = ("# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n"
                 "1. Prove the first theorem.\n2. Prove the second theorem.\n\n"
                 "### 1.2 Lemmas\n\n*Needs:* 1.1.\n\n1.2.1. Prove the lemma.\n\n1.2.2. Prove its converse.\n")
        self.write("Alpha", items)
        self.commit()
        self.write("Alpha", items.replace("the first theorem.", "the first theorem over any field.")
                   .replace("Prove the lemma.", "Prove the lemma in general."))
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        for key, line in (("1.1", 3), ("1.1.1", 7), ("1.2", 10), ("1.2.1", 14)):
            self.assertIn(f"UNCLASSIFIED: TauCetiRoadmap/Alpha/README.md:{line}: Alpha.{key}: ", output)
        for key in ("Alpha.1.1.2", "Alpha.1.2.2"):
            self.assertNotIn(key, output)
        self.assertIn("4 sections of 1 roadmap change fingerprint", output)
        entries = {re.search(r'key = "([^"]+)"', e).group(1): e for e in self.suggested(output, "section")}
        self.assertEqual(sorted(entries), ["Alpha.1.1", "Alpha.1.1.1", "Alpha.1.2", "Alpha.1.2.1"])
        # the fingerprints are those a goal rooted at the items publishes
        (self.root / "goals" / "Items.toml").write_text(
            'description = "Items."\n\n[[root]]\nroadmap = "Alpha"\nsections = ["1.1.1", "1.2.1"]\n', encoding="utf-8")
        tree = cf.gg.GoalTree(self.root)
        closure = cf.gg.GoalFile(tree, self.root / "goals" / "Items.toml").closure
        published = {closure.slug[u]: tree.fingerprint(u)[:cf.gg.FP_SHOWN] for u in closure.root_units}
        for key, fp in published.items():
            self.assertIn(f'to_fp = "{fp}"', entries[key])
        (self.root / "goals" / "Items.toml").unlink()
        # the parent's entry does not stand for the child's, and the child's classifies it
        self.record("\n\n".join(self.chosen(entries[k], "editorial") for k in ("Alpha.1.1", "Alpha.1.2")) + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("UNCLASSIFIED: TauCetiRoadmap/Alpha/README.md:7: Alpha.1.1.1: ", output)
        self.record("\n\n".join(self.chosen(e, "editorial") for e in entries.values()) + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 0, output)
        self.assertIn("4 editorial, 0 strengthened, 0 unclassified; 0 problems", output)

    def test_lettered_item(self) -> None:
        # a lettered label is an item a goal publishes, as a root or through a signed citation
        lettered = ("# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n"
                    "**A. First result.**\n\nProve first.\n")
        self.write("Alpha", lettered)
        self.write("Beta", "# Roadmap: beta\n\n### 1.1 Base\n\n*Needs:* Alpha §A.\n")
        self.commit()
        self.write("Alpha", lettered.replace("Prove first.", "Prove first over any field."))
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        for key, line in (("1.1", 3), ("A", 7)):
            self.assertIn(f"UNCLASSIFIED: TauCetiRoadmap/Alpha/README.md:{line}: Alpha.{key}: ", output)
        entries = {re.search(r'key = "([^"]+)"', e).group(1): e for e in self.suggested(output, "section")}
        self.assertEqual(sorted(entries), ["Alpha.1.1", "Alpha.A"])
        tree = cf.gg.GoalTree(self.root)
        for name, root in (("Root", 'roadmap = "Alpha"\nsections = ["A"]'), ("Cited", 'roadmap = "Beta"')):
            path = self.root / "goals" / f"{name}.toml"
            path.write_text(f'description = "{name}."\n\n[[root]]\n{root}\n', encoding="utf-8")
            closure = cf.gg.GoalFile(tree, path).closure
            [u] = [u for u in closure.units if closure.slug[u] == "Alpha.A"]
            self.assertIn(f'to_fp = "{tree.fingerprint(u)[:cf.gg.FP_SHOWN]}"', entries["Alpha.A"])
            path.unlink()
        self.record(self.chosen(entries["Alpha.1.1"], "editorial") + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("UNCLASSIFIED: TauCetiRoadmap/Alpha/README.md:7: Alpha.A: ", output)
        self.record("\n\n".join(self.chosen(e, "editorial") for e in entries.values()) + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 0, output)
        # an unbolded letter before a full stop opens a reference, not an item
        rd = cf.gg.gu.Readme("# Roadmap: alpha\n\n### 1.1 Sources\n\n- J. Milnor, *Morse theory*.\n- 1.1.2. Prove it.\n")
        self.assertIsNone(rd.find_definition("J", False))
        self.assertIsNotNone(rd.find_definition("1.1.2", False))
        self.assertIn("2 editorial, 0 strengthened, 0 unclassified; 0 problems", output)

    def entries(self, output: str) -> dict[str, str]:
        return {re.search(r'key = "([^"]+)"', e).group(1): e for e in self.suggested(output, "section")}

    def goal(self, name: str, root: str) -> pathlib.Path:
        path = self.root / "goals" / f"{name}.toml"
        path.write_text(f'description = "{name}."\nassignable = true\n\n[[root]]\n{root}\n', encoding="utf-8")
        return path

    def named_item(self, text: str, old: str, new: str, key: str, parent: str, line: int,
                   beta: str = BETA, goal: str | None = None, roots: tuple[str, ...] = ()) -> None:
        """`key`, an item of `text` (Alpha) that Beta's README `beta` or the goal file root `goal` (at both
        commits) names, moves with `parent` when `old` becomes `new`, to the fingerprint a goal with each of
        `roots` publishes, and recording `parent` alone leaves it open."""
        self.write("Alpha", text)
        self.write("Beta", beta)
        if goal is not None:
            self.goal("Named", goal)
        self.commit()
        self.write("Alpha", text.replace(old, new))
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        entries = self.entries(output)
        self.assertEqual(sorted(entries), sorted([key, parent]))
        tree = cf.gg.GoalTree(self.root)
        for root in roots:
            path = self.goal("Goal", root)
            closure = cf.gg.GoalFile(tree, path).closure
            [u] = [u for u in closure.units if closure.slug[u] == key]
            self.assertIn(f'to_fp = "{tree.fingerprint(u)[:cf.gg.FP_SHOWN]}"', entries[key])
            path.unlink()
        self.record(self.chosen(entries[parent], "strengthened") + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn(f"UNCLASSIFIED: TauCetiRoadmap/Alpha/README.md:{line}: {key}: ", output)
        self.record("\n\n".join(self.chosen(e, "strengthened") for e in entries.values()) + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 0, output)

    def lowercase(self, text: str, old: str, new: str, parent: str, line: int, roots: tuple[str, ...]) -> None:
        """`Alpha.a`, which `text` defines and Beta cites, moves with `parent` (`named_item`)."""
        self.named_item(text, old, new, "Alpha.a", parent, line,
                        beta="# Roadmap: beta\n\n### 1.1 Base\n\n*Needs:* Alpha §a.\n", roots=roots)

    def test_lowercase_item(self) -> None:
        # a lowercase label is an item a goal publishes, as a root or through a signed citation, as an
        # uppercase one is
        self.lowercase("# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n**a. First result.**\n\n"
                       "Prove first.\n", "Prove first.", "Prove first over any field.", "Alpha.1.1", 7,
                       ('roadmap = "Alpha"\nsections = ["a"]', 'roadmap = "Beta"'))
        # a word a label starts with is its title, not an id: it adds no item
        self.write("Alpha", "# Roadmap: alpha\n\n### 1.1 Collection\n\n**Checks.** One.\n\n**the bound.** Two.\n")
        self.assertEqual(sorted(cf.gg.assignable_titles(cf.gg.GoalTree(self.root).roadmap("Alpha"))), ["1.1"])

    def test_lowercase_alias(self) -> None:
        self.lowercase("# Roadmap: alpha\n\n## Layer 1: Bounds\n\n### (a) The bound\n\n*Needs:* none.\n\n"
                       "Prove the bound over a field.\n", "over a field", "over every commutative ring",
                       "Alpha.Layer1", 5, ('roadmap = "Beta"',))

    def test_lettered_alias(self) -> None:
        aliased = ("# Roadmap: alpha\n\n## Layer 1: Bounds\n\n### (A) The bound\n\n*Needs:* none.\n\n"
                   "Prove the bound over a field.\n")
        self.write("Alpha", aliased)
        self.write("Beta", "# Roadmap: beta\n\n### 1.1 Base\n\n*Needs:* Alpha §A.\n")
        self.commit()
        self.write("Alpha", aliased.replace("over a field", "over every commutative ring"))
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        entries = {re.search(r'key = "([^"]+)"', e).group(1): e for e in self.suggested(output, "section")}
        self.assertEqual(sorted(entries), ["Alpha.A", "Alpha.Layer1"])
        tree = cf.gg.GoalTree(self.root)
        path = self.root / "goals" / "Cited.toml"
        path.write_text('description = "Cited."\nassignable = true\n\n[[root]]\nroadmap = "Beta"\n', encoding="utf-8")
        closure = cf.gg.GoalFile(tree, path).closure
        [u] = [u for u in closure.units if closure.slug[u] == "Alpha.A"]
        self.assertIn(f'to_fp = "{tree.fingerprint(u)[:cf.gg.FP_SHOWN]}"', entries["Alpha.A"])
        path.unlink()
        self.record(self.chosen(entries["Alpha.Layer1"], "strengthened") + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("UNCLASSIFIED: TauCetiRoadmap/Alpha/README.md:5: Alpha.A: ", output)
        self.record("\n\n".join(self.chosen(e, "strengthened") for e in entries.values()) + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 0, output)
        self.assertIn("0 editorial, 2 strengthened, 0 unclassified; 0 problems", output)

    def test_cited_item(self) -> None:
        # a word of no section's shape (`aux`) is an item once a citation names it: `Alpha §aux` publishes the
        # label as `Alpha.aux`, which needs its own transition beside its section's
        self.named_item(aux(), *EDIT, "Alpha.aux", "Alpha.1.1", 7, beta=cites("aux"), roots=('roadmap = "Beta"',))

    def test_rooted_item(self) -> None:
        # ... and once a goal's root names it
        root = 'roadmap = "Alpha"\nsections = ["aux"]'
        self.named_item(aux(), *EDIT, "Alpha.aux", "Alpha.1.1", 7, goal=root, roots=(root,))

    def test_named_item_shapes(self) -> None:
        # whatever its shape, a named id's item is listed under the key the generator publishes it by, a
        # character outside the slug alphabet dropped (`Aα` is `Alpha.A`). The reader takes no citation of
        # `aux-b`, `Aα` or `äux`, so only a root names them
        for ident, key, cited in (("Aux", "Alpha.Aux", True), ("Aux.B", "Alpha.Aux.B", True),
                                  ("aux_b", "Alpha.aux_b", True), ("aux.b", "Alpha.aux.b", False),
                                  ("aux-b", "Alpha.aux-b", False), ("Aα", "Alpha.A", False),
                                  ("äux", "Alpha.ux", False)):
            with self.subTest(ident=ident):
                self.setUp()
                root = f'roadmap = "Alpha"\nsections = ["{ident}"]'
                if cited:
                    self.named_item(aux(ident), *EDIT, key, "Alpha.1.1", 7, beta=cites(ident),
                                    roots=('roadmap = "Beta"',))
                else:
                    self.named_item(aux(ident), *EDIT, key, "Alpha.1.1", 7, goal=root, roots=(root,))
        # an id that starts with a digit was an item before anything named it, and stays one
        with self.subTest(ident="2b"):
            self.setUp()
            self.named_item("# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n2b. Prove the bound over a "
                            "field.\n", *EDIT, "Alpha.2b", "Alpha.1.1", 7, beta=cites("2b"), roots=('roadmap = "Beta"',))
        # a root that names a line by a word the generator cannot name it by publishes nothing, and adds nothing
        self.setUp()
        self.write("Alpha", aux("αβ"))
        self.goal("Named", 'roadmap = "Alpha"\nsections = ["αβ"]')
        tree = cf.gg.GoalTree(self.root)
        rm = tree.roadmap("Alpha")
        named = cf.gg.named_ids(tree, [rm])[rm]
        self.assertEqual(named, {("αβ", False)})
        self.assertEqual(sorted(cf.gg.assignable_titles(rm, named)), ["1.1"])
        # nor a paragraph labelled by such a word that the shape rule tries (`ℓ₁` has a digit): it had the key ""
        self.write("Alpha", aux().replace("**aux. Auxiliary bound.**", "- ℓ₁: Prove the bound."))
        self.assertEqual(sorted(cf.gg.assignable_titles(cf.gg.GoalTree(self.root).roadmap("Alpha"))), ["1.1"])

    def test_alias_of_another(self) -> None:
        # an id that resolves to another line names that line only: a heading's parenthesis ranks before a
        # bold label, so `§aux` is §1.2, the label is no item, and its edit is its section's alone
        text = aux() + "\n### 1.2 Second (aux)\n\n*Needs:* none.\n\nProve the second.\n"
        self.write("Alpha", text)
        self.write("Beta", cites("aux"))
        self.commit()
        self.write("Alpha", text.replace(*EDIT))
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertEqual(sorted(self.entries(output)), ["Alpha.1.1"])
        closure = cf.gg.GoalFile(cf.gg.GoalTree(self.root), self.goal("Cited", 'roadmap = "Beta"')).closure
        self.assertEqual(sorted(closure.slug.values()), ["Alpha.1.2", "Beta.1.1"])

    def test_named_at_either_commit(self) -> None:
        # an id named at either commit is tried at both: a change that drops the only citation of the item it
        # edits, or adds one or a goal root, is asked about the item. Named at neither, or only in prose, where
        # no list follows a citation, the word is a title
        needs = cites("aux", "gamma")
        prose = "# Roadmap: gamma\n\n### 1.1 Use\n\n*Needs:* none.\n\nCompare Alpha §aux.\n"
        for case, before, after, asked in (("dropped", needs, None, True), ("added", None, needs, True),
                                           ("rooted", None, "root", True), ("prose", prose, prose, False),
                                           ("never", None, None, False)):
            with self.subTest(case=case):
                self.setUp()
                self.write("Alpha", aux())
                if before is not None:
                    self.write("Gamma", before)
                self.commit()
                self.write("Alpha", aux().replace(*EDIT))
                if after == "root":
                    self.goal("Named", 'roadmap = "Alpha"\nsections = ["aux"]')
                elif after is not None:
                    self.write("Gamma", after)
                elif before is not None:
                    shutil.rmtree(self.root / "TauCetiRoadmap" / "Gamma")
                code, output = self.run_check()
                self.assertEqual(code, 1, output)
                self.assertEqual(sorted(self.entries(output)), ["Alpha.1.1"] + ["Alpha.aux"] * asked)
                if case == "prose":
                    tree = cf.gg.GoalTree(self.root)
                    self.assertEqual([r.what for r in tree.refs(tree.roadmap("Gamma")) if r.target is not None],
                                     ["Alpha §aux"])

    def test_citation_forms(self) -> None:
        # `named_ids` reads a README only where a section sign stands before a word of no section's shape: in
        # every form the reader takes, it finds what the reader resolves, and where the reader reads no such
        # citation (a list's next id needs a digit), nothing
        self.write("Alpha", aux())
        for form, read in (("Alpha §aux.", True), ("§aux of Alpha.", True), ("Alpha (§aux).", True),
                           ("**Alpha** §aux.", True), ('Alpha, "§aux. Auxiliary bound".', True), ("Alpha §§aux.", True),
                           ("Alpha § aux.", True), ("Alpha\n§aux.", True), ("alpha §aux.", True),
                           ("Alpha §1.1, §aux.", False), ("Alpha §1.1 and aux.", False), ("Alpha, aux.", False)):
            with self.subTest(form=form):
                self.write("Beta", f"# Roadmap: beta\n\n### 1.1 Base\n\n*Needs:* {form}\n")
                tree = cf.gg.GoalTree(self.root)
                rm = tree.roadmap("Alpha")
                reader = {(r.key[1], r.key[0] == "layer") for r in tree.refs(tree.roadmap("Beta"))
                          if r.target is not None and r.target.roadmap is rm and not cf.gg.section_id(r.key[1])}
                self.assertEqual(reader, {("aux", False)} if read else set())
                self.assertEqual(cf.gg.named_ids(tree, [rm])[rm], reader)

    def test_named_in_words(self) -> None:
        # a README is read for its citations when it names a roadmap in any form a citation may (`L-functions`)
        self.write("LFunctions", aux().replace("alpha", "L-functions"))
        self.write("Beta", "# Roadmap: beta\n\n### 1.1 Base\n\n*Needs:* L-functions §aux.\n")
        tree = cf.gg.GoalTree(self.root)
        rm = tree.roadmap("LFunctions")
        self.assertEqual(cf.gg.named_ids(tree, [rm])[rm], {("aux", False)})

    def test_glued_prefix(self) -> None:
        # the reader writes a name's package prefix as spaces, so `§aux.TauCetiRoadmap.K3Surfaces` is `§aux` and a
        # roadmap whose name has a digit: the README is read for its references, though the word has a digit
        self.write("K3Surfaces", "# Roadmap: K3 surfaces\n\n### 1.1 Base\n\n*Needs:* none.\n\nProve it.\n")
        for tail in ("K3Surfaces §1.1.", "K3Surfaces Layer 1."):
            with self.subTest(tail=tail):
                beta = f"# Roadmap: beta\n\n### 1.1 Base\n\n*Needs:* Alpha §aux.TauCetiRoadmap.{tail}\n"
                self.write("Alpha", aux())
                self.write("Beta", beta)
                tree = cf.gg.GoalTree(self.root)
                rm = tree.roadmap("Alpha")
                self.assertEqual({(r.key[1], r.key[0] == "layer") for r in tree.refs(tree.roadmap("Beta"))
                                  if r.target is not None and r.target.roadmap is rm}, {("aux", False)})
                self.assertEqual(cf.gg.named_ids(tree, [rm])[rm], {("aux", False)})
                self.named_item(aux(), *EDIT, "Alpha.aux", "Alpha.1.1", 7, beta=beta, roots=('roadmap = "Beta"',))
                self.setUp()
                self.write("K3Surfaces", "# Roadmap: K3 surfaces\n\n### 1.1 Base\n\n*Needs:* none.\n\nProve it.\n")

    def asked(self, output: str) -> list[tuple[int, str, str, str]]:
        """(line, key, from_fp, to_fp) of each unclassified section, as printed."""
        return [(int(n), k, a, b) for n, k, a, b in
                re.findall(r"^UNCLASSIFIED: \S+:(\d+): (\S+): fp (\w+) → (\w+)", output, re.M)]

    def published(self, root: str, key: str) -> tuple[int, str]:
        """(line, fp) of the item `key` that a goal with the root `root` publishes from the working tree."""
        tree = cf.gg.GoalTree(self.root)
        path = self.goal("Goal", root)
        try:
            closure = cf.gg.GoalFile(tree, path).closure
            [u] = [u for u in closure.units if closure.slug[u] == key]
            return u.line, tree.fingerprint(u)[:cf.gg.FP_SHOWN]
        finally:
            path.unlink()

    def record_each(self, output: str, kind: str = "editorial", name: str = "change.toml") -> None:
        self.record("\n\n".join(self.chosen(e, kind) for e in self.suggested(output, "section")) + "\n", name)

    def one_key(self, text: str, edits: list[tuple[str, str]], key: str, lines: list[int],
                roots: dict[int, str], material: tuple[int, ...] | None, named: str | None = None,
                also: tuple[tuple[int, str], ...] = ()) -> None:
        """`text` (Alpha) gives `key` to two lines. With a goal rooted at `named` at both commits (if any),
        `edits` change the lines `lines` and the units `also` (line, key); each is asked for by its own
        transition, which for a line of `roots` (line -> root) is what a goal with that root publishes;
        recording all but one transition leaves that one open. `material`: the lines `--material KEY`
        names, None when it names one of `lines`."""
        self.write("Alpha", text)
        if named is not None:
            self.goal("Named", f'roadmap = "Alpha"\nsections = ["{named}"]')
        self.commit()
        new = text
        for edit in edits:
            new = new.replace(*edit)
        self.write("Alpha", new)
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        asked = self.asked(output)
        self.assertEqual(sorted((n, k) for n, k, _a, _b in asked), sorted([(n, key) for n in lines] + list(also)))
        for n, root in roots.items():
            [(_n, _k, _a, to_fp)] = [a for a in asked if a[:2] == (n, key)]
            self.assertEqual(self.published(f'roadmap = "Alpha"\nsections = ["{root}"]', key), (n, to_fp))
        tree = cf.gg.GoalTree(self.root)
        rm = tree.roadmap("Alpha")
        rid, ident = key.split(".", 1)
        listed = cf.gg.assignable_titles(rm, cf.gg.named_ids(tree, [rm])[rm])[ident]
        self.assertTrue(set(lines) <= set(listed), listed)
        if material is not None:
            self.assertTrue(set(material) <= set(listed), listed)
            with self.assertRaisesRegex(cf.gg.GoalError, re.escape(f"{key} is ambiguous: it names ") + " and ".join(
                    re.escape(f"TauCetiRoadmap/Alpha/README.md:{n}") for n in material)):
                cf.gg.find_item(tree, key)
        if len(lines) > 1:
            self.assertIn(f"; line {lines[0]} has the key too", output)
        # each transition needs its own entry: one left out is still asked for
        entries = self.suggested(output, "section")
        for left in [e for e in entries if f'key = "{key}"' in e]:
            self.record("\n\n".join(self.chosen(e, "editorial") for e in entries if e != left) + "\n")
            code, again = self.run_check()
            self.assertEqual(code, 1, again)
            self.assertEqual(len(self.asked(again)), 1, again)
        self.record_each(output)
        code, output = self.run_check()
        self.assertEqual(code, 0, output)

    def test_one_key_two_labels(self) -> None:
        # a slug keeps only some characters, so `**A.**` and `**Aα.**` are both `Alpha.A`, and a goal publishes the
        # line its root reaches. Each line is compared with the line the same id reaches before, in either order,
        # and `Aα` counts whether or not a goal names it, as `--material` reads the key: it calls the key ambiguous
        first = "**A. First.**\n\nProve first over a field.\n"
        second = "**Aα. Second.**\n\nProve the bound over a ring.\n"
        head = "# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n"
        for labels in ((first, second), (second, first)):
            lines = {"A": 7, "Aα": 11} if labels[0] is first else {"A": 11, "Aα": 7}
            for named in ("Aα", None):
                with self.subTest(first=labels[0][:6], named=named):
                    self.setUp()
                    text = head + "\n".join(labels)
                    self.one_key(text, [("over a ring", "over any ring")], "Alpha.A", [lines["Aα"]],
                                 {lines["Aα"]: "Aα"}, (7, 11), named=named, also=((3, "Alpha.1.1"),))
                    self.setUp()
                    self.one_key(text, [("over a ring", "over any ring"), ("over a field", "over any field")],
                                 "Alpha.A", sorted(lines.values()), {lines["Aα"]: "Aα", lines["A"]: "A"}, (7, 11),
                                 named=named, also=((3, "Alpha.1.1"),))
        # `PGLₙ` has no digit and is named by a goal's root; `PGL₂` is of a section's shape
        text = head + "**PGLₙ.** Prove first over a field.\n\n**PGL₂.** Prove the bound over a ring.\n"
        for edit, line, root in ((("over a field", "over any field"), 7, "PGLₙ"),
                                 (("over a ring", "over any ring"), 9, "PGL₂")):
            with self.subTest(root=root):
                self.setUp()
                self.one_key(text, [edit], "Alpha.PGL", [line], {line: root}, (7, 9), named="PGLₙ",
                             also=((3, "Alpha.1.1"),))

    def test_one_key_unnamed_line(self) -> None:
        # `**(iii′) ...**` names no id of its own, so a root at `iii′` gives it no key (`Goal.name_units` names such
        # a line by a citation, and no citation writes `iii′`): it is not listed under `Alpha.iii`, and `--material`
        # does not root it (it did, and the generator stopped with a ValueError)
        text = ("# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n**(iii) First.** Prove first.\n\n"
                "**(iii′) Second.** Prove the bound over a field.\n")
        self.write("Alpha", text)
        self.commit()
        self.write("Alpha", text.replace(*EDIT))
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertEqual([(n, k) for n, k, _a, _b in self.asked(output)], [(3, "Alpha.1.1")])
        tree = cf.gg.GoalTree(self.root)
        self.assertEqual(sorted(cf.gg.assignable_titles(tree.roadmap("Alpha"))["iii"]), [7])
        with self.assertRaisesRegex(cf.gg.GoalError, r"Alpha\.iii: TauCetiRoadmap/Alpha/README\.md:7 is not an item"):
            cf.gg.find_item(tree, "Alpha.iii")
        # a citation names it by the id it writes, and lists it
        self.write("Beta", cites("iii"))
        self.assertEqual(cf.gg.find_item(cf.gg.GoalTree(self.root), "Alpha.iii")[1].line, 7)

    def test_one_key_heading_and_parenthesis(self) -> None:
        # `- Bound (§1.1): ...` names itself `§1.1`, which is `Alpha.1.1` as the heading `### 1.1` is: a goal rooted
        # at `§1.1` publishes the line under that key, and the check compares it whether or not one does
        text = ("# Roadmap: alpha\n\n### 1.1 First\n\n*Needs:* none.\n\nProve first over a field.\n\n### 1.2 Second\n\n"
                "*Needs:* 1.1.\n\n- Bound (§1.1): prove the bound over a ring.\n")
        for named, material in (("§1.1", (3, 13)), (None, None)):
            with self.subTest(named=named):
                self.setUp()
                self.one_key(text, [("over a ring", "over any ring")], "Alpha.1.1", [13], {13: "§1.1"}, material,
                             named=named, also=((9, "Alpha.1.2"),))
                self.setUp()
                self.one_key(text, [("over a ring", "over any ring"), ("over a field", "over any field")], "Alpha.1.1",
                             [3, 13], {13: "§1.1", 3: "1.1"}, material, named=named, also=((9, "Alpha.1.2"),))
        tree = cf.gg.GoalTree(self.root)
        self.assertEqual(cf.gg.find_item(tree, "Alpha.1.1")[1].line, 3)   # no goal roots `§1.1`: the heading

    def test_one_key_layer_parenthesis(self) -> None:
        # a line that names itself `Layer 1` in a parenthesis is `Alpha.Layer1`, as the layer is. A root `Layer 1` is
        # the layer, and no citation writes a section id with a space, so the line is an item only through a word of
        # no section's shape that a goal names (`Equifiers`), and then `--material` finds it
        for label, title, item, parent in (
                ("- **Equifiers (Layer 1).** ", "Equifiers", 17, "Alpha.2.1"),
                ("### Mod-ℓ representations (Layer 1)\n\n", "Mod-ℓ", 17, "Alpha.Layer2")):
            text = ("# Roadmap: alpha\n\n## Layer 1: Base\n\n### 1.1 First\n\n*Needs:* none.\n\nProve first.\n\n"
                    f"## Layer 2: More\n\n### 2.1 Second\n\n*Needs:* 1.1.\n\n{label}Prove the bound over a field.\n")
            parent_line = 13 if parent == "Alpha.2.1" else 11
            for named in (None, "Layer 1", title):
                with self.subTest(label=label[:10], named=named):
                    self.setUp()
                    self.write("Alpha", text)
                    if named is not None:
                        self.goal("Named", f'roadmap = "Alpha"\nsections = ["{named}"]')
                    self.commit()
                    self.write("Alpha", text.replace(*EDIT))
                    code, output = self.run_check()
                    self.assertEqual(code, 1, output)
                    asked = self.asked(output)
                    if named != title:
                        self.assertEqual([(n, k) for n, k, _a, _b in asked], [(parent_line, parent)])
                        continue
                    self.assertEqual([(n, k) for n, k, _a, _b in asked],
                                     [(parent_line, parent), (item, "Alpha.Layer1")])
                    self.assertEqual(self.published(f'roadmap = "Alpha"\nsections = ["{title}"]', "Alpha.Layer1"),
                                     (item, asked[1][3]))
                    self.assertEqual(cf.gg.find_item(cf.gg.GoalTree(self.root), "Alpha.Layer1")[1].line, item)
                    self.record_each(output)
                    self.assertEqual(self.run_check()[0], 0)

    def test_citation_order(self) -> None:
        # `1. **aux.** ...` is `Alpha.1.1.1`, which `§1.1.1` and `§aux` both reach. The check and the lists give it
        # the span of its own name, item 1, whichever README is read first (`Roadmap.unit_at`): the bold label's
        # would run to the end of the list
        text = ("# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n"
                "1. **aux.** Prove the bound over a field.\n2. Prove the converse.\n")
        transitions = set()
        for first, second in (("1.1.1", "aux"), ("aux", "1.1.1")):
            with self.subTest(first=first):
                self.setUp()
                self.write("Alpha", text)
                self.write("Beta", cites(first))
                self.write("Gamma", cites(second, "gamma"))
                self.commit()
                self.write("Alpha", text.replace(*EDIT))
                code, output = self.run_check()
                self.assertEqual(code, 1, output)
                asked = {k: (n, a, b) for n, k, a, b in self.asked(output)}
                self.assertEqual(sorted(asked), ["Alpha.1.1", "Alpha.1.1.1"])
                transitions.add(asked["Alpha.1.1.1"])
                for root in ('roadmap = "Alpha"\nsections = ["1.1.1"]', 'roadmap = "Alpha"\nsections = ["aux"]',
                             'roadmap = "Beta"', 'roadmap = "Gamma"'):
                    self.assertEqual(self.published(root, "Alpha.1.1.1"), (7, asked["Alpha.1.1.1"][2]), root)
                tree = cf.gg.GoalTree(self.root)
                rm = tree.roadmap("Alpha")
                [(u, _title, _ids)] = cf.gg.assignable_titles(rm, cf.gg.named_ids(tree, [rm])[rm])["1.1.1"].values()
                self.assertEqual((u.line, u.end), (7, 7))
        self.assertEqual(len(transitions), 1, transitions)

    def carried(self, key: str) -> dict[str, tuple[int, int, str]]:
        """goal -> (line, end, fp) of the item `key` in each goal's list, every goal file read on one tree in file
        order, as the generator reads them (`gen_goals.assess`), so that the id read first reaches a line first."""
        tree = cf.gg.GoalTree(self.root)
        goals, problems, _withdrawn, _own, _unwritten = cf.gg.assess(self.root, tree, frozenset())
        self.assertEqual(problems, [])
        return {g.stem: (u.line, u.end, tree.fingerprint(u)[:cf.gg.FP_SHOWN])
                for g in goals for u in g.closure.units if g.closure.slug[u] == key}

    def test_span_of_own_name(self) -> None:
        # a line that two ids reach has the span of its own name in the lists, as in the check, whichever id a list
        # reads first and whether one id or two name it. `1. **aux.** ...` is item 1 of §1.1, `Alpha.1.1.1`, which a
        # root or a citation `1.1.1` or `aux` reaches; the label's span would run to the end of the list. The item
        # `1. ...` of two paragraphs is named by `1` as a paragraph, whose span ends at the blank line; its own name
        # `1.1.1` is the item up to the next number
        labelled = ("# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n"
                    "1. **aux.** Prove the bound over a field.\n2. Prove the converse.\n")
        paragraphs = ("# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n"
                      "1. Prove the bound over a field.\n\n   It holds at every prime.\n\n2. Prove the converse.\n")
        rows = ((labelled, 7, {"Named": "1.1.1"}), (labelled, 7, {"Named": "aux"}), (labelled, 7, {"Beta": "aux"}),
                (labelled, 7, {"Beta": "1.1.1", "Gamma": "aux"}), (labelled, 7, {"Beta": "aux", "Gamma": "1.1.1"}),
                (paragraphs, 10, {"Named": "1"}), (paragraphs, 10, {"Beta": "1"}))
        for text, end, names in rows:
            with self.subTest(end=end, names=names):
                self.setUp()
                self.write("Alpha", text)
                for goal, ident in names.items():
                    if goal == "Named":
                        self.goal(goal, f'roadmap = "Alpha"\nsections = ["{ident}"]')
                    else:
                        self.write(goal, cites(ident, goal.lower()))
                        self.goal(goal, f'roadmap = "{goal}"')
                self.commit()
                before = self.carried("Alpha.1.1.1")
                self.write("Alpha", text.replace(*EDIT))
                after = self.carried("Alpha.1.1.1")
                code, output = self.run_check()
                self.assertEqual(code, 1, output)
                [asked] = [(n, a, b) for n, k, a, b in self.asked(output) if k == "Alpha.1.1.1"]
                self.assertEqual(sorted(after), sorted(names))
                for goal in names:
                    self.assertEqual((before[goal][:2], after[goal][:2]), ((7, end), (7, end)))
                    self.assertEqual((7, before[goal][2], after[goal][2]), asked)

    def listed(self) -> dict[str, dict[str, tuple[int, int, str]]]:
        """goal -> {key: (line, end, fp)} of Alpha's items in each goal's list, as `carried` reads them."""
        tree = cf.gg.GoalTree(self.root)
        goals, problems, _withdrawn, _own, _unwritten = cf.gg.assess(self.root, tree, frozenset())
        self.assertEqual(problems, [])
        return {g.stem: {g.closure.slug[u]: (u.line, u.end, tree.fingerprint(u)[:cf.gg.FP_SHOWN])
                         for u in g.closure.units if g.closure.slug[u].startswith("Alpha.")} for g in goals}

    def test_span_of_a_numbered_line_that_names_no_id(self) -> None:
        # `1. ...` under `### Remarks` names no id of its own: `1` reaches it as a paragraph, `Remarks.1` as the item
        # of the list, and a list that reaches it both ways names it by the id that cites it most. It is the item,
        # up to the next number, whichever id a list reads first, as the check has it under each key: the
        # paragraph's span would end at the blank line
        text = ("# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n### Remarks\n\n"
                "1. Prove the bound over a field.\n\n   It holds at every prime.\n\n2. Prove the converse.\n")
        second = ("at every prime", "at every place")

        def roots(*names: str) -> str:
            return "\n\n[[root]]\n".join(f'roadmap = "{n}"' for n in names)

        rows = (({"Beta": "1"}, ("Beta",), EDIT), ({"Gamma": "Remarks.1"}, ("Gamma",), EDIT),
                ({"Beta": "1", "Gamma": "Remarks.1"}, ("Beta", "Gamma"), EDIT),
                ({"Beta": "1", "Gamma": "Remarks.1"}, ("Gamma", "Beta"), EDIT),
                ({"Beta": "Remarks.1", "Gamma": "1", "Delta": "1"}, ("Beta", "Gamma", "Delta"), second))
        for cited, order, edit in rows:
            with self.subTest(order=order, edit=edit[0]):
                self.setUp()
                self.write("Alpha", text)
                for name, ident in cited.items():
                    self.write(name, cites(ident, name.lower()))
                self.goal("Named", roots(*order))
                self.commit()
                [(key, before)] = self.listed()["Named"].items()
                self.write("Alpha", text.replace(*edit))
                after = self.listed()["Named"][key]
                self.assertEqual((before[:2], after[:2]), ((9, 12), (9, 12)))
                code, output = self.run_check()
                self.assertEqual(code, 1, output)
                asked = self.asked(output)
                self.assertIn((9, key, before[2], after[2]), asked)
                self.assertEqual({k for _n, k, a, b in asked if k != "Alpha.1.1"}, {"Alpha.1", "Alpha.Remarks.1"})
        # with Alpha unchanged, a goal read first or citations read in another order change no list
        for case in ("goal added", "citations reordered"):
            with self.subTest(case):
                self.setUp()
                self.write("Alpha", text)
                self.write("Beta", cites("1"))
                self.write("Gamma", cites("Remarks.1", "gamma"))
                self.write("Top", "# Roadmap: top\n\n### 1.1 Base\n\n*Needs:* Beta §1.1, Gamma §1.1.\n")
                self.goal("Named", roots("Top") if case == "citations reordered" else roots("Beta", "Gamma"))
                self.commit()
                before = self.listed()["Named"]
                if case == "goal added":
                    self.goal("First", roots("Gamma"))
                    (self.root / "goals" / "First.toml").rename(self.root / "goals" / "0First.toml")
                else:
                    self.write("Top", "# Roadmap: top\n\n### 1.1 Base\n\n*Needs:* Gamma §1.1, Beta §1.1.\n")
                self.assertEqual(self.listed()["Named"], before)
                code, output = self.run_check()
                self.assertEqual([k for _n, k, _a, _b in self.asked(output)],
                                 ["Top.1.1"] if case == "citations reordered" else [], output)

    def rename_beside(self, before: list[str], after: list[str]) -> None:
        """Alpha's paragraphs `before` become `after`, labels whose keys are all `Alpha.A` (`one_key`), and a goal's
        root follows `Aα`, renamed `Aβ` and edited: the check asks for the transition the goal's list carries."""
        def text(labels: list[str]) -> str:
            ordinal = {"A": "first", "Aα": "second", "Aβ": "second", "Aγ": "third", "Aδ": "third"}
            return "# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n" + "".join(
                f"\n**{a}. Result {a}.**\n\nProve the {ordinal[a]} bound over "
                f"{'every commutative ring' if a == 'Aβ' else 'a field'}.\n" for a in labels)
        self.write("Alpha", text(before))
        self.goal("Named", 'roadmap = "Alpha"\nsections = ["Aα"]')
        self.commit()
        then = self.carried("Alpha.A")["Named"]
        self.write("Alpha", text(after))
        self.goal("Named", 'roadmap = "Alpha"\nsections = ["Aβ"]')
        now = self.carried("Alpha.A")["Named"]
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn((now[0], "Alpha.A", then[2], now[2]), self.asked(output))
        self.assertNotIn("ERROR", output)
        if len(after) > 2:
            others = ", ".join(str(n) for n in sorted({7, 11, 15} - {now[0]}))
            self.assertIn(f"; lines {others} have the key too", output)
        self.record_each(output)
        code, output = self.run_check()
        self.assertEqual(code, 0, output)

    def test_one_key_rename_beside_sibling(self) -> None:
        # a line whose label is renamed within its key (`Aα` to `Aβ`) is compared with each line of the key that no
        # id pairs, so it is asked for when another line of the key is added, removed or renamed in the same change:
        # each line left before is compared with each line left after
        for before, after in ((["A", "Aα"], ["Aβ"]), (["Aα"], ["A", "Aβ"]), (["A", "Aα"], ["A", "Aβ", "Aγ"]),
                              (["A", "Aα", "Aγ"], ["A", "Aβ"]), (["A", "Aα", "Aγ"], ["A", "Aβ", "Aδ"]),
                              (["A", "Aα"], ["A", "Aβ"])):
            with self.subTest(before=before, after=after):
                self.setUp()
                self.rename_beside(before, after)

    def test_root_moves_within_key(self) -> None:
        # `**A.**` and `**Aα.**` are both `Alpha.A`: a goal file the change edits so that it publishes the key from
        # the other line moves what its list records for the item to another section, and the check refuses it,
        # whether or not the README changes too, and while it lasts no entry passes it
        text = ("# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n**A. Result A.**\n\n"
                "Prove the first bound over a field.\n\n**Aα. Result Aα.**\n\nProve the second bound over a field.\n")
        moves = (("README unchanged", "Aα", "A", text, 7, 11), ("README unchanged", "A", "Aα", text, 11, 7),
                 ("A edited", "Aα", "A", text.replace("first bound over a field", "first bound over any ring"), 7, 11),
                 ("Aα removed", "Aα", "A", text.split("\n**Aα.")[0], 7, 11),
                 ("A removed", "A", "Aα", text.replace("**A. Result A.**\n\nProve the first bound over a field.\n\n", ""),
                  7, 7))
        for case, was, now, new, line, earlier in moves:
            with self.subTest(case, was=was, now=now):
                self.setUp()
                self.write("Alpha", text)
                self.goal("Named", f'roadmap = "Alpha"\nsections = ["{was}"]')
                self.commit()
                self.write("Alpha", new)
                self.goal("Named", f'roadmap = "Alpha"\nsections = ["{now}"]')
                code, output = self.run_check()
                self.assertEqual(code, 1, output)
                self.assertIn(f"ERROR: goals/Named.toml: `Alpha.A` is TauCetiRoadmap/Alpha/README.md:{line} here; at "
                              f"HEAD it was line {earlier}, a line with the same key that the change does not carry to "
                              "this one", output)
                self.assertIn("; 1 item that a goal moves to another line of its key.", output)
                self.record_each(output)
                code, output = self.run_check()
                self.assertEqual(code, 1, output)
                self.assertIn("ERROR: goals/Named.toml: `Alpha.A`", output)
        # not a move: the root kept while the lines change places; a root moved to a line of another key; a goal file
        # edited elsewhere; a new goal; and the line the goal moves to given a label of a key of its own
        swapped = text.replace("**A. Result A.**", "**X.**").replace("**Aα. Result Aα.**", "**A. Result A.**") \
            .replace("**X.**", "**Aα. Result Aα.**")
        for was, now, new, description in (("Aα", "Aα", swapped, "Named"), ("Aα", "1.1", text, "Named"),
                                           ("Aα", "Aα", text, "Edited"), (None, "A", text, "Named"),
                                           ("Aα", "B", text.replace("**A. Result A.**", "**B. Result B.**"), "Named")):
            with self.subTest(was=was, now=now, description=description):
                self.setUp()
                self.write("Alpha", text)
                if was is not None:
                    self.goal("Named", f'roadmap = "Alpha"\nsections = ["{was}"]')
                self.commit()
                self.write("Alpha", new)
                path = self.goal("Named", f'roadmap = "Alpha"\nsections = ["{now}"]')
                path.write_text(path.read_text(encoding="utf-8").replace('"Named."', f'"{description}."'),
                                encoding="utf-8")
                code, output = self.run_check()
                self.assertNotIn("ERROR", output)
                self.record_each(output)
                code, output = self.run_check()
                self.assertEqual(code, 0, output)
        # a goal file renamed in the change that moves its root is followed: the file the change adds is compared
        # with each file it removes whose roots name the same roadmaps. A rename alone, or a goal on another
        # roadmap in place of the one removed, moves nothing
        for case, now, error in (("renamed, root moved", 'roadmap = "Alpha"\nsections = ["A"]', True),
                                 ("renamed", 'roadmap = "Alpha"\nsections = ["Aα"]', False),
                                 ("another goal", 'roadmap = "Beta"', False)):
            with self.subTest(case):
                self.setUp()
                self.write("Alpha", text)
                self.goal("Named", 'roadmap = "Alpha"\nsections = ["Aα"]')
                self.commit()
                (self.root / "goals" / "Named.toml").unlink()
                self.goal("Renamed", now)
                code, output = self.run_check()
                self.assertEqual(code, 1 if error else 0, output)
                self.assertEqual("ERROR: goals/Renamed.toml (goals/Named.toml at HEAD): `Alpha.A` is "
                                 "TauCetiRoadmap/Alpha/README.md:7 here; at HEAD it was line 11" in output, error, output)
                self.assertEqual("ERROR" in output, error, output)

    def test_id_passes_to_another_line_of_its_key(self) -> None:
        # `**Aα1. Bound (A1).**` is `Alpha.A1`, reached by `Aα1` and by `A1` in its parenthesis. An added `**A1. Other.**`
        # takes `A1`, since a label that starts with an id comes before one that names it in a parenthesis, and a
        # goal that reaches `A1`, by a root or a citation, publishes the new line under the key while `Aα1` still
        # pairs the first: every two lines that share an id are compared. The same holds for an alias `(B2.1)` moved
        # to a line `Aα1` that the change adds
        head = "# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n"
        first = "**Aα1. Bound (A1).**\n\nProve the first bound over a field.\n"
        other = "\n**A1. Other.**\n\nProve the second bound over a field.\n"
        alias = ("**A1. Bound (B2.1).**\n\nProve the first bound over a field.\n",
                 "**A1. Bound.**\n\nProve the first bound over a field.\n\n**Aα1. Other (B2.1).**\n\n"
                 "Prove the second bound over a field.\n")
        for case, before, after, root, cited in (
                ("root A1", first, first + other, 'roadmap = "Alpha"\nsections = ["A1"]', None),
                ("Beta needs Alpha §A1", first, first + other, 'roadmap = "Beta"', "A1"),
                ("alias B2.1 moved", *alias, 'roadmap = "Alpha"\nsections = ["B2.1"]', None)):
            with self.subTest(case):
                self.setUp()
                self.write("Alpha", head + before)
                if cited is not None:
                    self.write("Beta", cites(cited))
                self.goal("Named", root)
                self.commit()
                then = self.carried("Alpha.A1")["Named"]
                self.write("Alpha", head + after)
                now = self.carried("Alpha.A1")["Named"]
                self.assertEqual((then[0], now[0]), (7, 11))
                code, output = self.run_check()
                self.assertEqual(code, 1, output)
                self.assertIn((11, "Alpha.A1", then[2], now[2]), self.asked(output))
                self.assertIn(f"Alpha.A1: fp {then[2]} → {now[2]} (own text)", output)
                self.assertIn("; line 7 has the key too", output)
                self.assertNotIn("ERROR", output)
                self.record_each(output)
                self.assertEqual(self.run_check()[0], 0)

    def test_goal_that_does_not_build(self) -> None:
        # a root at a line that names no id of its own, which no citation names, gives the item no key: the generator
        # refuses the goal, which is `gen_goals.py --validate`'s to report, and the check reads on
        text = ("# Roadmap: alpha\n\n### 1.1 Collection\n\n*Needs:* none.\n\n### Remarks\n\n"
                "1. Prove the bound over a field.\n\n   It holds at every prime.\n\n2. Prove the converse.\n")
        self.write("Alpha", text)
        self.goal("Named", 'roadmap = "Alpha"\nsections = ["1.1"]')
        self.commit()
        path = self.goal("Named", 'roadmap = "Alpha"\nsections = ["1.1", "1"]')
        with self.assertRaisesRegex(cf.gg.GoalError, r"README\.md:9 names no id of its own"):
            cf.gg.GoalFile(cf.gg.GoalTree(self.root), path)
        for edit in ((), EDIT):
            with self.subTest(edit=edit):
                self.write("Alpha", text.replace(*edit) if edit else text)
                code, output = self.run_check()
                self.assertNotIn("Traceback", output)
                self.assertEqual(code, 1 if edit else 0, output)
                self.assertEqual({k for _n, k, _a, _b in self.asked(output)},
                                 {"Alpha.1", "Alpha.Remarks.1"} if edit else set())

    def test_not_a_goal(self) -> None:
        self.record("")
        self.assertEqual(cf.gg.goal_paths(self.root), [])

    def test_shared_text_needs_no_entry(self) -> None:
        self.write("Alpha", ALPHA.replace("Rings are commutative.", "Rings are commutative and unital.")
                   .replace("## Layer 1: base\n", "## Layer 1: base\n\nFree modules only.\n"))
        code, output = self.run_check()
        self.assertEqual(code, 1, output)     # the layer is an item, and its introduction is its own text
        self.assertEqual(re.findall(r"UNCLASSIFIED: \S+ (\S+):", output), ["Alpha.Layer1"])
        self.write("Alpha", ALPHA.replace("Rings are commutative.", "Rings are commutative and unital."))
        code, output = self.run_check()
        self.assertEqual(code, 0, output)
        self.assertIn("0 sections of 0 roadmaps change fingerprint", output)

    def test_entry_of_an_earlier_rule_is_ignored(self) -> None:
        self.write("Alpha", ALPHA.replace("[Serre, §3.2]", "[Serre, §3.4]"))
        [entry] = self.suggested(self.run_check()[1], "section")
        entry = self.chosen(entry, "editorial")
        old = entry.replace("fp_rule = 2", "fp_rule = 1")
        self.assertNotEqual(old, entry)
        self.record(old + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn("UNCLASSIFIED: TauCetiRoadmap/Alpha/README.md:9: Alpha.1.1", output)
        self.assertIn("IGNORED: goals/fingerprint-changes/change.toml", output)
        self.record(old + "\n\n" + entry + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 0, output)
        self.assertIn("IGNORED: ", output)

    def test_conversion_form(self) -> None:
        good = dict(key='"Alpha.1.1"', from_rule="1", from_fp='"' + "0" * 12 + '"', to_rule="2",
                    to_fp='"' + "1" * 12 + '"', context='"' + "2" * 12 + "/" + "3" * 12 + '"',
                    roadmap_commit='"' + "4" * 40 + '"')

        def check(**over: str | None) -> tuple[int, str]:
            fields = {k: v for k, v in {**good, **over}.items() if v is not None}
            self.record("[[conversion]]\n" + "".join(f"{k} = {v}\n" for k, v in fields.items()))
            return self.run_check()
        self.assertEqual(check()[0], 0)
        for over in ({"to_rule": "1"}, {"from_fp": '"0"'}, {"context": '"' + "2" * 12 + '"'},
                     {"roadmap_commit": '"HEAD"'}, {"context": None}, {"kind": '"editorial"'}):
            with self.subTest(over):
                code, output = check(**over)
                self.assertEqual(code, 1, output)
                self.assertIn("ERROR: goals/fingerprint-changes/change.toml: [[conversion]] #1", output)

    def test_convert(self) -> None:
        """`convert_fingerprints.py` on records of a history with changes of both kinds recorded under rule 1."""
        fps = importlib.import_module("section_fingerprints")

        def texts(digits: int = 12) -> tuple[str, dict[str, tuple[str, str, str]]]:
            tree = cf.gg.GoalTree(self.root)
            [rm] = [r for r in tree.roadmaps.values() if r.rel == "TauCetiRoadmap/Alpha"]
            one, two = (fps.Fingerprints(self.root, rule) for rule in (1, 2))
            head = subprocess.run(["git", "-C", str(self.root), "rev-parse", "HEAD"], capture_output=True, text=True,
                                  check=True, env=self.env).stdout.strip()
            return head, {f"Alpha.{ident}": (one(u)[:digits], two(u)[:12], two.context(u))
                          for ident, lines in cf.gg.assignable_titles(rm).items() for u, _t, _i in lines.values()}

        def entry(key: str, was: str, now: str, kind: str) -> str:
            return (f'[[section]]\nkey = "{key}"\nfrom_fp = "{was}"\nto_fp = "{now}"\nfp_rule = 1\n'
                    f'kind = "{kind}"\n')

        def run(*args: str, lines: str = "") -> tuple[int, str]:
            r = subprocess.run([sys.executable, "-B", str(self.root / ".github/scripts/convert_fingerprints.py"), *args],
                               input=lines, capture_output=True, text=True, env=self.env, cwd=self.root)
            return r.returncode, r.stdout + r.stderr

        head, first = texts()
        whole = {k: fp for k, (fp, _to, _context) in texts(64)[1].items()}
        self.write("Alpha", ALPHA.replace("[Serre, §3.2]", "[Serre, §3.4]").replace("*Needs:* 1.2.", "*Needs:* 1.2. More."))
        second = texts()[1]
        self.record("\n".join(entry(k, first[k][0], second[k][0], kind)
                              for k, kind in (("Alpha.1.1", "editorial"), ("Alpha.1.3", "strengthened"))))
        self.commit()
        landed = texts()[0]
        path = self.root / RECORDS / "rule-2.toml"

        def rows() -> list[dict]:
            return tomllib.loads(path.read_text(encoding="utf-8"))["conversion"]

        # every digit a line gives is checked, those past the twelve of a conversion too. A refused line has no
        # row, nor has the text an editorial change leads from it to: what is left is where §1.3 was strengthened to
        def wrong(fp: str, n: int) -> str:
            return fp[:n - 1] + ("1" if fp[n - 1] == "0" else "0")
        for name, bad in (("suffix", {k: fp[:12] + "0" * 52 for k, fp in whole.items()}),
                          ("digit 12", {k: wrong(fp, 12) for k, fp in whole.items()}),
                          ("digit 13", {k: wrong(fp, 13) for k, fp in whole.items()}),
                          ("digit 64", {k: wrong(fp, 64) for k, fp in whole.items()})):
            with self.subTest(name):
                path.unlink(missing_ok=True)
                code, output = run("--write", "rule-2", lines="".join(
                    f"{k} {bad[k]} {head}\n" for k in ("Alpha.1.1", "Alpha.1.2")))
                self.assertEqual(code, 1, output)
                for k in ("Alpha.1.1", "Alpha.1.2"):
                    self.assertIn(f"REFUSED: {k} {bad[k]}: no text of the section has it at {head}", output)
                self.assertEqual([(r["key"], r["from_fp"]) for r in rows()], [("Alpha.1.3", second["Alpha.1.3"][0])])
        # a right fingerprint gives one conversion, whatever part of it the lines have
        written = set()
        for given in ((12,), (13,), (64,), (12, 64)):
            path.unlink(missing_ok=True)
            code, output = run("--write", "rule-2", lines="".join(
                f"{k} {whole[k][:n]} {head}\n" for k in ("Alpha.1.1", "Alpha.1.2") for n in given))
            self.assertEqual(code, 0, output)
            written.add(path.read_text(encoding="utf-8"))
        self.assertEqual(len(written), 1)

        # each line is held to its own commit, whatever converts its text: a right line beside it, whose commit may
        # sort before or after its own, or the editorial change that leads to it. `landed` has another text
        key, fp = "Alpha.1.1", whole["Alpha.1.1"]
        right, later = f"{key} {fp[:12]} {head}\n", second[key][0]
        tree = subprocess.run(["git", "-C", str(self.root), "rev-parse", f"{head}^{{tree}}"], capture_output=True,
                              text=True, check=True, env=self.env).stdout.strip()
        absent = {c: f"{c} cannot be read: not a commit of this repository" for c in ("0" * 40, "f" * 40, tree)}
        bad = {f"{key} {fp[:n]} {c}": f"{key} {fp[:n]}: {why}" for n in (12, 13, 64)
               for c, why in {**absent, landed: f"no text of the section has it at {landed}"}.items()}
        bad |= {f"{key} {later} {c}": f"{key} {later}: {why}"
                for c, why in {**absent, head: f"no text of the section has it at {head}"}.items()}
        bad |= {f"{k} {fp[:12]} {head}": f"{k} {fp[:12]}: no text of the section has it at {head}"
                for k in ("Alpha.9.9", "Gamma.1.1", "Alpha")}
        bad |= {line: f"{line}: not `KEY FP ROADMAP_COMMIT`"
                for line in (f"{key} {fp[:11]} {head}", f"{key} {fp[:12]} {head[:12]}", f"{key} {fp[:12]}")}

        def refuses(name: str, lines: dict[str, str], also: str = "") -> None:
            code, output = run("--write", name, lines=also + "".join(f"{line}\n" for line in lines))
            self.assertEqual(code, 1, output)
            self.assertEqual(sorted(re.findall(r"^REFUSED: (.*)$", output, re.M)), sorted(lines.values()))
        path.unlink()
        refuses("rule-2", bad, right)
        self.assertEqual([(r["key"], r["from_fp"], r["roadmap_commit"]) for r in rows()],
                         sorted([(key, fp[:12], head), (key, later, landed), ("Alpha.1.3", second["Alpha.1.3"][0], landed)]))
        # with every line refused, §1.1's later text gets no row either, though refused lines name it
        path.unlink()
        refuses("rule-2", bad)
        self.assertEqual([(r["key"], r["from_fp"]) for r in rows()], [("Alpha.1.3", second["Alpha.1.3"][0])])
        path.unlink()
        # a roadmap whose sections were strengthened in bulk
        self.record(f'[[roadmap]]\nroadmap = "Beta"\nkind = "strengthened"\nfp_rule = 1\nsections = 1\ndigest = "{"0" * 64}"\n',
                    "bulk.toml")
        code, output = run("--write", "rule-2", lines=f"Beta.1.1 {fp[:12]} {head}\n")
        self.assertEqual(code, 1, output)
        self.assertIn(f"REFUSED: Beta.1.1 {fp[:12]}: a [[roadmap]] entry strengthened sections of the roadmap", output)
        self.assertEqual([r["key"] for r in rows()], ["Alpha.1.3"])
        path.unlink()
        (self.root / RECORDS / "bulk.toml").unlink()

        code, output = run("--write", "rule-2", lines="".join(
            f"{k} {fp} {head}\n" for k, fp in (("Alpha.1.1", first["Alpha.1.1"][0]), ("Alpha.1.2", first["Alpha.1.2"][0]),
                                               ("Alpha.1.3", first["Alpha.1.3"][0]), ("Alpha.1.2", "f" * 12))))
        self.assertEqual(code, 1, output)
        self.assertIn(f"REFUSED: Alpha.1.3 {first['Alpha.1.3'][0]}: strengthened since, by {RECORDS}/change.toml", output)
        self.assertIn(f"REFUSED: Alpha.1.2 {'f' * 12}: no text of the section has it at {head}", output)
        self.assertEqual(
            sorted((r["key"], r["from_fp"], r["to_fp"], r["context"], r["roadmap_commit"]) for r in rows()),
            sorted([("Alpha.1.1", *first["Alpha.1.1"], head), ("Alpha.1.1", *second["Alpha.1.1"], landed),
                    ("Alpha.1.2", *first["Alpha.1.2"], head), ("Alpha.1.3", *second["Alpha.1.3"], landed)]))
        self.assertEqual(self.run_check()[0], 0)
        self.commit()
        self.assertEqual(run("--check")[0], 0)
        # what a file on record converts gets no second entry, and a wrong digit is refused all the same
        for fp, status in ((first["Alpha.1.2"][0], 0), (whole["Alpha.1.2"], 0), (whole["Alpha.1.2"][:12] + "0" * 52, 1)):
            code, output = run("--write", "again", lines=f"Alpha.1.2 {fp} {head}\n")
            self.assertEqual(code, status, output)
            self.assertFalse((self.root / RECORDS / "again.toml").exists())
        # and so is a line whose commit lacks the text, alone and beside a right one
        for also in ("", right):
            refuses("again", bad, also)
            self.assertFalse((self.root / RECORDS / "again.toml").exists())
        # a refused line gets no row for a later text that the files lack, which a right one does
        kept = path.read_text(encoding="utf-8")
        [entry_later] = [e for e in kept.split("\n\n") if f'from_fp = "{later}"' in e]
        path.write_text(kept.replace(entry_later + "\n\n", ""), encoding="utf-8")
        refuses("again", {line: why for line, why in bad.items() if later not in line})
        self.assertFalse((self.root / RECORDS / "again.toml").exists())
        self.assertEqual(run("--write", "again", lines=right)[0], 0)
        again = self.root / RECORDS / "again.toml"
        self.assertEqual([(r["from_fp"], r["roadmap_commit"])
                          for r in tomllib.loads(again.read_text(encoding="utf-8"))["conversion"]], [(later, landed)])
        again.unlink()
        path.write_text(kept, encoding="utf-8")
        # `--check` wants a commit too
        path.write_text(kept.replace(f'roadmap_commit = "{head}"', f'roadmap_commit = "{tree}"'), encoding="utf-8")
        code, output = run("--check")
        self.assertEqual(code, 1, output)
        self.assertIn(f"{tree} cannot be read: not a commit of this repository", output)
        path.write_text(kept, encoding="utf-8")
        path.write_text(path.read_text(encoding="utf-8").replace(first["Alpha.1.2"][1], "e" * 12), encoding="utf-8")
        code, output = run("--check")
        self.assertEqual(code, 1, output)
        self.assertIn("Alpha.1.2", output)

    def test_digest(self) -> None:
        a = cf.Change("A", "A.1", "r", 1, "0" * 12, "1" * 12, (), None)
        b = cf.Change("A", "A.2", "r", 2, "2" * 12, "3" * 12, (), None)
        self.assertEqual(cf.bulk_digest([a, b]), cf.bulk_digest([b, a]))
        self.assertNotEqual(cf.bulk_digest([a, b]), cf.bulk_digest([a]))
        self.assertNotEqual(cf.bulk_digest([a]), cf.bulk_digest([a], rule=1))


if __name__ == "__main__":
    unittest.main()
