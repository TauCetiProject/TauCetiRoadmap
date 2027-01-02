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
to be read and checked, not to be worked from. A goal file that sets `assignable = true` makes it a
work list: the file then carries the `<!-- tauceti-targets:v1 -->` marker (that of `LIST_FORMAT`), and
`tauceti work --goal NAME` takes items from it. That line is the only marker in the file: a worker
looks for one anywhere in the text, so a comment of that form in the description or a clause is written
without its delimiters (`gen_umbrella.list_text`). The check refuses `assignable = true`, and writes the
file without the marker, while the goal has a cycle nothing sets aside, an edge of `cycle-exceptions.toml` it
does not state, a worker key that names two sections across the lists or a section the lists key
differently, conflicting recorded state, or an exclusion the reader does not read; a goal that no
longer resolves, or whose items file cannot be written (an item whose clauses would not read back),
loses the marker its items file had. An item's mark and the clauses the generator does not write are
kept by slug when the file is regenerated, as for an umbrella's target list.

Each item carries `fp:`, the first 12 hex digits of its fingerprint under the rule a file-level
`<!-- fingerprint-rule: 2 -->` line names (`Fingerprints`): a hash of the section's own text and the
signatures of the `Suggested.lean` declarations its text names in code font; and `ctx:`, the digest of
what it inherits, its roadmap's opening material and its layer's introduction and Dependencies
subsection. `--changed BASE` lists, for the roadmaps whose files differ from the commit BASE, the ids
whose fingerprint changed (and which part), the shared text that changed, the ids removed and the ids
reassigned to a section of another title.

A section has one state and one key across every published list, the umbrellas' target lists and the
goals' items files (`shared_state`). What one list records for a section (`[x]`, `[~]`,
`partial: #17`) is carried into every other list that contains it, the umbrellas' included; two
lists that record different marks, or different values of one clause, fail the check. A worker key,
an item's area heading and slug, must name one section in all the lists: `Fam.A1` cannot be `A1` in
one goal and `Aα1` in another; and a section must have one key in all of them, so every list starts
a slug with the roadmap's id, an umbrella's included.

    python3 .github/scripts/gen_goals.py           # check: exit 1 on a stale generated file, 3 on a
                                                   # problem (`main`) alone
    python3 .github/scripts/gen_goals.py --fix     # write the items files: exit 3 when it wrote them
                                                   # all and found a problem, 1 when it could not
    python3 .github/scripts/gen_goals.py --stats   # counts and problems; writes nothing
    python3 .github/scripts/gen_goals.py --graph FILE   # the stated graph of every roadmap, as JSON
    python3 .github/scripts/gen_goals.py --changed BASE # sections changed since the commit BASE
    python3 .github/scripts/gen_goals.py --validate [BASE]  # exit 1 on a problem (one BASE does not
                                                        # have), whatever the generated files say
    python3 .github/scripts/gen_goals.py --items FILE   # the items file of the goal file FILE, which
                                                        # may be anywhere, on standard output
    python3 .github/scripts/gen_goals.py --material KEY [--at REV | --worktree]  # what the item KEY
                                                        # asks for, as JSON (`section_material`), at
                                                        # HEAD, at REV, or in the working tree

The pieces, for other tools: `stated_graph` reads the dependencies of every unit of the checkout,
`members` cuts a goal's units from such a graph, `Closure` is a goal's units with the needs that
order them, `items_text` renders a closure as an items file, `Fingerprints` fingerprints a unit,
`changed_sections` compares two checkouts and `section_material` gives what one item asks for.

It reads only this checkout (with `--changed` and `--material`, also the local repository's history)
and needs Python 3.11 or later, for `tomllib`.
"""

from __future__ import annotations

import bisect
import collections
import difflib
import hashlib
import json
import pathlib
import re
import subprocess
import sys
import tempfile
import textwrap
import tomllib

import gen_umbrella as gu
from gen_umbrella import Roadmap, Tree, Unit
from roadmap_ids import Ids, Unresolved
from section_fingerprints import (  # noqa: F401  (re-exported for the tests and other tools)
    CODE_SPAN, FP_RULE, FP_RULE_LINE, FP_SEP, FP_SHOWN, Fingerprints, lean_blanked, lean_signatures, normalized)

ROOT = gu.ROOT
GOAL_DIR = "goals"
SCRIPT = ".github/scripts/gen_goals.py"
ITEMS_SUFFIX = "-items.md"
GOAL_KEYS = {"description", "exclude", "root", "assignable"}
ROOT_KEYS = {"roadmap", "sections"}
EXCLUDE_KEYS = {"roadmap", "layer"}
# The format of every items file this generator writes; `goals/README.md` ("List format 2") says what must
# hold before it becomes 2.
LIST_FORMAT = 1
LIST_MARKERS = {1: gu.MARKER, 2: "<!-- tauceti-targets:v2 -->"}
SAVED_CLAUSES = ("partial",)        # the clauses that save completion, which format 2 does not have
OWN_CLAUSES = ("archived", "ctx", "fp")    # written by this generator besides `serves`, `held` and `needs`
EXCEPTIONS = "cycle-exceptions.toml"
FINGERPRINT_CHANGES = "fingerprint-changes"    # a directory, read by check_fingerprint_changes.py
DIAGNOSTICS = "DIAGNOSTICS.md"
EXCEPTION_KEYS = {"unit", "needs"}
CLAUSE_BREAK = re.compile(r"[();]")


class GoalError(Exception):
    """A goal file that does not parse or does not resolve."""


class GoalTree(Tree):
    """The roadmaps of a checkout with their ids. The units of an archived roadmap need nothing:
    it is done by declaration, so nothing its README cites is followed. With `strict` off, ids that
    `roadmap_ids.py` would refuse are kept as they are, to read an older commit (`--changed`)."""

    def __init__(self, root: pathlib.Path, strict: bool = True, gone=()):
        super().__init__(root, gone)
        self.ids = Ids(root)
        if self.ids.problems and strict:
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
    (roadmap, layer id), `exceptions` the (slug, slug) edges set aside to order the work
    (`load_exceptions`). After construction `root_units` are the units the roots stand for, `units`
    the members, `stated_edges` what each states it needs, `edges` the stated needs less those set
    aside and those on a unit of an archived roadmap, which are satisfied, `dropped` the edges set
    aside, `uncovered` a cycle of `edges` in each strongly connected component that remains, and
    `holds` why an item waits (`gen_umbrella.Goal.build`). A citation of an archived roadmap is
    followed to the unit it names (`archived_target`). A layer with sections that states needs in its
    own text is an item for that text beside its sections, and a list joined by `or` on a *Needs:*
    line is a choice of route, which holds the unit and creates no need; a reference read as a need
    that resolves to nothing holds the unit; umbrellas read none of these so."""

    own_text = True
    route_choice = True
    hold_unresolved = True

    def __init__(self, tree: GoalTree, roots: list[tuple[Roadmap, list[str] | None]],
                 exclude: list[tuple[Roadmap, str]] = (), path: pathlib.Path | None = None,
                 state: dict | None = None, exceptions: frozenset = frozenset()):
        self.tree, self.config, self.exceptions = tree, {}, exceptions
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

    def build(self) -> None:
        super().build()
        aside = set(self.exceptions)
        self.dropped = [(u, v) for u in self.units for v in self.stated_edges[u]
                        if (self.slug[u], self.slug[v]) in aside]
        gone = set(self.dropped)
        self.edges = {u: [v for v in self.stated_edges[u] if (u, v) not in gone and not v.roadmap.completed]
                      for u in self.units}
        self.comps = [c for c in gu.strongly_connected(self.units, self.edges) if len(c) > 1]
        self.uncovered = [cycle_in(min(c, key=self.order), set(c), self.edges) for c in self.comps]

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

    def section(self, rm: Roadmap, ident: str) -> Unit:
        """The unit of `rm` that a root's section id names (`root_target`). A lettered layer is the layer
        its heading defines."""
        found = root_target(rm, ident)
        if found is None:
            raise GoalError(f"root {self.tree.id_of[rm]}: {rm.rel}/README.md defines no section or layer {ident!r}")
        return lettered_layer(rm, found[0].line) or found[0]

    def order(self, u: Unit) -> tuple:
        rm = u.roadmap
        return (rm.completed, rm.area in self.root_areas, rm.area, rm.name, u.end, -u.level, u.line)

    def file_order(self, u: Unit) -> tuple:
        rm = u.roadmap
        return (rm.completed, rm.area in self.root_areas, rm.area, rm.name, u.line)

    def name_units(self, all_keys) -> None:
        """As `gen_umbrella.Goal.name_units`: a slug starts with the roadmap's id, so an archived roadmap
        and an active one of the same directory name never share a slug. A root at a line that names no id of
        its own (`**(iii′) ...**`), which no citation of the closure names either, leaves the item no key, and
        the goal does not resolve."""
        self.name, self.aliases = {}, {}
        self.naming = collections.Counter({"alias": 0, "ordinal": 0, "cited": 0})
        slugs = {}
        for u in self.units:
            key, how, aliases = u.roadmap.unit_name(u)
            if key is None:
                pool = all_keys[u]
                if not pool:
                    raise GoalError(f"{u.roadmap.rel}/README.md:{u.line} names no id of its own and no citation the "
                                    "goal reads names it, so its list has no key for it: reach it through a section "
                                    "that cites it, or give the line a label of its own")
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

    def saved(self, u: Unit) -> tuple[str, list[str]]:
        """As `gen_umbrella.Goal.saved`, less what `LIST_FORMAT` does not show: an umbrella's list, which has
        format 1, projects what it saves into `state` (`shared_state`)."""
        return shown_state(super().saved(u))

    def item(self, u: Unit) -> str:
        """The item line of `gen_umbrella.Goal.item`, which writes the unit's context digest and
        fingerprint (`Fingerprints`) as `ctx:` and `fp:` clauses just before `needs:`, always the last clause;
        an archived unit's is written here.
        A worker reads the line's last parenthesis as its clauses, split at `;`, so no clause may hold a
        parenthesis or a `;`."""
        own = [f"ctx: {self.tree.fingerprint.context(u)}", f"fp: {self.tree.fingerprint(u)[:FP_SHOWN]}"]
        kept = self.saved(u)[1]
        values = list(self.holds.get(u, ())) + kept
        if u.roadmap.completed:
            values.append(u.roadmap.rel)
            kind, ident = self.name[u]
            label = gu.label_of(kind, ident)
            if self.aliases[u]:
                label += " [" + ", ".join(self.aliases[u]) + "]"
            desc = gu.description(label, self.title(u), ": " if kind == "layer" else " ")
            clauses = [f"archived: {u.roadmap.rel}", *kept, *own, "needs: none"]
            line = f"- [x] `{self.slug[u]}` — {desc} ({'; '.join(clauses)})"
        else:
            line = super().item(u)
        bad = [v for v in values if CLAUSE_BREAK.search(v)]
        group = gu.ITEM_CLAUSES.search(line)
        clauses = group.group(1).split("; ") if group else [""]
        if bad or not clauses[-1].startswith("needs: ") or not set(own) <= set(clauses):
            raise GoalError(f"{u.roadmap.rel}/README.md:{u.line}: the item's clauses would not read back"
                            + (f": {bad[0]!r} holds a parenthesis or `;`" if bad else "") + f": {line}")
        return line


def root_target(rm: Roadmap, ident: str) -> tuple[Unit, str, str] | None:
    """(unit, kind, id) that a goal root's section id names in `rm`: `Layer k` (or `Layerk`) a layer, else a
    section or, failing that, a layer of that id (`Tree.resolve`); None when the README defines neither."""
    word = ident.strip()
    tries = [("section", word)]
    if word.startswith("Layer") and word[5:].strip():
        tries.insert(0, ("layer", word[5:].strip()))
    for kind, i in tries:
        r = Tree.resolve(rm, kind, i, bare=True)
        if r is not None:
            return r[0], r[1], i
    return None


def cycle_in(start: Unit, comp: set, edges: dict) -> list[Unit]:
    """A shortest cycle through `start` along `edges` inside `comp`, `start` at both ends."""
    back, frontier = {start: None}, [start]
    while frontier:
        nxt = []
        for u in frontier:
            for v in edges[u]:
                if v is start:
                    path = [u]
                    while back[path[-1]] is not None:
                        path.append(back[path[-1]])
                    return path[::-1] + [start]
                if v in comp and v not in back:
                    back[v] = u
                    nxt.append(v)
        frontier = nxt
    return []


TITLE_WORD = re.compile(r"\w+")
TITLE_GLUE = frozenset(("a", "an", "and", "the", "of", "on", "in", "for", "to", "with", "its", "their"))
FP_FILES = ("README.md", "Suggested.lean", "metadata.toml")


def unit_titles(rm: Roadmap) -> dict[str, tuple[Unit, str]]:
    """id as in a slug (`gen_umbrella.make_slug` without the roadmap) -> (unit, title) of each structural
    unit of `rm` that its README names, the first unit of a name winning."""
    out: dict[str, tuple[Unit, str]] = {}
    for u in sorted(rm.units().values(), key=lambda u: u.line):
        key, _how, _aliases = rm.unit_name(u)
        if key is None:
            continue
        ident = gu.make_slug("X", *key)[2:]
        d = rm.readme.find_definition(key[1], key[0] == "layer")
        title = d[2] if d is not None and d[0] == u.line else rm.row(u.line)[1]
        out.setdefault(ident, (u, " ".join(title.split())))
    return out


def defined_lines(rm: Roadmap, named=frozenset()) -> dict[int, tuple]:
    """line -> its definition (`gen_umbrella.Readme.find_definition`) for every line of `rm`'s README that
    some id resolves to: the structural units' and those a citation or a goal's root can reach besides, an
    item of a numbered list (`P.n`), a labelled paragraph, a heading or label that names its id only in a
    parenthesis, a paragraph naming it before a colon. Two sets of ids are tried. Every id of the shape of
    a section's (`section_id`) that the README could define, a lettered one (`**A. First result.**`, which
    a root or `§A` names) and a lowercase label (`**a. First result.**`) as well as one with a digit,
    whether or not anything names it. And the ids in `named`, (id, whether as a layer): those of no
    section's shape by which a reference or a goal root names a unit of `rm` (`named_ids`), so that
    `**aux. Auxiliary bound.**`, which `Alpha §aux` or a root `aux` publishes, is a line here once one of
    them names it."""
    return {line: ids[0][2] for line, ids in defining_ids(rm, named).items()}


# a lowercase label of a list or a clause: a letter or a roman numeral (`**a. First result.**`, `### (ii) ...`)
LOWER_LABEL = re.compile(r"[a-z]|[ivx]{1,5}")


def section_id(word: str) -> bool:
    """Whether a word a line could define is tried as a section's id before anything names it
    (`defining_ids`): an id (`gen_umbrella.is_id`), or a lowercase label (`LOWER_LABEL`), which a goal's
    root or `§a` names and publishes as it does `A`. Any other word a heading or label starts with
    (`Checks`, `the`, `aux`) resolves to its line too, but nearly always as the line's title: it is tried
    only once a reference or a goal root names it (`named_ids`). A layer's id keeps to `is_id`."""
    return gu.is_id(word) or LOWER_LABEL.fullmatch(word) is not None


# a section sign and the id after it, as a citation writes it (`gen_umbrella.CITE_TAIL`, `extra_patterns`)
SIGNED_ID = re.compile(r"§§?\s?(" + gu.SIGNED_TOK + ")")
PACKAGE_PREFIX = gu.ROADMAP_DIR + "."     # `TauCetiRoadmap.K3Surfaces`, as `gen_umbrella.PREFIXED_NAME` reads it


def named_ids(tree: GoalTree, targets) -> dict[Roadmap, set[tuple[str, bool]]]:
    """For each roadmap of `targets`, the ids (id, whether as a layer) of no section's shape (`section_id`)
    by which the checkout names one of its units for a list to publish, which `defining_ids` does not
    try by itself: the id of each citation that resolves to a unit of it in a statement of what a unit
    needs, which is where a list follows one (`Tree.refs` in `Roadmap.statements`: on a `*Needs:*` line or
    in a `Dependencies` subsection of any README; not in prose, nor one its clause sets aside), and each id
    a goal file's root names in it (`root_target`), as far as the goal files resolve. A citation writes
    such an id only as its first id after a section sign (`Alpha §aux`, `§aux of Alpha`): a bare id, an id
    a list or range goes on with, an id of a README's own and a layer's id have a digit or are lettered
    (`gen_umbrella.read_citations`, `clause_ids`). So a README is read for its references only when it
    writes a section sign before a word of no section's shape (`SIGNED_ID`), or before one that holds a
    name's package prefix (`§aux.TauCetiRoadmap.K3Surfaces`, which the reader reads as `§aux`), and holds
    a target's name in a form a citation may write it in (`gen_umbrella.named_in_words`: `L-functions` for
    `LFunctions`)."""
    out: dict[Roadmap, set[tuple[str, bool]]] = {rm: set() for rm in targets}
    names = {rm.name.lower() for rm in out}
    for citer in sorted(tree.roadmaps.values(), key=lambda r: r.rel):
        if citer.completed:                   # its references are never followed (`GoalTree.refs`)
            continue
        text = citer.readme.text
        # the reader writes a name's package prefix as spaces (`gen_umbrella.plain_names`), which ends a word
        # glued to it (`§aux.TauCetiRoadmap.K3Surfaces` reads as `§aux`): a word holding it has no shape here
        if all(section_id(m.group(1).rstrip(".")) and PACKAGE_PREFIX not in m.group(1)
               for m in SIGNED_ID.finditer(text)):
            continue
        letters = "".join(text.lower().split()).replace("-", "")
        if not any(n in letters for n in names):
            continue
        refs = tree.refs(citer)
        clauses = [c for cs in citer.statements.values() for c in cs]
        aside = {pos for c in clauses for pos in c.aside}
        spans = []                            # the clauses' spans, merged
        for a, b in sorted((c.start, c.end) for c in clauses):
            if spans and a <= spans[-1][1]:
                spans[-1][1] = max(spans[-1][1], b)
            else:
                spans.append([a, b])
        starts = [a for a, _b in spans]
        for r in refs:
            if r.target is None or r.target.roadmap not in out or r.pos in aside or section_id(r.key[1]):
                continue
            i = bisect.bisect_right(starts, r.pos) - 1
            if i >= 0 and r.pos < spans[i][1]:
                out[r.target.roadmap].add((r.key[1], r.key[0] == "layer"))
    for path in goal_paths(tree.root):
        try:
            roots = load_goal(path)["root"]
        except GoalError:
            continue
        for root in roots:
            try:
                rm = tree.roadmap(root["roadmap"])
            except GoalError:
                continue
            for ident in (root.get("sections") or ()) if rm in out else ():
                found = root_target(rm, ident)
                if found is not None and not section_id(found[2]):
                    out[rm].add((found[2], found[1] == "layer"))
    return out


def defining_ids(rm: Roadmap, named=frozenset()) -> dict[int, list[tuple[str, bool, tuple]]]:
    """line -> (id, whether as a layer, definition) of each id that resolves to the line (`defined_lines`),
    in the order of the ids."""
    rd = rm.readme
    idx = rd.index()
    tries = {(c, False) for k in ("hplain", "hkey", "hparen", "bplain", "bkey", "bparen", "para", "lead")
             for c in idx[k] if section_id(c)}
    tries |= {(c, True) for k in ("hlayer", "blayer") for c in idx[k] if section_id(c)}
    tries |= set(named)
    # `P.n` is looked for among the numbered lines after P's label and before the next line starting `#`
    hashes = [no for no, line in enumerate(rd.lines, 1) if line.startswith("#")]

    def segment(no: int) -> int:
        i = bisect.bisect_right(hashes, no)
        return hashes[i - 1] if i else 0

    numbered = collections.defaultdict(set)
    for no, line in enumerate(rd.lines, 1):
        m = gu.NUMBERED.match(line)
        if m:
            numbered[segment(no)].add(m.group(1))
    for k in ("hplain", "hkey", "bplain", "bkey"):
        for parent, rows in idx[k].items():
            for i in rows:
                tries |= {(f"{parent}.{n}", False) for n in numbered.get(segment(rd.rows[i][0]), ())}
    out = collections.defaultdict(list)
    for ident, layer in sorted(tries):
        d = rd.find_definition(ident, layer)
        if d is not None and not layer and re.search(r"\s", ident):
            # no citation writes an id with a space (`gen_umbrella.SIGNED_TOK` and the bare forms have none):
            # only a goal's root names a line by it, as `root_target` reads it, and a root `Layer 9` is the
            # layer, not the line `### Mod-ℓ representations (Layer 9)` that names itself so
            r = root_target(rm, ident)
            d = d if r is not None and r[0].line == d[0] else None
        if d is not None:
            out[d[0]].append((ident, layer, d))
    return dict(out)


def span_at(rm: Roadmap, line: int, how: str) -> Unit:
    """The unit at `line` with the span that `how` (how an id's definition was found) gives it
    (`Roadmap.unit_at`), whatever span a citation read earlier gave the line; the roadmap's spans are left as
    they were. A line that names an id of its own has that id's span however it is reached (`1. **aux.** ...`,
    as `§1.1.1` and as `§aux`, is item 1), and an item of a numbered list that names none is the item; `unit_at`
    gives any other line that names none the span of the id read first, and this the span of the id `how` is
    for."""
    first = rm.extra.pop(line, None)
    try:
        return rm.unit_at(line, how)
    finally:
        if first is None:
            rm.extra.pop(line, None)
        else:
            rm.extra[line] = first


def line_name(rm: Roadmap, line: int, ident: str, layer: bool, d: tuple) -> tuple[str, tuple] | None:
    """(key, definition) under which a list publishes the line `line` of `rm` that the id `ident` (as a
    layer's when `layer`), defined by `d` (`Readme.find_definition`), reaches: the id as in a slug
    (`gen_umbrella.make_slug` without the roadmap) that `Roadmap.unit_name` gives the line, with the
    definition of that name, or, for a line that names no id of its own (`### (A) The bound`: a lettered
    alias is not one), `ident`'s, as `gen_umbrella.Goal.name_units` names it; None when no list can publish
    it under a key (`ℓ₁`, `αβ`, a citation `Layer A` of a lettered layer)."""
    # `unit_name` reads only the line; `unit_at` would fix the unit's span before its id says which
    key, _how, _aliases = rm.unit_name(Unit(rm, line, 8, None, "section", line, False, ""))
    if key is not None:
        own = rm.readme.find_definition(key[1], key[0] == "layer")
        if own is not None and own[0] == line:      # an ordinal name (`GS4-2`) resolves to nothing
            d = own
    elif layer and not gu.has_digit(ident):         # `Tree.lettered_ref`
        return None
    else:
        key = ("layer" if layer else "section", ident)
    slug = gu.make_slug("X", *key)
    return (slug[2:], d) if gu.valid_slug(slug) else None


def assignable_titles(rm: Roadmap, named=frozenset()) -> dict[str, dict[int, tuple[Unit, str, frozenset]]]:
    """id as in a slug -> {line: (unit, title, ids)} of each unit that a goal can publish as an item under
    that id: the structural units, and each unit that `rm` does not make structural (`defined_lines`, the
    ids `named` tried besides those of a section's shape), under the id that `line_name` gives it and with
    the span of that id's definition (`span_at`). `ids` are the ids (id, whether as a layer) that reach
    the line, its name among them for a structural unit.

    A slug drops every character outside its alphabet, so two lines of a README can be given one key:
    `**A.**` and `**Aα.**` are both `A`, the heading `### 1.1` and the line `- Bound (§1.1): ...` both
    `1.1`. A list publishes whichever of them its goal reaches (and refuses a goal that reaches two), so
    each is listed. Where a key is listed, every other id the README writes as it (`Roadmap.cited_ids`) is
    tried too, as a goal's root reads it (`root_target`) and as `find_item` reads a key for `--material`,
    so that a line that names itself by such an id (`**Aα.**`), and that a root at it publishes under the
    key, is listed whether or not a goal names it; `--material` calls a key ambiguous only between lines
    listed here."""
    structural = rm.units()
    found = defining_ids(rm, named)
    out: dict[str, dict[int, tuple[Unit, str, frozenset]]] = {}

    def add(key: str, line: int, d: tuple, ids, unit: Unit | None = None) -> None:
        lines = out.setdefault(key, {})
        if line in lines:
            u, title, had = lines[line]
            lines[line] = (u, title, had | frozenset(ids))
        else:
            lines[line] = (unit or span_at(rm, line, d[3]), " ".join(d[2].split()), frozenset(ids))

    for u in sorted(structural.values(), key=lambda u: u.line):
        key, _how, _aliases = rm.unit_name(u)
        if key is None:
            continue
        d = rm.readme.find_definition(key[1], key[0] == "layer")
        if d is None or d[0] != u.line:
            d = (u.line, "", rm.row(u.line)[1], "")
        add(gu.make_slug("X", *key)[2:], u.line, d,
            {(key[1], key[0] == "layer")} | {(i, layer) for i, layer, _d in found.get(u.line, ())}, unit=u)
    for line in sorted(found):
        if line in structural:
            continue
        for ident, layer, d in found[line]:
            name = line_name(rm, line, ident, layer, d)
            if name is not None:
                add(name[0], line, name[1], {(ident, layer)})
    tried = {(i, layer) for ids in found.values() for i, layer, _d in ids}
    for kind, ident in sorted(rm.cited_ids()):
        key, layer = gu.make_slug("X", kind, ident)[2:], kind == "layer"
        if key not in out or (ident, layer) in tried:
            continue
        r = root_target(rm, f"Layer {ident}" if layer else ident)
        if r is None or r[0].line in structural or lettered_layer(rm, r[0].line):
            continue
        line = r[0].line
        # a root alone gives a line only the name the line gives itself (`gen_umbrella.Goal.name_units` takes
        # any other from a citation), and a line that names none (`**(iii′) ...**`) no list publishes by a root
        if rm.unit_name(Unit(rm, line, 8, None, "section", line, False, ""))[0] is None:
            continue
        d = rm.readme.find_definition(r[2], r[1] == "layer") or rm.readme.find_definition(r[2], False)
        name = line_name(rm, line, r[2], r[1] == "layer", d) if d is not None and d[0] == line else None
        if name is not None and name[0] == key:
            add(key, line, name[1], {(r[2], r[1] == "layer")})
    return out


def similar_titles(a: str, b: str) -> bool:
    """Whether two titles are one title edited: at least half the words of the shorter one, lower-cased and
    without the words of `TITLE_GLUE`, are kept in order in the other. A missing title is never reassigned."""
    wa, wb = ([w for w in TITLE_WORD.findall(t.lower()) if w not in TITLE_GLUE] for t in (a, b))
    if not wa or not wb:
        return True
    kept = sum(m.size for m in difflib.SequenceMatcher(None, wa, wb, autojunk=False).get_matching_blocks())
    return 2 * kept >= min(len(wa), len(wb))


def checkout_at(root: pathlib.Path, base: str, into: pathlib.Path, lists: bool = False) -> None:
    """The READMEs, `Suggested.lean` and `metadata.toml` files of the roadmaps at commit `base`, written under
    `into` at their paths; with `lists`, also every file of `goals/` and `umbrellas/`. Reads the local
    repository only."""
    git = ["git", "-C", str(root)]
    whole = (GOAL_DIR, gu.UMBRELLA_DIR) if lists else ()
    try:
        listing = subprocess.run(git + ["ls-tree", "-r", "-z", base, "--", gu.ROADMAP_DIR, gu.COMPLETED_DIR, *whole],
                                 check=True, capture_output=True).stdout
    except subprocess.CalledProcessError as e:
        raise GoalError(f"--changed {base}: {e.stderr.decode(errors='replace').strip()}") from None
    wanted = []
    for entry in filter(None, listing.split(b"\0")):
        meta, _tab, path = entry.partition(b"\t")
        _mode, kind, sha = meta.split()
        if kind == b"blob" and (path.rsplit(b"/", 1)[-1].decode() in FP_FILES or path.split(b"/")[0].decode() in whole):
            wanted.append((sha.decode(), path.decode()))
    if not wanted:
        return
    out = subprocess.run(git + ["cat-file", "--batch"], check=True, capture_output=True,
                         input="".join(sha + "\n" for sha, _p in wanted).encode()).stdout
    at = 0
    for _sha, path in wanted:
        nl = out.index(b"\n", at)
        size = int(out[at:nl].split()[2])
        dest = into / path
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_bytes(out[nl + 1:nl + 1 + size])
        at = nl + 1 + size + 1


def fp_files(tree: GoalTree, rm: Roadmap) -> list[bytes | None]:
    """The roadmap's files that its fingerprints read (`FP_FILES`), None for one it lacks."""
    return [(tree.root / rm.rel / f).read_bytes() if (tree.root / rm.rel / f).is_file() else None
            for f in FP_FILES]


def paired_roadmaps(old: GoalTree, new: GoalTree) -> tuple[dict[Roadmap, Roadmap], list[Roadmap]]:
    """Each roadmap of `new` to the roadmap of `old` it continues, matched by its id, which an archived
    roadmap keeps, when each checkout has one roadmap of that id, or else by its path; and the roadmaps
    of `old` that nothing continues, by path."""
    old_all = sorted(list(old.roadmaps.values()) + list(old.shadowed.values()), key=lambda r: r.rel)
    new_all = sorted(list(new.roadmaps.values()) + list(new.shadowed.values()), key=lambda r: r.rel)
    old_by_id, new_by_id = (collections.defaultdict(list) for _ in range(2))
    for tree, rms, by_id in ((old, old_all, old_by_id), (new, new_all, new_by_id)):
        for rm in rms:
            by_id[tree.id_of[rm]].append(rm)
    paired = {rm: old_by_id[new.id_of[rm]][0] for rm in new_all
              if len(new_by_id[new.id_of[rm]]) == 1 and len(old_by_id[new.id_of[rm]]) == 1}
    taken = set(paired.values())
    old_by_rel = {rm.rel: rm for rm in old_all}
    for rm in new_all:
        o = old_by_rel.get(rm.rel)
        if rm not in paired and o is not None and o not in taken:
            paired[rm] = o
            taken.add(o)
    return dict(sorted(paired.items(), key=lambda kv: kv[0].rel)), [o for o in old_all if o not in taken]


def changed_sections(old: GoalTree, new: GoalTree) -> list[str]:
    """What changed in the roadmaps between two checkouts, unit by unit: ids whose fingerprint changed,
    with the parts that changed and whether the title did; the shared text that changed, which changes no
    fingerprint, with how many units inherit it; ids removed; ids whose title changed beyond
    editing (`similar_titles`), reported as reassigned. A roadmap is matched as `paired_roadmaps`
    matches it; only roadmaps whose files differ are read."""
    paired, removed = paired_roadmaps(old, new)
    out = [f"- {o.rel}: the roadmap is removed" for o in removed]
    labels = ("own text", "Lean signatures")
    for rm, o in paired.items():
        if fp_files(old, o) == fp_files(new, rm):
            continue
        rid = new.id_of[rm]
        before, after = unit_titles(o), unit_titles(rm)
        by_title = collections.defaultdict(list)
        for ident, (u, title) in after.items():
            by_title[(u.kind, title.lower())].append(ident)
        lines, layers = [], []
        opening = old.fingerprint.opening(o) != new.fingerprint.opening(rm)
        if opening:
            lines.append("  - the opening material changed: no fingerprint changes by it")
        for ident, (ou, otitle) in before.items():
            if ident not in after:
                lines.append(f"  - `{rid}.{ident}` ({o.rel}/README.md:{ou.line}): removed (was “{otitle}”)")
                continue
            nu, ntitle = after[ident]
            where = f"{rm.rel}/README.md:{nu.line}"
            if not similar_titles(otitle, ntitle):
                moved = [f"`{rid}.{i}`" for i in by_title.get((ou.kind, otitle.lower()), []) if i != ident]
                lines.append(f"  - `{rid}.{ident}` ({where}): reassigned, “{otitle}” → “{ntitle}”"
                             + (f"; that title is now {', '.join(moved)}" if moved else ""))
                continue
            if old.fingerprint.layer_text(ou) != new.fingerprint.layer_text(nu):
                layers.append(ident)
            was, now = old.fingerprint.parts(ou), new.fingerprint.parts(nu)
            if was == now:
                continue
            what = [label for label, a, b in zip(labels, was, now) if a != b]
            lines.append(f"  - `{rid}.{ident}` ({where}): fp {old.fingerprint(ou)[:FP_SHOWN]} → "
                         f"{new.fingerprint(nu)[:FP_SHOWN]}, changed: {', '.join(what)}"
                         + (f"; title “{otitle}” → “{ntitle}”" if otitle != ntitle else ""))
        if layers:
            lines.append("  - the layer introduction or Dependencies of these changed, which changes no "
                         f"fingerprint: {', '.join(f'`{rid}.{i}`' for i in layers)}")
        if lines:
            out += [f"- {rm.rel}" + (f" (was {o.rel})" if o.rel != rm.rel else "")] + lines
    return out


def stated_graph(tree: GoalTree, exclude: list[tuple[Roadmap, str]] = (),
                 exceptions: frozenset = frozenset()) -> Closure:
    """The closure of every active roadmap of the checkout: its `stated_edges` are what each unit states
    it needs, under the given exclusions."""
    active = [(rm, None) for rm in sorted(tree.roadmaps.values(), key=lambda r: r.rel) if not rm.completed]
    return Closure(tree, active, exclude, exceptions=exceptions)


def load_exceptions(root: pathlib.Path) -> frozenset:
    """The edges `goals/cycle-exceptions.toml` sets aside, as (slug, slug): each `[[edge]]` names a `unit`
    and a unit it `needs`, by item slug. A missing file sets nothing aside."""
    path = root / GOAL_DIR / EXCEPTIONS
    where = f"{GOAL_DIR}/{EXCEPTIONS}"
    if not path.is_file():
        return frozenset()
    try:
        config = tomllib.loads(path.read_text(encoding="utf-8"))
    except (UnicodeDecodeError, tomllib.TOMLDecodeError) as e:
        raise GoalError(f"{where} does not parse: {e}")
    edges = config.get("edge", [])
    if set(config) - {"edge"} or not isinstance(edges, list) or not all(
            isinstance(e, dict) and set(e) == EXCEPTION_KEYS and all(isinstance(v, str) and v for v in e.values())
            for e in edges):
        raise GoalError(f"{where}: only `[[edge]]` tables, each with a `unit` and the unit it `needs`, by slug")
    out = [(e["unit"], e["needs"]) for e in edges]
    twice = sorted({e for e in out if out.count(e) > 1})
    if twice:
        raise GoalError(f"{where}: listed twice: " + ", ".join(f"{a} needs {b}" for a, b in twice))
    return frozenset(out)


def exceptions_text(edges) -> str:
    """`goals/cycle-exceptions.toml` listing `edges`, (slug, slug), sorted."""
    out = [
        "# The dependencies set aside when the work of a goal is ordered: the stated graph less these edges",
        "# must have no cycle among the items of any goal, and the same edge is set aside in every goal that",
        "# contains it. An edge set aside stays a stated dependency: it never removes a section from a goal.",
        "# Reviewed by hand; `gen_goals.py` fails on a cycle these do not break and on an edge a goal does not",
        "# state.",
    ]
    for a, b in sorted(edges):
        out += ["", "[[edge]]", f"unit = {gu.toml_string(a)}", f"needs = {gu.toml_string(b)}"]
    return "\n".join(out) + "\n"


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


def shown_state(saved: tuple[str, list[str]]) -> tuple[str, list[str]]:
    """(mark, clauses) recorded for an item, less in format 2 its mark and the clauses that save completion."""
    return saved if LIST_FORMAT == 1 else (" ", [c for c in saved[1] if clause_key(c) not in SAVED_CLAUSES])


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
    if not isinstance(config.get("assignable", False), bool):
        raise GoalError(f"{where}: `assignable` must be `true` or `false`")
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

    def __init__(self, tree: GoalTree, path: pathlib.Path, exceptions: frozenset = frozenset()):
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
            self.recorded = read_state(self.items_path)
            # the items whose `[x]` this generator wrote for an archived roadmap
            self.archival = {slug for slug, (mark, kept) in gu.read_state(self.items_path).items()
                             if mark == "x" and "archived" in map(clause_key, kept)}
            state = {slug: shown_state(saved) for slug, saved in self.recorded.items()}
            self.closure = Closure(tree, roots, exclude, path, state, exceptions)
            live = set(self.closure.slug.values())
            # from the file as read, so that a record `shown_state` leaves out is named too
            self.vanished = [(slug, mark, kept) for slug, (mark, kept) in self.recorded.items()
                             if slug not in live and (mark != " " or kept)]
        except GoalError as e:
            raise GoalError(f"{where}: {e}") from None
        self.refused: list[str] = []      # what keeps the goal from being a work list (`main`)

    @property
    def assignable(self) -> bool:
        """Whether the items file is a work list: the goal file asks for it and nothing refuses it."""
        return self.config.get("assignable", False) and not self.refused

    def text(self) -> str:
        return items_text(self.closure, self.stem, self.config, self.assignable)


def unsaved(g: GoalFile) -> list[str]:
    """What the goal's items file records of an item that `LIST_FORMAT` does not show, one line per item. The
    `[x]` the generator wrote for an archived item is no such record; a mark recorded before the item was
    archived is one, though the item is now `[x]`."""
    out = []
    for u in g.closure.units:
        slug = g.closure.slug[u]
        mark, kept = saved = g.recorded.get(slug, (" ", []))
        shown_mark, shown = shown_state(saved)
        clauses = [c for c in kept if c not in shown]
        own = u.roadmap.completed and slug in g.archival
        if mark != shown_mark and not own or clauses:
            out.append(f"{GOAL_DIR}/{g.items_path.name}: {slug} [{mark}]"
                       + (f" ({'; '.join(clauses)})" if clauses else "")
                       + f" is saved state, which list format {LIST_FORMAT} does not have; it is dropped")
    return out


def items_text(closure: Closure, name: str, config: dict, assignable: bool = False) -> str:
    """The items file of a goal: a header, then the units by area, each in the item format of a target list.
    An `assignable` list carries the target-list marker, so a worker takes work from it; it is checked
    against the worker's format first (`worker_problems`)."""
    tree = closure.tree
    roots = []
    for rm, sections in closure.roots:
        ident = tree.id_of[rm]
        roots.append(f"{ident} ({'all of it' if sections is None else ', '.join(sections)})"
                     + (f", archived in {rm.rel}" if rm.completed else ""))
    paragraphs = [
        f"Goal: {gu.unmarked(config['description'])}",
        f"Roots: {'; '.join(roots)}."
        + (" Outside the goal unless it needs them: " + "; ".join(
            f"{tree.id_of[rm]} Layer {i}" for rm in sorted(closure.excluded_spans, key=lambda r: r.rel)
            for _n, _e, i, _t in closure.excluded_spans[rm]) + "." if closure.excluded_spans else ""),
        f"This list is a work list: `tauceti work --goal {name}` takes its open items whose needs are done. "
        "An item of a roadmap under Completed/ is listed under its own heading, which a worker skips."
        if assignable else
        "This list is not yet a work list: it carries no target-list marker, so a worker refuses it. It "
        "publishes what the goal contains and in what order its items depend on each other.",
        "Each item is a section of a roadmap that the roots need, directly or through other items, or a layer "
        "that has no sections; a need of a layer that has sections is a need of each of its sections. "
        "A layer that states needs in its own text, outside its sections, is also an item, for that text. "
        "`needs:` names what its *Needs:* or *Prerequisites:* lines name or, for a section that has none, what "
        "the sentences about it in the Dependencies subsection of its layer name (a sentence that names none "
        "of the layer's sections is about every one); for a layer without sections, also what its own "
        "Dependencies subsection names. `serves:` names the root roadmaps whose units need the item directly. Its slug is "
        "the roadmap's id and the id its heading starts with. An item of a roadmap under Completed/ is done "
        "by archival and needs nothing; an item that cites it is in the goal with it, and its `needs:` leaves "
        "it out, since it is satisfied. Items are grouped by area, the areas of the roots last.",
        "An item marked `[~]` with a `held:` clause waits until its README says what it needs: its *Needs:* "
        "line offers a choice of route (`A or B`, none of which is a need until the README chooses), a "
        "sentence of its layer's Dependencies subsection names the layer's sections in more than one place, or "
        "a reference read as one of its needs resolves to nothing."
        + (" A recorded `[x]` outranks a hold." if LIST_FORMAT == 1 else ""),
        "`fp:` is the start of the item's fingerprint under the rule the `fingerprint-rule` line names: a "
        "SHA-256 of the item's own text and the signatures of the `Suggested.lean` declarations its text names. "
        "It changes when what the item asks for may have changed, and not when another section is edited. "
        "`ctx:` is the digest of what the item inherits, `opening/layer`: its roadmap's opening material, and its "
        "layer's introduction and Dependencies subsection.",
        f"This file is generated by `{SCRIPT}` from `{GOAL_DIR}/{name}.toml` and the roadmaps' READMEs. "
        + ("Everything is regenerated except an item's mark and the clauses the generator does not write, which "
           "are kept by slug and shared with every other list that has the item, umbrellas' target lists "
           "included." if LIST_FORMAT == 1 else
           "No completion is saved in it: an `[x]` is an item of a roadmap under Completed/, a `[~]` a held one, "
           "and whether any other item is done is computed from the evidence recorded for its fingerprint. The "
           "clauses the generator does not write are kept by slug.")
        + f" A line starting with `>` records a dependency that `{GOAL_DIR}/{EXCEPTIONS}` sets "
        f"aside to order the work; the item it names stays in the goal. `{GOAL_DIR}/{DIAGNOSTICS}` lists "
        "what the reader could not settle.",
    ]
    out = [f"# {name}: items", FP_RULE_LINE]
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
    return gu.list_text(out, LIST_MARKERS[LIST_FORMAT] if assignable else None)


def located(tree: GoalTree, where: str) -> str:
    """`Name:line` of a reference as the README's path and line."""
    name, line = where.rsplit(":", 1)
    return f"{tree.roadmaps[name].rel}/README.md:{line}"


def diagnostics_text(tree: GoalTree, goals: list[GoalFile]) -> str:
    """`goals/DIAGNOSTICS.md`: for the items of the goals, what the reader held, what does not resolve,
    the dependencies set aside and the cycles nothing sets aside, each with the goals it concerns."""
    held, unresolved, aside, cycles = {}, {}, {}, []
    for g in goals:
        c = g.closure
        for u in c.units:
            if c.holds.get(u):
                held.setdefault((c.file_order(u), c.slug[u]), (u, ", ".join(c.holds[u]), []))[2].append(g.stem)
        for r in c.unresolved:
            key = (r.where.rsplit(":", 1)[0], int(r.where.rsplit(":", 1)[1]), r.what)
            unresolved.setdefault(key, (r, []))[1].append(g.stem)
        for u, v in c.dropped:
            aside.setdefault((c.slug[u], c.slug[v]), (c.edge_where[(u, v)], []))[1].append(g.stem)
        cycles += [(g.stem, " -> ".join(c.slug[u] for u in cyc)) for cyc in c.uncovered]
    out = ["# Goals: dependency diagnostics", ""]
    out += textwrap.wrap(
        f"Generated by `{SCRIPT}` for the items of the goals in this directory: what the reader of the "
        "roadmaps' READMEs could not settle, so that a README can be made to say it. The stated graph of every "
        f"roadmap, with the place of each dependency, is `{SCRIPT} --graph FILE`.", gu.WRAP,
        break_long_words=False, break_on_hyphens=False)

    def section(title, intro, lines):
        nonlocal out
        out += ["", f"## {title}", ""] + textwrap.wrap(intro, gu.WRAP, break_long_words=False,
                                                       break_on_hyphens=False) + [""]
        out += lines or ["None."]

    section("Held items", "Marked `[~]` with a `held:` clause in the items files until the README says what "
            "the item needs.",
            [f"- `{slug}` ({u.roadmap.rel}/README.md:{u.line}): {reason}. Goals: {', '.join(gs)}."
             for (_o, slug), (u, reason, gs) in sorted(held.items())])
    section("References that do not resolve", "On a *Needs:* or *Prerequisites:* line or in a Dependencies "
            "subsection read for an item: the id names no unit of that roadmap, so the item is held until the "
            "README is corrected.",
            [f"- {located(tree, r.where)}: {r.what.replace(' (*Needs:*)', '').replace(' (Dependencies)', '')}: "
             f"{tree.why(r)}. Goals: {', '.join(gs)}."
             for _k, (r, gs) in sorted(unresolved.items())])
    section("Dependencies set aside", f"Listed in `{GOAL_DIR}/{EXCEPTIONS}`: stated, and set aside only to "
            "order the work.",
            [f"- `{a}` needs `{b}` ({', '.join(located(tree, w) for w in where)}). Goals: {', '.join(gs)}."
             for (a, b), (where, gs) in sorted(aside.items())])
    section("Cycles nothing sets aside", f"Each fails the check until `{GOAL_DIR}/{EXCEPTIONS}` sets one of "
            "its edges aside or a README changes.",
            [f"- {stem}: {cyc}" for stem, cyc in sorted(cycles)])
    return "\n".join(out) + "\n"


def graph_json(tree: GoalTree, graph: Closure) -> dict:
    """The stated graph of the checkout as JSON: units, stated edges with their places, holds, the edges set
    aside and a cycle through each strongly connected component that remains."""
    slug = graph.slug
    return {
        "units": [{"slug": slug[u], "roadmap": tree.id_of[u.roadmap], "file": f"{u.roadmap.rel}/README.md",
                   "line": u.line, "kind": u.kind, "title": graph.title(u), "fp": tree.fingerprint(u),
                   "ctx": tree.fingerprint.context(u)}
                  for u in sorted(graph.units, key=graph.file_order)],
        "edges": [{"unit": slug[u], "needs": slug[v], "rank": graph.edge_rank[(u, v)],
                   "at": [located(tree, w) for w in graph.edge_where[(u, v)]]}
                  for u in sorted(graph.units, key=graph.file_order)
                  for v in sorted(graph.stated_edges[u], key=graph.file_order)],
        "holds": [{"slug": slug[u], "reasons": graph.holds[u]}
                  for u in sorted(graph.units, key=graph.file_order) if graph.holds.get(u)],
        "set_aside": [{"unit": slug[u], "needs": slug[v]} for u, v in graph.dropped],
        "cycles": [[slug[u] for u in cyc] for cyc in graph.uncovered],
        "unresolved": [{"at": located(tree, r.where), "ref": r.what, "why": tree.why(r)} for r in graph.unresolved],
    }


MATERIAL_SCHEMA = "tauceti-section-material/v1"


def goal_roots(tree: GoalTree, rm: Roadmap) -> list[str]:
    """The ids that the goal files of the checkout name as roots of `rm` (a `[[root]]`'s `sections`), in
    file order; a goal file that does not load, or a root whose roadmap does not resolve, names none."""
    out = []
    for path in goal_paths(tree.root):
        try:
            config = load_goal(path)
        except GoalError:
            continue
        for r in config["root"]:
            try:
                if r.get("sections") and tree.roadmap(r["roadmap"]) is rm:
                    out += r["sections"]
            except GoalError:
                continue
    return out


def find_item(tree: GoalTree, key: str) -> tuple[Closure, Unit]:
    """The closure in which the item whose slug is `key` is named, and its unit. Each unit that a list may
    give the key is looked for, and a key that names none, or two, is a `GoalError`: the unit the stated
    graph names (as a goal rooted at whole roadmaps, or citing the unit, lists it); for an archived roadmap,
    the unit that roadmap's closure names (as a goal rooted at it lists it); and the unit that a goal's root
    names (`Closure.section`) when its own slug as a root is `key`, since an item of a numbered list or a
    bold label that no section cites is in neither graph. When a graph names the key, those roots are the
    ones the goal files name: an id of the README that is only written as the key publishes nothing until
    a goal names it. When none does, they are those and every id written as the key, since only a root can
    then give a unit the key and a slug need not be the id it was made from (`**Aα.**` is `A`), nor the
    id the goal names (a root `Equifiers` publishes `- **Equifiers (Layer 1).**` as `Layer1`)."""
    rid, _dot, rest = key.partition(".")
    rms = [rm for rm, i in tree.id_of.items() if i == rid]
    if len(rms) != 1 or not rest:
        raise GoalError(f"{key}: " + (f"no roadmap has the id {rid!r}" if not rms else
                                      f"the id {rid!r} names {' and '.join(rm.rel for rm in rms)}"
                                      if rest else "a key is the roadmap's id and the item's id, `Area.1.1`"))
    rm = rms[0]
    # The ids written as the key: its own, and every id of the README that is (`gen_umbrella.make_slug`
    # writes `A1:foo` as `A1-foo` and `Aα1` as `A1`).
    written = [("section", rest)] + sorted((kind, i) for kind, i in rm.cited_ids()
                                           if gu.make_slug(rid, kind, i) == key)
    named: dict[int, tuple[Closure, Unit]] = {}     # by line, each unit a list may give the key
    seen = []

    def search(make) -> None:
        try:
            graph = make()
        except GoalError as e:
            twice = f"two items would be named {key}: "
            raise GoalError(f"{key} is ambiguous: it names {str(e)[len(twice):]}" if str(e).startswith(twice)
                            else f"{key}: {e}") from None
        seen.append(graph)
        for u, s in graph.slug.items():
            if s == key:
                named.setdefault(u.line, (graph, u))

    if rm.completed:
        search(lambda: Closure(tree, [(rm, None)]))
    # The stated graph names every unit of an active roadmap's structure; of an archived one, what a citation
    # names. An archived roadmap's own closure has all of its structure, so the stated graph can add a unit
    # under the key only if an id written as the key names a unit outside it (a citation of `**Aα1.**`
    # beside `### A1`); it is read only then, as it takes most of the time.
    if not rm.completed or not named or any(
            r is not None and not r[0].structural
            for kind, i in written for r in (tree.resolve(rm, kind, i), tree.resolve(rm, kind, i, bare=True))):
        search(lambda: stated_graph(tree))
    # A root counts only for itself, under its own slug: an alias names it by another key, and a layer that has
    # sections stands for them. A unit of the roadmap's structure has the slug a graph gives it, so only a root
    # outside it can give the key to another unit.
    roots = goal_roots(tree, rm) + ([] if named else [f"Layer {i}" if kind == "layer" else i for kind, i in written])
    for ident in dict.fromkeys(roots):
        try:
            u = seen[0].section(rm, ident)
            # a root alone names a line only by the name the line gives itself (`gen_umbrella.Goal.name_units`):
            # one that names none (`**(iii′) ...**`) is no root's item, and only a citation names it
            if u.structural or u.line in named or rm.unit_name(u)[0] is None:
                continue
            rooted = Closure(tree, [(rm, [ident])])
        except GoalError:
            continue
        for u in rooted.root_units:
            if rooted.slug[u] == key:
                named.setdefault(u.line, (rooted, u))
    if len(named) > 1:
        raise GoalError(f"{key} is ambiguous: it names "
                        + " and ".join(f"{rm.rel}/README.md:{line}" for line in sorted(named)))
    if named:
        return next(iter(named.values()))
    alias = sorted({s for g in seen for u, s in g.slug.items()
                    if u.roadmap is rm and any(gu.make_slug(rid, "section", a) == key for a in g.aliases[u])})
    if alias:
        raise GoalError(f"{key} is not an item's key: it is an alias of {' and '.join(alias)}")
    layer = rest[len("Layer"):] if rest.startswith("Layer") and rest[len("Layer"):] else None
    found = tree.resolve(rm, "layer", layer) if layer else tree.resolve(rm, "section", rest, bare=True)
    if found is not None or (layer and layer_span(rm, layer)):
        line = found[0].line if found else layer_span(rm, layer)[0]
        raise GoalError(f"{key}: {rm.rel}/README.md:{line} is not an item the generator publishes")
    raise GoalError(f"{key}: {rm.rel}/README.md defines no section or layer {rest!r}")


def fingerprint_material(fps: Fingerprints, u: Unit) -> dict:
    """The part of `section_material` that `fps` alone gives: the unit's fingerprint, the text it hashes,
    the label and SHA-256 of each piece hashed (`Fingerprints.labelled`), and the text it inherits with the
    digest of it (`Fingerprints.context`)."""
    sigs = fps.lean(u.roadmap)[0]
    intro, deps = fps.layer_parts(u)
    fp = fps(u)
    return {
        "fp": fp,
        "fp_shown": fp[:FP_SHOWN],
        "fp_rule": fps.rule,
        "context_shown": fps.context(u),
        "text": fps.own_text(u),
        "context": {"opening": fps.opening(u.roadmap), "layer_introduction": intro,
                    "dependencies": "\n\n".join(deps)},
        "lean": [{"name": f, "signature": sigs[f]} for f in fps.signatures(u)],
        "parts": [{"label": label, "sha256": hashlib.sha256(piece.encode("utf-8")).hexdigest()}
                  for label, piece in fps.labelled(u)],
    }


def section_material(tree: GoalTree, graph: Closure, u: Unit, commit: str | None) -> dict:
    """What one item asks for, as `--material` prints it: its key and place, the commit read, what its
    fingerprint hashes and what it inherits (`fingerprint_material`), its stated needs and why the reader holds it."""
    rm = u.roadmap
    fp = fingerprint_material(tree.fingerprint, u)
    return {
        "schema": MATERIAL_SCHEMA,
        "key": graph.slug[u],
        "section": {"focus": graph.area_of(u), "id": graph.slug[u]},
        "roadmap": {"id": tree.id_of[rm], "path": rm.rel, "archived": rm.completed},
        "roadmap_commit": commit,
        **{k: fp[k] for k in ("fp", "fp_shown", "fp_rule", "context_shown")},
        "title": graph.title(u),
        "line": u.line,
        **{k: fp[k] for k in ("text", "context")},
        "needs": [graph.slug[v] for v in graph.stated_edges[u]],
        "held": list(graph.holds.get(u, ())),
        **{k: fp[k] for k in ("lean", "parts")},
        "pins_exhaustive": False,
    }


def read_files_differ(root: pathlib.Path) -> bool:
    """Whether a file `GoalTree` reads, a `FP_FILES` name under the roadmap and archive directories, is
    staged, modified, untracked or ignored in the working tree of `root`, so that `HEAD` does not hold
    what it reads."""
    specs = [f":(glob){top}/**/{name}" for top in (gu.ROADMAP_DIR, gu.COMPLETED_DIR) for name in FP_FILES]
    got = subprocess.run(["git", "-C", str(root), "status", "--porcelain=v1", "-z", "--untracked-files=all",
                          "--ignored=matching", "--", *specs], check=True, capture_output=True)
    return bool(got.stdout)


def commit_id(root: pathlib.Path, rev: str) -> str | None:
    """The full id of the commit `rev` of the repository at `root`, None when it has none."""
    got = subprocess.run(["git", "-C", str(root), "rev-parse", "--verify", "--quiet", f"{rev}^{{commit}}"],
                         capture_output=True, text=True)
    return got.stdout.strip() if got.returncode == 0 else None


def material(key: str, at: str | None, worktree: bool = False) -> int:
    """`--material KEY [--at REV | --worktree]`: the item's material (`section_material`) as JSON on
    standard output, read from the commit REV of the local repository (`HEAD` by default), its goal files
    included (`find_item`), or, with `worktree`, from the working tree, naming `HEAD` only if no roadmap
    file it reads differs from it (a goal file can only refuse a key); exit 1 with one line on an unknown
    or ambiguous key, one that names no item, or a commit the repository lacks."""
    try:
        if worktree:
            tree = GoalTree(ROOT)
            graph, u = find_item(tree, key)
            head = commit_id(ROOT, "HEAD")
            data = section_material(tree, graph, u, head if head and not read_files_differ(ROOT) else None)
        else:
            commit = commit_id(ROOT, at or "HEAD")
            if commit is None:
                raise GoalError(f"--at {at}: not a commit of this repository" if at else
                                "HEAD is not a commit of this repository; --worktree reads the working tree")
            with tempfile.TemporaryDirectory() as tmp:
                checkout_at(ROOT, commit, pathlib.Path(tmp), lists=True)
                tree = GoalTree(pathlib.Path(tmp), strict=False)
                graph, u = find_item(tree, key)
                data = section_material(tree, graph, u, commit)
    except GoalError as e:
        print(f"error: {e}", file=sys.stderr)
        return 1
    print(json.dumps(data, ensure_ascii=False, indent=1))
    return 0


def goal_paths(root: pathlib.Path) -> list[pathlib.Path]:
    return sorted(p for p in (root / GOAL_DIR).glob("*.toml") if p.name != EXCEPTIONS)


def exception_problems(goals: list[GoalFile], exceptions: frozenset,
                       concerns: dict[str, list[str]] | None = None) -> list[str]:
    """Each exception whose unit is an item of a goal that does not state the dependency, named once; each
    goal for which it is so gets the problem in `concerns`, by goal name."""
    out = []
    for a, b in sorted(exceptions):
        named = False
        for g in goals:
            c = g.closure
            by_slug = {s: u for u, s in c.slug.items()}
            if a in by_slug and (b not in by_slug or by_slug[b] not in c.stated_edges[by_slug[a]]):
                problem = (f"{GOAL_DIR}/{EXCEPTIONS}: `{a}` needs `{b}` is not a stated dependency of the goal "
                           f"{g.stem}; remove the edge")
                if concerns is not None:
                    concerns.setdefault(g.stem, []).append(problem)
                if not named:
                    out.append(problem)
                    named = True
    return out


def clause_key(clause: str) -> str:
    return clause.partition(":")[0].strip().lower()


def shared_state(lists: list[tuple[str, gu.Goal, object]], concerns: dict[str, list[str]] | None = None) -> list[str]:
    """One state and one key per section across every published list: `lists` holds (file, its goal, the
    area heading of a unit). A worker key, an item's area heading and slug, must name one section in all
    of them. What a list records for a section (a mark other than `[ ]`, a clause the generator does not
    write) is projected into every list that contains it, into each goal's `state`, a list keeping what it
    records itself; two lists that record different marks (`[x]`, `[~]`) or different values of one
    clause (`partial: #17`, `Partial: #18`) for a section conflict, and nothing is projected for it. A
    clause is its key, in any case, and its value up to spacing; the first spelling read is projected. A
    section must also have one key in all of them. The problems, keys and conflicts, are returned;
    `concerns` gets each under every list it concerns: the lists a key names a section in, the lists that
    give a section different keys, every list that contains a section with conflicting records."""
    keys: dict[tuple[str, str], dict] = collections.defaultdict(dict)
    keyed: dict[tuple[str, int], dict] = collections.defaultdict(dict)
    recorded: dict[tuple[str, int], list] = collections.defaultdict(list)
    holders: dict[tuple[str, int], list] = collections.defaultdict(list)
    concerns = {} if concerns is None else concerns
    for rel, g, area in lists:
        for u in g.units:
            section, slug = (u.roadmap.rel, u.line), g.slug[u]
            holders[section].append(rel)
            keys[(area(u), slug)].setdefault(section, []).append(rel)
            keyed[section].setdefault((area(u), slug), []).append(rel)
            mark, kept = g.state.get(slug, (" ", []))
            if mark != " " or kept:
                recorded[section].append((rel, mark, kept))
    problems = []
    for (area, slug), sections in sorted(keys.items()):
        if len(sections) > 1:
            problems.append(f"the worker key `{slug}` under `## {area}` names "
                            + " and ".join(f"{rel}/README.md:{line} (in {', '.join(files)})"
                                           for (rel, line), files in sorted(sections.items()))
                            + "; a key must name one section in every list")
            for f in dict.fromkeys(f for files in sections.values() for f in files):
                concerns.setdefault(f, []).append(problems[-1])
    for (rel, line), named in sorted(keyed.items()):
        if len(named) > 1:
            problems.append(f"the worker keys of {rel}/README.md:{line} differ: "
                            + " and ".join(f"`{slug}` under `## {area}` (in {', '.join(files)})"
                                           for (area, slug), files in sorted(named.items()))
                            + "; a section must have one key in every list")
            for f in dict.fromkeys(f for files in named.values() for f in files):
                concerns.setdefault(f, []).append(problems[-1])
    union = {}
    for section, recs in sorted(recorded.items()):
        marks = {m.lower() for _f, m, _k in recs if m != " "}
        values, clauses = collections.defaultdict(set), []
        for _f, _m, kept in recs:
            for c in kept:
                values[clause_key(c)].add(" ".join(c.partition(":")[2].split()))
                if clause_key(c) not in {clause_key(x) for x in clauses}:
                    clauses.append(c)
        if len(marks) > 1 or any(len(v) > 1 for v in values.values()):
            problems.append(f"{section[0]}/README.md:{section[1]}: the lists record different state for it: "
                            + ", ".join(f"{f} [{m}]" + (" " + "; ".join(k) if k else "") for f, m, k in recs))
            for f in dict.fromkeys(holders[section]):
                concerns.setdefault(f, []).append(problems[-1])
            continue
        union[section] = (marks.pop() if marks else " ", clauses)
    for _rel, g, _area in lists:
        for u in g.units:
            if (u.roadmap.rel, u.line) in union:
                mark, clauses = union[(u.roadmap.rel, u.line)]
                own_mark, own = g.state.get(g.slug[u], (" ", []))
                mine = {clause_key(c) for c in own}
                g.state[g.slug[u]] = (own_mark if own_mark != " " else mark,
                                      own + [c for c in clauses if clause_key(c) not in mine])
    return problems


def withdraw_marker(path: pathlib.Path, why: str, problems: list[str],
                    withdrawn: list[tuple[pathlib.Path, str]]) -> None:
    """The items file of the goal file `path`, if a worker finds a target-list marker in it, less its marker
    line and any other (`gen_umbrella.unmarked`), in `withdrawn`, and the refusal, `why` the goal is refused, in
    `problems`."""
    items = path.with_name(path.stem + ITEMS_SUFFIX)
    old = items.read_text(encoding="utf-8") if items.is_file() else ""
    if gu.READ_MARKER.search(old):
        problems.append(f"{GOAL_DIR}/{path.name}: `assignable = true` is refused while {why}; "
                        f"{GOAL_DIR}/{items.name} loses its target-list marker")
        withdrawn.append((items, gu.unmarked("".join(line for line in old.splitlines(keepends=True)
                                                     if not gu.READ_MARKER.fullmatch(line.strip())))))


def assess(root: pathlib.Path, tree: GoalTree, exceptions: frozenset, extra: pathlib.Path | None = None):
    """The goals of the checkout at `root` (and the goal file `extra`, kept anywhere), read and checked
    against each other and the umbrellas, as (goals, problems, withdrawn, own_targets, unwritten): the goals
    that resolve and whose items file can be written, what the check reports besides a stale generated file,
    the items files of the other goals less their target-list marker, each umbrella with its target list as
    its own generator writes it, and whether a goal that resolves has an items file that cannot be written."""
    problems: list[str] = []
    goals: list[GoalFile] = []
    withdrawn: list[tuple[pathlib.Path, str]] = []
    paths = goal_paths(root)
    for path in paths + ([extra] if extra and extra not in paths else []):
        try:
            goals.append(GoalFile(tree, path, exceptions))
        except GoalError as e:
            problems.append(str(e))
            withdraw_marker(path, "the goal does not resolve", problems, withdrawn)
    for g in goals:
        problems += g.closure.unread
        problems += [f"{GOAL_DIR}/{g.path.name}: a cycle among its items that {GOAL_DIR}/{EXCEPTIONS} does not "
                     f"break: {' -> '.join(g.closure.slug[u] for u in cyc)}; set one of its edges aside there"
                     for cyc in g.closure.uncovered]
    stale: dict[str, list[str]] = {}
    problems += exception_problems(goals, exceptions, stale)
    umbrellas = []
    for path in sorted((root / gu.UMBRELLA_DIR).glob("*.toml")):
        try:
            config = gu.load_config(path)
            if config is not None:
                umbrellas.append(gu.Goal(tree, path, config))
        except SystemExit as e:
            problems.append(str(e))
    own_targets = [(g, g.targets_text()) for g in umbrellas]
    lists = [(f"{gu.UMBRELLA_DIR}/{g.targets_name}", g, lambda u: u.roadmap.area) for g in umbrellas]
    lists += [(f"{GOAL_DIR}/{g.items_path.name}", g.closure, g.closure.area_of) for g in goals]
    by_file: dict[str, list[str]] = {}
    problems += shared_state(lists, by_file)
    for g in goals:
        shared = by_file.get(f"{GOAL_DIR}/{g.items_path.name}", [])
        g.refused = [why for why, found in (
            ("a cycle nothing sets aside", g.closure.uncovered),
            (f"an edge of {GOAL_DIR}/{EXCEPTIONS} it does not state", stale.get(g.stem)),
            ("a worker key that names two sections", [p for p in shared if p.startswith("the worker key `")]),
            ("a section under two worker keys", [p for p in shared if p.startswith("the worker keys of")]),
            ("conflicting recorded state", [p for p in shared if not p.startswith("the worker key")]),
            ("an exclusion the reader does not read", g.closure.unread)) if found]
        if g.config.get("assignable") and g.refused:
            problems.append(f"{GOAL_DIR}/{g.path.name}: `assignable = true` is refused while the goal has "
                            + ", ".join(g.refused) + "; its items file carries no target-list marker until then")
    unwritten = False
    for g in list(goals):
        try:
            g.text()
        except GoalError as e:
            problems.append(f"{GOAL_DIR}/{g.path.name}: {e}")
            withdraw_marker(g.path, "its items file cannot be written", problems, withdrawn)
            goals.remove(g)
            unwritten = True
    return goals, problems, withdrawn, own_targets, unwritten


# the exit status of the check and `--fix` when every generated file is as the READMEs give it and the
# goals have problems: a goal with one carries no target-list marker, so nothing is assigned from it
PROBLEMS_ONLY = 3

LINE_NO = re.compile(r"(README\.md):\d+")


UNRESOLVED = "unresolved reference "


def unresolved_holds(goals: list[GoalFile]) -> set[tuple[str, str, str, str]]:
    """(goal, item, reason, its README's directory) of each item a reference that resolves to nothing holds."""
    return {(g.stem, g.closure.slug[u], r, u.roadmap.rel) for g in goals for u, rs in g.closure.holds.items()
            for r in rs if r.startswith(UNRESOLVED)}


def unresolved_holds_in(tree: GoalTree, rel: str) -> dict[str, set[str]]:
    """Item slug -> the reasons a reference resolving to nothing holds it, for each unit of the README at
    `rel`, read as a goal of the whole roadmap reads it."""
    rm = tree.by_rel.get(rel)
    if rm is None or rm.completed:
        return {}
    try:
        c = Closure(tree, [(rm, None)])
    except GoalError:
        return {}
    return {c.slug[u]: {r for r in rs if r.startswith(UNRESOLVED)} for u, rs in c.holds.items() if u.roadmap is rm}


def validate(base: str | None) -> int:
    """`--validate [BASE]`: whether the goals are valid at this checkout, whatever the generated files say.
    Every problem the check reports, a stale generated file aside, is listed; with BASE, a commit of the
    local repository, only a problem the goals do not have at BASE, or an item that a reference resolving to
    nothing holds, where that section at BASE is not held for the same reference (`unresolved_holds_in`),
    fails it: the reference written elsewhere in its README at BASE, in prose or for another section, does
    not count. A citation of a roadmap BASE has and this checkout does not is read, and resolves to nothing.
    A place's line number is not compared, so an edit that moves a problem down its README does
    not make it new; an item a new goal brings in, held for a reference its section at BASE already could
    not resolve, is not newly held."""
    def assessment(root: pathlib.Path, strict: bool, gone=()) -> tuple[list[str], set, GoalTree | None]:
        try:
            tree = GoalTree(root, strict, gone)
            goals, problems, _w, _o, _u = assess(root, tree, load_exceptions(root))
        except GoalError as e:
            return [str(e)], set(), None
        return problems, unresolved_holds(goals), tree

    before, newly_held = set(), []
    if base is None:
        problems, held, _tree = assessment(ROOT, True)
    else:
        try:
            with tempfile.TemporaryDirectory() as tmp:
                checkout_at(ROOT, base, pathlib.Path(tmp), lists=True)
                was, _held, old = assessment(pathlib.Path(tmp), False)
                # a roadmap BASE has and this checkout lacks is still read where it is cited, unresolved
                problems, held, _tree = assessment(ROOT, True, old.names if old else ())
                known = {rel: unresolved_holds_in(old, rel) if old else {} for rel in {h[3] for h in held}}
        except GoalError as e:
            print(f"error: {e}", file=sys.stderr)
            return 1
        before = {LINE_NO.sub(r"\1", p) for p in was}
        newly_held = sorted(h[:3] for h in held if h[2] not in known[h[3]].get(h[1], ()))
    new = [p for p in problems if LINE_NO.sub(r"\1", p) not in before]
    against = f" (new: not so at {base})" if base is not None else ""
    if problems:
        print(f"What the goals check finds{against}:")
    for p in problems:
        print(f"  - {'new: ' if base is not None and p in new else ''}{p}")
    if not problems and not newly_held:
        print("The goals are valid" + (f", and no item is newly held against {base}" if base is not None else "") + ".")
    if newly_held:
        print(f"\nItems that a reference resolving to nothing holds, not held so at {base}:")
        for stem, slug, reason in newly_held:
            print(f"  - {stem}: `{slug}`: {reason}")
    return 1 if (new if base is not None else problems) or newly_held else 0


def main(argv: list[str]) -> int:
    graph_file = extra = None
    if argv[:1] == ["--material"] and (len(argv) == 2 or len(argv) == 4 and argv[2] == "--at"
                                       or len(argv) == 3 and argv[2] == "--worktree"):
        return material(argv[1], argv[3] if len(argv) == 4 else None, argv[2:] == ["--worktree"])
    if argv[:1] in (["--graph"], ["--changed"], ["--validate"]) and len(argv) == 2:
        mode, graph_file = argv
    elif argv == ["--validate"]:
        mode = argv[0]
    elif argv[:1] == ["--items"] and len(argv) == 2:
        mode, extra = argv[0], pathlib.Path(argv[1]).resolve()
    elif len(argv) > 1 or (argv and argv[0] not in ("--fix", "--stats")):
        print(f"usage: python3 {SCRIPT} [--fix | --stats | --graph FILE | --changed BASE | --validate [BASE] | "
              "--items FILE | --material KEY [--at REV | --worktree]]", file=sys.stderr)
        return 2
    else:
        mode = argv[0] if argv else "check"
    if mode == "--changed":
        try:
            with tempfile.TemporaryDirectory() as tmp:
                checkout_at(ROOT, graph_file, pathlib.Path(tmp))
                found = changed_sections(GoalTree(pathlib.Path(tmp), strict=False), GoalTree(ROOT, strict=False))
        except GoalError as e:
            print(f"error: {e}", file=sys.stderr)
            return 1
        print(f"Sections changed since {graph_file}" + (":\n" if found else ": none."))
        for line in found:
            print(line)
        return 0
    if mode == "--validate":
        return validate(graph_file)
    try:
        tree = GoalTree(ROOT)
        exceptions = load_exceptions(ROOT)
    except GoalError as e:
        print(f"error: {e}", file=sys.stderr)
        return 1
    if mode == "--graph":
        graph_file = pathlib.Path(graph_file)
        graph = stated_graph(tree, exceptions=exceptions)
        data = graph_json(tree, graph)
        graph_file.write_text(json.dumps(data, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
        held = collections.Counter(r.split(" ", 2)[0] + (" choice" if r.startswith("route") else "")
                                   for h in data["holds"] for r in h["reasons"])
        print(f"wrote {graph_file}: {len(data['units'])} units, {len(data['edges'])} stated edges, "
              f"{len(data['holds'])} held ({', '.join(f'{n} {k}' for k, n in sorted(held.items()))}), "
              f"{len(data['set_aside'])} set aside, {len(data['cycles'])} cycles not set aside, "
              f"{len(data['unresolved'])} references that do not resolve")
        return 0
    goals, problems, withdrawn, own_targets, unwritten = assess(ROOT, tree, exceptions, extra)
    if mode == "--items":
        for p in problems:
            print(f"error: {p}", file=sys.stderr)
        sys.stdout.writelines(g.text() for g in goals if g.path == extra)
        return 1 if problems else 0
    gone = [f"{GOAL_DIR}/{g.items_path.name}: {slug} [{mark}]" + (f" ({'; '.join(kept)})" if kept else "")
            + " is no longer an item; what the file recorded for it is dropped"
            for g in goals for slug, mark, kept in g.vanished]
    gone += [line for g in goals for line in unsaved(g)]
    outputs = withdrawn
    for g in goals:
        try:
            outputs.append((g.items_path, g.text()))
        except GoalError as e:
            problems.append(f"{GOAL_DIR}/{g.path.name}: {e}")
            unwritten = True
    outputs.append((ROOT / GOAL_DIR / DIAGNOSTICS, diagnostics_text(tree, goals)))
    # an umbrella's target list is written here only for the state the goals project into it
    outputs += [(g.path.with_name(g.targets_name), text) for g, own in own_targets
                if (text := g.targets_text()) != own]
    if mode == "--stats":
        for g in goals:
            c = g.closure
            areas = {c.area_of(u) for u in c.units}
            print(f"goal {g.stem}: {len(c.units)} items in {len(areas)} areas, "
                  f"{sum(1 for u in c.units if u.roadmap.completed)} archived; "
                  f"{sum(len(v) for v in c.stated_edges.values())} stated dependencies, "
                  f"{len(c.dropped)} set aside for cycles, {len(c.uncovered)} cycles not set aside; "
                  f"{sum(1 for u in c.units if c.holds.get(u))} held; {len(c.unresolved)} ids not resolved")
            for p in c.unread_inside:
                print(f"  warning: {p}")
        for p in problems + gone:
            print(f"  problem: {p}")
        return 0
    if mode == "--fix":
        for path, text in outputs:
            if not path.exists() or path.read_text(encoding="utf-8") != text:
                path.write_text(text, encoding="utf-8")
                print(f"wrote {path.relative_to(ROOT).as_posix()}")
        for line in gone:
            print(line, file=sys.stderr)
        for p in problems:
            print(f"error: {p}", file=sys.stderr)
        return 1 if unwritten else PROBLEMS_ONLY if problems else 0
    drift = []
    for path, text in outputs:
        rel = path.relative_to(ROOT).as_posix()
        if not path.exists():
            drift.append(f"{rel}: missing")
        elif (old := path.read_text(encoding="utf-8")) != text:
            drift.append(f"{rel}: differs from the generated file, first at line {gu.first_difference(old, text)}")
    known = {g.items_path for g in goals} | {p.with_name(p.stem + ITEMS_SUFFIX) for p in goal_paths(ROOT)}
    drift += [f"{p.relative_to(ROOT).as_posix()}: no goal file generates it"
              for p in sorted((ROOT / GOAL_DIR).glob("*" + ITEMS_SUFFIX)) if p not in known]
    drift += gone
    if problems:
        print("What the goals check finds:\n")
        for p in problems:
            print(f"  - {p}")
    if drift:
        print(("\n" if problems else "") + "The goals' generated files are out of sync with the roadmaps' READMEs:\n")
        for d in drift:
            print(f"  - {d}")
        print(f"\nThey are generated, not edited by hand. Run\n  python3 {SCRIPT} --fix\nto regenerate them.")
    if drift or unwritten:
        return 1
    if problems:
        return PROBLEMS_ONLY
    print("Goals in sync: " + (", ".join(f"{g.stem} ({len(g.closure.units)} items)" for g in goals) or "none") + ".")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
