#!/usr/bin/env python3
"""Regression tests for `roadmap_ids.py`, run on throwaway repository trees.

    python3 .github/scripts/test_roadmap_ids.py
"""

from __future__ import annotations

import pathlib
import shutil
import subprocess
import sys
import tempfile
import unittest

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import gen_umbrella
import roadmap_ids

FORMS = "# Roadmap: lattices with forms\n\n## Layer 1: lattices with forms\n\n### 1.1 Lattices with a form\n"
FINITE = ("# Roadmap: integral quadratic forms\n\n## Layer 1: finite quadratic forms\n\n"
          "### 1.1 Finite quadratic forms\n\n### 1.2 Signature mod 8\n\n*Needs:* 1.1.\n")


class RoadmapIdsTest(unittest.TestCase):
    def setUp(self) -> None:
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = pathlib.Path(tmp.name)

    def roadmap(self, rel: str, metadata: str | None = 'topic = "math.NT"\n', readme: str | None = None) -> None:
        d = self.root / rel
        d.mkdir(parents=True)
        (d / "README.md").write_text(readme or f"# Roadmap: {d.name}\n", encoding="utf-8")
        if metadata is not None:
            (d / "metadata.toml").write_text(metadata, encoding="utf-8")

    def archive(self, name: str) -> None:
        (self.root / "Completed").mkdir(exist_ok=True)
        shutil.move(self.root / "TauCetiRoadmap" / name, self.root / "Completed" / name)

    def check(self) -> tuple[int, str]:
        scripts = self.root / ".github" / "scripts"
        scripts.mkdir(parents=True, exist_ok=True)
        shutil.copy(HERE / "roadmap_ids.py", scripts)
        result = subprocess.run([sys.executable, str(scripts / "roadmap_ids.py")], capture_output=True, text=True)
        return result.returncode, result.stdout + result.stderr

    def test_default_and_declared_ids(self) -> None:
        self.roadmap("TauCetiRoadmap/Alpha")
        self.roadmap("TauCetiRoadmap/Alpha/Sub", None)
        self.roadmap("TauCetiRoadmap/Beta", 'topic = "math.NT"\nid = "BetaPrime"\n')
        self.roadmap("Completed/Gamma")
        ids = roadmap_ids.Ids(self.root)
        self.assertEqual(ids.problems, [])
        self.assertEqual({e.rel: e.id for e in ids.entries}, {
            "TauCetiRoadmap/Alpha": "Alpha", "TauCetiRoadmap/Alpha/Sub": "Sub",
            "TauCetiRoadmap/Beta": "BetaPrime", "Completed/Gamma": "Gamma"})
        self.assertEqual(ids.resolve("BetaPrime").rel, "TauCetiRoadmap/Beta")
        self.assertEqual(ids.resolve("Beta").rel, "TauCetiRoadmap/Beta")        # its directory's name
        self.assertEqual(ids.resolve("Completed/Gamma/").rel, "Completed/Gamma")
        self.assertTrue(ids.resolve("Gamma").completed)
        for ref in ("Delta", "TauCetiRoadmap/Gamma", "Alpha/Sub"):
            with self.assertRaises(roadmap_ids.Unresolved) as cm:
                ids.resolve(ref)
            self.assertEqual(cm.exception.candidates, [])
        code, output = self.check()
        self.assertEqual(code, 0, output)
        self.assertIn("Roadmap ids unique (4 roadmaps).", output)

    def test_problems(self) -> None:
        self.roadmap("TauCetiRoadmap/Alpha")
        self.roadmap("TauCetiRoadmap/Beta", 'topic = "math.NT"\nid = "Alpha"\n')
        self.roadmap("TauCetiRoadmap/Gamma", 'topic = "math.NT"\nid = "with-hyphen"\n')
        self.roadmap("TauCetiRoadmap/Delta", 'topic = "math.NT"\nid = 3\n')
        self.roadmap("TauCetiRoadmap/Epsilon", 'not toml')          # check_roadmap_topics.py reports it
        code, output = self.check()
        self.assertEqual(code, 1, output)
        problems = [line for line in output.splitlines() if line.startswith("  - ")]
        self.assertEqual(len(problems), 3, output)
        self.assertIn("TauCetiRoadmap/Alpha and TauCetiRoadmap/Beta both have the id Alpha", output)
        self.assertIn("TauCetiRoadmap/Gamma/metadata.toml: `id` must be a letter", output)
        self.assertIn("TauCetiRoadmap/Delta/metadata.toml: `id` must be a letter", output)

    def test_directory_name_as_id(self) -> None:
        # a directory name that is the id is held to the id grammar; a declared id excuses it
        for name in ("1Alpha", "Bad-Name", "Alpha "):
            self.roadmap(f"TauCetiRoadmap/{name}")
        self.roadmap("TauCetiRoadmap/Odd-Name", 'topic = "math.NT"\nid = "OddName"\n')
        code, output = self.check()
        self.assertEqual(code, 1, output)
        problems = [line for line in output.splitlines() if line.startswith("  - ")]
        self.assertEqual(len(problems), 3, output)
        for name in ("1Alpha", "Bad-Name", "Alpha "):
            self.assertIn(f"TauCetiRoadmap/{name}: the directory name {name!r} is the id", output)

    def test_archival_keeps_the_id(self) -> None:
        # a roadmap is archived, and a new roadmap later takes its directory name
        self.roadmap("TauCetiRoadmap/Lattices", readme=FORMS)
        self.roadmap("TauCetiRoadmap/Client", readme="# Roadmap: client\n\n### 1.1 Uses it\n\n*Needs:* Lattices §1.1.\n")
        before = roadmap_ids.Ids(self.root).resolve("Lattices")
        self.assertEqual((before.rel, before.id, before.completed), ("TauCetiRoadmap/Lattices", "Lattices", False))

        self.archive("Lattices")
        after = roadmap_ids.Ids(self.root).resolve("Lattices")
        self.assertEqual((after.rel, after.id, after.completed), ("Completed/Lattices", "Lattices", True))

        # the newcomer may not take the id the archived roadmap has
        self.roadmap("TauCetiRoadmap/Lattices", readme=FINITE)
        code, output = self.check()
        self.assertEqual(code, 1, output)
        self.assertIn("Completed/Lattices both have the id Lattices", output)
        self.assertIn("an archived roadmap keeps its id", output)

        # the archived one takes an explicit id; the active one keeps the plain name its citations mean
        (self.root / "Completed" / "Lattices" / "metadata.toml").write_text(
            'topic = "math.NT"\nid = "LatticesWithForms"\n', encoding="utf-8")
        code, output = self.check()
        self.assertEqual(code, 0, output)
        ids = roadmap_ids.Ids(self.root)
        self.assertEqual(ids.resolve("LatticesWithForms").rel, "Completed/Lattices")
        self.assertEqual(ids.resolve("Completed/Lattices").id, "LatticesWithForms")
        self.assertEqual(ids.resolve("TauCetiRoadmap/Lattices").id, "Lattices")
        with self.assertRaises(roadmap_ids.Unresolved) as cm:
            ids.resolve("Lattices")
        self.assertEqual(sorted(e.rel for e in cm.exception.candidates),
                         ["Completed/Lattices", "TauCetiRoadmap/Lattices"])
        self.assertIn("ambiguous", str(cm.exception))

        # the active namesake's units are its own README's, and citations of the name mean it
        tree = gen_umbrella.Tree(self.root)
        active = tree.roadmaps["Lattices"]
        self.assertFalse(active.completed)
        titles = sorted(active.readme.lines[u.line - 1] for u in active.units().values() if u.kind == "section")
        self.assertEqual(titles, ["### 1.1 Finite quadratic forms", "### 1.2 Signature mod 8"])
        refs = tree.refs(tree.roadmaps["Client"])
        self.assertEqual([(r.target.roadmap.rel, r.target.line) for r in refs if r.target],
                         [("TauCetiRoadmap/Lattices", 5)])

    def test_this_repository(self) -> None:
        ids = roadmap_ids.Ids(roadmap_ids.ROOT)
        self.assertEqual(ids.problems, [])
        self.assertEqual(ids.resolve("Completed/IntegralLattices").id, "IntegralLatticesDiscriminantForms")
        self.assertEqual(ids.resolve("IntegralLatticesDiscriminantForms").rel, "Completed/IntegralLattices")
        with self.assertRaises(roadmap_ids.Unresolved):
            ids.resolve("IntegralLattices")


if __name__ == "__main__":
    unittest.main()
