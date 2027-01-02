#!/usr/bin/env python3
"""Carry records made under an earlier fingerprint rule over to the current one.

    python3 .github/scripts/convert_fingerprints.py --write NAME < RECORDS
    python3 .github/scripts/convert_fingerprints.py --check

A credit, a target marker or an assessment names the text it judged by a fingerprint and its rule
(`section_fingerprints.py`), and a fingerprint of one rule says nothing about one of another. RECORDS has
one line per record, `KEY FP ROADMAP_COMMIT`: the section, the rule 1 fingerprint the record names, its
first 12 digits or more of them, and the commit of this repository it was made against, which every such
record carries. The section's text is read at that commit, its rule 1 fingerprint must begin with every
digit given, and the rule 2 fingerprint and context digest of the same text go into a new record file,
`goals/fingerprint-changes/NAME.toml`, which names each fingerprint by its first 12 digits:

    [[conversion]]
    key = "BelyiMaps.1.1"
    from_rule = 1
    from_fp = "4d5817d3a06c"
    to_rule = 2
    to_fp = "<12 hex digits>"
    context = "<opening>/<layer>"
    roadmap_commit = "<40 hex digits>"

The changes recorded under rule 1 carry over with them, from the commit that landed the record file: the
text each `strengthened` entry ends at is converted, so that the entry still cuts off what landed for an
earlier text, and so is each text that `editorial` entries lead to from a record's.

A line is refused, by name, when what it names is not a commit of this repository, when no text of the
section there has that fingerprint, or when a change classified `strengthened` starts from it: some
strengthened a section through its shared text, which a conversion would undo. Each line is held to its own
commit, also when an earlier file or another line converts its text already; what an earlier file converts
gets no second entry. A later text that only refused lines lead to is not converted either, since that
would carry their records over. A refused record is not lost: `section_state` reports a record that no
conversion covers as due for an audit. The exit status is 1 when any line is refused; the rest are written.

`--check` computes every conversion of the record files again from its `roadmap_commit`; one whose
commit this repository lacks is a failure too, so run it in a full clone.
"""

from __future__ import annotations

import argparse
import collections
import pathlib
import re
import subprocess
import sys
import tempfile

import check_fingerprint_changes as cf
import gen_goals as gg

FROM_RULE, TO_RULE = 1, 2
LINE = re.compile(r"(\S+)\s+([0-9a-f]{12,64})\s+([0-9a-f]{40})")


def texts_at(root: pathlib.Path, commit: str, keys) -> dict[str, dict[str, set[tuple[str, str]]]]:
    """key -> {whole rule 1 fingerprint: {(rule 2 fingerprint, context digest)}} at `commit`, for each of
    `keys`: more than one fingerprint when lines of a README share the key, and none for a key it does not
    define."""
    out: dict[str, dict[str, set[tuple[str, str]]]] = {key: collections.defaultdict(set) for key in keys}
    # the hash of a tree or a tag names files too, but no commit that a record was made against
    if subprocess.run(["git", "-C", str(root), "cat-file", "-t", commit], capture_output=True,
                      text=True).stdout.strip() != "commit":
        raise gg.GoalError("not a commit of this repository")
    with tempfile.TemporaryDirectory() as tmp:
        gg.checkout_at(root, commit, pathlib.Path(tmp), lists=True)
        tree = gg.GoalTree(pathlib.Path(tmp), strict=False)
        first = gg.Fingerprints(pathlib.Path(tmp), FROM_RULE)
        by_id = collections.defaultdict(list)
        for rm in [*tree.roadmaps.values(), *tree.shadowed.values()]:
            by_id[tree.id_of[rm]].append(rm)
        wanted = collections.defaultdict(list)
        for key in keys:
            for rm in by_id.get(key.partition(".")[0], ()):
                wanted[rm].append(key)
        for rm, of in wanted.items():
            titles = gg.assignable_titles(rm)
            if any(key.partition(".")[2] not in titles for key in of):     # an id only a citation names
                titles = gg.assignable_titles(rm, gg.named_ids(tree, [rm])[rm])
            for key in of:
                for u, _title, _ids in titles.get(key.partition(".")[2], {}).values():
                    out[key][first(u)].add(
                        (tree.fingerprint(u)[:gg.FP_SHOWN], tree.fingerprint.context(u)))
    return out


def named(texts: dict[str, set[tuple[str, str]]], fp: str) -> set[tuple[str, str]]:
    """What the texts of one section (`texts_at`) whose rule 1 fingerprint begins with the digits `fp` have."""
    return set().union(*(found for whole, found in texts.items() if whole.startswith(fp)))


def rule_changes(records: dict[str, dict]) -> tuple[dict, dict, dict, set[str]]:
    """The changes recorded under rule 1: (key, from_fp) -> the to_fps of its editorial `[[section]]` entries;
    (key, from_fp) -> the (to_fp, file) of its strengthened ones; (key, to_fp) -> a file with such an entry;
    and the roadmaps with a strengthened `[[roadmap]]` entry, whose sections cannot be read from it."""
    editorial, strengthened = collections.defaultdict(set), collections.defaultdict(list)
    ends: dict[tuple[str, str], str] = {}
    bulk = set()
    for (where, table, _n), e in cf.entries(records):
        if e["fp_rule"] != FROM_RULE:
            continue
        if table == "roadmap":
            if e["kind"] == "strengthened":
                bulk.add(e["roadmap"])
            continue
        ends[e["key"], e["to_fp"]] = where
        if e["kind"] == "editorial":
            editorial[e["key"], e["from_fp"]].add(e["to_fp"])
        else:
            strengthened[e["key"], e["from_fp"]].append((e["to_fp"], where))
    return editorial, strengthened, ends, bulk


def landed_at(root: pathlib.Path, where: str) -> str | None:
    """The commit of the first-parent history of `HEAD` that added the file `where`."""
    got = subprocess.run(["git", "-C", str(root), "log", "--first-parent", "-m", "--diff-filter=A", "--format=%H",
                          "HEAD", "--", where], capture_output=True, text=True)
    return got.stdout.split()[-1] if got.returncode == 0 and got.stdout.strip() else None


def carried(key: str, fp: str, editorial: dict) -> list[str]:
    """`fp` and every later fingerprint that editorial changes lead from it to."""
    seen, todo = [], [fp]
    while todo:
        at = todo.pop()
        if at not in seen:
            seen.append(at)
            todo += sorted(editorial.get((key, at), ()))
    return seen


def convert(root: pathlib.Path, wanted: list[tuple[str, str, str]],
            records: dict[str, dict]) -> tuple[list[dict], list[str]]:
    """The conversions that `records` lacks, of the records `wanted`, (key, fp, commit), and of the texts
    that rule 1 changes end at; and the refusals. An `fp` of `wanted` may have more digits than the
    `FP_SHOWN` that a conversion keeps: each is held to the text's fingerprint. Every record of `wanted` is
    refused or found at its own commit, whatever converts its text."""
    editorial, strengthened, ends, bulk = rule_changes(records)
    have = {(e["key"], e["from_fp"]) for r in records.values() for e in r.get("conversion", [])
            if (e["from_rule"], e["to_rule"]) == (FROM_RULE, TO_RULE)}
    refused, onward = [], set()
    lines, by_commit = set(), collections.defaultdict(set)
    for key, fp, commit in sorted(set(wanted)):
        texts = carried(key, fp[:gg.FP_SHOWN], editorial)
        files = [f for t in texts for _to, f in strengthened.get((key, t), ())]
        if files:
            refused.append(f"{key} {fp}: strengthened since, by {', '.join(files)}")
        elif key.partition(".")[0] in bulk:
            refused.append(f"{key} {fp}: a [[roadmap]] entry strengthened sections of the roadmap; whether this "
                           "is one cannot be read from it")
        else:
            lines.add((key, fp, commit))
            by_commit[commit].add((key, fp))
            onward |= {(key, t) for t in texts[1:]}
    # what a text strengthened again ends at is converted, and that text is not
    keep = {(key, to) for (key, _f), rows in strengthened.items() for to, _w in rows
            if not any((key, t) in strengthened for t in carried(key, to, editorial))}
    onward |= keep
    commits = {where: landed_at(root, where) for where in {ends[t] for t in onward - have}}
    for text in onward - have:
        if commits[ends[text]] is None:
            refused.append(f"{' '.join(text)}: {ends[text]} has not landed")
        else:
            by_commit[commits[ends[text]]].add(text)

    rows, right = {}, set()
    for commit, of in sorted(by_commit.items()):
        # a text converted already is looked up again for a line, which names this commit, and for nothing else
        done = have | rows.keys()
        of = {(key, fp) for key, fp in of if (key, fp, commit) in lines or (key, fp) not in done}
        try:
            texts = texts_at(root, commit, {key for key, _fp in of}) if of else {}
        except gg.GoalError as e:
            refused += [f"{key} {fp}: {commit} cannot be read: {e}" for key, fp in sorted(of)]
            continue
        for key, fp in sorted(of):
            found = named(texts[key], fp)
            if len(found) != 1:
                refused.append(f"{key} {fp}: " + ("two texts have" if found else "no text of the section has")
                               + f" it at {commit}")
                continue
            [(to, context)] = found
            text = key, fp[:gg.FP_SHOWN]
            if (key, fp, commit) in lines:
                right.add(text)
            if text not in have:
                rows.setdefault(text, {"key": key, "from_rule": FROM_RULE, "from_fp": text[1], "to_rule": TO_RULE,
                                       "to_fp": to, "context": context, "roadmap_commit": commit})
    # a text that only refused lines lead to stays unconverted: its row would carry their records over
    for key, fp in right:
        keep |= {(key, t) for t in carried(key, fp, editorial)}
    return [rows[k] for k in sorted(rows) if k in keep], refused


def check(root: pathlib.Path, records: dict[str, dict]) -> list[str]:
    """What is wrong with the conversions of `records`, each computed again."""
    out, by_commit = [], collections.defaultdict(list)
    for where, record in records.items():
        for n, e in enumerate(record.get("conversion", []), 1):
            by_commit[e["roadmap_commit"]].append((f"{where}: [[conversion]] #{n} ({e['key']})", e))
    for commit, of in sorted(by_commit.items()):
        try:
            texts = texts_at(root, commit, {e["key"] for _at, e in of})
        except gg.GoalError as e:
            out += [f"{at}: {commit} cannot be read: {e}" for at, _e in of]
            continue
        out += [f"{at}: {commit} gives {sorted(named(texts[e['key']], e['from_fp']))}, not "
                f"{(e['to_fp'], e['context'])}" for at, e in of
                if named(texts[e["key"]], e["from_fp"]) != {(e["to_fp"], e["context"])}]
    return out


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(description="Convert records of fingerprint rule 1 to rule 2.")
    mode = p.add_mutually_exclusive_group(required=True)
    mode.add_argument("--write", metavar="NAME", help=f"the record file to write, {cf.WHERE}/NAME.toml")
    mode.add_argument("--check", action="store_true", help="compute every recorded conversion again")
    args = p.parse_args(argv)
    _raw, records, problems = cf.read_records(gg.ROOT)
    for where, record in records.items():
        problems += cf.record_problems(where, record)
    if args.check:
        problems = problems or check(gg.ROOT, records)
        for line in problems:
            print(f"ERROR: {line}")
        count = sum(len(r.get("conversion", [])) for r in records.values())
        print(f"convert_fingerprints: {count} conversions, {len(problems)} problems")
        return bool(problems)
    path = gg.ROOT / cf.WHERE / f"{args.write}.toml"
    if problems or path.exists() or not cf.FILE_NAME.fullmatch(path.name):
        print("\n".join(problems) or f"{cf.WHERE}/{path.name}: not a name for a new record file", file=sys.stderr)
        return 2
    wanted, refused = [], []
    for line in filter(None, map(str.strip, sys.stdin)):
        m = LINE.fullmatch(line)
        if m:
            wanted.append(m.groups())
        else:
            refused.append(f"{line}: not `KEY FP ROADMAP_COMMIT`")
    rows, more = convert(gg.ROOT, wanted, records)
    for line in refused + more:
        print(f"REFUSED: {line}")
    if rows:
        path.write_text("# Written by .github/scripts/convert_fingerprints.py.\n\n" + "\n\n".join(
            cf.entry_text("conversion", list(row.items())) for row in rows) + "\n", encoding="utf-8")
    print(f"convert_fingerprints: {len(wanted)} records, {len(rows)} conversions written, "
          f"{len(refused + more)} refused")
    return bool(refused + more)


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
