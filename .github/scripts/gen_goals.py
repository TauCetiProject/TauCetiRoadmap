#!/usr/bin/env python3
"""Generate the item list of each goal in `goals/` from the roadmaps' READMEs.

A goal `goals/NAME.toml` names the sections someone wants formalized, and nothing else:

    description = "Foundations for the p-adic Simpson correspondence"
    owner = "github-login"
    exclude = [{ roadmap = "AInfCohomology", layer = "AI.6" }]

    [[root]]
    roadmap = "PerfectoidSpaces"
    sections = ["P1.18", "P2.4"]

    [[root]]
    roadmap = "AInfCohomology"          # no `sections`: every unit of the roadmap

`description` says what the goal is and whom it serves; `owner` is a contact, not an approval
rule. A root's `roadmap` is a reference that `roadmap_ids.py` resolves: an id, a directory name or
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
`archived:` clause), need nothing, and are never assignable. A citation of an archived roadmap from
an active one needs nothing, as for an umbrella.

The file carries no target-list marker, so the worker refuses it as a target list: it is published
to be read and checked, not to be worked from. A goal file that sets `assignable = true` makes it a
work list: the file then carries the `<!-- tauceti-targets:v1 -->` marker, and `tauceti work --goal
NAME` takes items from it. The check refuses that, and writes the file without the marker, while the
goal has a cycle nothing sets aside, an edge of `cycle-exceptions.toml` it does not state, a worker
key that names two sections across the lists, conflicting recorded state, or an exclusion the reader
does not read; a goal that no longer resolves loses the marker its items file had. An item's mark
and the clauses the generator does not write are kept by slug when the file is regenerated, as for
an umbrella's target list.

Each item carries `fp:`, the first 12 hex digits of its fingerprint under the rule a file-level
`<!-- fingerprint-rule: 1 -->` line names (`Fingerprints`): a hash of the section's own text, its
roadmap's opening material, its layer's introduction and Dependencies subsection, and the signatures of
the `Suggested.lean` declarations its text names in code font. `--changed BASE` lists, for the roadmaps
whose files differ from the commit BASE, the ids whose fingerprint changed (and which part), the ids
removed and the ids reassigned to a section of another title.

A section has one state and one key across every published list, the umbrellas' target lists and the
goals' items files (`shared_state`). What one list records for a section (`[x]`, `[~]`,
`partial: #17`) is carried into every other list that contains it, the umbrellas' included; two
lists that record different marks, or different values of one clause, fail the check. A worker key,
an item's area heading and slug, must name one section in all the lists: `Fam.A1` cannot be `A1` in
one goal and `Aα1` in another.

    python3 .github/scripts/gen_goals.py           # check: exit 1 on a problem (`main`) or a stale
                                                   # generated file
    python3 .github/scripts/gen_goals.py --fix     # write the items files
    python3 .github/scripts/gen_goals.py --stats   # counts and problems; writes nothing
    python3 .github/scripts/gen_goals.py --graph FILE   # the stated graph of every roadmap, as JSON
    python3 .github/scripts/gen_goals.py --changed BASE # sections changed since the commit BASE
    python3 .github/scripts/gen_goals.py --items FILE   # the items file of the goal file FILE, which
                                                        # may be anywhere, on standard output

The pieces, for other tools: `stated_graph` reads the dependencies of every unit of the checkout,
`members` cuts a goal's units from such a graph, `Closure` is a goal's units with the needs that
order them, `items_text` renders a closure as an items file, `Fingerprints` fingerprints a unit and
`changed_sections` compares two checkouts.

It reads only this checkout (with `--changed`, also the local repository's history) and needs Python
3.11 or later, for `tomllib`.
"""

from __future__ import annotations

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

ROOT = gu.ROOT
GOAL_DIR = "goals"
SCRIPT = ".github/scripts/gen_goals.py"
ITEMS_SUFFIX = "-items.md"
GOAL_KEYS = {"description", "owner", "exclude", "root", "assignable"}
ROOT_KEYS = {"roadmap", "sections"}
EXCLUDE_KEYS = {"roadmap", "layer"}
OWN_CLAUSES = ("archived", "fp")    # written by this generator besides `serves`, `held` and `needs`
EXCEPTIONS = "cycle-exceptions.toml"
DIAGNOSTICS = "DIAGNOSTICS.md"
EXCEPTION_KEYS = {"unit", "needs"}
CLAUSE_BREAK = re.compile(r"[();]")


class GoalError(Exception):
    """A goal file that does not parse or does not resolve."""


class GoalTree(Tree):
    """The roadmaps of a checkout with their ids. The units of an archived roadmap need nothing:
    it is done by declaration, so nothing its README cites is followed. With `strict` off, ids that
    `roadmap_ids.py` would refuse are kept as they are, to read an older commit (`--changed`)."""

    def __init__(self, root: pathlib.Path, strict: bool = True):
        super().__init__(root)
        self.ids = Ids(root)
        if self.ids.problems and strict:
            raise GoalError("roadmap ids are not usable (roadmap_ids.py): " + "; ".join(self.ids.problems))
        every = list(self.roadmaps.values()) + list(self.shadowed.values())
        self.by_rel: dict[str, Roadmap] = {rm.rel: rm for rm in every}
        self.id_of: dict[Roadmap, str] = {rm: self.ids.by_rel[rm.rel].id for rm in every}
        self.fingerprint = Fingerprints(root)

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


class Closure(gu.Goal):
    """The units that a list of roots needs, read as `gen_umbrella.Goal` reads an umbrella's root
    family: `roots` is a list of (roadmap, ids or None for the whole roadmap), `exclude` a list of
    (roadmap, layer id), `exceptions` the (slug, slug) edges set aside to order the work
    (`load_exceptions`). After construction `root_units` are the units the roots stand for, `units`
    the members, `stated_edges` what each states it needs, `edges` the stated needs less those set
    aside, `dropped` the edges set aside, `uncovered` a cycle of `edges` in each strongly connected
    component that remains, and `holds` why an item waits (`gen_umbrella.Goal.build`). A layer
    with sections that states needs in its own text is an item for that text beside its sections,
    and a list joined by `or` on a *Needs:* line is a choice of route, which holds the unit and
    creates no need; umbrellas read neither so."""

    own_text = True
    route_choice = True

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
        live = set(self.slug.values())
        self.vanished = [(slug, mark, kept) for slug, (mark, kept) in self.state.items()
                         if slug not in live and (mark != " " or kept)]

    def build(self) -> None:
        super().build()
        aside = set(self.exceptions)
        self.dropped = [(u, v) for u in self.units for v in self.stated_edges[u]
                        if (self.slug[u], self.slug[v]) in aside]
        gone = set(self.dropped)
        self.edges = {u: [v for v in self.stated_edges[u] if (u, v) not in gone] for u in self.units}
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
                out += work(self.section(rm, ident))
        self.root_units = list(dict.fromkeys(out))
        return self.root_units

    def section(self, rm: Roadmap, ident: str) -> Unit:
        """The unit of `rm` that a root's section id names: `Layer k` (or `Layerk`) a layer, else a section
        or, failing that, a layer of that id."""
        word = ident.strip()
        tries = [("section", word)]
        if word.startswith("Layer") and word[5:].strip():
            tries.insert(0, ("layer", word[5:].strip()))
        for kind, i in tries:
            r = self.tree.resolve(rm, kind, i, bare=True)
            if r is not None:
                return r[0]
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
        """The item line of `gen_umbrella.Goal.item` with the unit's fingerprint (`Fingerprints`) as an
        `fp:` clause just before `needs:`, which is always the last clause. A worker reads the line's last
        parenthesis as its clauses, split at `;`, so no clause may hold a parenthesis or a `;`."""
        fp = f"fp: {self.tree.fingerprint(u)[:FP_SHOWN]}; "
        values = list(self.holds.get(u, ())) + self.state.get(self.slug[u], (" ", []))[1]
        if u.roadmap.completed:
            values.append(u.roadmap.rel)
            kind, ident = self.name[u]
            label = gu.label_of(kind, ident)
            if self.aliases[u]:
                label += " [" + ", ".join(self.aliases[u]) + "]"
            desc = gu.description(label, self.title(u), ": " if kind == "layer" else " ")
            line = f"- [x] `{self.slug[u]}` — {desc} (archived: {u.roadmap.rel}; {fp}needs: none)"
        else:
            line = super().item(u)
            at = line.rindex("needs: ")
            line = line[:at] + fp + line[at:]
        bad = [v for v in values if CLAUSE_BREAK.search(v)]
        group = gu.ITEM_CLAUSES.search(line)
        clauses = group.group(1).split("; ") if group else [""]
        if bad or not clauses[-1].startswith("needs: ") or fp[:-2] not in clauses:
            raise GoalError(f"{u.roadmap.rel}/README.md:{u.line}: the item's clauses would not read back"
                            + (f": {bad[0]!r} holds a parenthesis or `;`" if bad else "") + f": {line}")
        return line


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


# --- section fingerprints -------------------------------------------------------------------------

FP_RULE = 1
FP_RULE_LINE = f"<!-- fingerprint-rule: {FP_RULE} -->"
FP_SHOWN = 12          # hex digits of the `fp:` clause
FP_SEP = "\n\x1e\n"    # between the parts hashed; it occurs in no README
LEAN_DECL = re.compile(
    r"^[ \t]*(?:@\[[^\]\n]*\][ \t]*\n?[ \t]*)*(?:(?:private|protected|noncomputable|partial|unsafe|nonrec)[ \t]+)*"
    r"(?P<kw>theorem|lemma|def|abbrev|instance|structure|class|inductive|opaque|axiom)\b"
    r"(?:[ \t]+(?P<name>[^\s(\[{⦃:]+))?", re.M)
LEAN_SCOPE = re.compile(r"^[ \t]*(?P<kw>namespace|section|end)\b[ \t]*(?P<name>[^\s-]*)", re.M)
LEAN_OPEN = "([{⦃"
LEAN_CLOSE = ")]}⦄"
CODE_SPAN = re.compile(r"`([^`\n]+)`")


def normalized(text: str) -> str:
    """Line endings as `\\n`, no white space at the end of a line, no blank line at either end."""
    lines = [line.rstrip() for line in text.replace("\r\n", "\n").replace("\r", "\n").split("\n")]
    return "\n".join(lines).strip("\n")


def lean_blanked(src: str) -> str:
    """`src` with comments, docstrings included, and string literals replaced by spaces, offsets
    kept, so that a declaration's keyword and its `:=` are found only in code."""
    out, i, depth, n = list(src), 0, 0, len(src)
    while i < n:
        if src.startswith("/-", i):
            depth += 1
            out[i] = out[i + 1] = " "
            i += 2
        elif depth and src.startswith("-/", i):
            depth -= 1
            out[i] = out[i + 1] = " "
            i += 2
        elif depth:
            out[i] = out[i] if src[i] == "\n" else " "
            i += 1
        elif src.startswith("--", i):
            while i < n and src[i] != "\n":
                out[i] = " "
                i += 1
        elif src[i] == '"':
            out[i] = " "
            i += 1
            while i < n and src[i] != '"' and src[i] != "\n":
                if src[i] == "\\":
                    out[i] = " "
                    i += 1
                if i < n:
                    out[i] = " "
                    i += 1
            if i < n and src[i] == '"':
                out[i] = " "
                i += 1
        else:
            i += 1
    return "".join(out)


def lean_signatures(src: str) -> dict[str, tuple[str, int]]:
    """Full name -> (source text of its signature, how many components of the full name its declaration
    writes) of each named declaration of a Lean file. The signature runs from its keyword to its `:=`,
    `where` or first `|` outside brackets, normalized (`normalized`)."""
    code = lean_blanked(src)
    scopes: list[tuple[int, list[str]]] = []
    for m in LEAN_SCOPE.finditer(code):
        scopes.append((m.start(), [m.group("kw"), m.group("name")]))
    decls = list(LEAN_DECL.finditer(code))
    starts = sorted([m.start() for m in decls] + [p for p, _s in scopes])
    out: dict[str, str] = {}
    ns: list[tuple[str, list[str]]] = []
    si = 0
    for m in decls:
        while si < len(scopes) and scopes[si][0] < m.start():
            kw, name = scopes[si][1]
            if kw == "namespace":
                ns.append(("namespace", name.split(".")))
            elif kw == "section":
                ns.append(("section", []))
            elif ns:
                ns.pop()
            si += 1
        name = (m.group("name") or "").rstrip(".")
        if not name:
            continue
        nxt = next((s for s in starts if s > m.start()), len(code))
        depth, i, stop = 0, m.end(), nxt
        while i < nxt:
            c = code[i]
            if c in LEAN_OPEN:
                depth += 1
            elif c in LEAN_CLOSE:
                depth = max(0, depth - 1)
            elif depth == 0 and (code.startswith(":=", i) or (c == "|" and not code[code.rfind("\n", 0, i) + 1:i].strip())
                                 or (code.startswith("where", i) and not (code[i - 1:i].isalnum() or
                                                                           code[i + 5:i + 6].isalnum()))):
                stop = i
                break
            i += 1
        full = name[len("_root_."):] if name.startswith("_root_.") else \
            ".".join([p for _k, parts in ns for p in parts] + [name])
        out.setdefault(full, (normalized(src[m.start():stop]), len(name.split("."))))
    return out


class Fingerprints:
    """Section fingerprints under rule 1: SHA-256 of, in order and joined by `FP_SEP`, the rule number; the
    roadmap's opening material (its README before the first layer heading, or before its first unit when
    it has no layer); the introduction of the unit's layer (the layer's text before its first section or
    nested layer) and that layer's `Dependencies` subsections; the unit's own text (its lines that no unit
    nested in it owns; a layer that is an item is such a unit); and the signature (`lean_signatures`) of
    each declaration of the roadmap's `Suggested.lean` that the unit's own text names in code font, by
    its full name or a dot-separated tail of it, in the file's order. Each part is `normalized` first, so
    only line endings and white space at the end of lines or parts are ignored."""

    def __init__(self, root: pathlib.Path):
        self.root = root
        self._opening: dict[Roadmap, str] = {}
        self._lean: dict[Roadmap, tuple[dict[str, str], dict[str, list[str]]]] = {}

    def opening(self, rm: Roadmap) -> str:
        if rm not in self._opening:
            units = sorted(rm.units().values(), key=lambda u: u.line)
            first = next((u.line for u in units if u.kind == "layer"), units[0].line if units else None)
            lines = rm.readme.lines if first is None else rm.readme.lines[:first - 1]
            self._opening[rm] = normalized("\n".join(lines))
        return self._opening[rm]

    def lean(self, rm: Roadmap) -> tuple[dict[str, str], dict[str, list[str]]]:
        """The roadmap's `Suggested.lean` signatures by full name, and the full names each name in code
        font can mean: a dot-separated tail of the full name that holds at least the name as declared,
        so `X` does not name `tateSeries.X`."""
        if rm not in self._lean:
            path = self.root / rm.rel / "Suggested.lean"
            try:
                sigs = lean_signatures(path.read_text(encoding="utf-8")) if path.is_file() else {}
            except UnicodeDecodeError:
                sigs = {}
            tails: dict[str, list[str]] = collections.defaultdict(list)
            for full, (_sig, written) in sigs.items():
                parts = full.split(".")
                for k in range(len(parts) - written + 1):
                    tails[".".join(parts[k:])].append(full)
            self._lean[rm] = ({full: sig for full, (sig, _w) in sigs.items()}, tails)
        return self._lean[rm]

    @staticmethod
    def own_text(u: Unit) -> str:
        rm, lines = u.roadmap, u.roadmap.readme.lines
        rm.units()
        rows = range(u.line, u.end + 1)
        if u.structural:
            rows = [no for no in rows if rm.owner[no] is u]
        return normalized("\n".join(lines[no - 1] for no in rows))

    @staticmethod
    def layer_text(u: Unit) -> str:
        rm = u.roadmap
        layer = rm.layer_of(u)
        if layer is None:
            return ""
        lines = rm.readme.lines
        first = min((c.line for c in layer.children), default=layer.end + 1)
        parts = [normalized("\n".join(lines[layer.line - 1:first - 1]))]
        for no, _lvl, a, b in rm.dependency_subsections():
            if rm.owner[no] is layer:
                parts.append(normalized(rm.readme.text[rm.readme.starts[no - 1]:b]))
        return "\n\n".join(parts)

    def signatures(self, u: Unit) -> list[str]:
        """The full names of the `Suggested.lean` declarations the unit's own text names, in the file's order."""
        sigs, tails = self.lean(u.roadmap)
        named = {full for m in CODE_SPAN.finditer(self.own_text(u)) for full in tails.get(m.group(1).strip(), ())}
        return [full for full in sigs if full in named]

    def parts(self, u: Unit) -> tuple[str, str, str, str]:
        """(opening material, layer text, own text, signatures), the parts hashed after the rule number."""
        sigs = self.lean(u.roadmap)[0]
        return (self.opening(u.roadmap), self.layer_text(u), self.own_text(u),
                FP_SEP.join(sigs[f] for f in self.signatures(u)))

    def __call__(self, u: Unit) -> str:
        *text, lean = self.parts(u)
        text = FP_SEP.join([str(FP_RULE), *text] + ([lean] if lean else []))
        return hashlib.sha256(text.encode("utf-8")).hexdigest()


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


def similar_titles(a: str, b: str) -> bool:
    """Whether two titles are one title edited: at least half the words of the shorter one, lower-cased and
    without the words of `TITLE_GLUE`, are kept in order in the other. A missing title is never reassigned."""
    wa, wb = ([w for w in TITLE_WORD.findall(t.lower()) if w not in TITLE_GLUE] for t in (a, b))
    if not wa or not wb:
        return True
    kept = sum(m.size for m in difflib.SequenceMatcher(None, wa, wb, autojunk=False).get_matching_blocks())
    return 2 * kept >= min(len(wa), len(wb))


def checkout_at(root: pathlib.Path, base: str, into: pathlib.Path) -> None:
    """The READMEs, `Suggested.lean` and `metadata.toml` files of the roadmaps at commit `base`, written under
    `into` at their paths. Reads the local repository only."""
    git = ["git", "-C", str(root)]
    try:
        listing = subprocess.run(git + ["ls-tree", "-r", "-z", base, "--", gu.ROADMAP_DIR, gu.COMPLETED_DIR],
                                 check=True, capture_output=True).stdout
    except subprocess.CalledProcessError as e:
        raise GoalError(f"--changed {base}: {e.stderr.decode(errors='replace').strip()}") from None
    wanted = []
    for entry in filter(None, listing.split(b"\0")):
        meta, _tab, path = entry.partition(b"\t")
        _mode, kind, sha = meta.split()
        if kind == b"blob" and path.rsplit(b"/", 1)[-1].decode() in FP_FILES:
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


def changed_sections(old: GoalTree, new: GoalTree) -> list[str]:
    """What changed in the roadmaps between two checkouts, unit by unit: ids whose fingerprint changed,
    with the parts that changed and whether the title did; ids removed; ids whose title changed beyond
    editing (`similar_titles`), reported as reassigned. A roadmap is matched by its path, or else by its
    id, which an archived roadmap keeps; only roadmaps whose files differ are read."""
    def files(tree: GoalTree, rm: Roadmap) -> list[bytes | None]:
        return [(tree.root / rm.rel / f).read_bytes() if (tree.root / rm.rel / f).is_file() else None
                for f in FP_FILES]

    old_all = sorted(list(old.roadmaps.values()) + list(old.shadowed.values()), key=lambda r: r.rel)
    new_all = sorted(list(new.roadmaps.values()) + list(new.shadowed.values()), key=lambda r: r.rel)
    old_by_rel = {rm.rel: rm for rm in old_all}
    paired = {rm: old_by_rel[rm.rel] for rm in new_all if rm.rel in old_by_rel}
    taken = set(paired.values())
    for rm in new_all:
        if rm not in paired:
            same = [o for o in old_all if o not in taken and old.id_of[o] == new.id_of[rm]]
            if len(same) == 1:
                paired[rm] = same[0]
                taken.add(same[0])
    out = [f"- {o.rel}: the roadmap is removed" for o in old_all if o not in taken]
    labels = ("layer introduction or Dependencies", "own text", "Lean signatures")
    for rm in new_all:
        o = paired.get(rm)
        if o is None or files(old, o) == files(new, rm):
            continue
        rid = new.id_of[rm]
        before, after = unit_titles(o), unit_titles(rm)
        by_title = collections.defaultdict(list)
        for ident, (u, title) in after.items():
            by_title[(u.kind, title.lower())].append(ident)
        lines = []
        opening = old.fingerprint.opening(o) != new.fingerprint.opening(rm)
        if opening:
            lines.append(f"  - the opening material changed: every fingerprint of {rid} changes")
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
            was, now = old.fingerprint.parts(ou)[1:], new.fingerprint.parts(nu)[1:]
            if was == now:
                continue
            what = [label for label, a, b in zip(labels, was, now) if a != b]
            lines.append(f"  - `{rid}.{ident}` ({where}): fp {old.fingerprint(ou)[:FP_SHOWN]} → "
                         f"{new.fingerprint(nu)[:FP_SHOWN]}, changed: {', '.join(what)}"
                         + (f"; title “{otitle}” → “{ntitle}”" if otitle != ntitle else ""))
        if lines[opening:] or opening:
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
    for key in ("description", "owner"):
        if not isinstance(config.get(key), str) or not config[key].strip():
            raise GoalError(f"{where}: `{key}` must be a non-empty string")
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
            self.closure = Closure(tree, roots, exclude, path, read_state(self.items_path), exceptions)
        except GoalError as e:
            raise GoalError(f"{where}: {e}") from None
        self.refused: list[str] = []      # what keeps the goal from being a work list (`main`)

    @property
    def assignable(self) -> bool:
        """Whether the items file is a work list: the goal file asks for it and nothing refuses it."""
        return self.config.get("assignable", False) and not self.refused

    def text(self) -> str:
        return items_text(self.closure, self.stem, self.config, self.assignable)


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
        f"Goal: {config['description']}",
        f"Owner: {config['owner']}. Roots: {'; '.join(roots)}."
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
        "by archival and needs nothing. Items are grouped by area, the areas of the roots last.",
        "An item marked `[~]` with a `held:` clause waits until its README says what it needs: its *Needs:* "
        "line offers a choice of route (`A or B`, none of which is a need until the README chooses), or a "
        "sentence of its layer's Dependencies subsection names the layer's sections in more than one place. "
        "A recorded `[x]` outranks a hold.",
        "`fp:` is the start of the item's fingerprint under the rule the `fingerprint-rule` line names: a "
        "SHA-256 of the item's own text, its roadmap's opening material, its layer's introduction and "
        "Dependencies subsection, and the signatures of the `Suggested.lean` declarations its text names. It "
        "changes when what the item asks for may have changed, and not when another section is edited.",
        f"This file is generated by `{SCRIPT}` from `{GOAL_DIR}/{name}.toml` and the roadmaps' READMEs. "
        "Everything is regenerated except an item's mark and the clauses the generator does not write, which "
        "are kept by slug and shared with every other list that has the item, umbrellas' target lists "
        f"included. A line starting with `>` records a dependency that `{GOAL_DIR}/{EXCEPTIONS}` sets "
        f"aside to order the work; the item it names stays in the goal. `{GOAL_DIR}/{DIAGNOSTICS}` lists "
        "what the reader could not settle.",
    ]
    out = [f"# {name}: items"] + ([gu.MARKER] if assignable else []) + [FP_RULE_LINE]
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
            "subsection read for an item: the id names no unit of that roadmap, so the item does not wait for "
            "it.",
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
                   "line": u.line, "kind": u.kind, "title": graph.title(u), "fp": tree.fingerprint(u)}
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
    clause (`partial: #17`, `partial: #18`) for a section conflict, and nothing is projected for it. The
    problems, keys and conflicts, are returned; `concerns` gets each under every list it concerns: the lists
    a key names a section in, every list that contains a section with conflicting records."""
    keys: dict[tuple[str, str], dict] = collections.defaultdict(dict)
    recorded: dict[tuple[str, int], list] = collections.defaultdict(list)
    holders: dict[tuple[str, int], list] = collections.defaultdict(list)
    concerns = {} if concerns is None else concerns
    for rel, g, area in lists:
        for u in g.units:
            section, slug = (u.roadmap.rel, u.line), g.slug[u]
            holders[section].append(rel)
            keys[(area(u), slug)].setdefault(section, []).append(rel)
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
    union = {}
    for section, recs in sorted(recorded.items()):
        marks = {m.lower() for _f, m, _k in recs if m != " "}
        values, clauses = collections.defaultdict(set), []
        for _f, _m, kept in recs:
            for c in kept:
                values[clause_key(c)].add(" ".join(c.split()))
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


def main(argv: list[str]) -> int:
    graph_file = extra = None
    if argv[:1] in (["--graph"], ["--changed"]) and len(argv) == 2:
        mode, graph_file = argv
    elif argv[:1] == ["--items"] and len(argv) == 2:
        mode, extra = argv[0], pathlib.Path(argv[1]).resolve()
    elif len(argv) > 1 or (argv and argv[0] not in ("--fix", "--stats")):
        print(f"usage: python3 {SCRIPT} [--fix | --stats | --graph FILE | --changed BASE | --items FILE]", file=sys.stderr)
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
    problems: list[str] = []
    goals: list[GoalFile] = []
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
    withdrawn: list[tuple[pathlib.Path, str]] = []
    paths = goal_paths(ROOT)
    for path in paths + ([extra] if extra and extra not in paths else []):
        try:
            goals.append(GoalFile(tree, path, exceptions))
        except GoalError as e:
            problems.append(str(e))
            items = path.with_name(path.stem + ITEMS_SUFFIX)
            old = items.read_text(encoding="utf-8") if items.is_file() else ""
            if gu.MARKER in old.splitlines():
                problems.append(f"{GOAL_DIR}/{path.name}: `assignable = true` is refused while the goal does not "
                                f"resolve; {GOAL_DIR}/{items.name} loses its target-list marker")
                withdrawn.append((items, "".join(line for line in old.splitlines(keepends=True)
                                                 if line.rstrip("\n") != gu.MARKER)))
    for g in goals:
        problems += g.closure.unread
        problems += [f"{GOAL_DIR}/{g.path.name}: a cycle among its items that {GOAL_DIR}/{EXCEPTIONS} does not "
                     f"break: {' -> '.join(g.closure.slug[u] for u in cyc)}; set one of its edges aside there"
                     for cyc in g.closure.uncovered]
    stale: dict[str, list[str]] = {}
    problems += exception_problems(goals, exceptions, stale)
    umbrellas = []
    for path in sorted((ROOT / gu.UMBRELLA_DIR).glob("*.toml")):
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
            ("a worker key that names two sections", [p for p in shared if p.startswith("the worker key")]),
            ("conflicting recorded state", [p for p in shared if not p.startswith("the worker key")]),
            ("an exclusion the reader does not read", g.closure.unread)) if found]
        if g.config.get("assignable") and g.refused:
            problems.append(f"{GOAL_DIR}/{g.path.name}: `assignable = true` is refused while the goal has "
                            + ", ".join(g.refused) + "; its items file carries no target-list marker until then")
    if mode == "--items":
        for p in problems:
            print(f"error: {p}", file=sys.stderr)
        sys.stdout.writelines(g.text() for g in goals if g.path == extra)
        return 1 if problems else 0
    gone = [f"{GOAL_DIR}/{g.items_path.name}: {slug} [{mark}]" + (f" ({'; '.join(kept)})" if kept else "")
            + " is no longer an item; what the file recorded for it is dropped"
            for g in goals for slug, mark, kept in g.closure.vanished]
    outputs = withdrawn
    for g in goals:
        try:
            outputs.append((g.items_path, g.text()))
        except GoalError as e:
            problems.append(f"{GOAL_DIR}/{g.path.name}: {e}")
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
        return 1 if problems else 0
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
    if problems or drift:
        return 1
    print("Goals in sync: " + (", ".join(f"{g.stem} ({len(g.closure.units)} items)" for g in goals) or "none") + ".")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
