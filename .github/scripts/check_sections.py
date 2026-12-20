#!/usr/bin/env python3
"""Check that roadmap READMEs state their sections' dependencies in a form goals can be computed from.

    python3 .github/scripts/check_sections.py --roadmap NAME [--roadmap NAME ...]
    python3 .github/scripts/check_sections.py --all
    python3 .github/scripts/check_sections.py --base REV [--roadmap NAME ...]

It reads the READMEs with `gen_goals.py`'s reader (the stated graph of `gen_goals.stated_graph`, on the
roadmaps asked about and everything they need) and prints one line per finding, each starting with its
kind:

    CYCLE: A -> B -> A (path:line; path:line)   sections mutually reachable through stated needs
    UNRESOLVED: path:line: <reference>: <why>   a reference read as a need that names no unit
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
unless `--strict`; SLUG is not an error, as a slug may name another roadmap's statement, except with
`--base` when the slug named a unit of its README at REV: the change lost that need. The exit status
is 1 when an error is printed, 2 on a usage error.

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
"""

from __future__ import annotations

import argparse
import collections
import dataclasses
import pathlib
import re
import sys
import tempfile
import time

import gen_goals as gg
import gen_umbrella as gu
from roadmap_ids import Ids, Unresolved

ROOT = gg.ROOT
SCRIPT = ".github/scripts/check_sections.py"
LAYER_LIMIT = 8000
KINDS = ("CYCLE", "UNRESOLVED", "HELD", "NO-NEEDS", "UNSECTIONED", "SLUG")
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


def readme(rm: gu.Roadmap) -> str:
    return f"{rm.rel}/README.md"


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
        what = r.what.replace(" (*Needs:*)", "").replace(" (Dependencies)", "")
        units = readers.get((name, gu.held_reason(what)), [None])
        out.append(Finding("UNRESOLVED", rm.rel, int(line), f"UNRESOLVED: {readme(rm)}:{line}: {what}: {tree.why(r)}",
                           frozenset((s, what) for s in units), frozenset({rm.rel})))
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
    return f.kind in ERRORS or f.kind != "SLUG" and (strict or f.rel in new_readmes)


def summary(found: list[Finding], errors: int, what: str) -> str:
    counts = collections.Counter(f.kind for f in found)
    return (f"check_sections: {what}: " + ", ".join(f"{counts[k]} {k}" for k in KINDS)
            + f"; {errors} error{'s' if errors != 1 else ''}.")


def unit_ids(rel: str, data: bytes) -> set[str]:
    """Each id a citation from another roadmap resolves to a unit of the README whose file holds `data`
    (`Name §1.2`, `Name Layer 3`), as `Roadmap.cited_ids` lists them; the README is read as the generator
    reads it, without the anchors of its section tags (`gen_umbrella.readme_text`)."""
    name = rel.rsplit("/", 1)[-1]
    rm = gu.Roadmap(name, "", rel, gu.readme_text(data), False)
    return {f"{name} {gu.label_of(kind, ident)}" for kind, ident in rm.cited_ids()}


def citing(now: dict[str, bytes], names: set[str]) -> set[str]:
    """The READMEs whose text may cite one of `names`, written as a name or in words (`named_in_words`)."""
    squeezed = {n.lower() for n in names}
    out = set()
    for rel, data in now.items():
        text = re.sub(r"[\s-]", "", gu.readme_text(data).lower())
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


def against(base: str, layer_limit: int, strict: bool, only: set[str] | None = None) -> int:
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
            gone = sorted({lost[k[1]] for k in f.keys if k[1] in lost})
            if gone:
                f.text += " (the id was removed by " + ", ".join(f"{r}/README.md" for r in gone) + ")"
                new.append(f)
    errors = 0
    for f in new:
        named = sorted({slugs_then.get(f.rel, {}).get(k) for k in f.keys} - {None}) if f.kind == "SLUG" else []
        if named:
            f.text += f" (it named {', '.join(named)} at {base})"
        errors += is_error(f, strict, new_readmes) or bool(named)
        print(f.text)
    changed = len(touched | removed | done_changed)
    print(summary(new, errors, f"new against {base} in {changed} changed README" + ("" if changed == 1 else "s")))
    return 1 if errors else 0


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(prog=f"python3 {SCRIPT}", description="Check the sections of roadmap READMEs.")
    p.add_argument("--base", metavar="REV", help="print only what is new against the commit REV")
    p.add_argument("--roadmap", metavar="NAME", action="append", default=[],
                   help="a roadmap to check: an id, a directory name or a path (repeatable)")
    p.add_argument("--all", action="store_true", help="check every active roadmap")
    p.add_argument("--strict", action="store_true", help="NO-NEEDS and UNSECTIONED are errors")
    p.add_argument("--layer-limit", type=int, default=LAYER_LIMIT, metavar="N",
                   help=f"characters of a layer without sections before it is reported (default {LAYER_LIMIT})")
    args = p.parse_args(argv)
    if args.base is not None and args.all:
        p.error("--base checks the READMEs the change touches; it does not take --all")
    if args.base is None and not args.roadmap and not args.all:
        p.error("name a roadmap with --roadmap, or give --all or --base REV")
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
            return against(args.base, args.layer_limit, args.strict, scope)
        found = findings(ROOT, scope, args.layer_limit)
    except gg.GoalError as e:
        print(f"error: {e}", file=sys.stderr)
        return 1
    errors = 0
    for f in found:
        errors += is_error(f, args.strict)
        print(f.text)
    what = "every roadmap" if scope is None else ", ".join(sorted(scope))
    print(summary(found, errors, what) + f" ({time.monotonic() - start:.0f} s)")
    return 1 if errors else 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
