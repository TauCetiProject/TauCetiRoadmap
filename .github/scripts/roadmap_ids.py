#!/usr/bin/env python3
"""Roadmap ids: the name a roadmap keeps when it is archived.

A roadmap is a directory under `TauCetiRoadmap/` or `Completed/`, at any depth, that holds a
`README.md`. Its id is the `id` key of its `metadata.toml`, or else the directory's name:

    topic = "math.NT"
    id = "IntegralLatticesDiscriminantForms"

Archiving a roadmap moves its directory from `TauCetiRoadmap/` to `Completed/` and keeps its id. A
sub-roadmap carries no `metadata.toml`, so its id is its directory's name.

Ids are unique across both trees, so a roadmap may not take an id an archived roadmap has. When a
new roadmap takes the directory name of an archived one, one of the two sets an `id`. An id is a
letter followed by letters and digits, the form of a directory name here.

A reference to a roadmap, as a goal file writes it, is an id, a directory name, or the directory's
path from the repository root (`Completed/IntegralLattices`). It resolves to the one roadmap it
names. A bare word that names two roadmaps, as one's id and the other's directory name, is
ambiguous: an archived roadmap and an active one of the same directory name are told apart by an
id or a path, never by precedence.

    python3 .github/scripts/roadmap_ids.py     # exit 1, listing every problem, if two roadmaps
                                               # share an id or an `id` is malformed

It reads only this checkout and needs Python 3.11 or later, for `tomllib`.
"""

from __future__ import annotations

import pathlib
import re
import sys
import tomllib

ROOT = pathlib.Path(__file__).resolve().parents[2]
TREES = ("TauCetiRoadmap", "Completed")
METADATA = "metadata.toml"
ID = re.compile(r"[A-Za-z][A-Za-z0-9]*")


class Entry:
    """One roadmap: its id, its directory's name and path, and whether it is archived."""

    __slots__ = ("id", "name", "rel", "completed")

    def __init__(self, ident: str, name: str, rel: str, completed: bool):
        self.id, self.name, self.rel, self.completed = ident, name, rel, completed

    def __repr__(self) -> str:
        return f"Entry({self.id!r}, {self.rel!r})"


class Unresolved(Exception):
    """A reference that names no roadmap, or more than one (`candidates`)."""

    def __init__(self, ref: str, candidates: list[Entry]):
        self.ref, self.candidates = ref, candidates
        if candidates:
            listed = " and ".join(f"{e.rel} (id {e.id})" for e in candidates)
            msg = f"{ref!r} is ambiguous: it names {listed}; write the id or the path of the one meant"
        else:
            msg = f"{ref!r} names no roadmap under {' or '.join(TREES)}"
        super().__init__(msg)


class Ids:
    """The roadmaps of a checkout by id, and the problems that make ids unusable."""

    def __init__(self, root: pathlib.Path = ROOT):
        self.root = root
        self.entries: list[Entry] = []
        self.problems: list[str] = []
        for top in TREES:
            base = root / top
            if not base.is_dir():
                continue
            for readme in sorted(base.rglob("README.md")):
                folder = readme.parent
                if folder == base:
                    continue
                rel = folder.relative_to(root).as_posix()
                ident = self._declared(folder, rel)
                if ident is None and not ID.fullmatch(folder.name):
                    self.problems.append(f"{rel}: the directory name {folder.name!r} is the id and must be a letter "
                                         f"followed by letters and digits; rename it or set an `id` in its {METADATA}")
                self.entries.append(Entry(ident or folder.name, folder.name, rel, top == "Completed"))
        self.by_id: dict[str, Entry] = {}
        for e in self.entries:
            other = self.by_id.get(e.id)
            if other is None:
                self.by_id[e.id] = e
                continue
            self.problems.append(
                f"{other.rel} and {e.rel} both have the id {e.id}; set a distinct `id` in the "
                f"{METADATA} of one of them" + (" (an archived roadmap keeps its id, so give the new one "
                                                "another, or give the archived one an explicit id)"
                                                if other.completed != e.completed else ""))
        self.by_rel = {e.rel: e for e in self.entries}

    def _declared(self, folder: pathlib.Path, rel: str) -> str | None:
        """The `id` of the directory's `metadata.toml`, if it sets a well-formed one."""
        path = folder / METADATA
        if not path.is_file():
            return None
        try:
            data = tomllib.loads(path.read_text(encoding="utf-8"))
        except (tomllib.TOMLDecodeError, UnicodeDecodeError):
            return None                      # check_roadmap_topics.py reports it
        ident = data.get("id")
        if ident is None:
            return None
        if not isinstance(ident, str) or not ID.fullmatch(ident):
            self.problems.append(f"{rel}/{METADATA}: `id` must be a letter followed by letters and digits, "
                                 f"such as \"IntegralLattices\", not {ident!r}")
            return None
        return ident

    def candidates(self, ref: str) -> list[Entry]:
        """The roadmaps a reference could mean: by path, or else by id and by directory name."""
        ref = ref.strip().strip("/")
        if "/" in ref:
            return [self.by_rel[ref]] if ref in self.by_rel else []
        return [e for e in self.entries if e.id == ref or e.name == ref]

    def resolve(self, ref: str) -> Entry:
        """The roadmap a reference names; `Unresolved` when it names none or more than one."""
        found = self.candidates(ref)
        if len(found) != 1:
            raise Unresolved(ref, found)
        return found[0]


def main() -> int:
    ids = Ids(ROOT)
    if ids.problems:
        print("Roadmap ids are not usable:\n")
        for p in ids.problems:
            print(f"  - {p}")
        print(f"\nA roadmap's id is the `id` of its {METADATA}, or else its directory's name, and ids are "
              f"unique across {' and '.join(TREES)}/ (README.md, \"Filing a roadmap\").")
        return 1
    print(f"Roadmap ids unique ({len(ids.entries)} roadmaps).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
