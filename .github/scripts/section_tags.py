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
writes under Completed/), except a unit whose anchor would be wrong, or may be (`Tags.skip`), which it
lists.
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
import itertools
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
# the patterns of cmark-gfm, GitHub's Markdown parser (`read_blocks`), each matched where the text of a
# line starts, after the marks of its containers and its indentation, on the line without its line break
ATX_START = re.compile(r"#{1,6}(?:[ \t]+|$)")
FENCE_START = re.compile(r"`{3,}(?=[^`]*$)|~{3,}")
FENCE_STOP = re.compile(r"(`{3,}|~{3,})[ \t]*$")
SETEXT_LINE = re.compile(r"(?:=+|-+)[ \t]*$")
THEMATIC_BREAK = re.compile(r"([-*_])(?:[ \t]*\1){2,}[ \t]*$")
# a list item's marker, then a space, a tab or the line's end (`parse_list_marker`: no vertical tab or form feed)
ITEM_MARK = re.compile(r"[-+*](?=[ \t\r]|$)|([0-9]{1,9})[.)](?=[ \t\r]|$)")
TASK = re.compile(r"[ \t\v\f]*(?:[-+*]|[0-9]+[.)])[ \t\v\f]+\[[ xX]\][ \t\v\f]+")   # from the line's first column
SP = r"[ \t\n\v\f\r]"
OPEN_TAG = (r"[A-Za-z][A-Za-z0-9-]*(?:" + SP + r"+[A-Za-z_:][A-Za-z0-9_.:-]*(?:" + SP + r"*=" + SP +
            r"*(?:[^ \t\n\v\f\r\"'=<>`\x00]+|'[^'\x00]*'|\"[^\"\x00]*\"))?)*" + SP + r"*/?>")
CLOSE_TAG = r"/[A-Za-z][A-Za-z0-9-]*" + SP + r"*>"
HTML_BLOCK = [   # how each type of HTML block starts, and the text that ends it (None: a blank line ends it)
    (re.compile(r"<(?:script|pre|textarea|style)(?:[ \t\v\f\r>]|$)", re.I),
     re.compile(r"</(?:script|pre|textarea|style)>", re.I)),
    (re.compile(r"<!--"), re.compile(r"-->")),
    (re.compile(r"<\?"), re.compile(r"\?>")),
    (re.compile(r"<![A-Z]"), re.compile(r">")),
    (re.compile(r"<!\[CDATA\["), re.compile(r"\]\]>")),
    (re.compile(r"</?(?:address|article|aside|base|basefont|blockquote|body|caption|center|col|colgroup|dd|details|"
                r"dialog|dir|div|dl|dt|fieldset|figcaption|figure|footer|form|frame|frameset|h[1-6]|head|header|hr|"
                r"html|iframe|legend|li|link|main|menu|menuitem|nav|noframes|ol|optgroup|option|p|param|section|"
                r"source|summary|table|tbody|td|tfoot|th|thead|title|tr|track|ul)(?:[ \t\v\f\r]|/?>|$)", re.I), None),
    (re.compile("<(?:" + OPEN_TAG + "|" + CLOSE_TAG + r")[ \t\f]*$"), None),     # may not interrupt a paragraph
]
TABLE_DELIMITER = re.compile(r"\|?[ \t\v\f]*:?-+:?[ \t\v\f]*(?:\|[ \t\v\f]*:?-+:?[ \t\v\f]*)*\|?[ \t\v\f]*$")
TABLE_CELL = re.compile(r"(?:\\\||[^|\r\n\x00])+")
TABLE_PIPE = re.compile(r"\|[ \t\v\f]*")
# the inline constructs that hold their text as it is written (`inline_spans`)
AUTOLINK = re.compile(r"<[A-Za-z][A-Za-z0-9.+-]{1,31}:[^\x00-\x20<>]*>|<[A-Za-z0-9.!#$%&'*+/=?^_`{|}~-]+@"
                      r"[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?"
                      r"(?:\.[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?)*>")
RAW_HTML = re.compile("<(?:" + OPEN_TAG + "|" + CLOSE_TAG + r"|\?.*?\?>)", re.S)
RAW_BANG = re.compile(r"<!(?:--->|-->|--(?:[^-]|-[^-]|--[^>])*-->|\[CDATA\[.*?\]\]>|[A-Z]+" + SP + r"+[^>\x00]*>)",
                      re.S)
BACKTICKS = re.compile(r"`+")
# a bare web address, to the next white space as `cmark_isspace` counts it (a vertical tab or a form feed is none)
SCHEME_LINK = re.compile(r"(?:https?|ftp)://([A-Za-z0-9])[^ \t\n\r<]*", re.I)
WWW_LINK = re.compile(r"www\.[^ \t\n\r<]*")
HOST = re.compile(r"[^ \t\n\v\f\r<>/?#:]*")
OPENS = frozenset(">#`~<=-*_+0123456789|:[")        # the characters a line that opens a block starts with
ASCII_PUNCTUATION = frozenset("!\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~")
SPACE = " \t\n\r"               # white space to cmark-gfm in a link's destination and label (`cmark_isspace`)
PADDING = " \t\n\v\f\r"          # and around an inline link's destination and title (`scan_spacechars`)
LABEL_SPACE = re.compile(r"[ \t\n\r]+")
PROSE = "a bold label inside running prose (the line before it is text, and it is no list item)"
ALONE = "the anchor would not stand alone: raw HTML left open before it would take it in"
PAIRING = "the anchor would change how the emphasis delimiters around it pair (the run before it could open as well)"
LINKED = "the anchor would change where a link or an image around it ends, or whether it is one"
DEFINES = ("the anchor would change a link reference definition that opens its paragraph (the definition's title "
           "would read on to the anchor's quotes, or hold the anchor)")
UNSURE = ("a bracket in the heading, or in the label's paragraph, may be a reference link that GitHub resolves "
          "otherwise than this tool can tell (its text matches a definition only by the case of letters outside "
          "ASCII, or holds a character this Python does not know, or the README's references may expand to more "
          "than GitHub allows)")
TABLE = "the line is a row of a table, whose cells GitHub reads one by one: the label may span two of them"
TABLE_ABOVE = ("the label's paragraph ends in a line that GitHub reads as the header row of a table, and it reads "
               "the lines above that row otherwise than this tool (`\\|` as `|`, and no link reference definition)")
LONE_CR = ("the README holds a carriage return that no line feed follows, which GitHub reads as a line break and "
           "this tool does not")
ESCAPED_CRLF = ("the README holds a backslash right before a CRLF line break: GitHub reads the line break as one line "
                "feed after the backslash, this tool a carriage return, which the backslash escapes for it inside "
                "`<…>` and not for GitHub")
FOOTNOTES = ("the README holds `[^…]:`, which GitHub may read as a footnote definition (and its `[^…]` as references "
             "to it), and this tool does not")
REWRITTEN = ("the README opens with a byte order mark, which GitHub drops, or holds a NUL character, which GitHub reads "
             "as U+FFFD: this tool reads neither as GitHub does")
CONTROL = ("the README holds a vertical tab, a form feed or a character from U+001C to U+001F, which Python reads as "
           "white space and GitHub as text, or as white space in some places only: this tool and the generator may "
           "read the lines around it otherwise than GitHub")
CONTROL_SPACE = "\x0b\x0c\x1c\x1d\x1e\x1f"     # each found with `in`, which is faster than a pattern
TABBED = ("the README has a line that goes on in a paragraph lazily with a tab before its text, which GitHub reads "
          "as up to three spaces where a container takes part of it: this tool reads one tab, and may count a label "
          "otherwise than GitHub against its limit of 1000 bytes")
GROWS = ("the README's references may expand to more bytes than GitHub allows, and with an anchor on each unit it "
         "would hold more than 100,000 bytes, which raises that limit: an anchor anywhere may change which references "
         "GitHub resolves")
CARET = ("the heading, or the label's paragraph, holds `[` before `^`, `\\^` or `&` (an entity may be `^`), which "
         "GitHub may read as a footnote reference, showing the text up to the next `]` as written")
CARET_OPEN = re.compile(r"\[(?:\\?\^|&)")
NOT_A_HEADING = ("the line is a heading for the generator and, for GitHub, no ATX heading or one whose text is not the "
                 "generator's (white space other than a space or a tab after its `#` or around its text, which the "
                 "generator leaves out and GitHub keeps)")
CLASSES = ("a character outside ASCII next to an emphasis delimiter, in the heading or in the label's paragraph, may be "
           "punctuation for GitHub or not (that depends on the Unicode tables of its build), and the anchor may change "
           "how the delimiters pair under one of those readings")
WEB = ("the heading, or the label's paragraph, holds a bare web address (`www.` or `://` outside code, HTML and the "
       "destinations of links), whose extent GitHub decides by rules this tool does not follow to the character")
WEB_START = re.compile(r"www\.|://", re.I)
LINK_SPANS = frozenset(("the text of a link", "a link's destination", "a link's label", "an image's description"))
EXPANSION = 100000              # what cmark-gfm lets the references of a document expand to, at the least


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


def skip(text: str, i: int, chars: str) -> int:
    """Where the run of `chars` that starts at `i` ends."""
    while i < len(text) and text[i] in chars:
        i += 1
    return i


def link_destination(text: str, i: int) -> int | None:
    """Where the destination of a link or a link reference definition that starts at `i` ends, as
    cmark-gfm reads it (`manual_scan_link_url`), or None: `<…>`, with no `<` or line break in it (a
    backslash passes the character after it), and something after it; or characters other than white
    space (`SPACE`), in which parentheses nest at most 32 deep (a backslash escapes the punctuation
    character after it), up to white space or a `)` that closes nothing, which must follow: an
    opening parenthesis need not be closed (`u((a)` is read whole before a space). An empty one is
    read where white space or a `)` follows at once."""
    n = len(text)
    if i < n and text[i] == "<":
        j = i + 1
        while j < n:
            c = text[j]
            if c == ">":
                return j + 1 if j + 1 < n else None
            if c in "\n<":
                return None
            j += 2 if c == "\\" else 1
        return None
    j, depth = i, 0
    while j < n:
        c = text[j]
        if c == "\\" and j + 1 < n and text[j + 1] in ASCII_PUNCTUATION:
            j += 2
        elif c == "(":
            depth += 1
            if depth > 32:
                return None
            j += 1
        elif c == ")":
            if not depth:
                break
            depth -= 1
            j += 1
        elif c in SPACE:
            break
        else:
            j += 1
    return j if j < n else None


def link_title(text: str, i: int) -> int:
    """The length of the title of a link or a link reference definition that starts at `i`, as
    cmark-gfm reads it (`scan_link_title`: the longest match of its pattern, in which a backslash
    before a closing character may escape it or be a character of its own), or 0: `"…"`, `'…'` or
    `(…)`, closed by the first closing character that no backslash precedes, or, when there is none,
    by the last closing character of the text; in `(…)`, an opening parenthesis that no backslash
    precedes ends the text the title may take."""
    n = len(text)
    if i >= n or text[i] not in "\"'(":
        return 0
    close = ")" if text[i] == "(" else text[i]
    last = 0
    for j in range(i + 1, n):
        c = text[j]
        if c == close or close == ")" and c == "(":
            if text[j - 1] != "\\":
                return j + 1 - i if c == close else last
            if c == close:
                last = j + 1 - i
    return last


def link_label(text: str, i: int) -> tuple[str, int] | None:
    """The link label that starts at `i`, as cmark-gfm reads it (`link_label`): `[`, then characters
    other than brackets (a backslash escapes the punctuation character after it, an escaped bracket
    included), at most 1000 bytes (`label_size`), then `]`; its text and where it ends, or None."""
    n = len(text)
    if i >= n or text[i] != "[":
        return None
    j, size = i + 1, 0
    while j < n and text[j] not in "[]":
        if text[j] == "\\" and j + 1 < n and text[j + 1] in ASCII_PUNCTUATION:
            j, size = j + 2, size + 2
        else:
            if text[j] != "\r" or not text.startswith("\n", j + 1):     # a CRLF line break is one byte
                size += 1 if text[j] < "\x80" else len(text[j].encode("utf-8", "surrogatepass"))
            j += 1
        if size > 1000:
            return None
    return (text[i + 1:j], j + 1) if j < n and text[j] == "]" else None


def label_size(text: str) -> int:
    """The bytes of a link label as cmark-gfm counts them against its limit of 1000: UTF-8, a CRLF line
    break one byte (it reads each line without its line break, and ends it with a line feed)."""
    return len(text.replace("\r\n", "\n").encode("utf-8", "surrogatepass"))


def normal_label(label: str) -> str:
    """A link label as cmark-gfm matches labels: case-folded (by this Python's tables), without the
    white space around it, each run of white space inside it one space; "" for a label that matches
    nothing."""
    return LABEL_SPACE.sub(" ", label.casefold()).strip(" ")


def ascii_label(label: str) -> str:
    """A link label folded as every version of cmark-gfm folds it: ASCII letters in lower case, every
    other character as it is, white space as `normal_label` has it. Two labels equal so match on GitHub,
    whatever the Unicode tables of its build."""
    return LABEL_SPACE.sub(" ", "".join(c.lower() if c < "\x80" else c for c in label)).strip(" ")


def unknown(text: str) -> bool:
    """Whether the text holds a character that this Python's Unicode tables do not have (category Cn):
    a later Unicode, which GitHub's build may use, may give it a case folding."""
    return any(c >= "\x80" and unicodedata.category(c) == "Cn" for c in text)


class References(NamedTuple):
    """The link reference definitions of a README, as `read_inline` looks a reference up in them
    (`resolves`): their labels as `normal_label` and as `ascii_label` folds them, whether one of the
    labels holds a character this Python does not know, and whether their uses may expand to more than
    cmark-gfm allows, past which it resolves no reference (`references`)."""
    labels: frozenset[str]
    plain: frozenset[str]
    wild: bool = False
    full: bool = False

    def resolves(self, key: str) -> bool | None:
        """Whether cmark-gfm resolves a reference whose label, or text, is `key`: True or False when that
        is sure, whatever the Unicode tables of GitHub's build, None when it may go either way.
        - No: a key over 1000 bytes (`label_size`; cmark-gfm looks none up), or one that is only white space.
        - Yes: a key that matches a label when ASCII letters alone are folded (`ascii_label`), unless the
          README's references may exceed what cmark-gfm expands (`full`).
        - No: a key that matches no label when case-folded by this Python (`normal_label`), if neither it
          nor any label holds a character this Python does not know (`unknown`). Unicode never changes
          the folding of a character once it has one, so a build of other tables folds each character
          as this Python does, or not at all (one older than the character), and labels that differ when
          both are folded by this Python differ for it as well.
        - Else it may go either way: the key matches a label only when letters outside ASCII are folded,
          or a character may fold in a way this Python does not know."""
        if not self.labels or label_size(key) > 1000 or not normal_label(key):
            return False
        if ascii_label(key) in self.plain:
            return None if self.full else True
        if normal_label(key) in self.labels or self.wild or unknown(key):
            return None
        return False


def line_end(text: str, i: int) -> int | None:
    """Where the line break at `i` ends (`\\r`, `\\n` or both), or `i` at the end of the text; None
    elsewhere."""
    j = i + (text.startswith("\r", i))
    j += text.startswith("\n", j)
    return j if j > i or i >= len(text) else None


def blank_and_break(text: str, i: int) -> int:
    """Past the spaces and tabs at `i`, at most one line break, and the spaces and tabs after it."""
    i = skip(text, i, " \t")
    j = line_end(text, i)
    return i if j is None else skip(text, j, " \t")


def link_definition(text: str, i: int) -> tuple[str, int, str] | None:
    """The link reference definition that starts at `i` (`[`), as cmark-gfm reads it
    (`cmark_parse_reference_inline`): a label (`link_label`) with a character other than white space,
    `:`, a destination (`link_destination`) after spaces and at most one line break, then, after
    spaces and at most one line break, a title (`link_title`), then spaces and tabs to the end of the
    line; when more follows the title on its line, the definition ends after its destination, which
    must end its line, and it still has the title (cmark-gfm goes back without dropping what it
    scanned). Its label, where it ends (after the line break) and its title as written (quotes
    included, "" for none), or None."""
    label = link_label(text, i)
    if label is None or not label[0].strip(SPACE) or not text.startswith(":", label[1]):
        return None
    j = blank_and_break(text, label[1] + 1)
    url = link_destination(text, j)
    if url is None:
        return None
    j = blank_and_break(text, url)
    title = link_title(text, j) if j != url else 0
    end = line_end(text, skip(text, j + title if title else url, " \t"))
    if end is None and title:
        end = line_end(text, skip(text, url, " \t"))
    return None if end is None else (label[0], end, text[j:j + title])


def definitions(text: str) -> list[tuple[str, int, str]]:
    """The link reference definitions that a paragraph's text (each of its lines followed by a line
    break) opens with, as cmark-gfm reads them when it closes the paragraph
    (`resolve_reference_link_definitions`), each as `link_definition` gives it."""
    i, out = 0, []
    while text.startswith("[", i) and (d := link_definition(text, i)):
        out.append(d)
        i = d[1]
    return out


def link_definitions(text: str) -> tuple[int, list[str]]:
    """How many characters the link reference definitions that a paragraph's text opens with take
    (`definitions`), and their labels."""
    found = definitions(text)
    return (found[-1][1] if found else 0), [d[0] for d in found]


def link_end(text: str, i: int, inner: int, after: bool, refs: References | frozenset[str],
             doubt: list[int] | None = None) -> tuple[int, str] | None:
    """Where the link or image whose text, from `inner`, ends at the `]` at `i` ends, and what is read
    after that text, as cmark-gfm reads it (`handle_close_bracket`); None when there is none:
    - an inline link: `(`, a destination (`link_destination`) and a title (`link_title`), each after
      white space, then `)`;
    - else a reference link: a label (`link_label`) with a character other than white space, or, for
      none or `[]` when no bracket opened after its own `[`, its text, that the definitions `refs`
      resolve (`References.resolves`; a set of labels as `normal_label` folds them resolves those).
      When that may go either way, the `]` is put in `doubt` and read as no link."""
    if text.startswith("(", i + 1):
        url = link_destination(text, skip(text, i + 2, PADDING))
        if url is not None:
            start = skip(text, url, PADDING)
            end = skip(text, start if start == url else start + link_title(text, start), PADDING)
            if text.startswith(")", end):
                return end + 1, "a link's destination"
    label = link_label(text, i + 1)
    if label is not None and label[0].strip(SPACE):
        key, end = label
    elif not after:
        key, end = text[inner:i], label[1] if label is not None else i + 1
    else:
        return None
    if isinstance(refs, References):
        found = refs.resolves(key)
    else:
        found = label_size(key) <= 1000 and normal_label(key) in refs
    if found is None and doubt is not None:
        doubt.append(i)
    return (end, "a link's label") if found else None


def read_inline(text: str, refs: References | frozenset[str] = frozenset(), doubt: list[int] | None = None
                ) -> tuple[list[tuple[int, int, str]], list[tuple[int, int, int]], list[tuple]]:
    """How GitHub's parser, cmark-gfm, reads the inline text of a paragraph (its lines joined by line
    breaks), the link reference definitions of its README being `refs` (`link_end`; the `]` of each
    reference that may resolve either way goes to `doubt`, and is read as no link: cmark-gfm reads the
    text as this function does when `doubt` stays empty), from left to right, each construct from where
    the one before ends:
    - a backslash escapes the punctuation character after it (it opens nothing), outside a code span
      only;
    - a run of backticks opens a code span, closed by the next run of the same length, inside which a
      backslash is a character like any other; a run that no such run closes is text, and so is one
      that cmark-gfm's record of the runs it has passed (the last start of a run of each length, kept
      once a search has reached the end of the text) says nothing closes;
    - at `<`, an autolink (`<scheme:…>`, `<name@host>`), else raw HTML: a tag, whose attribute values
      may hold anything, a processing instruction, a comment, a CDATA section, a declaration (after a
      `<!--` that no `-->` closes, none of the last three is read);
    - outside brackets, a bare web address (`web_link`);
    - a link: `[`, or `![` for an image (not `![^`), and the next `]` (the brackets nest), which ends a
      link when `link_end` reads an inline link or a reference link there; its text, and its
      destination or label; or an image's description with its destination or label, which GitHub
      puts into the image's attributes; after a link, no `[` opens a link until another `[` is read
      (cmark-gfm's `no_link_openers`: the `[` of a link around a link opens none, unless a `[`
      follows the inner link inside it), while `![` still opens an image;
    - a run of `*` or `_`, or one or two `~`, is an emphasis delimiter, which may open and may close
      as CommonMark's flanking rules say (`flanking`; the characters around a run of `*` or `_` are
      read past any `~`, as cmark-gfm does); brackets `[`, `![` and `]` bound links.
    Return the spans whose characters GitHub takes as written, where no delimiter is and an anchor
    put in is no anchor, as (start, end, what); how the delimiters pair (`pair_delimiters`), as (start
    of the opening run, start of the closing run, characters used); and the tokens they were paired
    from: each delimiter run that may open or close, or has a character around it whose class
    `classless` leaves open, as ("run", start, length, character, can open, can close, the character
    before it, the character after it), and the brackets, as ("[", image) and ("]", whether it ends a
    link)."""
    spans: list[tuple[int, int, str]] = []
    tokens: list[tuple] = []
    # the open brackets: [start, image, a bracket opened after it, where its text starts]; inside one no
    # web address is read
    brackets: list[list] = []
    no_link = False                 # whether a link was read since the last `[`
    i, n = 0, len(text)
    bang = True                     # whether `<!` may open raw HTML
    scanned, ticks = False, {}      # whether a search for a closing run reached the end; the runs it passed
    while i < n:
        c = text[i]
        if c == "\\":
            i += 2 if i + 1 < n and text[i + 1] in ASCII_PUNCTUATION else 1
        elif c == "`":
            j = i
            while j < n and text[j] == "`":
                j += 1
            close = None
            if j - i <= 80 and not (scanned and ticks.get(j - i, 0) <= j):
                for m in BACKTICKS.finditer(text, j):
                    if m.end() - m.start() <= 80:
                        ticks[m.end() - m.start()] = m.start()
                    if m.end() - m.start() == j - i:
                        close = m.end()
                        break
                scanned = scanned or close is None
            if close is not None:
                spans.append((i, close, "a code span"))
            i = close if close is not None else j
        elif c == "<":
            m = AUTOLINK.match(text, i)
            what = "an autolink"
            if m is None:
                m, what = (RAW_BANG.match(text, i) if bang else None) or RAW_HTML.match(text, i), "an HTML tag"
                bang = bang and not (m is None and text.startswith("<!--", i))
            if m is not None:
                spans.append((i, m.end(), what))
            i = m.end() if m is not None else i + 1
        elif c == "]" and brackets:
            start, image, after, inner = brackets.pop()
            link = link_end(text, i, inner, after, refs, doubt) if image or not no_link else None
            tokens.append(("]", link is not None))
            if link and image:
                spans.append((start, link[0], "an image's description"))     # GitHub puts it in an attribute
            elif link:
                spans.append((start, i + 1, "the text of a link"))
                if link[0] > i + 1:
                    spans.append((i + 1, link[0], link[1]))
                no_link = True                                      # no link in a link
            i = link[0] if link else i + 1
        elif not brackets and (m := web_link(text, i)):
            spans.append((i, m, "a web address"))
            i = m
        elif c in "*_~":
            j = i
            while j < n and text[j] == c:
                j += 1
            a, b = i - 1, j                 # the characters around a run of `*` or `_` are not `~`
            while c != "~" and a >= 0 and text[a] == "~":
                a -= 1
            while c != "~" and b < n and text[b] == "~":
                b += 1
            before, after = text[a] if a >= 0 else "\n", text[b] if b < n else "\n"
            can_open, can_close = flanking(before, after, c)
            if (can_open or can_close or classless(before) or classless(after)) and (c != "~" or j - i <= 2):
                tokens.append(("run", i, j - i, c, can_open, can_close, before, after))
            i = j
        elif c == "[" or c == "!" and text.startswith("[", i + 1) and not text.startswith("^", i + 2):
            if brackets:
                brackets[-1][2] = True
            no_link = no_link and c == "!"
            tokens.append(("[", c == "!"))
            brackets.append([i, c == "!", False, i + 1 + (c == "!")])
            i += 1 if c == "[" else 2
        else:
            i += 1
    return spans, pair_delimiters(tokens), tokens


def inline_spans(text: str) -> list[tuple[int, int, str]]:
    """The spans of a text whose characters GitHub takes as written (`read_inline`)."""
    return read_inline(text)[0]


def space(c: str) -> bool:
    """A white space character as cmark-gfm counts it for emphasis (`cmark_utf8proc_is_space`, a fixed
    list: a vertical tab is none)."""
    return c in " \t\n\f\r\xa0\u1680\u202f\u205f\u3000" or "\u2000" <= c <= "\u200a"


def punctuation(c: str) -> bool:
    """A punctuation character as this Python counts it, which cmark-gfm's emphasis rules also do for an
    ASCII character: ASCII punctuation, or a Unicode punctuation character (category P). For a
    character outside ASCII GitHub's build may count otherwise (`classless`)."""
    return c in ASCII_PUNCTUATION or unicodedata.category(c)[0] == "P"


def classless(c: str) -> bool:
    """Whether the class of a character for the emphasis rules may differ between this Python and
    GitHub's build: a character outside ASCII that is no white space (`space`, a list every build has) is
    punctuation or not by the Unicode tables of the build (U+166D is punctuation for the bundled build
    and not for this Python, U+2E52 the other way round), and CommonMark from 0.31 counts symbols as
    well."""
    return c >= "\x80" and not space(c)


def flanking(before: str, after: str, c: str, classes: dict[str, bool] | None = None) -> tuple[bool, bool]:
    """Whether a run of `c` between the characters `before` and `after` (a line break at either end
    of the text) may open emphasis, and may close it: CommonMark's left- and right-flanking rules, and
    for `_`, its rules inside a word; `classes` says which characters to take as punctuation, or not,
    in place of `punctuation`."""
    def punct(x: str) -> bool:
        return classes[x] if classes and x in classes else punctuation(x)
    left = not space(after) and (not punct(after) or space(before) or punct(before))
    right = not space(before) and (not punct(before) or space(after) or punct(after))
    if c == "_":
        return left and (not right or punct(before)), right and (not left or punct(after))
    return left, right


def readings(*runs: tuple) -> list[list[tuple[bool, bool]]]:
    """The flags (`flanking`) of the delimiter runs (tokens of `read_inline`), for each class of the
    characters around them that `classless` leaves open: each taken as punctuation and as none."""
    chars = sorted({c for t in runs for c in t[6:8] if classless(c)})
    return [[flanking(t[6], t[7], t[3], dict(zip(chars, guess))) for t in runs]
            for guess in itertools.product((False, True), repeat=len(chars))]


def taken_whole(old: list[tuple], new: list[tuple], at: int, width: int) -> bool:
    """Whether every delimiter run whose flags the anchor (of `width` characters, put in at `at`) may
    change closes on the first run of the text, whatever the classes of the characters around the runs
    (`readings`): in both texts, the token list holds no bracket before it, it may close, the first run
    is of its character and its length (one or two) and may open and not close, and no run of its
    character between the two may open or close. cmark-gfm then pairs the two in both texts, and uses
    them up: the closers before it pair only runs between the two (none is before the first run), the
    search for an opener passes over the runs of other characters, and the rule of three never parts
    two runs of one length under three. The runs paired before and after are the same in both texts,
    so the pairs are the same whatever the classes of other characters. The closing ** of a label at the
    start of its paragraph, with no link before it and no `*` in its title, is such a run."""
    where = {t[1] + (t[1] >= at) * width: k for k, t in enumerate(old) if t[0] == "run"}
    if len(where) != sum(t[0] == "run" for t in new):
        return False
    for k, t in enumerate(new):
        if t[0] != "run":
            continue
        j = where.get(t[1])
        if j is None or old[j][2:4] != t[2:4]:
            return False
        if all(a == b for a, b in readings(old[j], t)):
            continue
        if t[2] > 2 or not j or not k or any(x[0] != "run" for x in old[:j] + new[:k]) \
                or old[0][2:4] != t[2:4] or new[0][2:4] != t[2:4]:
            return False
        between = [x for x in old[1:j] + new[1:k] if x[3] == t[3]]
        if len({c for x in between + [old[0], new[0], old[j], t] for c in x[6:8] if classless(c)}) > 8:
            return False
        for flags in readings(old[0], new[0], old[j], t, *between):
            if flags[0] != (True, False) or flags[1] != (True, False) or not flags[2][1] or not flags[3][1] \
                    or any(f != (False, False) for f in flags[4:]):
                return False
    return True


def pairs_unsure(old: list[tuple], new: list[tuple], at: int, width: int) -> bool:
    """Whether the delimiters of a text, whose tokens are `old` (`read_inline`), and of the text with an
    anchor of `width` characters put in at `at`, whose tokens are `new`, may pair otherwise for GitHub
    than for this tool, which reads them the same: with some class of the characters around the runs
    that `classless` leaves open. Not when the anchor changes the flags of no run, or only of runs that
    are paired and used up alike in both texts whatever those classes (`taken_whole`); else each such
    character is taken as punctuation and as none, in every combination, and the pairs are compared
    again (more combinations than 100,000 runs' worth of pairing count as unsure: more than eight such
    characters, or a very long text)."""
    runs = [t for t in old if t[0] == "run"], [t for t in new if t[0] == "run"]
    chars = sorted({c for t in runs[0] + runs[1] for c in t[6:8] if classless(c)})
    if not chars:
        return False                    # the classes are this Python's, as `anchor_changes` compared them
    if taken_whole(old, new, at, width):
        return False
    if len(chars) > 8 or 2 ** len(chars) * len(runs[1]) > 100000:
        return True
    for guess in itertools.product((False, True), repeat=len(chars)):
        classes = dict(zip(chars, guess))
        old_pairs, new_pairs = (pair_delimiters([t[:4] + flanking(t[6], t[7], t[3], classes) + t[6:]
                                                 if t[0] == "run" else t for t in tokens]) for tokens in (old, new))
        if sorted(new_pairs) != sorted((a + (a >= at) * width, b + (b >= at) * width, k) for a, b, k in old_pairs):
            return True
    return False


def pair_delimiters(tokens: list[tuple]) -> list[tuple[int, int, int]]:
    """How cmark-gfm pairs the emphasis delimiters of a text (`process_emphasis`), from the tokens of
    `read_inline`: each closer in turn, from the left, takes the nearest opener of its character
    before it (not before a closer of its character and length, modulo 3, that found none),
    unless one of them may both open and close and their lengths add up to a multiple of three (and
    are not both multiples of three); `*` and `_` use two characters of each run when both have two,
    else one, and remove the delimiters between them; `~` pairs runs of one length, and removes them
    with those between. The delimiters inside the brackets of a link are paired when its `]` is read."""
    stack: list[list] = []           # [start, length, char, can open, can close, characters left]
    brackets: list[int] = []         # the stack's length at each open bracket
    pairs: list[tuple[int, int, int]] = []

    def process(bottom: int) -> None:
        floor: dict[tuple[int, str], int] = {}
        i = bottom
        while i < len(stack):
            closer = stack[i]
            if not closer[4]:
                i += 1
                continue
            key = (closer[1] % 3, closer[2])
            j = i - 1
            while j >= bottom and stack[j][0] >= floor.get(key, -1):
                o = stack[j]
                if o[3] and o[2] == closer[2] and (not (closer[3] or o[4]) or closer[1] % 3 == 0
                                                   or (o[1] + closer[1]) % 3):
                    break
                j -= 1
            else:
                j = -1
            if j < bottom:
                floor[key] = closer[0]
                if not closer[3]:
                    del stack[i]
                else:
                    i += 1
                continue
            o = stack[j]
            if closer[2] == "~":
                if o[1] == closer[1]:
                    pairs.append((o[0], closer[0], closer[1]))
                del stack[j:i + 1]
                i = j
                continue
            use = 2 if o[5] >= 2 and closer[5] >= 2 else 1
            pairs.append((o[0], closer[0], use))
            o[5] -= use
            closer[5] -= use
            del stack[j + 1:i]
            i = j + 1
            if o[5] == 0:
                del stack[j]
                i = j
            if closer[5] == 0:
                del stack[i]
        del stack[bottom:]

    for t in tokens:
        if t[0] == "run":
            stack.append([t[1], t[2], t[3], t[4], t[5], t[2]])
        elif t[0] == "[":
            brackets.append(len(stack))
        elif t[1]:
            process(brackets.pop())
        else:
            brackets.pop()
    process(0)
    return pairs


def web_link(text: str, i: int) -> int | None:
    """Where a bare web address that GitHub links, starting at `i`, ends, or None: `http://`, `https://`
    or `ftp://` (in any case, after no letter) and a letter or digit, or `www.` (after a space, a tab,
    a line break, `*`, `_`, `~`, `(` or nothing: cmark-gfm's `cmark_isspace`, which takes no other white
    space), whose host has no `_` in its last two parts, to the next space or `<`, without the
    punctuation that ends it (`web_link_end`)."""
    m = SCHEME_LINK.match(text, i)
    if m:
        if i and text[i - 1].isascii() and text[i - 1].isalpha():
            return None
        host = HOST.match(text, m.start(1)).group()
    else:
        m = WWW_LINK.match(text, i)
        if m is None or i and text[i - 1] not in " \t\n\r*_~(":
            return None
        host = HOST.match(text, i).group()
    if "_" in "".join(host.split(".")[-2:]):
        return None
    end = web_link_end(text, i, m.end())
    return end if end > i else None


def web_link_end(text: str, start: int, end: int) -> int:
    """Where a bare web address that runs from `start` to `end` (a space, `<` or the end of the text)
    ends, without the punctuation that ends it, as cmark-gfm cuts it."""
    opening, closing = text.count("(", start, end), text.count(")", start, end)
    while end > start:
        c = text[end - 1]
        if c == ")":
            if closing <= opening:
                break
            closing -= 1
            end -= 1
        elif c in "?!.,:*_~\"'":
            end -= 1
        elif c == ";":
            k = end - 2
            while k > start and text[k].isascii() and text[k].isalpha():
                k -= 1
            end = k if k < end - 2 and text[k] == "&" else end - 1
        else:
            break
    return end


def math_spans(line: str) -> list[tuple[int, int]]:
    """The spans of inline math `$…$` of a line, outside code spans; an escaped `\\$` opens none."""
    code = [(a, b) for a, b, what in inline_spans(line) if what == "a code span"]
    dollars = [m.start() for m in re.finditer(r"(?<!\\)\$", line) if not any(a <= m.start() < b for a, b in code)]
    return [(dollars[k], dollars[k + 1] + 1) for k in range(0, len(dollars) - 1, 2)]


class Blocks(NamedTuple):
    """The blocks of a README as GitHub reads it (`read_blocks`), by line, numbered from 1:
    - `kind`: the block that holds the text of a line: "code" (an indented code block), "fence" (a
      fenced code block, its fences included), "html" (an HTML block), "para" (a paragraph), "heading",
      "table" (a table's row, or its delimiter row) or "break" (a thematic break); a line with no text
      (blank, or only the marks of its containers) has none;
    - `text`: for a line of a paragraph, or of the text of a setext heading, the first line of that
      text and the offset where the line's own text starts in it;
    - `code`: the lines of the indented code blocks, with the blank lines between two of their lines;
    - `definitions`: the lines of the link reference definitions (`link_definitions`), which are no
      paragraph's text (`text` leaves them out, `kind` keeps the block a paragraph that goes on after
      them has, as cmark-gfm's positions do);
    - `labels`: the labels of those definitions (`normal_label`), which the README's reference links
      may use;
    - `opening`: for the first line of the text of a paragraph that opens with definitions, the lines
      of those definitions that cmark-gfm read with that text, as (line, offset of its text);
    - `refs`: the definitions as `read_inline` looks references up in them (`references`);
    - `tabbed`: the lines that go on in a paragraph lazily with a tab before their text, of which a
      container may take part (`unsure`)."""
    kind: dict[int, str]
    text: dict[int, tuple[int, int]]
    code: set[int]
    definitions: set[int]
    labels: frozenset[str]
    opening: dict[int, tuple[tuple[int, int], ...]]
    refs: References = References(frozenset(), frozenset())
    tabbed: frozenset[int] = frozenset()


# the blocks whose lines are no place for an anchor: what each is, what it does with an anchor on a line
# that defines no unit, and what it would do with the anchor of a unit
LITERAL = {"code": ("an indented code block", "which shows it as text", "which would show the anchor as text"),
           "fence": ("a fenced code block", "which shows it as text", "which would show the anchor as text"),
           "html": ("an HTML block", "which GitHub passes on as raw HTML",
                    "which GitHub would pass on as raw HTML, reading no Markdown in it"),
           "definition": ("a link reference definition", "which GitHub does not show",
                          "which GitHub does not show: the anchor would go into it, or break it")}


def literal(blocks: Blocks, no: int) -> str | None:
    """The key of `LITERAL` for the line `no`: the block whose text it is, when an anchor there would be
    no anchor (a link reference definition, a code block, an HTML block); else None."""
    if no in blocks.definitions:
        return "definition"
    return blocks.kind.get(no) if blocks.kind.get(no) in LITERAL else None


class _Block:
    """A block of `read_blocks`: its kind, the block it is in, its last child, whether it is open, what
    it needs (a list's marker, an item's content column, a fence, the text that ends an HTML block,
    whether a paragraph was tried as a table's header, or the line of that header), how many
    blocks it holds, the lines of its text or code as (line, offset of its text, blank), and, for a
    paragraph, how many of its first lines are link reference definitions, and from which of its lines
    cmark-gfm last read them."""
    __slots__ = ("kind", "parent", "last", "open", "data", "children", "lines", "defined", "start")

    def __init__(self, kind: str, parent: _Block | None, data=None):
        self.kind, self.parent, self.data = kind, parent, data
        self.last: _Block | None = None
        self.open = True
        self.children = 0
        self.lines: list[tuple[int, int, bool]] = []
        self.defined = self.start = 0


class _Cursor:
    """A line as cmark-gfm walks it: the line (`s`, and `p`, the line, a line break and NUL, to read
    one character beyond it), the character it is at (`offset`) and its `column` (a tab counting to
    the next multiple of four, and a tab partly passed in columns being `partial`), the first
    character from there that is no space or tab (`first`, at `first_column`), how far that is beyond
    the column (`indent`), and whether the line is `blank` from there."""
    __slots__ = ("s", "p", "end", "offset", "column", "first", "first_column", "indent", "blank", "partial")

    def __init__(self, s: str):
        self.s, self.p, self.end = s, s + "\n\0", len(s)
        self.offset = self.column = self.first = self.first_column = self.indent = 0
        self.blank = self.partial = False

    def first_nonspace(self) -> None:
        if self.first <= self.offset:
            p, first = self.p, self.offset
            if p[first] not in " \t":                       # no space to pass
                self.first, self.first_column, self.indent, self.blank = first, self.column, 0, p[first] in "\n\r"
                return
            column = self.column
            to_tab = 4 - column % 4
            while (c := p[first]) in " \t":
                first += 1
                column += 1 if c == " " else to_tab
                to_tab = to_tab - 1 or 4 if c == " " else 4
            self.first, self.first_column = first, column
        self.indent = self.first_column - self.column
        self.blank = self.p[self.first] in "\n\r"

    def advance(self, count: int, columns: bool) -> None:
        """Pass `count` characters, or `count` columns (a tab may then be passed in part)."""
        while count > 0 and self.offset <= self.end:
            if self.p[self.offset] == "\t":
                to_tab = 4 - self.column % 4
                if columns:
                    self.partial = to_tab > count
                    step = min(count, to_tab)
                    self.column += step
                    self.offset += 0 if self.partial else 1
                    count -= step
                    continue
                self.column += to_tab
            else:
                self.column += 1
            self.partial = False
            self.offset += 1
            count -= 1


def item_mark(s: str, pos: int, interrupts: bool) -> re.Match | None:
    """The marker of a list item at `pos`; one that would interrupt a paragraph needs text after it and,
    if ordered, the number 1."""
    m = ITEM_MARK.match(s, pos)
    if m is None or interrupts and (m.group(1) is not None and int(m.group(1)) != 1 or not s[m.end():].strip(" \t")):
        return None
    return m


def html_start(s: str, pos: int, lone_tag: bool) -> int | None:
    """The type (an index of `HTML_BLOCK`) of the HTML block that starts at `pos`, or None; a lone tag
    starts one only where `lone_tag` (it cannot interrupt a paragraph)."""
    return next((k for k, (start, _end) in enumerate(HTML_BLOCK) if (lone_tag or k < 6) and start.match(s, pos)), None)


def table_cells(row: str) -> int:
    """The cells of a line as cmark-gfm counts them in a table's row (`row_from_string`): an optional
    leading `|`, then cells, each text (an escaped `\\|` included) or nothing before a `|`; 0 for a
    line that is no row."""
    n, i = 0, 0
    m = TABLE_PIPE.match(row)
    if m:
        i = m.end()
    while i < len(row):
        c = TABLE_CELL.match(row, i)
        j = c.end() if c else i
        p = TABLE_PIPE.match(row, j)
        n += bool(c or p)
        if not p:
            break
        i = p.end()
    return n


def read_blocks(lines: list[str]) -> Blocks:
    """The blocks of a README's lines (without anchors) as GitHub's parser reads them: cmark-gfm, with
    GitHub's tables and task lists, which reads CommonMark's block structure line by line (`blocks.c`),
    a tab counting to the next multiple of four columns. For each line:
    1. It goes on in each open block in turn (`check_open_blocks`): a block quote when it has its `>`
       indented less than four columns; a list item when it is indented to the item's content column,
       or is blank and the item holds a block; a fenced code block until its closing fence; an indented
       code block when it is indented four columns, or blank; an HTML block until its end (a blank
       line, or the text that ends its type); a paragraph unless blank; a list and a thematic break
       always; a table when it reads as a row (`table_cells`); a heading or a table's row never.
    2. Where the blocks it goes on in end, it opens blocks (`open_new_blocks`), as long as each it
       opens can hold another: a quote, an ATX heading, a fence, an HTML block (one that starts with a
       lone tag cannot interrupt a paragraph), the underline of a setext heading (under a paragraph
       that is not only link reference definitions, which it reads, `resolve`; under one that is, the
       line goes on in the paragraph), a thematic break, a list item (indented less than four
       columns; one that interrupts a paragraph has text, and is numbered 1 if ordered; its content
       column is after the spaces that follow its marker, or one column after the marker when five
       or more, or none but the line's end, follow it), an indented code block (four columns or more,
       unless the last line read is in a paragraph), a table (a delimiter row under a paragraph whose
       last line has as many cells, `TABLE_DELIMITER`) and a table's row (a line under a table). A
       block opened where another cannot hold it closes that one (`add_child`). A task list item's
       `[ ]` is passed over.
    3. Its text (`add_text_to_container`): when it opens nothing and does not go on in every block,
       while the last line read is in a paragraph, it goes on in that paragraph (a lazy continuation
       line); else the blocks it does not go on in are closed, and its text goes to the block left
       open (an HTML block ends on the line holding the text that ends its type), or to a new
       paragraph. A blank line goes to no paragraph.
    When a paragraph is closed (or, at the end, left open), cmark-gfm reads the link reference
    definitions its text opens with (`resolve`); a paragraph that is nothing else is none: it is
    removed from its container, and a list item left with no block ends at the next blank line. A
    paragraph that becomes a table reads none. The lines of the definitions are kept, as definitions
    (`Blocks.definitions`), with their labels, and so are the lazy lines with a tab before their text
    (`Blocks.tabbed`)."""
    kind: dict[int, str] = {}
    paragraphs: list[_Block] = []
    codes: list[_Block] = []
    defined: set[int] = set()
    labels: set[str] = set()
    found: list[tuple[str, str]] = []           # each definition's label, and its text with the title it scanned
    tabbed: set[int] = set()

    def resolve(para: _Block) -> bool:
        """Read the link reference definitions that what is left of the paragraph's text opens with
        (`definitions`, each of its lines followed by a line break): their lines are definitions and
        leave the paragraph's text; whether text is left."""
        rows, para.start = para.lines[para.defined:], para.defined
        if not rows or not lines[rows[0][0] - 1].startswith("[", rows[0][1]):
            return bool(rows)
        text = "".join(lines[no - 1][at:] + "\n" for no, at, _b in rows)
        start = 0
        for label, end, title in definitions(text):
            found.append((label, text[start:end] + title))
            labels.add(normal_label(label))
            start = end
        count = text.count("\n", 0, start)
        defined.update(no for no, _at, _b in rows[:count])
        para.defined += count
        return para.defined < len(para.lines)

    def close(block: _Block) -> _Block:
        """Close the block (a paragraph of link reference definitions only is removed); its container."""
        block.open = False
        if block.kind == "para" and block.data != "definitions" and not resolve(block):
            block.data = "definitions"
            block.parent.children -= 1
            if block.parent.last is block:
                block.parent.last = None
        return block.parent

    def add_child(parent: _Block, what: str, data=None) -> _Block:
        while not (parent.kind in ("document", "quote", "item") and what not in ("item", "row")
                   or (parent.kind, what) in (("list", "item"), ("table", "row"))):
            parent = close(parent)
        child = _Block(what, parent, data)
        parent.last = child
        parent.children += 1
        (paragraphs if what == "para" else codes if what == "code" else []).append(child)
        return child

    root = current = _Block("document", None)
    for no, raw in enumerate(lines, 1):
        # the lines at the top level that the steps below would only add to a paragraph, or that close it
        if current is root or current.kind == "para" and current.parent is root:
            if raw and raw[0] not in OPENS and raw[0] not in " \t\r":
                if current is root:
                    current = add_child(root, "para")
                current.lines.append((no, 0, False))
                continue
            if not raw.strip(" \t\r"):
                if current is not root:
                    current = close(current)
                continue
        ln = _Cursor(raw.removesuffix("\r"))
        s = ln.s
        # 1. the open blocks the line goes on in
        container, every, closed = root, True, False
        while container.last is not None and container.last.open:
            node = container.last
            ln.first_nonspace()
            if node.kind == "para":
                ok = not ln.blank
            elif node.kind == "list":
                ok = True
            elif node.kind == "quote":
                ok = ln.indent <= 3 and ln.p[ln.first] == ">"
                if ok:
                    ln.advance(ln.indent + 1, True)
                    if ln.p[ln.offset] in " \t":
                        ln.advance(1, True)
            elif node.kind in ("item", "code"):
                column = node.data if node.kind == "item" else 4
                ok = ln.indent >= column or ln.blank and (node.kind == "code" or node.children > 0)
                if ln.indent >= column:
                    ln.advance(column, True)
                elif ok:
                    ln.advance(ln.first - ln.offset, False)
            elif node.kind == "fence":
                char, length, shift = node.data
                m = FENCE_STOP.match(s, ln.first) if ln.indent <= 3 and ln.p[ln.first] == char else None
                if m and m.end(1) - m.start(1) >= length:        # its closing fence: nothing else on the line
                    kind[no], node.open, current, closed = "fence", False, node.parent, True
                    break
                while shift and ln.p[ln.offset] in " \t":
                    ln.advance(1, True)
                    shift -= 1
                ok = True
            elif node.kind == "html":
                ok = node.data is not None or not ln.blank
            elif node.kind == "table":
                ok = table_cells(s[ln.first:]) > 0
            else:
                ok = node.kind == "break"
            if not ok:
                every = False
                break
            container = node
        if closed:
            continue
        matched = container
        # 2. the blocks the line opens
        lazy = current.kind == "para"
        while container.kind not in ("code", "fence", "html"):
            ln.first_nonspace()
            indented = ln.indent >= 4
            c = ln.p[ln.first]
            if not indented and c not in OPENS and container.kind != "table":
                break                                               # text, which opens no block
            if not indented and c == ">":
                ln.advance(ln.first + 1 - ln.offset, False)
                if ln.p[ln.offset] in " \t":
                    ln.advance(1, True)
                container = add_child(container, "quote")
            elif not indented and c == "#" and (m := ATX_START.match(s, ln.first)):
                ln.advance(m.end() - ln.offset, False)
                container = add_child(container, "heading")
                kind[no] = "heading"
            elif not indented and c in "`~" and (m := FENCE_START.match(s, ln.first)):
                container = add_child(container, "fence", (c, m.end() - m.start(), ln.first - ln.offset))
                ln.advance(m.end() - ln.offset, False)
            elif not indented and c == "<" and (t := html_start(s, ln.first, container.kind != "para")) is not None:
                container = add_child(container, "html", HTML_BLOCK[t][1])
            elif not indented and c in "=-" and container.kind == "para" and SETEXT_LINE.match(s, ln.first):
                if resolve(container):
                    container.kind = kind[no] = "heading"
                    ln.advance(len(s) - ln.offset, False)
            elif not indented and c in "-*_" and not (container.kind == "para" and not every) \
                    and THEMATIC_BREAK.match(s, ln.first):
                container = add_child(container, "break")
                kind[no] = "break"
                ln.advance(len(s) - ln.offset, False)
            elif ln.indent < 4 and (c in "-+*" or "0" <= c <= "9") \
                    and (m := item_mark(s, ln.first, container.kind == "para")):
                width = m.end() - m.start()
                ln.advance(ln.first + width - ln.offset, False)
                saved = ln.partial, ln.offset, ln.column
                while ln.column - saved[2] <= 5 and ln.p[ln.offset] in " \t":
                    ln.advance(1, True)
                spaces = ln.column - saved[2]
                padding = width + spaces
                if spaces >= 5 or spaces < 1 or ln.p[ln.offset] in "\n\r":
                    padding = width + 1
                    ln.partial, ln.offset, ln.column = saved
                    if spaces > 0:
                        ln.advance(1, True)
                marker = s[m.end() - 1] if m.group(1) is not None else s[m.start()]
                if container.kind != "list" or container.data != marker:
                    container = add_child(container, "list", marker)
                container = add_child(container, "item", ln.indent + padding)
            elif indented and not lazy and not ln.blank:
                ln.advance(4, True)
                container = add_child(container, "code")
            else:
                if not indented and container.kind == "para" and container.data is None and c in "|:-" \
                        and TABLE_DELIMITER.match(s, ln.first):
                    last, at, _b = container.lines[-1]
                    if table_cells(lines[last - 1][at:]) == table_cells(s[ln.first:]):
                        container.kind, container.data, kind[no] = "table", last, "table"
                        ln.advance(len(s) - ln.offset, False)
                    else:
                        container.data = "tried"
                elif not indented and container.kind == "table" and not ln.blank:
                    container = add_child(container, "row")
                    kind[no] = "table"
                    ln.advance(len(s) - ln.offset, False)
                elif container.kind == "item" and TASK.match(s):
                    ln.advance(3, False)
                break
            if container.kind in ("para", "heading", "code", "fence"):
                break
            lazy = False
        # 3. the line's text
        ln.first_nonspace()
        if current is not matched and container is matched and not ln.blank and current.kind == "para":
            # a lazy continuation line, which cmark-gfm adds from where its containers left it: it writes the
            # rest of a tab that one of them took in part as spaces, where this reader keeps the tab (`unsure`)
            if "\t" in s[:ln.first]:
                tabbed.add(no)
            current.lines.append((no, ln.offset, False))
            continue
        while current is not matched:
            current = close(current)
        if container.kind in ("code", "fence", "html"):
            container.lines.append((no, ln.offset, ln.blank))
            if s.strip():
                kind[no] = container.kind
            if container.kind == "html" and container.data is not None and container.data.search(s, ln.first):
                container.open = False
                container = container.parent
        elif ln.blank or container.kind == "heading":
            pass
        else:
            if container.kind != "para":
                container = add_child(container, "para")
            container.lines.append((no, ln.first, False))
        current = container
    text: dict[int, tuple[int, int]] = {}
    opening: dict[int, tuple[tuple[int, int], ...]] = {}
    for p in paragraphs:
        if p.open and p.kind == "para" and p.data != "definitions" and not resolve(p):
            p.data = "definitions"
        if p.data == "definitions":
            continue
        if p.start < p.defined and p.kind != "table":
            opening[p.lines[p.defined][0]] = tuple((no, at) for no, at, _b in p.lines[p.start:p.defined])
        for k, (no, at, _blank) in enumerate(p.lines):
            if p.kind == "table" and no >= p.data:
                kind[no] = "table"
            else:
                kind[no] = "heading" if p.kind == "heading" else "para"
                if k >= p.defined:
                    text[no] = (p.lines[p.defined][0], at)
    code: set[int] = set()
    for b in codes:
        rows = b.lines
        while rows and rows[-1][2]:
            rows.pop()
        code.update(no for no, _at, _blank in rows)
    labels.discard("")
    return Blocks(kind, text, code, defined, frozenset(labels), opening, references(lines, found, defined),
                  frozenset(tabbed))


def references(lines: list[str], found: list[tuple[str, str]], defined: Iterable[int] = ()) -> References:
    """The link reference definitions of a README's lines, each as (label, its text followed by the title
    it scanned), as `read_inline` looks references up in them; and whether their uses may expand to more
    bytes than cmark-gfm allows (`References.full`), past which it resolves no reference: `EXPANSION` or
    the size of the document, whichever is larger (`max_ref_size`; the README's text without anchors is
    no larger than the document GitHub renders).
    The bound is the number of `[` in the README outside the lines `defined`, the lines of its
    definitions (`Blocks.definitions`; none given, every `[` counts), times the most that one definition
    may expand to. It is at least what cmark-gfm counts, whatever labels it matches and however it folds
    or reads them:
    - every reference it resolves closes a `[` (or `![`) that it read as an opener in inline text, and
      takes that off its stack, so it resolves at most as many references as its inline text holds `[`.
      That text is the README's with characters taken away or replaced, none by a `[`: the marks of
      containers (a task item's `[ ]` among them), a CRLF line break read as one byte, `\\|` in a table's
      cell read as `|` (so `[a\\|b]` there is looked up as `a|b`), a NUL read as U+FFFD (a README with a
      NUL is not tagged at all: `unread`); an entity such as `&#91;` is text, never a bracket. And it is
      without the lines of the link reference definitions, which cmark-gfm takes out of their paragraph
      before it reads inline text: a definition ends at the end of a line, so such a line holds no inline
      text, also where a title runs over several lines; the lines of a paragraph after its definitions,
      a title that cmark-gfm scanned and kept after ending the definition before it among them, are no
      definition's lines (`read_blocks.resolve` counts the line breaks up to the end of the last
      definition), and their `[` count. The lines left out are those `read_blocks` reads as definitions,
      by cmark-gfm's rules on the characters cmark-gfm reads: where those differ in a way that could make
      a definition for one and not for the other, the README is not tagged at all (a NUL, a byte order
      mark, a lone carriage return: `unread`; a tab that a container takes in part, which may make a
      label of 1000 bytes one of 1001 for cmark-gfm: `Blocks.tabbed`), and a CRLF line break counts one
      byte, as for cmark-gfm. The lookups rest on the same lines: a definition this tool did not read, or
      read where cmark-gfm does not, would already make it resolve references otherwise;
    - a reference counts the destination and the title of its definition as cmark-gfm stores them:
      unescaped, which takes bytes away, with entities decoded, which adds one byte each at most
      (`&nLt;`, five bytes, decodes to six), a tab that a container takes in part read as up to three
      spaces, and the title being the one it scanned, also when it ended the definition before that
      title and kept it (`link_definition`). So none counts more than the bytes of its definition's text
      and of the title it scanned (a title inside the text is counted twice, which only makes the bound
      larger), one more for each `&` and two more for each tab or NUL."""
    if not found:
        return References(frozenset(), frozenset())
    wild = any(unknown(label) for label, _text in found)
    largest = max(len(text.encode("utf-8", "surrogatepass")) + text.count("&") + 2 * (text.count("\t") + text.count("\0"))
                  for _label, text in found)
    whole = "\n".join(lines)
    openers = whole.count("[") - sum(lines[no - 1].count("[") for no in set(defined))
    full = openers * largest > max(EXPANSION, len(whole.encode("utf-8", "surrogatepass")))
    labels = frozenset(normal_label(label) for label, _text in found) - {""}
    return References(labels, frozenset(ascii_label(label) for label, _text in found), wild, full)


def code_lines(lines: list[str]) -> set[int]:
    """The lines of the indented code blocks of a README's lines (`read_blocks`)."""
    return read_blocks(lines).code


def paragraph(lines: list[str], blocks: Blocks, no: int) -> tuple[str, int]:
    """The text of the paragraph that holds the line `no` (its lines, each from where its text starts,
    joined by line breaks), or of the line alone when it is in no paragraph; and what to add to an
    offset in the line to have the offset in that text."""
    if no not in blocks.text:
        return lines[no - 1], 0
    first, parts, shift = blocks.text[no][0], [], 0
    n = first
    while n <= len(lines) and blocks.text.get(n, (0, 0))[0] == first:
        at = blocks.text[n][1]
        if n == no:
            shift = sum(len(p) + 1 for p in parts) - at
        parts.append(lines[n - 1][at:])
        n += 1
    return "\n".join(parts), shift


def anchor_changes(text: str, at: int, read: tuple | None = None, refs: References | frozenset[str] = frozenset(),
                   doubt: list[int] | None = None) -> str | None:
    """What an anchor put into `text` at `at` would change in how GitHub reads it (`read_inline` with
    the definitions `refs`, or `read` if it is given; a reference that may resolve either way goes to
    `doubt`), or None: raw HTML left open before it would take it in (a span would change), a link or
    image would end elsewhere or no longer be one, or the emphasis delimiters would pair otherwise (the
    character after a run of them would be `<`, which may let the run open emphasis as well as close
    it), for this Python's classes of characters (`PAIRING`) or for one that GitHub's build may have
    (`pairs_unsure`, `CLASSES`)."""
    tag = anchor("2bbbbb")                   # every tag has characters of the same kinds
    spans, pairs, tokens = read or read_inline(text, refs, doubt)
    new_spans, new_pairs, new_tokens = read_inline(text[:at] + tag + text[at:], refs, doubt)
    moved = sorted([(a + (a >= at) * len(tag), b + (b > at) * len(tag), what) for a, b, what in spans]
                   + [(at + a, at + b, what) for a, b, what in inline_spans(tag)])
    if sorted(new_spans) != moved:
        other = lambda found: [x for x in found if x[2] not in LINK_SPANS]  # noqa: E731
        return ALONE if other(sorted(new_spans)) != other(moved) else LINKED
    if sorted(new_pairs) != sorted((a + (a >= at) * len(tag), b + (b >= at) * len(tag), k) for a, b, k in pairs):
        return PAIRING
    if pairs_unsure(tokens, new_tokens, at, len(tag)):
        return CLASSES
    return None


def skip_reason(lines: list[str], unit: gen.Unit, blocks: Blocks) -> str | None:
    """Why an anchor on the line of `unit` would be wrong, or None. `lines` are the README's lines
    without anchors, `blocks` their blocks (`read_blocks`).
    - A unit on a line of an indented or fenced code block, which shows the anchor as text, of an
      HTML block, which passes the line on as raw HTML, or of a link reference definition, which
      GitHub does not show (`literal`).
    - A bold label that does not open a block: the line before it is text (neither blank nor absent,
      nor a heading or a code fence that ends a block), and the label is no list item, each as cmark-gfm
      reads it. Such a line renders inside the paragraph above it, and is most often a bold id in
      running prose.
    - A bold label on a row of a table, whose cells GitHub reads one by one, or in a paragraph whose last
      line GitHub reads as a table's header row (`TABLE_ABOVE`).
    - A shape whose rendering the anchor would change: a label closed by `***` (the anchor would split
      the delimiter), a label whose closing `**` lies inside a span that GitHub takes as written
      (`read_inline` of its paragraph, with the README's link reference definitions: a code span, where
      the anchor would show as text, raw HTML, an autolink, a web address, a link's text, destination
      or label, an image's description) or inside `$…$` math, a closing `**` that closes
      nothing (escaped or after a space, where the anchor would sit inside the label's text; or after
      punctuation and before a letter or digit, where the anchor would make it close), a heading
      whose text ends in a backslash (which would escape the anchor), an anchor that would not stand
      alone, would change a link, or would make the emphasis around it pair otherwise
      (`anchor_changes`), or would break a link reference definition that opens its paragraph
      (`definitions_change`).
    - A heading or a paragraph whose reading, with the anchor or without, meets a reference that GitHub
      may resolve otherwise than this tool can tell (`References.resolves`), which may decide all of
      the above; or whose text this tool does not read as GitHub may, whatever the anchor would do
      (`outright`).
    - A heading for the generator that is no ATX heading for GitHub, or one whose text is not the
      generator's: GitHub keeps around it the white space other than spaces and tabs that the generator
      leaves out (`NOT_A_HEADING`)."""
    line = lines[unit.line - 1]
    block = literal(blocks, unit.line)
    if block:
        what, _note, would = LITERAL[block]
        return f"the line is in {what}, {would}"
    doubt: list[int] = []
    if unit.how == "heading":
        m = gen.HEADING.match(line)
        if blocks.kind.get(unit.line) != "heading" or unit.line in blocks.text \
                or line[:m.start(2)].strip("# \t") or line[m.end(2):].rstrip("\r").strip("# \t"):
            return NOT_A_HEADING
        text = m.group(2)
        if (len(text) - len(text.rstrip("\\"))) % 2:
            return "the heading's text ends in a backslash, which would escape the anchor"
        read = read_inline(text, blocks.refs, doubt)
        changes = None if doubt else outright(text, read, blocks.refs) or \
            anchor_changes(text, len(text), read, blocks.refs, doubt)
        return UNSURE if doubt else changes
    prev = lines[unit.line - 2] if unit.line > 1 else ""
    # white space as cmark-gfm reads it here, not as Python does (which takes in U+00A0, U+2003 and the
    # like, text for cmark-gfm): a blank line holds only spaces and tabs, a list item's marker is followed by
    # a space, a tab or the line's end (`ITEM_MARK`), and so are the hashes of an ATX heading (`ATX_START`)
    if prev.strip(" \t\r") and not ITEM_MARK.match(line, len(line) - len(line.lstrip(" \t"))) \
            and not (gen.HEADING.match(prev) and ATX_START.match(prev.removesuffix("\r"))) \
            and not gen.FENCE_CLOSE.match(prev):
        return PROSE + "; a blank line before it makes it a label"
    if blocks.kind.get(unit.line) == "table":
        return TABLE
    if unit.line in blocks.text:
        last = unit.line
        while blocks.text.get(last + 1, (0, 0))[0] == blocks.text[unit.line][0]:
            last += 1
        if blocks.kind.get(last + 1) == "table":
            return TABLE_ABOVE
    m = gen.BOLD.match(line)
    close = m.end(1)                     # where the closing `**` starts
    before, after = line[close - 1], line[close + 2:close + 3]
    if after == "*":
        return "the label closes with ***, which the anchor would split"
    text, shift = paragraph(lines, blocks, unit.line)
    read = read_inline(text, blocks.refs, doubt)
    if doubt:
        return UNSURE
    inside = next((what for a, b, what in read[0] if a < close + shift < b), None)
    if inside:
        return f"the closing ** of the label lies inside {inside}"
    if any(a < close < b for a, b in math_spans(line)):
        return "the closing ** of the label lies inside $…$ math"
    if (len(line[:close]) - len(line[:close].rstrip("\\"))) % 2 or before.isspace():
        return "the closing ** of the label closes nothing"
    if punctuation(before) and after and not after.isspace() and not punctuation(after):
        return "the closing ** of the label closes nothing, and the anchor would make it close"
    reason = outright(text, read, blocks.refs)
    if reason:
        return reason
    changes = anchor_changes(text, close + shift + 2, read, blocks.refs, doubt)
    if doubt:
        return UNSURE
    return changes or definitions_change(lines, blocks, unit.line, text, close + shift + 2)


def outright(text: str, read: tuple, refs: References) -> str | None:
    """Why a heading's text, or a label's paragraph, read as `read` (`read_inline`), is no place for an
    anchor whatever the anchor would change, or None; each a construct that this tool does not read as
    GitHub may:
    - a `[` before `^`, `\\^` or `&` (`CARET_OPEN`), which GitHub, with footnotes on, may read as a
      footnote reference, and then shows the text up to the next `]` as written, whether a footnote is
      defined or not (`CARET`);
    - a `[` while the README's references may expand past what cmark-gfm allows (`References.full`):
      any bracket may then be a reference that GitHub does not resolve (`UNSURE`);
    - a bare web address, `www.` or `://` outside code spans, raw HTML, autolinks and the destinations
      and labels of links (`WEB`).
    cmark-gfm reads a footnote reference where a `]` closes a `[` that is no link and the node it read
    right after that `[` is text that starts with `^`. That node is read from the character after the
    `[`, as written (the README with a NUL, a byte order mark, a lone carriage return or a tab that
    a container takes in part is not tagged at all: `Tags.skip`): text that starts there, so with `^`
    itself; a backslash escape, which is text of the character escaped, so `\\^`; an entity, which is
    text of what it decodes to (`&Hat;`, `&#94;`, `&#x5E;`: every `&` counts); or else no text, or text
    of its own first character (a code span, raw HTML, an autolink, a line break, a run of `*`, `_` or
    `~`, a bracket, a `!`, `<` or `]` read as text). So every `[` it may read so is one the pattern
    finds; an escaped `\\[`, which opens nothing, is found as well."""
    if CARET_OPEN.search(text):
        return CARET
    if refs.full and "[" in text:
        return UNSURE
    plain = list(text)
    for a, b, what in read[0]:
        if what not in ("a web address", "the text of a link"):
            plain[a:b] = " " * (b - a)
    return WEB if WEB_START.search("".join(plain)) else None


def footnote_definition(text: str) -> bool:
    """Whether the text holds `[^label]:` anywhere, which cmark-gfm reads as a footnote definition where
    it opens a block: a label of characters other than `]`, white space and NUL. From each `]:` back
    over the characters a label may hold, to a `[^` with one of them after it: no character is passed
    twice."""
    i = text.find("]:")
    while i >= 0:
        k = i
        while k and text[k - 1] not in "] \t\r\n\x00":
            k -= 1
        if i - k >= 3 and text.find("[^", k, i - 1) >= 0:
            return True
        i = text.find("]:", i + 2)
    return False


def unread(text: str) -> str | None:
    """Why no unit of a README (its text without anchors) can be tagged, or None: a carriage return that
    no line feed follows (GitHub breaks the line there, while this tool and the generator read lines
    between line feeds); a backslash right before a CRLF line break (`ESCAPED_CRLF`: cmark-gfm reads each
    line without its line break and puts one line feed after it, so what follows the backslash is a line
    feed for it and a carriage return for this tool; inside a destination in `<…>` a backslash passes the
    next character, and the two then end the destination at different places, so that a link or a link
    reference definition for GitHub is none for this tool: every reading of a backslash before a line
    break is left to the README without one); a byte order mark that opens the README, which GitHub drops and this tool and
    the generator read as the first character of line 1, or a NUL, which GitHub reads as U+FFFD
    (`REWRITTEN`); a vertical tab, a form feed or a character from U+001C to U+001F (`CONTROL`); or
    `[^label]:` wherever it lies (`footnote_definition`): GitHub may read it as a footnote definition,
    which it renders elsewhere or not at all, and this tool reads none.
    Python counts the six characters of `CONTROL_SPACE` as white space (`\\s`, `strip`, `split`,
    `isspace`), and all of them but U+001F as line ends (`splitlines`). cmark-gfm counts U+000B and
    U+000C as white space in some places only (before the markers of a table's delimiter row, after the
    tag name that opens an HTML block, between an inline link's parts; U+000C next to an emphasis
    delimiter as well), and not where it measures indentation, finds a blank line or reads a
    definition's destination; U+001C to U+001F in none of these places. So the generator, whose
    patterns use `\\s`, may find a unit where GitHub reads text (`###\\v1.1`, `-\\x1c**1.1 \u2026**`), and the
    block reader, the emphasis rules and the rules for addresses and tables would each have to follow
    cmark-gfm's choice for each of these characters construct by construct; a README that holds one is
    not tagged at all, whatever construct the character is in."""
    if re.search(r"\r(?!\n)", text):
        return LONE_CR
    if "\\\r\n" in text:
        return ESCAPED_CRLF
    if text.startswith("\ufeff") or "\0" in text:
        return REWRITTEN
    if any(c in text for c in CONTROL_SPACE):
        return CONTROL
    if footnote_definition(text):
        return FOOTNOTES
    return None


def unsure(blocks: Blocks, tagged: int) -> str | None:
    """Why no unit of a README can be tagged, whatever the unit, from its blocks (`read_blocks`) and its
    size in bytes with an anchor on each of its units (`Tags.tagged_size`), or None:
    - a line that goes on in a paragraph lazily with a tab before its text (`Blocks.tabbed`; `TABBED`).
      cmark-gfm adds such a line to its paragraph from where its containers left it, and writes the
      rest of a tab of which one of them took some columns as one to three spaces, where this tool
      keeps the tab, one byte: a label, a reference's text or a definition's label that runs over the
      line break may then be over 1000 bytes for cmark-gfm only, and a link or a definition for one be
      none for the other. Every other line goes to its block past such a tab (a line that goes on in
      its paragraph, or opens one, from its first character that is no space or tab), or into no text
      that this tool reads inline or measures (a line of a code block or an HTML block). Any tab before
      the lazy line's text counts, taken in part or not, so the rule does not rest on this reader's
      count of columns.
    - references that may expand past cmark-gfm's limit (`References.full`) in a README that would hold
      more than `EXPANSION` bytes with an anchor on each unit (`GROWS`). The limit is the larger of
      `EXPANSION` and the size of the document, of which the anchors are part: an anchor that takes the
      document over `EXPANSION` raises the limit, and a reference that resolves then and not before
      takes the budget of later ones, wherever the anchor is. Otherwise no anchor changes which
      references resolve: when the bound on what they expand to (`references`) is at most the limit of
      the README without anchors, the smallest, no lookup reaches the limit, with or without anchors;
      when the README with every anchor holds at most `EXPANSION` bytes, the limit is `EXPANSION` with
      any of its anchors, a unit whose text or paragraph holds a `[` is skipped (`outright`), and an
      anchor elsewhere adds no bracket to the text where cmark-gfm looks references up, so its lookups
      are the same, in the same order. The size counts an anchor on every unit, tagged or not, so that
      the answer does not depend on which units are tagged first."""
    if blocks.tabbed:
        return TABBED
    if blocks.refs.full and tagged > EXPANSION:
        return GROWS
    return None


def definitions_change(lines: list[str], blocks: Blocks, no: int, text: str, at: int) -> str | None:
    """`DEFINES` when an anchor put at `at` into `text`, the text of the paragraph that holds the line
    `no` (`paragraph`), would change the link reference definitions that open that paragraph
    (`Blocks.opening`: where they end, their labels or their titles), else None: the title of a
    definition reads on as far as the text lets it, and the quotes of an anchor may end it there,
    which breaks the definition or gives it that title; a title that cmark-gfm scanned and then left
    out of the definition, which keeps it, may hold the anchor."""
    rows = blocks.opening.get(blocks.text[no][0]) if no in blocks.text else None
    if not rows:
        return None
    head = "".join(lines[n - 1][k:] + "\n" for n, k in rows)
    tagged = text[:at] + anchor("2bbbbb") + text[at:]
    return DEFINES if definitions(head + text + "\n") != definitions(head + tagged + "\n") else None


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
        self._blocks: dict[str, Blocks] = {}
        self._unread: dict[str, str | None] = {}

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

    def blocks(self, path: str) -> Blocks:
        """The blocks of the README (`read_blocks`), read once."""
        if path not in self._blocks:
            self._blocks[path] = read_blocks(self.roadmap[path].readme.lines)
        return self._blocks[path]

    def skip(self, path: str, unit: gen.Unit) -> str | None:
        """Why an anchor on the unit's line would be wrong (`skip_reason`), or None; every unit of a
        README that GitHub divides otherwise than this tool can read (`unread`, of the text without
        anchors, as `assign` sees it: an anchor that breaks what `unread` finds does not hide it), or
        whose units this tool cannot tag surely, whatever the unit (`unsure`)."""
        if path not in self._unread:
            self._unread[path] = unread(gen.strip_tags(self.text[path])) \
                or unsure(self.blocks(path), self.tagged_size(path))
        return self._unread[path] or skip_reason(self.roadmap[path].readme.lines, unit, self.blocks(path))

    def tagged_size(self, path: str) -> int:
        """The bytes of the README with an anchor on each of its units: the file's, and those of one anchor
        more for each unit that has none on its line."""
        have = {a.line for a in self.anchors[path]}
        missing = sum(line not in have for line in self.units(path))
        return len(self.text[path].encode("utf-8", "surrogatepass")) + missing * len(anchor("2bbbbb"))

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
        it (the tag, the README, the unit's id, or the text of its line; the units that carry a tag, by
        README and id, in that order, whatever their order in the files):
        1. a tag carried by two units;
        2. an anchor on a line that defines no structural unit, on a unit that `assign` does not tag
           (a unit on a line of a code block or an HTML block is one), not where the syntax puts it on the
           line of its unit, or two anchors on one line;
        3. a retired tag that a unit carries;
        4. a line of the list of retired tags that is no tag, a tag retired twice, a replacement
           (`TAG -> NEWTAG`) that no unit carries and is not retired, a loop of replacements;
        5. a README that is not valid UTF-8."""
        found = [Problem(path, line, message, ("utf-8", path)) for path, (line, message) in self.invalid.items()]
        for tag in sorted(self.anchored):
            places = self.places(tag)
            carriers = tuple(sorted((p, self.units(p)[n].own) for p, n in places))   # whatever their order in the file
            if len(places) > 1:
                others = ", ".join(f"{p}:{n}" for p, n in places[1:])
                found.append(Problem(*places[0], f"tag {tag} is carried by {len(places)} units: here and {others}",
                                     ("two units", tag, carriers)))
            if places and tag in self.retired:
                found.append(Problem(*places[0], f"tag {tag} is retired, and a retired tag is never given again",
                                     ("retired", tag, carriers)))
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
                block = LITERAL.get(literal(self.blocks(path), line))
                note = f", in {block[0]}, {block[1]}" if block else ""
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

    def found(self, tag: str) -> list[str]:
        """The lines of `where` for a tag that a unit or an anchor carries or that is retired; none for
        a tag that is none of these. Whether a tag is known is read from this, never from the text of a
        line: a section may be titled `unknown`."""
        out = []
        for path, line in self.places(tag):
            u = self.units(path)[line]
            out.append(f"{tag}  {path}:{line}  {self.roadmap[path].name} {gen.label_of(*u.own)}  {self.title(path, u)}")
        out += [f"{tag}  {path}:{a.line}  on a line that defines no unit" for path, a in self.anchored.get(tag, ())
                if a.line not in self.units(path)]
        if tag in self.retired:
            out.append(f"{tag}  retired" + (f" -> {self.retired[tag]}" if self.retired[tag] else ""))
        return out

    def where(self, tag: str) -> list[str]:
        """`TAG  path:line  Name §id  title` for each unit that carries the tag; `TAG  path:line  on a line
        that defines no unit` for an anchor elsewhere; else `TAG  retired` (with its replacement, if
        any) or `TAG  unknown`."""
        return self.found(tag) or [f"{tag}  unknown"]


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
        sys.stdout.write(gen.readme_text(pathlib.Path(args.path).read_bytes()))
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
        print("\n".join(line for tag in args.tags for line in tags.where(tag)))
        return 0 if all(tags.found(tag) for tag in args.tags) else 1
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
        if gen.readme_text((root / path).read_bytes()) != gen.strip_tags(tags.text[path]):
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
