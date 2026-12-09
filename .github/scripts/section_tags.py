#!/usr/bin/env python3
"""Assign and check the section tags of the roadmaps' READMEs.

A README is divided into units: sections (`### 3.2 Title`), layers (`## Layer 3: Title`) and a few
bold labels (`**1.2 Title.**`), the structural units of `gen_umbrella.py` (`Roadmap.units`). When a
README is divided anew, the numbers of its units move. A section tag is a permanent name for a unit,
which stays with it whatever its number.

- A tag is six characters: a digit from 2 to 9, then five of `23456789bcdfghjkmnpqrstvwxz`, at least
  one of them a letter, so that no number is a tag (no vowel, no `0`, `1` or `l`, lower case, since
  GitHub lowercases anchor ids): `gen_umbrella.SECTION_TAG`.
- A unit carries its tag as an anchor `<a id="TAG"></a>` on the line that defines it: glued to the
  last character of a heading's text (`### 3.2 Title<a id="7k2qxb"></a>`, before a closing run of
  `#`), so that the heading's text, and GitHub's own anchor for it, do not change; right after the
  closing `**` of a bold label (`**1.2 Title.**<a id="7k2qxb"></a> Text`).
- `gen_umbrella.strip_tags` removes these anchors and nothing else: the README as it would be written
  without tags, line for line. A tool that parses or hashes a README reads `strip_tags` of it.
- The tag of a unit is derived from its roadmap's name, its kind, its id and its title (`normal_title`)
  when it is tagged (`derive`). Once given, a tag is only a string: nothing derives it again.

    python3 .github/scripts/section_tags.py assign PATH ... | --all
    python3 .github/scripts/section_tags.py check [--base REV] [--all-problems]
    python3 .github/scripts/section_tags.py where TAG ...
    python3 .github/scripts/section_tags.py strip PATH

A PATH is a README or a directory, which stands for every roadmap's README in it; `--all` stands for
every roadmap under TauCetiRoadmap/. `assign` anchors each structural unit that has no anchor (it never
writes under Completed/), except a unit whose anchor would be wrong (`skip_reason`), which it lists.
`check` exits 1 with one line `path:line: message` per problem (`Tags.check`), else 0 with a summary;
with `--base REV` it also compares the tree with the commit REV (`compare`), and fails only on what REV
does not have, unless `--all-problems`. `where` says where a tag is, `strip` prints a README without
its tags.

A tag whose unit's content is deleted, or whose unit is merged into another, is retired: listed, one
per line, in `.github/scripts/retired_section_tags.txt`, and never given again.
`.github/scripts/README.md` sets out the rules for moving, splitting, merging and retiring.

The commands work on `Tags`, an in-memory tree (README paths to texts); `main` reads and writes the
files. The script reads only this checkout and, for `--base`, the commit REV of its repository,
through `git ls-tree` and `git show`, without a checkout. It needs Python 3.11 or later.
"""

from __future__ import annotations

import argparse
import collections
import hashlib
import pathlib
import re
import subprocess
import sys
import unicodedata
from typing import Callable, Iterable, NamedTuple

sys.dont_write_bytecode = True      # importing the generator writes no `__pycache__` into the repository
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import gen_umbrella as gen  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parents[2]
SCRIPT = ".github/scripts/section_tags.py"
RETIRED = ".github/scripts/retired_section_tags.txt"
FIRST = "23456789"                         # the first character of a tag
REST = "23456789bcdfghjkmnpqrstvwxz"       # each of the five others
TAG = gen.SECTION_TAG_PATTERN
RETIRED_LINE = re.compile(r"(" + TAG + r")(?:\s*->\s*(" + TAG + r"))?")
EMPHASIS = re.compile(r"\*+|(?<!\w)_+|_+(?!\w)")
# the starts of blocks as CommonMark reads them (`code_lines`), on a line whose tabs are expanded, from
# the column where the containers that the line goes on in end
BLOCK_START = frozenset(">#*-_=`~<+0123456789")       # the characters a block other than a paragraph opens with
QUOTE_MARK = re.compile(r" {0,3}> ?")
ITEM_MARK = re.compile(r" {0,3}(?:[-*+]|(\d{1,9})[.)])(?= |$)")
FENCE_MARK = re.compile(r" {0,3}(`{3,}(?=[^`]*$)|~{3,})")
FENCE_END = re.compile(r" {0,3}(`{3,}|~{3,}) *$")
ONE_LINE_BLOCK = re.compile(r" {0,3}(?:#{1,6}(?: |$)|(?:(?:\* *){3,}|(?:- *){3,}|(?:_ *){3,})$)")  # heading, rule
SETEXT_LINE = re.compile(r" {0,3}(?:=+|-+) *$")
HTML_TAG = (r"(?:<[A-Za-z][A-Za-z0-9-]*(?:\s+[A-Za-z_:][A-Za-z0-9_.:-]*"
            r"(?:\s*=\s*(?:[^\s\"'=<>`]+|'[^']*'|\"[^\"]*\"))?)*\s*/?>|</[A-Za-z][A-Za-z0-9-]*\s*>)")
HTML_BLOCK = [   # how an HTML block starts, what ends it (None: a blank line), whether it may interrupt a paragraph
    (re.compile(r"<(?:script|pre|style|textarea)(?:\s|>|$)", re.I),
     re.compile(r"</(?:script|pre|style|textarea)>", re.I), True),
    (re.compile(r"<!--"), re.compile(r"-->"), True),
    (re.compile(r"<\?"), re.compile(r"\?>"), True),
    (re.compile(r"<![A-Za-z]"), re.compile(r">"), True),
    (re.compile(r"<!\[CDATA\["), re.compile(r"\]\]>"), True),
    (re.compile(r"</?(?:address|article|aside|base|basefont|blockquote|body|caption|center|col|colgroup|dd|details|"
                r"dialog|dir|div|dl|dt|fieldset|figcaption|figure|footer|form|frame|frameset|h[1-6]|head|header|hr|"
                r"html|iframe|legend|li|link|main|menu|menuitem|nav|noframes|ol|optgroup|option|p|param|search|"
                r"section|summary|table|tbody|td|tfoot|th|thead|title|tr|track|ul)(?:\s|/?>|$)", re.I), None, True),
    (re.compile(HTML_TAG + r"\s*$"), None, False),
]
PROSE = "a bold label inside running prose (the line before it is text, and it is no list item)"


def anchor(tag: str) -> str:
    return f'<a id="{tag}"></a>'


class Anchor(NamedTuple):
    """An anchor of the tag syntax: its line, its offsets in the README's text, and its tag."""
    line: int
    start: int
    end: int
    tag: str


class Problem(NamedTuple):
    """A problem of `check`: where it is, what it says, and what it is, whatever the lines around it
    (`key`, which `compare` matches against the problems of the base)."""
    path: str
    line: int
    message: str
    key: tuple = ()


def order(p: Problem) -> tuple[str, int, str]:
    """The order in which problems are printed."""
    return p.path, p.line, p.message


def anchors_in(text: str) -> list[Anchor]:
    out, line, last = [], 1, 0
    for m in gen.TAG_ANCHOR.finditer(text):
        line += text.count("\n", last, m.start())
        last = m.start()
        out.append(Anchor(line, m.start(), m.end(), m.group(1)))
    return out


# --- titles and tags ---------------------------------------------------------------------------------

def written_title(line: str, unit: gen.Unit) -> str:
    """The title of a unit as its line writes it: the text of its heading, or of its bold label between
    the `**`, after its own id and the keyword before it (`Layer`, `Section`, `§`; as
    `gen_umbrella.find_definition` reads it), without the separators around it (` :.—–-`). A heading
    or a label that is an id alone has no title: the text after a label is not its title."""
    if unit.how == "heading":
        label = gen.HEADING.match(line).group(2)
    else:
        label = gen.BOLD.match(line).group(1)
    kind, ident = unit.own
    m = gen._id_at_start(label, ident, kind == "layer", False)
    if m is None and kind != "layer":
        m = gen._id_at_start(label, ident, False, True)
    return label.lstrip()[m.end():].strip(" :.—–-") if m else ""


def normal_title(title: str) -> str:
    """A title as it is compared and hashed: without Markdown emphasis (`*`, and `_` at the edge of a
    word), without the separators around it, lower-cased, each run of white space one space."""
    return " ".join(EMPHASIS.sub("", title).strip(" :.—–-").lower().split())


def derive(name: str, kind: str, ident: str, title: str, counter: int) -> str:
    """The `counter`-th derivation of the tag of the unit `ident`, of kind `kind` (`section`,
    `layer`) and with the normalised title `title` (`normal_title`, "" for none), of the roadmap
    `name`: the SHA-256 digest of the UTF-8 bytes of the five, the counter in decimal, joined by NUL
    bytes (`Alpha\\0section\\01.2\\0second\\00` for the first derivation of Alpha's `### 1.2 Second`),
    read as a big-endian integer n. The first character is `FIRST[n % 8]`; then n becomes n // 8, and
    each of the five others in turn is `REST[n % 27]`, n becoming n // 27. The result may have no
    letter; `fresh_tag` derives again then."""
    digest = hashlib.sha256("\0".join((name, kind, ident, title, str(counter))).encode("utf-8")).digest()
    n = int.from_bytes(digest, "big")
    out = FIRST[n % 8]
    n //= 8
    for _ in range(5):
        out += REST[n % 27]
        n //= 27
    return out


def fresh_tag(name: str, kind: str, ident: str, title: str, taken: set[str],
              derive: Callable[[str, str, str, str, int], str] = derive) -> str:
    """The tag of a unit: its first derivation (`derive`, counter 0, 1, ...) that has a letter and is
    not taken."""
    for counter in range(10000):
        tag = derive(name, kind, ident, title, counter)
        if gen.SECTION_TAG.fullmatch(tag) and tag not in taken:
            return tag
    raise RuntimeError(f"no free tag for {name} {kind} {ident} in 10000 derivations")


# --- where an anchor goes, and where it would be wrong -----------------------------------------------

def anchor_column(line: str, how: str) -> int | None:
    """Where the anchor of a unit goes in the line that defines it: right after the last character of a
    heading's text (`gen_umbrella.HEADING`), or of the closing `**` of a bold label
    (`gen_umbrella.BOLD`); None when the line is no heading or bold label."""
    m = (gen.HEADING if how == "heading" else gen.BOLD).match(line)
    return None if m is None else m.end(2) if how == "heading" else m.end(1) + 2


def code_spans(line: str) -> list[tuple[int, int]]:
    """The code spans of a line, as offsets from the first backtick to after the last: a run of
    backticks opens one, closed by the next run of the same length (CommonMark)."""
    runs = [(m.start(), m.end()) for m in re.finditer(r"`+", line)]
    spans, k = [], 0
    while k < len(runs):
        a, b = runs[k]
        close = next((j for j in range(k + 1, len(runs)) if runs[j][1] - runs[j][0] == b - a), None)
        if close is None:
            k += 1
            continue
        spans.append((a, runs[close][1]))
        k = close + 1
    return spans


def math_spans(line: str) -> list[tuple[int, int]]:
    """The spans of inline math `$…$` of a line, outside code spans; an escaped `\\$` opens none."""
    code = code_spans(line)
    dollars = [m.start() for m in re.finditer(r"(?<!\\)\$", line) if not any(a <= m.start() < b for a, b in code)]
    return [(dollars[k], dollars[k + 1] + 1) for k in range(0, len(dollars) - 1, 2)]


def punctuation(c: str) -> bool:
    """A Unicode punctuation or symbol character, as CommonMark's rules for emphasis count them."""
    return unicodedata.category(c)[0] in "PS"


def indent(line: str) -> int:
    """The columns of white space a line starts with, a tab counting to the next multiple of four."""
    col = 0
    for c in line:
        if c == " ":
            col += 1
        elif c == "\t":
            col += 4 - col % 4
        else:
            break
    return col


def code_lines(lines: list[str]) -> set[int]:
    """The lines (numbered from 1) of the indented code blocks of a README, as CommonMark reads its
    block structure line by line, a tab counting to the next multiple of four columns (`indent`):
    - The containers are list items and block quotes. A list item opens at a marker (`-`, `+`, `*`, or
      one to nine digits and `.` or `)`) indented less than four columns and followed by a space or the
      end of the line; its content column is after the spaces that follow the marker, or one column
      after the marker when five columns of space or more, or nothing, follow it. A line goes on in a
      list item when it is indented to its content column, or is blank and the item holds a block, and
      in a block quote when it has its `>`, indented less than four columns. A line closes the
      containers it does not go on in, unless it is a lazy continuation line.
    - A line indented four columns or more beyond the content column of the innermost container it
      goes on in opens an indented code block, unless a paragraph is open. The block goes on over blank
      lines to a further line indented so, and ends before the first line indented less; its blank
      lines at the end are not its own.
    - A heading, a thematic break, a fence (```` ``` ````, `~~~`), a quote and an HTML block other than
      a lone tag may interrupt a paragraph, and so may a list item with text after its marker that, if
      ordered, starts at 1. Inside a fence or an HTML block nothing is indented code and nothing opens
      a container; a fence ends at its closing fence or with its container.
    - A line that does not go on in every container, while a paragraph is open in the innermost one,
      continues that paragraph (a lazy continuation line), unless it opens a block where the containers
      it goes on in end. A line four columns or more beyond them opens none there, but it still ends the
      paragraph, and is code, when its text opens a block that may interrupt a paragraph where the
      paragraph stands: at the content column of the innermost item, any list item counting unless the
      line is four columns or more beyond the column where that item stands; or, when the line does not
      go on in a block quote, at the column of the outermost such quote, if the line is less than four
      columns beyond it.
    No unit stands in a block quote (a heading or a bold label does not start with `>`), but the quote
    decides whether the line after it continues a paragraph."""
    code: set[int] = set()
    stack: list[list] = []      # the open containers, outermost first: [">" or "item", width of its marks, holds a
                                # block, the column it stands in]
    leaf: list | None = None    # the open block of the innermost one: ["para"], ["code", its blank lines so far],
                                # ["fence", its run of backticks or tildes], ["html", what ends it]
    for no, line in enumerate(lines, 1):
        line = line.removesuffix("\r").expandtabs(4)
        pos = matched = 0
        for kind, width, holds, _col in stack:
            ind = indent(line[pos:])
            if kind == ">":
                m = QUOTE_MARK.match(line, pos)
                if m is None:
                    break
                pos = m.end()
            elif pos + ind == len(line):
                if not holds:
                    break
            elif ind >= width:
                pos += width
            else:
                break
            matched += 1
        whole = matched == len(stack)
        rest = line[pos:]
        ind = indent(rest)
        blank = ind == len(rest)
        if whole and leaf is not None and leaf[0] != "para":
            if leaf[0] == "fence":
                m = FENCE_END.match(rest)
                if m and m.group(1)[0] == leaf[1][0] and len(m.group(1)) >= len(leaf[1]):
                    leaf = None
                continue
            if leaf[0] == "html":
                if leaf[1] is not None or not blank:
                    if leaf[1] is not None and leaf[1].search(rest):
                        leaf = None
                    continue
                leaf = None
            elif blank:
                leaf[1].append(no)
                continue
            elif ind >= 4:
                code.update(leaf[1], (no,))
                leaf[1].clear()
                continue
            else:
                leaf = None
        para = leaf is not None and leaf[0] == "para"
        interrupts = whole and para               # the line may interrupt the open paragraph
        opened: list[list] = []
        block = None                              # the block the line opens: as `leaf`, or ["line"] for one line
        while True:
            rest = line[pos:]
            ind = indent(rest)
            blank = ind == len(rest)
            if ind >= 4:
                if not blank and not para:
                    block = ["code", []]
                    code.add(no)
                break
            if blank or rest[ind] not in BLOCK_START:
                break
            m = QUOTE_MARK.match(rest)
            if m:
                opened.append([">", 0, True, pos])
                pos += m.end()
                para = interrupts = False
                continue
            if ONE_LINE_BLOCK.match(rest) or interrupts and SETEXT_LINE.match(rest):
                block = ["line"]
                break
            m = FENCE_MARK.match(rest)
            if m:
                block = ["fence", m.group(1)]
                break
            html = rest[ind] == "<" and next((h[1:] for h in HTML_BLOCK if h[0].match(rest, ind)), None)
            if html and (html[1] or not para):
                block = ["line"] if html[0] is not None and html[0].search(rest) else ["html", html[0]]
                break
            m = ITEM_MARK.match(rest)
            after = rest[m.end():] if m else ""
            empty = indent(after) == len(after)
            if m and not (interrupts and (empty or m.group(1) is not None and int(m.group(1)) != 1)):
                width = m.end() + (1 if empty or indent(after) >= 5 else indent(after))
                opened.append(["item", width, not empty, pos])
                pos += len(rest) if empty else width
                para = interrupts = False
                continue
            break
        if not opened and block is None and para and not whole and not blank:
            q = next((i for i in range(matched, len(stack)) if stack[i][0] == ">"), len(stack))
            where = stack[q][3] if q < len(stack) else stack[-1][3] + stack[-1][1]
            items = [c[3] for c in stack[:q] if c[0] == "item"]
            col, top = pos + ind, rest[ind:]
            if ind < 4 or col - where >= 4 or not (
                    ONE_LINE_BLOCK.match(top) or FENCE_MARK.match(top) or QUOTE_MARK.match(top)
                    or any(may and start.match(top) for start, _end, may in HTML_BLOCK)
                    or ITEM_MARK.match(top) and not (items and col - items[-1] >= 4)):
                continue                          # a lazy continuation line
            block = ["code", []]                  # it ends the paragraph, and is code where it stands
            code.add(no)
        if opened and matched:
            stack[matched - 1][2] = True
        stack = stack[:matched] + opened
        if block is not None:
            leaf = None if block[0] == "line" else block
        elif blank:
            leaf = None
        elif opened or not whole or leaf is None:
            leaf = ["para"]
        if stack and (block is not None or not blank):
            stack[-1][2] = True
    return code


def skip_reason(lines: list[str], unit: gen.Unit, code: set[int]) -> str | None:
    """Why an anchor on the line of `unit` would be wrong, or None. `lines` are the README's lines
    without anchors, `code` the lines of its indented code blocks (`code_lines`).
    - A unit on a line of an indented code block, which shows the anchor as text.
    - A bold label that does not open a block: the line before it is text (neither blank nor absent,
      nor a heading or a code fence that ends a block), and the label is no list item. Such a line
      renders inside the paragraph above it, and is most often a bold id in running prose.
    - A shape whose rendering the anchor would change: a label closed by `***` (the anchor would split
      the delimiter), a label whose closing `**` lies inside a code span (the anchor would show as
      text) or inside `$…$` math, a closing `**` that closes nothing (escaped or after a space, where
      the anchor would sit inside the label's text; or after punctuation and before a letter or digit,
      where the anchor would make it close), a heading whose text ends in a backslash (which would
      escape the anchor)."""
    line = lines[unit.line - 1]
    if unit.line in code:
        return "the line is in an indented code block, which would show the anchor as text"
    if unit.how == "heading":
        text = gen.HEADING.match(line).group(2)
        if (len(text) - len(text.rstrip("\\"))) % 2:
            return "the heading's text ends in a backslash, which would escape the anchor"
        return None
    prev = lines[unit.line - 2] if unit.line > 1 else ""
    if prev.strip() and line.lstrip().startswith("**") and not gen.HEADING.match(prev) \
            and not gen.FENCE_CLOSE.match(prev):
        return PROSE + "; a blank line before it makes it a label"
    m = gen.BOLD.match(line)
    close = m.end(1)                     # where the closing `**` starts
    before, after = line[close - 1], line[close + 2:close + 3]
    if after == "*":
        return "the label closes with ***, which the anchor would split"
    if any(a < close < b for a, b in code_spans(line)):
        return "the closing ** of the label lies inside a code span"
    if any(a < close < b for a, b in math_spans(line)):
        return "the closing ** of the label lies inside $…$ math"
    if (len(line[:close]) - len(line[:close].rstrip("\\"))) % 2 or before.isspace():
        return "the closing ** of the label closes nothing"
    if punctuation(before) and after and not after.isspace() and not punctuation(after):
        return "the closing ** of the label closes nothing, and the anchor would make it close"
    return None


def read_retired(text: str) -> tuple[dict[str, str | None], dict[str, int], list[tuple[int, str, str]]]:
    """The retired tags of the file's text, each with the tag that replaced it (a line `TAG -> NEWTAG`)
    or None; the line of each; and the lines that are no retired tag, or retire one twice, as (line,
    message, the line's text)."""
    retired: dict[str, str | None] = {}
    lines: dict[str, int] = {}
    problems: list[tuple[int, str, str]] = []
    for no, line in enumerate(text.split("\n"), 1):
        line = line.split("#", 1)[0].strip()
        if not line:
            continue
        m = RETIRED_LINE.fullmatch(line)
        if m is None:
            problems.append((no, f"`{line}` is no tag", line))
        elif m.group(1) in retired:
            problems.append((no, f"{m.group(1)} is retired twice", line))
        else:
            retired[m.group(1)], lines[m.group(1)] = m.group(2), no
    return retired, lines, problems


def readme_texts(root: pathlib.Path) -> tuple[dict[str, str], dict[str, tuple[int, str]]]:
    """The text of every roadmap's README, as the file holds it, by its path relative to `root`:
    each `README.md` under TauCetiRoadmap/ (any depth) and under Completed/, except one right in
    either directory; and, for a file that is not valid UTF-8, which is read with replacement
    characters, the line of the first invalid byte and the problem."""
    readmes: dict[str, str] = {}
    invalid: dict[str, tuple[int, str]] = {}
    for top in (gen.ROADMAP_DIR, gen.COMPLETED_DIR):
        base = root / top
        if not base.is_dir():
            continue
        for path in sorted(base.rglob("README.md")):
            if path.parent == base or not path.is_file():
                continue
            rel = path.relative_to(root).as_posix()
            readmes[rel], problem = decode(path.read_bytes())
            if problem:
                invalid[rel] = problem
    return readmes, invalid


def decode(data: bytes) -> tuple[str, tuple[int, str] | None]:
    """The text of a file, and for one that is not valid UTF-8 the line of its first invalid byte and
    the problem."""
    try:
        return data.decode("utf-8"), None
    except UnicodeDecodeError as e:
        return data.decode("utf-8", "replace"), (data.count(b"\n", 0, e.start) + 1,
                                                 f"not valid UTF-8 ({e.reason}); assign leaves it alone")


def roadmap_path(path: str) -> bool:
    parts = path.split("/")
    return len(parts) >= 3 and parts[0] in (gen.ROADMAP_DIR, gen.COMPLETED_DIR) and parts[-1] == "README.md"


class Tags:
    """The READMEs of a tree, by path relative to the root (`TauCetiRoadmap/.../README.md`,
    `Completed/.../README.md`; any other path is ignored) to the text as the file holds it, with their
    section tags, the text of the list of retired tags, and the READMEs that are not valid UTF-8
    (`readme_texts`). A unit is what the generator says it is: each README is read on its own, through
    `strip_tags`, as a `gen_umbrella.Roadmap` named after its folder, and its units are its
    `Roadmap.units()`, by line, which are the lines of the file (the units of a README need no other
    README, so two roadmaps of one name stop nothing here). `reuse` is a tree whose roadmaps are taken
    over where the text is the same."""

    def __init__(self, readmes: dict[str, str], retired: str = "",
                 invalid: dict[str, tuple[int, str]] | None = None, reuse: Tags | None = None):
        self.text = {p: readmes[p] for p in sorted(readmes) if roadmap_path(p)}
        self.roadmap: dict[str, gen.Roadmap] = {}
        for path, text in self.text.items():
            if reuse is not None and reuse.text.get(path) == text:
                self.roadmap[path] = reuse.roadmap[path]
                continue
            parts = path.split("/")
            self.roadmap[path] = gen.Roadmap(parts[-2], parts[1], "/".join(parts[:-1]), gen.strip_tags(text),
                                             parts[0] == gen.COMPLETED_DIR)
        self.invalid = {p: v for p, v in (invalid or {}).items() if p in self.text}
        self.retired, self.retired_line, self.retired_syntax = read_retired(retired)
        self.anchors: dict[str, list[Anchor]] = {}
        self.anchored: dict[str, list[tuple[str, Anchor]]] = collections.defaultdict(list)   # tag -> its anchors
        for path, text in self.text.items():
            self.anchors[path] = anchors_in(text)
            for a in self.anchors[path]:
                self.anchored[a.tag].append((path, a))
        self._places: dict[str, list[tuple[str, int]]] = {}
        self._titles: dict[str, dict[str, list[tuple[str, gen.Unit]]]] = {}
        self._code: dict[str, set[int]] = {}

    def units(self, path: str) -> dict[int, gen.Unit]:
        return self.roadmap[path].units()

    def places(self, tag: str) -> list[tuple[str, int]]:
        """(README, line) of each unit that carries the tag: an anchor of it lies on the line that
        defines a structural unit, wherever on that line."""
        if tag not in self._places:
            self._places[tag] = sorted({(path, a.line) for path, a in self.anchored.get(tag, ())
                                        if a.line in self.units(path)})
        return self._places[tag]

    def carrier(self, tag: str) -> tuple[str, gen.Unit] | None:
        """The README and the unit that carry the tag, when exactly one unit does."""
        places = self.places(tag)
        return (places[0][0], self.units(places[0][0])[places[0][1]]) if len(places) == 1 else None

    def tags_on(self, path: str, line: int) -> list[str]:
        return [a.tag for a in self.anchors[path] if a.line == line]

    def line(self, path: str, no: int) -> str:
        """The line `no` of the README, without the anchors of tags."""
        return self.roadmap[path].readme.lines[no - 1]

    def code(self, path: str) -> set[int]:
        """The lines of the README's indented code blocks (`code_lines`), read once."""
        if path not in self._code:
            self._code[path] = code_lines(self.roadmap[path].readme.lines)
        return self._code[path]

    def skip(self, path: str, unit: gen.Unit) -> str | None:
        return skip_reason(self.roadmap[path].readme.lines, unit, self.code(path))

    def title(self, path: str, unit: gen.Unit) -> str:
        """The unit's title as written (`written_title`)."""
        return written_title(self.line(path, unit.line), unit)

    def name(self, path: str, unit: gen.Unit) -> str:
        """`Name §id Title` or `Name Layer k Title` of a structural unit, by its own id and its title."""
        title = self.title(path, unit)
        return f"{self.roadmap[path].name} {gen.label_of(*unit.own)}" + (f" {title}" if title else "")

    def titled(self, name: str) -> dict[str, list[tuple[str, gen.Unit]]]:
        """The units of the roadmaps named `name` (a completed one and an active one may share it), by
        their normalised title; the untitled ones aside."""
        if name not in self._titles:
            out = collections.defaultdict(list)
            for path, rm in self.roadmap.items():
                if rm.name == name:
                    for _line, u in sorted(self.units(path).items()):
                        title = normal_title(self.title(path, u))
                        if title:
                            out[title].append((path, u))
            self._titles[name] = out
        return self._titles[name]

    def readmes_in(self, path: str) -> list[str]:
        """The READMEs that a path names: a README, or a directory, which stands for every README in
        it (`""`: the root). A path that names none is an error (ValueError)."""
        p = path.strip("/")
        found = sorted(r for r in self.text if r == p or p in ("", ".") or r.startswith(p + "/"))
        if not found:
            raise ValueError(f"{path}: no roadmap's README")
        return found

    # --- assign ------------------------------------------------------------------------------------

    def assign(self, paths: Iterable[str], derive: Callable[[str, str, str, str, int], str] = derive
               ) -> tuple[dict[str, str], dict[str, int], list[tuple[str, int, str]], list[tuple[str, str]]]:
        """Anchor each structural unit of the READMEs `paths` that has no anchor on its line, with the
        tag `fresh_tag` gives it from its roadmap's name, its kind, its id and its normalised title; a
        tag is taken when an anchor anywhere in the tree has it, when it is retired or the replacement
        of a retired tag, or when this run gave it. Return the new text of each README changed, how
        many units it tagged in each, the units skipped (`skip_reason`) as (path, line, reason), and
        the READMEs refused, with the reason: one that is not valid UTF-8, and one whose text without
        tags would change. A README under Completed/ is never written: naming one is an error
        (ValueError)."""
        paths = list(paths)
        for p in paths:
            if p.startswith(gen.COMPLETED_DIR + "/"):
                raise ValueError(f"{p}: assign never writes under {gen.COMPLETED_DIR}/")
        taken = set(self.anchored) | set(self.retired) | {t for t in self.retired.values() if t}
        changed: dict[str, str] = {}
        counts: dict[str, int] = {}
        skipped: list[tuple[str, int, str]] = []
        refused: list[tuple[str, str]] = []
        for path in paths:
            if path in self.invalid:
                refused.append((path, "not valid UTF-8"))
                continue
            old, name = self.text[path], self.roadmap[path].name
            have = {a.line for a in self.anchors[path]}
            lines, count = old.split("\n"), 0
            for line, u in sorted(self.units(path).items()):
                if line in have:
                    continue
                reason = self.skip(path, u)
                if reason:
                    skipped.append((path, line, reason))
                    continue
                tag = fresh_tag(name, *u.own, normal_title(self.title(path, u)), taken, derive)
                taken.add(tag)
                col = anchor_column(lines[line - 1], u.how)
                lines[line - 1] = lines[line - 1][:col] + anchor(tag) + lines[line - 1][col:]
                count += 1
            if not count:
                continue
            new = "\n".join(lines)
            if gen.strip_tags(new) != gen.strip_tags(old):
                refused.append((path, "its text without tags would change"))
                continue
            changed[path], counts[path] = new, count
        return changed, counts, skipped, refused

    # --- check -------------------------------------------------------------------------------------

    def check(self) -> list[Problem]:
        """Every problem of the tree, in order, each with a key that names it whatever the lines around
        it (the tag, the README, the unit's id, or the text of its line):
        1. a tag carried by two units;
        2. an anchor on a line that defines no structural unit, on a unit that `assign` does not tag
           (a unit on a line of an indented code block is one), not where the syntax puts it on the line
           of its unit, or two anchors on one line;
        3. a retired tag that a unit carries;
        4. a line of the list of retired tags that is no tag, a tag retired twice, a replacement
           (`TAG -> NEWTAG`) that no unit carries and is not retired, a loop of replacements;
        5. a README that is not valid UTF-8."""
        found = [Problem(path, line, message, ("utf-8", path)) for path, (line, message) in self.invalid.items()]
        for tag in sorted(self.anchored):
            places = self.places(tag)
            if len(places) > 1:
                others = ", ".join(f"{p}:{n}" for p, n in places[1:])
                found.append(Problem(*places[0], f"tag {tag} is carried by {len(places)} units: here and {others}",
                                     ("two units", tag, tuple((p, self.units(p)[n].own) for p, n in places))))
            if places and tag in self.retired:
                found.append(Problem(*places[0], f"tag {tag} is retired, and a retired tag is never given again",
                                     ("retired", tag, tuple((p, self.units(p)[n].own) for p, n in places))))
        for path in self.text:
            found += self.anchor_problems(path)
        found += self.retired_problems()
        return sorted(found, key=order)

    def anchor_problems(self, path: str) -> list[Problem]:
        if not self.anchors[path]:
            return []
        text, units, out = self.text[path], self.units(path), []
        on_line = collections.defaultdict(list)
        for a in self.anchors[path]:
            on_line[a.line].append(a)
        for line, here in on_line.items():
            a, content = here[0], self.line(path, line)
            if len(here) > 1:
                tags = tuple(b.tag for b in here)
                out.append(Problem(path, line, f"{len(here)} anchors on one line ({', '.join(tags)})",
                                   ("anchors", path, tags, content)))
                continue
            if line not in units:
                note = ", in an indented code block, which shows it as text" if line in self.code(path) else ""
                out.append(Problem(path, line, f"anchor {a.tag} is on a line that defines no section or layer{note}",
                                   ("no unit", path, a.tag, content)))
                continue
            u = units[line]
            reason = self.skip(path, u)
            start, end = text.rfind("\n", 0, a.start) + 1, text.find("\n", a.start)
            src = text[start:a.start] + text[a.end:end if end >= 0 else len(text)]
            if reason:
                out.append(Problem(path, line, f"anchor {a.tag} is on a unit that assign does not tag: {reason}",
                                   ("skipped", path, a.tag, u.own, reason)))
            elif anchor_column(src, u.how) != a.start - start:
                where = ("glued to the last character of the heading's text" if u.how == "heading"
                         else "right after the closing ** of the label")
                out.append(Problem(path, line, f"anchor {a.tag} is not where it belongs, {where}",
                                   ("place", path, a.tag, u.own)))
        return out

    def retired_problems(self) -> list[Problem]:
        out = [Problem(RETIRED, no, message, ("retired list", text)) for no, message, text in self.retired_syntax]
        loops = set()
        for tag, new in sorted(self.retired.items()):
            if new is not None and new not in self.retired and not self.places(new):
                out.append(Problem(RETIRED, self.retired_line[tag], f"{tag} -> {new}: no unit carries {new}, "
                                                                    "and it is not retired", ("replacement", tag, new)))
            chain, t = [], tag
            while t in self.retired and t not in chain:
                chain.append(t)
                t = self.retired[t]
            if t in chain and frozenset(chain[chain.index(t):]) not in loops:
                cycle = chain[chain.index(t):]
                loops.add(frozenset(cycle))
                first = min(cycle, key=lambda c: self.retired_line[c])
                ring = cycle[cycle.index(first):] + cycle[:cycle.index(first)] + [first]
                out.append(Problem(RETIRED, self.retired_line[first], "the replacements loop: " + " -> ".join(ring),
                                   ("loop", frozenset(cycle))))
        return out

    def summary(self) -> str:
        units = tagged = 0
        for path in self.text:
            lines = self.units(path)
            units += len(lines)
            tagged += len({a.line for a in self.anchors[path]} & lines.keys())
        return f"Section tags valid: {units} units, {tagged} tagged; {len(self.text)} files"

    def where(self, tag: str) -> list[str]:
        """`TAG  path:line  Name §id  title` for each unit that carries the tag; `TAG  path:line  on a line
        that defines no unit` for an anchor elsewhere; else `TAG  retired` (with its replacement, if
        any) or `TAG  unknown`."""
        out = []
        for path, line in self.places(tag):
            u = self.units(path)[line]
            out.append(f"{tag}  {path}:{line}  {self.roadmap[path].name} {gen.label_of(*u.own)}  {self.title(path, u)}")
        out += [f"{tag}  {path}:{a.line}  on a line that defines no unit" for path, a in self.anchored.get(tag, ())
                if a.line not in self.units(path)]
        if tag in self.retired:
            out.append(f"{tag}  retired" + (f" -> {self.retired[tag]}" if self.retired[tag] else ""))
        return out or [f"{tag}  unknown"]


# --- the comparison with a base commit ------------------------------------------------------------

def compare(now: Tags, base: Tags, differ: set[str], rev: str
            ) -> tuple[list[Problem], list[Problem], list[str]]:
    """The problems of the tree `now` against the tree `base` of the commit `rev`, whose READMEs
    `differ` (changed, added or deleted) are the only ones not shared: the new problems, those that
    `base` already has, and the notes to confirm.
    - A problem of `Tags.check` is new unless `base` has it as well: one with the same key, as often as
      `base` has it.
    - A tag that a unit carries in `base` and no unit carries now, unless it is retired now.
    - A tag retired in `base` and not now.
    - A tag that left its section, or two tags that swapped sections (`left_sections`), and the notes."""
    had = collections.Counter(p.key for p in base.check())
    new, already = [], []
    for p in now.check():
        if had[p.key]:
            had[p.key] -= 1
            already.append(p)
        else:
            new.append(p)
    for path in sorted(differ & base.text.keys()):
        for a in base.anchors[path]:
            if a.line in base.units(path) and not now.places(a.tag) and a.tag not in now.retired:
                new.append(Problem(path, a.line, f"tag {a.tag}, which {base.name(path, base.units(path)[a.line])} "
                                                 f"carries at {rev}, is carried by no unit now: put the anchor back on "
                                                 "its unit, or, if the unit's content was deleted, retire the tag in "
                                                 f"{RETIRED}"))
    for tag in sorted(base.retired.keys() - now.retired.keys()):
        new.append(Problem(RETIRED, base.retired_line[tag], f"tag {tag} is retired at {rev} and not now: a retired "
                                                            "tag stays retired"))
    moved, notes = left_sections(now, base, differ, rev)
    return sorted(new + moved, key=order), already, notes


def left_sections(now: Tags, base: Tags, differ: set[str], rev: str) -> tuple[list[Problem], list[str]]:
    """For each tag that one unit carries in `base`, A (roadmap R, normalised title X, id i), and one
    unit now, B, in a README that differs:
    - the same section when B is in R with the title X (any id), or, X being empty, with the id i:
      nothing to say. A README moved to another folder (a renamed roadmap, or one moved under
      Completed/) with its text as it was is still R: one note says it moved, none its units;
    - one problem, "swapped", for two tags each of which sits on the unit that now stands for the
      other's section;
    - a problem, "moved", for each tag whose old section stands now (A', the one unit of R with the
      title X, that title being unique in R in `base` as well, and A' not B) and carries no tag, or
      carries a tag that has itself left its own section (it was on a unit of another title or roadmap
      in `base`): a rotation of tags, a run of tags shifted by one;
    - else a note: a retitle, a tag on a unit of another title while its old title is gone, shared, or
      carried by a tag that is in its own section, an untitled unit whose tag sits under another id, a
      section moved to another roadmap with its tag."""
    added = {now.text[p]: p for p in differ - base.text.keys() if p in now.text}
    moved = {p: added[base.text[p]] for p in sorted(differ - now.text.keys()) if base.text[p] in added}

    def roadmap_now(path: str) -> str:
        """The name, now, of the roadmap of the README `path` of `base`."""
        return now.roadmap[moved[path]].name if path in moved else base.roadmap[path].name

    def standin(path: str, unit: gen.Unit) -> tuple[str, gen.Unit] | None:
        """The unit that now stands for the unit of `base`: the one unit of its roadmap with its title,
        that title being unique in the roadmap in `base` as well."""
        title = normal_title(base.title(path, unit))
        if not title or len(base.titled(base.roadmap[path].name).get(title, ())) != 1 \
                or len(now.titled(roadmap_now(path)).get(title, ())) != 1:
            return None
        return now.titled(roadmap_now(path))[title][0]

    tags = sorted({a.tag for p in differ for t in (now, base) if p in t.text for a in t.anchors[p]})
    other: dict[str, tuple] = {}
    for tag in tags:
        was, is_ = base.carrier(tag), now.carrier(tag)
        if was is None or is_ is None:
            continue
        (pa, a), (pb, b) = was, is_
        title = normal_title(base.title(pa, a))
        if now.roadmap[pb].name == roadmap_now(pa) and (
                normal_title(now.title(pb, b)) == title if title else b.own == a.own):
            continue
        other[tag] = (was, is_, standin(pa, a))
    problems, done = [], set()
    notes = [f"README moved: {p} -> {q}" for p, q in moved.items()]
    for tag, (was, is_, stand) in sorted(other.items()):
        if tag in done:
            continue
        (pa, a), (pb, b) = was, is_
        here = now.tags_on(stand[0], stand[1].line) if stand else []
        if stand and len(here) == 1 and here[0] in other and here[0] != tag:
            t2 = here[0]
            was2, is2, stand2 = other[t2]
            if is2[0] == stand[0] and is2[1] is stand[1] and stand2 and stand2[0] == pb and stand2[1] is b:
                done |= {tag, t2}
                first, second = sorted(((tag, was, is_), (t2, was2, is2)), key=lambda x: (x[2][0], x[2][1].line))
                problems.append(Problem(first[2][0], first[2][1].line,
                                        f'tags {first[0]} and {second[0]} are swapped: at {rev} {first[0]} was on '
                                        f'"{base.name(*first[1])}" ({first[1][0]}:{first[1][1].line}) and '
                                        f'{second[0]} on "{base.name(*second[1])}" ({second[1][0]}:{second[1][1].line})'
                                        "; put each anchor back on its section"))
                continue
        done.add(tag)
        if stand and stand[1] is not b and (not here or len(here) == 1 and here[0] in other):
            carrying = "untagged" if not here else f"carrying {here[0]}, which has left its own section too"
            problems.append(Problem(pb, b.line, f'tag {tag} has left its section: at {rev} it was on '
                                    f'"{base.name(pa, a)}" ({pa}:{a.line}), which stands now at '
                                    f'{stand[0]}:{stand[1].line} ("{now.name(*stand)}"), {carrying}, and the tag is on '
                                    f'"{now.name(pb, b)}": put the anchor back on the section that keeps the title; '
                                    "or, if that section was split or rewritten, give the tag to the part that keeps "
                                    "the main statement and run assign for the other part"))
            continue
        notes.append(f'tag {tag}: was "{base.name(pa, a)}", is "{now.name(pb, b)}"')
    return problems, notes


# --- the file layer ----------------------------------------------------------------------------------

class GitError(Exception):
    pass


def git(root: pathlib.Path, *args: str) -> bytes:
    result = subprocess.run(["git", "-C", str(root), *args], capture_output=True)
    if result.returncode:
        raise GitError(result.stderr.decode(errors="replace").strip() or f"git {args[0]} failed")
    return result.stdout


def base_tree(root: pathlib.Path, rev: str, now: Tags) -> tuple[Tags, set[str]]:
    """The tree of the commit `rev`, read with `git ls-tree` and `git show`, without a checkout, and
    the READMEs that differ between it and the checkout: those changed, added or deleted. A README the
    same in both is not read from git; the tree of `rev` takes it, and its roadmap, from `now`. An
    unknown revision is an error (GitError)."""
    try:
        git(root, "rev-parse", "--verify", "--quiet", rev + "^{commit}")
    except GitError as e:
        detail = "" if str(e) == "git rev-parse failed" else f" ({e})"
        raise GitError(f"unknown revision {rev!r}: no such commit in the repository at {root}{detail}") from None
    listing = git(root, "ls-tree", "-r", "-z", rev, "--", gen.ROADMAP_DIR, gen.COMPLETED_DIR, RETIRED)
    readmes: dict[str, str] = {}
    invalid: dict[str, tuple[int, str]] = {}
    retired, differ = "", set()
    for entry in listing.decode("utf-8").split("\0"):
        if not entry:
            continue
        meta, path = entry.split("\t", 1)
        _mode, kind, blob = meta.split()
        if kind != "blob":
            continue
        if path == RETIRED:
            retired = decode(git(root, "show", f"{rev}:{path}"))[0]
            continue
        if not roadmap_path(path):
            continue
        if path in now.text and path not in now.invalid:
            data = now.text[path].encode("utf-8")
            if hashlib.sha1(b"blob %d\0" % len(data) + data).hexdigest() == blob:
                readmes[path] = now.text[path]
                continue
        differ.add(path)
        readmes[path], problem = decode(git(root, "show", f"{rev}:{path}"))
        if problem:
            invalid[path] = problem
    differ |= now.text.keys() - readmes.keys()
    return Tags(readmes, retired, invalid, reuse=now), differ


def load(root: pathlib.Path) -> Tags:
    """The tree of the checkout at `root`."""
    readmes, invalid = readme_texts(root)
    path = root / RETIRED
    return Tags(readmes, decode(path.read_bytes())[0] if path.is_file() else "", invalid)


def relative(root: pathlib.Path, args: list[str]) -> list[str]:
    """The paths of the command line, relative to the root (`""` for the root itself); a path outside
    the repository is an error (ValueError)."""
    out = []
    for arg in args:
        try:
            rel = pathlib.Path(arg).resolve().relative_to(root.resolve()).as_posix()
        except ValueError:
            raise ValueError(f"{arg}: outside the repository") from None
        out.append("" if rel == "." else rel)
    return out


def write_file(path: pathlib.Path, data: bytes) -> None:
    path.write_bytes(data)


def main(argv: list[str], root: pathlib.Path = ROOT) -> int:
    """Run a command on the checkout at `root`: exit 0; 1 on a problem (`check`), a README refused
    (`assign`) or an unknown tag (`where`); 2 on a usage error."""
    parser = argparse.ArgumentParser(prog=SCRIPT, description="Assign and check the section tags.")
    sub = parser.add_subparsers(dest="command", required=True)
    p = sub.add_parser("assign", help="anchor each structural unit of the named roadmaps that has no tag")
    p.add_argument("paths", nargs="*", metavar="PATH", help="a README, or a directory of roadmaps")
    p.add_argument("--all", action="store_true", help="every roadmap under TauCetiRoadmap/")
    p = sub.add_parser("check", help="report every problem; exit 1 if there is a new one")
    p.add_argument("--base", metavar="REV", help="compare with the commit REV; only what is new fails")
    p.add_argument("--all-problems", action="store_true",
                   help="with --base, fail on the problems that REV has as well (the audit of main)")
    p = sub.add_parser("where", help="where each tag is")
    p.add_argument("tags", nargs="+", metavar="TAG")
    p = sub.add_parser("strip", help="print a README without the anchors of its section tags")
    p.add_argument("path", metavar="PATH")
    args = parser.parse_args(argv)

    if args.command == "strip":
        sys.stdout.write(gen.strip_tags(pathlib.Path(args.path).read_bytes().decode("utf-8", "replace")))
        return 0
    if args.command == "check" and args.base is not None and not args.base.strip():
        print(f"{SCRIPT}: --base needs a revision", file=sys.stderr)
        return 2
    if args.command == "assign" and bool(args.paths) == args.all:
        print(f"{SCRIPT}: name the roadmaps to tag (a README, or a directory such as TauCetiRoadmap/YourRoadmap), "
              "or pass --all for every roadmap under TauCetiRoadmap/, but not both", file=sys.stderr)
        return 2
    tags = load(root)
    if args.command == "where":
        lines = [line for tag in args.tags for line in tags.where(tag)]
        print("\n".join(lines))
        return 1 if any(line.endswith("  unknown") for line in lines) else 0
    if args.command == "check":
        already, notes = [], []
        if args.base is not None:
            try:
                base, differ = base_tree(root, args.base, tags)
            except GitError as e:
                print(f"{SCRIPT}: {e}", file=sys.stderr)
                return 2
            problems, already, notes = compare(tags, base, differ, args.base)
            if args.all_problems:
                problems, already = sorted(problems + already, key=order), []
        else:
            problems = tags.check()
        print("".join(f"{p.path}:{p.line}: {p.message}\n" for p in problems), end="")
        if already:
            print(f"already at {args.base}:")
            print("".join(f"{p.path}:{p.line}: {p.message}\n" for p in already), end="")
        if notes:
            print("to confirm:")
            print("".join(f"{note}\n" for note in notes), end="")
        if problems:
            return 1
        counts = [f"{len(already)} problems already at {args.base}"] * bool(already)
        counts += [f"{len(notes)} notes to confirm"] * bool(notes)
        print(tags.summary() + "".join(f"; {c}" for c in counts) + ".")
        return 0
    try:
        rels = [gen.ROADMAP_DIR] if args.all else relative(root, args.paths)
        done = [r for r in rels if (r + "/").startswith(gen.COMPLETED_DIR + "/")]
        if done:
            raise ValueError(f"{done[0]}: assign never writes under {gen.COMPLETED_DIR}/")
        # a directory that holds Completed/, the root, stands for its roadmaps under TauCetiRoadmap/
        paths = sorted({p for r in rels for p in tags.readmes_in(r) if not p.startswith(gen.COMPLETED_DIR + "/")})
    except ValueError as e:
        print(f"{SCRIPT}: {e}", file=sys.stderr)
        return 2
    changed, counts, skipped, refused = tags.assign(paths)
    for path, line, reason in skipped:
        print(f"not tagged: {path}:{line}: {reason}")
    written = 0
    for path, text in sorted(changed.items()):
        write_file(root / path, text.encode("utf-8"))
        # read back: the file without its tags is what it was
        if gen.strip_tags((root / path).read_bytes().decode("utf-8", "replace")) != gen.strip_tags(tags.text[path]):
            (root / path).write_bytes(tags.text[path].encode("utf-8"))
            refused.append((path, "its text without tags changed when written"))
            continue
        written += 1
    for path, reason in refused:
        print(f"{path}: refused: {reason}", file=sys.stderr)
    print(f"tagged {sum(counts[p] for p in changed if p not in dict(refused))} units in {written} files")
    return 1 if refused else 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
