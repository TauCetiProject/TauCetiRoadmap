#!/usr/bin/env python3
"""Check that roadmap READMEs state their sections' dependencies in a form goals can be computed from.

    python3 .github/scripts/check_sections.py --roadmap NAME [--roadmap NAME ...]
    python3 .github/scripts/check_sections.py --all
    python3 .github/scripts/check_sections.py --base REV [--roadmap NAME ...]
    ... [--pending REV ...]

It reads the READMEs with `gen_goals.py`'s reader (the stated graph of `gen_goals.stated_graph`, on the
roadmaps asked about and everything they need) and prints one line per finding, each starting with its
kind:

    CYCLE: A -> B -> A (path:line; path:line)   sections mutually reachable through stated needs
    UNRESOLVED: path:line: <reference>: <why>   a reference read as a need that names no unit
    PENDING: path:line: <reference>: resolves to <unit> in <Roadmap> at <rev>
                                                an unresolved reference that a roadmap added or
                                                revised by a `--pending` commit resolves
    HELD: path:line: <unit>: <reason>           a route choice, or Dependencies text that names the
                                                layer's sections in more than one place
    NO-NEEDS: path:line: <unit>                 no *Needs:* or *Prerequisites:* line (a sectionless
                                                layer: neither one nor a Dependencies subsection)
    UNSECTIONED: path:line: <layer>: N characters   a layer without sections longer than --layer-limit
    SLUG: path:line: *slug*: <why>             a slug in italics in a statement of dependency that no unit
                                                of the README defines: it creates no need (a slug that more
                                                than one unit defines is UNRESOLVED)

A cycle is printed once per group of mutually reachable units with a member in a roadmap asked about:
a shortest cycle of the group, with the README line of each edge. The edges `goals/cycle-exceptions.toml`
sets aside are not followed. CYCLE, UNRESOLVED and HELD are errors; NO-NEEDS and UNSECTIONED are warnings
unless `--strict`; PENDING is never an error, even with `--strict` or in a new README; SLUG is not an
error, as a slug may name another roadmap's statement, except with `--base` when the slug named a unit
of its README at REV: the change lost that need. The exit status is 1 when an error is printed, 2 on a
usage error.

With `--base REV`, a commit of the local repository, it reads the READMEs at REV as well and prints only
the findings that are new in a README whose text differs from REV: a cycle group with a unit of such a
README whose units were not all in one cycle group at REV; any other finding that REV did not have for the
same unit (and reference or reason), line numbers aside. When a changed README loses an id of a unit that
REV has (its name, an alias in its heading's parenthesis, or an id of its range heading), the READMEs that cite its roadmap are read too, and a reference of theirs to the lost id is new,
with the README that removed it named at the end of the line. A README the change deletes loses every id
it had, and its roadmap's name is still read where it is cited; one moved to `Completed/` (the archived
roadmap with its id) under the same directory name loses only the ids the archived README does not define,
and under another name is a deletion. A README already in `Completed/`
that the change edits or deletes loses ids in the same way, though it is not itself checked. With `--roadmap`, only the named
roadmaps' READMEs are compared, and no other README is read for a lost id. A README that REV does not have is held to
everything: every finding in it is new, and its NO-NEEDS and UNSECTIONED findings are errors.

With `--pending REV` (repeatable), a commit of the local repository that the caller has fetched, the head of
an open pull request this change depends on, it reads besides this checkout what REV supplies. A roadmap REV
adds, a directory under TauCetiRoadmap/ with a README.md at REV whose name no roadmap here has, active or
archived, is read beside this checkout. A revision REV makes of an active roadmap here, at the same path, is
read in place of this checkout's: when REV changes its README.md or metadata.toml against the merge base of
REV and HEAD, they differ from this checkout's, and this checkout leaves the roadmap as it is at the
`--base` REV (without one, at that merge base). When this checkout changes the roadmap too, its own is read,
and a note on standard error says so. A REV whose merge base with HEAD is not in the local repository (a
shallow clone needs `git fetch --filter=tree:0 --unshallow`) revises nothing, with a note; a roadmap two
REVs supply differently is not read at all, with a note. Of REV only those roadmaps' README.md and
metadata.toml are read, as data (`git ls-tree`, `git diff-tree` and `git cat-file`): nothing of REV is
checked out or run, and its goals/cycle-exceptions.toml is not read. An UNRESOLVED finding in a roadmap no
REV supplies, the same reference at the same line read with the suppliers, that then resolves to a unit of a
supplier, is printed as PENDING instead. A cycle through a unit of a supplier with a member in a roadmap
checked (with `--base`, in a README the change touches), and whose units this checkout alone does not have
in one cycle group, is a CYCLE, with ` (through pending <Roadmap> at <rev>)` at the end of its line. Every
other finding, and with `--base` what is new and what ids are lost, is read from this checkout alone: a
revision that removes or renumbers an id cited here adds no finding. Without `--pending` the output is as it
was, and the summary names no PENDING.
"""

from __future__ import annotations

import argparse
import collections
import dataclasses
import pathlib
import re
import shutil
import subprocess
import sys
import tempfile
import time

import gen_goals as gg
import gen_umbrella as gu
from roadmap_ids import Ids, Unresolved

ROOT = gg.ROOT
SCRIPT = ".github/scripts/check_sections.py"
LAYER_LIMIT = 8000
KINDS = ("CYCLE", "UNRESOLVED", "PENDING", "HELD", "NO-NEEDS", "UNSECTIONED", "SLUG")
ERRORS = {"CYCLE", "UNRESOLVED", "HELD"}
LINE_IN_REASON = re.compile(r"\bline \d+")
SLUG_REF = re.compile(r"\S+ \*(" + gu.SLUG + r")\* \(.*\)")


@dataclasses.dataclass
class Finding:
    kind: str
    rel: str                   # the README's roadmap directory; for a cycle, the first member's
    line: int
    text: str                  # the line as printed
    keys: frozenset            # what identifies it across commits, line numbers aside
    readmes: frozenset         # the roadmap directories it concerns
    ref: tuple | None = None   # an unresolved reference's (`Citer:line`, id as cited), for `with_pending`


def readme(rm: gu.Roadmap) -> str:
    return f"{rm.rel}/README.md"


def shown(what: str) -> str:
    """A reference as a finding prints it: without the note of where it was read."""
    return what.replace(" (*Needs:*)", "").replace(" (Dependencies)", "")


def shortest_cycle(comp: list, edges: dict, order) -> list:
    best = []
    for start in sorted(comp, key=order):
        cyc = gg.cycle_in(start, set(comp), edges)
        if cyc and (not best or len(cyc) < len(best)):
            best = cyc
    return best


def lettered_layers(rm: gu.Roadmap) -> list[tuple[gu.Unit, str]]:
    """The layers of `rm` that a lettered id defines (`Layer A`, `Layer ALS.F`), each with its id: no
    structural unit carries one, so they are spanned here as `gen_umbrella.Goal.build` spans one that a
    citation names, to the next heading of its level or a higher one (from a bold label, to the next
    heading or bold layer label)."""
    rows, heads, last = rm.readme.rows, dict(rm.heading_rows()), len(rm.readme.lines)
    out = []
    for no, kind, label, _rest in rows:
        ident = gu.layer_heading_id(label) if kind in ("heading", "bold") else None
        if ident is None or gu.has_digit(ident):
            continue
        if no in heads:
            end = next((n - 1 for n, lvl in heads.items() if n > no and lvl <= heads[no]), last)
        else:
            end = next((n - 1 for n, k, lab, _r in rows
                        if n > no and (k == "heading" or k == "bold" and gu.layer_heading_id(lab))), last)
        out.append((gu.Unit(rm, no, heads.get(no, 7), None, "layer", end, False, "heading"), ident))
    return out


def findings(root: pathlib.Path, scope: set[str] | None, layer_limit: int, gone=(), slugs=None) -> list[Finding]:
    """The findings for the active roadmaps of the checkout at `root` whose directories are in `scope`
    (every active roadmap when None); a citation of a roadmap named in `gone` that the checkout lacks is
    read, and unresolved. `slugs`, when given, is filled with each README's cited slugs that name one of its
    units: roadmap directory -> slug -> the unit."""
    tree = gg.GoalTree(root, strict=False, gone=gone)
    active = sorted((rm for rm in tree.roadmaps.values() if not rm.completed and (scope is None or rm.rel in scope)),
                    key=lambda r: r.rel)
    if not active:
        return []
    graph = gg.Closure(tree, [(rm, None) for rm in active], exceptions=gg.load_exceptions(root))
    mine = {rm.rel for rm in active}
    slug = graph.slug
    out = []
    for comp in graph.comps:
        if not any(u.roadmap.rel in mine for u in comp):
            continue
        cyc = shortest_cycle(comp, graph.edges, graph.order)
        places = "; ".join(", ".join(gg.located(tree, w) for w in graph.edge_where[(a, b)])
                           for a, b in zip(cyc, cyc[1:]))
        out.append(Finding("CYCLE", cyc[0].roadmap.rel, cyc[0].line,
                           f"CYCLE: {' -> '.join(slug[u] for u in cyc)} ({places})",
                           frozenset(slug[u] for u in comp), frozenset(u.roadmap.rel for u in comp)))
    readers = collections.defaultdict(list)
    for u, reasons in graph.holds.items():
        for r in reasons:
            if r.startswith(gg.UNRESOLVED):
                readers[(u.roadmap.name, r[len(gg.UNRESOLVED):])].append(slug[u])
    for r in graph.unresolved:
        name, line = r.where.rsplit(":", 1)
        rm = tree.roadmaps[name]
        if rm.rel not in mine:
            continue
        what = shown(r.what)
        units = readers.get((name, gu.held_reason(what)), [None])
        out.append(Finding("UNRESOLVED", rm.rel, int(line), f"UNRESOLVED: {readme(rm)}:{line}: {what}: {tree.why(r)}",
                           frozenset((s, what) for s in units), frozenset({rm.rel}), (r.where, r.what)))
    for u in sorted(graph.units, key=graph.file_order):
        rm = u.roadmap
        if rm.rel not in mine:
            continue
        for r in graph.holds.get(u, ()):
            if not r.startswith(gg.UNRESOLVED):
                out.append(Finding("HELD", rm.rel, u.line, f"HELD: {readme(rm)}:{u.line}: {slug[u]}: {r}",
                                   frozenset({(slug[u], LINE_IN_REASON.sub("line", r))}), frozenset({rm.rel})))
    for u in sorted(set(graph.unstated) & set(graph.units), key=graph.file_order):
        rm = u.roadmap
        if rm.rel in mine:
            out.append(Finding("NO-NEEDS", rm.rel, u.line, f"NO-NEEDS: {readme(rm)}:{u.line}: {slug[u]}",
                               frozenset({slug[u]}), frozenset({rm.rel})))
    layers = [(u, slug[u]) for u in graph.units if u.kind == "layer"]
    layers += [(u, gu.make_slug(graph.tree.id_of[rm], "layer", ident)) for rm in active for u, ident in lettered_layers(rm)]
    for u, name in layers:
        rm = u.roadmap
        if rm.rel not in mine or rm.contents(u):
            continue
        size = len("\n".join(rm.readme.lines[u.line - 1:u.end]))
        if size > layer_limit:
            out.append(Finding("UNSECTIONED", rm.rel, u.line,
                               f"UNSECTIONED: {readme(rm)}:{u.line}: {name}: {size} characters",
                               frozenset({name}), frozenset({rm.rel})))
    for rm in active:
        tree.refs(rm)
        for line, name in rm.slug_misses:
            out.append(Finding("SLUG", rm.rel, line, f"SLUG: {readme(rm)}:{line}: *{name}*: no unit of the README defines it",
                               frozenset({name}), frozenset({rm.rel})))
    if slugs is not None:
        for rm in active:
            for r in tree.refs(rm):
                m = SLUG_REF.fullmatch(r.what)
                if m and r.target is not None and r.target.roadmap is rm:
                    slugs.setdefault(rm.rel, {})[m.group(1)] = slug.get(r.target, rm.name)
    merged: dict[str, Finding] = {}
    for f in out:
        if f.text in merged:
            merged[f.text].keys |= f.keys
        else:
            merged[f.text] = f
    return sorted(merged.values(), key=lambda f: (KINDS.index(f.kind), f.rel, f.line, f.text))


def readmes_at(root: pathlib.Path, top: str = gu.ROADMAP_DIR) -> dict[str, bytes]:
    base = root / top
    return {p.parent.relative_to(root).as_posix(): p.read_bytes()
            for p in sorted(base.rglob("README.md")) if p.parent != base} if base.is_dir() else {}


def is_error(f: Finding, strict: bool, new_readmes: set[str] = frozenset()) -> bool:
    return f.kind in ERRORS or f.kind not in ("SLUG", "PENDING") and (strict or f.rel in new_readmes)


def summary(found: list[Finding], errors: int, what: str, pending: bool = False) -> str:
    counts = collections.Counter(f.kind for f in found)
    return (f"check_sections: {what}: " + ", ".join(f"{counts[k]} {k}" for k in KINDS if pending or k != "PENDING")
            + f"; {errors} error{'s' if errors != 1 else ''}.")


def unit_ids(rel: str, data: bytes) -> set[str]:
    """Each id a citation from another roadmap resolves to a unit of the README (`Name §1.2`, `Name Layer 3`),
    as `Roadmap.cited_ids` lists them."""
    name = rel.rsplit("/", 1)[-1]
    rm = gu.Roadmap(name, "", rel, data.decode("utf-8", "replace"), False)
    return {f"{name} {gu.label_of(kind, ident)}" for kind, ident in rm.cited_ids()}


def citing(now: dict[str, bytes], names: set[str]) -> set[str]:
    """The READMEs whose text may cite one of `names`, written as a name or in words (`named_in_words`)."""
    squeezed = {n.lower() for n in names}
    out = set()
    for rel, data in now.items():
        text = re.sub(r"[\s-]", "", data.decode("utf-8", "replace").lower())
        if any(n in text for n in squeezed):
            out.add(rel)
    return out


def archived_as(old_root: pathlib.Path, rels: set[str]) -> dict[str, str]:
    """Of the roadmap directories `rels` of the checkout at `old_root`, those archived in this checkout
    under the same directory name: each to the `Completed/` directory that now has its id. A citation
    names a roadmap by its directory, so one archived under another name is gone to its citers."""
    if not rels:
        return {}
    then, now = Ids(old_root), Ids(ROOT)
    out = {}
    for rel in rels:
        e = then.by_rel.get(rel)
        found = [c for c in now.candidates(e.id) if c.completed and c.id == e.id and c.name == e.name] if e else []
        if len(found) == 1:
            out[rel] = found[0].rel
    return out


def commits(revs: list[str]) -> list[str]:
    """The commit id of each REV of `--pending`, in order and without repeats; ValueError for one that names no
    commit of the local repository."""
    out = []
    for rev in revs:
        r = subprocess.run(["git", "-C", str(ROOT), "rev-parse", "--verify", "--quiet", "--end-of-options",
                            rev + "^{commit}"], capture_output=True, text=True)
        if r.returncode != 0 or rev.startswith("-"):
            raise ValueError(rev)
        out.append(r.stdout.strip())
    return list(dict.fromkeys(out))


@dataclasses.dataclass
class Supplier:
    name: str
    rel: str
    rev: str                   # the commit id it is read at
    files: tuple               # (path, blob id) of its README.md and metadata.toml
    revises: bool = False      # a revision of a roadmap this checkout has, not a roadmap it lacks


def git(*args: str, data: bytes | None = None) -> subprocess.CompletedProcess:
    return subprocess.run(["git", "-C", str(ROOT), *args], capture_output=True, input=data)


def roadmap_files(rev: str) -> dict[str, dict[str, str]]:
    """Of the commit `rev`, the blob id of each roadmap's README.md and metadata.toml, regular files only, by the
    roadmap's directory (under TauCetiRoadmap/, at any depth) and then the file's name."""
    listing = git("ls-tree", "-r", "-z", rev, "--", gu.ROADMAP_DIR)
    listing.check_returncode()
    files: dict[str, dict[str, str]] = collections.defaultdict(dict)
    for entry in filter(None, listing.stdout.split(b"\0")):
        meta, _tab, path = entry.partition(b"\t")
        mode, kind, sha = meta.split()
        folder, _sl, base = path.decode("utf-8", "replace").rpartition("/")
        if kind == b"blob" and mode in (b"100644", b"100755") and base in ("README.md", "metadata.toml") \
                and folder.startswith(gu.ROADMAP_DIR + "/"):
            files[folder][base] = sha.decode()
    return files


def here(rel: str) -> dict[str, str]:
    """The blob id of the README.md and metadata.toml of the roadmap directory `rel` of this checkout (its work
    tree, as `git add` would store them), as `roadmap_files` gives them."""
    names = [b for b in ("README.md", "metadata.toml") if (ROOT / rel / b).is_file()]
    if not names:
        return {}
    r = git("hash-object", "--", *(f"{rel}/{b}" for b in names))
    r.check_returncode()
    return dict(zip(names, r.stdout.decode().split()))


def files_of(rev: str, rel: str) -> dict[str, str]:
    """The roadmap directory `rel` at the commit `rev`, as `roadmap_files` gives it."""
    r = git("ls-tree", "-z", rev, "--", f"{rel}/README.md", f"{rel}/metadata.toml")
    r.check_returncode()
    out = {}
    for entry in filter(None, r.stdout.split(b"\0")):
        meta, _tab, path = entry.partition(b"\t")
        mode, kind, sha = meta.split()
        if kind == b"blob" and mode in (b"100644", b"100755"):
            out[path.decode("utf-8", "replace").rpartition("/")[2]] = sha.decode()
    return out


def changed_since(start: str, rev: str) -> set[str]:
    """The roadmap directories whose README.md or metadata.toml the commit `rev` changes against `start`, by `git
    diff-tree`, which reads only the trees along the paths that differ."""
    r = git("diff-tree", "-r", "--name-only", "-z", "--no-renames", start, rev, "--", gu.ROADMAP_DIR)
    r.check_returncode()
    return {path.rpartition("/")[0] for path in filter(None, r.stdout.decode("utf-8", "replace").split("\0"))
            if path.rpartition("/")[2] in ("README.md", "metadata.toml")}


def suppliers(revs: list[str], gone=(), base: str | None = None) -> dict[str, Supplier]:
    """What the commits `revs` supply, by path: the roadmaps they add, and their revisions of roadmaps this
    checkout has. Only regular files are read, by `git ls-tree`: a roadmap's README.md and metadata.toml.

    A commit adds each directory under TauCetiRoadmap/ (at any depth) with a README.md at the commit whose name
    no roadmap of this checkout has, active or archived, nor names in `gone`, and whose path this checkout
    lacks. It revises an active roadmap of this checkout, at the same path, when it changes the roadmap's
    README.md or metadata.toml against its merge base with HEAD, and they differ from this checkout's: the
    commit changes the roadmap, and this checkout lacks the change. A commit whose merge base with HEAD is not
    in the local repository (as in a shallow clone) revises nothing, and a note on standard error says so. A
    revision is read only when this checkout leaves the roadmap as it is at `base` (without it, at that merge
    base); when this checkout changes it as well, this checkout's is kept, with a note. A roadmap that two
    commits supply with different paths or text is left out, with a note."""
    taken = {e.name for e in Ids(ROOT).entries} | set(gone)
    by_name: dict[str, Supplier | None] = {}
    for rev in revs:
        files = roadmap_files(rev)
        mb = git("merge-base", "HEAD", rev)
        start = mb.stdout.decode().strip() if mb.returncode == 0 else ""
        if start:
            changed = changed_since(start, rev)
        else:
            changed = set()
            print(f"note: --pending: {rev[:12]} has no merge base with HEAD in the local repository: its revisions "
                  f"of roadmaps here are not read", file=sys.stderr)
        for rel, got in sorted(files.items()):
            name = rel.rsplit("/", 1)[-1]
            if "README.md" not in got:
                continue
            revises = False
            if (ROOT / rel).exists():
                if rel not in changed or not (ROOT / rel / "README.md").is_file():
                    continue
                mine = here(rel)
                if got == mine:
                    continue
                if mine != files_of(base or start, rel):
                    print(f"note: --pending: {rev[:12]} and this checkout both change {rel}: "
                          f"this checkout's is read", file=sys.stderr)
                    continue
                revises = True
            elif name in taken:
                continue
            s = Supplier(name, rel, rev, tuple(sorted((f"{rel}/{b}", sha) for b, sha in got.items())), revises)
            other = by_name.setdefault(name, s)
            if other is not None and other is not s and (other.rel, other.files) != (s.rel, s.files):
                print(f"note: --pending: {other.rev[:12]} and {rev[:12]} "
                      f"{'revise' if s.revises else 'add'} {name} differently ({other.rel}, {rel}): neither is read",
                      file=sys.stderr)
                by_name[name] = None
    return {s.rel: s for s in by_name.values() if s is not None}


def overlay(into: pathlib.Path, sups: dict[str, Supplier]) -> None:
    """Under `into`, what the reader reads of this checkout (each roadmap's README.md, Suggested.lean and
    metadata.toml, and goals/ and umbrellas/, as `gen_goals.checkout_at` with `lists` takes them), and the
    README.md and metadata.toml of each supplier, from its commit's objects, in place of this checkout's for a
    revision: nothing of a commit is checked out or run."""
    for top in (gu.ROADMAP_DIR, gu.COMPLETED_DIR):
        for f in gg.FP_FILES:
            for p in (ROOT / top).rglob(f) if (ROOT / top).is_dir() else ():
                if p.is_file():
                    dest = into / p.relative_to(ROOT)
                    dest.parent.mkdir(parents=True, exist_ok=True)
                    shutil.copyfile(p, dest)
    for top in (gg.GOAL_DIR, gu.UMBRELLA_DIR):
        if (ROOT / top).is_dir():
            shutil.copytree(ROOT / top, into / top)
    for s in sups.values():
        for b in ("README.md", "metadata.toml"):
            (into / s.rel / b).unlink(missing_ok=True)
    wanted = [(sha, path) for s in sups.values() for path, sha in s.files]
    if not wanted:
        return
    out = subprocess.run(["git", "-C", str(ROOT), "cat-file", "--batch"], check=True, capture_output=True,
                         input="".join(sha + "\n" for sha, _p in wanted).encode()).stdout
    at = 0
    for _sha, path in wanted:
        nl = out.index(b"\n", at)
        size = int(out[at:nl].split()[2])
        dest = into / path
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_bytes(out[nl + 1:nl + 1 + size])
        at = nl + 1 + size + 1


def with_pending(found: list[Finding], revs: list[str], scope: set[str] | None, layer_limit: int, gone=(),
                 touched: set[str] | None = None, base: str | None = None) -> list[Finding]:
    """`found`, the findings of this checkout, read again with what the commits `revs` supply (`suppliers`):
    the roadmaps they add beside it, and their revisions in place of its roadmaps. An UNRESOLVED finding of a
    roadmap no commit supplies becomes PENDING when that reference, at the same line of the same README and as
    cited, resolves to a unit of a supplier; and a cycle through a unit of a supplier, with a member in a
    roadmap asked about (`scope`; with `touched`, in a README the change touches), is a CYCLE, unless this
    checkout alone has those units in one cycle group. Every other finding is kept as it is: a revision that
    removes or renumbers an id cited here adds no finding."""
    sups = suppliers(revs, gone, base)
    if not sups:
        return found
    with tempfile.TemporaryDirectory() as tmp:
        root = pathlib.Path(tmp)
        overlay(root, sups)
        tree = gg.GoalTree(root, strict=False, gone=gone)
        mine = sorted((rm for rm in tree.roadmaps.values()
                       if not rm.completed and rm.rel not in sups and (scope is None or rm.rel in scope)),
                      key=lambda r: r.rel)
        if not mine:
            return found
        graph = gg.Closure(tree, [(rm, None) for rm in mine], exceptions=gg.load_exceptions(ROOT))
        groups = []                    # this checkout's cycle groups through a revised roadmap
        if any(s.revises for s in sups.values()):
            alone = gg.GoalTree(ROOT, strict=False, gone=gone)
            start = [alone.by_rel[rm.rel] for rm in mine if rm.rel in alone.by_rel]
            if start:
                was = gg.Closure(alone, [(rm, None) for rm in start], exceptions=gg.load_exceptions(ROOT))
                groups = [frozenset(was.slug[u] for u in comp) for comp in was.comps
                          if any(u.roadmap.rel in sups for u in comp)]
        refs = collections.defaultdict(list)
        for name in {f.ref[0].rsplit(":", 1)[0] for f in found if f.kind == "UNRESOLVED" and f.ref}:
            rm = tree.roadmaps.get(name)
            for r in tree.refs(rm) if rm is not None and not rm.completed and rm.rel not in sups else ():
                refs[(r.where, r.what)].append(r)
        out = []
        for f in found:
            hits = refs.get(f.ref, []) if f.kind == "UNRESOLVED" else []
            to = [(r.target.roadmap, graph.slug.get(r.target)) if r.target is not None
                  else (r.heading[0], None) if r.heading is not None else (None, None) for r in hits]
            if not to or any(t is None or t.rel not in sups for t, _s in to):
                out.append(f)
                continue
            line = f.ref[0].rsplit(":", 1)[1]
            t, slug = to[0]
            unit = slug or f"{readme(t)}:{(hits[0].target.line if hits[0].target is not None else hits[0].heading[1])}"
            out.append(Finding("PENDING", f.rel, f.line, f"PENDING: {f.rel}/README.md:{line}: {shown(f.ref[1])}: "
                               f"resolves to {unit} in {t.name} at {sups[t.rel].rev[:12]}", f.keys, f.readmes, f.ref))
        rels = {rm.rel for rm in mine}
        for comp in graph.comps:
            at = {u.roadmap.rel for u in comp}
            if not at & set(sups) or not at & rels or touched is not None and not at & touched \
                    or any(frozenset(graph.slug[u] for u in comp) <= g for g in groups):
                continue
            cycles = [c for c in (gg.cycle_in(u, set(comp), graph.edges) for u in sorted(comp, key=graph.order)
                                  if u.roadmap.rel in sups) if c]
            cyc = min(cycles, key=lambda c: (not any(u.roadmap.rel in rels for u in c), len(c)))
            i = next((i for i, u in enumerate(cyc) if u.roadmap.rel in rels), 0)
            cyc = cyc[i:-1] + cyc[:i] + [cyc[i]]
            places = "; ".join(", ".join(gg.located(tree, w) for w in graph.edge_where[(a, b)])
                               for a, b in zip(cyc, cyc[1:]))
            through = ", ".join(f"{n} at {r[:12]}" for n, r in sorted({(u.roadmap.name, sups[u.roadmap.rel].rev)
                                                                     for u in cyc if u.roadmap.rel in sups}))
            out.append(Finding("CYCLE", cyc[0].roadmap.rel, cyc[0].line,
                               f"CYCLE: {' -> '.join(graph.slug[u] for u in cyc)} ({places}) (through pending {through})",
                               frozenset(graph.slug[u] for u in comp), frozenset(at)))
    return sorted(out, key=lambda f: (KINDS.index(f.kind), f.rel, f.line, f.text))


def against(base: str, layer_limit: int, strict: bool, only: set[str] | None = None, pending: list[str] = ()) -> int:
    now = readmes_at(ROOT)
    with tempfile.TemporaryDirectory() as tmp:
        old_root = pathlib.Path(tmp)
        gg.checkout_at(ROOT, base, old_root, lists=True)
        then = readmes_at(old_root)
        touched = {rel for rel, data in now.items() if then.get(rel) != data and (only is None or rel in only)}
        new_readmes = touched - set(then)
        # a README the change deletes, or moves to Completed/, loses ids as a changed one does
        removed = {rel for rel in then if rel not in now and (only is None or rel in only)}
        archived = archived_as(old_root, removed)
        done_then = readmes_at(old_root, gu.COMPLETED_DIR) if only is None else {}
        slugs_then: dict[str, dict] = {}
        was = findings(old_root, touched - new_readmes, layer_limit, slugs=slugs_then) if touched - new_readmes else []
    completed = readmes_at(ROOT, gu.COMPLETED_DIR)
    done_changed = {rel for rel, data in done_then.items() if completed.get(rel) != data}
    lost = {}                       # an id REV has and the change removes or renumbers -> the README
    for rel in touched - new_readmes:
        lost.update(dict.fromkeys(unit_ids(rel, then[rel]) - unit_ids(rel, now[rel]), rel))
    for rel in removed:
        kept = unit_ids(rel, completed[archived[rel]]) if rel in archived else set()
        lost.update(dict.fromkeys(unit_ids(rel, then[rel]) - kept, rel))
    for rel in done_changed:
        lost.update(dict.fromkeys(unit_ids(rel, done_then[rel]) - unit_ids(rel, completed.get(rel, b"")), rel))
    citers = set() if only is not None else citing({r: d for r, d in now.items() if r not in touched},
                    {what.split(" ", 1)[0] for what in lost}) if lost else set()
    gone = {rel.rsplit("/", 1)[-1] for rel in removed | (done_changed - set(completed))}
    found = findings(ROOT, touched | citers, layer_limit, gone) if touched | citers else []
    old_groups = [f.keys for f in was if f.kind == "CYCLE"]
    old_keys = {(f.kind, f.rel, k) for f in was if f.kind != "CYCLE" for k in f.keys}
    new = []
    for f in found:
        if f.kind == "CYCLE":
            if f.readmes & touched and not any(f.keys <= g for g in old_groups):
                new.append(f)
        elif f.rel in touched and (f.rel in new_readmes or any((f.kind, f.rel, k) not in old_keys for k in f.keys)):
            new.append(f)
        elif f.rel in citers and f.kind == "UNRESOLVED":
            by = sorted({lost[k[1]] for k in f.keys if k[1] in lost})
            if by:
                f.text += " (the id was removed by " + ", ".join(f"{r}/README.md" for r in by) + ")"
                new.append(f)
    if pending and touched | citers:
        new = with_pending(new, pending, touched | citers, layer_limit, gone, touched, base)
    errors = 0
    for f in new:
        named = sorted({slugs_then.get(f.rel, {}).get(k) for k in f.keys} - {None}) if f.kind == "SLUG" else []
        if named:
            f.text += f" (it named {', '.join(named)} at {base})"
        errors += is_error(f, strict, new_readmes) or bool(named)
        print(f.text)
    changed = len(touched | removed | done_changed)
    print(summary(new, errors, f"new against {base} in {changed} changed README" + ("" if changed == 1 else "s"),
                  bool(pending)))
    return 1 if errors else 0


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(prog=f"python3 {SCRIPT}", description="Check the sections of roadmap READMEs.")
    p.add_argument("--base", metavar="REV", help="print only what is new against the commit REV")
    p.add_argument("--roadmap", metavar="NAME", action="append", default=[],
                   help="a roadmap to check: an id, a directory name or a path (repeatable)")
    p.add_argument("--all", action="store_true", help="check every active roadmap")
    p.add_argument("--strict", action="store_true", help="NO-NEEDS and UNSECTIONED are errors")
    p.add_argument("--pending", metavar="REV", action="append", default=[],
                   help="a commit of the local repository, the head of an open pull request this one depends on: "
                        "a citation that only a roadmap it adds, or its revision of a roadmap this change leaves "
                        "alone, resolves is PENDING, not UNRESOLVED (repeatable)")
    p.add_argument("--layer-limit", type=int, default=LAYER_LIMIT, metavar="N",
                   help=f"characters of a layer without sections before it is reported (default {LAYER_LIMIT})")
    args = p.parse_args(argv)
    if args.base is not None and args.all:
        p.error("--base checks the READMEs the change touches; it does not take --all")
    if args.base is None and not args.roadmap and not args.all:
        p.error("name a roadmap with --roadmap, or give --all or --base REV")
    try:
        pending = commits(args.pending)
    except ValueError as e:
        p.error(f"--pending {e}: no commit of the local repository")
    start = time.monotonic()
    try:
        scope = None
        if args.roadmap:
            tree = gg.GoalTree(ROOT, strict=False)
            scope = set()
            for ref in args.roadmap:
                try:
                    rm = tree.by_rel[tree.ids.resolve(ref).rel]
                except Unresolved as e:
                    print(f"error: {e}", file=sys.stderr)
                    return 2
                if rm.completed:
                    print(f"error: {rm.rel} is archived: its sections need nothing", file=sys.stderr)
                    return 2
                scope.add(rm.rel)
        if args.base is not None:
            return against(args.base, args.layer_limit, args.strict, scope, pending)
        found = findings(ROOT, scope, args.layer_limit)
        if pending:
            found = with_pending(found, pending, scope, args.layer_limit)
    except gg.GoalError as e:
        print(f"error: {e}", file=sys.stderr)
        return 1
    errors = 0
    for f in found:
        errors += is_error(f, args.strict)
        print(f.text)
    what = "every roadmap" if scope is None else ", ".join(sorted(scope))
    print(summary(found, errors, what, bool(pending)) + f" ({time.monotonic() - start:.0f} s)")
    return 1 if errors else 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
