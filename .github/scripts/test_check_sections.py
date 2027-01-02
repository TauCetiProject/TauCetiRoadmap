#!/usr/bin/env python3
"""Regression tests for `check_sections.py`, run on throwaway repository trees.

    python3 .github/scripts/test_check_sections.py
"""

from __future__ import annotations

import os
import pathlib
import shutil
import subprocess
import sys
import tempfile
import unittest

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import check_sections as cs

SCRIPTS = ("check_sections.py", "gen_goals.py", "gen_umbrella.py", "roadmap_ids.py", "section_fingerprints.py")

ALPHA = """# Roadmap: alpha

## Layer 1: base

### 1.1 First

*Needs:* none.

### 1.2 Second

*Needs:* 1.3.

### 1.3 Third

*Needs:* 1.2; 1.1.

### 1.4 Fourth

A section that says nothing of what it needs.

### 1.5 Route

*Needs:* 1.1 or 1.4.

### 1.6 Broken

*Needs:* Beta §9.9.

## Layer 2: in one piece

*Needs:* Layer 1.

{long}

## Layer 3: scoped

### 3.1 Left

### 3.2 Right

### 3.3 Aside

### Dependencies

§3.2 uses §3.1 and Beta §1.1.
""".replace("{long}", "A long layer. " * 40)
BETA = "# Roadmap: beta\n\n### 1.1 Base\n\n*Needs:* Mathlib `Finset.sum_comm`.\n"


class CheckSectionsTest(unittest.TestCase):
    def setUp(self) -> None:
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.base = pathlib.Path(tmp.name)

    def tree(self, name: str, active: dict[str, str]) -> pathlib.Path:
        root = self.base / name
        for rel, text in active.items():
            d = root / "TauCetiRoadmap" / rel
            d.mkdir(parents=True, exist_ok=True)
            (d / "README.md").write_text(text, encoding="utf-8")
        (root / "goals").mkdir()
        return root

    def write(self, root: pathlib.Path, rel: str, text: str) -> None:
        d = root / "TauCetiRoadmap" / rel
        d.mkdir(parents=True, exist_ok=True)
        (d / "README.md").write_text(text, encoding="utf-8")

    @staticmethod
    def command(root: pathlib.Path):
        """`check_sections.py` copied into `root`, as a function of its arguments giving (exit status, output)."""
        scripts = root / ".github" / "scripts"
        scripts.mkdir(parents=True)
        for name in SCRIPTS:
            shutil.copy(HERE / name, scripts)
        env = {k: v for k, v in os.environ.items() if not k.startswith("GIT_")}
        env.update(HOME=str(root), GIT_CONFIG_NOSYSTEM="1", GIT_CONFIG_GLOBAL=os.devnull)

        def run(*args):
            r = subprocess.run([sys.executable, "-B", str(scripts / "check_sections.py"), *args],
                               capture_output=True, text=True, env=env, cwd=root)
            return r.returncode, r.stdout + r.stderr
        return run, env

    @staticmethod
    def commit(root: pathlib.Path, env: dict) -> None:
        git = ["git", "-C", str(root), "-c", "user.name=t", "-c", "user.email=t@example.invalid"]
        if not (root / ".git").exists():
            subprocess.run(git + ["init", "-q"], check=True, env=env)
        subprocess.run(git + ["add", "-A"], check=True, env=env)
        subprocess.run(git + ["commit", "-qm", "base"], check=True, env=env)

    def test_each_kind(self) -> None:
        root = self.tree("kinds", {"Alpha": ALPHA, "Beta": BETA})
        found = [f.text for f in cs.findings(root, {"TauCetiRoadmap/Alpha"}, 400)]
        readme = "TauCetiRoadmap/Alpha/README.md"
        self.assertEqual(found, [
            f"CYCLE: Alpha.1.2 -> Alpha.1.3 -> Alpha.1.2 ({readme}:11; {readme}:15)",
            f"UNRESOLVED: {readme}:27: Beta §9.9: " + found[1].split(": ", 3)[3],
            f"HELD: {readme}:21: Alpha.1.5: route choice Alpha §1.1 or Alpha §1.4",
            f"HELD: {readme}:37: Alpha.3.1: Dependencies line 44 names sections of the layer in more than one place",
            f"HELD: {readme}:39: Alpha.3.2: Dependencies line 44 names sections of the layer in more than one place",
            f"NO-NEEDS: {readme}:17: Alpha.1.4",
            f"NO-NEEDS: {readme}:41: Alpha.3.3",
            f"UNSECTIONED: {readme}:29: Alpha.Layer2: 606 characters",
        ])
        # a section the layer's Dependencies text is about states its needs there (§3.1, §3.2), one it is not
        # about does not (§3.3); a *Needs:* line naming only library material states a need; a short layer is not reported
        self.assertEqual(cs.findings(root, {"TauCetiRoadmap/Beta"}, 400), [])
        self.assertEqual([f.kind for f in cs.findings(root, {"TauCetiRoadmap/Alpha"}, 8000)].count("UNSECTIONED"), 0)
        # a cycle is reported for a roadmap asked about only when one of its members is in it
        self.write(root, "Beta", BETA.replace("Mathlib `Finset.sum_comm`", "Alpha §1.1"))
        self.write(root, "Alpha", ALPHA.replace("*Needs:* none.", "*Needs:* Beta §1.1."))
        beta = [f.text for f in cs.findings(root, {"TauCetiRoadmap/Beta"}, 8000)]
        self.assertEqual(beta[:1], ["CYCLE: Alpha.1.1 -> Beta.1.1 -> Alpha.1.1 (TauCetiRoadmap/Alpha/README.md:7; "
                                    "TauCetiRoadmap/Beta/README.md:5)"])

    def test_lettered_layer(self) -> None:
        # a lettered layer carries no unit, and is held to the limit as a numbered one is; one with a section is not
        long = "A long layer. " * 40
        for ident in ("A", "ALS.F"):
            layer = f"## Layer {ident}: foundations\n\n*Needs:* none.\n\n{long}\n"
            gamma = f"# Roadmap: gamma\n\n{layer}\n## Layer B: sectioned\n\n### B1. One\n\n*Needs:* none.\n\n{long}\n"
            root = self.tree(f"lettered-{ident}", {"Gamma": gamma})
            found = [f.text for f in cs.findings(root, {"TauCetiRoadmap/Gamma"}, 400)]
            self.assertEqual(found, [f"UNSECTIONED: TauCetiRoadmap/Gamma/README.md:3: Gamma.Layer{ident}: "
                                     f"{len(layer)} characters"])
        run, _env = self.command(root)
        self.assertEqual(run("--roadmap", "Gamma", "--strict", "--layer-limit", "400")[0], 1)

    def test_command(self) -> None:
        clean = "# Roadmap: clean\n\n### 1.1 One\n\n*Needs:* none.\n\n### 1.2 Two\n\n*Needs:* 1.1.\n"
        warned = clean.replace("*Needs:* 1.1.", "*Needs:* 1.1; *other-target*.") + "\n### 1.3 Three\n"
        root = self.tree("command", {"Alpha": ALPHA, "Beta": BETA, "Clean": clean, "Warned": warned})
        run, _env = self.command(root)
        code, output = run("--roadmap", "Clean")
        self.assertEqual(code, 0, output)
        self.assertIn("check_sections: TauCetiRoadmap/Clean: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, "
                      "0 UNSECTIONED, 0 SLUG; 0 errors.", output)
        code, output = run("--roadmap", "Warned")
        self.assertEqual(code, 0, output)
        self.assertIn("NO-NEEDS: TauCetiRoadmap/Warned/README.md:11: Warned.1.3\n", output)
        self.assertIn("SLUG: TauCetiRoadmap/Warned/README.md:9: *other-target*: no unit of the README defines it\n",
                      output)
        self.assertEqual(run("--roadmap", "Warned", "--strict")[0], 1)
        twice = clean.replace("### 1.1 One", "### 1.1 One (*other-target*)") + "\n### 1.3 Three (*other-target*)\n\n" \
            "*Needs:* none.\n\n### 1.4 Four\n\n*Needs:* *other-target*.\n"
        self.write(root, "Twice", twice)
        code, output = run("--roadmap", "Twice", "--strict")
        self.assertEqual(code, 1, output)
        self.assertIn("UNRESOLVED: TauCetiRoadmap/Twice/README.md:17: Twice *other-target*: 2 units of the README "
                      "define it (lines 3, 11)\n", output)
        shutil.rmtree(root / "TauCetiRoadmap" / "Twice")
        code, output = run("--all", "--layer-limit", "400")
        self.assertEqual(code, 1, output)
        for kind in cs.KINDS:
            if kind != "PENDING":
                self.assertIn(f"\n{kind}: ", "\n" + output)
        self.assertEqual(run("--roadmap", "Omega")[0], 2)
        self.assertEqual(run()[0], 2)
        self.assertEqual(run("--base", "HEAD", "--all")[0], 2)

    def test_ratchet(self) -> None:
        root = self.tree("ratchet", {"Alpha": ALPHA, "Beta": BETA})
        run, env = self.command(root)
        self.commit(root, env)
        code, output = run("--base", "HEAD")
        self.assertEqual((code, output), (0, "check_sections: new against HEAD in 0 changed READMEs: 0 CYCLE, "
                                             "0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors.\n"))
        # pre-existing findings in a touched README pass, even moved down the file
        self.write(root, "Alpha", ALPHA.replace("## Layer 1: base\n", "## Layer 1: base\n\nMore text.\n"))
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 0, output)
        self.assertIn("in 1 changed README: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS", output)
        # a new unresolved reference, a new hold and a new section without needs (a warning) are new
        self.write(root, "Alpha", ALPHA.replace("*Needs:* Beta §9.9.", "*Needs:* Beta §9.9; Beta §8.8.")
                   .replace("*Needs:* none.", "*Needs:* 1.4 or 1.6.") + "\n## Layer 4: last\n\n### 4.1 Bare\n")
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 1, output)
        lines = output.splitlines()
        self.assertEqual([line.split(":")[0] for line in lines[:-1]], ["UNRESOLVED", "HELD", "NO-NEEDS"], output)
        self.assertIn("Beta §8.8", lines[0])
        self.assertIn("Alpha.1.1: route choice", lines[1])
        self.assertEqual(lines[2], "NO-NEEDS: TauCetiRoadmap/Alpha/README.md:49: Alpha.4.1")
        # only a new section without needs: a warning
        self.write(root, "Alpha", ALPHA + "\n## Layer 4: last\n\n### 4.1 Bare\n")
        self.assertEqual(run("--base", "HEAD")[0], 0)
        self.assertEqual(run("--base", "HEAD", "--strict")[0], 1)
        # a new README is held to everything, its warnings included
        self.write(root, "Alpha", ALPHA)
        self.write(root, "Gamma", "# Roadmap: gamma\n\n### 1.1 Bare\n")
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 1, output)
        self.assertIn("NO-NEEDS: TauCetiRoadmap/Gamma/README.md:3: Gamma.1.1\n", output)
        shutil.rmtree(root / "TauCetiRoadmap" / "Gamma")
        # restricted to named roadmaps: an unchanged one reports nothing new, a new one is held to everything
        self.write(root, "Gamma", "# Roadmap: gamma\n\n### 1.1 Bare\n")
        self.write(root, "Alpha", ALPHA.replace("*Needs:* Beta §9.9.", "*Needs:* Beta §8.8."))
        code, output = run("--base", "HEAD", "--roadmap", "Beta")
        self.assertEqual((code, output.splitlines()[-1]), (0, "check_sections: new against HEAD in 0 changed READMEs: "
                         "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors."), output)
        code, output = run("--base", "HEAD", "--roadmap", "Gamma")
        self.assertEqual(code, 1, output)
        self.assertEqual(output.splitlines()[0], "NO-NEEDS: TauCetiRoadmap/Gamma/README.md:3: Gamma.1.1")
        self.assertNotIn("Alpha", output)
        code, output = run("--base", "HEAD", "--roadmap", "Alpha")
        self.assertEqual(code, 1, output)
        self.assertIn("UNRESOLVED: TauCetiRoadmap/Alpha/README.md:27: Beta §8.8: ", output)
        self.assertNotIn("Gamma", output)
        shutil.rmtree(root / "TauCetiRoadmap" / "Gamma")
        self.write(root, "Alpha", ALPHA)
        # a fix that resolves a citation and so closes a cycle is new
        self.write(root, "Beta", BETA.replace("Mathlib `Finset.sum_comm`", "Alpha §1.6"))
        self.commit(root, env)
        self.write(root, "Alpha", ALPHA.replace("Beta §9.9", "Beta §1.1"))
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 1, output)
        self.assertIn("CYCLE: Beta.1.1 -> Alpha.1.6 -> Beta.1.1 (TauCetiRoadmap/Beta/README.md:5; "
                      "TauCetiRoadmap/Alpha/README.md:27)\n", output)
        self.assertIn("1 CYCLE, 0 UNRESOLVED", output)

    def test_lost_id(self) -> None:
        # Beta renumbers §1.1: the untouched READMEs that cite it are read, and their references to it are new,
        # naming the README that removed the id; a reference already unresolved at REV (Beta §9.9) is not
        delta = "# Roadmap: delta\n\n### 1.1 Uses beta\n\n*Needs:* Beta §1.1.\n"
        root = self.tree("lost", {"Alpha": ALPHA, "Beta": BETA, "Delta": delta})
        run, env = self.command(root)
        self.commit(root, env)
        self.write(root, "Beta", BETA.replace("### 1.1 Base", "### 1.2 Base"))
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 1, output)
        note = " (the id was removed by TauCetiRoadmap/Beta/README.md)"
        self.assertEqual(sorted(line.split(": ", 3)[1] + ": " + line.split(": ", 3)[2] + line[line.find(" (the"):]
                                for line in output.splitlines()[:-1]),
                         ["TauCetiRoadmap/Alpha/README.md:45: Beta §1.1" + note,
                          "TauCetiRoadmap/Delta/README.md:5: Beta §1.1" + note], output)
        # an edit that loses no id does not read the citing READMEs
        self.write(root, "Beta", BETA + "\nMore text.\n")
        self.assertEqual(run("--base", "HEAD")[0], 0)

    def test_lost_alias(self) -> None:
        # an id a unit carries besides its name, through a range heading (`2.3` of `2.1–2.3`) or a heading's
        # parenthesis (`B2.4`), is lost when the heading drops it: its untouched citers are read
        beta = "# Roadmap: beta\n\n### 2.1–2.3 Joined supplier\n\n*Needs:* none.\n\n### 2.4 Other (B2.4)\n\n*Needs:* none.\n"
        delta = "# Roadmap: delta\n\n### 1.1 Uses beta\n\n*Needs:* Beta §2.3; Beta §B2.4.\n"
        root = self.tree("lost-alias", {"Beta": beta, "Delta": delta})
        run, env = self.command(root)
        self.commit(root, env)
        self.write(root, "Beta", beta.replace("2.1–2.3", "2.1–2.2").replace(" (B2.4)", ""))
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 1, output)
        note = " (the id was removed by TauCetiRoadmap/Beta/README.md)"
        for ident in ("2.3", "B2.4"):
            self.assertIn(f"UNRESOLVED: TauCetiRoadmap/Delta/README.md:5: Beta §{ident}: ", output)
        self.assertEqual(output.count(note), 2, output)
        self.assertEqual(cs.unit_ids("TauCetiRoadmap/Beta", beta.encode()),
                         {"Beta §2.1", "Beta §2.2", "Beta §2.3", "Beta §2.4", "Beta §B2.4", "Beta §Roadmap",
                          "Beta Layer 2.1", "Beta Layer 2.2", "Beta Layer 2.3", "Beta Layer 2.4", "Beta Layer B2.4"})

    def test_lost_citation_only_id(self) -> None:
        # an id that only a citation finds, on a line that is no unit of its own (a heading whose id is only in its
        # parenthesis, an item of a numbered list), is lost as a unit's is
        beta = ("# Roadmap: beta\n\n### Joined supplier (B1.1)\n\n*Needs:* none.\n\n"
                "### 2.4 Steps\n\n*Needs:* none.\n\n1. One.\n2. Two.\n")
        delta = "# Roadmap: delta\n\n### 1.1 Uses beta\n\n*Needs:* Beta §B1.1; Beta §2.4.2.\n"
        root = self.tree("lost-citation-only", {"Beta": beta, "Delta": delta})
        run, env = self.command(root)
        self.commit(root, env)
        self.assertEqual(run("--all")[0], 0)
        self.write(root, "Beta", beta.replace("(B1.1)", "(B1.2)").replace("2. Two.\n", ""))
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 1, output)
        note = " (the id was removed by TauCetiRoadmap/Beta/README.md)"
        for ident in ("B1.1", "2.4.2"):
            self.assertIn(f"UNRESOLVED: TauCetiRoadmap/Delta/README.md:5: Beta §{ident}: ", output)
        self.assertEqual(output.count(note), 2, output)
        self.assertEqual(cs.unit_ids("TauCetiRoadmap/Beta", beta.encode()),
                         {"Beta §B1.1", "Beta §2.4", "Beta §2.4.1", "Beta §2.4.2", "Beta §1", "Beta §2", "Beta §Joined",
                          "Beta §Roadmap", "Beta Layer B1.1", "Beta Layer 2.4", "Beta Layer 2.4.1", "Beta Layer 2.4.2"})

    def test_deleted_supplier(self) -> None:
        # Beta's README is deleted, its citers untouched: their references to it are new, as for a lost id
        delta = "# Roadmap: delta\n\n### 1.1 Uses beta\n\n*Needs:* Beta §1.1.\n"
        root = self.tree("deleted", {"Alpha": ALPHA, "Beta": BETA, "Delta": delta})
        run, env = self.command(root)
        self.commit(root, env)
        shutil.rmtree(root / "TauCetiRoadmap" / "Beta")
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 1, output)
        note = " (the id was removed by TauCetiRoadmap/Beta/README.md)"
        self.assertIn("UNRESOLVED: TauCetiRoadmap/Delta/README.md:5: Beta §1.1: no roadmap has that name" + note,
                      output)
        self.assertIn("UNRESOLVED: TauCetiRoadmap/Alpha/README.md:45: Beta §1.1: no roadmap has that name" + note,
                      output)
        self.assertNotIn("§9.9", output)
        self.assertIn("in 1 changed README: 0 CYCLE, 2 UNRESOLVED", output)
        # moved to Completed/, Beta is no deletion: its §1.1 is done; an id the archived README lacks is lost
        (root / "Completed" / "Beta").mkdir(parents=True)
        (root / "Completed" / "Beta" / "README.md").write_text(BETA, encoding="utf-8")
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 0, output)
        self.assertIn("in 1 changed README: 0 CYCLE, 0 UNRESOLVED", output)
        (root / "Completed" / "Beta" / "README.md").write_text(BETA.replace("### 1.1", "### 1.2"), encoding="utf-8")
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 1, output)
        self.assertIn("UNRESOLVED: TauCetiRoadmap/Delta/README.md:5: Beta §1.1: ", output)

    def test_archived_renamed(self) -> None:
        # archived under another directory name, Beta keeps its id but not the name its citers use
        delta = "# Roadmap: delta\n\n### 1.1 Uses beta\n\n*Needs:* Beta §1.1.\n"
        root = self.tree("renamed", {"Beta": BETA, "Delta": delta})
        (root / "TauCetiRoadmap" / "Beta" / "metadata.toml").write_text('id = "StableBeta"\n', encoding="utf-8")
        run, env = self.command(root)
        self.commit(root, env)
        (root / "Completed").mkdir()
        shutil.move(root / "TauCetiRoadmap" / "Beta", root / "Completed" / "Beta")
        self.assertEqual(run("--base", "HEAD")[0], 0)
        shutil.move(root / "Completed" / "Beta", root / "Completed" / "RenamedBeta")
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 1, output)
        self.assertIn("UNRESOLVED: TauCetiRoadmap/Delta/README.md:5: Beta §1.1: no roadmap has that name"
                      " (the id was removed by TauCetiRoadmap/Beta/README.md)\n", output)

    def test_archived_supplier(self) -> None:
        # an already archived README that renumbers or loses a cited id breaks its active citers as an active one does
        delta = "# Roadmap: delta\n\n### 1.1 Uses beta\n\n*Needs:* Beta §1.1.\n"
        root = self.tree("archived", {"Delta": delta})
        (root / "Completed" / "Beta").mkdir(parents=True)
        archived = root / "Completed" / "Beta" / "README.md"
        archived.write_text(BETA, encoding="utf-8")
        run, env = self.command(root)
        self.commit(root, env)
        self.assertEqual(run("--base", "HEAD")[0], 0)
        archived.write_text(BETA + "\nMore text.\n", encoding="utf-8")
        self.assertEqual(run("--base", "HEAD")[0], 0)
        note = " (the id was removed by Completed/Beta/README.md)"
        archived.write_text(BETA.replace("### 1.1", "### 1.2"), encoding="utf-8")
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 1, output)
        self.assertIn("UNRESOLVED: TauCetiRoadmap/Delta/README.md:5: Beta §1.1: ", output)
        self.assertIn(note + "\n", output)
        self.assertIn("in 1 changed README: 0 CYCLE, 1 UNRESOLVED", output)
        archived.unlink()
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 1, output)
        self.assertIn("UNRESOLVED: TauCetiRoadmap/Delta/README.md:5: Beta §1.1: no roadmap has that name" + note,
                      output)

    def test_missing_roadmap(self) -> None:
        # an explicit citation of a roadmap that does not exist is unresolved, and new in a changed README
        delta = "# Roadmap: delta\n\n### 1.1 Uses beta\n\n*Needs:* Beta §1.1.\n"
        root = self.tree("missing", {"Beta": BETA, "Delta": delta})
        run, env = self.command(root)
        self.commit(root, env)
        self.write(root, "Delta", delta.replace("Beta §1.1.", "Beta §1.1; MissingRoadmap §1.1."))
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 1, output)
        self.assertIn("UNRESOLVED: TauCetiRoadmap/Delta/README.md:5: MissingRoadmap §1.1: no roadmap has that name\n",
                      output)
        self.assertEqual(run("--roadmap", "Delta")[0], 1)


    def test_labelled_needs(self) -> None:
        # a Needs label may say in a parenthesis what it is about, on a line of its own, after a sentence, or
        # wrapping to the next line; each such label opens a statement and ends the one before it
        labelled = """# Roadmap: alpha

### 1.1 One

*Needs:* none.
*Needs (dimension):* 1.2.

### 1.2 Two

*Needs:* 1.1.

### 1.3 Three

Text. *Needs:* none. *Needs (the comparison
clause):* 1.4.

### 1.4 Four

*Needs (construction):* none. **Needs (rest):** 1.3.
"""
        root = self.tree("labelled", {"Alpha": labelled})
        readme = "TauCetiRoadmap/Alpha/README.md"
        self.assertEqual([f.text for f in cs.findings(root, {"TauCetiRoadmap/Alpha"}, 8000)], [
            f"CYCLE: Alpha.1.1 -> Alpha.1.2 -> Alpha.1.1 ({readme}:6; {readme}:10)",
            f"CYCLE: Alpha.1.3 -> Alpha.1.4 -> Alpha.1.3 ({readme}:14; {readme}:19)",
        ])


    def needs_read(self, root: pathlib.Path, name: str) -> list[tuple[int, str, str | None]]:
        """(line, reference, what it resolves to) of each reference the README of `name` makes in its statements."""
        tree = cs.gu.Tree(root)
        rm = tree.roadmaps[name]
        return [(int(r.where.rsplit(":", 1)[1]), r.what.replace(" (*Needs:*)", ""),
                 None if r.target is None else f"{r.target.kind} line {r.target.line}") for r in tree.refs(rm)]

    def test_capitalised_word(self) -> None:
        # a capitalised word that names no roadmap locates the ids right after it, up to a separator right after
        # a word, and the reading goes on after them; past it an id that does not resolve is not read, nor is a
        # source's key (`AT09 §1.1`), what a source's word locates (`pp. 4–5`), or an id in a later sentence; a
        # library's name, and a capitalised word right before an id or a sign (`Kato §1.4`), stop the clause
        text = """# Roadmap: alpha

### 1.1 One

*Needs:* the von Neumann algebra above, 1.2; Peterson, §1.3, pp. 4–5, and Néron models §1.4, Hilbert spaces, §9.9;
Kato §1.4 and the bound, 1.3.

### 1.2 Two

*Needs:* Product formulas: AT09 §1.1, AT09 line 84, equations (1.3) and the bound, 1.4. Hilbert spaces, 1.3.

### 1.3 Three

*Needs:* Mathlib groups, 1.4.

### 1.4 Four

*Needs:* none.

## References

- **AT09.** Anderson and Thakur.
"""
        root = self.tree("capitalised", {"Alpha": text})
        self.assertEqual(self.needs_read(root, "Alpha"), [
            (5, "Alpha §1.2", "section line 8"),
            (10, "Alpha §1.4", "section line 16"),
        ])


    def test_own_labels(self) -> None:
        # a label of the README's own that does not read as a section id (`V4.Core`) is read where a bare id is,
        # and after an author's comma; one of its shape that names nothing is unresolved (`V4.Missing`, `V6`)
        text = """# Roadmap: alpha

## Layer 4: four

**V4.Core — the core.** Text.

*Needs:* none.

**V4.Next — the next.** Text.

*Needs:* V4.Core, V4.Missing; Peterson, V4.Core, V6's trace.
"""
        root = self.tree("labels", {"Alpha": text})
        self.assertEqual(self.needs_read(root, "Alpha"), [
            (11, "Alpha §V4.Core", "section line 5"),
            (11, "Alpha §V4.Missing", None),
            (11, "Alpha §V4.Core", "section line 5"),
            (11, "Alpha §V6", None),
        ])


    def test_slugs(self) -> None:
        # a hyphenated slug in italics names the one unit of the README that defines it, in a heading's parenthesis
        # or right after a bold label; one defined nowhere creates no need and is reported, never as an error (it may
        # be another roadmap's); one defined twice is unresolved; an italic word is no slug, one right after a
        # citation is the cited roadmap's, and a cue governs one
        text = """# Roadmap: alpha

## Layer 1: one

### 1.1 One (*first-target*)

*Needs:* *second-target*; *first-target*; *twice-defined*; *nowhere-defined*; *emphasis*.

### 1.2 Two

**The second statement.** (*second-target*) Text.

**Again.** *twice-defined* Text.

*Needs:* *first-target*.

### 1.3 Three

**Once more.** (*twice-defined*) Text.

*Needs:* nothing without *fourth-target*; Beta §1.1 *first-target*.

### 1.4 Four (*fourth-target*)

*Needs:* *twice-defined* in 1.3, as *third-target*.

**Third.** (*third-target*)
"""
        root = self.tree("slugs", {"Alpha": text, "Beta": BETA})
        readme = "TauCetiRoadmap/Alpha/README.md"
        twice = "Alpha *twice-defined*: 2 units of the README define it (lines 9, 17)"
        self.assertEqual([f.text for f in cs.findings(root, {"TauCetiRoadmap/Alpha"}, 8000)], [
            f"CYCLE: Alpha.1.1 -> Alpha.1.2 -> Alpha.1.1 ({readme}:7; {readme}:15)",
            f"UNRESOLVED: {readme}:7: {twice}",
            f"UNRESOLVED: {readme}:25: {twice}",
            f"SLUG: {readme}:7: *nowhere-defined*: no unit of the README defines it",
        ])
        self.assertEqual([r for r in self.needs_read(root, "Alpha") if r[0] >= 21], [
            (21, "Alpha *fourth-target*", "section line 23"), (21, "Beta §1.1", "section line 3"),
            (25, "Alpha *twice-defined*", None), (25, "Alpha §1.3", "section line 17"),
            (25, "Alpha *third-target*", "section line 23")])

    def test_slug_after_bold_needs(self) -> None:
        # a slug right after a bold `**Needs:**` or `**Prerequisites:**` label is cited there, not defined
        for label in ("**Needs:**", "**Prerequisites:**", "**Needs (dimension):**"):
            text = f"# Roadmap: alpha\n\n### 1.1 Consumer\n\n{label} *local-target*.\n\n" \
                   "### 1.2 Supplier (*local-target*)\n\n*Needs:* none.\n"
            root = self.tree("slug-bold-" + label.strip("*:").split()[0].lower() + str(len(label)), {"Alpha": text})
            self.assertEqual(self.needs_read(root, "Alpha"), [(5, "Alpha *local-target*", "section line 7")], label)
            self.assertEqual([f.text for f in cs.findings(root, {"TauCetiRoadmap/Alpha"}, 8000)], [], label)


    def test_slug_lost(self) -> None:
        # against a commit where a cited slug named a unit of the README, a change that leaves it naming none
        # loses that need, an error even without --strict; a slug that named nothing then stays a warning
        text = "# Roadmap: alpha\n\n### 1.1 Consumer\n\n*Needs:* *local-target*; *never-defined*.\n\n" \
               "### 1.2 Supplier (*local-target*)\n\n*Needs:* none.\n"
        root = self.tree("slug-lost", {"Alpha": text})
        run, env = self.command(root)
        self.commit(root, env)
        self.write(root, "Alpha", text.replace("(*local-target*)", "(*renamed-target*)"))
        for args in (("--base", "HEAD"), ("--base", "HEAD", "--strict")):
            code, output = run(*args)
            self.assertEqual(code, 1, output)
            self.assertIn("SLUG: TauCetiRoadmap/Alpha/README.md:5: *local-target*: no unit of the README defines it "
                          "(it named Alpha.1.2 at HEAD)\n", output)
            self.assertNotIn("never-defined", output)
        self.write(root, "Alpha", text + "\n### 1.3 Later\n\n*Needs:* *other-target*.\n")
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 0, output)
        self.assertIn("SLUG: TauCetiRoadmap/Alpha/README.md:13: *other-target*: no unit of the README defines it\n", output)

    def test_later_use(self) -> None:
        # a reference that applies the present unit later is its consumer (`§1.3 later uses it`, `applied later in
        # §1.2`, `1.2's comparison is a later application`)
        text = """# Roadmap: alpha

### 1.1 One

*Needs:* none. Its form is applied later in §1.2, and 1.2's comparison is a later application.

### 1.2 Two

*Needs:* 1.1. §1.3 later uses it.

### 1.3 Three

*Needs:* 1.2.
"""
        root = self.tree("later", {"Alpha": text})
        self.assertEqual([f.text for f in cs.findings(root, {"TauCetiRoadmap/Alpha"}, 8000)], [])

    def test_order(self) -> None:
        # `3.1 precedes 3.2` states that 3.2 comes after 3.1: 3.2 is no need of the sections the sentence is about
        text = """# Roadmap: alpha

## Layer 2: two

### 2.1 Left

### 2.2 Right

### Dependencies

3.1 precedes 3.2.

## Layer 3: three

### 3.1 First

*Needs:* none.

### 3.2 Second

*Needs:* 2.1.
"""
        root = self.tree("order", {"Alpha": text})
        self.assertEqual([f.text for f in cs.findings(root, {"TauCetiRoadmap/Alpha"}, 8000)], [])

    def test_hyphenated_ids(self) -> None:
        # after a sign, a hyphenated id is read whole, its hyphen also written as a minus (`§C−1.2`), in a list and
        # a range; a plain hyphen between two ids the cited roadmap defines is a range (`§A-3`); a hyphenated id it
        # does not define stays whole, and unresolved (`§B-2`, `§B−2`)
        alpha = """# Roadmap: alpha

### 1.1 One

*Needs:* Beta §C-1.1, Beta §C−1.2 and Beta §§C−1.1–C−1.3, C1.1; Beta C−1.2.

### 1.2 Two

*Needs:* Beta §A-3; Beta §A−3; Beta §B-2; Beta §B−2.
"""
        beta = """# Roadmap: beta

## Layer C-1: local

### C-1.1 One

### C-1.2 Two

### C-1.3 Three

## Layer C1: global

### C1.1 Four

## Layer 4: letters

### A Left

### 3 Right

### A-3 Joined
"""
        root = self.tree("hyphenated", {"Alpha": alpha, "Beta": beta})
        self.assertEqual(self.needs_read(root, "Alpha"), [
            (5, "Beta §C-1.1", "section line 5"), (5, "Beta §C-1.2", "section line 7"),
            (5, "Beta §C-1.1", "section line 5"), (5, "Beta §C-1.3", "section line 9"),
            (5, "Beta §C1.1", "section line 13"), (5, "Beta §C-1.2", "section line 7"),
            (5, "Beta §C-1.2", "section line 7"),
            (9, "Beta §A", "section line 17"), (9, "Beta §3", "section line 19"),
            (9, "Beta §A-3", "section line 21"),
            (9, "Beta §B-2", None), (9, "Beta §B-2", None),
        ])

    def test_hyphenated_range_family(self) -> None:
        # a range of hyphenated ids takes only hyphenated ids between its ends, a range of ids without a hyphen
        # only ids without one, however the headings interleave
        alpha = "# Roadmap: alpha\n\n### 1.1 One\n\n*Needs:* Beta §§C−1.1–C−1.3; Beta §§C1.1–C1.3.\n"
        beta = "# Roadmap: beta\n\n### C-1.1 A\n\n### C1.1 B\n\n### C1.2 C\n\n### C-1.2 D\n\n### C-1.3 E\n\n### C1.3 F\n"
        root = self.tree("hyphen-range-family", {"Alpha": alpha, "Beta": beta})
        self.assertEqual(self.needs_read(root, "Alpha"), [
            (5, "Beta §C-1.1", "section line 3"), (5, "Beta §C-1.3", "section line 11"),
            (5, "Beta §C-1.2", "section line 9"),
            (5, "Beta §C1.1", "section line 5"), (5, "Beta §C1.3", "section line 13"),
            (5, "Beta §C1.2", "section line 7"),
        ])

    def test_hyphenated_colon_suffix(self) -> None:
        # a hyphenated id is read with its `:word` parts; one the cited roadmap does not define stays whole, and
        # unresolved, rather than naming the id before its colon; a colon after the id ends it
        alpha = """# Roadmap: alpha

### 1.1 One

*Needs:* Beta §C-1.1:integral.1; Beta §C−1.1:integral.1; Beta C-1.1:integral.1.

### 1.2 Two

*Needs:* Beta §C-1.1:missing.1; Beta §C-1.1: the base case.
"""
        beta = "# Roadmap: beta\n\n### C-1.1 One\n\n*Needs:* none.\n\n### C-1.1:integral.1 Two\n\n*Needs:* none.\n"
        root = self.tree("hyphen-colon", {"Alpha": alpha, "Beta": beta})
        self.assertEqual(self.needs_read(root, "Alpha"), [
            (5, "Beta §C-1.1:integral.1", "section line 7"), (5, "Beta §C-1.1:integral.1", "section line 7"),
            (5, "Beta §C-1.1:integral.1", "section line 7"),
            (9, "Beta §C-1.1:missing.1", None), (9, "Beta §C-1.1", "section line 3"),
        ])

    def test_hyphenated_id_removed(self) -> None:
        # Beta renumbers §C-1.1 and keeps §C: a citation of §C-1.1, with a minus or a hyphen, stays a citation of that
        # id, unresolved, and is new against the commit before
        alpha = "# Roadmap: alpha\n\n### 1.1 One\n\n*Needs:* Beta §C−1.1.\n\n### 1.2 Two\n\n*Needs:* Beta §C-1.1.\n"
        beta = "# Roadmap: beta\n\n### C Background\n\n*Needs:* none.\n\n### C-1.1 Actual supplier\n\n*Needs:* none.\n"
        root = self.tree("hyphen-removed", {"Alpha": alpha, "Beta": beta})
        self.assertEqual(self.needs_read(root, "Alpha"), [(5, "Beta §C-1.1", "section line 7"),
                                                          (9, "Beta §C-1.1", "section line 7")])
        run, env = self.command(root)
        self.commit(root, env)
        self.write(root, "Beta", beta.replace("C-1.1", "C-1.2"))
        self.assertEqual(self.needs_read(root, "Alpha"), [(5, "Beta §C-1.1", None), (9, "Beta §C-1.1", None)])
        code, output = run("--base", "HEAD")
        self.assertEqual(code, 1, output)
        self.assertIn("UNRESOLVED: TauCetiRoadmap/Alpha/README.md:5: Beta §C-1.1: ", output)
        self.assertIn("UNRESOLVED: TauCetiRoadmap/Alpha/README.md:9: Beta §C-1.1: ", output)


    def test_range_heading(self) -> None:
        # a heading whose label is a range of ids differing in their last number defines each of them as its own
        # unit, unless another line defines it (`**2.2 Own.**`); ids outside the range (`2.4`) stay unresolved
        alpha = """# Roadmap: alpha

## Layer 2: two

### 2.1–2.3. Joined statements

1. First.
2. Second.

**2.2 Own.** Text.

*Needs:* none.

### 2.5 Later

*Needs:* §2.3, 2.2 and 2.4; Beta §1.1.
"""
        beta = """# Roadmap: beta

### 1.1 Base

*Needs:* Alpha §2.3, Alpha §2.1.
"""
        root = self.tree("range-heading", {"Alpha": alpha, "Beta": beta})
        self.assertEqual(self.needs_read(root, "Alpha"), [
            (16, "Alpha §2.3", "section line 5"), (16, "Alpha §2.2", "section line 10"),
            (16, "Alpha §2.4", None), (16, "Beta §1.1", "section line 3"),
        ])
        self.assertEqual(self.needs_read(root, "Beta"), [
            (5, "Alpha §2.3", "section line 5"), (5, "Alpha §2.1", "section line 5"),
        ])


    def side(self, root: pathlib.Path, env: dict, branch: str, active: dict[str, str], parent: str = "HEAD") -> str:
        """A commit on `branch`, off `parent` (with no parent when it is None, from HEAD's tree), that writes the
        READMEs `active`, as the head of a supplier's pull request; the work tree and the index are left alone.
        Its id."""
        env = dict(env, GIT_INDEX_FILE=str(self.base / f"{branch}.index"), GIT_AUTHOR_NAME="t", GIT_COMMITTER_NAME="t",
                   GIT_AUTHOR_EMAIL="t@example.invalid", GIT_COMMITTER_EMAIL="t@example.invalid")

        def git(*args, data=None):
            return subprocess.run(["git", "-C", str(root), *args], check=True, env=env, capture_output=True,
                                  input=data, text=True).stdout.strip()
        git("read-tree", parent or "HEAD")
        for rel, text in active.items():
            blob = git("hash-object", "-w", "--stdin", data=text)
            git("update-index", "--add", "--cacheinfo", f"100644,{blob},TauCetiRoadmap/{rel}/README.md")
        sha = git("commit-tree", git("write-tree"), *(("-p", parent) if parent else ()), "-m", branch)
        git("update-ref", f"refs/heads/{branch}", sha)
        return sha

    def test_pending(self) -> None:
        # Delta cites NewSupply, a roadmap that only an open pull request adds: with its head as --pending, the citation
        # is PENDING, not an error; without, the output is as it was
        supp = "# Roadmap: supp\n\n### 1.1 Supplied\n\n*Needs:* none.\n"
        delta = "# Roadmap: delta\n\n### 1.1 Uses supp\n\n*Needs:* Beta §1.1; NewSupply §1.1.\n"
        root = self.tree("pending", {"Beta": BETA})
        run, env = self.command(root)
        self.commit(root, env)
        sha = self.side(root, env, "supplier", {"NewSupply": supp})
        self.assertFalse((root / "TauCetiRoadmap" / "NewSupply").exists())
        self.write(root, "Delta", delta)
        unresolved = "UNRESOLVED: TauCetiRoadmap/Delta/README.md:5: NewSupply §1.1: no roadmap has that name\n"
        code, output = run("--roadmap", "Delta")
        self.assertEqual((code, output[:output.rindex(" (")]), (1, unresolved + "check_sections: TauCetiRoadmap/Delta: "
                         "0 CYCLE, 1 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 1 error."))
        pending = f"PENDING: TauCetiRoadmap/Delta/README.md:5: NewSupply §1.1: resolves to NewSupply.1.1 in NewSupply at {sha[:12]}\n"
        for args in (("--roadmap", "Delta"), ("--all",), ("--roadmap", "Delta", "--strict")):
            code, output = run(*args, "--pending", sha)
            self.assertEqual(code, 0, (args, output))
            self.assertIn(pending, output)
            self.assertIn("0 CYCLE, 0 UNRESOLVED, 1 PENDING, 0 HELD", output)
        # a new README: PENDING is not an error there either, nor with --strict
        code, output = run("--base", "HEAD", "--pending", "supplier")
        self.assertEqual((code, output.splitlines()), (0, [pending.rstrip(), "check_sections: new against HEAD in 1 "
                         "changed README: 0 CYCLE, 0 UNRESOLVED, 1 PENDING, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; "
                         "0 errors."]), output)
        self.assertEqual(run("--base", "HEAD", "--strict", "--pending", sha)[0], 0)
        self.assertEqual(run("--base", "HEAD")[0], 1)
        # a changed README
        self.commit(root, env)
        self.write(root, "Delta", delta + "\nMore text.\n")
        self.assertEqual(run("--base", "HEAD", "--pending", sha)[0], 0)
        self.assertEqual(run("--pending", "no-such-commit", "--roadmap", "Delta")[0], 2)
        # a cycle that only the supplier closes is an error, through the supplier
        cyclic = self.side(root, env, "cyclic", {"NewSupply": supp.replace("*Needs:* none.", "*Needs:* Delta §1.1.")})
        code, output = run("--roadmap", "Delta", "--pending", cyclic)
        self.assertEqual(code, 1, output)
        self.assertIn("CYCLE: Delta.1.1 -> NewSupply.1.1 -> Delta.1.1 (TauCetiRoadmap/Delta/README.md:5; "
                      f"TauCetiRoadmap/NewSupply/README.md:5) (through pending NewSupply at {cyclic[:12]})\n", output)
        self.assertIn("1 CYCLE, 0 UNRESOLVED, 1 PENDING", output)
        self.assertEqual(run("--base", "HEAD", "--pending", cyclic)[0], 1)
        # two heads that add NewSupply differently: neither is read
        code, output = run("--roadmap", "Delta", "--pending", sha, "--pending", cyclic)
        self.assertEqual(code, 1, output)
        self.assertIn(unresolved, output)
        self.assertIn("add NewSupply differently", output)
        self.assertEqual(run("--roadmap", "Delta", "--pending", sha, "--pending", sha)[0], 0)

    def test_pending_not_resolved(self) -> None:
        # the supplier's README lacks the unit cited: still unresolved, though the reference may be read otherwise
        # once a roadmap of that name exists
        supp = "# Roadmap: supp\n\n### 1.1 Supplied\n\n*Needs:* none.\n"
        delta = "# Roadmap: delta\n\n### 1.1 Uses supp\n\n*Needs:* NewSupply §1.2; Beta §2.1.\n"
        root = self.tree("pending-not", {"Beta": BETA, "Delta": delta})
        run, env = self.command(root)
        self.commit(root, env)
        sha = self.side(root, env, "supplier", {"NewSupply": supp, "Beta": BETA + "\n### 2.1 Revised\n\n*Needs:* none.\n"})
        code, output = run("--roadmap", "Delta", "--pending", sha)
        self.assertEqual(code, 1, output)
        self.assertIn("UNRESOLVED: TauCetiRoadmap/Delta/README.md:5: NewSupply §1.2: ", output)
        self.assertIn(f"PENDING: TauCetiRoadmap/Delta/README.md:5: Beta §2.1: resolves to Beta.2.1 in Beta at {sha[:12]}\n",
                      output)
        self.assertIn("0 CYCLE, 1 UNRESOLVED, 1 PENDING", output)

    def test_pending_revision(self) -> None:
        # a supplier that adds a section to Beta, a roadmap the checkout has and does not change: a citation of it is
        # PENDING; an id the revision removes adds no finding; the checkout's own change of Beta is read instead
        beta2 = BETA + "\n### 2.1 Revised\n\n*Needs:* none.\n"
        delta = "# Roadmap: delta\n\n### 1.1 Uses beta\n\n*Needs:* Beta §2.1; Beta §1.1.\n"
        root = self.tree("pending-revision", {"Beta": BETA, "Gamma": "# Roadmap: gamma\n\n### 1.1 G\n\n*Needs:* Beta §1.1.\n"})
        run, env = self.command(root)
        self.commit(root, env)
        older = subprocess.run(["git", "-C", str(root), "rev-parse", "HEAD"], check=True, capture_output=True,
                               text=True).stdout.strip()
        # the revision renumbers 1.1, which Gamma and Delta cite, as 1.0
        sha = self.side(root, env, "supplier", {"Beta": beta2.replace("### 1.1 Base", "### 1.0 Base")})
        self.write(root, "Delta", delta)
        pending = f"PENDING: TauCetiRoadmap/Delta/README.md:5: Beta §2.1: resolves to Beta.2.1 in Beta at {sha[:12]}\n"
        for args in (("--roadmap", "Delta"), ("--all",), ("--base", "HEAD")):
            code, output = run(*args, "--pending", sha)
            self.assertEqual(code, 0, (args, output))
            self.assertIn(pending, output)
            self.assertIn("0 CYCLE, 0 UNRESOLVED, 1 PENDING", output)
        # the checkout changes Beta as well: its own is read, with a note
        self.write(root, "Beta", BETA + "\nMore text.\n")
        for args in (("--roadmap", "Delta"), ("--base", "HEAD")):
            code, output = run(*args, "--pending", sha)
            self.assertEqual(code, 1, (args, output))
            self.assertIn("UNRESOLVED: TauCetiRoadmap/Delta/README.md:5: Beta §2.1: ", output)
            self.assertIn("both change TauCetiRoadmap/Beta: this checkout's is read", output)
        self.write(root, "Beta", BETA)
        # two suppliers that revise Beta differently: neither is read; the same revision twice is read
        other = self.side(root, env, "other", {"Beta": beta2 + "\nMore.\n"})
        code, output = run("--roadmap", "Delta", "--pending", sha, "--pending", other)
        self.assertEqual(code, 1, output)
        self.assertIn("revise Beta differently", output)
        # a supplier with no merge base with HEAD here, as in a shallow clone: its revision is not read
        orphan = self.side(root, env, "orphan", {"Beta": beta2}, parent=None)
        code, output = run("--roadmap", "Delta", "--pending", orphan)
        self.assertEqual(code, 1, output)
        self.assertIn("has no merge base with HEAD", output)
        twin = self.side(root, env, "twin", {"Beta": beta2.replace("### 1.1 Base", "### 1.0 Base")})
        self.assertEqual(run("--roadmap", "Delta", "--pending", sha, "--pending", twin)[0], 0)
        # main moves on: Beta gains a section, and a supplier from before that leaves Beta alone is not read
        (root / "TauCetiRoadmap" / "Delta" / "README.md").unlink()
        self.write(root, "Beta", BETA + "\n### 3.1 Later\n\n*Needs:* none.\n")
        self.commit(root, env)
        stale = self.side(root, env, "stale", {"NewSupply": "# Roadmap: supp\n\n### 1.1 S\n\n*Needs:* none.\n"},
                          parent=older)
        self.write(root, "Delta", delta)
        code, output = run("--base", "HEAD", "--pending", sha, "--pending", stale)
        self.assertEqual(code, 0, output)
        self.assertIn(pending, output)
        self.assertNotIn("differently", output)
        # without --base, the checkout's Beta is compared with the merge base, which main's change has left behind
        code, output = run("--roadmap", "Delta", "--pending", sha)
        self.assertEqual(code, 1, output)
        self.assertIn("both change TauCetiRoadmap/Beta", output)
        # a cycle that the revision closes is an error, through the revision; one the checkout has is not repeated
        cyclic = self.side(root, env, "cyclic", {"Beta": beta2.replace("### 2.1 Revised\n\n*Needs:* none.",
                                                                       "### 2.1 Revised\n\n*Needs:* Delta §1.1.")})
        code, output = run("--roadmap", "Delta", "--pending", cyclic)
        self.assertEqual(code, 1, output)
        self.assertIn("CYCLE: Delta.1.1 -> Beta.2.1 -> Delta.1.1 (TauCetiRoadmap/Delta/README.md:5; "
                      f"TauCetiRoadmap/Beta/README.md:9) (through pending Beta at {cyclic[:12]})\n", output)
        self.write(root, "Beta", BETA.replace("*Needs:* Mathlib `Finset.sum_comm`.", "*Needs:* Gamma §1.1."))
        self.commit(root, env)
        loop = self.side(root, env, "loop", {"Beta": BETA.replace("*Needs:* Mathlib `Finset.sum_comm`.", "*Needs:* Gamma §1.1.")
                                             + "\n### 2.1 Revised\n\n*Needs:* none.\n"})
        code, output = run("--roadmap", "Gamma", "--pending", loop)
        self.assertEqual(output.count("CYCLE: "), 1, output)
        self.assertNotIn("through pending", output)

if __name__ == "__main__":
    unittest.main()
