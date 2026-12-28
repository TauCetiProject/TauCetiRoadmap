#!/usr/bin/env python3
"""Regression tests for `section_tags.py`.

Most tests run the commands of `section_tags.Tags` on trees held in memory. The others copy the script
and the generator into a temporary tree with this repository's layout and run them there, as CI does:
the command line, `check --base` on throwaway git repositories, and the generator on a tagged tree and
its untagged twin.

    python3 .github/scripts/test_section_tags.py
"""

from __future__ import annotations

import contextlib
import hashlib
import io
import os
import pathlib
import re
import shutil
import subprocess
import sys
import tempfile
import time
import unittest

sys.dont_write_bytecode = True
HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import gen_umbrella as gen  # noqa: E402
import section_tags as st  # noqa: E402

A, B, D = "TauCetiRoadmap/Alpha/README.md", "TauCetiRoadmap/Beta/README.md", "Completed/Done/README.md"
ALPHA = """# Roadmap: alpha

## Layer 1: base

### 1.1 First

Text of the first section.

### 1.2 Second

*Needs:* 1.1.

## Layer 2: more

### 2.1 Third

- **2.1.1 A bold label.** Text.
"""
BETA = """# Roadmap: beta

### 1.1 Uses alpha

*Needs:* Alpha §1.2, Alpha Layer 2 and Alpha §2.1.1.

### 1.2 Its own

Text.
"""
DONE = "# Roadmap: done\n\n### 1.1 Finished\n"
ANCHOR = re.compile(r'<a id="([^"]*)"></a>')
FENCE = "```"


def tags_of(readmes: dict[str, str]) -> dict[str, str]:
    """The tag of each tagged unit, by `Name id` (`Alpha 1.2`, `Alpha 2` for its Layer 2)."""
    t = st.Tags(readmes)
    return {f"{t.roadmap[p].name} {t.units(p)[a.line].own[1]}": a.tag
            for p in t.text for a in t.anchors[p] if a.line in t.units(p)}


def tagged_tree() -> tuple[dict[str, str], dict[str, str]]:
    """Alpha, Beta and the completed Done, every unit of Alpha and Beta tagged; and the tags."""
    readmes = {A: ALPHA, B: BETA, D: DONE}
    changed, _, skipped, refused = st.Tags(readmes).assign([A, B])
    assert not skipped and not refused
    readmes.update(changed)
    return readmes, tags_of(readmes)


def check(readmes: dict[str, str], retired: str = "", invalid: dict | None = None) -> list[str]:
    return [f"{p.path}:{p.line}: {p.message}" for p in st.Tags(readmes, retired, invalid).check()]


def outcome(text: str) -> tuple[list[int], dict[int, str]]:
    """`assign` on a tree whose one README is `text`: the lines it tags, and the reason of each line it
    skips; `check` finds no problem in what it writes."""
    path = "TauCetiRoadmap/Listing/README.md"
    changed, _, skipped, refused = st.Tags({path: text}).assign([path])
    new = changed.get(path, text)
    assert not refused and check({path: new}) == [], (refused, check({path: new}))
    return [n for n, line in enumerate(new.split("\n"), 1) if ANCHOR.search(line)], {n: r for _p, n, r in skipped}


class SyntaxTest(unittest.TestCase):
    def test_a_tag_is_six_characters_with_a_letter(self) -> None:
        # a number is never a tag: the letter rule is what keeps `<a id="234567"></a>` and the like out
        for tag in ("2b3456", "23456b", "2bcdfg", "9zzzzz", "8888b8"):
            assert gen.SECTION_TAG.fullmatch(tag), tag
            assert gen.strip_tags(f'x<a id="{tag}"></a>y') == "xy", tag
        for no in ("234567", "999999", "b23456", "2a3456", "2B3456", "2bcdf", "2bcdfgh", "1bcdfg", "2bcdl5"):
            assert not gen.SECTION_TAG.fullmatch(no), no
            assert gen.strip_tags(f'x<a id="{no}"></a>y') == f'x<a id="{no}"></a>y', no
        # a derivation without a letter is derived again
        tag = st.fresh_tag("A", "section", "1.1", "t", set(), lambda *a: "234567" if a[4] == 0 else "2345b7")
        assert tag == "2345b7", tag

    def test_strip_tags_removes_only_the_anchors_of_tags(self) -> None:
        text = """# T<a id="2bcdfg"></a>
<a id="d0-smooth-curves"></a> <a name="2bcdfg"></a> <a id='2bcdfg'></a> <a id="2bcdfg"/>
<a id="2bcdfg" ></a> <a  id="2bcdfg"></a> <A id="2bcdfg"></A> <a id="2BCDFG"></a> <a id="2bcdfgh"></a>
[text][2bcdfg] [2bcdfg] [2bcdfg][] [x](#2bcdfg) `<a id="2bcdfg"></a>`

[2bcdfg]: https://example.org
"""
        out = gen.strip_tags(text)
        assert out == text.replace('<a id="2bcdfg"></a>', ""), out
        assert out.count("\n") == text.count("\n") and "[text][2bcdfg]" in out and "[2bcdfg]: https" in out

    def test_the_title_of_a_unit(self) -> None:
        # the text after the id and its keyword, without emphasis and separators, lower-cased, one space; a
        # label that is an id alone has none, whatever follows it
        text = """# Roadmap: t

## Layer 3: *The*  Base.<a id="2bcdfg"></a>

### §3.1 — The **map** `f`:

- **3.1.1**: in the text after the label, which is no title.

**3.1.2 Snake_case _emph_.** Text.

### 3.2
"""
        t = st.Tags({"TauCetiRoadmap/T/README.md": text})
        units = t.units("TauCetiRoadmap/T/README.md")
        titles = {u.own[1]: st.normal_title(t.title("TauCetiRoadmap/T/README.md", u)) for u in units.values()}
        assert titles == {"3": "the base", "3.1": "the map `f`", "3.1.1": "", "3.1.2": "snake_case emph", "3.2": ""}, \
            titles


class AssignTest(unittest.TestCase):
    def test_anchors_on_awkward_lines(self) -> None:
        # the anchor is glued to the last character of a heading's text (code font, a link, a title ending
        # in `#`, an id without a title, before a closing run of `#` and trailing spaces) and follows the
        # closing `**` of a bold label (in a list item, a numbered item, alone after a blank line, right
        # under a heading, nested, indented four columns inside a list item); a heading or a label inside
        # a code fence, or with no id, is no unit
        text = f"""# Roadmap: awkward

## Layer 1: C#
### 1.1 The map `f`
### 1.2 After [Alpha](../Alpha/README.md)
### 1.3
### 1.4 Closed ##
### 1.5 Trailing spaces{"   "}
## Layer 2: labels

### 2.1 Labels
**2.1.0 Under the heading.** Text.

- **2.1.1 In a list item.** Text.
1. **2.1.2** in a numbered item

**2.1.3 Alone.** Text **bold**.
  * **2.1.4 Nested.** Text.
- An item
continued at the margin.

    **2.1.5 Inside the item.** Text.

{FENCE}
### 9.9 In a fence
- **9.9.1 In a fence.**
{FENCE}

### Dependencies
"""
        path = "TauCetiRoadmap/Awk/README.md"
        changed, counts, skipped, refused = st.Tags({path: text}).assign([path])
        new = changed[path]
        assert counts == {path: 14} and not skipped and not refused, (counts, skipped, refused)
        expected = f"""# Roadmap: awkward

## Layer 1: C#TAG
### 1.1 The map `f`TAG
### 1.2 After [Alpha](../Alpha/README.md)TAG
### 1.3TAG
### 1.4 ClosedTAG ##
### 1.5 Trailing spacesTAG{"   "}
## Layer 2: labelsTAG

### 2.1 LabelsTAG
**2.1.0 Under the heading.**TAG Text.

- **2.1.1 In a list item.**TAG Text.
1. **2.1.2**TAG in a numbered item

**2.1.3 Alone.**TAG Text **bold**.
  * **2.1.4 Nested.**TAG Text.
- An item
continued at the margin.

    **2.1.5 Inside the item.**TAG Text.

{FENCE}
### 9.9 In a fence
- **9.9.1 In a fence.**
{FENCE}

### Dependencies
"""
        assert ANCHOR.sub("TAG", new) == expected, new
        assert gen.strip_tags(new) == text
        assert len(set(ANCHOR.findall(new))) == 14 and all(gen.SECTION_TAG.fullmatch(t) for t in ANCHOR.findall(new))
        assert check({path: new}) == []

    def test_units_whose_anchor_would_be_wrong_are_skipped(self) -> None:
        # a bold label inside running prose or in an indented code block, and the shapes whose rendering an
        # anchor would change, are listed and left alone; an anchor put on one by hand is a problem
        text = """# Roadmap: shapes

## Layer 2: labels

### 2.1 Labels

A sentence that runs on to the next line, which names
**2.1.5** in passing.

- **2.1.6 The *map***, a label closed by three stars.

**2.1.7 The `a**b` map.** Text.

**2.1.8 Glued.**Text.

**2.1.9 Spaced **out.

**2.2.1 Escaped\\** text.

**2.2.2 Fine.** Text.

### 3.1 Ends in \\

    **3.1.1 Indented.** Code, not a label.

\t**3.1.2 Tabbed.** Code as well.

**3.1.3 The $a**b$ map.** Text.
"""
        path = "TauCetiRoadmap/Shapes/README.md"
        tags = st.Tags({path: text})
        changed, counts, skipped, _ = tags.assign([path])
        reasons = {line: reason for _p, line, reason in skipped}
        assert sorted(reasons) == [8, 10, 12, 14, 16, 18, 22, 24, 26, 28], skipped
        assert "running prose" in reasons[8] and "a blank line before it" in reasons[8], reasons
        assert "***" in reasons[10] and "code span" in reasons[12] and "math" in reasons[28], reasons
        assert all("closes nothing" in reasons[n] for n in (14, 16, 18)) and "backslash" in reasons[22], reasons
        assert all("indented code block" in reasons[n] for n in (24, 26)), reasons
        assert counts == {path: 3}, counts
        tagged = changed[path].split("\n")
        assert [n + 1 for n, line in enumerate(tagged) if ANCHOR.search(line)] == [3, 5, 20], changed[path]
        by_hand = text.replace("**2.1.8 Glued.**Text.", '**2.1.8 Glued.**<a id="2bcdfg"></a>Text.')
        problems = check({path: by_hand})
        assert problems == [f"{path}:14: anchor 2bcdfg is on a unit that assign does not tag: the closing ** of "
                            "the label closes nothing, and the anchor would make it close"], problems

    def test_a_code_block_that_looks_like_a_list_is_not_tagged(self) -> None:
        # the later lines of an indented code block are code though they look like list items, and so is a
        # line, after a blank line, that a line of code looking like a list item seems to hold; at the
        # margin, and four columns beyond the content column of a list item
        text = """# Roadmap: listing

## Layer 1: Examples

    - **1.1 First.**
    - **1.2 Second.**

### 2.1 Notes

    - Example

        **2.1.1 Second.**

- An item

      - **2.1.2 First.**
      - **2.1.3 Second.**

- An item

      - Example

          **2.1.4 Second.**
"""
        assert st.code_lines(text.split("\n")) == {5, 6, 10, 11, 12, 16, 17, 21, 22, 23}
        tagged, skipped = outcome(text)
        assert tagged == [3, 8] and sorted(skipped) == [5, 6, 12, 16, 17, 23], (tagged, skipped)
        assert all("indented code block" in reason for reason in skipped.values()), skipped

    def test_the_labels_of_a_nested_list_are_tagged(self) -> None:
        # a label indented four columns or more after a blank line is no code when it is indented to the
        # content column of the list item it goes on in, or less than four columns beyond it
        text = """# Roadmap: nested

## Layer 1: Lists

- **1.1 First.** Text.

    - **1.1.1 Nested.** Text.

        - **1.1.2 Deeper.** Text.

          **1.1.3 In the deeper item.** Text.

1.  **1.2 Ordered.** Text.

    **1.2.1 In the ordered item.** Text.
"""
        assert st.code_lines(text.split("\n")) == set()
        assert outcome(text) == ([3, 5, 7, 9, 11, 13, 15], {})

    def test_a_lazy_continuation_line_is_no_code(self) -> None:
        # a line indented four columns, less than the content column of the item whose paragraph is open,
        # goes on in that paragraph, as text: no code block interrupts a paragraph; after a blank line the
        # item's paragraph, continued at the margin, is closed, and a line four columns beyond its content
        # column is code
        text = """# Roadmap: lazy

## Layer 1: Lazy

10.   A paragraph in an item whose text starts at column six
    - **1.1 Lazy.** goes on in that paragraph.

- A paragraph in an item
continued at the margin, then

      **1.2 Code.** after a blank line.
"""
        assert st.code_lines(text.split("\n")) == {11}
        tagged, skipped = outcome(text)
        assert tagged == [3, 6] and list(skipped) == [11] and "indented code block" in skipped[11], (tagged, skipped)

    def test_a_tab_counts_to_the_next_multiple_of_four_columns(self) -> None:
        # the item's content column is 4 (`-` and a tab); a line of two tabs is 8, four beyond it: code;
        # three spaces and a tab are 4, two more spaces 6: no code
        text = """# Roadmap: tabs

## Layer 1: Tabs

-\t**1.1 Item.** Text.

\t**1.1.1 In the item.** Text.

\t\t**1.1.2 Code.** Text.

   \t  **1.1.3 In the item.** Text.
"""
        assert st.code_lines(text.split("\n")) == {9}
        tagged, skipped = outcome(text)
        assert tagged == [3, 5, 7, 11] and list(skipped) == [9], (tagged, skipped)

    def test_code_lines_reads_fences_quotes_and_html_blocks(self) -> None:
        # inside a fence nothing is code and nothing opens a list, at the margin or in a list item; a
        # quote that ends with no paragraph open leaves the next line indented four columns code; an HTML
        # comment holds no code
        text = f"""# Roadmap: structure

{FENCE}
    - not code, and no list
{FENCE}

    code

> A quote
>
    code after it

<!--

    no code in a comment
-->
A paragraph
    goes on

- An item
  {FENCE}
      - no code in a fence of the item
  {FENCE}

      code in the item
"""
        assert st.code_lines(text.split("\n")) == {7, 11, 25}

    def test_blocks_are_read_as_github_reads_them(self) -> None:
        # the block of each line as GitHub's parser (cmark-gfm) puts it: c indented code, f fenced code, h
        # HTML, p paragraph, t table, . none (a blank line, or a link definition)
        cases = [
            # a lone tag cannot interrupt a paragraph, a block tag can, and a lone tag that leaves a list
            # item opens an HTML block, which goes on to a blank line
            ("text\n<img src=\"x.png\">\n\n    code\n", "pp.c."),
            ("text\n<div>\n**1.1 In.**\n\n    code\n", "phh.c."),
            ("- Intro\n<img src=\"x.png\">\n- In the HTML block\n\n    - **1.1 Code.**\n", "phh.c."),
            # a fence ends with its list item
            ("- item\n  ```\n  **1.1 In.**\n- next\n\n      code\n", "pffp.c."),
            # a table's rows; a line indented four columns after a table is code, not a lazy line
            ("| a | b |\n|---|---|\n| c | d |\n    **1.1 Code.**\n", "tttc."),
            ("a | b\n-|-\n**1.1 Row.**\n", "ttt."),
            # a paragraph of link definitions only is none, and an item left with no block ends at a blank
            # line; the same item with text holds the line after two blank lines
            ("- [r]: /url\n\n\n    **1.1 Code.**\n", "...c."),
            ("- text\n\n\n    **1.1 In.**\n", "p..p."),
            ("[r]: /url\n===\n    **1.1 Lazy.**\n", "ppp."),
            # an empty task list item holds no block, so the next line is no lazy line
            ("- [ ] \n      **1.1 Code.**\n", ".c."),
            ("- [ ] task\n      **1.1 Lazy.**\n", "pp."),
            # a quote's paragraph goes on lazily; an ordered item not numbered 1 interrupts no paragraph
            ("> quote\n    **1.1 Lazy.**\n\n    **1.2 Code.**\n", "pp.c."),
            ("text\n2. **1.1 Lazy.**\n1. **1.2 Item.**\n", "ppp."),
            # five spaces after a marker: the content column is one after it; a tab after a marker
            ("-     code in the item\n\n      **1.1 Code.**\n", "c.c."),
            ("-\ta\n\n\t\t**1.1 Code.**\n", "p.c."),
            # HTML blocks that go on over blank lines, to the text that ends them
            ("<pre>\n\n**1.1 In.**\n</pre>\n**1.2 After.**\n", "h.hhp."),
            ("<?php\n\n**1.1 In.** ?>\n**1.2 After.**\n", "h.hp."),
            ("<!DOCTYPE html\n**1.1 In.**\n>\n**1.2 After.**\n", "hhhp."),
            ("<![CDATA[\n\n**1.1 In.**\n]]>\n**1.2 After.**\n", "h.hhp."),
            ("<details>\n**1.1 In.**\n\n**1.2 After.**\n", "hh.p."),
        ]
        letter = {"code": "c", "fence": "f", "html": "h", "para": "p", "heading": "p", "table": "t", "break": "b"}
        for text, expected in cases:
            lines = text.split("\n")
            kind = st.read_blocks(lines).kind
            got = "".join(letter.get(kind.get(n), ".") if line.strip() else "." for n, line in enumerate(lines, 1))
            assert got == expected, (text, got, expected)

    def test_a_line_that_leaves_a_list_item(self) -> None:
        # a line that does not go on in a list item continues the item's paragraph only when nothing else
        # opens there: a lone tag opens an HTML block, which holds the next item marker, and the label
        # after the blank line is code; a line too little indented for the item goes on lazily in its
        # paragraph, and the line after it, indented to the item's content column, is a nested list label
        leaves = "## Layer 1: Examples\n\n- Intro\n<img src=\"example.png\">\n- Text in the HTML block\n\n" \
                 "    - **1.1 Target.**\n"
        assert st.code_lines(leaves.split("\n")) == {7}
        tagged, skipped = outcome(leaves)
        assert tagged == [1] and list(skipped) == [7] and "indented code block" in skipped[7], (tagged, skipped)
        path = "TauCetiRoadmap/Listing/README.md"
        problems = check({path: leaves.replace("**1.1 Target.**", '**1.1 Target.**<a id="2bbbbb"></a>')})
        assert problems == [f"{path}:7: anchor 2bbbbb is on a unit that assign does not tag: the line is in an "
                            "indented code block, which would show the anchor as text"], problems
        lazy = "## Layer 1: Examples\n\n   - Foo\n    > Foo\n     - **1.1 Target.**\n"
        assert st.code_lines(lazy.split("\n")) == set()
        assert outcome(lazy) == ([1, 5], {})
        assert check({path: lazy.replace("**1.1 Target.**", '**1.1 Target.**<a id="2bbbbb"></a>')}) == []

    def test_no_anchor_in_a_fence_of_a_list_item_or_an_html_block(self) -> None:
        # a unit that the generator finds in a fence inside a list item, or in an HTML block (a comment, a
        # block tag), is skipped
        text = f"""## Layer 1: Examples

- An item

    {FENCE}text
    - **1.1 Example.**
    {FENCE}

<!--
### 1.2 Hidden
-->

<details>
**1.3 Raw.**

**1.4 After the block.**
"""
        tagged, skipped = outcome(text)
        assert tagged == [1, 16] and sorted(skipped) == [6, 10, 14], (tagged, skipped)
        assert skipped[6] == "the line is in a fenced code block, which would show the anchor as text", skipped
        assert skipped[10] == skipped[14] == ("the line is in an HTML block, which GitHub would pass on as raw HTML, "
                                              "reading no Markdown in it"), skipped

    def test_a_label_whose_closing_stars_github_takes_as_written(self) -> None:
        # the closing ** that the label's pattern finds is in a code span (the first backtick is escaped,
        # so the span is `a**b`), in an attribute of an HTML tag, in an autolink: skipped
        text = """## Layer 1: Examples

**1.1 The \\` character and `a**b` notation.**

**1.2 <span title="**">X</span>**

**1.3 <https://example.com/**>**

**1.4 Escaped \\` and `code`.** The backslash escapes no closing backtick: `a\\`**
"""
        tagged, skipped = outcome(text)
        assert tagged == [1, 9] and sorted(skipped) == [3, 5, 7], (tagged, skipped)
        assert skipped == {3: "the closing ** of the label lies inside a code span",
                           5: "the closing ** of the label lies inside an HTML tag",
                           7: "the closing ** of the label lies inside an autolink"}, skipped

    def test_a_label_whose_anchor_github_would_read_otherwise(self) -> None:
        # the closing ** in the text of a link, its destination, an image's description or a bare web
        # address; an anchor that an HTML declaration left open would take in; one after which the run
        # before it could open emphasis, so that the label's delimiters pair otherwise (as after `~`, which
        # GitHub passes over when it reads the characters around a run); the closing ** after a symbol, which
        # the bundled cmark-gfm counts as no punctuation and CommonMark 0.31 counts as punctuation, so that
        # the anchor may make the run close (`CLASSES`); a label after a bare web address (`WEB`)
        text = """## Layer 1: Examples

**1.1 [a**b](u) c**

**1.2 [a](u**v) c**

**1.3 ![a**b](u) c**

**1.4 See https://x.org/a**b c**

**1.5 Text <!DOCTYPE x** y

**1.6 *x.** y

**1.7 x.**~b c

**1.8 Arrow →**b

**1.9 See www.x.org/** text
"""
        tagged, skipped = outcome(text)
        assert tagged == [1] and sorted(skipped) == [3, 5, 7, 9, 11, 13, 15, 17, 19], (tagged, skipped)
        assert skipped[3] == "the closing ** of the label lies inside the text of a link", skipped
        assert skipped[5] == "the closing ** of the label lies inside a link's destination", skipped
        assert skipped[7] == "the closing ** of the label lies inside an image's description", skipped
        assert skipped[9] == "the closing ** of the label lies inside a web address", skipped
        assert skipped[11] == st.ALONE and skipped[13] == skipped[15] == st.PAIRING, skipped
        assert skipped[17] == st.CLASSES and skipped[19] == st.WEB, skipped

    def test_read_inline(self) -> None:
        # how GitHub reads inline text: escapes outside code spans only, code spans closed by a run of the
        # same length, raw HTML (comments by cmark-gfm's grammar, nothing of `<!` after a `<!--` that
        # nothing closes), the record of backtick runs that makes a later run open nothing
        spans = lambda text: [(a, b, w.split()[-1]) for a, b, w in st.inline_spans(text)]  # noqa: E731
        assert spans("\\` `a**b` `\\`") == [(3, 9, "span"), (10, 13, "span")]
        assert spans("``a`b`` ```x``") == [(0, 7, "span")]
        assert spans("x <!-- a -- b --> <!--> <!--a---> y") == [(2, 17, "tag"), (18, 23, "tag")]
        assert spans("x <!DOCTYPE x> <b>") == [(2, 14, "tag"), (15, 18, "tag")]
        assert spans("x <!-- open <!DOCTYPE x> <b>") == [(25, 28, "tag")]
        assert spans("``` `x` `y`") == [(4, 7, "span")]
        assert spans("[t](u) ![i](v) www.x.org/a** x https://y.org.") == [
            (0, 3, "link"), (3, 6, "destination"), (7, 14, "description"), (15, 26, "address"), (31, 44, "address")]
        # `**` pairs as cmark-gfm pairs it: here the single star takes one character of the closing run
        assert st.read_inline("**1.3 *.**")[1] == [(6, 8, 1), (0, 8, 1)]
        assert st.read_inline('**1.3 *.**<a id="2bbbbb"></a>')[1] == [(0, 8, 2)]

    def test_a_label_whose_closing_stars_lie_in_a_reference_or_a_nested_destination(self) -> None:
        # the closing ** that the label's pattern finds lies in the description of a reference image whose
        # label is defined, or of an inline image whose destination nests parentheses: skipped (GitHub would
        # put the anchor into the image's `alt` attribute)
        image = "the closing ** of the label lies inside an image's description"
        for text in ("## Layer 1: Test\n\n**1.1 ![a**b][fig] Title.**\n\n[fig]: picture.png\n",
                     "## Layer 1: Test\n\n**1.1 ![a**b](image(foo(bar)).png) Title.**\n"):
            assert outcome(text) == ([1], {3: image}), (text, outcome(text))
        # the neighbours, each outcome as cmark-gfm renders it: a full, collapsed or shortcut reference whose
        # label is defined (ASCII case folded), a title or an unbalanced destination of an inline link, `![^`
        # (no image: a link), a link around a link that a later `[` lets open; a reference whose label is not
        # defined is text, and a link before the closing ** changes nothing; a reference whose text matches its
        # definition only when `ß` is folded may resolve on GitHub or not (`References.resolves`)
        text = """## Layer 1: Examples

**1.1 [a**b][r] c**

**1.2 [a**b][] c**

**1.3 [a**b] c**

**1.4 [a**b][nope] c**

**1.5 [t](u "a**b") c**

**1.6 [t](u((a) "x**y") z**

**1.7 ![^a**b](u) c**

**1.8 [[l](m)a**b[x]](u) c**

**1.9 [STRASSE**] c**

**1.10 [l](m) text.**

[r]: /r
[A**B]: /ab
[straße**]: /s
"""
        link, destination = (f"the closing ** of the label lies inside {what}" for what in
                             ("the text of a link", "a link's destination"))
        tagged, skipped = outcome(text)
        assert tagged == [1, 9, 21] and skipped == {3: link, 5: link, 7: link, 11: destination, 13: destination,
                                                     15: link, 17: link, 19: st.UNSURE}, (tagged, skipped)
        # a label of 990 bytes and more: with the anchor it would be over 1000, which would make `[a]` a link
        long = "## Layer 1: Examples\n\n**1.9 [a][" + "b" * 990 + "**c] d**\n\n[a]: /u\n"
        assert outcome(long) == ([1], {3: st.LINKED}), outcome(long)
        assert outcome(long.replace("b" * 990, "b" * 970)) == ([1, 3], {})

    def test_a_line_of_a_link_reference_definition_is_not_tagged(self) -> None:
        # a label inside a definition's title, of each quote form, at the margin, in a quote, in a list item:
        # GitHub shows none of it, and an anchor there would break the title or go into it
        text = """## Layer 1: Examples

[ref]: /url "A title
    - **1.1 Example.**
"

[link][ref]

[single]: /url 'A title
    **1.2 In a title.**
'

> [quoted]: /url (A title
>     - **1.3 Quoted.**
> )

- [item]: /url
  "A title
      **1.4 In an item.**"

**1.5 Uses [single], [quoted] and [item].**
"""
        reason = ("the line is in a link reference definition, which GitHub does not show: the anchor would go into "
                  "it, or break it")
        assert outcome(text) == ([1, 21], {4: reason, 10: reason, 19: reason}), outcome(text)
        blocks = st.read_blocks(text.split("\n"))
        assert sorted(blocks.definitions) == [3, 4, 5, 9, 10, 11, 13, 14, 15, 17, 18, 19], blocks.definitions
        assert blocks.labels == {"ref", "single", "quoted", "item"} and 21 in blocks.text, blocks

    def test_a_definition_whose_destination_nests_parentheses(self) -> None:
        # a definition alone in a list item is no block, whatever parentheses its destination nests (balanced,
        # or not: cmark-gfm needs no `(` closed), so the item ends at the first blank line, and the line after
        # the second is indented code; `/url` and `/u(a)` are the controls
        text = "".join(f"## Layer {k}: Examples\n\n- [r]: {d}\n\n\n    - **{k}.1 Target.**\n\n" for k, d in
                       enumerate(["/u(a(b))", "/url", "/u(a)", "/u((a)", "<u(>", '/u(a(b)) "t"'], 1))
        code = "the line is in an indented code block, which would show the anchor as text"
        assert outcome(text) == ([1, 8, 15, 22, 29, 36], {n: code for n in (6, 13, 20, 27, 34, 41)}), outcome(text)
        assert sorted(st.read_blocks(text.split("\n")).definitions) == [3, 10, 17, 24, 31, 38]
        review = "## Layer 1: Examples\n\n- [r]: /u(a(b))\n\n\n    - **1.1 Target.**\n"
        assert outcome(review) == ([1], {6: code}) and st.code_lines(review.split("\n")) == {6}

    def test_a_label_whose_anchor_would_break_the_definition_before_it(self) -> None:
        # a definition's title that no unescaped quote closes is closed by its last escaped one, and reads on
        # over the rest of its paragraph: the quotes of an anchor later in that paragraph would close it there
        # and break the definition; a title closed by an unescaped quote is the control
        text = '## Layer 1: Examples\n\n[x]: /u "A title closed by its escaped quote\\"\n    - **1.1 Target.**\n\n[x]\n'
        assert outcome(text) == ([1], {4: st.DEFINES}), outcome(text)
        assert st.read_blocks(text.split("\n")).opening == {4: ((3, 0),)}
        control = text.replace("closed by its escaped quote\\", "closed by its quote")
        assert outcome(control) == ([1, 4], {}), outcome(control)

    def test_link_reference_definitions_are_read_as_github_reads_them(self) -> None:
        # the lines of definitions (d), and the block of each other line, as cmark-gfm reads them: a definition
        # ends its line; a title that the line does not end is left out, and the line is text; a definition
        # opens the text of a paragraph only; one before a table's header row is text; at a setext underline the
        # definitions are read, and the underline goes on in the paragraph when nothing else is left
        cases = [
            ("[a]: /u\n[b]:\n/v\n'title'\ntext\n", "ddddp.", {"a", "b"}),
            ('[a]: /u "t" x\n', "p.", set()),
            ('[a]: /u\n"t" x\n', "dp.", {"a"}),
            ("text\n[a]: /u\n", "pp.", set()),
            ("[a]: /u\n| x |\n|---|\n", "ptt.", set()),
            ("[a]: /u\n===\n", "dp.", {"a"}),
            ("[a]: /u\nHeading\n===\n", "dpp.", {"a"}),
            ("[a\n b]: <u v> (t\n)\n", "ddd.", {"a b"}),
            ("[ ]: /u\n", "p.", set()),
            ("> [a]: /u\n>\n    **1.1 Code.**\n", "d.c.", {"a"}),
            ("[STRASSE]: /u\n[\u212a]: /k\n", "dd.", {"strasse", "k"}),
            ("[a]: <u\\>v> (x\ny\nz\\)\n", "ddd.", {"a"}),
            ("[a]: /u 'x\\'\n", "d.", {"a"}),
        ]
        letter = {"code": "c", "fence": "f", "html": "h", "para": "p", "heading": "p", "table": "t", "break": "b"}
        for text, expected, labels in cases:
            lines = text.split("\n")
            blocks = st.read_blocks(lines)
            got = "".join("d" if n in blocks.definitions else letter.get(blocks.kind.get(n), ".") if line.strip()
                          else "." for n, line in enumerate(lines, 1))
            assert (got, blocks.labels) == (expected, labels), (text, got, blocks.labels)

    def test_read_inline_links(self) -> None:
        # links and images as cmark-gfm reads them: a destination nests parentheses at most 32 deep, need not
        # close them, and ends at white space; a title ends at the first closing quote no backslash precedes; a
        # reference resolves against the definitions' labels, a full one without falling back to its text, a
        # collapsed or shortcut one only when no `[` opened inside its text; after a link no `[` opens one
        # until another `[` is read; `![^` opens no image
        assert st.link_destination("u(a(b)) x", 0) == 7 and st.link_destination("u((a) x", 0) == 5
        assert st.link_destination("(" * 32 + "a" + ")" * 32 + ")", 0) == 65
        assert st.link_destination("(" * 33 + "a" + ")" * 33 + ")", 0) is None
        assert st.link_destination("<a b>)", 0) == 5 and st.link_destination("<a<b>)", 0) is None
        assert st.link_destination("u", 0) is None and st.link_destination(")", 0) == 0
        assert st.link_title('"a\\\\" b") x', 0) == 8 and st.link_title("(a(b)) x", 0) == 0
        assert st.link_title("'t' x", 0) == 3 and st.link_title('"t', 0) == 0
        # with no closing character that no backslash precedes, the last one closes the title; in `(…)`, an
        # opening parenthesis bounds the text it may take
        assert st.link_title('"a\\" b', 0) == 4 and st.link_title("(a\\)b(c))", 0) == 4
        assert st.link_label("[a\\]b] x", 0) == ("a\\]b", 6) and st.link_label("[a[b]", 0) is None
        assert st.link_label("[" + "é" * 500 + "]", 0) is not None and st.link_label("[" + "é" * 501 + "]", 0) is None
        assert st.normal_label("  Straße \t\n X ") == "strasse x"
        assert st.link_definitions("[a]: /u\n[b]: /v 't'\ntext\n") == (20, ["a", "b"])
        assert st.link_definitions("[a]: /u 't' x\n") == (0, [])

        def links(text: str, refs: set[str] = frozenset()) -> list[tuple[str, str]]:
            return [(text[a:b], w.split()[-1]) for a, b, w in st.read_inline(text, frozenset(refs))[0]]
        assert links("[t](u(a(b)) 'x') ![i](<a b>)") == [("[t]", "link"), ("(u(a(b)) 'x')", "destination"),
                                                        ("![i](<a b>)", "description")]
        assert links("[t][r] [t][] [r] [r][] [x][]", {"r"}) == [("[t]", "link"), ("[r]", "label"), ("[r]", "link"),
                                                                ("[r]", "link"), ("[]", "label")]
        assert links("[t][nope] [r]", {"r", "t"}) == [("[r]", "link")]
        assert links("[a [x] b] [[l](m)](u) [[l](m)[x]](u)", {"a [x] b"}) == [
            ("[l]", "link"), ("(m)", "destination"), ("[l]", "link"), ("(m)", "destination"),
            ("[[l](m)[x]]", "link"), ("(u)", "destination")]
        assert links("![^a](u) ![a [b](c) d](e)") == [("[^a]", "link"), ("(u)", "destination"), ("[b]", "link"),
                                                      ("(c)", "destination"), ("![a [b](c) d](e)", "description")]

    def test_a_reference_that_github_may_resolve_otherwise_is_not_tagged(self) -> None:
        # a reference inside an inline link: the inline link holds only if the reference does not resolve, so
        # the tool takes a reference to resolve, or not, only where that is sure whatever the Unicode tables of
        # GitHub's build. A text that matches its definition only when letters outside ASCII are folded (a
        # Georgian capital, which cmark-gfm's tables do not fold, against its small letter) may resolve or not:
        # skipped, the closing ** in the inline link's title (either quotes), destination or text; a text that
        # matches when ASCII letters alone are folded is the control
        head = "## Layer 1: Examples\n\n"
        text = (head + '**1.1 [a [Ა] b](u "x**y") c**\n\n**1.2 [a [Ა] b](u**v) c**\n\n'
                "**1.3 [a [Ა] b**](u) c**\n\n**1.4 [a [Ა] b](u 'x**y') c**\n\n"
                '**1.5 [a [R] b](u "x**y") c**\n\n[ა]: /p\n[r]: /q\n')
        assert outcome(text) == ([1, 11], {3: st.UNSURE, 5: st.UNSURE, 7: st.UNSURE, 9: st.UNSURE}), outcome(text)
        # a collapsed or shortcut reference whose text is over 1000 bytes, which cmark-gfm does not look up: the
        # inline link around it holds, and the closing ** lies in its title or destination; with 990 spaces the
        # reference resolves, and the inline link around it is none
        gap = " " * 1001
        text = (head + f'**1.1 [a [r{gap}s] b](u "x**y") c**\n\n**1.2 [a [r{gap}s][] b](u "x**y") c**\n\n'
                f"**1.3 [a [r{gap}s] b](u**v) c**\n\n**1.4 [a [r{gap}s] b](u 'x**y') c**\n\n"
                f'**1.5 [a [r{" " * 990}s] b](u "x**y") c**\n\n[r s]: /p\n')
        destination = "the closing ** of the label lies inside a link's destination"
        assert outcome(text) == ([1, 11], {n: destination for n in (3, 5, 7, 9)}), outcome(text)
        # cmark-gfm resolves no reference once those it resolved expand to more than 100,000 bytes: 60 uses of a
        # definition of 2,000 bytes may exhaust that before the references inside the inline links; 40 cannot
        text = (head + "[r] " * 60 + '\n\n**1.1 [a [r] b](u "x**y") c**\n\n**1.2 [a [r] b](u**v) c**\n\n[r]: /'
                + "u" * 2000 + "\n")
        assert outcome(text) == ([1], {5: st.UNSURE, 7: st.UNSURE}), outcome(text)
        assert outcome(text.replace("[r] " * 60, "[r] " * 40)) == ([1, 5, 7], {})

    def test_references_are_resolved_only_where_that_is_sure(self) -> None:
        # yes when the labels match with ASCII letters folded; no when they differ with every letter folded
        # (Unicode never changes the folding of a character once it has one), when the text is over 1000 bytes
        # or only white space; else either: letters outside ASCII folded, a character this Python does not know
        # (a noncharacter stands for one), the README's references possibly past what cmark-gfm expands
        refs = st.References(frozenset({"r s", "ა", "strasse"}), frozenset({"r s", "ა", "strasse"}))
        assert [refs.resolves(k) for k in ("R  S", "ა", "Ა", "STRASSE", "Straße", "K", "t", " ",
                                           "r" + " " * 999 + "s", "r" + " " * 997 + "s")] == [
            True, True, None, True, None, False, False, False, False, True]
        assert refs.resolves("t﷐") is None and refs._replace(wild=True).resolves("t") is None
        assert refs._replace(full=True).resolves("r s") is None and refs._replace(full=True).resolves("t") is False
        assert st.References(frozenset(), frozenset()).resolves("﷐") is False
        # the uses that may expand past 100,000 bytes, or the size of a larger document: each `[` of the README
        # counts the bytes of its longest definition and their `&`s, whatever the brackets hold (here a text
        # over the lines of a block quote, which matches, and one that matches nothing)
        definition = [("r", "[r]: /" + "u" * 2000 + "\n")]
        for uses, full in ((40, False), (49, False), (50, True)):
            assert st.references(["[r] " * uses], definition).full is full, uses
        assert not st.references(["[r] " * 60, "x" * 150000], definition).full
        assert st.references(["[r] " * 80, "x" * 150000], definition).full
        quoted = [("a b", "[a b]: /" + "u" * 1000 + "\n")]
        assert st.references(("> [a\n> b] " * 100).split("\n"), quoted).full
        assert not st.references(("> [a\n> b] " * 99).split("\n"), quoted).full
        assert st.references(("> [a\n> c] " * 100).split("\n"), quoted).full
        assert st.references(["[r] " * 50], [("r", "[r]: /" + "&" * 1000 + "\n")]).full
        blocks = st.read_blocks(["[x]: /u", "[ა]: /v", "", "[X] [Ა]"])
        assert blocks.refs == st.References(frozenset({"x", "ა"}), frozenset({"x", "ა"})), blocks.refs
        doubt: list[int] = []
        assert st.read_inline("[X] [Ა] [y]", blocks.refs, doubt)[0] == [(0, 3, "the text of a link")]
        assert doubt == [6], doubt
        # a definition keeps a title that more follows on its line, as cmark-gfm does, though it ends before it
        assert st.definitions('[x]: /u\n"t" x\n[y]: /v "w"\n') == [("x", 8, '"t"')]
        assert st.definitions('[x]: /u\n"t"\n[y]: /v "w"\n') == [("x", 12, '"t"'), ("y", 24, '"w"')]

    def test_a_label_in_a_title_that_github_keeps_is_not_tagged(self) -> None:
        # cmark-gfm scans the title of a definition, and when more follows it on its line, ends the definition
        # after its destination and keeps the title: an anchor that closes a title left open (by no closing
        # quote, or by an escaped one only) or goes into one that more follows (in each quote form) changes the
        # title of the links that use the definition; a title closed and alone on its line is the control
        text = """## Layer 1: Examples

[a]: /u
"A title
    - **1.1 First.**

[b]: /u
"A title\\"$
    - **1.2 Target.**

[c]: /url
'A title
    - **1.3 Example.**
' x

[d]: /url
(A title
    - **1.4 Example.**
) x

[e]: /u
"A title"
    - **1.5 Target.**

[a] [b] [c] [d] [e]
"""
        assert outcome(text) == ([1, 23], {n: st.DEFINES for n in (5, 9, 13, 18)}), outcome(text)

    def test_a_readme_that_github_divides_otherwise_is_not_tagged(self) -> None:
        # a carriage return that no line feed follows breaks the line for GitHub and not for this tool or the
        # generator (here it moves a definition out of a line this tool reads as text); a footnote definition is
        # read by GitHub, which shows its text elsewhere, or not at all, and turns `[^label]` into a footnote
        # reference: no unit of such a README is tagged
        head = "## Layer 1: Examples\n\n"
        for text, reason in ((head + "**1.1 ![a**b][fig] c**\n\n\r[fig]: /p.png\n", st.LONE_CR),
                             ("\r[r]: /r\n\n" + head + "**1.1 [a**b][r] c**\n", st.LONE_CR),
                             (head + "**1.1 [^a**b] c**\n\n[^a**b]: some note text\n", st.FOOTNOTES),
                             (head + "[^n]: note\n        - **1.1 Target.**\n", st.FOOTNOTES),
                             (head + "**1.1 a [^x**] c**\n\n[^x**]: a note\n", st.FOOTNOTES)):
            path = "TauCetiRoadmap/Listing/README.md"
            units = sorted(st.Tags({path: text}).units(path))
            assert outcome(text) == ([], {n: reason for n in units}) and len(units) == 2, (text, outcome(text))
        # a backslash right before a CRLF line break stands before a line feed for GitHub and before a carriage
        # return for this tool: inside `<…>` it passes that character, so GitHub reads a definition, or an
        # inline link, that this tool does not (the anchor would lie in the link's text), and a line this tool
        # reads as a definition, leaving its brackets out of the bound on expanded references, is text for
        # GitHub. No unit of such a README is tagged; with LF line breaks both read the same
        big = "[b]: /" + "u" * 2000
        bound = ["## Layer 1: Examples", "", big, "", "[d]: <u\\", "v>", "-", "[t1]: /x '" + "[b] " * 50 + "'", "",
                 "**1.1 [a**b [b] c](u)**", ""]
        for lf, units in ((head + "**1.1 [x**y][foo] b**\n\n[foo]: <a\\\nb>\n", 2),
                          (head + "**1.1 [x**y](<a\\\nb>) c**\n", 2),
                          ("\n".join(bound), 2)):
            crlf = lf.replace("\n", "\r\n")
            path = "TauCetiRoadmap/Listing/README.md"
            found = sorted(st.Tags({path: crlf}).units(path))
            assert len(found) == units and outcome(crlf) == ([], {n: st.ESCAPED_CRLF for n in found}), outcome(crlf)
            assert st.ESCAPED_CRLF not in outcome(lf)[1].values() and outcome(lf)[0] == [1], outcome(lf)
        # a CRLF line break is read as GitHub reads it; a `[^label]` with no definition skips its own unit only
        assert outcome((head + "**1.1 A label.**\n").replace("\n", "\r\n")) == ([1, 3], {})
        assert outcome(head + "**1.1 A label.** [^n]\n") == ([1], {3: st.CARET})

    def test_a_label_on_a_row_of_a_table_is_not_tagged(self) -> None:
        # GitHub reads each cell of a table's row alone, so a label over two cells is no label there; a label on
        # a table's header row is skipped (on a body row it is running prose)
        head = "## Layer 1: Examples\n\n"
        for text, line, reason in ((head + "**1.1 a | b**c d**\n|---|---|\n", 3, st.TABLE),
                                   (head + "**1.1 [a | b**r] c**\n|---|---|\n\n[r]: /p\n", 3, st.TABLE),
                                   (head + "| h | i |\n|---|---|\n**1.1 a | b**c d**\n", 5,
                                    st.PROSE + "; a blank line before it makes it a label")):
            assert outcome(text) == ([1], {line: reason}), outcome(text)

    def test_a_label_above_a_table_header_is_not_tagged(self) -> None:
        # where a paragraph's last line is a table's header row, GitHub reads the lines above it as a paragraph of
        # their own, `\|` as `|` (here `[a\|b**]` is then a link to the definition of `a|b**`) and no link
        # reference definition in them: a label there is skipped; one after a blank line is the control
        head = "## Layer 1: Examples\n\n"
        for text in (head + "- **1.1 [a\\|b**] c**\n[r]: /p\n | z\n  |---|---|\n\n[a|b**]: /p\n",
                     head + "- **1.1 [a\\|b**] c** | \n[r]: /r\nz\n  |------|\n\n[a|b**]:/p\n",
                     head + "**1.1 Label.**\n| a | b |\n|---|---|\n"):
            assert outcome(text) == ([1], {3: st.TABLE_ABOVE}), (text, outcome(text))
        assert outcome(head + "**1.1 Label.**\n\n| a | b |\n|---|---|\n") == ([1, 3], {})

    def test_a_marker_before_a_vertical_tab_opens_no_list_item(self) -> None:
        # cmark-gfm takes a list item's marker only before a space, a tab or the line's end: after `-` and a
        # vertical tab or a form feed the line is text, so the indented label after the blank lines is code for
        # GitHub, and for the block reader (it read an item, which went on over the blank lines); a space before the
        # tab is the control. A README that holds either character is not tagged at all (`CONTROL`)
        head = "## Layer 1: Examples\n\n"
        for text, line in ((head + "-\x0b [r]: /u(a(b))\n\n    - **1.1 Target.**\n", 5),
                           (head + '-\x0b [r]: /u "t" x\n\n\n    - **1.1 Target.**\n', 6),
                           (head + "-\x0c text\n\n    - **1.1 Target.**\n", 5)):
            assert line in st.code_lines(text.split("\n")), text
            assert outcome(text) == ([], {1: st.CONTROL, line: st.CONTROL}), (text, outcome(text))
        control = head + "- \x0btext\n\n    - **1.1 Target.**\n"
        assert not st.code_lines(control.split("\n"))
        assert outcome(control) == ([], {1: st.CONTROL, 5: st.CONTROL})

    def test_a_reference_that_a_kept_title_or_a_table_pushes_past_the_expansion_limit(self) -> None:
        # cmark-gfm counts towards its expansion limit the title it scanned and kept after ending the
        # definition before it (each quote form; 50,000 bytes used once, or 2,000 bytes used 60 times), and the
        # uses in a table's cells, where it reads `[a\|b]` as `a|b`: it then resolves no reference inside the
        # inline link, which holds, and the closing ** lies in its title or destination. The bound counts every
        # `[` of the README outside its definitions' lines, whatever it holds, times the longest definition with
        # the title it scanned: such a label is skipped (`UNSURE`); a label with no `[` in its paragraph is tagged
        # all the same
        head = "## Layer 1: Examples\n\n"
        for text, line in (
                (head + '[r]\n\n**1.1 [a [r] b](u "x**y") c**\n\n[r]: /u\n"' + "T" * 50000 + '" x\n', 5),
                (head + "[r]\n\n**1.1 [a [r] b](u 'x**y') c**\n\n[r]: /u\n'" + "T" * 50000 + "' x\n", 5),
                (head + "[r]\n\n**1.1 [a [r] b](u**v) c**\n\n[r]: /u\n(" + "T" * 50000 + ") x\n", 5),
                (head + "[r] " * 60 + '\n\n**1.1 [a [r] b](u "x**y") c**\n\n[r]: /u\n"' + "T" * 2000 + '" x\n', 5),
                (head + "| h |\n|---|\n" + "| [a\\|b] |\n" * 60 + '\n**1.1 [x [a|b] y](u "x**y") c**\n\n[a|b]: /'
                 + "u" * 2000 + "\n", 66)):
            assert outcome(text) == ([1], {line: st.UNSURE}), (text[:40], outcome(text))
            assert outcome(text.replace(head, head + "**1.0 Plain.**\n\n")) == ([1, 3], {line + 2: st.UNSURE})
        # the bound's terms: a title that a definition keeps, two bytes for each tab (which cmark-gfm may read as
        # three spaces)
        kept = ["[r] [r]", "", "[r]: /u", '"' + "T" * 50000 + '" x']
        assert st.read_blocks(kept).refs.full and not st.read_blocks(kept[:3]).refs.full
        tabs = [("r", "[r]: /u '" + "\t" * 1000 + "'\n")]
        assert st.references(["[r] " * 34], tabs).full and not st.references(["[r] " * 33], tabs).full

    def test_a_label_or_heading_whose_text_holds_a_caret_bracket_is_not_tagged(self) -> None:
        # GitHub renders with footnotes on: where a `]` closes a `[^` that is no link, it reads a footnote
        # reference, and with no such footnote shows the text from `[^` to `]` as written, an anchor in it
        # included (here after `[^`, `[^^`, `![^`, across two labels of a list, from a `[^` opened before the
        # label, with a link definition elsewhere): a heading or a label whose text, or paragraph, holds `[^` is
        # skipped (`CARET`)
        head = "## Layer 1: Examples\n\n"
        for text, skipped in ((head + "**1.1 [^a**b] c**\n", [3]),
                              (head + "**1.1 a [^x**] c**\n", [3]),
                              (head + "- **1.1 First.** [^x\n      - **1.2 Second.** y]\n", [3, 4]),
                              (head + "- see [^note\n      - **1.1 First.** y] z\n", [4]),
                              (head + "**1.1 [^a**b] c**\n\n[r]: /p\n", [3]),
                              (head + "**1.1 [^^a**b] c**\n", [3]),
                              (head + "**1.1 ![^a**b] c**\n", [3]),
                              (head + "### 1.1 Title [^n]\n", [3])):
            assert outcome(text) == ([1], {n: st.CARET for n in skipped}), (text, outcome(text))

    def test_a_crlf_line_break_counts_one_byte_against_the_limit_of_1000(self) -> None:
        # cmark-gfm reads each line without its line break and ends it with a line feed, so a reference's text,
        # a full reference's label or a definition's label of 1000 bytes over a CRLF line break is one it reads:
        # the label's closing ** lies in that link's text
        crlf = lambda s: s.replace("\n", "\r\n")  # noqa: E731
        head = "## Layer 1: Examples\n\n"
        link = "the closing ** of the label lies inside the text of a link"
        for text, line in ((head + "- see [r" + " " * 987 + "\n      - **1.2 s**] c\n\n[r - **1.2 s**]: /p\n", 4),
                           (head + "**1.1 [a**b][r" + " " * 997 + "\ns] c**\n\n[r s]: /p\n", 3),
                           (head + "**1.1 [a**b][r s] c**\n\n[r" + " " * 997 + "\ns]: /p\n", 3)):
            assert outcome(crlf(text)) == ([1], {line: link}), outcome(crlf(text))
        assert st.label_size("a\r\nb") == 3 and st.link_label("[" + "a" * 999 + "\r\n]", 0) is not None
        assert st.link_label("[" + "a" * 1000 + "\r\n]", 0) is None
        refs = st.References(frozenset({"r s"}), frozenset({"r s"}))
        assert refs.resolves("r" + " " * 997 + "\r\ns") is True and refs.resolves("r" + " " * 998 + "\r\ns") is False

    def test_a_readme_with_a_byte_order_mark_or_a_nul_is_not_tagged(self) -> None:
        # GitHub drops a byte order mark that opens the README, which this tool and the generator read as the
        # first character of line 1 (here it hides a definition from them, or a fence), and reads a NUL as
        # U+FFFD (here it makes a label match a definition): no unit of such a README is tagged (`REWRITTEN`)
        head = "## Layer 1: Examples\n\n"
        path = "TauCetiRoadmap/Listing/README.md"
        for text in ("\ufeff[r]: /r\n\n" + head + "**1.1 [a**b][r] c**\n",
                     "\ufeff# Roadmap: x\n[r]: /r\n\n" + head + "**1.1 [a**b][r] c**\n",
                     head + "**1.1 [a\ufffdb**] c**\n\n[a\x00b**]: /p\n",
                     "\ufeff```\n## Layer 1: Examples\n```\n",
                     head + "[a\x00b] " * 60 + '\n\n**1.1 [x [a\ufffdb] y](u "x**y") c**\n\n[a\ufffdb]: /' + "u" * 2000
                     + "\n"):
            units = sorted(st.Tags({path: text}).units(path))
            assert units and outcome(text) == ([], {n: st.REWRITTEN for n in units}), (text[:30], outcome(text))
        # a byte order mark after the start is a character like any other
        assert outcome(head + "**1.1 A\ufefflabel.**\n") == ([1, 3], {})

    def test_a_heading_for_the_generator_that_is_none_for_github_is_not_tagged(self) -> None:
        # the generator takes any white space after a heading's `#`, cmark-gfm a space or a tab only: after a
        # no-break space or a vertical tab the line is text for GitHub, here inside a code span, an HTML tag, a
        # link's title, or the first line of a setext heading whose text runs on over the next line; and GitHub
        # keeps in a heading's text the white space other than spaces and tabs around it, which the generator
        # leaves out (here a no-break space and U+2003). With a vertical tab (after the `#`, or after a `*` that
        # the generator then keeps from closing) the README is not tagged at all (`CONTROL`)
        head = "## Layer 1: Examples\n\n"
        for text, line in ((head + "text `open\n###\xa01.1 X\nclose` more\n", 4),
                           (head + 'see [t](u "x\n###\xa01.1 X\ny") more\n', 4),
                           (head + "###\xa01.1 `X\nmore` text\n---\n", 3),
                           (head + "### \xa01.1 X\n", 3),
                           (head + "### 1.1 X\u2003 ##\n", 3)):
            assert outcome(text) == ([1], {line: st.NOT_A_HEADING}), (text, outcome(text))
        for text, line in ((head + 'text <b title="\n###\x0b1.1 X\n"> more\n', 4),
                           (head + "### 1.1 word***x1a-*\x0b\n", 3)):
            assert outcome(text) == ([], {1: st.CONTROL, line: st.CONTROL}), (text, outcome(text))
        assert outcome(head + "###\t1.1 X\t ##\n") == ([1, 3], {})
        assert outcome((head + "### 1.1 X ##\n").replace("\n", "\r\n")) == ([1, 3], {})

    def test_a_label_whose_emphasis_github_may_pair_otherwise_is_not_tagged(self) -> None:
        # a vertical tab is no white space for cmark-gfm next to a run: after `.**` the anchor would make the run
        # close (a README with one is not tagged at all, `CONTROL`), and so would U+2028, which Python counts as
        # white space and cmark-gfm does not (`PAIRING`); whether a character outside ASCII is punctuation depends
        # on the Unicode tables of the build (U+166D is for the bundled cmark-gfm and not for Python, U+2E52 and
        # U+2E5D the other way round), so where the anchor changes the characters around a run, the pairs are
        # compared for each class of those characters: next to the closing **, or around a `*` inside the label
        # (`CLASSES`); a letter before the closing ** and a space after it, or a run that the anchor leaves alone,
        # are the controls
        head = "## Layer 1: Examples\n\n"
        assert outcome(head + "**1.1 Label.**\x0brest\n") == ([], {1: st.CONTROL, 3: st.CONTROL})
        assert outcome(head + "**1.1 Label.** rest\n") == ([1], {3: st.PAIRING})
        for label in ("**1.1 a\u166d**b c**", "**1.1 Label.**\u2e52rest", "**1.1 Label.**\u2e5drest",
                      "**1.1 a\u166d*\u2e52b.** c"):
            assert outcome(head + label + "\n") == ([1], {3: st.CLASSES}), (label, outcome(head + label + "\n"))
        for label in ("**1.1 Gau\u00df** text", "### 1.1 The *\u2113*-adic tower", "**1.1 Label.** \u00e9t\u00e9"):
            assert outcome(head + label + "\n") == ([1, 3], {}), (label, outcome(head + label + "\n"))

    def test_a_label_after_a_bare_web_address_is_not_tagged(self) -> None:
        # cmark-gfm's autolinks: `www.` after white space other than a space, a tab or a line break starts no
        # address; an address runs on over a vertical tab or a form feed, to a space, a tab, a line break or
        # `<`; its host ends at punctuation (here `,`), which decides whether an `_` bars it. A label whose
        # closing ** lies in an address that this tool reads is skipped for that; any other label whose
        # paragraph holds `www.` or `://` outside code, HTML and the destinations of links (`WEB`); a link's
        # destination is the control. A README with a vertical tab or a form feed is not tagged at all (`CONTROL`)
        head = "## Layer 1: Examples\n\n"
        inside = "the closing ** of the label lies inside a web address"
        for label, reason in (("**1.1 a\xa0www.b.org/*c.** d", st.WEB), ("**1.1 www.a_b.c,x.y/*c.** d", st.WEB),
                              ("**1.1 www.a.org/b\xa0c**d", inside)):
            assert outcome(head + label + "\n") == ([1], {3: reason}), (label, outcome(head + label + "\n"))
        for label in ("**1.1 a\x0bwww.b.org/*c.** d", "**1.1 www.a.org/b\x0bc**d", "**1.1 https://a.org/b\x0cc**d"):
            assert outcome(head + label + "\n") == ([], {1: st.CONTROL, 3: st.CONTROL}), label
        assert outcome(head + "**1.1 See [the page](https://example.org/a_b).** d\n") == ([1, 3], {})
        assert st.web_link("a\xa0www.b.org", 2) is None and st.web_link("a\twww.b.org", 2) == 11
        assert st.web_link("www.a.org/b\x0bc d", 0) == 13

    def test_a_readme_with_a_vertical_tab_a_form_feed_or_a_separator_is_not_tagged(self) -> None:
        # cmark-gfm reads a line that opens with a vertical tab or a form feed and then `-|-` as a table's
        # delimiter row, which makes the label's line a header row of two cells (the block reader read a
        # paragraph, and the anchor went into the second cell); Python counts U+001C to U+001F as white space too
        # (here after a heading's `#`, after a list marker, and before and inside a label), cmark-gfm nowhere. No
        # unit of a README that holds one of these six characters is tagged (`CONTROL`), and `check` reports an
        # anchor there; a space before the delimiter row is the control (the label is on a table's row)
        head = "## Layer 1: Examples\n\n"
        n1 = "**1.1 a | b**c d**\n\x0b-|-\n"
        for text in (head + n1, head.replace("Examples", "Exams") + n1, head + n1.replace("\x0b", "\x0c")):
            assert outcome(text) == ([], {1: st.CONTROL, 3: st.CONTROL}), (text, outcome(text))
        for text, units in ((head + "###\x1c1.1 X\n", [1, 3]), (head + "-\x1d**1.1 Label.** text\n", [1, 3]),
                            (head + "\x1e**1.1 Label.** text\n", [1, 3]), (head + "**1.1 a\x1f**b c**\n", [1, 3])):
            assert outcome(text) == ([], {n: st.CONTROL for n in units}), (text, outcome(text))
        assert outcome(head + "**1.1 a | b**c d**\n -|-\n") == ([1], {3: st.TABLE})
        path = "TauCetiRoadmap/Listing/README.md"
        tagged = head.replace("Examples", 'Examples<a id="9zzzzb"></a>') + "**1.1 a | b**c d**\n\x0b-|-\n"
        assert check({path: tagged}) == [f"{path}:1: anchor 9zzzzb is on a unit that assign does not tag: {st.CONTROL}"]
        # the characters below U+0080 that Python counts as white space, other than a space, a tab and line breaks
        assert [c for c in map(chr, range(128)) if c.isspace() and c not in " \t\n\r"] == list(st.CONTROL_SPACE)

    def test_a_label_after_white_space_that_github_reads_as_text_is_in_running_prose(self) -> None:
        # Python counts U+00A0, U+2003 and the like as white space, cmark-gfm's block parser only spaces and tabs:
        # a line of U+00A0 is text, `-` before U+00A0 marks no list item, and `###` before U+00A0 makes no
        # heading, so the label on the next line renders inside that paragraph and is skipped as running prose
        # (as after text); a label after text and U+00A0 was so already; a list item after text, a label after a
        # blank line with U+2003 in running prose above it, and U+2003 before a label after a blank line are the
        # controls
        head = "## Layer 1: Examples\n\n"
        prose = st.PROSE + "; a blank line before it makes it a label"
        for z in ("\xa0", " ", "　", " ", "\x85"):
            for text, line in ((head + "Text.\n" + z + "\n**1.1 Label.** more\n", 5),
                               (head + z + "\n**1.1 Label.** more\n", 4),
                               (head + "Text.\n-" + z + "**1.1 Label.** more\n", 4),
                               (head + "###" + z + "Notes\n**1.1 Label.** more\n", 4),
                               (head + "Text.\n" + z + "**1.1 Label.** more\n", 4)):
                assert outcome(text) == ([1], {line: prose}), (text, outcome(text))
        for text, tagged in ((head + "Text.\n- **1.1 Label.** more\n", [1, 4]),
                             (head + "A sentence, `a`, and more.\n\n**1.1 Label.** more\n", [1, 5]),
                             (head + " **1.1 Label.** more\n", [1, 3])):
            assert outcome(text) == (tagged, {}), (text, outcome(text))

    def test_a_bracket_before_an_escaped_caret_or_an_entity_is_not_tagged(self) -> None:
        # with footnotes on, cmark-gfm reads a footnote reference where the node after a `[` is text that starts
        # with `^`: after `[\^` as after `[^` (in a label, closing it, after `!`), and after an entity that
        # decodes to `^` (`&#94;`, `&Hat;`; it then reads past the entity's buffer): a heading or a label whose
        # text or paragraph holds `[` before `^`, `\^` or `&` is skipped (`CARET`), and `check` reports an anchor
        # there; `[` before a code span that holds `^` is the control
        head = "## Layer 1: Examples\n\n"
        for label in ("**1.1 [\\^a**b] c**", "**1.1 a [\\^x**] c**", "**1.1 ![\\^a**b] c**", "**1.1 [&#94;a**b] c**",
                      "**1.1 [&Hat;a**b] c**", "**1.1 [^a**b] c**"):
            assert outcome(head + label + "\n") == ([1], {3: st.CARET}), (label, outcome(head + label + "\n"))
        assert outcome(head + "### 1.1 [\\^a*b] c*\n") == ([1], {3: st.CARET})
        assert outcome(head + "**1.1 [`q`^a**b] c**\n") == ([1, 3], {})
        path = "TauCetiRoadmap/Listing/README.md"
        assert check({path: head + '**1.1 [\\^a**<a id="9zzzzb"></a>b] c**\n'}) == [
            f"{path}:3: anchor 9zzzzb is on a unit that assign does not tag: {st.CARET}"]

    def test_a_lazy_line_with_a_tab_before_its_text_leaves_the_readme_untagged(self) -> None:
        # cmark-gfm adds a lazy continuation line from where its containers left it, and writes the rest of a tab
        # that a container took in part as spaces (here two, the outer item taking two columns): a label over that
        # line break of 1000 bytes for this tool is 1001 for cmark-gfm, which reads no reference there, and the
        # bracket around it is a link (a reference's text, a full reference's label, a definition's label, in a
        # CRLF file too). No unit of a README with a lazy line that has a tab before its text is tagged, 999 and
        # 1001 bytes included, and a tab that no container takes in part (`TABBED`), and `check` reports an anchor
        # there; four spaces in place of the tab, and a tab on a line that goes on in its item, are the controls
        head = "## Layer 1: Examples\n\n"
        crlf = lambda s: s.replace("\n", "\r\n")  # noqa: E731
        shortcut = lambda gap, text="[r": (head + "- outer\n  1. **1.1 [a**b " + text + " " * gap  # noqa: E731
                                           + "\n\ts] c](u)\n\n[r s]: /p\n")
        definition = head + "**1.1 [a**b [r s] c](u)\n\n- outer\n  1. x\n\n     [r" + " " * 996 + "\n\ts]: /p\n"
        for text, label in ((shortcut(996), 4), (shortcut(996, "[t][r"), 4), (definition, 3), (crlf(shortcut(996)), 4),
                            (shortcut(995), 4), (shortcut(997), 4), (head + "10.   **1.1 First.** text\n\tmore\n", 3)):
            assert outcome(text) == ([], {1: st.TABBED, label: st.TABBED}), (text[:60], outcome(text))
        assert st.read_blocks(shortcut(996).split("\n")).tabbed == {5}
        assert st.read_blocks(definition.split("\n")).tabbed == {9}
        assert outcome(shortcut(995).replace("\n\ts]", "\n    s]")) == ([1, 4], {})
        assert outcome(head + "- **1.1 First.** text\n\tmore\n") == ([1, 3], {})
        path = "TauCetiRoadmap/Listing/README.md"
        tagged = shortcut(996).replace("Examples", 'Examples<a id="9zzzzb"></a>')
        assert check({path: tagged}) == [f"{path}:1: anchor 9zzzzb is on a unit that assign does not tag: {st.TABBED}"]

    def test_anchors_that_take_a_readme_past_100000_bytes_may_move_the_expansion_limit(self) -> None:
        # cmark-gfm's limit on what references expand to is 100,000 bytes or the size of the document, whichever is
        # larger, and the anchors are part of the document: in a README of 100,049 bytes, one anchor lets the 50th
        # use of a definition of 2,001 bytes resolve, and then it takes the budget of 199 uses of another. No unit
        # of a README whose references may pass the limit (`References.full`) and which would hold more than
        # 100,000 bytes with an anchor on each unit is tagged (`GROWS`), and `check` reports an anchor there; one
        # byte more of document (the bound counts the definition's 2,007 bytes, its line included) is skipped as
        # well. A README of at most 100,000 bytes with its anchors (here exactly that), or one whose bound is at
        # most its size, is tagged
        head = "## Layer 1: Examples\n\n"

        def sized(rest: str, total: int) -> str:
            """The heading, lines of `x`, a blank line and `rest`, in `total` bytes."""
            full, last = divmod(total - len(head) - len(rest), 100)
            return head + ("x" * 99 + "\n") * (full - 1) + "x" * (last + 98) + "\n\n" + rest

        definition = "[r]: /" + "u" * 2000 + "\n"
        uses = "[r] " * 50 + "\n\n" + definition
        other = "[b] " * 50 + "\n\n" + "[s] " * 200 + "\n\n" + "[b]: /" + "u" * 2000 + "\n[s]: /s23456789\n"
        for text in (sized(uses, 100049), sized(uses, 100050), sized(other, 100049), sized(uses, 99982)):
            assert outcome(text) == ([], {1: st.GROWS}), (len(text), outcome(text))
        for text in (sized(uses, 99900), sized(uses, 99981), sized(uses.replace("[r] ", "", 1), 100049)):
            assert outcome(text) == ([1], {}), (len(text), outcome(text))
        path = "TauCetiRoadmap/Listing/README.md"
        tagged = sized(uses, 100049).replace("Examples", 'Examples<a id="9zzzzb"></a>')
        assert check({path: tagged}) == [f"{path}:1: anchor 9zzzzb is on a unit that assign does not tag: {st.GROWS}"]
        # the bound counts no `[` on a line of a definition, which cmark-gfm takes out of its paragraph before it
        # reads inline text (a title over two lines included); the lines after a paragraph's definitions count, a
        # title that cmark-gfm kept after ending the definition before it among them
        for text, full in (("[r] " * 49 + "\n\n" + definition, False), ("[r] " * 50 + "\n\n" + definition, True),
                           ("[r] " * 49 + "\n\n" + definition + "[d]: /x '[a] [b]\n[c]'\n", False),
                           ("[r] " * 48 + "\n\n" + definition + "[x] text\n", False),
                           ("[r] " * 49 + "\n\n" + definition + "[x] text\n", True),
                           ("[r] " * 48 + "\n\n" + definition + "[d]: /x\n'[t]' x\n", False),
                           ("[r] " * 49 + "\n\n" + definition + "[d]: /x\n'[t]' x\n", True)):
            assert st.read_blocks(text.split("\n")).refs.full is full, (text[-30:], full)

    def test_long_runs_of_brackets_are_read_in_linear_time(self) -> None:
        # a line of 40,000 `\[` after a `[`, or of 40,000 `[^`, took seconds (the scan for bracketed texts and
        # the footnote pattern started again at every `[`); `footnote_definition` finds what the pattern
        # `\[\^[^\] \t\r\n\x00]+\]:` finds. The last README holds 120,000 bytes, and its 40,000 `[` times the 8
        # bytes of the definition pass that: its anchors would raise GitHub's limit (`GROWS`)
        head = "## Layer 1: Examples\n\n**1.1 Label.**\n\n[r]: /u\n\n"
        start = time.perf_counter()
        for tail, expected in (("[" + "\\[" * 40000, ([1, 3], {})), ("[^" * 40000, ([1, 3], {})),
                               ("[^a" * 40000 + "]", ([], {1: st.GROWS, 3: st.GROWS}))):
            assert outcome(head + tail + "\n") == expected, (tail[:6], outcome(head + tail + "\n"))
        assert time.perf_counter() - start < 2, time.perf_counter() - start
        pattern = re.compile(r"\[\^[^\] \t\r\n\x00]+\]:")
        for text in ("[^a]:", "[^]:", "[^ a]:", "x[^a b]: [^c]:", "[^[^]:", "[^^]:", "]:[^a]", "[^a]]:",
                     "[x][^a\x00]:", "a [^b\n]:", "[^a\v]:", "]:]:[^ab]:"):
            assert st.footnote_definition(text) == bool(pattern.search(text)), text

    def test_assign_twice_is_a_no_op(self) -> None:
        readmes = {A: ALPHA, B: BETA, D: DONE}
        changed, counts, _, _ = st.Tags(readmes).assign([A, B])
        assert counts == {A: 6, B: 2}, counts
        readmes.update(changed)
        assert st.Tags(readmes).assign([A, B]) == ({}, {}, [], [])

    def test_the_tag_is_derived_from_the_unit(self) -> None:
        # two copies of a tree, each with a roadmap the other lacks, give Alpha's units the same tags: the
        # tag of a unit is `fresh_tag` of its roadmap's name, kind, own id and normalised title
        one = {A: ALPHA, B: BETA}
        two = {A: ALPHA, "TauCetiRoadmap/Gamma/README.md": "# Roadmap: gamma\n\n### 4.4 Other\n"}
        a1 = st.Tags(one).assign([A, B])[0][A]
        a2 = st.Tags(two).assign([A, "TauCetiRoadmap/Gamma/README.md"])[0][A]
        assert a1 == a2
        t = tags_of({A: a1})
        first = st.derive("Alpha", "section", "1.2", "second", 0)
        assert t["Alpha 1.2"] == st.fresh_tag("Alpha", "section", "1.2", "second", set()) == first
        assert t["Alpha 2"] == st.fresh_tag("Alpha", "layer", "2", "more", set())
        assert t["Alpha 2.1.1"] == st.fresh_tag("Alpha", "section", "2.1.1", "a bold label", set())
        # the derivation as documented: SHA-256 of the five joined by NUL bytes, digits then letters
        digest = hashlib.sha256(b"Alpha\0section\x001.2\x00second\x000").digest()
        n = int.from_bytes(digest, "big")
        chars = [st.FIRST[n % 8]]
        n //= 8
        for _ in range(5):
            chars.append(st.REST[n % 27])
            n //= 27
        assert "".join(chars) == first
        # another title, another tag: a new section that takes a deleted one's number does not take its tag
        assert st.fresh_tag("Alpha", "section", "1.2", "heights", set()) != first

    def test_a_taken_or_retired_tag_is_never_given(self) -> None:
        # the first derivation of Alpha's §1.1 is on an anchor elsewhere (a line that is no unit, under
        # Completed/), that of §1.2 is retired, that of §2.1 is a replacement: each takes the next derivation
        keys = (("section", "1.1", "first"), ("section", "1.2", "second"), ("section", "2.1", "third"))
        first = {k: st.derive("Alpha", *k, 0) for k in keys}
        done = DONE.replace("# Roadmap: done", f'# Roadmap: done<a id="{first[keys[0]]}"></a>')
        retired = f'{first[keys[1]]}\n2bbbbb -> {first[keys[2]]}\n'
        tags = st.Tags({A: ALPHA, D: done}, retired)
        t = tags_of({A: tags.assign([A])[0][A]})
        for k, tag in first.items():
            assert t[f"Alpha {k[1]}"] == st.derive("Alpha", *k, 1) != tag, (k, t)
        # two units of one run that derive the same tag: the second takes its next derivation
        stub = lambda name, kind, ident, title, counter: f"2b{counter:04d}".replace("0", "c").replace("1", "d")  # noqa
        got = ANCHOR.findall(st.Tags({A: ALPHA}).assign([A], stub)[0][A])
        assert got == ["2bcccc", "2bcccd", "2bccc2", "2bccc3", "2bccc4", "2bccc5"], got

    def test_completed_and_invalid_readmes_are_never_written(self) -> None:
        readmes = {A: ALPHA, D: DONE}
        with self.assertRaises(ValueError):
            st.Tags(readmes).assign([A, D])
        changed, _, _, refused = st.Tags({A: ALPHA, B: BETA}, invalid={B: (3, "not valid UTF-8")}).assign([A, B])
        assert list(changed) == [A] and refused == [(B, "not valid UTF-8")], (list(changed), refused)

    def test_a_file_whose_untagged_text_would_change_is_refused(self) -> None:
        saved = st.anchor
        st.anchor = lambda tag: f'<a id="{tag}"> </a>'
        try:
            changed, counts, _, refused = st.Tags({A: ALPHA, B: BETA}).assign([A, B])
        finally:
            st.anchor = saved
        assert changed == {} and counts == {} and [p for p, _ in refused] == [A, B], refused


class CheckTest(unittest.TestCase):
    def setUp(self) -> None:
        self.readmes, self.t = tagged_tree()
        assert check(self.readmes) == []

    def alone(self, readmes: dict[str, str], where: str, text: str, retired: str = "",
              invalid: dict | None = None) -> None:
        """`check` reports exactly one problem, at `where` (`path:line`), whose message contains `text`."""
        problems = check(readmes, retired, invalid)
        assert len(problems) == 1 and problems[0].startswith(where + ": ") and text in problems[0], problems

    def edit(self, path: str, old: str, new: str) -> dict[str, str]:
        readmes = dict(self.readmes)
        assert old in readmes[path], (path, old)
        readmes[path] = readmes[path].replace(old, new, 1)
        return readmes

    def anchor(self, name: str) -> str:
        return f'<a id="{self.t[name]}"></a>'

    def test_1_a_tag_carried_by_two_units(self) -> None:
        dup = self.edit(A, self.anchor("Alpha 2.1"), self.anchor("Alpha 1.1"))
        self.alone(dup, f"{A}:5", f"tag {self.t['Alpha 1.1']} is carried by 2 units: here and {A}:15")
        across = self.edit(D, "### 1.1 Finished", f"### 1.1 Finished{self.anchor('Alpha 1.1')}")
        self.alone(across, f"{D}:3", f"is carried by 2 units: here and {A}:5")
        # a completed roadmap that has the name of an active one is read all the same
        namesake = {**self.readmes, "Completed/Alpha/README.md": f"# Old\n\n### 7.7 Old{self.anchor('Alpha 1.1')}\n"}
        self.alone(namesake, "Completed/Alpha/README.md:3", f"is carried by 2 units: here and {A}:5")

    def test_2_an_anchor_where_it_does_not_belong(self) -> None:
        stray = '<a id="9zzzzz"></a>'
        self.alone(self.edit(A, "Text of the first section.", "Text of the first section." + stray),
                   f"{A}:7", "anchor 9zzzzz is on a line that defines no section or layer")
        self.alone(self.edit(A, "Text of the first section.", f"{FENCE}\n### 9.9 X{stray}\n{FENCE}"),
                   f"{A}:8", "anchor 9zzzzz is on a line that defines no section or layer")
        self.alone(self.edit(A, "## Layer 2: more", "## Layer 2: more" + stray), f"{A}:13", "2 anchors on one line")
        self.alone(self.edit(A, "### 2.1 Third", "### 2.1 Third "), f"{A}:15", "glued to the last character")
        self.alone(self.edit(A, f"**2.1.1 A bold label.**{self.anchor('Alpha 2.1.1')}",
                             f"**2.1.1 A bold label.{self.anchor('Alpha 2.1.1')}**"),
                   f"{A}:17", "right after the closing ** of the label")
        self.alone(self.edit(A, "Text of the first section.", f"Text of the first\n**1.1.1**{stray} section."),
                   f"{A}:8", "anchor 9zzzzz is on a unit that assign does not tag: a bold label inside running prose "
                             "(the line before it is text, and it is no list item); a blank line before it makes it "
                             "a label")

    def test_2_an_anchor_on_a_line_of_code(self) -> None:
        # a label on the second line of an indented code block that looks like a list, tagged, and an
        # anchor on a line of code that defines no unit: each a problem that says the line is code
        code = '    - **1.1.1 Code.**\n    - **1.1.2 Code.**<a id="9zzzzz"></a>'
        self.alone(self.edit(A, "Text of the first section.", "Text.\n\n" + code), f"{A}:10",
                   "anchor 9zzzzz is on a unit that assign does not tag: the line is in an indented code block")
        self.alone(self.edit(A, "Text of the first section.", 'Text.\n\n    code<a id="9zzzzz"></a>'), f"{A}:9",
                   "anchor 9zzzzz is on a line that defines no section or layer, in an indented code block")

    def test_2_an_anchor_in_a_fence_or_an_html_block(self) -> None:
        # a label in a fence inside a list item, a heading in an HTML comment, tagged by hand, and an anchor
        # in an HTML block on a line that defines no unit: each a problem that names the block
        fence = f'- An item\n\n    {FENCE}\n    - **1.1.1 Fenced.**<a id="9zzzzz"></a>\n    {FENCE}'
        self.alone(self.edit(A, "Text of the first section.", fence), f"{A}:10",
                   "anchor 9zzzzz is on a unit that assign does not tag: the line is in a fenced code block, which "
                   "would show the anchor as text")
        comment = '<!--\n### 1.1.1 Hidden<a id="9zzzzz"></a>\n-->'
        self.alone(self.edit(A, "Text of the first section.", comment), f"{A}:8",
                   "anchor 9zzzzz is on a unit that assign does not tag: the line is in an HTML block, which GitHub "
                   "would pass on as raw HTML, reading no Markdown in it")
        self.alone(self.edit(A, "Text of the first section.", '<div>\nraw<a id="9zzzzz"></a>\n</div>'), f"{A}:8",
                   "anchor 9zzzzz is on a line that defines no section or layer, in an HTML block, which GitHub "
                   "passes on as raw HTML")

    def test_2_an_anchor_where_github_reads_the_label_otherwise(self) -> None:
        # the anchors that assign would have put inside a code span, an attribute, an autolink
        for label, anchored, what in (
                ("**1.1.1 The \\` character and `a**b` notation.**",
                 '**1.1.1 The \\` character and `a**<a id="9zzzzz"></a>b` notation.**', "a code span"),
                ('**1.1.1 <span title="**">X</span>**', '**1.1.1 <span title="**<a id="9zzzzz"></a>">X</span>**',
                 "an HTML tag"),
                ("**1.1.1 <https://example.com/**>**", '**1.1.1 <https://example.com/**<a id="9zzzzz"></a>>**',
                 "an autolink")):
            assert gen.strip_tags(anchored) == label
            self.alone(self.edit(A, "Text of the first section.", "Text.\n\n" + anchored), f"{A}:9",
                       f"anchor 9zzzzz is on a unit that assign does not tag: the closing ** of the label lies inside "
                       f"{what}")

    def test_2_an_anchor_in_a_link_or_a_link_reference_definition(self) -> None:
        # the anchors that assign would have put into an image's description (a reference image, an inline
        # image whose destination nests parentheses), into a definition's title, and into indented code after
        # a definition whose destination nests parentheses; and an anchor on a definition's line that defines
        # no unit: each a problem
        unit = "anchor 9zzzzz is on a unit that assign does not tag: "
        image = unit + "the closing ** of the label lies inside an image's description"
        for text, line, message in (
                ('Text.\n\n**1.1.1 ![a**<a id="9zzzzz"></a>b][fig] Title.**\n\n[fig]: picture.png', 9, image),
                ('Text.\n\n**1.1.1 ![a**<a id="9zzzzz"></a>b](image(foo(bar)).png) Title.**', 9, image),
                ('[ref]: /url "A title\n    - **1.1.1 Example.**<a id="9zzzzz"></a>\n"\n\n[link][ref]', 8,
                 unit + "the line is in a link reference definition, which GitHub does not show: the anchor would "
                        "go into it, or break it"),
                ('- [r]: /u(a(b))\n\n\n    - **1.1.1 Target.**<a id="9zzzzz"></a>', 10,
                 unit + "the line is in an indented code block, which would show the anchor as text"),
                ('[x]: /u "A title\\"\n    - **1.1.1 Target.**<a id="9zzzzz"></a>\n\n[x]', 8, unit + st.DEFINES),
                ('[ref]: /url "A title"<a id="9zzzzz"></a>\n\n[link][ref]', 7,
                 "anchor 9zzzzz is on a line that defines no section or layer, in a link reference definition, which "
                 "GitHub does not show")):
            readmes = self.edit(A, "Text of the first section.", text)
            self.alone(readmes, f"{A}:{line}", message)
            assert check(readmes) == [f"{A}:{line}: {message}"], check(readmes)

    def test_2_an_anchor_where_a_reference_or_a_kept_title_may_read_otherwise(self) -> None:
        # the anchors that assign would have put after a reference that GitHub may resolve otherwise (folded
        # outside ASCII, over 1000 bytes, past what references may expand to) inside an inline link, and into
        # a title that a definition keeps: each a problem
        unit = "anchor 9zzzzz is on a unit that assign does not tag: "
        destination = unit + "the closing ** of the label lies inside a link's destination"
        here, gap, uses = '<a id="9zzzzz"></a>', " " * 1001, "[r] " * 60 + "\n\n"
        for text, line, message in (
                (f'Text.\n\n**1.1.1 [a [Ა] b](u "x**{here}y") c**\n\n[ა]: /p', 9, unit + st.UNSURE),
                (f"Text.\n\n**1.1.1 [a [Ა] b](u**{here}v) c**\n\n[ა]: /p", 9, unit + st.UNSURE),
                (f"Text.\n\n**1.1.1 [a [Ა] b**{here}](u) c**\n\n[ა]: /p", 9, unit + st.UNSURE),
                (f"Text.\n\n**1.1.1 [a [Ა] b](u 'x**{here}y') c**\n\n[ა]: /p", 9, unit + st.UNSURE),
                (f'Text.\n\n**1.1.1 [a [r{gap}s] b](u "x**{here}y") c**\n\n[r s]: /p', 9, destination),
                (f'Text.\n\n**1.1.1 [a [r{gap}s][] b](u "x**{here}y") c**\n\n[r s]: /p', 9, destination),
                (f"Text.\n\n**1.1.1 [a [r{gap}s] b](u**{here}v) c**\n\n[r s]: /p", 9, destination),
                (f"Text.\n\n**1.1.1 [a [r{gap}s] b](u 'x**{here}y') c**\n\n[r s]: /p", 9, destination),
                (f'Text.\n\n{uses}**1.1.1 [a [r] b](u "x**{here}y") c**\n\n[r]: /' + "u" * 2000, 11, unit + st.UNSURE),
                (f"Text.\n\n{uses}**1.1.1 [a [r] b](u**{here}v) c**\n\n[r]: /" + "u" * 2000, 11, unit + st.UNSURE),
                (f'[x]: /u\n"A title\n    - **1.1.1 First.**{here}\n\n[x]', 9, unit + st.DEFINES),
                (f'[x]: /u\n"A title\\"$\n    - **1.1.1 Target.**{here}\n\n[x]', 9, unit + st.DEFINES),
                (f"[x]: /url\n'A title\n    - **1.1.1 Example.**{here}\n' x\n\n[x]", 9, unit + st.DEFINES),
                (f"[x]: /url\n(A title\n    - **1.1.1 Example.**{here}\n) x\n\n[x]", 9, unit + st.DEFINES),
                (f"Text.\n\n**1.1.1 a | b**{here}c d**\n|---|---|", 9, unit + st.TABLE)):
            readmes = self.edit(A, "Text of the first section.", text)
            assert check(readmes) == [f"{A}:{line}: {message}"], (text, check(readmes))
        # in a README that holds a lone carriage return or a footnote definition, every anchored unit, though the
        # anchor itself breaks what reads as one (here a label with no space in it)
        for new, count, reason in (("Text of the\r first section.", 6, st.LONE_CR),
                                   ("Text of the first section.\n\n[^n]: A note.", 6, st.FOOTNOTES),
                                   (f"Text.\n\n**1.1.1 ![^a**{here}b]:][r] c**\n\n[r]: /p", 7, st.FOOTNOTES)):
            problems = check(self.edit(A, "Text of the first section.", new))
            assert len(problems) == count, problems
            assert all(p.startswith(f"{A}:") and p.endswith(" assign does not tag: " + reason)
                       for p in problems), problems

    def test_2_an_anchor_where_github_reads_the_text_or_its_bytes_otherwise(self) -> None:
        # the anchors that assign would have put after a reference that a kept title or a table's cells push
        # past the expansion limit, after `[^`, on a heading that is none for GitHub, where the class of a
        # character outside ASCII may change the emphasis, after a bare web address: each a problem; in a README
        # that opens with a byte order mark or holds a NUL, every anchored unit
        unit = "anchor 9zzzzz is on a unit that assign does not tag: "
        here = '<a id="9zzzzz"></a>'
        for text, line, reason in (
                ('[r]\n\n**1.1.1 [a [r] b](u "x**' + here + 'y") c**\n\n[r]: /u\n"' + "T" * 50000 + '" x', 9,
                 st.UNSURE),
                ("| h |\n|---|\n" + "| [a\\|b] |\n" * 60 + '\n**1.1.1 [x [a|b] y](u "x**' + here + 'y") c**\n\n[a|b]: /'
                 + "u" * 2000, 70, st.UNSURE),
                (f"**1.1.1 [^a**{here}b] c**", 7, st.CARET),
                (f"text `open\n###\xa01.1.1 X{here}\nclose` more", 8, st.NOT_A_HEADING),
                (f"**1.1.1 Label.**{here}\u2e52rest", 7, st.CLASSES),
                (f"**1.1.1 a\xa0www.b.org/*c.**{here} d", 7, st.WEB)):
            readmes = self.edit(A, "Text of the first section.", text)
            assert check(readmes) == [f"{A}:{line}: {unit}{reason}"], (text[:40], check(readmes))
        for old, new in (("Text of the first section.", "Text of the\x00 first section."),
                         ("# Roadmap: alpha", "\ufeff# Roadmap: alpha")):
            problems = check(self.edit(A, old, new))
            assert len(problems) == 6, problems
            assert all(p.startswith(f"{A}:") and p.endswith(" assign does not tag: " + st.REWRITTEN)
                       for p in problems), problems

    def test_2_an_anchor_after_an_escaped_caret_or_where_github_counts_other_bytes(self) -> None:
        # the anchors that assign would have put after `[\^`, and on a label after a line of U+00A0 (running prose
        # for cmark-gfm): a problem each; in a README with a lazy line that has a tab before its text, with a
        # vertical tab, or whose references may pass the expansion limit once its anchors take it over 100,000
        # bytes, every anchored unit
        unit = "anchor 9zzzzz is on a unit that assign does not tag: "
        readmes = self.edit(A, "Text of the first section.", '**1.1.1 [\\^a**<a id="9zzzzz"></a>b] c**')
        assert check(readmes) == [f"{A}:7: {unit}{st.CARET}"], check(readmes)
        prose = unit + st.PROSE + "; a blank line before it makes it a label"
        readmes = self.edit(A, "Text of the first section.", 'Text.\n\xa0\n**1.1.1 Label.**<a id="9zzzzz"></a> more')
        assert check(readmes) == [f"{A}:9: {prose}"], check(readmes)
        for new, reason in (("- Text of the\n  1. first\n\tsection.", st.TABBED), ("Text of the\x0b first section.", st.CONTROL),
                            ("[r] " * 60 + "\n\n" + ("x" * 99 + "\n") * 1000 + "\n[r]: /" + "u" * 2000, st.GROWS)):
            problems = check(self.edit(A, "Text of the first section.", new))
            assert len(problems) == 6, problems
            assert all(p.startswith(f"{A}:") and p.endswith(" assign does not tag: " + reason) for p in problems), \
                problems

    def test_3_a_retired_tag_that_a_unit_carries(self) -> None:
        self.alone(self.readmes, f"{A}:5", "is retired, and a retired tag is never given again",
                   f"{self.t['Alpha 1.1']}\n")

    def test_4_the_list_of_retired_tags(self) -> None:
        r = st.RETIRED
        self.alone(self.readmes, f"{r}:2", "`not a tag` is no tag", "# header\nnot a tag  # comment\n")
        self.alone(self.readmes, f"{r}:3", "2bbbbb is retired twice", "2bbbbb\n\n2bbbbb\n")
        self.alone(self.readmes, f"{r}:1", "2bbbbb -> 2ccccc: no unit carries 2ccccc, and it is not retired",
                   "2bbbbb -> 2ccccc\n")
        assert check(self.readmes, f"2bbbbb -> {self.t['Alpha 1.1']}\n2ccccc -> 2bbbbb\n") == []
        self.alone(self.readmes, f"{r}:1", "the replacements loop: 2bbbbb -> 2ccccc -> 2bbbbb",
                   "2bbbbb -> 2ccccc\n2ccccc -> 2bbbbb\n")
        self.alone(self.readmes, f"{r}:1", "the replacements loop: 2bbbbb -> 2bbbbb", "2bbbbb -> 2bbbbb\n")

    def test_5_a_readme_that_is_not_valid_utf8(self) -> None:
        self.alone(self.readmes, f"{B}:3", "not valid UTF-8", invalid={B: (3, "not valid UTF-8 (invalid start byte)")})

    def test_where(self) -> None:
        readmes = self.edit(A, "Text of the first section.", 'Text of the first section.<a id="9zzzzz"></a>')
        tags = st.Tags(readmes, "2zzzzz -> 3zzzzz\n4zzzzz\n")
        t = self.t
        assert tags.where(t["Alpha 1.2"]) == [f"{t['Alpha 1.2']}  {A}:9  Alpha §1.2  Second"]
        assert tags.where(t["Alpha 2"]) == [f"{t['Alpha 2']}  {A}:13  Alpha Layer 2  more"]
        assert tags.where(t["Alpha 2.1.1"]) == [f"{t['Alpha 2.1.1']}  {A}:17  Alpha §2.1.1  A bold label"]
        assert tags.where("9zzzzz") == [f"9zzzzz  {A}:7  on a line that defines no unit"]
        assert tags.where("2zzzzz") == ["2zzzzz  retired -> 3zzzzz"] and tags.where("4zzzzz") == ["4zzzzz  retired"]
        assert tags.where("5zzzzz") == ["5zzzzz  unknown"]
        assert tags.found("5zzzzz") == [] and tags.found("4zzzzz") == ["4zzzzz  retired"]
        assert tags.found(t["Alpha 1.2"]) == tags.where(t["Alpha 1.2"])


class ScriptTest(unittest.TestCase):
    """The script as CI runs it, on throwaway trees with this repository's layout."""

    def setUp(self) -> None:
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.tmp = pathlib.Path(tmp.name)

    def tree(self, root: pathlib.Path, readmes: dict[str, str], retired: str = "") -> None:
        scripts = root / ".github" / "scripts"
        scripts.mkdir(parents=True, exist_ok=True)
        # gen_umbrella.py imports its two sibling modules
        for name in ("section_tags.py", "gen_umbrella.py", "section_fingerprints.py", "roadmap_ids.py"):
            shutil.copy(HERE / name, scripts)
        (scripts / "retired_section_tags.txt").write_text("# retired\n" + retired, encoding="utf-8")
        for path, text in readmes.items():
            (root / path).parent.mkdir(parents=True, exist_ok=True)
            (root / path).write_text(text, encoding="utf-8")

    def run_script(self, root: pathlib.Path, *args: str, script: str = "section_tags.py") -> tuple[int, str]:
        result = subprocess.run([sys.executable, "-B", str(root / ".github" / "scripts" / script), *args],
                                capture_output=True, text=True, cwd=root)
        return result.returncode, result.stdout + result.stderr

    def git(self, root: pathlib.Path, *args: str) -> str:
        env = {**os.environ, "GIT_CONFIG_GLOBAL": os.devnull, "GIT_CONFIG_NOSYSTEM": "1"}
        result = subprocess.run(["git", "-C", str(root), "-c", "user.name=test", "-c", "user.email=test@invalid",
                                 *args], capture_output=True, text=True, env=env)
        assert result.returncode == 0, result.stderr
        return result.stdout.strip()

    def repo(self, name: str, readmes: dict[str, str], retired: str = "") -> tuple[pathlib.Path, str]:
        """A git repository holding the tree, committed: its root and the commit."""
        root = self.tmp / name
        self.tree(root, readmes, retired)
        self.git(root, "init", "-q", "-b", "main")
        return root, self.commit(root, "base")

    def commit(self, root: pathlib.Path, message: str) -> str:
        self.git(root, "add", "-A")
        self.git(root, "commit", "-q", "--allow-empty", "-m", message)
        return self.git(root, "rev-parse", "HEAD")

    def edit(self, root: pathlib.Path, path: str, old: str, new: str) -> None:
        text = (root / path).read_text(encoding="utf-8")
        assert old in text, (path, old)
        (root / path).write_text(text.replace(old, new, 1), encoding="utf-8")

    def test_the_commands(self) -> None:
        root = self.tmp / "cli"
        shapes = BETA.replace("Text.", "A sentence that names\n**1.2.1** in passing.")
        self.tree(root, {A: ALPHA, B: shapes, D: DONE})
        assert self.run_script(root, "check") == (0, "Section tags valid: 10 units, 0 tagged; 3 files.\n")
        for args in ((), ("--all", "TauCetiRoadmap/Alpha")):
            code, output = self.run_script(root, "assign", *args)
            assert code == 2 and "name the roadmaps to tag" in output and "--all" in output, output
        code, output = self.run_script(root, "assign", "TauCetiRoadmap/Alpha")
        assert (code, output) == (0, "tagged 6 units in 1 files\n"), output
        code, output = self.run_script(root, "assign", "--all")
        assert (code, output) == (0, f"not tagged: {B}:10: a bold label inside running prose (the line before it is "
                                     "text, and it is no list item); a blank line before it makes it a label\n"
                                     "tagged 2 units in 1 files\n"), output
        assert (root / D).read_text(encoding="utf-8") == DONE
        code, output = self.run_script(root, "assign", "Completed/Done")
        assert code == 2 and "never writes under Completed/" in output, output
        code, output = self.run_script(root, "assign", ".")
        assert code == 0 and output.endswith("tagged 0 units in 0 files\n") and (root / D).read_text() == DONE
        assert self.run_script(root, "strip", A) == (0, ALPHA)
        assert self.run_script(root, "check") == (0, "Section tags valid: 10 units, 8 tagged; 3 files.\n")
        tag = tags_of({A: (root / A).read_text(encoding="utf-8")})["Alpha 1.2"]
        assert self.run_script(root, "where", tag) == (0, f"{tag}  {A}:9  Alpha §1.2  Second\n")
        assert self.run_script(root, "where", tag, "2zzzzz")[0] == 1
        assert self.run_script(root, "assign", "/")[0] == 2
        (root / ".github/scripts/retired_section_tags.txt").write_text(f"{tag}\nnonsense\n", encoding="utf-8")
        code, output = self.run_script(root, "check")
        assert code == 1 and output == (f"{st.RETIRED}:2: `nonsense` is no tag\n{A}:9: tag {tag} is retired, "
                                        "and a retired tag is never given again\n"), output
        # a README that is not valid UTF-8 on disk: a problem, and never written
        (root / ".github/scripts/retired_section_tags.txt").write_text("", encoding="utf-8")
        (root / B).write_bytes(BETA.encode("utf-8").replace(b"Its own", b"Its \xff own"))
        code, output = self.run_script(root, "check")
        assert code == 1 and output.startswith(f"{B}:7: not valid UTF-8 (invalid start byte)"), output
        code, output = self.run_script(root, "assign", "TauCetiRoadmap/Beta")
        assert code == 1 and f"{B}: refused: not valid UTF-8" in output and b"\xff" in (root / B).read_bytes(), output

    def test_where_fails_for_an_unknown_tag_only(self) -> None:
        # the exit status is read from the lookup, not from the line printed: a section may be titled `unknown`
        root = self.tmp / "where"
        self.tree(root, {A: ALPHA.replace("### 1.2 Second", "### 1.2 unknown")})
        assert self.run_script(root, "assign", "--all") == (0, "tagged 6 units in 1 files\n")
        tag = tags_of({A: (root / A).read_text(encoding="utf-8")})["Alpha 1.2"]
        assert self.run_script(root, "where", tag) == (0, f"{tag}  {A}:9  Alpha §1.2  unknown\n")
        assert self.run_script(root, "where", "2zzzzz") == (1, "2zzzzz  unknown\n")
        assert self.run_script(root, "where", tag, "2zzzzz") == (1, f"{tag}  {A}:9  Alpha §1.2  unknown\n2zzzzz  unknown\n")
        (root / ".github/scripts/retired_section_tags.txt").write_text("2zzzzz\n", encoding="utf-8")
        assert self.run_script(root, "where", "2zzzzz") == (0, "2zzzzz  retired\n")

    def test_the_file_is_read_back_after_it_is_written(self) -> None:
        # a file whose text without tags is not what it was once written is put back and refused
        root = self.tmp / "readback"
        self.tree(root, {A: ALPHA})
        saved = st.write_file
        st.write_file = lambda path, data: path.write_bytes(data.replace(b"Second", b"Other"))
        try:
            out = io.StringIO()
            with contextlib.redirect_stdout(out), contextlib.redirect_stderr(out):
                code = st.main(["assign", "--all"], root)
        finally:
            st.write_file = saved
        assert code == 1 and "refused: its text without tags changed when written" in out.getvalue(), out.getvalue()
        assert (root / A).read_text(encoding="utf-8") == ALPHA

    def test_base_usage(self) -> None:
        readmes, _ = tagged_tree()
        root, _base = self.repo("usage", readmes)
        for rev in ("no-such-rev", ""):
            code, output = self.run_script(root, "check", "--base", rev)
            assert code == 2 and ("unknown revision 'no-such-rev'" in output if rev else "needs a revision" in output)
        plain = self.tmp / "plain"
        self.tree(plain, readmes)
        code, output = self.run_script(plain, "check", "--base", "HEAD")
        assert code == 2 and "unknown revision 'HEAD'" in output, output

    def test_base_lost_tags_deleted_readmes_and_completed(self) -> None:
        readmes, t = tagged_tree()
        root, base = self.repo("lost", readmes)
        assert self.run_script(root, "check", "--base", base)[0] == 0
        # an anchor deleted: its tag is lost, until it is retired
        self.edit(root, A, f'<a id="{t["Alpha 2.1"]}"></a>', "")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 1 and output == (f"{A}:15: tag {t['Alpha 2.1']}, which Alpha §2.1 Third carries at {base}, is "
                                        "carried by no unit now: put the anchor back on its unit, or, if the unit's "
                                        f"content was deleted, retire the tag in {st.RETIRED}\n"), output
        (root / st.RETIRED).write_text(f"{t['Alpha 2.1']}\n", encoding="utf-8")
        assert self.run_script(root, "check", "--base", base)[0] == 0
        base = self.commit(root, "retired")
        # a README deleted since the base: each of its tags is lost
        shutil.rmtree(root / "TauCetiRoadmap/Beta")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 1 and output.count("is carried by no unit now") == 2, output
        # both roadmaps moved to Completed/ keep their tags
        self.git(root, "checkout", "-q", base, "--", "TauCetiRoadmap/Beta")
        for name in ("Alpha", "Beta"):
            shutil.move(root / "TauCetiRoadmap" / name, root / "Completed" / name)
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 0 and output == ("to confirm:\nREADME moved: TauCetiRoadmap/Alpha/README.md -> Completed/Alpha/"
                                        "README.md\nREADME moved: TauCetiRoadmap/Beta/README.md -> Completed/Beta/"
                                        "README.md\nSection tags valid: 9 units, 7 tagged; 3 files; 2 notes to "
                                        "confirm.\n"), output
        # and a tag under Completed/ at the base is lost when its README goes
        base = self.commit(root, "completed")
        shutil.rmtree(root / "Completed/Beta")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 1 and output.count("is carried by no unit now") == 2, output

    def test_base_a_new_section_under_a_deleted_ones_number_does_not_take_its_tag(self) -> None:
        readmes, t = tagged_tree()
        root, base = self.repo("number", readmes)
        self.edit(root, A, f'### 1.2 Second<a id="{t["Alpha 1.2"]}"></a>', "### 1.2 Heights")
        assert self.run_script(root, "assign", "TauCetiRoadmap/Alpha") == (0, "tagged 1 units in 1 files\n")
        assert t["Alpha 1.2"] not in (root / A).read_text(encoding="utf-8")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 1 and f"tag {t['Alpha 1.2']}, which Alpha §1.2 Second carries" in output, output

    def test_base_the_retired_list_only_grows(self) -> None:
        readmes, t = tagged_tree()
        root, base = self.repo("grows", readmes, "2bbbbb\n")
        (root / st.RETIRED).write_text("# emptied\n", encoding="utf-8")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 1 and output == (f"{st.RETIRED}:2: tag 2bbbbb is retired at {base} and not now: a retired tag "
                                        "stays retired\n"), output
        (root / st.RETIRED).unlink()
        assert self.run_script(root, "check", "--base", base)[0] == 1
        # reusing it: retired at the base, carried now
        self.edit(root, B, "### 1.2 Its own", '### 1.3 Another<a id="2bbbbb"></a>\n\n### 1.2 Its own')
        (root / st.RETIRED).write_text("2bbbbb\n", encoding="utf-8")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 1 and "tag 2bbbbb is retired, and a retired tag is never given again" in output, output

    def test_base_a_tag_that_left_its_section(self) -> None:
        readmes, t = tagged_tree()
        root, base = self.repo("moved", readmes)
        a = {k: f'<a id="{v}"></a>' for k, v in t.items()}
        # §1.2's anchor moves to a new section, and §1.2 stands untagged under its title: moved
        self.edit(root, A, "### 1.2 Second" + a["Alpha 1.2"], "### 1.2 Second")
        self.edit(root, A, "## Layer 2: more", "### 1.3 Fourth" + a["Alpha 1.2"] + "\n\n## Layer 2: more")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 1 and output == (f'{A}:13: tag {t["Alpha 1.2"]} has left its section: at {base} it was on '
                                        f'"Alpha §1.2 Second" ({A}:9), which stands now at {A}:9 ("Alpha §1.2 '
                                        'Second"), untagged, and the tag is on "Alpha §1.3 Fourth": put the anchor '
                                        "back on the section that keeps the title; or, if that section was split or "
                                        "rewritten, give the tag to the part that keeps the main statement and run "
                                        "assign for the other part\n"), output
        self.git(root, "checkout", "-q", "--", ".")
        # two tags swapped: one problem
        self.edit(root, A, "### 1.1 First" + a["Alpha 1.1"], "### 1.1 First" + a["Alpha 1.2"] + "X")
        self.edit(root, A, "### 1.2 Second" + a["Alpha 1.2"], "### 1.2 Second" + a["Alpha 1.1"])
        self.edit(root, A, a["Alpha 1.2"] + "X", a["Alpha 1.2"])
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 1 and output == (f'{A}:5: tags {t["Alpha 1.2"]} and {t["Alpha 1.1"]} are swapped: at {base} '
                                        f'{t["Alpha 1.2"]} was on "Alpha §1.2 Second" ({A}:9) and {t["Alpha 1.1"]} on '
                                        f'"Alpha §1.1 First" ({A}:5); put each anchor back on its section\n'), output
        self.git(root, "checkout", "-q", "--", ".")
        # its old title ambiguous (or gone, or under another tag): a note; another roadmap's title is no matter
        self.edit(root, A, "### 1.2 Second" + a["Alpha 1.2"], "### 1.2 Second")
        self.edit(root, A, "### 2.1 Third" + a["Alpha 2.1"], "### 2.1 Third" + a["Alpha 1.2"] + "\n\n### 2.2 Second")
        self.edit(root, B, "### 1.2 Its own", "### 1.2 Second")
        (root / st.RETIRED).write_text(t["Alpha 2.1"] + "\n", encoding="utf-8")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 0 and f'to confirm:\ntag {t["Alpha 1.2"]}: was "Alpha §1.2 Second", is "Alpha §2.1 Third"\n' \
            in output, output

    def test_base_rotated_and_shifted_tags(self) -> None:
        # three tags rotated among three sections: each has left its section, for a tag that left its own
        readmes = {A: ALPHA.replace("## Layer 2: more", "### 1.3 Third and a half\n\n## Layer 2: more"), B: BETA}
        readmes.update(st.Tags(readmes).assign([A, B])[0])
        t = tags_of(readmes)
        root, base = self.repo("rotated", readmes)
        a = {k: f'<a id="{v}"></a>' for k, v in t.items()}
        text = (root / A).read_text(encoding="utf-8")
        for one, two in (("1.1", "1.2"), ("1.2", "1.3"), ("1.3", "1.1")):
            text = text.replace(a[f"Alpha {one}"], f"<{two}>")
        for n in ("1.1", "1.2", "1.3"):
            text = text.replace(f"<{n}>", a[f"Alpha {n}"])
        (root / A).write_text(text, encoding="utf-8")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 1 and output.count("has left its section") == 3 and output.count("\n") == 3, output
        assert f'tag {t["Alpha 1.1"]} has left its section: at {base} it was on "Alpha §1.1 First"' in output, output
        assert "which has left its own section too" in output, output
        # a section inserted in front of a numbered run, the run renumbered and the anchors left on their
        # numbers, then `assign` for the section left untagged: every tag of the run but the last has moved
        self.git(root, "checkout", "-q", "--", ".")
        text = (root / A).read_text(encoding="utf-8")
        for n, title in (("1.3", "Third and a half"), ("1.2", "Second"), ("1.1", "First")):
            text = text.replace(f"### {n} {title}{a[f'Alpha {n}']}",
                                f"### {n} {'Inserted' if n == '1.1' else ('First', 'Second')[int(n[-1]) - 2]}"
                                f"{a[f'Alpha {n}']}")
        text = text.replace("## Layer 2: more", "### 1.4 Third and a half\n\n## Layer 2: more")
        (root / A).write_text(text, encoding="utf-8")
        assert self.run_script(root, "assign", A) == (0, "tagged 1 units in 1 files\n")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 1 and output.count("has left its section") == 2, output
        assert f'tag {t["Alpha 1.3"]}: was "Alpha §1.3 Third and a half", is "Alpha §1.3 Second"' in output, output

    def test_base_a_split_section(self) -> None:
        # the main part keeps the tag under a new title, the other part keeps the old title: a problem whose
        # message gives both ways out, until `assign` tags the other part; then a note
        readmes, t = tagged_tree()
        root, base = self.repo("split", readmes)
        a = f'<a id="{t["Alpha 1.2"]}"></a>'
        self.edit(root, A, "### 1.2 Second" + a, "### 1.2 The main statement" + a + "\n\n### 1.3 Second")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 1 and "run assign for the other part" in output, output
        assert self.run_script(root, "assign", A) == (0, "tagged 1 units in 1 files\n")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 0 and f'tag {t["Alpha 1.2"]}: was "Alpha §1.2 Second", is "Alpha §1.2 The main statement"' \
            in output, output

    def test_base_moved_readmes_and_sections(self) -> None:
        # a roadmap's folder renamed with its README as it was: one line, no note for its units; a section
        # moved to another roadmap with its tag: a note
        readmes, t = tagged_tree()
        root, base = self.repo("renamed", readmes)
        shutil.move(root / "TauCetiRoadmap/Alpha", root / "TauCetiRoadmap/Alef")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 0 and output == ("to confirm:\nREADME moved: TauCetiRoadmap/Alpha/README.md -> "
                                        "TauCetiRoadmap/Alef/README.md\nSection tags valid: 9 units, 8 tagged; 3 "
                                        "files; 1 notes to confirm.\n"), output
        shutil.move(root / "TauCetiRoadmap/Alef", root / "TauCetiRoadmap/Alpha")
        section = f'### 1.2 Second<a id="{t["Alpha 1.2"]}"></a>\n\n*Needs:* 1.1.\n\n'
        self.edit(root, A, section, "")
        self.edit(root, B, "### 1.2 Its own", section.replace("1.2 Second", "1.3 Second") + "### 1.2 Its own")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 0 and f'tag {t["Alpha 1.2"]}: was "Alpha §1.2 Second", is "Beta §1.3 Second"' in output, output

    def test_base_a_title_shared_at_the_base_or_now_tagged_otherwise_is_a_note(self) -> None:
        # the section a tag left is told only by a title that was unique at the base and stands untagged now
        readmes = {A: ALPHA.replace("### 2.1 Third", "### 2.2 Second\n\n### 2.1 Third"), B: BETA, D: DONE}
        readmes.update(st.Tags(readmes).assign([A, B])[0])
        t = tags_of(readmes)
        root, base = self.repo("shared", readmes)
        a = {k: f'<a id="{v}"></a>' for k, v in t.items()}
        # two sections were titled Second at the base: §1.2's tag on a new section, §2.2 deleted, is a note
        self.edit(root, A, "### 2.2 Second" + a["Alpha 2.2"] + "\n\n", "")
        self.edit(root, A, "### 1.2 Second" + a["Alpha 1.2"], "### 1.2 Second\n\n### 1.3 Fourth" + a["Alpha 1.2"])
        (root / st.RETIRED).write_text(t["Alpha 2.2"] + "\n", encoding="utf-8")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 0 and f'tag {t["Alpha 1.2"]}: was "Alpha §1.2 Second", is "Alpha §1.3 Fourth"' in output, output
        # a unique title, but the section under it now carries a tag of its own: a note
        readmes, t = tagged_tree()
        root, base = self.repo("tagged otherwise", readmes)
        a = {k: f'<a id="{v}"></a>' for k, v in t.items()}
        self.edit(root, A, "### 1.2 Second" + a["Alpha 1.2"], "### 1.2 Second\n\n### 1.3 Fourth" + a["Alpha 1.2"])
        assert self.run_script(root, "assign", A) == (0, "tagged 1 units in 1 files\n")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 0 and f'tag {t["Alpha 1.2"]}: was "Alpha §1.2 Second", is "Alpha §1.3 Fourth"' in output, output

    def test_base_a_retitle_is_a_note(self) -> None:
        # a section retitled under its tag, renumbered too, while other sections keep theirs: notes, no failure
        readmes, t = tagged_tree()
        root, base = self.repo("retitled", readmes)
        self.edit(root, A, "### 1.2 Second", "### 1.4 Entirely rewritten")
        self.edit(root, A, "### 2.1 Third", "### 2.1 The second third")
        self.edit(root, A, "Text of the first section.", "Text of the first section, rewritten.")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 0 and output == (f'to confirm:\ntag {t["Alpha 1.2"]}: was "Alpha §1.2 Second", is "Alpha §1.4 '
                                        f'Entirely rewritten"\ntag {t["Alpha 2.1"]}: was "Alpha §2.1 Third", is "Alpha '
                                        '§2.1 The second third"\nSection tags valid: 9 units, 8 tagged; 3 files; 2 '
                                        "notes to confirm.\n"), output

    def test_base_untitled_and_same_titled_units(self) -> None:
        # an untitled unit is the same section under its id: its tag under another id is a note; two sections
        # of one title cannot be told apart, so a swap between them passes
        readmes = {A: ALPHA + "\n### 2.6\n\n### 3.1 Examples\n\n### 3.2 Examples\n", B: BETA, D: DONE}
        readmes.update(st.Tags(readmes).assign([A, B])[0])
        t = tags_of(readmes)
        root, base = self.repo("untitled", readmes)
        a = {k: f'<a id="{v}"></a>' for k, v in t.items()}
        self.edit(root, A, "### 3.1 Examples" + a["Alpha 3.1"], "### 3.1 Examples" + a["Alpha 3.2"] + "X")
        self.edit(root, A, "### 3.2 Examples" + a["Alpha 3.2"], "### 3.2 Examples" + a["Alpha 3.1"])
        self.edit(root, A, a["Alpha 3.2"] + "X", a["Alpha 3.2"])
        assert self.run_script(root, "check", "--base", base) == (0, "Section tags valid: 12 units, 11 tagged; 3 "
                                                                     "files.\n")
        self.git(root, "checkout", "-q", "--", ".")
        self.edit(root, A, "### 2.6" + a["Alpha 2.6"], "### 2.6")
        self.edit(root, A, "### 2.1 Third" + a["Alpha 2.1"], "### 2.1 Third" + a["Alpha 2.6"])
        (root / st.RETIRED).write_text(t["Alpha 2.1"] + "\n", encoding="utf-8")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 0 and f'tag {t["Alpha 2.6"]}: was "Alpha §2.6", is "Alpha §2.1 Third"' in output, output

    def test_base_only_what_is_new_fails(self) -> None:
        readmes, t = tagged_tree()
        dup = f'<a id="{t["Alpha 1.1"]}"></a>'
        readmes[B] = readmes[B].replace(f'<a id="{t["Beta 1.2"]}"></a>', dup)
        readmes[A] = readmes[A].replace("Text of the first section.", 'Text.<a id="9zzzzz"></a>')
        root, base = self.repo("new", readmes, t["Beta 1.2"] + "\n")
        # problems the base already has do not fail, whatever else changes
        self.edit(root, A, "# Roadmap: alpha", "# Roadmap: alpha\n\nAn added line moves every line below.")
        self.edit(root, B, "# Roadmap: beta", "# Roadmap: beta\n\nAdded.")
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 0 and output == (f"already at {base}:\n{A}:7: tag {t['Alpha 1.1']} is carried by 2 units: here "
                                        f"and {B}:9\n{A}:9: anchor 9zzzzz is on a line that defines no section or "
                                        "layer\nSection tags valid: 9 units, 8 tagged; 3 files; 2 problems already at "
                                        f"{base}.\n"), output
        code, output = self.run_script(root, "check", "--base", base, "--all-problems")
        assert code == 1 and output.count("\n") == 2 and "already" not in output, output
        # one the change adds fails: a second copy of the stray anchor, a duplicate that moves to another unit
        self.edit(root, A, "*Needs:* 1.1.", '*Needs:* 1.1.\n\nText.<a id="9zzzzz"></a>')
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 1 and output.startswith(f"{A}:15: anchor 9zzzzz is on a line that defines no section") \
            and f"already at {base}:\n{A}:7:" in output, output
        self.git(root, "checkout", "-q", "--", ".")
        self.edit(root, B, "### 1.2 Its own" + dup, "### 1.2 Its own")
        self.edit(root, B, "### 1.1 Uses alpha", "### 1.1 Uses alpha" + dup)
        code, output = self.run_script(root, "check", "--base", base)
        assert code == 1 and output.startswith(f"{A}:5: tag {t['Alpha 1.1']} is carried by 2 units: here and {B}:3"), \
            output

    def test_base_a_duplicate_whose_sections_change_places(self) -> None:
        # a README committed with one tag on two sections: the duplicate is already at the base, and stays
        # so when the two sections, each with its id, heading and anchor, change places
        path = "TauCetiRoadmap/Dup/README.md"
        alpha, beta = '### 1.1 Alpha<a id="2bbbbb"></a>\n', '### 1.2 Beta<a id="2bbbbb"></a>\n'
        root, base = self.repo("dup", {path: alpha + "\n" + beta})
        for text in (alpha + "\n" + beta, beta + "\n" + alpha):
            (root / path).write_text(text, encoding="utf-8")
            code, output = self.run_script(root, "check", "--base", base)
            assert code == 0 and output == (f"already at {base}:\n{path}:1: tag 2bbbbb is carried by 2 units: here and "
                                            f"{path}:3\nSection tags valid: 2 units, 2 tagged; 1 files; 1 problems "
                                            f"already at {base}.\n"), output

    def test_the_lines_github_shows_as_written_on_the_command_line(self) -> None:
        # assign skips a label that leaves a list item into code, a label in a fence of a list item, a
        # heading in an HTML comment, labels whose closing ** GitHub reads in a code span, an attribute, an
        # autolink; it tags a nested list label after a lazy line; check reports each anchor put by hand
        # where assign does not put one
        cases = {
            "Leaves": ("## Layer 1: Examples\n\n- Intro\n<img src=\"example.png\">\n- Text in the HTML block\n\n"
                       "    - **1.1 Target.**\n", 7, "**1.1 Target.**", "indented code block"),
            "Fenced": (f"## Layer 1: Examples\n\n- An item\n\n    {FENCE}text\n    - **1.1 Example.**\n    {FENCE}\n",
                       6, "**1.1 Example.**", "fenced code block"),
            "Comment": ("## Layer 1: Examples\n\n<!--\n### 1.1 Hidden\n-->\n", 4, "### 1.1 Hidden", "HTML block"),
            "Escaped": ("## Layer 1: Examples\n\n**1.1 The \\` character and `a**b` notation.**\n", 3,
                        "`a**", "code span"),
            "Attribute": ('## Layer 1: Examples\n\n**1.1 <span title="**">X</span>**\n', 3, 'title="**',
                          "an HTML tag"),
            "Autolink": ("## Layer 1: Examples\n\n**1.1 <https://example.com/**>**\n", 3, "/**", "an autolink"),
        }
        lazy = "TauCetiRoadmap/Lazy/README.md"
        readmes = {f"TauCetiRoadmap/{name}/README.md": text for name, (text, *_rest) in cases.items()}
        readmes[lazy] = "## Layer 1: Examples\n\n   - Foo\n    > Foo\n     - **1.1 Target.**\n"
        root = self.tmp / "github"
        self.tree(root, readmes)
        code, output = self.run_script(root, "assign", "--all")
        skipped = sorted(line.split(": ", 2)[1] for line in output.splitlines() if line.startswith("not tagged: "))
        assert code == 0 and output.endswith("tagged 8 units in 7 files\n"), output
        assert skipped == sorted(f"TauCetiRoadmap/{name}/README.md:{case[1]}" for name, case in cases.items()), output
        assert '**1.1 Target.**<a id="' in (root / lazy).read_text(encoding="utf-8")
        assert self.run_script(root, "check")[0] == 0
        for k, (name, (_text, _line, where, _what)) in enumerate(cases.items()):
            self.edit(root, f"TauCetiRoadmap/{name}/README.md", where, where + f'<a id="9zzzz{"bcdfgh"[k]}"></a>')
        code, output = self.run_script(root, "check")
        lines = output.splitlines()
        assert code == 1 and len(lines) == len(cases), output
        for name, (_text, line, _where, what) in cases.items():
            assert any(x.startswith(f"TauCetiRoadmap/{name}/README.md:{line}: anchor ") and what in x for x in lines), \
                (name, output)

    def test_links_and_definitions_on_the_command_line(self) -> None:
        # assign skips a label whose closing ** lies in the description of a reference image or of an inline
        # image whose destination nests parentheses, a label in a definition's title, and a label that a
        # definition alone in a list item leaves in indented code; check reports the anchors put there by hand
        cases = {
            "A": ("## Layer 1: Test\n\n**1.1 ![a**b][fig] Title.**\n\n[fig]: picture.png\n", 3, "![a**",
                  "an image's description"),
            "InlineImage": ("## Layer 1: Test\n\n**1.1 ![a**b](image(foo(bar)).png) Title.**\n", 3, "![a**",
                            "an image's description"),
            "MultilineTitle": ('## Layer 1: Examples\n\n[ref]: /url "A title\n    - **1.1 Example.**\n"\n\n'
                               "[link][ref]\n", 4, "**1.1 Example.**", "a link reference definition"),
            "NestedParens": ("## Layer 1: Examples\n\n- [r]: /u(a(b))\n\n\n    - **1.1 Target.**\n", 6,
                             "**1.1 Target.**", "an indented code block"),
        }
        root = self.tmp / "links"
        self.tree(root, {f"TauCetiRoadmap/{name}/README.md": text for name, (text, *_rest) in cases.items()})
        code, output = self.run_script(root, "assign", "--all")
        skipped = sorted(line.split(": ", 2)[1:] for line in output.splitlines() if line.startswith("not tagged: "))
        assert code == 0 and output.endswith("tagged 4 units in 4 files\n"), output
        assert [where for where, _reason in skipped] == sorted(f"TauCetiRoadmap/{name}/README.md:{case[1]}"
                                                                for name, case in cases.items()), output
        assert all(case[3] in reason for (_where, reason), case in zip(skipped, cases.values())), output
        assert self.run_script(root, "check")[0] == 0
        for k, (name, (_text, _line, where, _what)) in enumerate(cases.items()):
            self.edit(root, f"TauCetiRoadmap/{name}/README.md", where, where + f'<a id="9zzzz{"bcdf"[k]}"></a>')
        code, output = self.run_script(root, "check")
        lines = output.splitlines()
        assert code == 1 and len(lines) == len(cases), output
        for name, (_text, line, _where, what) in cases.items():
            assert any(x.startswith(f"TauCetiRoadmap/{name}/README.md:{line}: anchor ") and what in x for x in lines), \
                (name, output)

    def test_references_and_kept_titles_on_the_command_line(self) -> None:
        # assign skips a label after a reference inside an inline link that GitHub may resolve otherwise (its
        # text matches only when a letter outside ASCII is folded; it is over 1000 bytes; the README's references
        # may expand past what GitHub allows), and a label in a title that a definition keeps; check reports the
        # anchors put there by hand
        head = "## Layer 1: Examples\n\n"
        cases = {
            "Folded": (head + "**1.1 [a [Ა] b](u 'x**y') c**\n\n[ა]: /p\n", 3, "u 'x**", st.UNSURE),
            "Long": (head + "**1.1 [a [r" + " " * 1001 + "s] b](u 'x**y') c**\n\n[r s]: /p\n", 3, "u 'x**",
                     "a link's destination"),
            "Expanded": (head + "[r] " * 60 + '\n\n**1.1 [a [r] b](u "x**y") c**\n\n[r]: /' + "u" * 2000 + "\n", 5,
                         'u "x**', st.UNSURE),
            "KeptTitle": (head + '[x]: /u\n"A title\n    - **1.1 First.**\n\n[x]\n', 5, "**1.1 First.**", st.DEFINES),
        }
        root = self.tmp / "references"
        self.tree(root, {f"TauCetiRoadmap/{name}/README.md": text for name, (text, *_rest) in cases.items()})
        code, output = self.run_script(root, "assign", "--all")
        assert code == 0 and output.endswith("tagged 4 units in 4 files\n"), output
        for name, (_text, line, _where, what) in cases.items():
            assert any(x.startswith(f"not tagged: TauCetiRoadmap/{name}/README.md:{line}: ") and x.endswith(what)
                       for x in output.splitlines()), (name, output)
        assert self.run_script(root, "check")[0] == 0
        for k, (name, (_text, _line, where, _what)) in enumerate(cases.items()):
            self.edit(root, f"TauCetiRoadmap/{name}/README.md", where, where + f'<a id="9zzzz{"bcdf"[k]}"></a>')
        code, output = self.run_script(root, "check")
        lines = output.splitlines()
        assert code == 1 and len(lines) == len(cases), output
        for name, (_text, line, _where, what) in cases.items():
            assert any(x.startswith(f"TauCetiRoadmap/{name}/README.md:{line}: anchor ") and x.endswith(what)
                       for x in lines), (name, output)

    def test_footnotes_bytes_classes_and_addresses_on_the_command_line(self) -> None:
        # assign skips a label after a reference that a kept title or a table's cells push past the expansion
        # limit, a label after `[^`, every unit of a README that opens with a byte order mark, a heading that
        # is none for GitHub, a label where a character's class may change the emphasis, a label after a bare
        # web address, and in a CRLF file a label in a link whose 1000-byte text holds a line break; check
        # reports the anchors put there by hand
        head = "## Layer 1: Examples\n\n"
        cases = {
            "Kept": (head + '[r]\n\n**1.1 [a [r] b](u "x**y") c**\n\n[r]: /u\n"' + "T" * 50000 + '" x\n', 5,
                     'u "x**', st.UNSURE),
            "Cells": (head + "| h |\n|---|\n" + "| [a\\|b] |\n" * 60 + '\n**1.1 [x [a|b] y](u "x**y") c**\n\n[a|b]: /'
                      + "u" * 2000 + "\n", 66, 'u "x**', st.UNSURE),
            "Caret": (head + "**1.1 [^a**b] c**\n", 3, "[^a**", st.CARET),
            "Mark": ("\ufeff```\n## Layer 1: Examples\n```\n", 2, "## Layer 1: Examples", st.REWRITTEN),
            "Heading": (head + "text `open\n###\xa01.1 X\nclose` more\n", 4, "###\xa01.1 X", st.NOT_A_HEADING),
            "Classes": (head + "**1.1 Label.**\u2e52rest\n", 3, "**1.1 Label.**", st.CLASSES),
            "Address": (head + "**1.1 a\xa0www.b.org/*c.** d\n", 3, "/*c.**", st.WEB),
            "Lines": ((head + "- see [r" + " " * 987 + "\n      - **1.2 s**] c\n\n[r - **1.2 s**]: /p\n").replace(
                "\n", "\r\n"), 4, "- **1.2 s**", "the text of a link"),
        }
        root = self.tmp / "otherwise"
        self.tree(root, {f"TauCetiRoadmap/{name}/README.md": text for name, (text, *_rest) in cases.items()})
        code, output = self.run_script(root, "assign", "--all")
        assert code == 0 and output.endswith("tagged 7 units in 7 files\n"), output
        for name, (_text, line, _where, what) in cases.items():
            assert any(x.startswith(f"not tagged: TauCetiRoadmap/{name}/README.md:{line}: ") and x.endswith(what)
                       for x in output.splitlines()), (name, output)
        assert self.run_script(root, "check")[0] == 0
        for k, (name, (_text, _line, where, _what)) in enumerate(cases.items()):
            path = root / f"TauCetiRoadmap/{name}/README.md"            # as bytes: the CRLF line breaks stay
            text = path.read_bytes().decode("utf-8")
            assert where in text, (name, where)
            path.write_bytes(text.replace(where, where + f'<a id="9zzzz{"bcdfghjk"[k]}"></a>', 1).encode("utf-8"))
        code, output = self.run_script(root, "check")
        lines = output.splitlines()
        assert code == 1 and len(lines) == len(cases), output
        for name, (_text, line, _where, what) in cases.items():
            assert any(x.startswith(f"TauCetiRoadmap/{name}/README.md:{line}: anchor ") and x.endswith(what)
                       for x in lines), (name, output)

    def test_escaped_carets_lazy_tabs_control_characters_and_growing_readmes_on_the_command_line(self) -> None:
        # assign skips a label after `[\^`, and every unit of a CRLF README with a lazy line that has a tab before
        # its text, of a README with a vertical tab, or of a README whose anchors would raise the expansion limit
        # that its references may pass; check reports the anchors put there by hand
        head = "## Layer 1: Examples\n\n"
        cases = {
            "Escaped": (head + "**1.1 [\\^a**b] c**\n", 3, "[\\^a**", st.CARET),
            "Tab": ((head + "- outer\n  1. **1.1 [a**b [r" + " " * 996 + "\n\ts] c](u)\n\n[r s]: /p\n").replace(
                "\n", "\r\n"), 4, "**1.1 [a**", st.TABBED),
            "Grows": (head + ("x" * 99 + "\n") * 980 + "\n" + "[r] " * 50 + "\n\n[r]: /" + "u" * 2000 + "\n", 1,
                      "Examples", st.GROWS),
            "Control": (head + "**1.1 a | b**c d**\n\x0b-|-\n", 3, "**1.1 a | b**", st.CONTROL),
        }
        root = self.tmp / "bytes"
        self.tree(root, {f"TauCetiRoadmap/{name}/README.md": text for name, (text, *_rest) in cases.items()})
        code, output = self.run_script(root, "assign", "--all")
        assert code == 0 and output.endswith("tagged 1 units in 1 files\n"), output
        for name, (_text, line, _where, what) in cases.items():
            assert any(x.startswith(f"not tagged: TauCetiRoadmap/{name}/README.md:{line}: ") and x.endswith(what)
                       for x in output.splitlines()), (name, output)
        assert self.run_script(root, "check")[0] == 0
        for k, (name, (_text, _line, where, _what)) in enumerate(cases.items()):
            path = root / f"TauCetiRoadmap/{name}/README.md"            # as bytes: the CRLF line breaks stay
            text = path.read_bytes().decode("utf-8")
            assert where in text, (name, where)
            path.write_bytes(text.replace(where, where + f'<a id="9zzzz{"bcdf"[k]}"></a>', 1).encode("utf-8"))
        code, output = self.run_script(root, "check")
        lines = output.splitlines()
        assert code == 1 and len(lines) == len(cases), output
        for name, (_text, line, _where, what) in cases.items():
            assert any(x.startswith(f"TauCetiRoadmap/{name}/README.md:{line}: anchor ") and x.endswith(what)
                       for x in lines), (name, output)

    def test_two_branches_that_add_roadmaps_merge_cleanly(self) -> None:
        # two branches cut from one tree each add a roadmap and tag the tree; whichever lands first, the
        # merge of the other passes `check --base` against the main it lands on
        root, base = self.repo("branches", {A: ALPHA, B: BETA, D: DONE})
        for branch, name in (("one", "Gamma"), ("two", "Delta")):
            self.git(root, "checkout", "-q", "-b", branch, base)
            path = f"TauCetiRoadmap/{name}/README.md"
            (root / path).parent.mkdir(parents=True)
            (root / path).write_text(f"# Roadmap: {name}\n\n### 1.1 First\n\n### 1.2 Second\n", encoding="utf-8")
            assert self.run_script(root, "assign", "--all")[0] == 0
            self.commit(root, f"add {name}")
        self.git(root, "checkout", "-q", "main")
        for branch in ("one", "two"):
            before = self.git(root, "rev-parse", "HEAD")
            self.git(root, "merge", "-q", "--no-ff", "-m", f"merge {branch}", branch)
            code, output = self.run_script(root, "check", "--base", before)
            assert code == 0, (branch, output)
        alpha = (root / A).read_text(encoding="utf-8")
        assert alpha.count('<a id="') == 6, alpha        # both branches tagged Alpha the same way
        assert self.run_script(root, "check")[0] == 0

    def test_the_generator_reads_a_tagged_tree_as_its_untagged_twin(self) -> None:
        # the umbrella of Fam needs Alpha's units through a *Needs:* line, and sets Fam's comparison layer
        # outside the goal by its title, which an anchor glued to the heading would change: tagged, the tree
        # gives the same umbrella files and the same `--stats` as untagged
        fam = ("# Roadmap: fam\n\n## Layer 1: goal\n\n### 1.1 Goal\n\n*Needs:* Alpha §1.2 and Alpha §2.1.1.\n\n"
               "## Layer 2: Comparison\n\n### 2.1 Compared\n\nText.\n")
        readmes = {A: ALPHA, B: BETA, D: DONE, "TauCetiRoadmap/Fam/README.md": fam}
        readmes.update(st.Tags(readmes).assign([p for p in readmes if p.startswith("TauCetiRoadmap/")])[0])
        assert all(t.count('<a id="') for p, t in readmes.items() if p.startswith("TauCetiRoadmap/"))
        twins = {"tagged": readmes, "untagged": {path: gen.strip_tags(text) for path, text in readmes.items()}}
        umbrella = 'description = "Fam"\nroot = "Fam"\nexclude_layers = ["Comparison"]\n'
        out = {}
        for name, tree in twins.items():
            root = self.tmp / name
            self.tree(root, tree)
            (root / "umbrellas").mkdir()
            (root / "umbrellas" / "Fam.toml").write_text(umbrella, encoding="utf-8")
            path = root / "umbrellas" / "Fam.toml"
            goal = gen.Goal(gen.Tree(root), path, gen.load_config(path))
            out[name] = ([text for _path, text in goal.files()],
                         self.run_script(root, "--stats", script="gen_umbrella.py"))
        assert out["tagged"] == out["untagged"], out
        targets = out["tagged"][0][1]
        assert "`Alpha.2.1.1`" in targets and "`Alpha.1.1`" in targets and "`Fam.2.1`" not in targets, targets


if __name__ == "__main__":
    unittest.main()
