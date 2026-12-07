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
        warned = clean + "\n### 1.3 Three\n"
        root = self.tree("command", {"Alpha": ALPHA, "Beta": BETA, "Clean": clean, "Warned": warned})
        run, _env = self.command(root)
        code, output = run("--roadmap", "Clean")
        self.assertEqual(code, 0, output)
        self.assertIn("check_sections: TauCetiRoadmap/Clean: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, "
                      "0 UNSECTIONED; 0 errors.", output)
        code, output = run("--roadmap", "Warned")
        self.assertEqual(code, 0, output)
        self.assertIn("NO-NEEDS: TauCetiRoadmap/Warned/README.md:11: Warned.1.3\n", output)
        self.assertEqual(run("--roadmap", "Warned", "--strict")[0], 1)
        code, output = run("--all", "--layer-limit", "400")
        self.assertEqual(code, 1, output)
        for kind in cs.KINDS:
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
                                             "0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED; 0 errors.\n"))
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
                         "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED; 0 errors."), output)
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


if __name__ == "__main__":
    unittest.main()
