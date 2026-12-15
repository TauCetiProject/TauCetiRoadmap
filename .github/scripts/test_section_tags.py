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
        # GitHub passes over when it reads the characters around a run); and labels that are fine: the
        # closing ** after a symbol (GitHub counts no symbol as punctuation), after a web address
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
        assert tagged == [1, 17, 19] and sorted(skipped) == [3, 5, 7, 9, 11, 13, 15], (tagged, skipped)
        assert skipped[3] == "the closing ** of the label lies inside the text of a link", skipped
        assert skipped[5] == "the closing ** of the label lies inside a link's destination", skipped
        assert skipped[7] == "the closing ** of the label lies inside an image's description", skipped
        assert skipped[9] == "the closing ** of the label lies inside a web address", skipped
        assert skipped[11] == st.ALONE and skipped[13] == skipped[15] == st.PAIRING, skipped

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
