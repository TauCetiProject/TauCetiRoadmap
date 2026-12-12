#!/usr/bin/env python3
"""Regression tests for `check_fingerprint_changes.py`, run on throwaway repository trees.

    python3 .github/scripts/test_check_fingerprint_changes.py
"""

from __future__ import annotations

import os
import pathlib
import re
import shutil
import subprocess
import sys
import tempfile
import unittest

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import check_fingerprint_changes as cf

SCRIPTS = ("check_fingerprint_changes.py", "gen_goals.py", "gen_umbrella.py", "roadmap_ids.py",
           "section_fingerprints.py")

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
        # a conventions edit changes every section of the roadmap, and one entry records it
        self.write("Alpha", ALPHA.replace("Rings are commutative.", "Rings are commutative and unital."))
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        for n, line in (("Layer1", 7), ("1.1", 9), ("1.2", 15), ("1.3", 19)):
            self.assertIn(f"UNCLASSIFIED: TauCetiRoadmap/Alpha/README.md:{line}: Alpha.{n}: ", output)
        self.assertIn("(opening material)", output)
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
        self.write("Alpha", ALPHA.replace("Rings are commutative.", "Rings are commutative and unital.")
                   .replace("*Needs:* 1.2.", "*Needs:* 1.2.\n\nAlso for modules."))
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
        many = "# Roadmap: many\n\nConventions.\n\n" + "".join(f"### 1.{n} S{n}\n\n*Needs:* none.\n\n"
                                                              for n in range(1, 13))
        self.write("Many", many)
        self.commit()
        self.write("Many", many.replace("Conventions.", "Other conventions."))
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

    def lowercase(self, text: str, old: str, new: str, parent: str, line: int, roots: tuple[str, ...]) -> None:
        """`Alpha.a`, which `text` defines and Beta cites, moves with `parent` when `old` becomes `new`, to
        the fingerprint a goal with each of `roots` publishes, and recording `parent` alone leaves it open."""
        self.write("Alpha", text)
        self.write("Beta", "# Roadmap: beta\n\n### 1.1 Base\n\n*Needs:* Alpha §a.\n")
        self.commit()
        self.write("Alpha", text.replace(old, new))
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        entries = {re.search(r'key = "([^"]+)"', e).group(1): e for e in self.suggested(output, "section")}
        self.assertEqual(sorted(entries), sorted(["Alpha.a", parent]))
        tree = cf.gg.GoalTree(self.root)
        for root in roots:
            path = self.root / "goals" / "Goal.toml"
            path.write_text(f'description = "Goal."\nassignable = true\n\n[[root]]\n{root}\n', encoding="utf-8")
            closure = cf.gg.GoalFile(tree, path).closure
            [u] = [u for u in closure.units if closure.slug[u] == "Alpha.a"]
            self.assertIn(f'to_fp = "{tree.fingerprint(u)[:cf.gg.FP_SHOWN]}"', entries["Alpha.a"])
            path.unlink()
        self.record(self.chosen(entries[parent], "strengthened") + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 1, output)
        self.assertIn(f"UNCLASSIFIED: TauCetiRoadmap/Alpha/README.md:{line}: Alpha.a: ", output)
        self.record("\n\n".join(self.chosen(e, "strengthened") for e in entries.values()) + "\n")
        code, output = self.run_check()
        self.assertEqual(code, 0, output)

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

    def test_not_a_goal(self) -> None:
        self.record("")
        self.assertEqual(cf.gg.goal_paths(self.root), [])

    def test_digest(self) -> None:
        a = cf.Change("A", "A.1", "r", 1, "0" * 12, "1" * 12, (), None)
        b = cf.Change("A", "A.2", "r", 2, "2" * 12, "3" * 12, (), None)
        self.assertEqual(cf.bulk_digest([a, b]), cf.bulk_digest([b, a]))
        self.assertNotEqual(cf.bulk_digest([a, b]), cf.bulk_digest([a]))
        self.assertNotEqual(cf.bulk_digest([a]), cf.bulk_digest([a], rule=2))


if __name__ == "__main__":
    unittest.main()
