#!/usr/bin/env python3
"""Generate the item list of each goal in `goals/` from the roadmaps' READMEs.

A goal `goals/NAME.toml` names the sections someone wants formalized, and nothing else:

    description = "Foundations for the p-adic Simpson correspondence"
    exclude = [{ roadmap = "AInfCohomology", layer = "AI.6" }]

    [[root]]
    roadmap = "PerfectoidSpaces"
    sections = ["P1.18", "P2.4"]

    [[root]]
    roadmap = "AInfCohomology"          # no `sections`: every unit of the roadmap

`description` says what the goal is and whom it serves. A root's `roadmap` is a reference that `roadmap_ids.py` resolves: an id, a directory name or
a path; one that is ambiguous or names nothing is an error. `sections` lists ids as the README
writes them (`P1.18`, `Layer 3` or `Layer3` for a layer); an id the README does not define is an
error. `exclude` lists layers, each by roadmap and layer id (`AI.6` for `## Layer AI.6: ...`), that
are outside the goal, as `exclude_layers` sets layers outside an umbrella (`gen_umbrella.py`): a
unit of such a layer is in the goal only when the goal needs it, and then with what it needs. A
layer that no heading of that roadmap carries is an error. A root section in an excluded layer is
in the goal.

The generator writes `goals/NAME-items.md`: every unit the roots need, directly or through other
units, read from the READMEs exactly as `gen_umbrella.py` reads them for an umbrella, in the item
format of a target list. The members are computed on the stated dependencies, before any is set
aside to order the work: an edge dropped to break a cycle never removes a unit from the goal. A
root in a roadmap under `Completed/` resolves; its units are items marked done (`[x]`, with an
`archived:` clause), need nothing, and are never assignable. A section of an archived roadmap that
an active one cites is in the goal in the same way: the citation is a stated dependency, so it counts
for membership, and it is satisfied, so `needs:` does not name it (an umbrella follows no such
citation).

The file carries no target-list marker, so the worker refuses it as a target list: it is published
to be read and checked, not yet to be worked from. An item's mark and the clauses the generator
does not write are kept by slug when the file is regenerated, as for an umbrella's target list.

    python3 .github/scripts/gen_goals.py           # check: exit 1 if a goal does not resolve or an
                                                   # items file is stale
    python3 .github/scripts/gen_goals.py --fix     # write the items files
    python3 .github/scripts/gen_goals.py --stats   # counts and problems; writes nothing
    python3 .github/scripts/gen_goals.py --items FILE   # the items file of the goal file FILE, which
                                                        # may be anywhere, on standard output

The pieces, for other tools: `stated_graph` reads the dependencies of every unit of the checkout,
`members` cuts a goal's units from such a graph, `Closure` is a goal's units with the needs that
order them, and `items_text` renders a closure as an items file.

It reads only this checkout and needs Python 3.11 or later, for `tomllib`.
"""

from __future__ import annotations

import collections
import pathlib
import sys
import textwrap
import tomllib

import gen_umbrella as gu
from gen_umbrella import Roadmap, Tree, Unit
from roadmap_ids import Ids, Unresolved

ROOT = gu.ROOT
GOAL_DIR = "goals"
SCRIPT = ".github/scripts/gen_goals.py"
ITEMS_SUFFIX = "-items.md"
GOAL_KEYS = {"description", "exclude", "root"}
ROOT_KEYS = {"roadmap", "sections"}
EXCLUDE_KEYS = {"roadmap", "layer"}
OWN_CLAUSES = ("archived",)        # written by this generator besides `serves` and `needs`


class GoalError(Exception):
    """A goal file that does not parse or does not resolve."""


class GoalTree(Tree):
    """The roadmaps of a checkout with their ids. The units of an archived roadmap need nothing:
    it is done by declaration, so nothing its README cites is followed."""

    def __init__(self, root: pathlib.Path):
        super().__init__(root)
        self.ids = Ids(root)
        if self.ids.problems:
            raise GoalError("roadmap ids are not usable (roadmap_ids.py): " + "; ".join(self.ids.problems))
        every = list(self.roadmaps.values()) + list(self.shadowed.values())
        self.by_rel: dict[str, Roadmap] = {rm.rel: rm for rm in every}
        self.id_of: dict[Roadmap, str] = {rm: self.ids.by_rel[rm.rel].id for rm in every}

    def refs(self, rm: Roadmap):
        if not rm.completed:
            return super().refs(rm)
        if rm.refs is None:
            rm.units()
            rm.needs, rm.cite_spans, rm.plain = [], [], rm.readme.text
            rm.statements = collections.defaultdict(list)
            rm.refs = []
        return rm.refs

    def roadmap(self, ref: str) -> Roadmap:
        """The roadmap a goal file's reference names (`roadmap_ids.Ids.resolve`)."""
        try:
            return self.by_rel[self.ids.resolve(ref).rel]
        except Unresolved as e:
            raise GoalError(str(e)) from None


def layer_span(rm: Roadmap, layer: str) -> tuple[int, int, str, str] | None:
    """(heading line, last line, id, title) of the layer heading of `rm` whose id is `layer`."""
    heads = rm.heading_rows()
    for i, (no, lvl) in enumerate(heads):
        label = gu.HEADING.match(rm.readme.lines[no - 1]).group(2)
        if gu.layer_heading_id(label) != layer:
            continue
        m = gu._id_at_start(label, layer, True, False)
        rest = label.lstrip()[m.end():] if m else ""
        title = rest[gu.LAYER_TITLE_SEP.match(rest).end():].rstrip()
        end = next((nxt - 1 for nxt, nl in heads[i + 1:] if nl <= lvl), len(rm.readme.lines))
        return no, end, layer, title
    return None


def lettered_layer(rm: Roadmap, line: int) -> Unit | None:
    """The lettered layer (`## Layer A`) defined at `line`, which no unit carries, as a layer whose
    text runs as `gen_umbrella.Goal` reads it for a citation; None when `line` defines no such layer."""
    row = next(((kind, label) for no, kind, label, _r in rm.readme.rows if no == line), None)
    if row is None or row[0] not in ("heading", "bold") \
            or not gu.LETTERED_ID_RE.fullmatch(gu.layer_heading_id(row[1]) or ""):
        return None
    heads = dict(rm.heading_rows())
    if line in heads:
        end = next((no - 1 for no, lvl in heads.items() if no > line and lvl <= heads[line]), len(rm.readme.lines))
    else:
        end = next((no - 1 for no, kind, label, _r in rm.readme.rows
                    if no > line and (kind == "heading" or kind == "bold" and gu.layer_heading_id(label))),
                   len(rm.readme.lines))
    return Unit(rm, line, heads.get(line, 7), None, "layer", end, False, "heading")


class Closure(gu.Goal):
    """The units that a list of roots needs, read as `gen_umbrella.Goal` reads an umbrella's root
    family: `roots` is a list of (roadmap, ids or None for the whole roadmap), `exclude` a list of
    (roadmap, layer id). After construction `root_units` are the units the roots stand for, `units`
    the members, `stated_edges` what each states it needs, `edges` the needs once cycles are broken,
    less those on a unit of an archived roadmap, which are satisfied, and `dropped` the edges set
    aside. A citation of an archived roadmap is followed to the unit it names (`archived_target`)."""

    def __init__(self, tree: GoalTree, roots: list[tuple[Roadmap, list[str] | None]],
                 exclude: list[tuple[Roadmap, str]] = (), path: pathlib.Path | None = None,
                 state: dict | None = None):
        self.tree, self.config = tree, {}
        self.path = path or tree.root / GOAL_DIR / "graph.toml"
        self.stem = self.path.stem
        self.roots = roots
        self.root_areas = list(dict.fromkeys(rm.area for rm, _s in roots if not rm.completed))
        self.root = self.root_areas[0] if self.root_areas else ""
        self.index = None
        self.family = list(dict.fromkeys(rm.name for rm, _s in roots if not rm.completed))
        self.state = state or {}
        self.unmatched_titles = []
        self.excluded_spans: dict[Roadmap, list] = {}
        for rm, layer in exclude:
            span = layer_span(rm, layer)
            if span is None:
                raise GoalError(f"exclude: {rm.rel}/README.md has no heading `Layer {layer}`")
            self.excluded_spans.setdefault(rm, []).append(span)
        self.build()
        self.unread = [self._located(p) for p in self.find_unread()]
        self.unread_inside = [self._located(p) for p in self.unread_inside]
        live = set(self.slug.values())
        self.vanished = [(slug, mark, kept) for slug, (mark, kept) in self.state.items()
                         if slug not in live and (mark != " " or kept)]

    def _located(self, problem: str) -> str:
        return problem.replace(f"{gu.UMBRELLA_DIR}/{self.path.name}", f"{GOAL_DIR}/{self.path.name}", 1) \
            .replace("`exclude_layers` names", "`exclude` names")

    def start(self, work) -> list[Unit]:
        out = []
        for rm, sections in self.roots:
            if sections is None:
                out += [w for u in sorted(rm.units().values(), key=lambda u: u.line)
                        for w in work(u) if not self.excluded(w)]
                continue
            for ident in sections:
                u = self.section(rm, ident)
                got = work(u)
                if u.kind == "layer" and u.own is None and got == [u]:
                    raise GoalError(f"root {self.tree.id_of[rm]}: {rm.rel}/README.md:{u.line}: "
                                    f"layer {ident!r} holds no section")
                out += got
        self.root_units = list(dict.fromkeys(out))
        return self.root_units

    def archived_target(self, r) -> tuple[Unit | None, tuple | None]:
        if r.archived is None:
            return None, None
        rm, kind, ident, bare = r.archived
        found = self.tree.resolve(rm, kind, ident, bare=bare)
        return (None, None) if found is None else (found[0], (found[1], ident))

    def build(self) -> None:
        super().build()
        self.edges = {u: [v for v in e if not v.roadmap.completed] for u, e in self.edges.items()}

    def section(self, rm: Roadmap, ident: str) -> Unit:
        """The unit of `rm` that a root's section id names: `Layer k` (or `Layerk`) a layer, else a section
        or, failing that, a layer of that id. A lettered layer is the layer its heading defines."""
        word = ident.strip()
        tries = [("section", word)]
        if word.startswith("Layer") and word[5:].strip():
            tries.insert(0, ("layer", word[5:].strip()))
        for kind, i in tries:
            r = self.tree.resolve(rm, kind, i, bare=True)
            if r is not None:
                return lettered_layer(rm, r[0].line) or r[0]
        raise GoalError(f"root {self.tree.id_of[rm]}: {rm.rel}/README.md defines no section or layer {ident!r}")

    def order(self, u: Unit) -> tuple:
        rm = u.roadmap
        return (rm.completed, rm.area in self.root_areas, rm.area, rm.name, u.end, -u.level, u.line)

    def file_order(self, u: Unit) -> tuple:
        rm = u.roadmap
        return (rm.completed, rm.area in self.root_areas, rm.area, rm.name, u.line)

    def name_units(self, all_keys) -> None:
        """As `gen_umbrella.Goal.name_units`, with the roadmap's id in front of the slug, so that an
        archived roadmap and an active one of the same directory name never share a slug."""
        self.name, self.aliases = {}, {}
        self.naming = collections.Counter({"alias": 0, "ordinal": 0, "cited": 0})
        slugs = {}
        for u in self.units:
            key, how, aliases = u.roadmap.unit_name(u)
            if key is None:
                pool = all_keys[u]
                key, how = max(pool, key=lambda k: (len(pool[k]), k)), "cited"
            self.naming[how] += 1
            self.name[u], self.aliases[u] = key, aliases
            slug = gu.make_slug(self.tree.id_of[u.roadmap], *key)
            if not gu.valid_slug(slug):
                raise GoalError(f"{u.roadmap.rel}/README.md:{u.line}: the item's name {slug!r} is not a valid slug")
            if slug in slugs:
                o = slugs[slug]
                raise GoalError(f"two items would be named {slug}: {o.roadmap.rel}/README.md:{o.line} and "
                                f"{u.roadmap.rel}/README.md:{u.line}")
            slugs[slug] = u
        self.slug = {u: s for s, u in slugs.items()}

    def area_of(self, u: Unit) -> str:
        rm = u.roadmap
        return f"{gu.COMPLETED_DIR}/{rm.area}" if rm.completed else rm.area

    def item(self, u: Unit) -> str:
        if not u.roadmap.completed:
            return super().item(u)
        kind, ident = self.name[u]
        label = gu.label_of(kind, ident)
        if self.aliases[u]:
            label += " [" + ", ".join(self.aliases[u]) + "]"
        desc = gu.description(label, self.title(u), ": " if kind == "layer" else " ")
        _mark, kept = self.state.get(self.slug[u], (" ", []))
        clauses = [f"archived: {u.roadmap.rel}", *kept, "needs: none"]
        return f"- [x] `{self.slug[u]}` — {desc} ({'; '.join(clauses)})"


def stated_graph(tree: GoalTree, exclude: list[tuple[Roadmap, str]] = ()) -> Closure:
    """The closure of every active roadmap of the checkout: its `stated_edges` are what each unit states
    it needs, under the given exclusions."""
    active = [(rm, None) for rm in sorted(tree.roadmaps.values(), key=lambda r: r.rel) if not rm.completed]
    return Closure(tree, active, exclude)


def members(graph: Closure, roots: list[Unit]) -> set[Unit]:
    """The units of `graph` that `roots` need, directly or through other units, on the stated edges."""
    seen, todo = set(roots), list(roots)
    while todo:
        for v in graph.stated_edges.get(todo.pop(), ()):
            if v not in seen:
                seen.add(v)
                todo.append(v)
    return seen


def read_state(path: pathlib.Path) -> dict[str, tuple[str, list[str]]]:
    state = gu.read_state(path)
    return {slug: (mark, [c for c in kept if c.partition(":")[0].strip().lower() not in OWN_CLAUSES])
            for slug, (mark, kept) in state.items()}


def load_goal(path: pathlib.Path) -> dict:
    """The goal file's settings, checked for shape (not for whether they resolve)."""
    where = f"{GOAL_DIR}/{path.name}"
    try:
        config = tomllib.loads(path.read_text(encoding="utf-8"))
    except (UnicodeDecodeError, tomllib.TOMLDecodeError) as e:
        raise GoalError(f"{where} does not parse: {e}")
    extra = sorted(set(config) - GOAL_KEYS)
    if extra:
        raise GoalError(f"{where}: unknown key {', '.join(extra)}; the keys are "
                        + ", ".join(f"`{k}`" for k in sorted(GOAL_KEYS)))
    if not isinstance(config.get("description"), str) or not config["description"].strip():
        raise GoalError(f"{where}: `description` must be a non-empty string")
    roots = config.get("root")
    if not isinstance(roots, list) or not roots or not all(isinstance(r, dict) for r in roots):
        raise GoalError(f"{where}: at least one `[[root]]` table is needed")
    for r in roots:
        if set(r) - ROOT_KEYS or not isinstance(r.get("roadmap"), str):
            raise GoalError(f"{where}: a `[[root]]` has a string `roadmap` and optionally `sections`, not {r}")
        s = r.get("sections")
        if s is not None and (not isinstance(s, list) or not s or not all(isinstance(x, str) and x for x in s)):
            raise GoalError(f"{where}: `sections` of root {r['roadmap']} must be a non-empty list of ids")
    exclude = config.get("exclude", [])
    if not isinstance(exclude, list) or not all(
            isinstance(e, dict) and set(e) == EXCLUDE_KEYS and all(isinstance(v, str) and v for v in e.values())
            for e in exclude):
        raise GoalError(f"{where}: `exclude` must be a list of {{ roadmap = \"...\", layer = \"...\" }}")
    return config


class GoalFile:
    """A goal file, its closure and the items file generated from it."""

    def __init__(self, tree: GoalTree, path: pathlib.Path):
        self.tree, self.path, self.stem = tree, path, path.stem
        self.config = load_goal(path)
        where = f"{GOAL_DIR}/{path.name}"
        try:
            roots = []
            for r in self.config["root"]:
                roots.append((tree.roadmap(r["roadmap"]), r.get("sections")))
            exclude = []
            for e in self.config.get("exclude", []):
                rm = tree.roadmap(e["roadmap"])
                if rm.completed:
                    raise GoalError(f"exclude: {rm.rel} is archived; its units are done and nothing is excluded")
                exclude.append((rm, e["layer"]))
            self.items_path = path.with_name(self.stem + ITEMS_SUFFIX)
            self.closure = Closure(tree, roots, exclude, path, read_state(self.items_path))
        except GoalError as e:
            raise GoalError(f"{where}: {e}") from None

    def text(self) -> str:
        return items_text(self.closure, self.stem, self.config)


def items_text(closure: Closure, name: str, config: dict) -> str:
    """The items file of a goal: a header, then the units by area, each in the item format of a target list."""
    tree = closure.tree
    roots = []
    for rm, sections in closure.roots:
        ident = tree.id_of[rm]
        roots.append(f"{ident} ({'all of it' if sections is None else ', '.join(sections)})"
                     + (f", archived in {rm.rel}" if rm.completed else ""))
    paragraphs = [
        f"Goal: {config['description']}",
        f"Roots: {'; '.join(roots)}."
        + (" Outside the goal unless it needs them: " + "; ".join(
            f"{tree.id_of[rm]} Layer {i}" for rm in sorted(closure.excluded_spans, key=lambda r: r.rel)
            for _n, _e, i, _t in closure.excluded_spans[rm]) + "." if closure.excluded_spans else ""),
        "This list is not yet a work list: it carries no target-list marker, so a worker refuses it. It "
        "publishes what the goal contains and in what order its items depend on each other.",
        "Each item is a section of a roadmap that the roots need, directly or through other items, or a layer "
        "that has no sections; a need of a layer that has sections is a need of each of its sections. "
        "`needs:` names what its *Needs:* or *Prerequisites:* lines name or, for a section that has none, what "
        "the Dependencies subsection of its layer cites; for a layer, also what its own Dependencies "
        "subsection names. `serves:` names the root roadmaps whose units need the item directly. Its slug is "
        "the roadmap's id and the id its heading starts with. An item of a roadmap under Completed/ is done "
        "by archival and needs nothing; an item that cites it is in the goal with it, and its `needs:` leaves "
        "it out, since it is satisfied. Items are grouped by area, the areas of the roots last.",
        f"This file is generated by `{SCRIPT}` from `{GOAL_DIR}/{name}.toml` and the roadmaps' READMEs. "
        "Everything is regenerated except an item's mark and the clauses the generator does not write, which "
        "are kept by slug. A line starting with `>` records a dependency set aside to order the work; the "
        "item it names stays in the goal.",
    ]
    out = [f"# {name}: items"]
    for p in paragraphs:
        out += [""] + textwrap.wrap(p, gu.WRAP, break_long_words=False, break_on_hyphens=False)
    by_area: dict[str, list[Unit]] = collections.defaultdict(list)
    for u in sorted(closure.units, key=closure.file_order):
        by_area[closure.area_of(u)].append(u)
    dropped = collections.defaultdict(list)
    for u, v in sorted(closure.dropped, key=lambda e: (closure.file_order(e[0]), closure.file_order(e[1]))):
        dropped[closure.area_of(u)].append(
            f"> Set aside to order the work: `{closure.slug[u]}` needs `{closure.slug[v]}`.")
    for area in by_area:
        out += ["", f"## {area}"]
        out += [closure.item(u) for u in by_area[area]]
        out += dropped[area]
    return "\n".join(out) + "\n"


def goal_paths(root: pathlib.Path) -> list[pathlib.Path]:
    return sorted((root / GOAL_DIR).glob("*.toml"))


def main(argv: list[str]) -> int:
    extra = None
    if argv[:1] == ["--items"] and len(argv) == 2:
        mode, extra = argv[0], pathlib.Path(argv[1]).resolve()
    elif len(argv) > 1 or (argv and argv[0] not in ("--fix", "--stats")):
        print(f"usage: python3 {SCRIPT} [--fix | --stats | --items FILE]", file=sys.stderr)
        return 2
    else:
        mode = argv[0] if argv else "check"
    problems: list[str] = []
    goals: list[GoalFile] = []
    try:
        tree = GoalTree(ROOT)
    except GoalError as e:
        print(f"error: {e}", file=sys.stderr)
        return 1
    paths = goal_paths(ROOT)
    for path in paths + ([extra] if extra and extra not in paths else []):
        try:
            goals.append(GoalFile(tree, path))
        except GoalError as e:
            problems.append(str(e))
    problems += [p for g in goals for p in g.closure.unread]
    if mode == "--items":
        for p in problems:
            print(f"error: {p}", file=sys.stderr)
        sys.stdout.writelines(g.text() for g in goals if g.path == extra)
        return 1 if problems else 0
    gone = [f"{GOAL_DIR}/{g.items_path.name}: {slug} [{mark}]" + (f" ({'; '.join(kept)})" if kept else "")
            + " is no longer an item; what the file recorded for it is dropped"
            for g in goals for slug, mark, kept in g.closure.vanished]
    if mode == "--stats":
        for g in goals:
            c = g.closure
            areas = {c.area_of(u) for u in c.units}
            print(f"goal {g.stem}: {len(c.units)} items in {len(areas)} areas, "
                  f"{sum(1 for u in c.units if u.roadmap.completed)} archived; "
                  f"{sum(len(v) for v in c.stated_edges.values())} stated dependencies, "
                  f"{len(c.dropped)} set aside for cycles; {len(c.unresolved)} ids not resolved")
            for p in c.unread_inside:
                print(f"  warning: {p}")
        for p in problems + gone:
            print(f"  problem: {p}")
        return 0
    if mode == "--fix":
        for g in goals:
            text = g.text()
            if not g.items_path.exists() or g.items_path.read_text(encoding="utf-8") != text:
                g.items_path.write_text(text, encoding="utf-8")
                print(f"wrote {g.items_path.relative_to(ROOT).as_posix()}")
        for line in gone:
            print(line, file=sys.stderr)
        for p in problems:
            print(f"error: {p}", file=sys.stderr)
        return 1 if problems else 0
    drift = []
    for g in goals:
        rel = g.items_path.relative_to(ROOT).as_posix()
        text = g.text()
        if not g.items_path.exists():
            drift.append(f"{rel}: missing")
        elif (old := g.items_path.read_text(encoding="utf-8")) != text:
            drift.append(f"{rel}: differs from the generated file, first at line {gu.first_difference(old, text)}")
    known = {g.items_path for g in goals} | {p.with_name(p.stem + ITEMS_SUFFIX) for p in goal_paths(ROOT)}
    drift += [f"{p.relative_to(ROOT).as_posix()}: no goal file generates it"
              for p in sorted((ROOT / GOAL_DIR).glob("*" + ITEMS_SUFFIX)) if p not in known]
    drift += gone
    if problems:
        print("Goals that do not resolve:\n")
        for p in problems:
            print(f"  - {p}")
    if drift:
        print(("\n" if problems else "") + "The goals' items files are out of sync with the roadmaps' READMEs:\n")
        for d in drift:
            print(f"  - {d}")
        print(f"\nThey are generated, not edited by hand. Run\n  python3 {SCRIPT} --fix\nto regenerate them.")
    if problems or drift:
        return 1
    print("Goals in sync: " + (", ".join(f"{g.stem} ({len(g.closure.units)} items)" for g in goals) or "none") + ".")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
