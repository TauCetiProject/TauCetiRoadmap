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
# the patterns of cmark-gfm, GitHub's Markdown parser (`read_blocks`), each matched where the text of a
# line starts, after the marks of its containers and its indentation, on the line without its line break
ATX_START = re.compile(r"#{1,6}(?:[ \t]+|$)")
FENCE_START = re.compile(r"`{3,}(?=[^`]*$)|~{3,}")
FENCE_STOP = re.compile(r"(`{3,}|~{3,})[ \t]*$")
SETEXT_LINE = re.compile(r"(?:=+|-+)[ \t]*$")
THEMATIC_BREAK = re.compile(r"([-*_])(?:[ \t]*\1){2,}[ \t]*$")
ITEM_MARK = re.compile(r"[-+*](?=[ \t\v\f\r]|$)|([0-9]{1,9})[.)](?=[ \t\v\f\r]|$)")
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
SCHEME_LINK = re.compile(r"(?:https?|ftp)://([A-Za-z0-9])[^ \t\n\v\f\r<]*", re.I)   # a bare web address
WWW_LINK = re.compile(r"www\.[^ \t\n\v\f\r<]*")
HOST = re.compile(r"[^ \t\n\v\f\r<>/?#:]*")
LINK_TAIL = re.compile(r"\]\(" + SP + r"*(?:<[^<>\n]*>|(?:[^\s()\\]|\\.|\((?:[^\s()\\]|\\.)*\))*)(?:" + SP +
                       r"+(?:\"(?:[^\"\\]|\\.)*\"|'(?:[^'\\]|\\.)*'|\((?:[^()\\]|\\.)*\)))?" + SP + r"*\)", re.S)
OPENS = frozenset(">#`~<=-*_+0123456789|:[")        # the characters a line that opens a block starts with
ASCII_PUNCTUATION = frozenset("!\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~")
# a link reference definition, where a paragraph's text, or what the definitions before it leave of it,
# starts: a label with a character other than a space, `:`, a destination and a title, each after spaces
# and at most one line break; the title is left out when the line it ends holds more
LINK_DEFINITION = re.compile(r"\[[ \t\n]*(?:[^\[\]\\\s]|\\.)(?:[^\[\]\\]|\\.)*\]:[ \t]*\n?[ \t]*"
                             r"(?:<(?:[^<>\n\\]|\\.)*>|(?!<)(?:[^\s()\\]|\\.|\((?:[^\s()\\]|\\.)*\))+)"
                             r"(?:(?:[ \t]*\n[ \t]*|[ \t]+)"
                             r"(?:\"(?:[^\"\\]|\\.)*\"|'(?:[^'\\]|\\.)*'|\((?:[^()\\]|\\.)*\)))?"
                             r"[ \t]*(?:\n|$)")
PROSE = "a bold label inside running prose (the line before it is text, and it is no list item)"
ALONE = "the anchor would not stand alone: raw HTML left open before it would take it in"
PAIRING = "the anchor would change how the emphasis delimiters around it pair (the run before it could open as well)"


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


def read_inline(text: str) -> tuple[list[tuple[int, int, str]], list[tuple[int, int, int]]]:
    """How GitHub's parser, cmark-gfm, reads the inline text of a paragraph (its lines joined by line
    breaks), from left to right, each construct from where the one before ends:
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
    - a link: `[`, or `![` for an image, and the next `]` (the brackets nest) followed by a destination
      and a title, `(…)`; its text, and its destination; or an image's description and destination,
      which GitHub puts into the image's attributes; no link is in a link;
    - a run of `*` or `_`, or one or two `~`, is an emphasis delimiter, which may open and may close
      as CommonMark's flanking rules say (`flanking`; the characters around a run of `*` or `_` are
      read past any `~`, as cmark-gfm does); brackets `[`, `![` and `]` bound links.
    Return the spans whose characters GitHub takes as written, where no delimiter is and an anchor
    put in is no anchor, as (start, end, what); and how the delimiters pair (`pair_delimiters`), as
    (start of the opening run, start of the closing run, characters used). A reference link (`[a][b]`)
    is read as text: its brackets bound nothing."""
    spans: list[tuple[int, int, str]] = []
    tokens: list[tuple] = []        # ("run", start, length, character, can open, can close), ("[", image), ("]", link)
    brackets: list[list] = []       # the open brackets: [start, image, active]; inside one no web address is read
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
            start, image, active = brackets.pop()
            m = LINK_TAIL.match(text, i) if active else None
            tokens.append(("]", m is not None))
            if m and image:
                spans.append((start, m.end(), "an image's description"))     # GitHub puts it in an attribute
            elif m:
                spans += [(start, i + 1, "the text of a link"), (i + 1, m.end(), "a link's destination")]
                for b in brackets:
                    b[2] = False                                    # no link in a link
            i = m.end() if m else i + 1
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
            can_open, can_close = flanking(text[a] if a >= 0 else "\n", text[b] if b < n else "\n", c)
            if (can_open or can_close) and (c != "~" or j - i <= 2):
                tokens.append(("run", i, j - i, c, can_open, can_close))
            i = j
        elif c == "[" or c == "!" and text.startswith("[", i + 1):
            tokens.append(("[", c == "!"))
            brackets.append([i, c == "!", True])
            i += 1 if c == "[" else 2
        else:
            i += 1
    return spans, pair_delimiters(tokens)


def inline_spans(text: str) -> list[tuple[int, int, str]]:
    """The spans of a text whose characters GitHub takes as written (`read_inline`)."""
    return read_inline(text)[0]


def space(c: str) -> bool:
    """A white space character as cmark-gfm counts it."""
    return c in " \t\n\v\f\r\xa0\u1680\u202f\u205f\u3000" or "\u2000" <= c <= "\u200a"


def punctuation(c: str) -> bool:
    """A punctuation character as cmark-gfm counts it for emphasis: ASCII punctuation, or a Unicode
    punctuation character (category P)."""
    return c in ASCII_PUNCTUATION or unicodedata.category(c)[0] == "P"


def flanking(before: str, after: str, c: str) -> tuple[bool, bool]:
    """Whether a run of `c` between the characters `before` and `after` (a line break at either end
    of the text) may open emphasis, and may close it: CommonMark's left- and right-flanking rules, and
    for `_`, its rules inside a word."""
    left = not space(after) and (not punctuation(after) or space(before) or punctuation(before))
    right = not space(before) and (not punctuation(before) or space(after) or punctuation(after))
    if c == "_":
        return left and (not right or punctuation(before)), right and (not left or punctuation(after))
    return left, right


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
    or `ftp://` (in any case, after no letter) and a letter or digit, or `www.` (after a space, `*`,
    `_`, `~`, `(` or nothing), whose host has no `_` in its last two parts, to the next space or `<`,
    without the punctuation that ends it (`web_link_end`)."""
    m = SCHEME_LINK.match(text, i)
    if m:
        if i and text[i - 1].isascii() and text[i - 1].isalpha():
            return None
        host = HOST.match(text, m.start(1)).group()
    else:
        m = WWW_LINK.match(text, i)
        if m is None or i and text[i - 1] not in "*_~(" and not space(text[i - 1]):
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
    - `code`: the lines of the indented code blocks, with the blank lines between two of their lines."""
    kind: dict[int, str]
    text: dict[int, tuple[int, int]]
    code: set[int]


# the blocks whose lines are no place for an anchor: what each is, what it does with an anchor on a line
# that defines no unit, and what it would do with the anchor of a unit
LITERAL = {"code": ("an indented code block", "which shows it as text", "which would show the anchor as text"),
           "fence": ("a fenced code block", "which shows it as text", "which would show the anchor as text"),
           "html": ("an HTML block", "which GitHub passes on as raw HTML",
                    "which GitHub would pass on as raw HTML, reading no Markdown in it")}


class _Block:
    """A block of `read_blocks`: its kind, the block it is in, its last child, whether it is open, what
    it needs (a list's marker, an item's content column, a fence, the text that ends an HTML block,
    whether a paragraph was tried as a table's header, or the line of that header), how many
    blocks it holds, and the lines of its text or code as (line, offset of its text, blank)."""
    __slots__ = ("kind", "parent", "last", "open", "data", "children", "lines")

    def __init__(self, kind: str, parent: _Block | None, data=None):
        self.kind, self.parent, self.data = kind, parent, data
        self.last: _Block | None = None
        self.open = True
        self.children = 0
        self.lines: list[tuple[int, int, bool]] = []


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


def definitions_only(text: str) -> bool:
    """Whether a paragraph's text is link reference definitions and nothing else (`LINK_DEFINITION`)."""
    i = 0
    while i < len(text):
        m = LINK_DEFINITION.match(text, i)
        if m is None or m.end() == i:
            return False
        i = m.end()
    return True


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
       that is not only link definitions), a thematic break, a list item (indented less than four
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
    A paragraph that is closed, or underlined as a setext heading, while its text is link reference
    definitions only (`definitions_only`) is none: it is removed from its container, and a list item
    left with no block ends at the next blank line."""
    kind: dict[int, str] = {}
    paragraphs: list[_Block] = []
    codes: list[_Block] = []

    def definitions(para: _Block) -> bool:
        no, at, _blank = para.lines[0]
        return lines[no - 1][at:].startswith("[") \
            and definitions_only("\n".join(lines[n - 1][k:] for n, k, _b in para.lines))

    def close(block: _Block) -> _Block:
        """Close the block (a paragraph of link definitions only is removed); its container."""
        block.open = False
        if block.kind == "para" and block.data != "definitions" and definitions(block):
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
                if not definitions(container):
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
    for p in paragraphs:
        if p.data == "definitions" or p.open and p.kind == "para" and definitions(p):
            continue
        for no, at, _blank in p.lines:
            if p.kind == "table" and no >= p.data:
                kind[no] = "table"
            else:
                kind[no] = "heading" if p.kind == "heading" else "para"
                text[no] = (p.lines[0][0], at)
    code: set[int] = set()
    for b in codes:
        rows = b.lines
        while rows and rows[-1][2]:
            rows.pop()
        code.update(no for no, _at, _blank in rows)
    return Blocks(kind, text, code)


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


def anchor_changes(text: str, at: int, read: tuple | None = None) -> str | None:
    """What an anchor put into `text` at `at` would change in how GitHub reads it (`read_inline`, or
    `read` if it is given), or None: raw HTML left open before it would take it in (a span would
    change), or the emphasis delimiters would pair otherwise (the character after a run of them would
    be `<`, which may let the run open emphasis as well as close it)."""
    tag = anchor("2bbbbb")                   # every tag has characters of the same kinds
    spans, pairs = read or read_inline(text)
    new_spans, new_pairs = read_inline(text[:at] + tag + text[at:])
    if sorted(new_spans) != sorted([(a + (a >= at) * len(tag), b + (b > at) * len(tag), what) for a, b, what in spans]
                                   + [(at + a, at + b, what) for a, b, what in inline_spans(tag)]):
        return ALONE
    if sorted(new_pairs) != sorted((a + (a >= at) * len(tag), b + (b >= at) * len(tag), k) for a, b, k in pairs):
        return PAIRING
    return None


def skip_reason(lines: list[str], unit: gen.Unit, blocks: Blocks) -> str | None:
    """Why an anchor on the line of `unit` would be wrong, or None. `lines` are the README's lines
    without anchors, `blocks` their blocks (`read_blocks`).
    - A unit on a line of an indented or fenced code block, which shows the anchor as text, or of an
      HTML block, which passes the line on as raw HTML.
    - A bold label that does not open a block: the line before it is text (neither blank nor absent,
      nor a heading or a code fence that ends a block), and the label is no list item. Such a line
      renders inside the paragraph above it, and is most often a bold id in running prose.
    - A shape whose rendering the anchor would change: a label closed by `***` (the anchor would split
      the delimiter), a label whose closing `**` lies inside a span that GitHub takes as written
      (`inline_spans` of its paragraph: a code span, where the anchor would show as text, raw HTML, an
      autolink, a web address, a link's destination) or inside `$…$` math, a closing `**` that closes
      nothing (escaped or after a space, where the anchor would sit inside the label's text; or after
      punctuation and before a letter or digit, where the anchor would make it close), a heading
      whose text ends in a backslash (which would escape the anchor), an anchor that would not stand
      alone or would make the emphasis around it pair otherwise (`anchor_changes`)."""
    line = lines[unit.line - 1]
    if blocks.kind.get(unit.line) in LITERAL:
        what, _note, would = LITERAL[blocks.kind[unit.line]]
        return f"the line is in {what}, {would}"
    if unit.how == "heading":
        text = gen.HEADING.match(line).group(2)
        if (len(text) - len(text.rstrip("\\"))) % 2:
            return "the heading's text ends in a backslash, which would escape the anchor"
        return anchor_changes(text, len(text))
    prev = lines[unit.line - 2] if unit.line > 1 else ""
    if prev.strip() and line.lstrip().startswith("**") and not gen.HEADING.match(prev) \
            and not gen.FENCE_CLOSE.match(prev):
        return PROSE + "; a blank line before it makes it a label"
    m = gen.BOLD.match(line)
    close = m.end(1)                     # where the closing `**` starts
    before, after = line[close - 1], line[close + 2:close + 3]
    if after == "*":
        return "the label closes with ***, which the anchor would split"
    text, shift = paragraph(lines, blocks, unit.line)
    read = read_inline(text)
    inside = next((what for a, b, what in read[0] if a < close + shift < b), None)
    if inside:
        return f"the closing ** of the label lies inside {inside}"
    if any(a < close < b for a, b in math_spans(line)):
        return "the closing ** of the label lies inside $…$ math"
    if (len(line[:close]) - len(line[:close].rstrip("\\"))) % 2 or before.isspace():
        return "the closing ** of the label closes nothing"
    if punctuation(before) and after and not after.isspace() and not punctuation(after):
        return "the closing ** of the label closes nothing, and the anchor would make it close"
    return anchor_changes(text, close + shift + 2, read)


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
        return skip_reason(self.roadmap[path].readme.lines, unit, self.blocks(path))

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
                block = LITERAL.get(self.blocks(path).kind.get(line))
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
