#!/usr/bin/env python3
"""Check that every section whose fingerprint a change alters is classified in `goals/fingerprint-changes/`.

    python3 .github/scripts/check_fingerprint_changes.py --base REV

A section's fingerprint (`section_fingerprints.py`) hashes its own text and the signatures it names, so
completion recorded against one fingerprint says nothing about another. A change that alters the
fingerprint of an existing section therefore says which kind of change it is, in a record file of its
own, `goals/fingerprint-changes/NAME.toml`, whose name its author chooses:

    [[section]]                        # one section
    key = "RestrictedPowerSeries.2.2"
    from_fp = "302be7b1582b"
    to_fp = "9d04c1e7a3b0"
    fp_rule = 2
    kind = "editorial"

    [[roadmap]]                        # every section of one roadmap that the change alters
    roadmap = "RestrictedPowerSeries"
    kind = "editorial"
    fp_rule = 2
    sections = 41
    digest = "<64 hex digits>"

`kind` is `editorial` (what must be proved is unchanged: completion carries forward) or `strengthened`
(the section requires more, or lost a result it rested on: it is open for the new text). `key` is the
section's roadmap id and its id as in a slug (`gen_goals.assignable_titles`); `from_fp` and `to_fp` are the
`FP_SHOWN` hex digits of its fingerprint at REV and here, under rule `fp_rule`; `note`, optional on
either form, says why. A `[[roadmap]]` entry classifies the sections of roadmap `roadmap` that the
change alters and no `[[section]]` entry classifies, when `digest` is `bulk_digest` of exactly that set
of (key, from_fp, to_fp) and `sections` its size: it cannot classify a later change, whose fingerprints
start where this one's end. An edit to text that sections share, a
roadmap's opening material or a layer's introduction or Dependencies, changes no fingerprint and needs no
entry. Only entries of the current rule classify: one of an earlier rule is history, and in a file the
change adds it is named and otherwise ignored, so that a pull request opened before the rule changed
fails only for the sections whose own text it changes.

A file can hold `[[conversion]]` entries too, which `convert_fingerprints.py` writes: each says that
`from_fp` under `from_rule` and `to_fp` under `to_rule` are the fingerprints of one text of `key`, its
text at `roadmap_commit`, where its context digest was `context`. This check holds them to their form;
`convert_fingerprints.py --check` computes them again.

The files are history: one REV has may not be edited or removed, and every
entry of a file the change adds, those of an earlier rule and conversions aside, must classify something
in it. One file per change keeps two pull
requests from editing the same file.

With `--base REV`, a commit of the local repository, it reads the roadmaps at REV and compares each
active roadmap whose files differ, unit by unit, over every unit a goal can publish as an item: the
structural sections and layers that `gen_goals.py --changed` compares, and the numbered items, labelled
paragraphs and other lines an id resolves to (`gen_goals.defined_lines`): those an id of a section's shape
names whether or not anything cites them, and those a reference in a statement of needs or a goal root
names by any other id (`**aux. Auxiliary bound.**` as `Alpha §aux`) at REV or here (`gen_goals.named_ids`).
An item's text is also its section's, so an edit to it changes both. A slug keeps only some characters,
so two lines can have one key (`**A.**` and `**Aα.**` are both `A`; `### 1.1` and `- Bound (§1.1): ...`
both `1.1`), and a goal publishes whichever its id reaches: each is compared with each line one of its
ids reaches at REV, or else with each line of the key that no id pairs (`paired_lines`), and each that
changes is a transition of its own, which an entry classifies by key, from_fp and to_fp together. A goal
file the change edits, or renames, so that it publishes such a key from another line than at REV fails the
check (`moved_items`): its list would carry the item's mark to another section. A unit whose id is
at both and whose fingerprint differs must be classified, by an entry of any record file; one only at
REV (removed, which `check_sections.py` reports to the READMEs that cite it) or only here (new) needs
nothing, and an id whose title changed beyond editing is classified like any other, its line saying
so. It prints one line per unclassified section and per problem with the files, then the entries that
would classify them, with a kind (`KIND_PLACEHOLDER`) that the check refuses until the author chooses
one, and a count; the exit status is 1 when anything is unclassified or wrong, 2 on a usage error.
"""

from __future__ import annotations

import argparse
import collections
import dataclasses
import hashlib
import pathlib
import re
import sys
import tempfile
import time
import tomllib

import gen_goals as gg
import gen_umbrella as gu

ROOT = gg.ROOT
SCRIPT = ".github/scripts/check_fingerprint_changes.py"
RECORDS = gg.FINGERPRINT_CHANGES
WHERE = f"{gg.GOAL_DIR}/{RECORDS}"
IGNORED = {"README.md"}
FILE_NAME = re.compile(r"[A-Za-z0-9][A-Za-z0-9._-]*\.toml")
KINDS = ("editorial", "strengthened")
KIND_PLACEHOLDER = "editorial or strengthened"
CONVERSION_KEYS = {"key", "from_rule", "from_fp", "to_rule", "to_fp", "context", "roadmap_commit"}
SECTION_KEYS = {"key", "from_fp", "to_fp", "fp_rule", "kind"}
ROADMAP_KEYS = {"roadmap", "kind", "fp_rule", "sections", "digest"}
OPTIONAL = {"note"}
FP_HEX = re.compile(rf"[0-9a-f]{{{gg.FP_SHOWN}}}")
DIGEST_HEX = re.compile(r"[0-9a-f]{64}")
CONTEXT_HEX = re.compile(rf"[0-9a-f]{{{gg.FP_SHOWN}}}/[0-9a-f]{{{gg.FP_SHOWN}}}")
COMMIT_HEX = re.compile(r"[0-9a-f]{40}")
PART_LABELS = ("own text", "Lean signatures")
SHOWN_PER_ROADMAP = 10


@dataclasses.dataclass(frozen=True)
class Change:
    rid: str
    key: str
    readme: str
    line: int
    from_fp: str
    to_fp: str
    parts: tuple[str, ...]
    reassigned: str | None     # "old title → new title" when the title changed beyond editing
    shared: tuple[int, ...] = ()    # the other lines of the README given the key here

    @property
    def transition(self) -> tuple[str, str, str]:
        """What an entry classifies: (key, from_fp, to_fp)."""
        return self.key, self.from_fp, self.to_fp


def bulk_digest(changes, rule: int = gg.FP_RULE) -> str:
    """SHA-256 of the rule and the sorted `key from_fp to_fp` lines of `changes`."""
    lines = sorted(f"{c.key} {c.from_fp} {c.to_fp}\n" for c in changes)
    return hashlib.sha256((f"fingerprint-rule {rule}\n" + "".join(lines)).encode("utf-8")).hexdigest()


def paired_lines(before: dict, after: dict) -> list[tuple[tuple, tuple]]:
    """The (then, now) pairs of the lines that one key is given at two commits (`gen_goals.assignable_titles`:
    line -> (unit, title, ids)) that a list can carry from one to the other: the one line at each, else every
    two lines that one id reaches at both (a goal names a line by an id, so the line it publishes under the
    key follows that id, even to a line of the key that another id reaches: `A1` passes from `**Aα1. Bound
    (A1).**` to an added `**A1. Other.**`), and then each line that no id pairs at the first with each such
    line at the second: a goal whose root follows a renamed line (`Aα` to `Aβ`) while another line of the
    key is added, removed or renamed may carry any of them to any, and a pair of unrelated lines costs an
    entry where none is silent."""
    if len(before) == 1 and len(after) == 1:
        return [(next(iter(before.values())), next(iter(after.values())))]
    then_, now_ = [v for _l, v in sorted(before.items())], [v for _l, v in sorted(after.items())]
    out = [(then, now) for then in then_ for now in now_ if then[2] & now[2]]
    rest = [then for then in then_ if not any(then is a for a, _b in out)]
    left = [now for now in now_ if not any(now is b for _a, b in out)]
    return out + [(then, now) for then in rest for now in left]


def fingerprint_changes(old: gg.GoalTree, new: gg.GoalTree) -> list[Change]:
    """The units of the active roadmaps of `new` whose id `old` has and whose fingerprint differs there,
    one per transition (key, from_fp, to_fp). The units are those of `gen_goals.assignable_titles` at each
    commit, with the ids that a reference or a goal root names at either commit (`gen_goals.named_ids`)
    tried at both, so that a change that also drops or adds the citation of an item it edits is still asked
    about it. A key that a README gives to two lines is compared line by line (`paired_lines`), and each
    line that changes is a transition of its own."""
    paired, _removed = gg.paired_roadmaps(old, new)
    changed = {rm: o for rm, o in paired.items()
               if not rm.completed and gg.fp_files(old, o) != gg.fp_files(new, rm)}
    named_then, named_now = gg.named_ids(old, changed.values()), gg.named_ids(new, changed)
    out, seen = [], set()
    for rm, o in changed.items():
        rid = new.id_of[rm]
        named = named_then[o] | named_now[rm]
        before, after = gg.assignable_titles(o, named), gg.assignable_titles(rm, named)
        for ident, then in before.items():
            if ident not in after:
                continue
            for (ou, otitle, _ids), (nu, ntitle, _jds) in paired_lines(then, after[ident]):
                was, now = old.fingerprint(ou), new.fingerprint(nu)
                c = Change(rid, f"{rid}.{ident}", f"{rm.rel}/README.md", nu.line, was[:gg.FP_SHOWN],
                           now[:gg.FP_SHOWN], (), None, tuple(sorted(set(after[ident]) - {nu.line})))
                if was == now or c.transition in seen:
                    continue
                seen.add(c.transition)
                parts = tuple(label for label, a, b in zip(PART_LABELS, old.fingerprint.parts(ou),
                                                            new.fingerprint.parts(nu)) if a != b)
                out.append(dataclasses.replace(c, parts=parts, reassigned=None if gg.similar_titles(otitle, ntitle)
                                               else f"“{otitle}” → “{ntitle}”"))
    return out


def edited_goals(old: gg.GoalTree, new: gg.GoalTree, paired: dict) -> list[tuple[pathlib.Path, pathlib.Path]]:
    """(goal file at the base, goal file here) of each goal the change may have given other roots or
    exclusions: a file of one name at both whose bytes differ, and a file the change adds beside each it
    removes whose roots name the same roadmaps (`paired`: roadmap here -> roadmap at the base), a goal
    renamed with its roots edited. A goal file that does not parse or resolve pairs with nothing."""
    then = {p.name: p for p in gg.goal_paths(old.root)}
    now = {p.name: p for p in gg.goal_paths(new.root)}
    out = [(then[n], p) for n, p in now.items() if n in then and then[n].read_bytes() != p.read_bytes()]
    removed, added = [p for n, p in then.items() if n not in now], [p for n, p in now.items() if n not in then]
    if not (removed and added):
        return out

    def roadmaps(tree: gg.GoalTree, path: pathlib.Path, to_base) -> frozenset | None:
        try:
            return frozenset(to_base(tree.roadmap(r["roadmap"])) for r in gg.load_goal(path)["root"])
        except gg.GoalError:
            return None

    was = {p: roadmaps(old, p, lambda rm: rm) for p in removed}
    for path in added:
        named = roadmaps(new, path, paired.get)
        out += [(w, path) for w in removed if named is not None and was[w] == named]
    return out


def moved_items(old: gg.GoalTree, new: gg.GoalTree, base: str) -> list[str]:
    """For each goal whose roots or excluded layers the change edits (`edited_goals`: a goal file renamed
    with them is followed), each item it publishes under one key from one line at `base` and from another
    here, not that line carried across (`paired_lines`; the same line when the README is unchanged): two
    lines have the key (`**A.**` and `**Aα.**`), and a root moved from one to the other (`Aα` to `A`)
    carries what the list records for the key, its mark, to another section, though no fingerprint the
    check compares changes. Nothing is built for a change that edits no goal file's roots or exclusions;
    a goal that does not resolve is `gen_goals.py --validate`'s to report."""
    paired, _removed = gg.paired_roadmaps(old, new)
    out, inventory = [], {}
    for was, path in edited_goals(old, new, paired):
        try:
            if all(gg.load_goal(was).get(k) == gg.load_goal(path).get(k) for k in ("root", "exclude")):
                continue        # a description or `assignable` edited: the goal names what it named
            before, after = gg.GoalFile(old, was).closure, gg.GoalFile(new, path).closure
        except (gg.GoalError, SystemExit):
            continue
        where = f"{gg.GOAL_DIR}/{path.name}" + (f" ({gg.GOAL_DIR}/{was.name} at {base})" if was.name != path.name
                                                 else "")
        earlier = {slug: u for u, slug in before.slug.items()}
        for nu, slug in sorted(after.slug.items(), key=lambda kv: kv[1]):
            ou, rm = earlier.get(slug), nu.roadmap
            if ou is None or rm.completed or paired.get(rm) is not ou.roadmap:
                continue
            o = ou.roadmap
            if gg.fp_files(old, o) == gg.fp_files(new, rm):
                if ou.line == nu.line:
                    continue
            else:
                if rm not in inventory:
                    named = gg.named_ids(old, [o])[o] | gg.named_ids(new, [rm])[rm]
                    inventory[rm] = gg.assignable_titles(o, named), gg.assignable_titles(rm, named)
                key = slug[len(new.id_of[rm]) + 1:]
                if (ou.line, nu.line) in {(a[0].line, b[0].line) for a, b in paired_lines(
                        inventory[rm][0].get(key, {}), inventory[rm][1].get(key, {}))}:
                    continue
            out.append(f"{where}: `{slug}` is {rm.rel}/README.md:{nu.line} here; at {base} it was line {ou.line}, "
                       "a line with the same key that the change does not carry to this one, so the list would carry "
                       "what it records for the item, its mark, to another section. Point the goal's root, or the "
                       "citation among its items that moved the item, back at the line it published, or give the "
                       "line it now publishes a label whose key no other line has")
    return out


def read_records(root: pathlib.Path) -> tuple[dict[str, bytes], dict[str, dict], list[str]]:
    """The record files of the checkout at `root`: each file's bytes and parsed contents by its path, and
    the problems of reading them (a file that does not parse, a file that is not a record)."""
    d = root / gg.GOAL_DIR / RECORDS
    raw, parsed, problems = {}, {}, []
    if not d.is_dir():
        return raw, parsed, problems
    for path in sorted(d.rglob("*")):
        if not path.is_file() or path.relative_to(d).as_posix() in IGNORED:
            continue
        rel = path.relative_to(root).as_posix()
        raw[rel] = path.read_bytes()
        if path.parent != d or not FILE_NAME.fullmatch(path.name):
            problems.append(f"{rel}: not a record file: a record is {WHERE}/NAME.toml, NAME of letters, digits, "
                            "`.`, `_` and `-`")
            continue
        try:
            parsed[rel] = tomllib.loads(raw[rel].decode("utf-8"))
        except (UnicodeDecodeError, tomllib.TOMLDecodeError) as e:
            problems.append(f"{rel} does not parse: {e}")
    return raw, parsed, problems


def is_rule(rule, last: int = gg.FP_RULE) -> bool:
    return isinstance(rule, int) and not isinstance(rule, bool) and 1 <= rule <= last


def conversion_problems(where: str, rows) -> list[str]:
    """What is wrong with the form of the `[[conversion]]` entries of the record file `where`."""
    if not isinstance(rows, list):
        return [f"{where}: `conversion` must be an array of tables, `[[conversion]]`"]
    out = []
    for n, e in enumerate(rows, 1):
        at = f"{where}: [[conversion]] #{n}"
        if not isinstance(e, dict) or set(e) != CONVERSION_KEYS:
            out.append(f"{at}: wants {', '.join(sorted(CONVERSION_KEYS))}")
            continue
        if not (is_rule(e["to_rule"]) and is_rule(e["from_rule"], e["to_rule"] - 1)):
            out.append(f"{at}: from_rule {e['from_rule']!r} and to_rule {e['to_rule']!r} are not an earlier "
                       f"and a later fingerprint rule (1 to {gg.FP_RULE})")
        for f, form in (("from_fp", FP_HEX), ("to_fp", FP_HEX), ("context", CONTEXT_HEX),
                        ("roadmap_commit", COMMIT_HEX)):
            if not isinstance(e[f], str) or not form.fullmatch(e[f]):
                out.append(f"{at}: {f} {e[f]!r} is malformed")
        if not isinstance(e["key"], str) or "." not in e["key"].strip("."):
            out.append(f"{at}: key {e['key']!r} is not a roadmap id and a section id (`Roadmap.2.2`)")
    return out


def record_problems(where: str, record: dict) -> list[str]:
    """What is wrong with the entries of the parsed record file `where`, one line each."""
    out = [f"{where}: unknown table or key `{k}`: only `[[section]]`, `[[roadmap]]` and "
           "`[[conversion]]` entries" for k in sorted(set(record) - {"section", "roadmap", "conversion"})]
    out += conversion_problems(where, record.get("conversion", []))
    for table, keys in (("section", SECTION_KEYS), ("roadmap", ROADMAP_KEYS)):
        entries = record.get(table, [])
        if not isinstance(entries, list):
            out.append(f"{where}: `{table}` must be an array of tables, `[[{table}]]`")
            continue
        for n, e in enumerate(entries, 1):
            at = f"{where}: [[{table}]] #{n}"
            if not isinstance(e, dict):
                out.append(f"{at}: not a table")
                continue
            if keys - set(e) or set(e) - keys - OPTIONAL:
                out.append(f"{at}: has {', '.join(sorted(e))}; wants {', '.join(sorted(keys))}"
                           + " and optionally note")
                continue
            if e["kind"] == KIND_PLACEHOLDER:
                out.append(f"{at}: choose its kind: \"editorial\" or \"strengthened\"")
            elif e["kind"] not in KINDS:
                out.append(f"{at}: kind {e['kind']!r} is neither \"editorial\" nor \"strengthened\"")
            rule = e["fp_rule"]
            if not is_rule(rule):
                out.append(f"{at}: fp_rule {rule!r} is not a fingerprint rule (1 to {gg.FP_RULE})")
            if "note" in e and not isinstance(e["note"], str):
                out.append(f"{at}: note is not a string")
            if table == "section":
                if not isinstance(e["key"], str) or "." not in e["key"].strip("."):
                    out.append(f"{at}: key {e['key']!r} is not a roadmap id and a section id (`Roadmap.2.2`)")
                for f in ("from_fp", "to_fp"):
                    if not isinstance(e[f], str) or not FP_HEX.fullmatch(e[f]):
                        out.append(f"{at}: {f} {e[f]!r} is not {gg.FP_SHOWN} lower-case hex digits")
                if e["from_fp"] == e["to_fp"]:
                    out.append(f"{at}: from_fp and to_fp are equal")
            else:
                if not isinstance(e["roadmap"], str) or not e["roadmap"]:
                    out.append(f"{at}: roadmap {e['roadmap']!r} is not a roadmap id")
                if not isinstance(e["sections"], int) or isinstance(e["sections"], bool) or e["sections"] < 1:
                    out.append(f"{at}: sections {e['sections']!r} is not a positive count")
                if not isinstance(e["digest"], str) or not DIGEST_HEX.fullmatch(e["digest"]):
                    out.append(f"{at}: digest {e['digest']!r} is not 64 lower-case hex digits")
    return out


def entries(records: dict[str, dict]) -> list[tuple[tuple[str, str, int], dict]]:
    """Every entry of the record files, as ((file, table, number in its table), entry)."""
    return [((where, t, n), e) for where, record in sorted(records.items()) for t in ("section", "roadmap")
            for n, e in enumerate(record.get(t, []), 1)]


def entry_text(table: str, fields: list[tuple[str, object]]) -> str:
    rows = [f"{k} = {gu.toml_string(v) if isinstance(v, str) else v}" for k, v in fields]
    return "\n".join([f"[[{table}]]", *rows])


def classify(changes: list[Change], records: dict[str, dict], added: set[str]) -> tuple[dict, list[str]]:
    """Each change's kind by its transition, or None when no entry classifies it; and the problems: a change that
    entries classify both ways, a bulk entry whose `sections` is wrong, an entry of a file in `added`
    that classifies nothing, one of an earlier rule aside. The records have no `record_problems`."""
    problems, kinds, used = [], {}, set()

    def kind_of(found: list, what: str) -> str | None:
        used.update(at for at, _e in found)
        named = {e["kind"] for _at, e in found}
        if len(named) > 1:
            problems.append(f"{what} is classified both editorial and strengthened, in "
                            + ", ".join(sorted({at[0] for at, _e in found})))
        return named.pop() if len(named) == 1 else None

    by_transition, bulk = collections.defaultdict(list), collections.defaultdict(list)
    for at, e in entries(records):
        if e["fp_rule"] != gg.FP_RULE:
            continue
        if at[1] == "section":
            by_transition[(e["key"], e["from_fp"], e["to_fp"])].append((at, e))
        else:
            bulk[(e["roadmap"], e["digest"])].append((at, e))
    rest = collections.defaultdict(list)
    for c in changes:
        found = by_transition.get(c.transition, [])
        kinds[c.transition] = kind_of(found, f"`{c.key}` {c.from_fp} → {c.to_fp}")
        if not found:
            rest[c.rid].append(c)
    for rid, cs in rest.items():
        digest = bulk_digest(cs)
        found = bulk.get((rid, digest), [])
        kind = kind_of(found, f"the set of {len(cs)} sections of {rid} with digest {digest[:12]}…")
        for at, e in found:
            if e["sections"] != len(cs):
                problems.append(f"{at[0]}: the [[roadmap]] entry for {rid} says sections = {e['sections']}; "
                                f"its digest is of {len(cs)}")
        for c in cs:
            kinds[c.transition] = kind
    for at, e in entries(records):
        if at[0] in added and at not in used and e["fp_rule"] == gg.FP_RULE:
            problems.append(f"{at[0]}: an entry this change adds classifies nothing in it: {pretty(at[1], e)}")
    return kinds, problems


def pretty(table: str, e: dict) -> str:
    if table == "section":
        return f"[[section]] {e.get('key')} {e.get('from_fp')} → {e.get('to_fp')}"
    return f"[[roadmap]] {e.get('roadmap')} digest {e.get('digest')}"


def file_name(unclassified: list[Change]) -> str:
    """A name for the record file of `unclassified`: its first roadmap and a hash of its changes."""
    first = min(c.rid for c in unclassified)
    return f"{WHERE}/{first}-{bulk_digest(unclassified)[:8]}.toml"


def suggestions(unclassified: list[Change]) -> list[str]:
    """The entries that would classify `unclassified`, by roadmap: one `[[section]]` per section when a
    roadmap has few, and one `[[roadmap]]` entry for all of a roadmap's. Their kind is a placeholder that
    the check refuses, so that only an author's choice classifies anything."""
    out = ["", f"To record them, write a new file, such as {file_name(unclassified)}, with these entries, "
           "and replace each kind with \"editorial\" if what must be proved is unchanged, or "
           "\"strengthened\" if the section now requires more or lost a result it rested on:"]
    by_rid = collections.defaultdict(list)
    for c in unclassified:
        by_rid[c.rid].append(c)
    for rid, cs in sorted(by_rid.items()):
        if len(cs) <= SHOWN_PER_ROADMAP:
            for c in cs:
                out += ["", entry_text("section", [("key", c.key), ("from_fp", c.from_fp), ("to_fp", c.to_fp),
                                                   ("fp_rule", gg.FP_RULE), ("kind", KIND_PLACEHOLDER)])]
            out += ["", f"or, for these {len(cs)} sections of {rid} at once:" if len(cs) > 1 else
                    f"or, as an entry for {rid}:"]
        out += ["", entry_text("roadmap", [("roadmap", rid), ("kind", KIND_PLACEHOLDER), ("fp_rule", gg.FP_RULE),
                                           ("sections", len(cs)), ("digest", bulk_digest(cs))])]
    out += ["", "A [[roadmap]] entry covers exactly the sections it was computed for: after adding [[section]] "
            "entries for some of them, run this again for the rest's."]
    return out


def against(base: str) -> int:
    raw, now, problems = read_records(ROOT)
    for where, record in now.items():
        problems += record_problems(where, record)
    with tempfile.TemporaryDirectory() as tmp:
        old_root = pathlib.Path(tmp)
        gg.checkout_at(ROOT, base, old_root, lists=True)
        had, _then, _p = read_records(old_root)
        old, new = gg.GoalTree(old_root, strict=False), gg.GoalTree(ROOT, strict=False)
        changes = fingerprint_changes(old, new)
        moved = moved_items(old, new, base)
    for where, data in sorted(had.items()):
        if raw.get(where) != data:
            problems.append(f"{where}: the change {'edits' if where in raw else 'removes'} a record file {base} "
                            "has; a record file is never changed once it has landed")
    if problems:
        for p in problems + moved:
            print(f"ERROR: {p}")
        print(f"\ncheck_fingerprint_changes: {len(changes)} sections change fingerprint against {base}; "
              f"none is read as classified until the record files are fixed.")
        return 1
    added = set(raw) - set(had)
    kinds, problems = classify(changes, now, added)
    for at, e in entries(now):
        if at[0] in added and e["fp_rule"] != gg.FP_RULE:
            print(f"IGNORED: {at[0]}: an entry of fingerprint rule {e['fp_rule']}, which classifies nothing under "
                  f"rule {gg.FP_RULE}: {pretty(at[1], e)}")
    unclassified = [c for c in changes if kinds.get(c.transition) is None]
    shown, hidden = collections.Counter(), collections.Counter()
    for c in sorted(unclassified, key=lambda c: (c.readme, c.line)):
        # a conventions edit alters every section of a roadmap; the job summary holds about 1 MB
        if shown[c.rid] >= SHOWN_PER_ROADMAP and not c.reassigned:
            hidden[c.rid] += 1
            continue
        shown[c.rid] += 1
        print(f"UNCLASSIFIED: {c.readme}:{c.line}: {c.key}: fp {c.from_fp} → {c.to_fp} ({', '.join(c.parts)})"
              + (f"; the id now names another section, {c.reassigned}" if c.reassigned else "")
              + (f"; line{'s' if len(c.shared) > 1 else ''} {', '.join(map(str, c.shared))} "
                 f"ha{'ve' if len(c.shared) > 1 else 's'} the key too" if c.shared else ""))
    for rid, n in sorted(hidden.items()):
        print(f"UNCLASSIFIED: … and {n} more section{'' if n == 1 else 's'} of {rid}")
    for p in problems + moved:
        print(f"ERROR: {p}")
    if unclassified:
        print("\n".join(suggestions(unclassified)))
    counts = collections.Counter(kinds.get(c.transition) for c in changes)
    roadmaps = len({c.rid for c in changes})
    print(f"\ncheck_fingerprint_changes: {len(changes)} section{'' if len(changes) == 1 else 's'} of {roadmaps} "
          f"roadmap{'' if roadmaps == 1 else 's'} change fingerprint against {base}: {counts['editorial']} editorial, "
          f"{counts['strengthened']} strengthened, {len(unclassified)} unclassified; "
          f"{len(problems)} problem{'' if len(problems) == 1 else 's'} with the record files"
          + (f"; {len(moved)} item{'' if len(moved) == 1 else 's'} that a goal moves to another line of "
             f"{'its' if len(moved) == 1 else 'their'} key" if moved else "") + ".")
    return 1 if unclassified or problems or moved else 0


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(prog=f"python3 {SCRIPT}",
                                description="Check that the sections a change alters are classified.")
    p.add_argument("--base", metavar="REV", required=True, help="the commit the change is compared with")
    args = p.parse_args(argv)
    start = time.monotonic()
    try:
        status = against(args.base)
    except gg.GoalError as e:
        print(f"error: {e}", file=sys.stderr)
        return 1
    print(f"({time.monotonic() - start:.0f} s)")
    return status


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
