#!/usr/bin/env python3
"""Generate the umbrellas in `umbrellas/` and their target lists from the roadmaps' READMEs.

An umbrella `umbrellas/NAME.toml` names the roadmap areas (top-level directories of
`TauCetiRoadmap/`) that one goal needs; the library worker reads it for
`--roadmap-only NAME`. Its target list `umbrellas/NAME-targets.md` breaks the goal into
items, one per section or layer of a roadmap, each naming the items it needs; the worker
reads it for `--roadmap-targets`. The worker's documentation defines both formats. With
`--roadmap-only NAME` alone the worker draws from the members, and the root's area has no
`sections`, so all of it is in scope; new authoring keeps to the items only with the target list,
`tauceti work --roadmap-targets umbrellas/NAME-targets.md`, with `--roadmap-only NAME` or
without it, and only the list keeps new authoring out of the units of the layers that
`exclude_layers` names that the goal does not need. Finishing the list establishes the goal; it
need not complete every roadmap of the members: a unit of a member that the goal does not need is
no item of it.

Every `umbrellas/*.toml` with a top-level key `root` is generated. `root` names a
directory of `TauCetiRoadmap/`; the goal is what the roadmaps under it state, and
everything that this needs, read from the READMEs:

- A unit is a section or a layer that a README defines: a heading or a bold label that
  starts with its id (`### 2.1 ...`, `## Layer 3: ...`, `- **B1.2** ...`), or a line a
  citation resolves to (an id in a heading's parenthesis, a paragraph labelled by the id,
  item n of the numbered list under the id `P` for `P.n`).
- The text of a unit runs from its definition to the next heading of the same or a higher
  level; a bold label's text ends at the next heading or at the next bold label of the
  same or a higher level (fewer dots in its id).
- A dependency comes only from a statement of dependency. A section needs what the `*Needs:*` and
  `*Prerequisites:*` lines in its text name (a line runs to the end of its paragraph): bare ids
  and `Layer k` are its own roadmap's, as are links to its headings whose text starts with the id
  (`[§1.1](#11-title)`, `[4.5 Title](#45-title)`), which may be an end of a range
  (`[§1.1](#11-title)–[§1.3](#13-title)`), and citations (`Name §1.2`, `Name §§1.1–1.3 and 2.4`,
  `Name Layers 3 and 5`, `Name §3.1 or §3.2`, `Name A5.3`, ...) another roadmap's. A parenthesis
  that holds only ids is read as the list it holds (`(Layers 3 or 5)`); one after another
  roadmap's id locates or details it (`Name A7.RegularL2 (§7.3)`) and is not read. An id followed
  by `of Name` is that roadmap's alone (`§3.4 of Other`, `Name §2.1 or §3.4 of Other`), Name a
  roadmap's name (`of_name`), not any capitalised word: `§2.1 of Fermat's last theorem` is the
  citing roadmap's own §2.1, `Name §2.1 of Fermat's last theorem` Name's. A layer id may be
  lettered (`Layer A`, `Layer PD`, `Layer ALS.F`) wherever it may be numeric, at any place of a
  list or a range (`Name Layers B and 8`, `Name Layers A–C`); a range with a lettered end is the
  layer headings of one level from one end to the other, in README order, and no unit carries a
  lettered id, so a reference to one needs nothing, unless the layer is outside the goal
  (`exclude_layers`, below). `Mathlib ...` and `Tau Ceti ...` name nothing,
  and stop the reading of local ids only to the next `;`, sentence, list item, table row or cell,
  or blank line (an ordinary sentence opener such as `The` or `For` is not taken for a name). A
  reference counts unless a cue governs it: a negation right before it (`no Layer 6 input`,
  `without using §0.16`) or a negated predicate right after it (`Layer 0 is not needed`), or a cue
  naming it a consumer (`§4.5 consumes it`, `used by §§4.4 and 4.5`). A cue acts on the reference
  it governs, never on the rest of the sentence (`ASIDE_CUES`); a list (references joined by `,`,
  `and`, `or`) is governed whole, and so is a range, its ends and the ids between them
  (`no Layers 3–6 input`, `§§2.1–2.4 consume it`, `used by Name Layers A–C`). A section without
  such a line needs what the `Dependencies` subsection of its layer names, its own roadmap's ids
  and citations, in the clauses about it: a clause that names sections of the layer by `§`,
  `Section` or a link is about those (`§§2.1–2.3 use Layers 0–1`), though not by a link that is an
  item of a list of inputs (`layer_sections`); one that names none is about those of the clause
  before it in its sentence, or else about every section of the layer; a clause that names the
  layer's sections in more than one list (`§2.4 uses §2.1`) holds them. A held item is written
  `[~]` with a `held:` clause, unless the file records it `[x]` or `[~]`. The rest of the text
  (statements, routes, checks, examples, remarks) needs nothing.
- A layer that has sections is not an item: no pull request completes it as such, it is
  done when its sections are. A need of it is a need of each of its sections (and of the
  sections of the layers nested in it); a unit's need of the layer it is in creates
  nothing. A layer without sections is an item, the unit of work: it needs what the
  `*Needs:*` and `*Prerequisites:*` lines in its text name (under unnumbered subheadings
  too) and what its own `Dependencies` subsection cites or names of its own roadmap.
- A roadmap's name in code font or with the package prefix (`` `Name` ``,
  `` `TauCetiRoadmap.Name` ``, `TauCetiRoadmap.Name`) is read as the plain name.
- A roadmap named in words right before a sign (`§`, `Section`, `Layer`) is read as its name:
  the longest run of words that, without the spaces, hyphens and line break between them and
  with case ignored, is the name (`L-functions Layer 3` is `LFunctions Layer 3`, `Zeros of
  L-functions §2.1` is `ZerosOfLFunctions §2.1`); the README's own roadmap so named gives its
  own ids.
- The goal is every item of the root's roadmaps, with everything they need,
  transitively. The members of the umbrella are the areas that contain a unit the goal
  needs; its items are those units. Roadmaps under `Completed/` are known to the reader,
  so that their citations are read as citations, but they are never members or items,
  and a citation of one needs nothing.
- An optional key `exclude_layers`, a list of layer titles, sets layers of the root's roadmaps
  outside the goal: a layer under the root whose heading's title, what follows `Layer k` (`k` may
  be lettered, `Layer A`, `Layer PD`) and the colon, full stop or dash after it, up to the end of
  the heading (its final punctuation kept; a closing run of `#` is one after a space, as in
  CommonMark, so `C#` keeps its `#`), equals one of the strings (case counts) is no part of the
  goal, nor is any unit in its text, unless the goal needs it, and what they need is not
  followed, so that a unit of another roadmap that only they need is not in the goal either. A
  unit of the goal that needs a unit of such a layer, by its id or by the layer, brings that unit
  into the goal, where it is a unit like any other: an item, whose own needs are followed, to
  units of such layers too; `--stats` lists each such need. A need of such a layer is a need of
  each of its sections, as of any layer; such a numeric layer without sections is itself an item
  of the goal, which needs what its own lines name. A lettered layer is read so only when it is
  outside the goal: a need of one (`Layer A`, `Name Layers B and 8`) is a need of each unit in its
  text, as of a layer that has sections (a bold label's text runs to the next label of a layer);
  when its text holds none, no unit carries its id, and the need is listed as followed and brings
  nothing in. A cue sets such a reference aside as it does any reference, and then nothing
  joins. Only a statement of dependency creates a need, so such a layer, or a section of
  one, named elsewhere in the text (a paragraph that relates a result to the standard theory)
  brings nothing in. Nothing written in the text of such a layer creates a need of a unit of the
  goal outside it: a section without a `*Needs:*` line does not take the citations of a
  `Dependencies` subsection of an excluded layer nested in its own. A unit of such a layer that
  the goal needs is read as a unit of the goal in the same place is: its `*Needs:*` lines or,
  without one, the citations of the `Dependencies` subsections of its layer, the nearest layer
  that is a unit (a lettered layer is none, so a section of one takes those of the numeric layer
  around it, or nothing); a `*Needs:*` line right under the heading of such a layer that has
  sections is no unit's, as under a layer of the goal (no unit of the goal reads it, and the net
  below does not look at it). A need of a layer of the goal does not
  reach into the layers nested in it that are outside the goal, whichever of their units the
  goal needs: a layer of the goal whose units all lie in such layers is a layer without
  sections, an item, which needs what the lines of its text outside those layers name. The units
  of an excluded layer that the goal does not need are no items of the target list, but they
  stay in the root's area of the umbrella file, which has no `sections`: only
  `--roadmap-targets` keeps the worker out of them. A title that matches no layer heading
  excludes nothing and is no error; `--stats` names it.
- A need of a unit of an excluded layer that the reader does not read would be missing from the
  goal. A net (`Goal.find_unread`), which does not rely on the reader understanding the sentence,
  is there for it: in every statement of dependency of a roadmap of a member area, wherever it
  stands (a `*Needs:*` or `*Prerequisites:*` paragraph, a list after its label included, a
  subsection whose heading starts with `Dependencies`), an id that names a unit of an excluded
  layer (after `Layer`, `§` or `Section`, in the list or range after it, the inside of a range
  included, or alone with a dot or a letter) must be one the reader read there: as a need
  (followed when the unit reading it is in the goal), or set aside by a cue, at that very place.
  One that is not read is an error, which the check, `--fix` and `--stats` report, in a statement
  outside every excluded layer, and only there. Inside an excluded layer the net looks only at what
  a unit of the goal reads there: the lines, headings aside, of the statements it reads that lie in
  the excluded layers that hold it, wherever the statement starts. What it finds there is a
  warning: `--stats` lists it, the check and `--fix` print one line, and nothing fails. The
  comparison layers were written before anything of the goal could need them, and the periodic
  job on the main branch must not fail because one of their sections becomes needed; a warning
  may be imprecise (it does not know what the reader ignores, such as a unit's need of the layer
  that holds it). The net reads the text as it shows (emphasis, code font and links left out,
  signs in any case) and takes no number of a paper for a roadmap's (`Theorem 2.1`, `Lee I §2.2`).
  The reader and the net are a lint, not a proof: they read English by rules of thumb, catch the
  ordinary ways such a dependency gets written and are known to err both ways;
  `.github/scripts/README.md` lists what they are known to miss and to report wrongly. A fenced
  code block in a statement is an example: neither reads it.
- An item is named `<Roadmap>.<id>` (`<Roadmap>.Layer<k>` for a layer) from its README
  alone, so that a citation added or removed elsewhere never renames it: by the id its
  heading or label starts with (the other ids of the line, such as `(A1.1)`, are aliases
  that citations resolve through, shown in the item's text), by its paragraph's label, by
  its place `P.n` in the numbered list under the id `P`, or, for a heading with no leading
  id, by the first id in its parenthesis (`Roadmap.unit_name`). An id may go on with
  `:word` parts (`### AI.0:integral.1`, `## Layer AI.0:integral: ...`); the slug writes the
  colon `-` (`AInfCohomology.AI.0-integral.1`), the item's text keeps the README's spelling.

The target list is acyclic, as the worker requires. A dependency stated on the first sentence
of a unit's own `*Needs:*` or `*Prerequisites:*` line outranks any other (later sentences,
`Dependencies` subsections). Inside each strongly connected component the cycles among the
stated dependencies alone are broken first: a dependency is kept when it points to a unit
earlier in a fixed order (area with the root's last, roadmap, end of the unit's text). A
stated dependency on a later unit is then tried again, the nearest first, and kept unless it
would close a cycle with what is kept. Then each other dependency is added in the same way,
those pointing to an earlier unit first. So no dependency is dropped that could be put back
on its own. The dropped ones are listed. `needs:` lists every stated
dependency that survives: none is left out because another need implies it, since a need may
be done (merged, or ticked) out of order. `serves:` names the roadmaps under the root whose
units need the item directly. `fp:` is the start of the item's section fingerprint
(`section_fingerprints.py`), under the rule a `<!-- fingerprint-rule: N -->` line of the file names,
the same in a goal's items file for the same section.

The umbrella file's `description`, `goal`, `root` and `exclude_layers` are written by hand and
kept as they are. Regeneration also keeps what an operator records in the target list: an
item's mark (`[x]`, `[~]`) and the clauses of its trailing group the generator does not write
(`partial: #N`), by slug, the clauses placed before `needs:`. Check mode compares the file
with what generation from the READMEs and that recorded state gives, so a change that only
ticks items passes. A slug that is no longer an item loses its state, and `--fix` and
`--stats` name it.

    python3 .github/scripts/gen_umbrella.py           # check: exit 1 if a file is stale or if a
                                                      # statement outside the excluded layers
                                                      # names a unit of one unread
    python3 .github/scripts/gen_umbrella.py --fix     # write the files; exit 1, the files written
                                                      # all the same, in the last case
    python3 .github/scripts/gen_umbrella.py --stats   # counts and problems; writes nothing

It reads only this checkout and needs Python 3.11 or later, for `tomllib`.
"""

from __future__ import annotations

import bisect
import collections
import json
import pathlib
import re
import sys
import textwrap
import tomllib
import unicodedata
import urllib.parse

from section_fingerprints import FP_RULE_LINE, FP_SHOWN, Fingerprints
from roadmap_ids import Ids

ROOT = pathlib.Path(__file__).resolve().parents[2]
ROADMAP_DIR = "TauCetiRoadmap"
COMPLETED_DIR = "Completed"
UMBRELLA_DIR = "umbrellas"
SCRIPT = ".github/scripts/gen_umbrella.py"
MARKER = "<!-- tauceti-targets:v1 -->"
# a target-list marker as a reader finds one: anywhere in the file, of any format, with any white space inside
READ_MARKER = re.compile(r"<!--\s*(tauceti-targets:v[^\s>]+)\s*-->")
DESC_MAX = 110     # characters of an item's description
SERVES_MAX = 3     # roadmaps named in an item's `serves:` clause
WRAP = 100         # width of the generated prose
UNRESOLVED_SHOWN = 20


# --- the citation reader -----------------------------------------------------------------------
#
# The base pattern reads a roadmap's name followed by its FIRST id: `Name §1.2`, `Name §§1.2`,
# `Name Layer 3`, `Name Layer A`, `Name A1.2`. `read_citations` reads on from the end of each match:
# lists (`, 2.3`, ` and 3.5`, ` or §3.5`, `, Layers 4, 5`, `Layers B and 8`), ranges (`§§2.1–2.9`,
# `AL.3.2.1–AL.3.3.2`, `Layers A–C`), clause labels (`6.2a (a)`) and a list wrapped onto the next
# line. A layer id may be lettered (`A`, `PD`, `ALS.F`) wherever it may be numeric. It also reads
# starts the base pattern misses, each with its own form:
#   bare      `Name 1.4, 4.4`, `Name SR.5.2`, `Name C.6`, `Name 7a`, `Name K3` (no section sign)
#   lowlayer  `Name layer 9`
#   paren     `Name (§§1.9, 2.49)`
#   marked    `**Name** §1.1`, `` `Name` §1.1 ``
#   reverse   `§3.4 of Name`, `Layer 9 of Name`
# A section id with a hyphen, or a minus in its place (`§C-1.1`, `C−1.1–C−1.3`, `§C-1.1:integral.1`),
# is read whole after a sign (`read_citations`). Every id it returns is looked up in the cited README; one that
# README does not define is reported and needs nothing.

# An id may go on with `:word` parts, a word of lower-case letters and hyphens, each followed by
# further `.n` parts: `AI.0:integral.1`, `Layer AI.0:integral`, `E5:cotangent-export.2`.
COLON_PART = r":[a-z]+(?:-[a-z]+)*(?:\.[0-9A-Za-z](?:[\w.]*[0-9A-Za-z])?)?"
COLON = r"(?:" + COLON_PART + r")*"
# a lettered layer id (`A`, `PD`, `ALS.F`): capital letters in dot-separated parts, followed by no
# word character, nor by a dot or a hyphen and one (`A.1`, `AG2`, `C-1`, `B-modules` are none)
LETTERED_ID = r"[A-Z]+(?:\.[A-Z]+)*" + COLON + r"(?![\w]|[.\-]\w)"
LETTERED_ID_RE = re.compile(LETTERED_ID)
CITE_TAIL = (r",?\s+(?:§§?\s?(?P<sec>[0-9A-Za-z](?:[\w.]*[0-9A-Za-z])?" + COLON + r")|Layers?\s+(?P<layer>\d+|"
             + LETTERED_ID + r")|(?P<pre>[A-Z]{1,3}\d+(?:\.[0-9A-Za-z]+)+" + COLON + r"))")
TOK = r"[0-9A-Za-z](?:[0-9A-Za-z.]*[0-9A-Za-z])?" + COLON    # an id after a separator (no `_`, no `-`)
HYPH = r"[A-Z]{1,4}-[A-Z]{0,2}\d+[a-z]?(?:\.\d+[a-z]?)*(?![\w-]|\.\w)"   # `OI-B30`, `C-1.1`
SIGNED_TOK = r"[0-9A-Za-z](?:[\w.]*[0-9A-Za-z])?" + COLON   # an id after a section sign
GAP = r"[ \t]*(?:\n[ \t>]*)?"                           # spaces, at most one line break
CLAUSE = re.compile(r"[ \t]?\((?:[a-z]|[ivx]{1,5}|\d{1,2}|[a-z]?\d?′{1,2}|[a-z]\d)\)")   # (a) (ii) (3)
# a descriptive parenthetical inside a list, attached or after a space, over a line break but not a
# paragraph
ASIDE = re.compile(r"[ \t]?\((?:[^()\n]|\n(?![ \t]*\n))*\)")
LIST_SEP = re.compile(r"(?:," + GAP + r"(?:(?:and|or)" + GAP + r")?|(?:[ \t]+|[ \t]*\n[ \t]*)(?:and|or)" + GAP
                      + r"|[ \t]*&[ \t]*)")   # `and`, `or` may open a wrapped line, not a quote
RANGE_SEP = re.compile(r"(?:[ \t]*–" + GAP + r"|-)")
SIGN = re.compile(r"§§?[ \t]?")
LAYER_WORD = re.compile(r"[Ll]ayers?[ \t]+")
OWN_AFTER = re.compile(r"[ \t]+(?:(?:of|in)[ \t]+(?:this|the[ \t]+present)\b|here\b|below\b|above\b)")
LETTERS = re.compile(r"^[A-Za-z]*")
# `3`, `6A`, `7c`, `AL.2`, `SR.2a`, `AI.0:integral`
LAYER_ID = r"(?:[A-Z]{1,4}\.?)?\d+(?:\.\d+)*[A-Za-z]{0,2}(?![\w])" + COLON
LAYER_ANY = r"(?:" + LAYER_ID + "|" + LETTERED_ID + ")"      # a layer id, numeric or lettered
# The base pattern reads `Layers?\s+(\d+)` with no boundary after the digits: `Layer 6A` is Layer 6.
LAYER_SUFFIX = re.compile(r"(?:(?:\.\d+)*[A-Za-z]{1,2}(?![\w])|(?:\.\d+)+(?![\w]))" + COLON
                          + r"|(?:" + COLON_PART + r")+")
SIGNED_TOK_RE = re.compile(SIGNED_TOK)
TOK_RE = re.compile(TOK)
LAYER_ID_RE = re.compile(LAYER_ID)
LAYER_ANY_RE = re.compile(LAYER_ANY)
HYPH_OR_TOK_RE = re.compile(HYPH + "|" + TOK)
# the dashes that may stand for a hyphenated id's hyphen (`C−1.1`); not the en dash, which joins a range
DASHES = "‐‑‒−"
DASHED_RE = re.compile(r"[A-Z]{1,4}[-" + DASHES + r"][A-Z]{0,2}\d+[a-z]?(?:\.\d+[a-z]?)*" + COLON + r"(?![\w"
                       + DASHES + r"-]|\.\w|" + COLON_PART + r")")
AS_HYPHEN = str.maketrans(DASHES, "-" * len(DASHES))
WORDS = re.compile(r"[A-Za-z0-9]+")


def has_digit(t: str) -> bool:
    return any(c.isdigit() for c in t)


def is_id(t: str) -> bool:
    """Whether a word reads as an id: it has a digit, or it is lettered (`A`, `PD`, `ALS.F`, `LETTERED_ID`)."""
    return has_digit(t) or LETTERED_ID_RE.fullmatch(t) is not None


def prefix(t: str) -> str:
    return LETTERS.match(t).group(0)


def name_alternation(names) -> str:
    """The names as a regex alternation, the longest first."""
    return "|".join(map(re.escape, sorted(set(names), key=lambda n: (-len(n), n))))


def cite_pattern(names) -> re.Pattern | None:
    """The base pattern for citations of the roadmaps `names`; None when there are none."""
    return re.compile(r"\b(" + name_alternation(names) + r")\b" + CITE_TAIL) if names else None


def cited_id(m: re.Match) -> tuple[str, bool]:
    """(the cited id, whether it is a layer) of a `cite_pattern` match."""
    return (m.group("layer") or m.group("sec") or m.group("pre")).rstrip("."), bool(m.group("layer"))


class Cite:
    """One id a README cites: `line` is where the id is written, `pos` the offset in the README
    where the citation begins (the roadmap's name, or the sign of `§3.4 of Name`); `form` records
    how it was read; `end`, when the citation's text goes on past its ids, is where it ends (after
    the name of `§3.4 of Name`, after the closing quote of `Name, "Layer 9: ..."`)."""

    __slots__ = ("citer", "line", "pos", "cited", "kind", "id", "form", "range_of", "at", "end")

    def __init__(self, citer, line, pos, cited, kind, ident, form, range_of=None, at=None, end=None):
        self.citer, self.line, self.pos, self.cited = citer, line, pos, cited
        self.kind, self.id, self.form, self.range_of = kind, ident, form, range_of
        self.at = at                     # the offset of the id itself, when it is written there
        self.end = end


def _line_of(starts: list[int], pos: int) -> int:
    return bisect.bisect_right(starts, pos)


def _accept(tok: str, prev: str, kind: str, signed: bool) -> bool:
    """Whether a token after a list separator continues the list (and is not prose)."""
    if not has_digit(tok):
        return False
    if kind == "layer":
        return bool(LAYER_ID_RE.fullmatch(tok)) or (prefix(prev) != "" and prefix(tok) == prefix(prev))
    if tok[0].isdigit():
        return signed or "." in tok or tok[-1].isalpha()
    return prefix(tok) == prefix(prev) or (signed and "." in tok)


def of_name(alt: str) -> str:
    """`of Name` after a reference, Name one of the roadmaps of the alternation `alt`, plain, after
    `the roadmap`, or in bold (`§3.4 of Name`, `of Name's`, `of **Name**`): the one test of whether `of`
    and the word after it name a roadmap. The reverse form (`§3.4 of Name`) reads the reference before
    it as that roadmap's, and a list leaves such a reference to it (`read_citations`); before `of` and
    any other word (`§2.1 of Fermat's last theorem`, `of Alphabet`) the list goes on."""
    return r"[ \t]+of[ \t]+(?:the[ \t]+roadmap[ \t]+)?(?:\*\*)?(" + alt + r")\b(?:\*\*)?"


# what may come between an id and `of Name`: the rest of a range the id opens (`R2–R3 of Name`)
OF_NAME_LEAD = r"(?:(?:[ \t]*–[ \t]*|-)(?:§§?[ \t]?)?" + TOK + r")?"


def _continue(text: str, pos: int, first: str, kind: str, signed: bool, before_of: re.Pattern | None = None,
              hyphenated=None):
    """The ids that continue a citation whose first id ends at `pos`:
    [(kind, id, start, range_of, how)]. In a list or a range of layers an id may be numeric or
    lettered (`Layers B and 8`, `Layers 3 and PD`, `Layers A–C`). A parenthesis after an id is an
    aside the list goes on after (`Name Layer 4 (§4.1, the refinement), Layer 6`): it locates the id
    or picks parts of it (`Name A7.RegularL2 (§7.3)`), and its ids are not read. An id followed by
    `of Name`, `before_of` (`of_name`), is left to that form (`Name §2.1 or §3.4 of Other` is Other's
    §3.4). A section id at an offset where `hyphenated` finds a hyphenated id is that id."""
    def widened(t, k, signed):
        h = hyphenated(t.start(), signed) if hyphenated and k == "section" and t else None
        return (h[0], t.start(), h[1]) if h else (t.group(0), t.start(), t.end()) if t else None

    out, prev = [], first
    while True:
        p = pos
        m = CLAUSE.match(text, p)
        if m:
            p = m.end()
        # a range: `–id` (en dash, spaces allowed) or `-id` (hyphen, no spaces)
        r = RANGE_SEP.match(text, p)
        if r:
            q = r.end()
            s = SIGN.match(text, q)
            # a spaced dash before a lettered id is a dash of the sentence (`Layer 9 – A priori bounds`)
            lettered = LETTERED_ID_RE.match(text, q) if kind == "layer" and not s and r.group(0).strip() == \
                r.group(0) else None
            t = widened(lettered or (SIGNED_TOK_RE if s else TOK_RE).match(text, s.end() if s else q), kind,
                        signed or bool(s))
            if t and (lettered or _accept(t[0], prev, kind, signed or bool(s))) \
                    and not OWN_AFTER.match(text, t[2]) and not (before_of and before_of.match(text, t[2])):
                out.append((kind, t[0].rstrip("."), t[1], prev, "range"))
                prev, pos = t[0], t[2]
                continue
        # a list separator, possibly after a descriptive parenthetical
        for skip in (None, ASIDE):
            q = p
            if skip is not None:
                a = skip.match(text, p)
                if not a:
                    continue
                q = a.end()
            sep = LIST_SEP.match(text, q)
            if not sep:
                continue
            q = sep.end()
            new_kind, new_signed = kind, signed
            s = SIGN.match(text, q)
            lw = LAYER_WORD.match(text, q)
            lettered = None
            if s:
                q, new_kind, new_signed = s.end(), "section", True
                t = SIGNED_TOK_RE.match(text, q)
            elif lw:
                q, new_kind = lw.end(), "layer"
                t = LAYER_ANY_RE.match(text, q)
            else:
                lettered = LETTERED_ID_RE.match(text, q) if kind == "layer" else None
                lettered = None if lettered and sep.group(0).strip() == "," and \
                    LETTERED_IN_PROSE.match(text, lettered.end()) else lettered
                t = lettered or HYPH_OR_TOK_RE.match(text, q)
            t = widened(t, new_kind, new_signed)
            if not t or OWN_AFTER.match(text, t[2]) or before_of and before_of.match(text, t[2]):
                continue
            tok = t[0].rstrip(".")
            if s and has_digit(tok) or lw or lettered or _accept(tok, prev, kind, signed):
                out.append((new_kind, tok, t[1], None, "explicit" if (s or lw) else "implicit"))
                kind, signed, prev, pos = new_kind, new_signed, tok, t[2]
                break
        else:
            return out


def extra_patterns(names) -> list[tuple[str, re.Pattern]]:
    alt = name_alternation(names)
    return [
        ("lowlayer", re.compile(r"\b(" + alt + r")\b,?[ \t]+layers?[ \t]+(?P<layer>" + LAYER_ANY + ")")),
        ("prefixlayer", re.compile(r"\b(" + alt + r")\b,?[ \t]+Layers?[ \t]+(?P<layer>[A-Z]{1,4}\.?\d+(?:\.\d+)*"
                                   r"[A-Za-z]{0,2}(?![\w])" + COLON + r")")),
        ("bare", re.compile(r"\b(" + alt + r")\b(?:,[ \t]+(?=[A-Z]{1,4}\.?\d)|[ \t]+)(?P<tok>" + HYPH + "|" + TOK + r")(?![\w])")),
        ("paren", re.compile(r"\b(" + alt + r")\b[ \t]+\((?:§§?[ \t]?(?P<sec>" + SIGNED_TOK + r")|Layers?[ \t]+"
                             r"(?P<layer>" + LAYER_ANY + "))")),
        ("marked", re.compile(r"(?:\*\*|`)(?:[A-Za-z]+/)?(" + alt + r")(?:\*\*|`),?[ \t]+\(?(?:§§?[ \t]?(?P<sec>"
                              + SIGNED_TOK + r")|Layers?[ \t]+(?P<layer>" + LAYER_ANY + "))")),
        # `Name (its Conventions and Layers SR.0–SR.5)`, `Name (Conventions, and Layer AG2.0, ...)`
        ("conventions", re.compile(r"\b(" + alt + r")\b,?[ \t]+\(?(?:its[ \t]+)?Conventions,?[ \t]+and[ \t]+"
                                   r"(?:§§?[ \t]?(?P<sec>" + SIGNED_TOK + r")|Layers?[ \t]+(?P<layer>"
                                   + LAYER_ANY + "))")),
        # `Name, "Layer 9: the Cartan, ..."`: a heading quoted after the name
        ("quoted", re.compile(r"\b(" + alt + r")\b,?[ \t]+\"(?:§§?[ \t]?(?P<sec>" + SIGNED_TOK + r")|Layers?[ \t]+"
                              r"(?P<layer>" + LAYER_ANY + "))")),
        ("reverse", re.compile(r"(?:§[ \t]?(?P<sec>" + SIGNED_TOK + r")|\bLayer[ \t]+(?P<layer>" + LAYER_ANY
                               + r"))" + of_name(alt))),
    ]


def opener(match_text: str) -> str:
    """How a citation opens: `§§`, `§`, `Layers`, `Layer` or `bare` (an id with no sign)."""
    if "§§" in match_text:
        return "§§"
    if "§" in match_text:
        return "§"
    m = re.search(r"\b[Ll]ayers?\b", match_text)
    return m.group(0).capitalize() if m else "bare"


def _bare_ok(tok: str) -> bool:
    """A bare token after a roadmap name that reads as a section id: `1.4`, `7a`, `10A`,
    `SR.5.2`, `C.6`, `K3`, `AG2.6`, `AG2.P`, `OI-B30`, `AI.0:integral.1`; not a year, a count or a word."""
    head, colon, rest = tok.partition(":")
    if colon and not re.fullmatch(COLON, colon + rest):
        return False
    tok = head
    if not has_digit(tok):
        return False
    if re.fullmatch(HYPH, tok):
        return True
    if tok[0].isdigit():
        return "." in tok or tok[-1].isalpha()
    return bool(re.fullmatch(r"[A-Z]{1,4}(?:\.[A-Z]+)*\.?\d+[a-z]?(?:\.\d+[a-z]?)*(?:\.[A-Z]{1,3})?", tok))


# the rest of a quoted heading, to its closing quote, over line breaks but not a blank line
QUOTE_END = re.compile(r'(?:[^"\n]|\n(?![ \t]*\n))*"')


def present_names(text: str, names: set[str], citer: str) -> set[str]:
    """The roadmaps among `names` whose name occurs in the README `text` of `citer`, `citer` excepted:
    those its citations, and `of Name` (`of_name`), may name."""
    return (set(WORDS.findall(text)) & names) - {citer}


CITATION_SIGN = r"[ \t]+(?:§§?[ \t]?|Sections?[ \t]+|Layers?[ \t]+)\d"
UNKNOWN_CITATION = re.compile(r"(?<![\w.`])(?:TauCetiRoadmap\.)?([A-Z][a-z0-9]+(?:[A-Z][A-Za-z0-9]*)+)(?<!\d{4})(?![\w`])"
                              + CITATION_SIGN)
QUALIFIED_CITATION = re.compile(r"(?<![\w.])`?TauCetiRoadmap\.([A-Z][A-Za-z0-9]*)(?:`|(?![\w`]))"
                                r"[ \t]+(?:§§?[ \t]?[0-9A-Za-z]|(?:Sections?|Layers?)[ \t]+[0-9A-Z])")


def unknown_names(text: str, statements: list[tuple[int, int]], names: set[str]) -> set[str]:
    """The names, not of a roadmap among `names`, that the README `text` cites as a roadmap's inside
    a statement of dependency: any name with the package prefix followed by a section or layer sign
    and a number (`TauCetiRoadmap.PDE §1.1`, also in code font), and a CamelCase name, not in code
    font and not ending in a year, followed by such a sign (`MissingRoadmap §1.1`) that the README
    does not use as a source: a bibliography key (`[BrionFlags]`) or a name before a locator, directly
    or after its id (`BrionFlags Proposition 1.4.3`, `BrionFlags §1.1, pp. 4–5`)."""
    found = {m.group(1) for a, b in statements for m in UNKNOWN_CITATION.finditer(text, a, b)} - names
    qualified = {m.group(1) for a, b in statements for m in QUALIFIED_CITATION.finditer(text, a, b)} - names
    return qualified | {n for n in found if not re.search(
        r"\[" + n + r"\](?!\()|(?<![\w.])" + n + r"(?:[ \t]+§§?[ \t]?[\w.]+)?,?[ \t]+(?i:" + NET_LOCATOR.pattern + ")",
        text)}


def read_citations(text: str, names: set[str], citer: str, known=None) -> list[Cite]:
    """Every id the README `text` of `citer` cites among the roadmaps `names`, one Cite per
    occurrence. Only names that occur in the text can match, so the patterns are built from
    those, and only lines holding one of them are scanned. `known(name, id)`, when given, says
    whether the roadmap `name` defines the section `id`, and turns on the reading of hyphenated ids:
    after a sign, a section id written with a hyphen, or with a minus or Unicode hyphen in its place
    (`§C-1.1`, `§C−1.1`), is read whole, defined or not, unless a plain hyphen stands between two
    ids the cited roadmap defines (`§A-3`, a range when `A` and `3` are sections); without a sign
    (the bare form) it is read whole only where the cited roadmap defines it."""
    present = present_names(text, names, citer)
    if not present:
        return []

    def hyphenated(name: str):
        def at(pos: int, signed: bool = True):
            m = DASHED_RE.match(text, pos) if known else None
            if not m:
                return None
            ident = m.group(0).translate(AS_HYPHEN)
            head, _, tail = ident.partition("-")
            if m.group(0)[len(head)] == "-" and known(name, head) and known(name, tail) \
                    or not signed and not known(name, ident):
                return None
            return ident, m.end()
        return at

    lines = text.split("\n")
    starts, pos = [], 0
    for line in lines:
        starts.append(pos)
        pos += len(line) + 1
    hit = set()
    for n in present:
        i = text.find(n)
        while i >= 0:
            hit.add(_line_of(starts, i))
            i = text.find(n, i + 1)
    hit = sorted(hit)
    pattern = cite_pattern(present)
    before_of = re.compile(OF_NAME_LEAD + of_name(name_alternation(present)))   # left to the reverse form
    out: list[Cite] = []
    taken: set[int] = set()                      # offsets of names already read
    for no in hit:
        line, off = lines[no - 1], starts[no - 1]
        for m in pattern.finditer(line):
            first, layer = cited_id(m)
            kind = "layer" if layer else "section"
            taken.add(off + m.start())
            end, form = m.end(), "base"
            ext = LAYER_SUFFIX.match(line, m.end()) if layer else None
            if ext:                                      # `Layer 6A`: the base pattern read `6`
                first, end, form = first + ext.group(0), m.end() + len(ext.group(0)), "base+suffix"
            h = hyphenated(m.group(1))(off + m.start("sec")) if m.group("sec") else None
            if h:
                first, end = h[0], h[1] - off
            if before_of.match(line, end):               # `Name, §3.4 of Other`: Other's (the reverse form)
                continue
            at = off + m.start()
            first_at = off + m.start("layer" if layer else "sec" if m.group("sec") else "pre")
            out.append(Cite(citer, no, at, m.group(1), kind, first, form, None, first_at))
            op = opener(m.group(0))
            for k, ident, p, rng, how in _continue(text, off + end, first, kind, bool(m.group("sec")), before_of,
                                                   hyphenated(m.group(1))):
                out.append(Cite(citer, _line_of(starts, p), at, m.group(1), k, ident, f"list/{how}/{op}", rng, p))
    # a citation wrapped across one line break inside a paragraph (`... InductionRestriction` /
    # `Layer 2; ...`): the base pattern on the text with line breaks as spaces (same offsets)
    flat = text.replace("\n", " ")
    for m in pattern.finditer(flat):
        span = text[m.start():m.end()]
        if span.count("\n") != 1 or m.start() in taken:
            continue
        nxt = text[m.start() + span.index("\n") + 1:]
        if re.match(r"[ \t]*(?:$|\n|#|[-*+|>]\s|\d+\.\s)", nxt):
            continue
        first, layer = cited_id(m)
        kind = "layer" if layer else "section"
        no, ln = _line_of(starts, m.start()), _line_of(starts, m.end() - 1)
        taken.add(m.start())
        end = m.end()
        ext = LAYER_SUFFIX.match(text, m.end()) if layer else None
        if ext:
            first, end = first + ext.group(0), m.end() + len(ext.group(0))
        h = hyphenated(m.group(1))(m.start("sec")) if m.group("sec") else None
        if h:
            first, end = h
        if before_of.match(text, end):
            continue
        first_at = m.start("layer" if layer else "sec" if m.group("sec") else "pre")
        out.append(Cite(citer, ln, m.start(), m.group(1), kind, first, "wrapped", None, first_at))
        op = opener(m.group(0))
        for k, ident, p, rng, how in _continue(text, end, first, kind, bool(m.group("sec")), before_of,
                                               hyphenated(m.group(1))):
            out.append(Cite(citer, _line_of(starts, p), m.start(), m.group(1), k, ident, f"wrapped+list/{how}/{op}",
                            rng, p))
    for form, pat in extra_patterns(present):
        for no in hit:
            line, off = lines[no - 1], starts[no - 1]
            for m in pat.finditer(line):
                name = m.group(1) if form != "reverse" else m.group(m.lastindex)
                # a forward form is keyed by the name's offset (one reading per occurrence of a name);
                # a reverse one (`§3.4 of Name`) by the offset of its sign, negated, since the same
                # name may open a list after it
                npos = off + (m.start(1) if form != "reverse" else m.start())
                if npos in taken or (form == "reverse" and -npos in taken):
                    continue
                if form == "reverse":
                    npos = -npos
                if form == "bare":
                    tok, end = m.group("tok").rstrip("."), m.end("tok")
                    h = hyphenated(name)(off + m.start("tok"), False)
                    if h:
                        tok, end = h[0], h[1] - off
                    if not _bare_ok(tok) or OWN_AFTER.match(line, end):
                        continue
                    kind, first, signed, group = "section", tok, False, "tok"
                elif form in ("lowlayer", "prefixlayer") or m.group("layer"):
                    kind, first, signed, end, group = "layer", m.group("layer"), False, m.end("layer"), "layer"
                else:
                    kind, first, signed, end, group = "section", m.group("sec").rstrip("."), True, m.end("sec"), "sec"
                    h = hyphenated(name)(off + m.start("sec")) if form != "reverse" else None
                    if h:
                        first, end = h[0], h[1] - off
                if form != "reverse" and before_of.match(line, end):
                    continue
                taken.add(npos)
                at = off + m.start()
                close = QUOTE_END.match(text, off + end) if form == "quoted" else None
                stop = off + m.end() if form == "reverse" else close.end() if close else None
                out.append(Cite(citer, no, at, name, kind, first, form, None, off + m.start(group), stop))
                if form == "reverse":
                    continue
                op = opener(m.group(0))
                for k, ident, p, rng, how in _continue(text, off + end, first, kind, signed, before_of,
                                                       hyphenated(name)):
                    out.append(Cite(citer, _line_of(starts, p), at, name, k, ident, f"{form}+list/{how}/{op}", rng, p))
    return out


CODE_NAME = re.compile(r"`(?:TauCetiRoadmap\.)?([A-Za-z0-9]+)`")
PREFIXED_NAME = re.compile(r"\bTauCetiRoadmap\.([A-Za-z0-9]+)\b(?!\.\w)")


def plain_names(text: str, names: set[str]) -> str:
    """`text` with each roadmap name in code font or with the package prefix written plainly:
    `` `TauCetiRoadmap.Name` ``, `` `Name` `` and `TauCetiRoadmap.Name` become `Name`, with
    spaces in front so that the text keeps its length and the name ends where the original
    ended (`` `Name`, §1.2 `` reads as `Name, §1.2`). A Lean name (`` `TauCeti.Foo` ``,
    `TauCetiRoadmap.Name.Suggested`) is left alone."""
    def plain(m):
        name = m.group(1)
        return " " * (len(m.group(0)) - len(name)) + name if name in names else m.group(0)
    return PREFIXED_NAME.sub(plain, CODE_NAME.sub(plain, text))


# A roadmap named in words: a run of words that, joined without the spaces, hyphens and line break
# between them and with case ignored, is a roadmap's directory name, right before a sign
# (`L-functions Layer 3`, `Class field theory §2.1`, `Global Number Fields Sections 9.2`).
WORD_SIGN = re.compile(r"§|\b(?:Sections?|Layers?)\b")


def words_table(names) -> dict[str, str]:
    """Each roadmap's directory name by its key in words, its lower case (`lfunctions`); a key that
    two names share names neither."""
    table: dict[str, str | None] = {}
    for n in sorted(names):
        table[n.lower()] = None if n.lower() in table else n
    return {k: n for k, n in table.items() if n is not None}


def named_in_words(text: str, table: dict[str, str], own: str) -> str:
    """`text` with each roadmap named in words before a sign written as its directory name, so that
    every reader takes it as that name: `L-functions Layer 3` reads as `LFunctions Layer 3`. The run
    is the longest one before the sign that names a roadmap (`Zeros of L-functions` before
    `L-functions`); words join by spaces and hyphens, and white space follows the run, with at most
    one line break in all. The name ends where the run ended, the rest of the run becomes spaces and
    its line break stays before the name, so that offsets and the number of line breaks before each
    offset are kept. The README's own roadmap named in words is blanked out instead, so that the sign
    and the ids after it read as its own; a run written as the directory name is left as it is."""
    if not table:
        return text
    longest = max(map(len, table))
    pieces, done, floor = [], 0, 0
    for m in WORD_SIGN.finditer(text):
        i, breaks = m.start(), 0
        while i > floor and text[i - 1] in " \t\n":
            i -= 1
            breaks += text[i] == "\n"
        found, key, letters, end = None, "", 0, i
        while breaks <= 1:
            k = i
            while k > floor and text[k - 1].isalnum():
                k -= 1
            if k == i or letters + i - k > longest or not text[k:i].isascii() or (k > 0 and text[k - 1] in "_."):
                break
            key, letters = text[k:i].lower() + key, letters + i - k
            if key in table:
                found = (k, table[key])
            # the joiner before the word: spaces and hyphens, then at most a line break and spaces
            j = k
            while j > floor and text[j - 1] in " \t":
                j -= 1
            if j > floor and text[j - 1] == "\n":
                j -= 1
                breaks += 1
            while j > floor and text[j - 1] in " \t-":
                j -= 1
            if j == k:
                break
            i = j
        floor = m.end()
        if found is None or text[found[0]:end] == found[1]:
            continue
        start, name = found
        run = text[start:end]
        if name == own:
            new = re.sub(r"[^\n]", " ", run)
        else:
            gap = len(run) - len(name)
            line = min(run.find("\n"), gap - 1) if "\n" in run else -1
            new = (" " * gap if line < 0 else " " * line + "\n" + " " * (gap - line - 1)) + name
        pieces += [text[done:start], new]
        done = end
    return "".join(pieces) + text[done:] if pieces else text


def drop_ambiguous(cites: list[Cite], own_ids: set[str]) -> list[Cite]:
    """An id read from a list without its own sign after a singular or bare opener
    (`Name §2.5, and 3.4a follows`, `Name 1.4, 4.4`) is ambiguous when the citing README defines
    that id itself (`own_ids`): it may be the citer's own id, so the reading is dropped. After a
    plural opener (`§§`, `Layers`) the list is certain."""
    return [c for c in cites if not ("/implicit/" in c.form and c.form.rsplit("/", 1)[1] in ("§", "Layer", "bare")
                                     and c.kind == "section" and c.id in own_ids)]


# --- where a README defines an id --------------------------------------------------------------

# an ATX heading; as in CommonMark, a closing run of `#` is one preceded by a space or a tab, or the
# whole text: `## Layer 1: C#` is titled `Layer 1: C#`, `## Layer 1: C ##` is titled `Layer 1: C`
HEADING = re.compile(r"^(#{1,6})\s+(.*?)\s*(?:(?<=[ \t])#+)?\s*$")
BOLD = re.compile(r"^\s*(?:[-*+]\s+|\d+\.\s+)?\*\*(.+?)\*\*(.*)$")
KEYWORD = r"(?:(?:Layer|Section|Part|Step|Stage|Target|Theorem|Appendix)\s+)"
# where an id ends: a colon ends it unless a lower-case word follows (`AI.0:integral.1`)
END_OF_ID = r"(?=$|[\s,;)—–]|:(?![a-z])|\.(?:\s|$)|\*)"
END_RE = re.compile(END_OF_ID)
END_BRACKET_RE = re.compile(r"\]?" + END_OF_ID)
# what may come before the id in the three forms of `_id_at_start`
PLAIN_LEAD = re.compile(r"(?:§\s?)?\[?")
KEYWORD_LEAD = re.compile(r"(?:§\s?)?" + KEYWORD + r"§?\s?")
LAYER_LEAD = re.compile(r"(?:§\s?)?Layers?\s+")
PARA_LEAD = re.compile(r"\s*(?:[-*+]\s+)?§?")
ID_CHARS = re.compile(r"(?:[\w.\-]|:(?=[a-z]))+")
PAREN = re.compile(r"\(([^()]*)\)")
PAREN_COLON = re.compile(r"\(([^()]*)\):\s")
ORDERED_ID = re.compile(r"\s*(?:§\s?)?(?:" + KEYWORD + r")?§?\[?(" + HYPH + "|" + TOK + r")\]?" + END_OF_ID)
NUMBERED = re.compile(r"\s*(\d+)\.\s+(.*)")
# a heading that opens with a range of ids differing in their last number (`### R7.1–R7.8. Title`)
RANGE_HEADING = re.compile(r"\s*(?:§\s?)?(?:" + KEYWORD + r")?§?(" + TOK + r")[ \t]*–[ \t]*§?(" + TOK + r")"
                           + END_OF_ID)


class _Span:
    """The span of a match found without a pattern: the part of a match object callers read."""

    __slots__ = ("_start", "_end")

    def __init__(self, start: int, end: int):
        self._start, self._end = start, end

    def start(self) -> int:
        return self._start

    def end(self) -> int:
        return self._end


def _id_at_start(s: str, ident: str, layer: bool, keyword: bool):
    """A match, at the start of `s`, of `Layer` and the id (layer), a keyword and the id
    (keyword: `Section 2.1`), or the id after an optional section sign or bracket, followed by
    the end of an id (`END_OF_ID`); its `end()` is where the id (or its closing bracket) ends.
    An id never holds what may come before it (`§`, `[`, spaces), so the leading part matches
    greedily and the id is compared as a string: no pattern is compiled for each id."""
    s = s.lstrip()
    lead = LAYER_LEAD if layer else KEYWORD_LEAD if keyword else PLAIN_LEAD
    m = lead.match(s)
    if not m or not s.startswith(ident, m.end()):
        return None
    return (END_RE if layer or keyword else END_BRACKET_RE).match(s, m.end() + len(ident))


def _paren_parts(content: str):
    """The ids a parenthesis with this content names, as `(id)`, `(…, id)`, `(§id; …)` do."""
    parts = re.split(r"[,;]", content)
    for i, part in enumerate(parts):
        q = part if i == 0 else part.lstrip()
        q = q[1:] if q.startswith("§") else q
        q = q.rstrip() if i < len(parts) - 1 else q
        if q:
            yield q


def _id_in_paren(s: str, ident: str):
    """The first parenthesis of `s` that names the id among its comma- or semicolon-separated
    parts, as a span from `(` to `)`."""
    for g in PAREN.finditer(s):
        if ident in _paren_parts(g.group(1)):
            return _Span(g.start(), g.end())
    return None


def _first_sentence(s: str) -> str:
    s = s.strip().lstrip(":.—–- ").strip()
    m = re.search(r"(?<=[^\s.])[.:;](?=\s|$)", s)
    return s[: m.start()] if m else s


def definitions(readme: str) -> list[tuple[int, str, str, str]]:
    """The README's lines outside fenced code blocks, which pair as the dependency reader pairs them
    (`fenced_lines`), as (line number, 'heading' | 'bold' | 'other', label, rest)."""
    out = []
    lines = readme.split("\n")
    for no, (line, fenced) in enumerate(zip(lines, fenced_lines(lines)), 1):
        if fenced:
            continue
        h = HEADING.match(line)
        if h:
            out.append((no, "heading", h.group(2), ""))
            continue
        b = BOLD.match(line)
        if b:
            out.append((no, "bold", b.group(1), b.group(2)))
            continue
        out.append((no, "other", line, ""))
    return out


def _start_candidates(label: str, lead: re.Pattern, bracket: bool):
    """Every id `_id_at_start` could find at the start of `label` after `lead`: a superset,
    each candidate is checked again with `_id_at_start` itself."""
    s = label.lstrip()
    m = lead.match(s)
    if not m:
        return
    k = m.end()
    run = ID_CHARS.match(s, k)
    if not run:
        return
    end = END_BRACKET_RE if bracket else END_RE
    for j in range(k + 1, run.end() + 1):
        if end.match(s, j):
            yield s[k:j]


def _paren_candidates(label: str):
    """Every id `_id_in_paren` finds in `label`."""
    for g in PAREN.finditer(label):
        yield from _paren_parts(g.group(1))


def _range_members(label: str):
    """The ids after the first that a heading's range label names (`R7.2` … `R7.8` for `R7.1–R7.8`): dotted ids
    that differ from the first in their last part only, a number written without leading zeros."""
    m = RANGE_HEADING.match(label.lstrip())
    if not m:
        return
    (*pa, a), (*pb, b) = m.group(1).split("."), m.group(2).split(".")
    if not pa or pa != pb or not (a.isdecimal() and b.isdecimal()) or str(int(a)) != a or str(int(b)) != b:
        return
    for n in range(int(a) + 1, int(b) + 1):
        yield ".".join(pa + [str(n)])


def _paragraph_candidates(line: str):
    """Every id a paragraph labelled by it (`2.2.3. Prove ...`) could carry (a superset)."""
    m = PARA_LEAD.match(line)
    k = m.end()
    run = ID_CHARS.match(line, k)
    if not run:
        return
    for j in range(k + 1, min(run.end() + 1, len(line))):
        if line[j] in ".:":
            yield line[k:j]


class Readme:
    """A roadmap's README with the indexes that make `find_definition` fast. The lookups keep
    the priorities of a plain scan: a heading that starts with the id; a heading that starts
    with a keyword and the id (`## Layer SR.0: ...`); a heading naming the id in a parenthesis
    (`### 5a.2 Title (C5a.2)`); a bold label that starts with it; a bold label naming it in a
    parenthesis (`- **Layer 3 (K3):** ...`); a paragraph labelled by it; a paragraph opening
    with its target and the id in a parenthesis before a colon; for `P.n`, item n of the
    numbered list under P's heading or label; a heading whose range label holds the id
    (`R7.1–R7.8` for `R7.6`). Each try takes the first line in README order."""

    def __init__(self, text: str):
        self.text = text
        self.lines = text.split("\n")
        self.starts = [0]                          # the offset of each line
        for line in self.lines[:-1]:
            self.starts.append(self.starts[-1] + len(line) + 1)
        self.rows = definitions(text)
        self._index = None
        self._ordered = None
        self._labels = None
        self._cache: dict[tuple[str, bool], tuple | None] = {}

    def index(self):
        if self._index is None:
            idx = {k: collections.defaultdict(list) for k in
                   ("hplain", "hkey", "hlayer", "hparen", "bplain", "bkey", "blayer", "bparen", "para", "lead",
                    "hrange")}
            for i, (_no, kind, label, _rest) in enumerate(self.rows):
                if kind == "other":
                    for c in set(_paragraph_candidates(label)):
                        idx["para"][c].append(i)
                    for g in PAREN_COLON.finditer(label):
                        idx["lead"][g.group(1)].append(i)
                    continue
                h = "h" if kind == "heading" else "b"
                if kind == "heading":
                    for c in _range_members(label):
                        idx["hrange"][c].append(i)
                for c in set(_start_candidates(label, PLAIN_LEAD, True)):
                    idx[h + "plain"][c].append(i)
                for c in set(_start_candidates(label, KEYWORD_LEAD, False)):
                    idx[h + "key"][c].append(i)
                for c in set(_start_candidates(label, LAYER_LEAD, False)):
                    idx[h + "layer"][c].append(i)
                for c in set(_paren_candidates(label)):
                    idx[h + "paren"][c].append(i)
            self._index = idx
        return self._index

    def label_lines(self) -> list[tuple[int, str]]:
        """(index, line) of the lines that start with a heading or a bold label."""
        if self._labels is None:
            self._labels = [(i, line) for i, line in enumerate(self.lines)
                            if line.lstrip().startswith(("#", "**", "- **", "* **"))]
        return self._labels

    def ordered_ids(self) -> list[tuple[int, str]]:
        """(line, id) of every heading or bold label that starts with a section id, in order."""
        if self._ordered is None:
            self._ordered = []
            for no, kind, label, _rest in self.rows:
                if kind in ("heading", "bold"):
                    m = ORDERED_ID.match(label)
                    if m and has_digit(m.group(1)):
                        self._ordered.append((no, m.group(1)))
        return self._ordered

    def _first(self, keys: tuple[str, ...], ident: str, test):
        """The first row (in README order) among the candidates of `keys` that passes `test`."""
        idx = self.index()
        for i in sorted({i for k in keys for i in idx[k].get(ident, ())}):
            m = test(self.rows[i][2])
            if m:
                return i, m
        return None

    def find_definition(self, ident: str, layer: bool):
        """(line number, line, title, how) of the line that defines the id, or None."""
        key = (ident, layer)
        if key not in self._cache:
            self._cache[key] = self._find(ident, layer)
        return self._cache[key]

    def _find(self, ident: str, layer: bool):
        rows, lines = self.rows, self.lines
        if layer:
            tries = [("heading", ("hlayer",), lambda s: _id_at_start(s, ident, True, False)),
                     ("bold", ("blayer",), lambda s: _id_at_start(s, ident, True, False))]
        else:
            tries = [("heading", ("hplain",), lambda s: _id_at_start(s, ident, False, False)),
                     ("heading", ("hkey",), lambda s: _id_at_start(s, ident, False, True)),
                     ("heading-paren", ("hparen",), lambda s: _id_in_paren(s, ident)),
                     ("bold", ("bplain", "bkey"),
                      lambda s: _id_at_start(s, ident, False, False) or _id_at_start(s, ident, False, True)),
                     ("bold-paren", ("bparen",), lambda s: _id_in_paren(s, ident))]
        for how, keys, test in tries:
            found = self._first(keys, ident, test)
            if not found:
                continue
            i, m = found
            no, kind, label, rest = rows[i]
            if how.endswith("paren"):
                # the label without the parenthesis and without its own leading id
                core = (label[: m.start()] + label[m.end():]).strip()
                core = re.sub(r"^(?:§\s?)?(?:" + KEYWORD + r")?§?(?=[\w.]*\d)[0-9A-Za-z][\w.]*(?=[\s:.)—–]|$)",
                              "", core, count=1)
                title = core.strip(" :.—–-*")
                if kind == "bold" and not title:
                    title = _first_sentence(rest)
            else:
                title = label.lstrip()[m.end():].strip(" :.—–-")
                if kind == "bold" and not title.strip(" *"):
                    title = _first_sentence(rest)
            return no, lines[no - 1], title, how
        if layer:
            return None
        # a paragraph labelled by the id (`2.2.3. Prove ...`): the title is its first clause. The id
        # has a digit: a letter before a full stop opens a reference as well (`- J. Milnor, ...`)
        idx = self.index()
        para = None
        if has_digit(ident) and ident in idx["para"]:
            para = re.compile(r"\s*(?:[-*+]\s+)?§?" + re.escape(ident) + r"[.:]\s+(\S.*)")
        found = self._first(("para",), ident, para.match) if para else None
        if found:
            i, m = found
            return rows[i][0], lines[rows[i][0] - 1], _first_sentence(m.group(1)), "paragraph"
        # a paragraph that opens with its target and the id in a parenthesis before a colon
        # (`Define `normalizedHermitianCount` (3.2.1): ...`): the title is that opening clause
        lead = re.compile(r"\s*(?:[-*+]\s+)?([A-Z](?:[^.;:()`]|`[^`\n]*`){0,150}?)\s*\(" + re.escape(ident)
                          + r"\):\s") if ident in idx["lead"] else None
        found = self._first(("lead",), ident, lead.match) if lead else None
        if found:
            i, m = found
            return rows[i][0], lines[rows[i][0] - 1], m.group(1), "paragraph-paren"
        parent, _, last = ident.rpartition(".")
        if parent and last.isdecimal():
            n = int(last)
            heads = sorted({i for k in ("hplain", "hkey", "bplain", "bkey") for i in idx[k].get(parent, ())})
            for i in heads:
                no, kind, label, _rest = rows[i]
                if not (_id_at_start(label, parent, False, False) or _id_at_start(label, parent, False, True)):
                    continue
                count = 0
                for j in range(no, len(lines)):
                    nxt = lines[j]
                    if nxt.startswith("#"):
                        break
                    mm = NUMBERED.match(nxt)
                    if mm:
                        count += 1
                        if count == n and int(mm.group(1)) == n:
                            return j + 1, nxt, _first_sentence(mm.group(2)), "enumerated"
        rows_in = idx["hrange"].get(ident)
        if rows_in:
            no, _kind, label, _rest = rows[rows_in[0]]
            return no, lines[no - 1], label.lstrip()[RANGE_HEADING.match(label.lstrip()).end():].strip(" :.—–-"), \
                "heading-range"
        return None

    def expand_range(self, a: str, b: str, layer: bool) -> list[str] | None:
        """The ids of a range `a–b`: for layers the layer headings from a to b at the level of a,
        with the letter prefix of a and b, or, when an end is lettered (`Layers A–C`, `Layers F–3`),
        every layer heading from a to b at that level, lettered ids having no order but the README's;
        for sections the ids of the same shape (number of dot-separated parts, letter prefix) that the
        README defines between a and b, in order."""
        if layer:
            lettered = not (has_digit(a) and has_digit(b))
            if not lettered and prefix(a) != prefix(b):
                return None
            heads = []
            for no, kind, label, _ in self.rows:
                m = re.match(r"\s*Layers?\s+(" + (LAYER_ANY if lettered else LAYER_ID) + r")", label) \
                    if kind == "heading" else None
                if m:
                    src = self.lines[no - 1]
                    heads.append((no, m.group(1), len(src) - len(src.lstrip("#"))))
            pos = {i: (no, lvl) for no, i, lvl in reversed(heads)}
            if a not in pos or b not in pos or pos[a][0] >= pos[b][0] or pos[a][1] != pos[b][1]:
                return None
            out = []
            for no, i, lvl in heads:
                if pos[a][0] <= no <= pos[b][0] and lvl == pos[a][1] and i not in out \
                        and (lettered or prefix(i) == prefix(a) and id_key(a) <= id_key(i) <= id_key(b)):
                    out.append(i)
            return out
        da, db = self.find_definition(a, False), self.find_definition(b, False)
        if not da or not db or da[0] >= db[0] or len(a.split(".")) != len(b.split(".")):
            return None
        ids, seen = [], set()
        # `id_key` drops the hyphen, so `C-1.2` would fall inside `C1.1–C1.9`, and `C1.2` inside `C-1.1–C-1.9`
        hyphened = {"-" in e.partition(":")[0] for e in (a, b)}
        for no, ident in self.ordered_ids():
            if da[0] <= no <= db[0] and len(ident.split(".")) == len(a.split(".")) \
                    and prefix(ident) in (prefix(a), prefix(b)) and ident not in seen \
                    and ("-" in ident.partition(":")[0]) in hyphened \
                    and (prefix(a) != prefix(b) or id_key(a) <= id_key(ident) <= id_key(b)):
                seen.add(ident)
                ids.append(ident)
        for e in (a, b):
            if e not in seen:
                ids.append(e)
        return ids


def id_key(ident: str) -> tuple:
    """The numeric order of an id without its letter prefix: `7c` -> ((7, 'c'),),
    `SR.2a` -> ((2, 'a'),), `2.10` -> ((2, ''), (10, ''))."""
    rest = ident[len(prefix(ident)):].lstrip(".")
    return tuple((int(n), x.lower()) for n, x in re.findall(r"(\d+)([A-Za-z]*)", rest))


# --- whether a README has an id at all (for the report on ids that do not resolve) ------------

CAMEL = r"[A-Z][a-z0-9]+(?:[A-Z][A-Za-z0-9]*)+"
FOREIGN = re.compile(CAMEL + r",?\s*$")      # text ending in a roadmap name: what follows is its id


def _enumerated(rd: Readme, parent: str, n: int) -> bool:
    """Whether the section headed by `parent` (a heading or bold label naming it) has at least n
    numbered items before the next heading."""
    tok = re.compile(r"(?<![\w.])§?\s?" + re.escape(parent) + r"(?![\w])")
    lines = rd.lines
    for i, line in rd.label_lines():
        if line.lstrip().startswith(("#", "**")) and tok.search(line):
            items = 0
            for following in lines[i + 1:]:
                if following.startswith("#"):
                    break
                if re.match(r"\s*\d+\.\s", following):
                    items += 1
            if items >= n:
                return True
    return False


def present(rd: Readme, token: str, layer: bool = False) -> bool:
    """The id occurs in the README: literally, or as item N of the numbered list under the heading
    or label of its parent id (`B1.4` is the fourth item under `## B1. Principal bundles`)."""
    if layer:
        return re.search(r"\bLayers?\s+" + re.escape(token) + r"\b", rd.text) is not None
    if re.search(r"(?<![\w.])" + re.escape(token) + r"(?![\w])", rd.text):
        return True
    parent, _, last = token.rpartition(".")
    return bool(parent and last.isdecimal()) and _enumerated(rd, parent, int(last))


def defined(rd: Readme, token: str, layer: bool = False) -> bool:
    """The id occurs in a heading or a bold label, not right after another roadmap's name, or it
    is item N of the numbered list under its parent id."""
    tok = re.compile((r"\bLayers?\s+" + re.escape(token) + r"(?!\d)") if layer else
                     (r"(?<![\w.])" + re.escape(token) + r"(?![\w])"))
    for _i, line in rd.label_lines():
        if any(not FOREIGN.search(line[:m.start()].rstrip("§ ")) for m in tok.finditer(line)):
            return True
    parent, _, last = token.rpartition(".")
    return not layer and bool(parent and last.isdecimal()) and _enumerated(rd, parent, int(last))


def why_unresolved(rd: Readme, ident: str, layer: bool) -> str:
    """Why an id does not resolve in the README `rd`, for the report."""
    if defined(rd, ident, layer):
        return "in a heading or label, in a form the reader does not take as its definition"
    if present(rd, ident, layer):
        return "mentioned in the README, never defined"
    return "not in the README"


# --- titles ------------------------------------------------------------------------------------

def _drop_parens(s: str) -> str:
    """Remove parenthetical asides (`Title (Bombieri–Gubler 6.4.2)` -> `Title`); a parenthesis
    right after a symbol (`L(s, χ)`) becomes square brackets, keeping its argument."""
    prev = None
    while prev != s:
        prev = s
        s = re.sub(r"(?<=[^\s(\[])\(([^()]*)\)", r"[\1]", s)
        s = re.sub(r"\s*\([^()]*\)", "", s)
    return s.replace("(", "").replace(")", "")


def clean_title(s: str) -> str:
    s = re.sub(r"<a\s+[^>]*>\s*</a>", "", s)
    s = re.sub(r"<[^>]+>", "", s)
    s = re.sub(r"!?\[([^\]]*)\]\([^)]*\)", r"\1", s)           # [text](url)
    s = re.sub(r"\[([^\]]*)\]\[[^\]]*\]", r"\1", s)            # [text][ref]
    s = s.replace("`", "").replace("**", "").replace("__", "").replace("$", "")
    s = re.sub(r"(?<![\w*])\*(?=\S)(.+?)(?<=\S)\*(?![\w*])", r"\1", s)   # *italic*
    s = re.sub(r"(?<![\w])_(?=\S)(.+?)(?<=\S)_(?![\w])", r"\1", s)        # _italic_
    s = _drop_parens(s)
    s = s.replace(" — ", ": ").replace("—", "-") if " — " in s else s.replace("—", "-")
    s = re.sub(r"\s+", " ", s).strip(" :;,.-–")
    s = re.sub(r"\s+([,;:.])", r"\1", s)
    return s


def description(label: str, title: str, sep: str) -> str:
    """`label` (`§1.2`, `Layer 3`) and the title, joined as the README's headings join them, at
    most DESC_MAX characters. The roadmap's name is not repeated: the slug carries it."""
    title = clean_title(title)
    d = f"{label}{sep}{title}".strip() if title else label
    if len(d) > DESC_MAX:
        cut = d[: DESC_MAX - 1]
        cut = cut[: cut.rfind(" ")] if " " in cut[len(label) + 1:] else cut
        d = cut.rstrip(" ,;:.-–") + "…"
    return d


def make_slug(roadmap: str, kind: str, ident: str) -> str:
    """`<Roadmap>.<id>` or `<Roadmap>.Layer<id>` in the worker's slug alphabet: the colon of an
    id's `:word` part is written `-`, any other character outside it is dropped."""
    raw = f"{roadmap}.Layer{ident}" if kind == "layer" else f"{roadmap}.{ident}"
    return re.sub(r"[^A-Za-z0-9_.-]", "", raw.replace(":", "-"))


def valid_slug(slug: str) -> bool:
    """The worker's slug rule: letters, digits, `_`, `-`, `.`; a letter or digit first; no `..`;
    no trailing `.` or `.lock`."""
    return bool(re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._-]*", slug)) and ".." not in slug \
        and not slug.endswith((".", ".lock"))


# --- the roadmaps and their units --------------------------------------------------------------

class Unit:
    """A section or a layer (`kind`): the line that defines it and the span of its text. A
    structural unit (a heading, or a bold label in a heading's unit, that starts with its own id)
    owns the lines of its text that no unit nested in it owns; a unit found only through a
    citation owns no lines."""

    __slots__ = ("roadmap", "line", "level", "own", "kind", "end", "structural", "children", "parent", "how")

    def __init__(self, roadmap, line, level, own, kind, end, structural, how):
        self.roadmap, self.line, self.level, self.own, self.kind = roadmap, line, level, own, kind
        self.end, self.structural, self.how = end, structural, how
        self.children: list[Unit] = []
        self.parent: Unit | None = None


# why a slug that several units of its README define resolves to none of them: a tuple, as an unresolved id's why is
AmbiguousSlug = collections.namedtuple("AmbiguousSlug", "roadmap slug units")
# why a link to a section of its README names none: its text names the unit `text`, its anchor the heading at `line`,
# which is another unit or is not in `text`
LinkMismatch = collections.namedtuple("LinkMismatch", "roadmap text line")
# a link to a section of its README, or, of one whose text starts with a list (`[§§1.1 and 1.2](#…)`), the part that
# names one of the list: its offsets; the kind of the section and its id; why it names none (`LinkMismatch`); and
# whether the text says `Layer`
Link = collections.namedtuple("Link", "start end kind id why layer")


class Ref:
    """A reference from a README to a unit: a citation of another roadmap's id (`citation`), or
    an id of the README's own roadmap on a `*Needs:*` or `*Prerequisites:*` line; `pos` is where it
    begins in the
    README. `target` is None when the id does not resolve (`why` then holds what the report
    needs to say why) or names a completed roadmap (`why` is "completed"). A reference to a
    lettered layer (`Layer A`), which no unit carries, has no target: `heading` holds the roadmap
    and the line that defines the layer. A citation of a completed roadmap keeps in `archived` that
    roadmap, the kind and id cited and whether it was bare, for a reader that follows it."""

    __slots__ = ("pos", "target", "key", "citation", "where", "what", "why", "heading", "span", "archived")

    def __init__(self, pos, target, key, citation, where, what, why=None, heading=None):
        self.pos, self.target, self.key, self.citation = pos, target, key, citation
        self.where, self.what, self.why = where, what, why     # `Citer:line` and the id as cited
        self.heading = heading
        self.span = (pos, pos)          # the text of the occurrence: its id, or the range it is inside
        self.archived = None


class Roadmap:
    def __init__(self, name: str, area: str, rel: str, text: str, completed: bool):
        self.name, self.area, self.rel, self.completed = name, area, rel, completed
        self.readme = Readme(text)
        self._units: dict[int, Unit] | None = None
        self.extra: dict[int, Unit] = {}         # units found only through a citation, by line
        self.owner: list[Unit | None] = []
        self.refs: list[Ref] | None = None
        self.needs: list[tuple[int, int, int]] = []    # (line, start, end) of each *Needs:* text
                                                       # (or *Prerequisites:* text)
        self.statements: dict[tuple[str, int], list] = {}   # (source, start) -> its clauses
        self.cite_spans: list[tuple[int, int, str]] = []    # (start, end, roadmap) of each citation
        self.cite_runs: list[tuple[int, int]] = []       # (start, end) of each citation, name to last id
        self.plain = ""                                     # the text as `Tree.refs` reads it
        self.slug_misses: list[tuple[int, str]] = []   # (line, slug) of a slug no unit of the README defines
        self._heads = self._kinds = self._deps = self._leading = None
        self.anchors: dict[str, set[int]] | None = None      # `heading_anchors`, when a link asks for it

    def heading_rows(self) -> list[tuple[int, int]]:
        """(line, level) of every heading outside code fences."""
        lines = self.readme.lines
        return [(no, len(lines[no - 1]) - len(lines[no - 1].lstrip("#")))
                for no, kind, _l, _r in self.readme.rows if kind == "heading"]

    def at_heading(self, u: Unit, line: int) -> bool:
        """Whether a link to the heading at `line` may name the unit `u`: `u` is that heading's unit or in its text,
        or the heading is no unit and is in the text of `u`."""
        unit = self.units().get(line)
        if unit is not None:
            return unit.line <= u.line <= unit.end
        heads = self.heading_rows()
        level = dict(heads)[line]
        end = next((no - 1 for no, lvl in heads if no > line and lvl <= level), len(self.readme.lines))
        return u.line <= line <= u.end or line <= u.line <= end

    def units(self) -> dict[int, Unit]:
        """The structural units, by line, with their spans, nesting and the owner of each line.
        A heading defines a unit when it starts with an id that resolves to it. A bold label
        does when, besides, it sits in the text of a heading's unit and its id starts with a
        digit or has a dot (`4b.`, `1.2`, `SR.2.1`, or `Layer k`): bold keys of reference lists,
        corrections and summaries (`- **BMS1**:`, `**E1**`) are not units, though a citation
        may still resolve to one."""
        if self._units is not None:
            return self._units
        rd = self.readme
        heads = self.heading_rows()
        head_lines = [no for no, _ in heads]
        level_of = dict(heads)

        def defines(no, label):
            own = own_label(label)
            if own is None:
                return None
            d = rd.find_definition(own[1], own[0] == "layer")
            return own if d is not None and d[0] == no else None   # else another line has the priority

        found: list[Unit] = []
        for no, kind, label, _rest in rd.rows:
            own = defines(no, label) if kind == "heading" else None
            if own:
                u = Unit(self, no, level_of[no], own, own[0], len(rd.lines), True, "heading")
                # a heading's text ends before the next heading of the same or a higher level
                for nxt, lvl in heads[bisect.bisect_right(head_lines, no):]:
                    if lvl <= u.level:
                        u.end = nxt - 1
                        break
                found.append(u)
        inside = [False] * (len(rd.lines) + 2)       # lines in the text of a heading's unit
        for u in found:
            inside[u.line + 1:u.end + 1] = [True] * (u.end - u.line)
        bold: list[Unit] = []
        for no, kind, label, _rest in rd.rows:
            if kind != "bold" or not inside[no]:
                continue
            own = defines(no, label)
            if own and (own[0] == "layer" or own[1][0].isdigit() or "." in own[1]):
                level = 7 + (0 if own[0] == "layer" else 1 + own[1].count("."))
                bold.append(Unit(self, no, level, own, own[0], len(rd.lines), True, "bold"))
        # a bold label's text ends before the next heading or the next bold label of the same or a
        # higher level
        for u in bold:
            i = bisect.bisect_right(head_lines, u.line)
            stop = [heads[i][0]] if i < len(heads) else []
            stop += [b.line for b in bold if b.line > u.line and b.level <= u.level][:1]
            if stop:
                u.end = min(stop) - 1
        found += bold
        # nesting: the spans nest, so the owner of a line is the innermost unit whose span holds it
        self.owner = [None] * (len(rd.lines) + 2)
        stack: list[Unit] = []
        by_line = {u.line: u for u in found}
        for line in range(1, len(rd.lines) + 1):
            while stack and stack[-1].end < line:
                stack.pop()
            u = by_line.get(line)
            if u is not None:
                if stack:
                    stack[-1].children.append(u)
                    u.parent = stack[-1]
                stack.append(u)
            self.owner[line] = stack[-1] if stack else None
        self._units = by_line
        return by_line

    def unit_at(self, line: int, how: str) -> Unit:
        """The unit defined at `line`: the structural one, or a unit found through a citation,
        whose text ends at the next heading of its level (for a heading), the next heading or
        bold label (for a bold label), the next numbered item (for an item of a numbered list),
        or the end of its paragraph. A line that names an id of its own (`unit_name`) has the span of that
        id's definition, whichever id reached it first: `1. **aux.** ...` is item 1, whether `§1.1.1` or
        `§aux` is read first. An item of a numbered list that names none is the whole item, even where an id
        reaches it as a paragraph: `1. ...` under `### Remarks` is one unit as `§1` and as `§Remarks.1`."""
        units = self.units()
        if line in units:
            return units[line]
        if line in self.extra:
            return self.extra[line]
        name = self.unit_name(Unit(self, line, 8, None, "section", line, False, ""))[0]
        d = self.readme.find_definition(name[1], name[0] == "layer") if name else None
        if d is not None and d[0] == line:
            how = d[3]
        elif name is None and how.startswith("paragraph") and NUMBERED.match(self.readme.lines[line - 1]):
            how = "enumerated"
        rd = self.readme
        lines = rd.lines
        self.row(line)
        heads, kinds = self._heads, self._kinds
        row = kinds.get(line, ("other", ""))
        level = heads.get(line, 7 if row[0] == "bold" else 8)
        own = own_label(row[1]) if row[0] != "other" else None
        end = len(lines)
        for no in range(line + 1, len(lines) + 1):
            text = lines[no - 1]
            kind = kinds.get(no, ("",))[0]
            if kind == "heading":
                if level <= 6 and heads[no] > level:
                    continue
                end = no - 1
                break
            if level <= 6:
                continue
            if kind == "bold" or no in units:
                end = no - 1
                break
            if how == "enumerated" and NUMBERED.match(text):
                end = no - 1
                break
            if how.startswith("paragraph") and (not text.strip() or LABELLED.match(text)):
                end = no - 1
                break
        u = Unit(self, line, level, None, "layer" if own and own[0] == "layer" else "section", end, False, how)
        self.extra[line] = u
        return u

    def row(self, line: int) -> tuple[str, str]:
        """(kind, label) of a line outside code fences: 'heading', 'bold' or 'other'."""
        if self._kinds is None:
            self._heads = dict(self.heading_rows())
            self._kinds = {no: (kind, label) for no, kind, label, _r in self.readme.rows}
        return self._kinds.get(line, ("other", ""))

    def leading(self) -> collections.Counter:
        """How many headings of the README start with each id."""
        if self._leading is None:
            owns = (own_label(label) for _no, kind, label, _r in self.readme.rows if kind == "heading")
            self._leading = collections.Counter(own for own in owns if own)
        return self._leading

    def unit_name(self, u: Unit) -> tuple[tuple[str, str] | None, str, list[str]]:
        """The unit's name as its README alone gives it, how it was found, and the other ids of
        its line (its aliases, which citations resolve through as well):
          'own'      the id its heading or label starts with, the id that labels its paragraph
                     (`2.2.3. Prove ...`), or for item n of the numbered list under the id P, `P.n`;
          'alias'    without a leading id, an id in the heading's parenthesis (`(3A, 3B)`: `3A`)
                     or before the colon of `Define X (3.2.1): ...`;
          'ordinal'  a leading id that another heading of the README has first, with no alias:
                     the id and its place among those headings (`GS4-2`);
        None when the line names no id that resolves to it. How the unit is cited plays no part,
        so a citation added or removed elsewhere never renames it."""
        rd = self.readme

        def here(ident: str, layer: bool = False) -> bool:
            d = rd.find_definition(ident, layer)
            return d is not None and d[0] == u.line

        kind, label = self.row(u.line)
        line = rd.lines[u.line - 1]
        if kind != "other":
            own = own_label(label)
            aliases = [c for c in dict.fromkeys(_paren_candidates(label))
                       if has_digit(c) and (own is None or c != own[1]) and here(c)]
            if own and here(own[1], own[0] == "layer"):
                return own, "own", aliases
            if aliases:
                return ("section", aliases[0]), "alias", aliases[1:]
            if own:
                same = [no for no, k, lab, _r in rd.rows if k == "heading" and own_label(lab) == own]
                place = same.index(u.line) + 1 if u.line in same else len(same) + 1
                return (own[0], f"{own[1]}-{place}"), "ordinal", []
            starts = [c for c in set(_start_candidates(label, PLAIN_LEAD, True))
                      | set(_start_candidates(label, KEYWORD_LEAD, False))
                      if has_digit(c) and c[-1].isalnum() and here(c)]
            if starts:
                return ("section", max(starts, key=lambda c: (len(c), c))), "own", []
        m = NUMBERED.match(line)
        if m:
            # item n of the numbered list under the id P: `P.n`, P being the heading above it (the
            # section) or else a label between that heading and the item, the nearest first
            labels = []
            for no, k, lab, _r in reversed([r for r in rd.rows if r[0] < u.line]):
                if k == "heading" or (k == "bold" and not NUMBERED.match(rd.lines[no - 1])):
                    labels.append(lab)
                if k == "heading":
                    break
            for lab in labels[-1:] + labels[:-1]:
                parents = [own_label(lab)[1]] if own_label(lab) else []
                parents += sorted((c for c in set(_start_candidates(lab, PLAIN_LEAD, True))
                                   if has_digit(c) and c[-1].isalnum()), key=lambda c: (-len(c), c))
                for parent in parents:
                    if here(f"{parent}.{m.group(1)}"):
                        return ("section", f"{parent}.{m.group(1)}"), "own", []
        if kind == "other":
            # a paragraph labelled by its id (`2.2.3. Prove ...`; a bare number is a list's own)
            for c in sorted(set(_paragraph_candidates(line)), key=lambda c: (-len(c), c)):
                if not c.isdigit() and here(c):
                    return ("section", c), "own", []
            for g in PAREN_COLON.finditer(line):
                if here(g.group(1)):
                    return ("section", g.group(1)), "alias", []
        else:
            # last, the word a heading or label starts with, if it resolves to the line
            starts = [c for c in set(_start_candidates(label, PLAIN_LEAD, True)) if c[-1:].isalnum() and here(c)]
            if starts:
                return ("section", max(starts, key=lambda c: (len(c), c))), "own", []
        return None, "", []

    def cited_ids(self) -> set[tuple[str, str]]:
        """Each (kind, id) that a citation of this README, read plainly or bare, resolves (`Tree.resolve`):
        the names and aliases of its units, each id of a range heading, each item `P.n` of a numbered list,
        and the ids of lines found only through a citation (`### Joined supplier (B1.1)`)."""
        rd = self.readme
        found = {c for bucket in rd.index().values() for c in bucket}
        for no, kind, label, _rest in rd.rows:
            if kind == "other":
                continue
            parents = {*_start_candidates(label, PLAIN_LEAD, True), *_start_candidates(label, KEYWORD_LEAD, False)}
            for line in rd.lines[no:]:
                if line.startswith("#"):
                    break
                m = NUMBERED.match(line)
                if m:
                    found.update(f"{p}.{m.group(1)}" for p in parents)
        return {(kind, ident) for ident in found for kind in ("section", "layer")
                if (kind == "section" or has_digit(ident))
                and any(Tree.resolve(self, kind, ident, bare) is not None for bare in (False, True))}

    def layer_of(self, u: Unit) -> Unit | None:
        """The layer whose text holds the unit: its nearest enclosing structural layer."""
        w = u.parent if u.structural else self.owner[u.line]
        while w is not None and w.kind != "layer":
            w = w.parent
        return w

    def layer_spans(self) -> list[tuple[int, int]]:
        """(line, last line) of every layer, in order: the structural layers and the lettered layer
        headings (`Layer A`, `layer_heading_id`), whose text runs to the next heading of the same or a
        higher level. The spans nest."""
        spans = {u.line: u.end for u in self.units().values() if u.kind == "layer"}
        heads = self.heading_rows()
        for i, (no, lvl) in enumerate(heads):
            ident = layer_heading_id(HEADING.match(self.readme.lines[no - 1]).group(2))
            if ident and not has_digit(ident) and no not in spans:
                spans[no] = next((nxt - 1 for nxt, nl in heads[i + 1:] if nl <= lvl), len(self.readme.lines))
        return sorted(spans.items())

    def contents(self, layer: Unit) -> list[Unit]:
        """The units a layer contains: the structural units in its text that no other layer in
        it holds (a layer nested in it stands for its own sections)."""
        out = []
        for v in self.units().values():
            if v is layer or not layer.line < v.line <= layer.end:
                continue
            w = v.parent
            while w is not None and w is not layer and w.line > layer.line and w.kind != "layer":
                w = w.parent
            if w is None or w is layer or w.line <= layer.line:
                out.append(v)
        return sorted(out, key=lambda v: v.line)

    def dependency_subsections(self) -> list[tuple[int, int, int, int]]:
        """(line, level, start, end) of every `Dependencies` subsection: the offsets of its text,
        from the line after its heading to the next heading of the same or a higher level."""
        if self._deps is None:
            rd = self.readme
            heads = self.heading_rows()
            self._deps = []
            for i, (no, lvl) in enumerate(heads):
                if HEADING.match(rd.lines[no - 1]).group(2).strip() != "Dependencies":
                    continue
                end = len(rd.lines)
                for nxt, nl in heads[i + 1:]:
                    if nl <= lvl:
                        end = nxt - 1
                        break
                start = rd.starts[no] if no < len(rd.lines) else len(rd.text)
                self._deps.append((no, lvl, start, max(start, rd.starts[end - 1] + len(rd.lines[end - 1]))))
        return self._deps

    def dependency_spans(self, layer: Unit) -> list[tuple[int, int]]:
        """The offsets of each `Dependencies` subsection in the text of a layer."""
        return [(a, b) for no, lvl, a, b in self.dependency_subsections()
                if layer.line < no <= layer.end and lvl > layer.level]


LABELLED = re.compile(r"\s*(?:[-*+]\s+)?§?[0-9A-Za-z][\w.\-]*[.:]\s+\S")


def own_label(label: str) -> tuple[str, str] | None:
    """The id a heading or bold label starts with: ('layer', k) for `Layer k`, ('section', id)
    for an id, or a keyword and an id (`Section 2.1`); None when it starts with neither."""
    for lead, kind in ((LAYER_LEAD, "layer"), (PLAIN_LEAD, "section"), (KEYWORD_LEAD, "section")):
        ids = [c for c in _start_candidates(label, lead, lead is PLAIN_LEAD) if has_digit(c) and c[-1].isalnum()]
        if ids:
            return kind, max(ids, key=len)
    return None


def layer_heading_id(label: str) -> str | None:
    """The id of a heading that starts with `Layer` and an id, numeric (the id `own_label` reads
    there) or lettered (`Layer A`, `Layer PD`, `Layer ALS.F`, `LETTERED_ID`), which `own_label` does
    not take, since no unit carries such an id; None for any other heading."""
    ids = [c for c in _start_candidates(label, LAYER_LEAD, False)
           if c[-1].isalnum() and is_id(c)]
    return max(ids, key=len) if ids else None


def read_tree(root: pathlib.Path) -> tuple[dict[str, Roadmap], dict[str, Roadmap], list[str]]:
    """Every roadmap under TauCetiRoadmap/ (any depth) and under Completed/, by name; the
    completed roadmaps whose name an active roadmap also has; and the problems met. Two active
    roadmaps, or two completed ones, of one name stop the generator: a citation could not tell
    them apart. A completed roadmap that shares its name with an active one is kept apart: the
    name means the active roadmap, and the completed one is consulted only for ids the active
    one does not define."""
    roadmaps: dict[str, Roadmap] = {}
    shadowed: dict[str, Roadmap] = {}
    problems: list[str] = []
    for top, completed in ((ROADMAP_DIR, False), (COMPLETED_DIR, True)):
        base = root / top
        if not base.is_dir():
            continue
        for path in sorted(base.rglob("README.md")):
            folder = path.parent
            if folder == base or not path.is_file():
                continue
            rel = folder.relative_to(root).as_posix()
            name = folder.name
            data = path.read_bytes()
            try:
                text = data.decode("utf-8")
            except UnicodeDecodeError as e:
                problems.append(f"{rel}/README.md is not valid UTF-8 ({e}); read with replacement characters")
                text = data.decode("utf-8", "replace")
            rm = Roadmap(name, folder.relative_to(base).parts[0], rel, text, completed)
            other = roadmaps.get(name) or shadowed.get(name)
            if other is not None and other.completed == completed:
                raise SystemExit(f"two roadmaps are named {name}: {other.rel} and {rel}; "
                                 "a citation could not tell them apart")
            if other is not None:
                shadowed[name] = rm
                problems.append(f"{rel} has the name of the active {other.rel}: citations of {name} are read "
                                "as the active roadmap's, except ids only the completed one defines")
                continue
            roadmaps[name] = rm
    return roadmaps, shadowed, problems


# --- references: citations, *Needs:* and *Prerequisites:* lines ----------------------------------

# a statement of dependency: `*Needs:*` or `*Prerequisites:*`, in italics or in bold, the label perhaps
# naming in a parenthesis what it is about, over a line break (`*Needs (dimension):*`)
LABEL_NOTE = r"(?:[ \t]+\((?:[^()\n]|\n(?![ \t]*\n))+\))?"
NEEDS_LABEL = re.compile(r"(?:\*(?:Needs|Prerequisites)" + LABEL_NOTE + r":\*|\*\*(?:Needs|Prerequisites)" + LABEL_NOTE
                         + r":\*\*)(?=\s|$)")
# searched with asides blanked out, so that a label's parenthesis is white space here
NEXT_LABEL = re.compile(r"\s\*{1,2}[A-Z][\w ’'-]{0,40}\s*:\*{1,2}")
BLOCK_START = re.compile(r"\s*(?:#|[-*+]\s|\d+\.\s|```|~~~|>|\|)")
# a line that opens with a label: bold (`**Checks.**`) or an italic word with a colon (`*Source:*`,
# `*Needs (dimension):*`, a `*Needs (` whose parenthesis goes on to the next line); a wrapped line of a
# list that opens with an italic title (`*Dagger spaces*;`) goes on
ITALIC_LABEL = r"\*[A-Z][\w ’'-]{0,40}(?:[ \t]+\([^()\n]*\))?:\*|\*(?:Needs|Prerequisites)[ \t]+\([^()\n]*$"
LINE_LABEL = re.compile(r"\s*(?:[-*+]\s+|\d+\.\s+)?(?:\*\*[^\s*]|" + ITALIC_LABEL + ")")
# Where a reading of local ids stopped by an outside name resumes: `;`, a blank line, the start
# of a list item, a table's row or cell, and the end of a sentence (a full stop followed by white space and a capital,
# `§`, a backtick, `*`, `(` or the end; never the full stop of an id such as `1.2`, nor that of an
# abbreviation such as `e.g.`)
STRETCH_BREAK = re.compile(r";|\||\n[ \t]*\n|\n(?=[ \t]*(?:[-*+]|\d+\.)\s|[ \t]*\|)")
FULL_STOP = re.compile(r"\.(?=\s+[A-Z§*(`\x00\x01\x03]|\s*$)")
ABBREVIATION = re.compile(r"(?<![\w.])(?:e\.g|i\.e|[cC]f|resp|Thm|Prop|Sect|Lem|Cor|Def|Rem|Ex|Eq|Ch|Fig"
                          r"|[vV]ol|pp?|[nN]o)$")
NEEDS_TOKEN = re.compile(r"(?P<sign>§§?|\bSections?\b)\s?|(?P<layer>\b[Ll]ayers?\b)"
                         r"|(?P<range>[ \t]*[–-][ \t]*)|(?P<sep>,|\band\b|\bor\b|&)"
                         r"|(?P<id>" + HYPH + "|" + SIGNED_TOK + r")|(?P<stop>\x00)|(?P<code>\x01)|(?P<link>\x03)"
                         r"|(?P<other>\S)")


def _masked(text: str) -> str:
    """`text` with spans in backticks and parenthesised asides blanked out, offsets kept."""
    text = re.sub(r"`[^`\n]*`", lambda m: " " * len(m.group(0)), text)
    prev = None
    while prev != text:
        prev = text
        text = re.sub(r"\([^()]*\)", lambda m: " " * len(m.group(0)), text)
    return text


def needs_spans(rd: Readme) -> list[tuple[int, int, int]]:
    """(line, start, end) of the text of every `*Needs:*` or `*Prerequisites:*` label outside
    code fences, as offsets in the README; a label may name what it is about in a parenthesis
    (`*Needs (dimension):*`), which may wrap to the next line. The text runs from the label to the end of its
    paragraph (a blank line, a heading, a line that opens with a bold or italic label, a list
    item, a fence, a quote or a table ends it), all its sentences, and is cut at the next label
    in the line (`*Lean:*`); a label in an aside in parentheses or in backticks does not cut it."""
    out = []
    lines, starts, text = rd.lines, rd.starts, rd.text
    for no, _kind, _label, _rest in rd.rows:
        line = lines[no - 1]
        if "*Needs" not in line and "*Prerequisites" not in line:
            continue
        pos, eol = starts[no - 1], starts[no - 1] + len(line)
        reach = starts[no] + len(lines[no]) if no < len(lines) else len(text)    # a label's note may wrap once
        while (m := NEEDS_LABEL.search(text, pos, reach)) is not None and m.start() < eol:
            pos = m.end()
            j = bisect.bisect_right(starts, m.end() - 1)        # the line the label ends on
            while j < len(lines) and lines[j].strip() and not BLOCK_START.match(lines[j]) \
                    and not LINE_LABEL.match(lines[j]):
                j += 1
            a = m.end()
            b = starts[j - 1] + len(lines[j - 1])
            found = NEXT_LABEL.search(_masked(rd.text[a:b]))
            out.append((no, a, a + found.start() if found else b))
    return out


# The cues that set a reference in a statement of dependency aside, so that it creates no need.
# They act on the reference they govern, never on the rest of its clause. This is a deliberate,
# closed list: a word that is not here sets nothing aside, however the sentence reads. A reference
# counts unless such a cue governs it.
ASIDE_CUES = {
    # a negation right before the reference (`no Layer 6 input`, `without using §0.16`,
    # `independently of §8.7`), the words in "skipped" passed over
    "negation": ("no", "not", "nor", "neither", "never", "without", r"independent(?:ly)?"),
    "skipped": ("the", "any", "a", "an", "of"),
    # a verb right before the reference, negated by the word before it (`does not consume Layer 6`)
    "negated verb": ("consumes?", "uses?", "using", "needs?", "requires?", "imports?", r"built\s+on"),
    # a predicate right after the reference (`Layer 0 is not needed`)
    "negated predicate": (r"(?:is|are|was|were)\s+not", r"(?:is|are)\s+never",
                          r"(?:is|are)\s+(?:unnecessary|unneeded)"),
    # the reference is the consumer: right after it a verb whose object is the present unit, perhaps
    # after `later` (`§§4.4 and 4.5 consume it`, `§5.1 later uses it`) ...
    "consumer verb": ("consumes?", "uses?", "needs?", "requires?", r"depends?\s+on", r"rel(?:y|ies)\s+on",
                      r"builds?\s+on", "imports?", "appl(?:y|ies)", "calls?", "invokes?", "speciali[sz]es?",
                      "extends?", "refines?"),
    "the present unit": ("it", "this", "them", "these", r"the\s+present"),
    # ... or a predicate saying it applies the present unit, perhaps after what of it is meant
    # (`R6's mixed-endpoint form is a later application`) ...
    "later application": (r"(?:is|are)\s+(?:an?\s+)?later\s+applications?",),
    # ... or before it a phrase naming what follows a consumer (`used by §§4.4 and 4.5`): the list of
    # references that follows the phrase, up to a reference that opens a statement of its own
    "consumer phrase": (r"consumed\s+by", r"used\s+by", r"needed\s+by", r"required\s+by", r"imported\s+by",
                        r"cited\s+by", r"feeds(?:\s+into)?", "serves", r"consumers?\s*:", "downstream",
                        r"(?:applied|used)\s+later\s+(?:in|by)", r"later\s+applications?\s+in",
                        # an order (`M1.A precedes M2.B`): what follows comes later, so it is the consumer
                        r"precedes?"),
    "opens a statement": ("consumes?", "uses?", "needs?", "requires?", "feeds", "serves", "supplies", "provides",
                          "gives", "states", "proves", "owns", "is", "are", "was", "were", "has", "have"),
}


def _cue(words) -> str:
    return r"(?:" + "|".join(words) + r")"


SIGN_BEFORE = r"(?:§§?\s?|\bSections?\s+|\b[Ll]ayers?\s+)?"     # between a cue and an id of its own roadmap
NEGATED_BEFORE = re.compile(r"(?:\b" + _cue(ASIDE_CUES["negation"]) + r"(?:\s+" + _cue(ASIDE_CUES["negated verb"])
                            + r")?|\b(?:not|without)\s+" + _cue(ASIDE_CUES["negated verb"]) + r")(?:\s+"
                            + _cue(ASIDE_CUES["skipped"]) + r")*\s*" + SIGN_BEFORE + "$", re.I)
NEGATED_AFTER = re.compile(r"\s*" + _cue(ASIDE_CUES["negated predicate"]) + r"\b", re.I)
CONSUMER_AFTER = re.compile(r"\s*,?\s*(?:later\s+)?" + _cue(ASIDE_CUES["consumer verb"]) + r"\s+"
                            + _cue(ASIDE_CUES["the present unit"]) + r"\b"
                            + r"|(?:['’]s\b[^.;,()]{0,60}?)?\s*" + _cue(ASIDE_CUES["later application"]) + r"\b", re.I)
CONSUMER_PHRASE = re.compile(r"\b" + _cue(ASIDE_CUES["consumer phrase"]) + r"(?!\w)", re.I)
# after a lettered id continuing a list after a lone comma, a word that makes it a word of the sentence
# (`Layers 3 and 9, PD spaces`): any lower-case word but a joiner, a preposition and the words of the cues
# after a reference (after `and` or `or` the list goes on: `Layers A and D supply`)
LETTERED_IN_PROSE = re.compile(r"[ \t]+(?!(?:and|or|of|is|are|was|were|for|in|to|as|"
                               + "|".join(ASIDE_CUES["consumer verb"]) + r")\b)[a-z]")
OPENS_STATEMENT = re.compile(r"\s*" + _cue(ASIDE_CUES["opens a statement"]) + r"\b", re.I)
LIST_GAP = re.compile(r"[\s,]*(?:(?:and|or|&)[\s,]*)?" + SIGN_BEFORE)    # what joins the references of a list

# Words capitalised only because they open a sentence or an entry: after one of these the reading of
# local ids goes on (any other capitalised word is taken for an outside name and stops it). A
# closed list.
SENTENCE_OPENERS = frozenset((
    "The", "This", "These", "Those", "That", "It", "Its", "For", "From", "In", "On", "With", "Within",
    "Uses", "Use", "Using", "Also", "And", "Only", "All", "Each", "Every", "Both", "Here", "See", "As", "By",
    "At", "To", "When", "Where", "If", "Any", "Some", "Then", "Thus", "Hence", "There", "Their", "Our", "We",
    "Together", "Via", "Over", "Under", "After", "Before", "Once", "While", "Since", "But", "Or",
))
LIBRARIES = frozenset(("Mathlib", "Tau"))       # `Tau Ceti`: what follows them is theirs, as for a roadmap
# a word that a number of a paper or a book follows (`equations (2.14)`, `pp. 4–5`, `arXiv:0912.0830`)
SOURCE_LOCATOR = re.compile(r"(?:theorems?|thms?|lemmas?|lemmata|propositions?|props?|corollar(?:y|ies)|cors?"
                            r"|definitions?|defs?|remarks?|examples?|exercises?|conjectures?|chapters?|chs?"
                            r"|equations?|eqs?|pp?|pages?|vols?|lines?|tags?|arxiv)", re.I)
# after a capitalised word, an id or a sign: the word is a source's or a roadmap's name (`Kato §9.1`)
REFERENCE_AFTER = re.compile(r"[ \t]+(?:§|(?:Sections?|Layers?)[ \t]+\w|(?=[0-9A-Za-z.]*\d)[0-9A-Za-z][\w.]*(?!\w))")
# after a key of a source, its locator (`CDL2021 Theorem 5.11.4`, `AT09 §1.1`)
SOURCE_KEY_AFTER = re.compile(r"[ \t]+(?:§|(?:" + SOURCE_LOCATOR.pattern + r")\b)", re.I)
ASIDE_SPAN = re.compile(r"\((?:[^()\n]|\n(?![ \t]*\n))*\)")  # an aside, over a line break but not a paragraph
ITALIC = re.compile(r"(?<!\*)\*(?!\*)(?:[^*\n]|\n(?![ \t]*\n))+?(?<!\*)\*(?!\*)")


class Clause:
    """A stretch of a statement of dependency between two boundaries (`;`, the end of a sentence,
    a list item, a table's row or cell, a blank line): its offsets in the README, the number of
    the sentence it is in, the ids of its own roadmap it names as (kind, id, start of a range or
    None, offset), and `aside`: the references set aside, by the offset where each begins, with
    the rule ('negation' or 'consumer') and the words of the cue; `tentative`, the offsets of the ids
    read past a capitalised word (`clause_ids`); `links`, the links to its own sections that it reads
    (`Link`), whose ids are among `ids`."""

    __slots__ = ("start", "end", "sentence", "ids", "aside", "tentative", "links")

    def __init__(self, start, end, sentence, ids, aside, tentative=frozenset(), links=()):
        self.start, self.end, self.sentence, self.ids, self.aside = start, end, sentence, ids, aside
        self.tentative, self.links = tentative, links


def _blank(m: re.Match) -> str:
    return " " * len(m.group(0))


# what joins two references of one list: commas, a joining word, another roadmap's name, a sign
REF_JOIN = re.compile(r"[\s,*]*(?:(?P<word>and|or|&)\s+)?(?:[A-Z][\w-]*\s+)?(?:§§?\s?|Sections?\s+|[Ll]ayers?\s+)?")
GAP_ASIDE = re.compile(r"\([^()]*\)|[()]")
SECTION_ID = r"(?=[0-9A-Za-z.]*\d)[0-9A-Za-z](?:[0-9A-Za-z.]*[0-9A-Za-z])?" + COLON
SECTION_RUN = re.compile(r"(?:§§?|\bSections?\b)\s?" + SECTION_ID + r"(?:\s*(?:,|\band\b|\bor\b|&|–|-)\s*(?:§\s?)?"
                         + SECTION_ID + ")*")
SAYS_MORE = re.compile(r"\b(?!(?:and|or)\b)\w")       # a word, other than one that joins a list


def ref_lists(text: str, refs: list) -> list[tuple[list, bool]]:
    """The lists that `refs` (by position) form in `text`: references joined by `REF_JOIN`, an aside
    between them passed over, the members of a range one list; with whether `or` joins two of them."""
    out: list[list] = []
    end = 0
    for r in sorted(refs, key=lambda r: r.span):
        a, b = r.span
        if out:
            m = None if a < end else REF_JOIN.fullmatch(GAP_ASIDE.sub(" ", text[end:a]))
            if a < end or m is not None:
                out[-1][0].append(r)
                out[-1][1] = out[-1][1] or (m is not None and m.group("word") == "or")
                end = max(end, b)
                continue
        out.append([[r], False])
        end = b
    return [(rs, alt) for rs, alt in out]


def held_reason(text: str) -> str:
    """A `held:` clause's text: the worker reads the last parenthesis of an item as its clauses."""
    return " ".join(re.sub(r"[();]", " ", text).split())


# a title in italics (`*Dagger spaces*`), whose capitalised words are not a stop; a star against a word
# character (`MU_*MU`, `P_*`) opens or closes none
TITLE = re.compile(r"(?<![\w*])\*(?=[^\s*])(?:[^*\n]|\n(?![ \t]*\n))+?(?<=[^\s*])\*(?![\w*])")


# a parenthesis that names only ids: as on the line, signs and ids joined by `,`, `;`, `and`, `or`, `&` or a
# dash, when the first id has its sign (`(§2.1, or §2.4)`, `(Layers 8 or 9)`, `(§§3.1–4.1, or Layers B–D)`):
# lettered layer ids go on a run after `Layers` (`(Layers B, C)`), after `Layer` only past a dash or a joining
# word, so that `(Layer 9, A)` stays an aside; otherwise ids each with a digit or after `Layer`, joined by `,`,
# `;`, `and`, `&` or a dash (`(2.5)`, `(AL.3.1.1; 2.3)`); `(1 or 8)`, `(1-T)`, `(§9.1, GRH)` are asides
# `\x02` fills what a link was longer than the id that stands for it (`statement_clauses`)
_PNUM = r"(?:[A-Z]{1,4}(?:\.[A-Z]+)*\.?)?\d+[A-Za-z]?(?:\.\d+[a-z]?)*" + COLON + r"\x02*"
_PID = r"(?:(?:§§?[ \t]?|(?:Sections?|Layers?)[ \t]+)?" + _PNUM + r"|Layers?[ \t]+" + LETTERED_ID + ")"
_LID = r"(?:" + _PNUM + "|" + LETTERED_ID + ")"
_ANY_SEP = r"[ \t]*(?:,(?:[ \t]*(?:and|or)\b)?|;|–|-|\b(?:and|or)\b|&)[ \t]*"
_JOIN_SEP = r"[ \t]*(?:,[ \t]*(?:and|or)\b|–|-|\b(?:and|or)\b|&)[ \t]*"
_LAYERS_RUN = r"Layers[ \t]+" + _LID + r"(?:" + _ANY_SEP + r"(?:Layers?[ \t]+)?" + _LID + ")*"
_LAYER_RUN = (r"Layer[ \t]+" + _LID + r"(?:" + _JOIN_SEP + r"(?:Layers?[ \t]+)?" + _LID + "|" + _ANY_SEP
              + r"(?:Layers?[ \t]+" + _LID + "|" + _PNUM + "))*")
_SIGNED = r"(?:" + _LAYERS_RUN + "|" + _LAYER_RUN + r"|(?:§§?[ \t]?|Sections?[ \t]+)" + _PNUM + ")"
ID_PAREN = re.compile(r"\((" + _SIGNED + "(?:" + _ANY_SEP + "(?:" + _SIGNED + "|" + _PNUM + "))*|" + _PID
                      + r"(?:[ \t]*(?:,|;|–|-|\band\b|&)[ \t]*" + _PID + r")*)\)")


def _unwrap(m: re.Match) -> str:
    return " " + m.group(1) + " "


def _prepared(text: str, names: set[str]) -> str:
    """`text` as the reader of local ids sees it, offsets kept: a span in backticks becomes a stop
    (a roadmap's name) or a mark that is passed over (a Lean name), an aside in parentheses is
    blanked out, and a bracketed source key or a parenthesis left open becomes a stop."""
    def code(m: re.Match) -> str:
        inner = m.group(1).strip()
        if "." in inner and _bare_ok(inner.lstrip("§")):
            return " " + m.group(1) + " "             # an id in code font (`C0.16`) is an id
        name = re.split(r"[/.]", inner)[-1] in names
        return ("\x00" if name else "\x01") + " " * (len(m.group(0)) - 1)
    text = re.sub(r"`([^`]*)`", code, text)
    text = TITLE.sub(_blank, text)
    prev = None
    while prev != text:
        prev = text
        text = ID_PAREN.sub(_unwrap, text)
        text = ASIDE_SPAN.sub(_blank, text)
    return re.sub(r"\[[^\]\n]*\]|[()]", lambda m: "\x00" + " " * (len(m.group(0)) - 1), text)


def _cue_text(text: str) -> str:
    """The words a clause says itself, offsets kept: spans in backticks, asides in parentheses and
    titles in italics (`*Interpolation does not determine ...*`) are blanked out."""
    text = re.sub(r"`[^`]*`", _blank, text)
    prev = None
    while prev != text:
        prev = text
        text = ASIDE_SPAN.sub(_blank, text)
    return ITALIC.sub(_blank, text)


# what joins the two ends of a range when one of them is a link; before a link, the id that begins its range; and,
# after one, the id that ends it
RANGE_GAP = re.compile(r"\s*(?:–|--?)\s*(?:§§?\s?|Sections?\s+|[Ll]ayers?\s+)?")
RANGE_START = re.compile(r"(?:(?P<sign>§§?\s?|\bSections?\s+)|(?P<layer>\b[Ll]ayers?\s+)|(?<![\w.-]))"
                         r"(?P<id>" + HYPH + "|" + SIGNED_TOK + r")(?=(?P<space>\s*))" + RANGE_GAP.pattern + "$")
RANGE_END = re.compile(r"\s*(?:–|--?)(?P<space>\s*)(?:(?P<sign>§§?\s?|Sections?\s+)|(?P<layer>[Ll]ayers?\s+))?"
                       r"(?P<id>" + HYPH + "|" + SIGNED_TOK + r")(?![\w-])")
# before a number with no sign, the rest of its list of layers (`Layers 1 (§1.1), 2`); and, before an id, the word that
# makes it a source's, right before it or before its list (`Kato §9.1`, `Kato §§9.1, 9.2`, `Theorem 9.1`)
IN_LAYERS = re.compile(r"\b[Ll]ayers?\s+(?:(?:and\b|or\b|[,&–-]|§§?|" + _LID + r"(?!\w))\s*)*$")
IN_SOURCE = re.compile(r"(?:(?<![\w.-])(?P<word>[^\W\d_][\w'’-]*)\.?|\x00)\s+(?P<list>(?:§§?\s?|Sections?\s+)?(?:"
                       + _LID + r"\s*(?:,(?:\s*(?:and|or)\b)?|–|-|\b(?:and|or)\b|&)\s*)+)?$")
# after a number with no dot in a list that a link opens, what makes it a number of the sentence: a hyphen and a
# letter (`2-adic`), a noun in the plural (`3 lemmas`) or a sign of a formula (`2 × 2`)
NUMBER_IN_PROSE = re.compile(r"[-‐‑][^\W\d_]|\s*[×·^=<>≤≥≠≈+−%]|\s+(?!(?:as|is|was|has|does|this|its|thus|across"
                             r"|towards|enters|gives|proves|provides|supplies|"
                             + "|".join(ASIDE_CUES["consumer verb"]) + r")\b)[a-z]+s\b")


def goes_on(text: str, end: int, ident: str, last: str, own: re.Pattern | None, layers: bool = False) -> bool:
    """Whether `ident`, which ends at `end` of `text` and has no sign, goes on from the id `last` in a list or range
    that a link opens: a label of the README's own; an id with a dot (`1.3`, `R12.5`); one with the letters of `last`
    (`R5` after `R3.7`; not `K3` after `1.1`); a number with no dot when `last` has none either or the list names a
    layer (`layers`: `[Layer 1](#…), 2 (§2.1) and 3`; not `2` after `[§1.1](#…)`), unless it is one of the sentence
    (`NUMBER_IN_PROSE`) or a year."""
    letters = prefix(ident)
    if own and own.fullmatch(ident) or letters and letters == prefix(last):
        return True
    if "." in ident or letters:
        return "." in ident and _bare_ok(ident)
    return (layers or "." not in last and not prefix(last)) and len(ident) < 4 \
        and not NUMBER_IN_PROSE.match(text, end)


def _is_end(m: re.Match, text: str, last: str, own: re.Pattern | None) -> bool:
    """Whether the id of `m`, next to a dash and a link whose id there is `last`, is the other end of a range: it has
    a sign, goes on from `last` (`goes_on`) or, with no space at the dash, has as many parts as `last`."""
    ident = m.group("id")
    return has_digit(ident) and bool(m.group("sign") or m.group("layer") or goes_on(text, m.end("id"), ident, last, own)
                                     or not m.group("space") and ident.count(".") == last.count("."))


def range_start(text: str, start: int, stop: int, first: str, own: re.Pattern | None) -> re.Match | None:
    """The match (`RANGE_START`) of an id that begins the range ended by a link, whose first id is `first` and which
    begins at `stop`, in a clause that begins at `start`: right before a dash and the link (`_is_end`:
    `§1.1–[§1.3](#…)`). A dash with a space before it (`§1.1 – [§1.3](#…)`) may be one of the sentence: there a whole
    number needs a sign or a list of layers (not `in degree 2 – [Layer 4](#…)`), and an id right after a source's name
    or a word such as `Theorem` is the source's (`Kato §9.1 – [§1.3](#…)`)."""
    m = RANGE_START.search(text, start, stop)
    if not m or not _is_end(m, text, first, own):
        return None
    if not m.group("space") or m.group("layer"):
        return m
    signed = m.group("sign") is not None
    if not signed and m.group("id").isdigit():
        return m if IN_LAYERS.search(text, start, m.start()) else None
    source = IN_SOURCE.search(text, start, m.start())
    # an id with its sign after a source's list is the README's own (`Kato §9.1, §1.1 –`); a library has no sections
    if not source or signed and (source.group("list") or source.group("word") in ("Mathlib", "Ceti")):
        return m
    word = source.group("word")                 # None after a key in brackets (`[HB] §9.1`)
    theirs = word is None or SOURCE_LOCATOR.fullmatch(word) or word[0].isupper() and word not in SENTENCE_OPENERS \
        and word not in ("Section", "Sections", "Layer", "Layers")
    return None if theirs else m


def range_end(text: str, pos: int, stop: int, last: str, own: re.Pattern | None) -> re.Match | None:
    """The match (`RANGE_END`) of an id that ends the range begun by a link, whose last id is `last` and which ends
    at `pos` (`_is_end`: `[§1.1](#…)–1.3`, `[Layer 1](#…)–3`; not `[Layer 1](#…) – 3 lemmas`)."""
    m = RANGE_END.match(text, pos, stop)
    return m if m and _is_end(m, text, last, own) else None


def clause_ids(part: str, names: set[str], after_of: re.Pattern | None = None, tentative: set[int] | None = None,
               own: re.Pattern | None = None,
               links: dict[int, tuple[str, str, bool]] | None = None) -> list[tuple[str, str, str | None, int]]:
    """The ids of the README's own roadmap that one clause names, as (kind, id, start of a range or
    None, offset in the clause). An id counts when it follows `§`, `§§`, `Section`, `Layer` or
    `Layers` (directly or through a list) or reads as a section id on its own (`1.2`, `2.4a`,
    `D4.3`, or one of the README's own labels, `own`: `V4.Core`); a layer id may be lettered (`Layer A`,
    `Layers 8 and PD`, `Layers A–C`). Reading stops,
    for the rest of the clause, at a roadmap's name (the citation reader reads another roadmap's
    ids), at a library's (`Mathlib`, `Tau Ceti`), at a stop of `_prepared`, and at any other
    capitalised word that is not an ordinary sentence opener (`SENTENCE_OPENERS`) nor a lettered
    layer id in a list of layers when an id or a sign follows it (`Kato §9.1`, `AM §1.6`, `Theorem
    4.3`). Such a word followed by anything else (an author, a book, a name in a term: `Peterson,
    §5.2`, `Néron models §3.5`, `von Neumann algebra`) locates what follows it: the ids after it are not
    read up to a separator right after a word (`the von Neumann algebra above, 1.2`), and past it,
    likewise, the ids after a word of a source (`equations (2.14)`, `pp. 4–5`, `arXiv:0912.0830`,
    `SOURCE_LOCATOR`). The offsets of the ids past such a word, read or not, are added to `tentative`. Past a
    sentence opener only an id after a sign (`§`, `Section`, `Layer`) is read, since a bare id there
    is as often the subject of the sentence as a need. The ids right before `of Name` (`§3.4 of Name`, `§§3.4 and 3.5 of Name`), Name a roadmap's name
    by `of_name` (`after_of`), are not its own; before `of` and any other word (`§3.4 of Theorem 3`)
    they are. A link to a section (`\x03`; `links`, by its offset: the kind of its id, that id, and whether its
    text says `Layer`) is read as an id with its sign, wherever it stands: the list that goes on from it is read to its
    end, also past a sentence opener, a name or a stop before the link, and is not `tentative`; then the reading is
    what it was before the link. In that list an id without a sign must go on from the one before (`goes_on`: `1.3`
    after `[§1.1](#…)`, not the number of `2-adic` or `3 lemmas`), up to an id with its sign, after which the list is
    read as any other, or, past a name or a stop, up to the end. The link's own id and the ranges it begins or ends
    are left to `linked_ids`; after a link and a dash an id without a sign is read only as the end of a range
    (`range_end`)."""
    out = []
    kind, mode, prev_id, rng = "section", None, None, False
    run: list[tuple[str, str, str | None, int]] = []      # the ids of the list being read
    opened = False                        # past a sentence opener, only an id after a sign is read
    located = worded = past_capital = False   # in what a capitalised word locates; right after a word there;
                                              # past such a word
    after = None                          # what the next id follows: "sign", "comma", "sep", "or", "range",
                                          # "spaced range"
    stopped = False                       # past a stop, where only a list that a link opens is read
    outside = None                        # in a list that a link opens, `opened` to `stopped` as they were before it
    last = reach = None                   # "link" right after a link, "dash" after a dash there; the end of the range
                                          # that the link begins (`range_end`)
    strict = False                        # in the list that a link opens, where an id without a sign must go on from
                                          # the one before (`goes_on`)
    layers = False                        # whether the list being read names a layer
    for t in NEEDS_TOKEN.finditer(part):
        g = t.lastgroup
        if g == "code":
            continue
        layers = g == "layer" or layers and mode is not None
        if g == "link":
            out += run
            run = []
            outside = outside or (opened, located, worded, past_capital, stopped)
            opened = located = worded = past_capital = stopped = False
            kind, prev_id, named = links[t.start()]
            layers = layers or named
            mode, rng, after, last = "layer" if kind == "layer" else "sign", False, None, "link"
            reach, strict = range_end(part, t.end(), len(part), prev_id, own), True
            continue
        past_link, last = last, "dash" if last and g == "range" else None     # `--` is two dashes
        if g == "id":
            tok = t.group("id").rstrip(".")
            signed = after == "sign"
            # with no separator before it, only an id with a dot goes on (`[Layer 2](#…) (2.1)`, not `[§1.1](#…) (2)`)
            on = signed or not strict or (after or "." in tok) and (after == "range" or goes_on(
                part, t.start() + len(tok), tok, prev_id or "", own, layers))
            if mode == "layer" and "." in tok and has_digit(tok) and (after == "or" or strict and after in (
                    "comma", "sep", None) and "." not in prev_id):
                # `Layer 1 or 3.1–9.1`, `[Layer 1](#…), 3.1–9.1`: a section id ends the list of layers
                out += run
                run, kind, mode, prev_id, after = [], "section", "sign" if strict else None, None, None
            # a lettered layer id in a list of layers: right after `Layer`, a separator or an unspaced dash, and
            # after a separator not a word of the sentence (`Layer 9 PD duality`, `Layer 9 – A priori`)
            lettered = LETTERED_ID_RE.match(part, t.start()) if mode == "layer" and tok not in names and after in (
                "sign", "range", "comma", "sep", "or") else None
            lettered = lettered is not None and lettered.end() == t.start() + len(tok) and not (
                (after == "comma" or strict and not signed) and LETTERED_IN_PROSE.match(part, lettered.end())
                or strict and not signed and REFERENCE_AFTER.match(part, lettered.end()))
            after = None
            name = not lettered and (tok in names or tok in LIBRARIES)
            bare = _bare_ok(tok) or own is not None and own.fullmatch(tok)
            theirs = tok == "of" and after_of and after_of.match(part, len(part[:t.start()].rstrip(" \t")))
        # the list that a link opened ends at a word, a name, a stop or an id that is none of its ids
        if outside and not (g in ("sign", "layer", "range", "sep") or g == "id" and not name and (
                lettered or has_digit(tok) and (mode is not None or bare) and (
                    reach and t.start() == reach.start("id") if past_link == "dash" else on))):
            if not (g == "id" and theirs):
                out += run
            run, kind, mode, prev_id, rng = [], "section", None, None, False
            (opened, located, worded, past_capital, stopped), outside, strict = outside, None, False
        elif outside and g in ("sign", "layer"):
            strict = outside[1] or outside[4]
        if stopped:
            continue
        if located and g in ("sign", "layer", "range"):
            worded = False
            continue
        if located and g == "sep":
            if not worded:
                continue
            located = False
        if g in ("sign", "layer"):
            out += run
            run = []
            kind, mode = ("section", "sign") if g == "sign" else ("layer", "layer")
            prev_id, rng, after = None, False, "sign"
        elif g == "range":
            rng = prev_id is not None and not past_link
            after = "range" if t.group(0).strip() == t.group(0) else "spaced range"
        elif g == "sep":
            rng = False
            after = {"or": "or", ",": "comma"}.get(t.group(0), "sep")
            if prev_id is None:               # a sign with no id after it (`the layer, 1.4`) governs nothing
                kind, mode = "section", None
        elif g == "id":
            if name:
                stopped = True
                continue
            word = not lettered and not has_digit(tok)
            capital = word and tok[0].isupper() and tok not in ("Layer", "Layers") and tok not in SENTENCE_OPENERS
            if capital and REFERENCE_AFTER.match(part, t.end()):
                stopped = True
                continue
            if capital or word and past_capital and SOURCE_LOCATOR.fullmatch(tok):
                out += run
                run, kind, mode, prev_id, rng = [], "section", None, None, False
                located, worded, past_capital = True, False, True
                continue
            if located and (word or _bare_ok(tok) or own is None or not own.fullmatch(tok)):
                worded = word
                if tentative is not None and not word:
                    tentative.add(t.start())
                continue
            located = False                       # a label of the README's own (`V4.Core`) locates nothing
            if past_capital and mode is None and SOURCE_KEY_AFTER.match(part, t.end()):
                located, worded = True, False
                continue
            opened = opened or tok in SENTENCE_OPENERS
            if lettered or has_digit(tok) and (mode is not None or (bare and not opened)):
                run.append((kind, tok, prev_id if rng else None, t.start()))
                prev_id = tok
                if past_capital and tentative is not None:
                    tentative.add(t.start())
            else:
                if theirs:
                    run = []                      # `§3.4 of Name`: the list is the other roadmap's
                out += run
                run = []
                kind, mode, prev_id = "section", None, None
            rng = False
        elif g == "stop":
            stopped = True
        elif located:
            worded = True
        else:
            out += run
            run = []
            kind, mode, prev_id, rng = "section", None, None, False
    return out + run


def linked_ids(prepared: str, base: int, start: int, stop: int, ids: list, links: list[Link], tentative: set[int],
               foreign, own: re.Pattern | None, defined) -> tuple[list, dict[int, int]]:
    """The ids of a clause from `start` to `stop`: `ids`, those it names itself (`clause_ids`), and those of its
    `links`, in order; and where each ends, for a link's id the link. Offsets are in the README, `prepared`
    beginning at `base`. A link and a link or an id with only a dash between them, and perhaps a sign after it
    (`[§1.1](#…)–[§1.3](#…)`, `[§1.1](#…)–1.3`, `§§1.1–[1.3](#…)`), are the ends of a range, as two ids are. The id is
    found by `range_start` or `range_end` also where the clause reads none (`Mathlib groups, §1.1–[§1.3](#…)`) or reads
    the ids after it as another roadmap's (`[§1.1](#…)–1.2 and 1.3 of Name`), but not when it is another roadmap's
    itself (`foreign`), nor, with a space before the dash, when a name locates it (`tentative`) and the README has no
    such id (`defined`: `Peterson, §5.2 – [§1.3](#…)`). An end of such a range is not `tentative`."""
    ids, ends = list(ids), {at: at + len(i) for _k, i, _r, at in ids}
    for link in links:
        for m in (range_start(prepared, start - base, link.start - base, link.id, own),
                  range_end(prepared, link.end - base, stop - base, link.id, own)):
            if m and (at := base + m.start("id")) not in ends and not foreign(at, base + m.end("id")) and not (
                    m.group("space") and at in tentative and not defined(m.group("id"), m.group("layer") is not None)):
                ids.append(("layer" if m.group("layer") else "section" if m.group("sign") else link.kind,
                            m.group("id"), None, at))
                ends[at] = base + m.end("id")
        ids.append((link.kind, link.id, None, link.start))
        ends[link.start] = link.end
    begins = {link.start for link in links}
    ids.sort(key=lambda x: x[3])
    for n in range(1, len(ids)):
        (_k, first, _r, p), (kind, ident, start, q) = ids[n - 1], ids[n]
        if start is None and (p in begins or q in begins) \
                and RANGE_GAP.fullmatch(prepared, ends[p] - base, q - base):
            ids[n] = (kind, ident, first, q)
            tentative -= {p, q}
    return ids, ends


def statement_clauses(text: str, a: int, b: int, names: set[str], cites: list[tuple[int, int]],
                      after_of: re.Pattern | None = None, own: re.Pattern | None = None,
                      links: list[Link] = (), defined=lambda ident, layer: None) -> list[Clause]:
    """The clauses of the statement of dependency `text[a:b]` (a `*Needs:*` or `*Prerequisites:*`
    paragraph, or a `Dependencies` subsection), `cites` being the sorted (start, end) offsets of
    the citations of other roadmaps (from the name to the last id). References joined only by
    `,`, `and` or `or` form a list. A list is set aside, so that it creates no need, when a
    negation governs it from the left (`no Layer 6 input`, `does not consume Layer 6`, `without
    using §0.16`), when a negated predicate follows it (`Layer 0 is not needed`), or when it is
    the consumer: a verb with the present unit for object follows it (`§§4.4 and 4.5 consume it`),
    or it follows a consumer phrase (`used by §§4.4 and 4.5`, `D0.16 feeds D0.22`). `ASIDE_CUES`
    lists the words; what they do not govern counts. A range of its own roadmap's ids (`Layers 3–6`,
    `§§2.1–2.4`) is one reference, from its first end to its last: a cue governs it whole, both ends
    and the ids between them, as it governs a citation's range. A link to a section of the README itself
    (`links`, in order) is a reference where an id with its sign would be one, whatever name stands before it, opens
    a list as such an id does (`clause_ids`), and is an end of a range where an id would be one (`linked_ids`);
    `defined` gives what the README defines at an id, a layer's or a section's, or None."""
    seg = words = text[a:b]
    for link in links:
        s, e = link.start - a, link.end - a
        seg = seg[:s] + ("§0" + "\x02" * (e - s - 2) if e - s > 1 else "0") + seg[e:]
        words = words[:s] + " " * (e - s) + words[e:]
    prepared, words = _prepared(seg, names), _cue_text(words)
    links = [link for link in links if prepared[link.start - a] in "§0"]
    for link in links:
        s, e = link.start - a, link.end - a
        prepared = prepared[:s] + "\x03" + " " * (e - s - 1) + prepared[e:]

    def foreign(p: int, q: int) -> bool:
        """Whether the id at [p, q) is another roadmap's: a citation holds it, or `of Name` follows it."""
        i = bisect.bisect_left(cites, (q, -1))
        return any(e > p for _s, e in cites[max(0, i - 8):i]) or bool(after_of and after_of.match(prepared, q - a))
    pieces, sentence, pos = [], 0, 0
    for brk in [*STRETCH_BREAK.finditer(prepared), None]:
        end = brk.start() if brk else len(prepared)
        start = pos
        for stop in FULL_STOP.finditer(prepared, pos, end):
            if not ABBREVIATION.search(prepared, 0, stop.start()):
                pieces.append((start, stop.start(), sentence))
                start, sentence = stop.end(), sentence + 1
        pieces.append((start, end, sentence))
        if brk:
            pos = brk.end()
            sentence += brk.group(0) not in (";", "|")    # `;` divides a sentence, it does not end it
    out = []
    for start, end, sentence in pieces:
        past: set[int] = set()
        inside = [link for link in links if a + start <= link.start < a + end]
        lasts = {link.start - a - start: (link.kind, link.id, link.layer) for link in inside}
        ids = [(k, i, r, a + start + off)
               for k, i, r, off in clause_ids(prepared[start:end], names, after_of, past, own, lasts)]
        past = {a + start + off for off in past}
        ids, ends = linked_ids(prepared, a, a + start, a + end, ids, inside, past, foreign, own, defined)
        lo = bisect.bisect_left(cites, (a + start, -1))
        hi = bisect.bisect_left(cites, (a + end, -1))
        # a range is one reference from its first end to its last; its last end (where the ids between
        # the ends are read too) takes the cue found for the range
        spans: list[tuple[int, int]] = []
        joined: dict[int, int] = {}              # the offset of a range's last end -> that of its first
        for n, (_k, _i, r, p) in enumerate(ids):
            s, e = p - a - start, ends[p] - a - start
            if r is not None and n and ids[n - 1][1] == r:
                joined[s] = spans[-1][0]
                spans[-1] = (spans[-1][0], e)
            else:
                spans.append((s, e))
        refs = sorted({(p - a - start, e - a - start) for p, e in cites[lo:hi]} | set(spans))
        said = words[start:end]
        aside: dict[int, tuple[str, str]] = {}
        # the lists: references joined only by `,`, `and`, `or`
        lists, current = [], []
        for ref in refs:
            if current and not LIST_GAP.fullmatch(said[current[-1][1]:ref[0]]):
                lists.append(current)
                current = []
            current.append(ref)
        if current:
            lists.append(current)
        for group in lists:
            first, last = group[0][0], max(e for _s, e in group)
            cue = (NEGATED_BEFORE.search(said, 0, first), NEGATED_AFTER.match(said, last),
                   CONSUMER_AFTER.match(said, last))
            rule = "negation" if cue[0] or cue[1] else "consumer" if cue[2] else None
            if rule:
                found = next(c for c in cue if c)
                for ref in group:
                    aside[a + start + ref[0]] = (rule, " ".join(found.group(0).split()))
        # a consumer phrase governs the references that follow it, up to one that opens a statement
        for phrase in CONSUMER_PHRASE.finditer(said):
            after = [ref for ref in refs if ref[0] >= phrase.end()]
            for i, ref in enumerate(after):
                if i and (not LIST_GAP.fullmatch(said[after[i - 1][1]:ref[0]])
                          or OPENS_STATEMENT.match(said, ref[1])):
                    break
                aside.setdefault(a + start + ref[0], ("consumer", " ".join(phrase.group(0).split())))
        for last, first in joined.items():
            if a + start + first in aside:
                aside[a + start + last] = aside[a + start + first]
        out.append(Clause(a + start, a + end, sentence, ids, aside, frozenset(past), inside))
    return out


# a target named by a slug in italics (`*local-haar-character*`): hyphenated, so that no italic word is one
SLUG = r"[a-z][a-z0-9]*(?:-[a-z0-9]+)+"
SLUG_CITE = re.compile(r"(?<![\w*`])\*(" + SLUG + r")\*(?![\w*`])")
# where a slug is defined: in a heading's parenthesis, or right after a bold label, in a parenthesis or not
# (`**Normalized local Haar measures.** (*local-haar-character*)`); after `**Needs:**` it is cited
SLUG_IN_HEADING = re.compile(r"\(\*(" + SLUG + r")\*\)")
SLUG_AFTER_BOLD = re.compile(r"\*\*[^*\n]+\*\*[ \t]*\n?[ \t]*\(?\*(" + SLUG + r")\*(?![\w*])")


def slug_definitions(rm: Roadmap) -> dict[str, set]:
    """Each slug the README defines, with the units whose text holds a definition of it."""
    rm.units()
    out: dict[str, set] = collections.defaultdict(set)
    for no, kind, label, _rest in rm.readme.rows:
        if kind == "heading":
            for m in SLUG_IN_HEADING.finditer(label):
                out[m.group(1)].add(rm.owner[no])
    for m in SLUG_AFTER_BOLD.finditer(rm.plain):
        if NEEDS_LABEL.match(rm.plain, m.start()):
            continue
        out[m.group(1)].add(rm.owner[bisect.bisect_right(rm.readme.starts, m.start())])
    return {slug: units - {None} for slug, units in out.items()}


# a link to an anchor of the README itself (`[§1.1](#11-title)`, `[4.5 Title](#45-title)`), over a line break
OWN_LINK = re.compile(r"(?<!!)\[((?:[^\[\]\n]|\n(?![ \t]*\n))*)\]\(#([^()\s]*(?:\([^()\s]*\)[^()\s]*)*)\)")
# the id that a link's text starts with, whatever follows it (`[§4.2(i)](#…)`, `[VS2/slug](#…)`), as in a clause
LINK_LEAD = re.compile(r"[\s_\"“'‘]*(?P<sign>§§?\s?|Sections?\s+|(?P<layer>[Ll]ayers?\s+))?(?P<id>" + HYPH + "|"
                       + SIGNED_TOK + ")")
# past that id, the rest of a list of ids; the sign before an id of it, and what belongs to an id after it
LINK_RUN = re.compile(r"(?:(?:\s*(?:[,;/&–-]|\b(?:and|or)\b))+\s*(?:§§?\s?|Sections?\s+|[Ll]ayers?\s+)?(?=[\w.-]*\d)(?:"
                      + HYPH + "|" + SIGNED_TOK + "))*")
LINK_SIGN = re.compile(r"[*`]*(?:§§?\s?|\bSections?\s+|\b[Ll]ayers?\s+)?[*`]*$")
LINK_SUFFIX = re.compile(r"[*`]*(?:['’]s\b)?[*`]*")


def anchor_key(anchor: str) -> str:
    """An anchor in lower case with only its letters, decimal digits, `_` and `-`: links written for the
    heading `GL₂` have both `gl` and `gl₂`."""
    return "".join(c for c in unicodedata.normalize("NFC", urllib.parse.unquote(anchor)).lower()
                   if c in "-_" or unicodedata.category(c)[0] == "L" or unicodedata.category(c) == "Nd")


def heading_anchors(rd: Readme) -> dict[str, set[int]]:
    """The lines of the headings each anchor of the README may name, by `anchor_key`: a heading's text with
    its spaces as hyphens, and for the n-th repetition of a text `-n` after it."""
    out: dict[str, set[int]] = collections.defaultdict(set)
    seen: collections.Counter = collections.Counter()
    for no, kind, label, _rest in rd.rows:
        if kind == "heading":
            key = anchor_key(re.sub(r"!?\[([^\]]*)\]\([^)]*\)", r"\1", label).strip().replace(" ", "-"))
            out[f"{key}-{seen[key]}" if seen[key] else key].add(no)
            seen[key] += 1
    return out


def link_ids(text: str, names: set[str], after_of: re.Pattern | None,
             own: re.Pattern | None) -> tuple[re.Match | None, list[tuple[str, str, int, int]]]:
    """The ids the text of a link to a section starts with, as (kind, id, start, end), and the match of the first
    (`LINK_LEAD`): that id and those of the list that goes on from it (`[§§1.1 and 1.2](#…)`, `[§1.1–§1.3](#…)`),
    read as a list that goes on from a link is (`clause_ids`). The offsets are in the text, an id with its sign, its
    code font or emphasis and an `'s`. What the text says after the list (`[1.2 The bound of 3.4](#…)`) names no
    section."""
    label = re.sub(r"[*`]|['’]s\b", _blank, text)
    label = ID_PAREN.sub(lambda m: ("," if label[:m.start()].strip() else " ") + m.group(1) + " ", label)
    lead = LINK_LEAD.match(label)
    if not lead or not has_digit(lead.group("id")):
        return None, []
    kind, end = "layer" if lead.group("layer") else "section", lead.end()
    out = [(kind, lead.group("id"), lead.start(), LINK_SUFFIX.match(text, end).end())]
    rest = _prepared(label[end:], names)
    stop = LINK_RUN.match(rest).end()
    if stop:
        links = {0: (kind, lead.group("id"), kind == "layer")}
        for k, ident, _range, at in clause_ids("\x03" + rest, names, after_of, None, own, links):
            if at <= stop:
                at += end - 1
                out.append((k, ident, LINK_SIGN.search(text, out[-1][3], at).start(),
                            LINK_SUFFIX.match(text, at + len(ident)).end()))
    return lead, out


OWN_LABEL = r"\d+[a-z]?(?:\.[0-9A-Za-z]+)*"     # after a letter prefix


def own_labels(rm: Roadmap) -> re.Pattern | None:
    """The shape of the section labels of the README that do not read as section ids on their own
    (`V4.Core`, `V12.J.Maps`): a letter prefix one of them has and a number, perhaps with parts after
    dots (`V6`, `V4.Other`); None when it has no such label."""
    prefixes = {prefix(i) for u in rm.units().values() if u.own and u.kind == "section"
                for i in [u.own[1]] if not _bare_ok(i) and re.fullmatch(r"[A-Za-z]+" + OWN_LABEL, i)}
    return re.compile(r"(?:" + name_alternation(prefixes) + ")" + OWN_LABEL) if prefixes else None


class Tree:
    """The roadmaps of a checkout and the references their READMEs make."""

    def __init__(self, root: pathlib.Path, gone=()):
        self.root = root
        self.roadmaps, self.shadowed, self.problems = read_tree(root)
        ids = Ids(root).by_rel
        self.id_of: dict[Roadmap, str] = {rm: ids[rm.rel].id if rm.rel in ids else rm.name
                                          for rm in [*self.roadmaps.values(), *self.shadowed.values()]}
        self.active = {n for n, r in self.roadmaps.items() if not r.completed}
        self.names = set(self.roadmaps)
        self.gone = set(gone) - self.names       # names of roadmaps another commit had (`unknown_names`)
        self.words = words_table(self.names)
        self.area_size = collections.Counter(r.area for r in self.roadmaps.values() if not r.completed)
        self.ranges_kept: list[str] = []
        self._why: dict[tuple, str] = {}
        self.fingerprint = Fingerprints(root)

    def why(self, ref: Ref) -> str:
        """Why the id of `ref` does not resolve (computed for the report only)."""
        if isinstance(ref.why, AmbiguousSlug):
            lines = sorted(u.line for u in ref.why.units)
            return f"{len(lines)} units of the README define it (lines {', '.join(map(str, lines))})"
        if isinstance(ref.why, LinkMismatch):
            rm, text, line = ref.why
            anchor, holder = rm.units().get(line), rm.owner[line]
            return (f"the link's anchor names {label_of(*anchor.own)} (line {line}), its text " if anchor else
                    f"the link's anchor names the heading at line {line}, in "
                    f"{label_of(*holder.own) if holder else 'no section'}, its text ") + (
                f"a unit at line {text.line}" if text else "an id the README does not define")
        rm, ident, layer = ref.why
        if isinstance(rm, str):
            return "no roadmap has that name"
        key = (rm.name, rm.completed, ident, layer)
        if key not in self._why:
            self._why[key] = why_unresolved(rm.readme, ident, layer)
        return self._why[key]

    @staticmethod
    def resolve(rm: Roadmap, kind: str, ident: str, bare: bool = False):
        """(unit, kind) of the id in the README of `rm`, or None. A layer id that no layer heading
        carries (`Layer 10B`) is looked up as a section."""
        d = rm.readme.find_definition(ident, kind == "layer")
        if bare and kind == "section" and not ident[0].isdigit():
            dl = rm.readme.find_definition(ident, True)
            if dl is not None and rm.unit_at(dl[0], dl[3]).kind == "layer":
                d, kind = dl, "layer"
        if d is None and kind == "layer" and not ident.isdigit():
            d = rm.readme.find_definition(ident, False)
            kind = "section"
        if d is None:
            return None
        u = rm.unit_at(d[0], d[3])
        if kind == "section" and u.own == ("layer", ident):
            kind = "layer"                        # `Name AG2.5` for the heading `## Layer AG2.5: ...`
        return u, kind

    def refs(self, rm: Roadmap) -> list[Ref]:
        """Every citation the README of `rm` makes, and the ids of its own that its `*Needs:*` and
        `*Prerequisites:*` lines and its `Dependencies` subsections name, in the order of the
        README. A lettered layer is read as a numeric one is, and only then set apart
        (`lettered_ref`)."""
        if rm.refs is not None:
            return rm.refs
        rm.units()
        rd = rm.readme
        out: list[Ref] = []
        own_ids = {i for _, i in rd.ordered_ids()}
        text = named_in_words(plain_names(rd.text, self.names), self.words, rm.name)
        text = blank_fences(text, fenced_lines(rd.lines))  # a fenced block is an example, not a statement
        rm.needs = needs_spans(rd)
        statements = [(a, b) for _no, a, b in rm.needs] + [(a, b) for _no, _l, a, b in rm.dependency_subsections()]
        unknown = unknown_names(text, statements, self.names) | (set(WORDS.findall(text)) & self.gone)
        text = rm.plain = plain_names(text, unknown)
        def known(name: str, ident: str) -> bool:
            return any(r is not None and r.readme.find_definition(ident, False) is not None
                       for r in (self.roadmaps.get(name), self.shadowed.get(name)))
        cites = drop_ambiguous(read_citations(text, self.names | unknown, rm.name, known), own_ids)
        present = present_names(text, self.names | unknown, rm.name)
        after_of = re.compile(of_name(name_alternation(present))) if present else None    # as the citations
        ends: dict[int, int] = {}
        for c in cites:
            ends[c.pos] = max(ends.get(c.pos, c.pos), (c.at + len(c.id)) if c.at is not None else c.pos,
                              c.end or c.pos)
        # where each citation stands: its id, a member of a range the range, else the whole citation
        span = {id(c): (c.at, c.at + len(c.id)) if c.at is not None else (c.pos, ends[c.pos]) for c in cites}
        expanded = []
        for c in cites:
            if c.range_of is None or c.cited in unknown:
                continue
            target = self.roadmaps[c.cited]
            ids = target.readme.expand_range(c.range_of, c.id, c.kind == "layer")
            namesake = self.shadowed.get(c.cited)
            if ids is None and namesake is not None:
                ids = namesake.readme.expand_range(c.range_of, c.id, c.kind == "layer")
            if ids is None:
                self.ranges_kept.append(f"{rm.name}:{c.line}: {c.cited} {c.range_of}–{c.id}")
                continue
            inner = [Cite(c.citer, c.line, c.pos, c.cited, c.kind, i, "range", c.range_of)
                     for i in ids if i not in (c.range_of, c.id)]
            first = text.rfind(c.range_of, c.pos, c.at) if c.at is not None else -1
            span.update((id(i), (first if first >= 0 else span[id(c)][0], span[id(c)][1])) for i in inner)
            expanded += inner
        read_as: list[tuple[Cite, bool]] = []          # each citation, with whether it names a unit
        for c in cites + expanded:
            made = len(out)
            what = f"{c.cited} {label_of(c.kind, c.id)}"
            where = f"{rm.name}:{c.line}"
            if c.cited in unknown:
                out.append(Ref(c.pos, None, None, True, where, what, (c.cited, c.id, c.kind == "layer")))
                out[-1].span = span[id(c)]
                read_as.append((c, False))
                continue
            target = self.roadmaps[c.cited]
            if c.kind == "layer" and not has_digit(c.id):
                found = self.lettered_ref(target, c.id, c.pos, True, where, what)
                out += found
                read_as.append((c, bool(found)))
                for r in out[made:]:
                    r.span = span[id(c)]
                continue
            r = self.resolve(target, c.kind, c.id, bare=c.form.split("+")[0] == "bare")
            namesake = self.shadowed.get(c.cited)
            if (target.completed and r is not None) or (r is None and namesake is not None
                                                        and self.resolve(namesake, c.kind, c.id) is not None):
                out.append(Ref(c.pos, None, None, True, where, what, "completed"))
                out[-1].archived = (target if target.completed else namesake, c.kind, c.id,
                                    c.form.split("+")[0] == "bare")
            elif r is None:
                out.append(Ref(c.pos, None, None, True, where, what, (target, c.id, c.kind == "layer")))
            else:
                out.append(Ref(c.pos, r[0], (r[1], c.id), True, where, what))
            out[-1].span = span[id(c)]
            read_as.append((c, out[-1].target is not None or out[-1].why == "completed"))
        # each statement of dependency in clauses, and the ids of its own roadmap that a clause
        # names, at their offsets (from a `Dependencies` subsection these count only for a layer
        # item: a section takes other roadmaps' units from there)
        cite_pos = sorted(ends.items())
        rm.cite_runs = cite_pos
        # for the net (`Goal.find_unread`): where the reader read an id as a unit of another roadmap
        # (a citation's first id, or a member of a list under `§§` or `Layers`, even where that roadmap has no
        # such unit: it is that roadmap's, and the reader reports it as unresolved)
        rm.cite_spans = [(c.at, c.at + len(c.id), c.cited) if c.at is not None else (c.pos, ends[c.pos], c.cited)
                         for c, unit in read_as if (unit or "list" not in c.form or c.form.rsplit("/", 1)[1] in (
                             "§§", "Layers")) and (c.at is not None or c.range_of is None)]
        own = own_labels(rm)
        spans = [("*Needs:*", no, a, b) for no, a, b in rm.needs]
        spans += [("Dependencies", no, a, b) for no, _lvl, a, b in rm.dependency_subsections()]
        # a slug of the README's own that one unit defines is that unit, one that several define resolves to none;
        # right after a citation it is the cited roadmap's (`RG2.3.7 *lang-theorem*`)
        slugs = slug_definitions(rm)
        cited_to = {e for _s, e in cite_pos}
        rm.slug_misses = []
        for source, no, a, b in spans:
            for m in SLUG_CITE.finditer(text, a, b):
                if a + len(text[a:m.start()].rstrip()) in cited_to:
                    continue
                units = slugs.get(m.group(1), set())
                what = f"{rm.name} *{m.group(1)}* ({source})"
                if not units:
                    rm.slug_misses.append((bisect.bisect_right(rd.starts, m.start()), m.group(1)))
                    continue
                if len(units) > 1:
                    out.append(Ref(m.start(), None, None, False, f"{rm.name}:{no}", what,
                                   AmbiguousSlug(rm, m.group(1), frozenset(units))))
                else:
                    u = next(iter(units))
                    out.append(Ref(m.start(), u, u.own, False, f"{rm.name}:{no}", what))
                out[-1].span = m.span()
                cite_pos.append(m.span())
        cite_pos.sort()
        rm.statements = {}
        for source, no, a, b in spans:
            clauses = statement_clauses(text, a, b, self.names | unknown, cite_pos, after_of, own,
                                        self.own_links(rm, text, a, b, sorted(ends), self.names | unknown,
                                                       after_of, own), rd.find_definition)
            rm.statements[(source, a)] = clauses
            for clause in clauses:
                linked = {link.start: link for link in clause.links}
                lo = why = None
                here: list[Ref] = []
                for kind, ident, start, at in clause.ids:
                    first, amiss, link = lo, why, linked.get(at)      # the id before, which a range starts at
                    before, here = here, []                            # and its references
                    lo, hi = (link.start, link.end) if link else (at, at + len(ident))
                    why = link.why if link else None
                    items = []
                    if start is not None:
                        # the anchor of an end that names no unit (`LinkMismatch`) leaves open where the range runs
                        ids = None if amiss or why else rd.expand_range(start, ident, kind == "layer")
                        if ids is None or at in clause.tentative and (source != "*Needs:*" or clause.sentence):
                            if at in clause.tentative:
                                continue
                            if at not in clause.aside:
                                self.ranges_kept.append(f"{rm.name}:{no}: {source} {start}–{ident}")
                        else:
                            items += [(kind, i) for i in ids if i not in (start, ident)]
                    items.append((kind, ident))
                    for kind2, ident2 in items:
                        what = f"{rm.name} {label_of(kind2, ident2)} ({source})"
                        made = len(out)
                        if kind2 == "layer" and not has_digit(ident2):
                            out += self.lettered_ref(rm, ident2, at, False, f"{rm.name}:{no}", what)
                        else:
                            r = None if why else self.resolve(rm, kind2, ident2)
                            if at in clause.tentative and (source != "*Needs:*" or clause.sentence or r is None
                                                           and not (own and own.fullmatch(ident2))):
                                continue                  # past a capitalised word, a remark's or a source's
                            if r is None:
                                out.append(Ref(at, None, None, False, f"{rm.name}:{no}", what,
                                               why or (rm, ident2, kind2 == "layer")))
                            else:
                                out.append(Ref(at, r[0], (r[1], ident2), False, f"{rm.name}:{no}", what))
                        for r in out[made:]:          # an end or a member of a range stands for the range
                            r.span = (lo if start is None else first, hi)
                        here += out[made:]
                    for r in before if start is not None else ():
                        r.span = (r.span[0], hi)
        out.sort(key=lambda r: r.pos)
        rm.refs = out
        return out

    def own_links(self, rm: Roadmap, text: str, a: int, b: int, cited: list[int], names: set[str],
                  after_of: re.Pattern | None, own: re.Pattern | None) -> list[Link]:
        """The links of `text[a:b]` to sections of the README itself, in order. The anchor decides which section
        it is, when one heading of the README has it; else the id the text starts with. A text whose id is defined
        outside that heading's section, or that signs an id the README does not define, disagrees with the anchor
        and names neither (`LinkMismatch`). Where the heading is no unit, the two agree when it is in the text of the
        unit the id names, or that unit in the heading's: the link then names that unit, or, when its text goes on
        past the id, the innermost one that holds the heading (`[VS2/slug](#heading-in-vs21)`: `VS2.1`). A text that
        starts with a list or a range of ids names each, in a part of the link of its own (`link_ids`), and agrees
        with the anchor when one of them does. A link whose text starts with no id is none of these, nor is one whose
        text starts with another roadmap's, its anchor no unit's (a citation begins in it, `cited`)."""
        out = []
        for m in OWN_LINK.finditer(text, a, b):
            lead, ids = link_ids(m.group(1), names, after_of, own)
            if not ids:
                continue
            if rm.anchors is None:
                rm.anchors = heading_anchors(rm.readme)
            lines = rm.anchors.get(anchor_key(m.group(2)), ())
            line = min(lines) if len(lines) == 1 else None
            anchor = rm.units().get(line)
            i = bisect.bisect_left(cited, m.start())
            if anchor is None and i < len(cited) and cited[i] < m.end():
                continue
            found = [self.resolve(rm, kind, ident) for kind, ident, _s, _e in ids]
            ident, first = ids[0][1], found[0]
            more = re.search(r"\w", m.group(1)[ids[-1][3]:]) is not None       # the text goes on past its ids
            agree = line is not None and any(r and rm.at_heading(r[0], line) for r in found)
            if anchor is None and more and ident.isdigit() and not lead.group("sign"):
                agree = False                         # `[2 lemmas](#a-heading-in-layer-2)`
            if not agree and not lead.group("sign") and not (_bare_ok(ident) and (first or "." in ident)):
                continue                              # `[2 lemmas](#41-…)`, `[KLZ17](#klz17)`: no section
            why = None if agree or line is None else LinkMismatch(rm, first and first[0], line)
            holder = rm.owner[line] if agree and anchor is None and more and len(ids) == 1 else None
            if holder and first[0].line < holder.line <= line:
                found = [(holder, holder.own[0])]
                ids = [(*holder.own, *ids[0][2:])]
            for n, ((kind, ident, s, e), r) in enumerate(zip(ids, found)):
                out.append(Link(m.start(1) + s if n else m.start(), m.start(1) + e if n + 1 < len(ids) else m.end(),
                                r[1] if r else kind, ident,            # `Layers [1](#layer-1-…)`: a layer
                                None if n else why, lead.group("layer") is not None or kind == "layer"))
        return out

    @staticmethod
    def lettered_ref(target: Roadmap, ident: str, pos: int, citation: bool, where: str, what: str) -> list[Ref]:
        """The reference to the lettered layer `ident` of `target` (`Layer A`): no unit carries such an
        id, so it has no target and needs nothing; it holds the line that defines the layer, for
        `Goal` to follow it, to the units in its text, when the layer lies outside the goal. Nothing when
        no line of an active roadmap defines the layer."""
        d = None if target.completed else target.readme.find_definition(ident, True)
        return [] if d is None else [Ref(pos, None, None, citation, where, what, heading=(target, d[0]))]


# --- the goal of one umbrella ------------------------------------------------------------------

def label_of(kind: str, ident: str) -> str:
    return f"Layer {ident}" if kind == "layer" else f"§{ident}"


def strongly_connected(nodes: list, edges: dict) -> list[list]:
    """The strongly connected components of a graph (Tarjan's algorithm, without recursion)."""
    index, low, on_stack, stack, out = {}, {}, set(), [], []
    counter = 0
    for start in nodes:
        if start in index:
            continue
        work = [(start, 0)]
        while work:
            v, i = work.pop()
            if i == 0:
                index[v] = low[v] = counter
                counter += 1
                stack.append(v)
                on_stack.add(v)
            succ = edges[v]
            if i < len(succ):
                work.append((v, i + 1))
                w = succ[i]
                if w not in index:
                    work.append((w, 0))
                elif w in on_stack:
                    low[v] = min(low[v], index[w])
                continue
            if low[v] == index[v]:
                comp = []
                while True:
                    w = stack.pop()
                    on_stack.discard(w)
                    comp.append(w)
                    if w is v:
                        break
                out.append(comp)
            if work:
                parent = work[-1][0]
                low[parent] = min(low[parent], low[v])
    return out


# An item line as the worker reads it: a mark, the slug as the first backtick token, and a trailing
# group of `key: value` clauses separated by `;`.
ITEM_LINE = re.compile(r"^\s*-\s*\[([ xX~])\]\s*(.*?)\s*$")
ITEM_SLUG = re.compile(r"`([^`]+)`")
ITEM_CLAUSES = re.compile(r"\(([^()]*)\)\s*$")
OWN_CLAUSES = ("serves", "held", "fp", "needs")        # the clauses the generator writes
# what separates a layer's title from its id: spaces around at most one colon, full stop or dash
LAYER_TITLE_SEP = re.compile(r"[ \t]*(?:(?:--|[:.—–-])[ \t]*)?")


def unmarked(text: str) -> str:
    """`text` with no target-list marker in it: each comment a reader would take for one (`READ_MARKER`) is
    written without its delimiters, `tauceti-targets:v1`. Repeated, since taking one out can close another
    around it."""
    while READ_MARKER.search(text):
        text = READ_MARKER.sub(r"\1", text)
    return text


def list_text(lines: list[str], marker: str | None) -> str:
    """The file of a list whose `lines` start with its title: `marker` is the line after the title, and
    nothing else in the file is a marker, whatever a description or a clause holds (`unmarked`), so `marker`
    alone says which workers take the list; with None, no worker does."""
    title, _, rest = unmarked("\n".join(lines) + "\n").partition("\n")
    return "\n".join([title, *([marker] if marker else []), rest])


def read_state(path: pathlib.Path) -> dict[str, tuple[str, list[str]]]:
    """slug -> (mark, clauses) of each item of an existing target list: its mark (` `, `x`, `X` or
    `~`) and the clauses of its trailing group that the generator does not write, in their order.
    They record what an operator knows (`[x]`, `[~]`, `partial: #N`) and survive regeneration. The
    `[~]` of an item with a `held:` clause is the generator's, not recorded: it is read as `[ ]`;
    a recorded `[~]` is written without one (`item`). A clause is read as every list writes it (`unmarked`)."""
    state: dict[str, tuple[str, list[str]]] = {}
    if not path.is_file():
        return state
    try:
        text = path.read_text(encoding="utf-8")
    except UnicodeDecodeError as e:
        raise SystemExit(f"{UMBRELLA_DIR}/{path.name} is not valid UTF-8: {e}")
    for line in text.splitlines():
        m = ITEM_LINE.match(line)
        slug = ITEM_SLUG.search(m.group(2)) if m else None
        if slug is None:
            continue
        group = ITEM_CLAUSES.search(m.group(2)[slug.end():])
        clauses = [c.strip() for c in unmarked(group.group(1)).split(";")] if group else []
        kept = [c for c in clauses if c and c.partition(":")[0].strip().lower() not in OWN_CLAUSES]
        held = any(c.partition(":")[0].strip().lower() == "held" for c in clauses)
        state.setdefault(slug.group(1).strip(), (" " if held and m.group(1) == "~" else m.group(1), kept))
    return state


# --- the net under the exclusion check -----------------------------------------------------------
#
# The reader reads English by rules, and a sentence may name a unit in a form they do not read. The net
# looks at the text instead: in every statement of dependency of a member roadmap, a layer or section that
# `exclude_layers` sets outside the goal named by its id must be one the reader reads there (`find_unread`).

NET_GAP = re.compile(r"[^\S\n]+(?:\n[^\S\n]*)?|[^\S\n]*\n[^\S\n]*")      # white space, at most one line break
NET_SIGN = re.compile(r"(?P<sec>§§?|\b(?i:sections?)\b)|(?P<lay>\b(?i:layers?)\b)")
NET_TOKEN = re.compile(HYPH + r"|[0-9A-Za-z](?:[0-9A-Za-z.:]*[0-9A-Za-z])?")
NET_SEP = re.compile(r"(?P<before>[^\S\n]*(?:\n[^\S\n]*)?)"
                     r"(?P<sep>,(?:\s*(?:and|or)\b)?|;|/|&|\band/or\b|\band\b|\bor\b|"
                     r"\bas\s+well\s+as\b|\bto\b|\bthrough\b|–|—|−|--?|\()(?P<after>[^\S\n]*(?:\n[^\S\n]*)?)"
                     r"(?:(?P<sign>§§?|(?i:sections?)\b|(?i:layers?)\b)[^\S\n]*(?:\n[^\S\n]*)?)?")
# a word that a number of a paper or a book follows (`Theorem 2.1`, `Lemmas 3.12–3.13`, `p. 61`): an id
# right after it, or in a list after it, is no roadmap's
NET_LOCATOR = re.compile(r"\b(?:theorems?|thms?\.?|lemmas?|lemmata|propositions?|props?\.?|corollar(?:y|ies)|cors?\.?"
                         r"|definitions?|defs?\.?|remarks?|examples?|exercises?|conjectures?|claims?|chapters?|chs?\."
                         r"|appendi(?:x|ces)|figures?|figs?\.|tables?|equations?|eqs?\.?|steps?|cases?|items?|parts?"
                         r"|problems?|pp?\.|pages?|vols?\.|nos?\.|lines?)(?![\w-])[ \t]*(?:\n[ \t]*)?", re.I)
NET_LOCATOR_SEP = re.compile(r"[ \t]*(?:,|\band\b|\bor\b|&|–|—|-)[ \t]*")
NET_LOCATOR_DASH = re.compile(r"[ \t]*(?:–|—|-)[ \t]*")
NET_PAREN_LIST = re.compile(r"\([ \t]*[0-9A-Za-z.]+(?:[ \t]*(?:,|\band\b|\bor\b|&|–|-)[ \t]*[0-9A-Za-z.]+)*[ \t]*\)")
# words after a reference that say it is the README's own (`§8.1 from this roadmap`, `§8.1 above`)
NET_THIS_ROADMAP = re.compile(r"[ \t\n]*(?:(?:of|from|in)[ \t\n]+this[ \t\n]+roadmap\b|above\b|below\b)", re.I)
NET_LINK = re.compile(r"\[([^\[\]\n]*)\](?:\([^)\n]*\)|\[[^\]\n]*\])?")    # `[text](#anchor)`, `[text][key]`
FENCE_OPEN = re.compile(r" {0,3}(`{3,}|~{3,})(.*)$")
FENCE_CLOSE = re.compile(r" {0,3}(`{3,}|~{3,})[ \t]*\r?$")


def fenced_lines(lines: list[str]) -> list[bool]:
    """Whether each line belongs to a fenced code block, its fences included, as CommonMark reads them line
    by line: a block opens at a line of at most three spaces and three backticks or more (with no backtick
    after them on the line) or three tildes or more, and closes at the first later line of at most three
    spaces and a fence of the same character, at least as long, with nothing after it but spaces or tabs
    (and the carriage return of a CRLF line break); a block that no line closes runs to the end of the text,
    as in CommonMark. A fence indented four spaces or more, as in a nested list item, or behind a list marker
    or a quote mark is no fence here, though CommonMark may read one inside its list item or quote, so the
    lines of its block are read as text. The heading scanner (`definitions`) and the dependency reader
    (`Tree.refs`, through `blank_fences`) both take a README's blocks from these flags of its own lines."""
    out, fence = [], None
    for line in lines:
        if fence is None:
            m = FENCE_OPEN.match(line)
            if m and not (m.group(1)[0] == "`" and "`" in m.group(2)):
                fence = m.group(1)
            out.append(fence is not None)
        else:
            out.append(True)
            m = FENCE_CLOSE.match(line)
            if m and m.group(1)[0] == fence[0] and len(m.group(1)) >= len(fence):
                fence = None
    return out


def blank_fences(text: str, fenced: list[bool]) -> str:
    """`text` with each line that `fenced` flags blanked, line breaks kept. The reader passes the flags of the
    README's own lines (`fenced_lines`): its preprocessing (`plain_names`, `named_in_words`) keeps the number
    of lines, and the lines of a name it rewrites across a line break are both in a block or both outside one,
    so a block is blanked where the heading scanner skips it. A text with another number of lines than
    `fenced` is an error."""
    return "\n".join(" " * len(line) if f else line for line, f in zip(text.split("\n"), fenced, strict=True))
# the label named in a sentence, not opening a statement: before a noun (`the *Needs:* lines`) or after a
# determiner (`each *Needs:* sentence`, `its *Prerequisites:* clause`)
NET_LABEL_AS_WORD = re.compile(r"\s*(?:lines?|clauses?|lists?|sentences?|items?|entry|entries|paragraphs?|labels?)\b")
NET_OPENS_LINE = re.compile(r"\s*(?:(?:[-*+]|\d+\.|>)\s+)*")
NET_WORD_BEFORE_LABEL = re.compile(r"\b(?:the|a|an|each|every|its|their|this|these|those|whose)[ \t]*$", re.I)
# what ends a paragraph for the net: a heading, a fence, a quote, a table, or a line opening with a label
# (`**Checks.**`, `*Lean:*`); a list item and a line opening in bold (`**FamRoute** §8.1`) do not
NET_PARAGRAPH_END = re.compile(r"[ \t]*(?:#|```|~~~|>|\|)|\s*(?:[-*+]\s+|\d+\.\s+)?(?:\*\*[^*\n]+[.:]\*\*|"
                               + ITALIC_LABEL + ")")


def net_visible(t: str) -> tuple[str, list[int]]:
    """`t` as it reads: emphasis markers, code-font ticks and the syntax of a link left out, a link's
    text kept and its target dropped (`Layer **8**`, `` `§8.1` ``, `[Layer 8](#layer-8)`); with the
    offset in `t` of each character kept."""
    keep = bytearray(b"\x01") * len(t)
    for m in NET_LINK.finditer(t):
        keep[m.start()] = 0
        for i in range(m.end(1), m.end()):
            keep[i] = 0
    for i, c in enumerate(t):
        if c in "*`" or c == "_" and not (0 < i < len(t) - 1 and t[i - 1].isalnum() and t[i + 1].isalnum()):
            keep[i] = 0
    idx = [i for i in range(len(t)) if keep[i]]
    return "".join(t[i] for i in idx), idx


def net_mentions(t: str, names=frozenset()):
    """(kind, id, offset, start of its range or None, whether a plural sign or a range holds it, offset of
    the sign that opens its list, or of a bare id itself) of each id in `t` that a sign names, through its
    list or range (`Layers 3, 8 and 9`, `§§8.1–8.2`, `Layers 3 to 9`: kind `layer` or `section`), and of
    each bare id with a digit and a dot or a letter (`8.1`, `A.1`, the id of `FamRoute.8.1` when FamRoute
    is among `names`: kind `bare`), never a bare integer nor an id after a locator word (`Theorem 2.1`,
    `NET_LOCATOR`). An id after a dash, `to` or `through` closes a range that opens at the id before it;
    a plural list of layers goes on in a parenthesis that holds a list of ids alone (`Layers 9 (8, 10)`).
    A lettered id goes on a list of layers as the reader takes it (`_continue`): not after a spaced
    dash, not after a comma as a word of the sentence (`LETTERED_IN_PROSE`), and after `Layer` and a
    lone comma not at all (`(Layer 9, A)`)."""
    seen = set()
    for m in NET_SIGN.finditer(t):
        lead = m.start()                              # the sign that opens the list
        kind = "layer" if m.group("lay") else "section"
        plural = m.group(0)[-1] in "sS"
        gap = NET_GAP.match(t, m.end())
        if kind == "layer" and not gap:
            continue
        tok, first, how, prev = NET_TOKEN.match(t, gap.end() if gap else m.end()), True, None, None
        while tok:
            ident = tok.group(0)
            lettered = LETTERED_ID_RE.fullmatch(ident) is not None
            if kind == "layer":
                ok = has_digit(ident) or lettered and (first or how in ("dash", "join", "range word") or how == "comma"
                                                       and plural and not LETTERED_IN_PROSE.match(t, tok.end()))
            else:
                ok = has_digit(ident) or first and lettered      # `§A`, a lettered layer by the section sign
            if not ok:
                break
            seen.add(tok.start())
            ranged = how in ("dash", "spaced dash", "range word") and prev
            yield kind, ident, tok.start(), prev if ranged else None, plural or bool(ranged), lead
            sep = NET_SEP.match(t, tok.end())
            if not sep:
                break
            word = sep.group("sep")
            if word == "(" and not (plural and kind == "layer" and NET_PAREN_LIST.match(t, sep.start("sep"))):
                break                                   # only a plural list of layers goes on in a parenthesis
            how = ("spaced dash" if (sep.group("before") or sep.group("after")) else "dash") \
                if word in ("–", "—", "−", "-", "--") else "comma" if word in (",", ";", "(") else \
                "range word" if word in ("to", "through") else "join"
            prev = ident
            if sep.group("sign"):
                lead = sep.start("sign")
                kind = "layer" if sep.group("sign")[0] in "Ll" else "section"    # `LAYER`: L
                plural, first = sep.group("sign")[-1] in "sS", True
                how = how if how in ("dash", "range word") else None     # `Layer 3–Layer 9`, `§3.1 to §9.1`
            else:
                first = False
            tok = NET_TOKEN.match(t, sep.end())
    for m in NET_LOCATOR.finditer(t):                # `Theorem 2.1`, `Lemmas 3.12–3.13`: a paper's numbers
        word = m.group(0).strip().lower().rstrip(".")
        joins = NET_LOCATOR_SEP if word.endswith(("s", "ta", "pp")) else NET_LOCATOR_DASH
        tok = NET_TOKEN.match(t, m.end())
        while tok and has_digit(tok.group(0)):
            seen.add(tok.start())
            sep = joins.match(t, tok.end())             # a plural word goes on over a list, any over a range
            tok = NET_TOKEN.match(t, sep.end()) if sep else None
    last = (None, None)                               # where the bare id before ended, and its list's lead
    for tok in NET_TOKEN.finditer(t):
        ident, at = tok.group(0), tok.start()
        head = ident.split(".", 1)[0]
        if head in names and "." in ident:              # `FamRoute.8.1`
            ident, at = ident[len(head) + 1:], at + len(head) + 1
        if at in seen or not has_digit(ident) or not ("." in ident or any(c.isalpha() for c in ident)):
            continue
        if at == tok.start() and at and (t[at - 1].isalnum() or t[at - 1] in "_."):
            continue
        lead = last[1] if last[0] is not None and NET_LOCATOR_SEP.fullmatch(t, last[0], at) else at
        last = (tok.end(), lead)                      # `Foundations 4.3, 8.2`: a list of bare ids, one lead
        yield "bare", ident, at, None, False, lead


NET_LIST_ITEM = re.compile(r"[ \t]*(?:[-*+]|\d+\.)[ \t]|[ \t]*(?:\n|$)")   # a list item, or a blank line


def net_owner(t: str, at: int, names: list[tuple[int, int, str]]) -> tuple[str, int, int] | None:
    """The roadmap named nearest before offset `at` of `t` in its clause, with where its name ends and
    where the text it governs on its own level ends; None when none is. The clause runs back to a `;`, the
    end of a sentence, a blank line or the start of a list item. The text of a parenthesis closed before
    `at` is passed over, and a parenthesis open at `at` is left for the text before it, at a `;` in it as
    well, which divides a gloss of what stands before it (`Name §8.1 (Other §2.1; ...), §8.4` and
    `Name §§1.3, 6.3 (from §1.3 ...; from §6.3 ...)`: Name; `Layer 9 (Alpha §1.2; Layer 8)`: none). A name
    after `of` governs the reference before it, not what follows (`§2.1 of Alpha, §3.1`: none)."""
    ends = {e: (a, n) for a, e, n in names}
    depth, outer = 0, at
    for i in range(at - 1, -1, -1):                 # where the outermost parenthesis open at `at` opens
        if t[i] == ")":
            depth += 1
        elif t[i] == "(":
            depth, outer = (depth - 1, outer) if depth else (0, i)
        elif t[i] == "\n" and NET_LIST_ITEM.match(t, i + 1):
            break
    depth, point, i = 0, at, at - 1
    while i >= 0:
        if depth == 0 and i + 1 in ends:
            a, name = ends[i + 1]                   # after `of`, a name governs the reference before it
            return None if NET_OF_BEFORE.search(t, 0, a) else (name, i + 1, point)
        c = t[i]
        if c == ")":
            depth += 1
        elif c == "(":
            depth, point = (depth - 1, point) if depth else (0, i)
        elif c == "\n" and NET_LIST_ITEM.match(t, i + 1):
            return None
        elif depth == 0 and c == ";":
            if i < outer:
                return None
            i = outer                               # a gloss's `;`: on before the parenthesis
            continue
        elif depth == 0 and c == "." and FULL_STOP.match(t, i) and not ABBREVIATION.search(t, 0, i):
            return None
        i -= 1
    return None


def net_clause(t: str, at: int) -> tuple[int, int]:
    """The clause of `t` that offset `at` stands in, as `net_owner` bounds it: from a `;`, the end of a
    sentence, a blank line or the start of a list item to the next, a `;` inside a parenthesis open at
    `at` not counted."""
    depth, opened, start = 0, 0, 0
    for i in range(at - 1, -1, -1):
        c = t[i]
        if c == ")":
            depth += 1
        elif c == "(":
            depth, opened = (depth - 1, opened) if depth else (0, opened + 1)
        elif c == "\n" and NET_LIST_ITEM.match(t, i + 1) or depth == 0 and opened == 0 and (
                c == ";" or c == "." and FULL_STOP.match(t, i) and not ABBREVIATION.search(t, 0, i)):
            start = i + 1
            break
    depth, end = 0, len(t)
    for i in range(at, len(t)):
        c = t[i]
        if c == "(":
            depth += 1
        elif c == ")":
            depth, opened = (depth - 1, opened) if depth else (0, opened - 1)
        elif c == "\n" and NET_LIST_ITEM.match(t, i + 1) or depth == 0 and opened <= 0 and (
                c == ";" or c == "." and FULL_STOP.match(t, i) and not ABBREVIATION.search(t, 0, i)):
            end = i
            break
    return start, end


NET_JOINER = re.compile(r",|;|&|\band\b|\bor\b")
NET_OF_BEFORE = re.compile(r"\bof\s+(?:the\s+roadmap\s+)?(?:\*\*)?$")
NET_OF = re.compile(r"\s+of\s+(?:the\s+roadmap\s+)?(?:\*\*)?$")


def net_owner_after(t: str, end: int, names: list[tuple[int, int, str]], plural: bool) -> str | None:
    """The roadmap of `of Name` right after the id ending at offset `end` of `t`, or after the plural list
    or the range it stands in (`Layer 8 of Alpha`, `Layers 3–5 of Alpha`, `§§8.1 and 9.1 of Alpha`); None
    when there is none, when another sign stands before `of` (`§§3.1–5.1, and Layers 1–2 of Alpha`), or a
    joiner stands between a singular id and `of` (`§2.1 or 3.1 of Alpha`): the first id may be the
    citer's own."""
    for a, _b, name in names:
        if a >= end:
            between = t[end:a]
            m = NET_OF.search(between)
            run = between[:m.start()] if m else ""
            return name if m and net_list_only(run) and not NET_SIGN.search(run) and (
                plural or not NET_JOINER.search(run)) else None
    return None


NET_LIST_WORDS = frozenset(("and", "or", "layer", "layers", "section", "sections", "s", "part", "parts", "step",
                            "steps", "stage", "stages", "target", "targets", "lane", "lanes", "milestone",
                            "milestones"))


_LOWER = r"(?:(?![A-ZÀ-ÞĀ-Ž])[^\W\d_])"
# what may stand between two references of one source (`Kervaire–Milnor §4, p.510, and §§5–6`)
NET_SOURCE_GAP = re.compile(r"(?:[ \t\n]*,?[ \t\n]*(?:pp?\.[ \t]*\d+(?:[–-]\d+)?|\([^()\n]*\)))*[ \t\n]*,?[ \t\n]*"
                            r"(?:(?:and|or)[ \t\n]+)?")
NET_IN_LIST = re.compile(r"(?:§§?|\b(?i:layers?|sections?))[ \t]*(?:[\w.]+[ \t]*(?:,|–|—|-|\band\b|\bor\b|&)[ \t]*)*$")
# The capitalised words that stand right before a reference in the statements of the repository and are
# ordinary English, not a name or a key: verbs, function words and adverbs, nouns that head a dependency or
# name a kind of unit, words of a title. None makes a source of the reference after it (`net_attributed`).
NET_ORDINARY_WORDS = frozenset((
    # verbs
    "Requires", "Require", "Uses", "Use", "Using", "Needs", "Need", "Assumes", "Assume", "Applies", "Apply",
    "Follows", "Follow", "See", "Compare", "Recall", "Combine", "Take", "Build", "Construct", "Consume", "Prove",
    "Put", "Depends", "Given", "Note", "Cf", "Implies", "Gives", "Yields",
    # prepositions, conjunctions, determiners, adverbs
    "By", "From", "Via", "With", "Within", "In", "On", "For", "As", "To", "And", "Or", "Nor", "The", "This",
    "These", "Those", "Both", "Each", "Every", "All", "Any", "Only", "Also", "Then", "Thus", "Hence", "Here",
    "Its", "After", "Before", "No", "Not", "Neither", "Especially", "Everything", "Earlier", "Later",
    # nouns that head a dependency, or name a kind of unit
    "Results", "Result", "Items", "Item", "Proof", "Statement", "Statements", "Input", "Inputs", "Output",
    "Outputs", "Prerequisites", "Prerequisite", "Dependencies", "Dependency", "Definitions", "Internal",
    "Route", "Conventions", "Notation", "Facts", "Application", "Construction", "Checks", "Caveat",
    "Part", "Parts", "Step", "Steps", "Stage", "Stages", "Target", "Targets", "Section", "Sections", "Layer",
    "Layers", "Lane", "Lanes", "Milestone", "Milestones",
    # other common words met there (the last word of a title, an adjective, a letter, a symbol)
    "Basic", "Bound", "Introduction", "Project", "Generic", "Pair", "Fragment", "Decomposition", "Formation",
    "Forms", "Cyclic", "Directed", "Abelianization", "Submonoid", "Matrix", "Characters", "Curves", "Knots",
    "Groups", "Fields", "Theory", "Topology", "Arithmetic", "Condensed", "Cotangent", "Completed", "Tableaux",
    "Affiliation", "English", "Russian", "Gamma", "Beta", "Foundations", "Asymptotic", "Nonparametric",
    "Lp", "Wkp", "Fin", "AΩ", "M₂", "H¹", "E₅", "Holor",
))
NET_ABBREVIATIONS = frozenset(("Ch", "Chs", "Lem", "Lems", "Prop", "Thm", "Cor", "Def", "Rem", "Ex", "Sect", "Fig",
                               "Eq", "Vol", "Pt"))
NET_AFTER_ID = re.compile(r"(?<![\w.])(?:§§?[ \t]?)?(?=[\w.]*\d)[0-9A-Z](?:[\w.]*\w)?[)\]]?[ \t]+$")
# a source written right before a reference, which makes it that source's, not a roadmap's: a key in capitals
# (`AMFSW §§4.1–4.3`, `PAI Layer 2`, `GS0 §0.32`), an author (`Lee I §§2.2–2.3`, `Banerjee 2018 §4`, `Hiai, §4.1`,
# `Kervaire–Milnor §4`, `Rubin Chapter V §2`) or a source by name (`the source paper §1.4`)
_NAME = r"[A-Z]" + _LOWER + r"+\.?(?:[’']" + _LOWER + r"+)?"
NET_BY_WHOM = re.compile(r"(?:(?P<key>(?<![\w-])(?:[A-Z][A-Z0-9]*(?:-[A-Z0-9]+)*|[A-Z][a-z]?[A-Z][A-Za-z]?))|"
                         r"(?P<who>(?<![\w-])" + _NAME + r"(?:[–-]" + _NAME + r")*(?:\d{4}[a-z]?)?)|"
                         r"(?P<src>\b(?:papers?|book|article|notes|survey|thesis|monograph|preprint)))"
                         r"(?P<colon>:)?(?P<comma>,)?(?:[ \t]+(?:[IVX]+|\d{4}[a-z]?|et[ \t]+al\.))?(?P<comma2>,)?"
                         r"[ \t]*(?:\n[ \t]*)?(?P<paren>\()?$")


def net_attributed(t: str, lead: int, kind: str, names) -> bool:
    """Whether the reference whose list opens at offset `lead` of `t` (its sign, or a bare id) is a
    source's by the word right before it (`NET_BY_WHOM`): before `§` a key, an author or a source by name;
    before `Layer` a key of two capitals or more, with nothing between but a colon (`CS:Layer 1`); before a
    bare id a key or an author, with nothing between or an opening parenthesis (`L 1.1`, `Foundations 4.3`,
    `Kedlaya, (1.2.4.1)`). Not a roadmap's name, a word that opens a sentence (`Uses 8.1`, `For §2.1a`), a
    word with a colon (`Internal: 3.1`), an ordinary English word (`NET_ORDINARY_WORDS`: `Requires §8.1`,
    `Results of §8.1`, `Targets 2.1–2.2`), a word that glosses the id before it (`§1.4 Poisson, §1.6`), a
    single letter after a comma (`K, §6.5`), nor an id of a list (`Layer B, §A.1`). A position at the start
    of a sentence decides nothing (`Kato §12.10 gives …` is a source)."""
    m = NET_BY_WHOM.search(t, max(0, lead - 60), lead)
    if not m or m.end() != lead:
        return False
    word = m.group("key") or m.group("who") or m.group("src")
    if word.endswith(".") and word[:-1] not in NET_ABBREVIATIONS:
        return False                                  # `… Arzelà–Ascoli. Layer 3`: the end of a sentence
    if word in names or word.rstrip(".") in SENTENCE_OPENERS or word.rstrip(".") in NET_ORDINARY_WORDS or \
            word.lower() in ("a", "i"):
        return False                                  # `Requires §8.1`, `Targets 2.1–2.2`: no source
    if NET_AFTER_ID.search(t, max(0, m.start() - 40), m.start()):
        return False                                  # `§1.4 Poisson, §1.6 Gamma`: a gloss of the id before
    if not m.group("colon") and NET_IN_LIST.search(t, max(0, m.start() - 80), m.start()):
        return False                                  # an id of a list (`Layer B, §A.1`), no source
    sign = "§" if t.startswith("§", lead) else "bare" if kind == "bare" else "layer"
    plain = not (m.group("comma") or m.group("comma2") or m.group("paren"))
    if len(word) == 1 and not (plain and not m.group("colon")):
        return False                                  # `K, §6.5`: a letter of the sentence, no key
    if m.group("colon") and not m.group("key"):
        return False                                  # `Statement: §2.1`, `Internal: 3.1`: a label
    if sign == "layer":
        return bool(m.group("key")) and len(word) >= 2 and plain and "\n" not in t[m.end("key"):lead]
    if sign == "bare":
        return bool(m.group("key") or m.group("who")) and (plain or bool(m.group("paren")))
    return not m.group("paren")


def net_list_only(t: str) -> bool:
    """Whether `t`, glosses in parentheses left out, holds a list of ids and nothing else: ids, signs,
    joiners, emphasis and code font (`§9.1 (the route), `, `'s Layers 9 and `), so that a name before it
    governs what follows (`Name §9.1, §8.4`); a word of a sentence breaks it (`Alpha §1.2 for the base,
    Layer 8`)."""
    depth, kept = 0, []
    for c in t:
        depth += c == "("
        if depth == 0:
            kept.append(c)
        depth -= c == ")" and depth > 0
    rest = "".join(kept)
    for m in NET_TOKEN.finditer(rest):
        word = m.group(0)
        if not (is_id(word) or word.lower() in NET_LIST_WORDS):
            return False
    return not NET_TOKEN.sub("", rest).strip(" \t\n,&–—−-§'’*`/:")


class Goal:
    """The closure of an umbrella's root, its items and the two generated files."""

    own_text = False      # a layer with sections and a *Needs:* line of its own is also an item (`work`)
    route_choice = False  # a list joined by `or` on a *Needs:* line is no need and holds the unit (`clause_refs`)
    hold_unresolved = False   # a reference read as a need that names no unit holds the unit (`build`)

    def __init__(self, tree: Tree, path: pathlib.Path, config: dict):
        self.tree, self.path, self.config = tree, path, config
        self.stem = path.stem
        root = config["root"]
        if root not in tree.area_size:
            raise SystemExit(f"{UMBRELLA_DIR}/{path.name}: root {root!r} is not a roadmap directory of "
                             f"{ROADMAP_DIR}/")
        self.root = root
        index = tree.roadmaps.get(root)
        self.index = index if index is not None and index.rel == f"{ROADMAP_DIR}/{root}" else None
        self.targets_name = f"{self.stem}-targets.md"
        self.state = read_state(path.with_name(self.targets_name))
        self.family = self.family_order()
        self.excluded_spans = self.find_excluded_layers()
        self.build()
        self.unread = self.find_unread()
        live = set(self.slug.values())
        # a slug that is no longer an item loses what was recorded for it
        self.vanished = [(slug, mark, kept) for slug, (mark, kept) in self.state.items()
                         if slug not in live and (mark != " " or kept)]

    def family_order(self) -> list[str]:
        """The roadmaps under TauCetiRoadmap/<root>/: the root's own README first, then in the
        order the root's README first links them (`Name/README.md`), then by name."""
        tree = self.tree
        names = [n for n, r in tree.roadmaps.items() if r.area == self.root and not r.completed]
        index = self.index.readme.text if self.index else ""

        def rank(n):
            if n == self.root:
                return (0, 0, n)
            pos = index.find(f"{n}/README.md")
            return (1, pos, n) if pos >= 0 else (2, 0, n)
        return sorted(names, key=rank)

    def find_excluded_layers(self) -> dict[Roadmap, list[tuple[int, int, str, str]]]:
        """For each roadmap of the family, (heading line, last line, id, title) of every layer whose
        heading's title is one of `exclude_layers`: the text after `Layer k` (a lettered id such as
        `Layer A` included, `layer_heading_id`) and the colon, full stop or dash after it, compared as
        written, its own punctuation at either end included. Its text runs to the next heading of the
        same or a higher level."""
        titles = set(self.config.get("exclude_layers", ()))
        out: dict[Roadmap, list[tuple[int, int, str, str]]] = {}
        self.unmatched_titles = sorted(titles)
        if not titles:
            return out
        for name in self.family:
            rm = self.tree.roadmaps[name]
            heads = rm.heading_rows()
            for i, (no, lvl) in enumerate(heads):
                label = HEADING.match(rm.readme.lines[no - 1]).group(2)
                ident = layer_heading_id(label)
                m = _id_at_start(label, ident, True, False) if ident else None
                if m is None:
                    continue
                rest = label.lstrip()[m.end():]
                title = rest[LAYER_TITLE_SEP.match(rest).end():].rstrip()
                if title not in titles:
                    continue
                end = next((nxt - 1 for nxt, nl in heads[i + 1:] if nl <= lvl), len(rm.readme.lines))
                out.setdefault(rm, []).append((no, end, ident, title))
        matched = {title for spans in out.values() for _n, _e, _i, title in spans}
        self.unmatched_titles = sorted(titles - matched)
        return out

    def excluded_line(self, rm: Roadmap, line: int, unit: Unit | None = None) -> bool:
        """Whether a line of the README of `rm` lies in the text of a layer that `exclude_layers` sets
        outside the goal; given a unit of `rm`, in the text of such a layer that does not hold the unit."""
        return any(a <= line <= b and not (unit is not None and a <= unit.line <= b)
                   for a, b, _i, _t in self.excluded_spans.get(rm, ()))

    def excluded(self, u: Unit) -> bool:
        """Whether the unit lies in the text of a layer that `exclude_layers` sets outside the goal."""
        return self.excluded_line(u.roadmap, u.line)

    def excluded_layer_of(self, rm: Roadmap, line: int) -> tuple[int, int, str, str]:
        """The innermost layer outside the goal (`exclude_layers`) whose text holds the line."""
        return max((s for s in self.excluded_spans[rm] if s[0] <= line <= s[1]), key=lambda s: s[0])

    def start(self, work) -> list[Unit]:
        """The units the closure starts from: every item of the root's roadmaps outside the excluded
        layers, `work` giving the items a unit stands for."""
        return list(dict.fromkeys(w for name in self.family
                                  for u in sorted(self.tree.roadmaps[name].units().values(), key=lambda u: u.line)
                                  for w in work(u) if not self.excluded(w)))

    def archived_target(self, r: Ref) -> tuple[Unit | None, tuple | None]:
        """(unit, key) that a citation of a completed roadmap (`Ref.archived`) is followed to: for an
        umbrella none, since a completed roadmap is never a member."""
        return None, None

    def order(self, u: Unit) -> tuple:
        """The fixed total order that breaks cycles: area (the root's last), roadmap, end of the
        unit's text, a nested unit before the one it is nested in."""
        rm = u.roadmap
        return (rm.area == self.root, rm.area, rm.name, u.end, -u.level, u.line)

    def file_order(self, u: Unit) -> tuple:
        rm = u.roadmap
        return (rm.area == self.root, rm.area, rm.name, u.line)

    def build(self) -> None:
        tree = self.tree
        family = set(self.family)
        by_pos: dict[Roadmap, tuple] = {}

        def refs_in(rm: Roadmap, a: int, b: int) -> list[Ref]:
            """The refs of the README of `rm` that begin at an offset in [a, b)."""
            if rm not in by_pos:
                refs = tree.refs(rm)
                by_pos[rm] = (refs, [r.pos for r in refs])
            refs, pos = by_pos[rm]
            return refs[bisect.bisect_left(pos, a):bisect.bisect_left(pos, b)]

        def clause_refs(u: Unit, source: str, a: int, first_ranked: bool,
                        keep=None) -> list[tuple[int, Ref]]:
            """(rank, ref) of the references of one statement of `u` whose clauses are not set aside:
            rank 1 for the first sentence of a `*Needs:*` or `*Prerequisites:*` line, which states
            the needs (`first_ranked`), rank 2 for the rest. Only units of the goal are read, so a
            reference written in the text of a layer outside it that does not hold `u` (a
            `Dependencies` subsection of an excluded layer nested in the unit's layer) is theirs, and
            creates no need; a unit of such a layer that the goal needs reads its own (and the net warns
            on what it does not read there, `find_unread`). A reference to a lettered layer counts only when
            the layer lies outside the goal. `keep(clause, ref)` selects the references read. With
            `route_choice`, a list on a `*Needs:*` line whose references `or` joins is a choice of route:
            none of it is a need, and the unit is held (`self.holds`)."""
            rm = u.roadmap
            if self.excluded(u):          # for the net: it reads the lines of the statement in the layers that hold it
                self.read_inside[(rm.name, a)].add(u)
            out = []
            for clause in rm.statements[(source, a)]:
                rank = 1 if first_ranked and clause.sentence == 0 else 2
                got = []
                for r in refs_in(rm, clause.start, clause.end):
                    if keep is not None and not keep(clause, r):
                        continue
                    if self.excluded_line(rm, bisect.bisect_right(rm.readme.starts, r.pos), u):
                        continue
                    if r.heading is not None and not self.excluded_line(*r.heading):
                        continue                  # a lettered layer of the goal: no unit, no need
                    self.consumed.add(id(r))
                    if r.pos in clause.aside:
                        if recording:
                            rule, cue = clause.aside[r.pos]
                            entry = self.set_aside.setdefault((rm.name, r.pos), (rule, cue, rm, []))
                            if r.what not in entry[3]:
                                entry[3].append(r.what)
                        continue
                    got.append((rank, r))
                if self.route_choice and source == "*Needs:*" and len(got) > 1:
                    routes = [rs for rs, alt in ref_lists(rm.plain, [r for _k, r in got]) if alt]
                    if routes:
                        if recording:
                            hold(u, "route choice " + ", ".join(" or ".join(dict.fromkeys(
                                r.what.replace(" (*Needs:*)", "") for r in rs)) for rs in routes))
                        dropped_refs = {id(r) for rs in routes for r in rs}
                        got = [x for x in got if id(x[1]) not in dropped_refs]
                out += got
            return out

        def hold(u: Unit, reason: str) -> None:
            reason = held_reason(reason)
            if reason not in self.holds[u]:
                self.holds[u].append(reason)

        scopes: dict[tuple, dict] = {}

        def block_scopes(rm: Roadmap, layer: Unit, a: int) -> dict[int, tuple]:
            """For each clause of the `Dependencies` subsection at `a` read for the sections of `layer`,
            by identity: the sections it is about (None: every section that has no line of its own),
            the line where it names them in more than one list (they are then held), and the
            references to the layer's sections, which are no needs. A clause is about the sections of
            the layer it names by `§` or `Section` (`layer_sections`); a clause that names none, about
            those of the clause before it in its sentence."""
            if (rm, layer.line, a) not in scopes:
                out, prev = {}, (None, None)
                ids = {id(r) for c in rm.statements[("Dependencies", a)] for r in refs_in(rm, c.start, c.end)
                       if r.target is not None and r.target.roadmap is rm and r.target.kind != "layer"
                       and layer.line < r.target.line <= layer.end}
                for n, c in enumerate(rm.statements[("Dependencies", a)]):
                    if n and c.sentence != rm.statements[("Dependencies", a)][n - 1].sentence:
                        prev = (None, None)
                    lists = layer_sections(rm, layer, c, ids)
                    if lists:
                        line = bisect.bisect_right(rm.readme.starts, c.start) if len(lists) > 1 else None
                        prev = (frozenset(u for us in lists for u in us), line)
                    out[id(c)] = (*prev, ids)
                scopes[(rm, layer.line, a)] = out
            return scopes[(rm, layer.line, a)]

        def layer_sections(rm: Roadmap, layer: Unit, clause, ids: set[int]) -> list[list[Unit]]:
            """The sections of `layer` that a clause names by `§`, `§§` or `Section` and the ids listed after
            it, or by a link (`Clause.links`), whose text may leave out the sign, as lists (`REF_JOIN`); not an
            id the reader took for a citation of another roadmap (`rm.cite_runs`), resolved or not. A clause that
            says nothing after its links to sections and has no reference but to the layer's sections (`ids`) is
            an item of a list of inputs (`The inputs are [2.1 First](#…); Alpha §1.1`): its links name none."""
            a, b = clause.start, clause.end
            text, found = rm.plain[a:b], []

            def put(link: Link, shown: str) -> str:
                return text[:link.start - a] + shown + text[link.end - a:]
            for link in clause.links:
                text = put(link, "\x01" * (link.end - link.start))
            if clause.links and (SAYS_MORE.search(GAP_ASIDE.sub(" ", text[clause.links[0].end - a:]))
                                 or any(id(r) not in ids for r in refs_in(rm, a, b))):
                for link in clause.links:
                    if not link.why and link.kind == "section":      # its id for its text, with a sign where one fits
                        size = link.end - link.start
                        text = put(link, ("§" + link.id)[-size:].ljust(size))
            runs = [(s - a, e - a) for s, e in rm.cite_runs if s < b and e > a]
            for m in SECTION_RUN.finditer(text):
                toks = [t for t in re.finditer(r"(" + SECTION_ID + r")(\s*[–-]\s*)?", m.group(0))
                        if not any(s <= m.start() + t.start() < e for s, e in runs)]
                idents, i = [], 0
                while i < len(toks):
                    t = toks[i].group(1).rstrip(".")
                    if toks[i].group(2) and i + 1 < len(toks):
                        e = toks[i + 1].group(1).rstrip(".")
                        idents += rm.readme.expand_range(t, e, False) or [t, e]
                        i += 2
                        continue
                    idents.append(t)
                    i += 1
                units = []
                for t in idents:
                    r = tree.resolve(rm, "section", t)
                    if r is not None and r[0].kind != "layer" and layer.line < r[0].line <= layer.end:
                        units.append(r[0])
                if not units:
                    continue
                if found and REF_JOIN.fullmatch(GAP_ASIDE.sub(" ", text[found[-1][1]:m.start()])):
                    found[-1] = (found[-1][0] + units, m.end())
                else:
                    found.append((units, m.end()))
            return [list(dict.fromkeys(us)) for us, _e in found]

        def stated(u: Unit) -> list[tuple[int, Ref]]:
            """What a section needs: the references on its own `*Needs:*` and `*Prerequisites:*`
            lines; without one, the references in the `Dependencies` subsections of its layer of
            the sentences about it (`block_scopes`), but not in the text of a layer nested in it that
            is outside the goal (one that does not hold the section, `clause_refs`). A sentence that
            names the layer's sections in more than one list holds them."""
            rm = u.roadmap
            tree.refs(rm)
            own = [a for no, a, b in rm.needs if (rm.owner[no] is u if u.structural else u.line <= no <= u.end)
                   and not self.excluded_line(rm, no, u)]
            if own:
                return [x for a in own for x in clause_refs(u, "*Needs:*", a, True)]
            self.without_needs[rm.name] += recording
            layer = rm.layer_of(u)
            spans = rm.dependency_spans(layer) if layer is not None else []
            if recording and not any(rm.plain[c.start:c.end].strip() and (scope is None or u in scope)
                                     for a, _b in spans for c in rm.statements[("Dependencies", a)]
                                     for scope in block_scopes(rm, layer, a)[id(c)][:1]):
                self.unstated.append(u)
            if layer is None:
                return []
            out = []
            for a, b in spans:
                about = block_scopes(rm, layer, a)

                def keep(clause, r, about=about):
                    scope, _line, ids = about[id(clause)]
                    return id(r) not in ids and (scope is None or u in scope)
                out += clause_refs(u, "Dependencies", a, False, keep)
                for scope, line, ids in about.values():
                    self.consumed |= ids                  # read: they say whom the sentence is about
                    if line is not None and u in scope and recording:
                        hold(u, f"Dependencies line {line} names sections of the layer in more than one place")
            return out

        def layer_stated(u: Unit) -> list[tuple[int, Ref]]:
            """What a layer item (a layer without sections of the goal, `work`) needs: the
            references on every `*Needs:*` and `*Prerequisites:*` line in its text, and in its own
            `Dependencies` subsection the citations and the ids of its own roadmap, but none written
            in the text of a layer nested in it that is outside the goal (`clause_refs`)."""
            rm = u.roadmap
            tree.refs(rm)
            if work(u) != [u]:                    # an item for its own text beside its sections (`own_text`)
                return [x for no, a, b in rm.needs if rm.owner[no] is u and not self.excluded_line(rm, no, u)
                        for x in clause_refs(u, "*Needs:*", a, True)]
            lines = [a for no, a, b in rm.needs if u.line <= no <= u.end]
            if recording and not lines and not rm.dependency_spans(u):
                self.unstated.append(u)
            rs = [x for a in lines for x in clause_refs(u, "*Needs:*", a, True)]
            rs += [x for a, b in rm.dependency_spans(u) for x in clause_refs(u, "Dependencies", a, False)]
            best: dict[int, tuple[int, Ref]] = {}
            for rank, r in rs:
                if id(r) not in best or rank < best[id(r)][0]:
                    best[id(r)] = (rank, r)
            return list(best.values())

        def enclosing_layers(u: Unit) -> set:
            out, w = set(), u.roadmap.layer_of(u)
            while w is not None:
                out.add(w)
                w = u.roadmap.layer_of(w)
            return out

        expanded: dict[Unit, list[Unit]] = {}

        def work(v: Unit) -> list[Unit]:
            """The items a need of `v` stands for: `v` itself, unless it is a layer with sections,
            which no pull request completes as such (it is done when its sections are): then every
            section in it, and so on through the layers nested in it. In a layer of the goal, what
            lies in a nested layer outside the goal (`exclude_layers`) counts for nothing: a layer
            of the goal whose units all lie in such layers is a layer without sections, an item
            itself, which needs what its own lines name (`layer_stated`). Never empty."""
            if v not in expanded:
                parts = v.roadmap.contents(v) if v.kind == "layer" else []
                if not self.excluded(v):
                    parts = [p for p in parts if not self.excluded(p)]
                expanded[v] = list(dict.fromkeys(w for p in parts for w in work(p))) if parts else [v]
                if parts and self.own_text and own_text(v):
                    expanded[v].insert(0, v)
            return expanded[v]

        def own_text(v: Unit) -> bool:
            """Whether a `*Needs:*` or `*Prerequisites:*` line lies in the layer's own text, outside its
            sections and nested layers (and outside the layers nested in it that the goal excludes)."""
            rm = v.roadmap
            tree.refs(rm)
            return any(rm.owner[no] is v and not self.excluded_line(rm, no, v) for no, _a, _b in rm.needs)

        lettered_layers: dict[tuple[Roadmap, int], tuple[Unit, list[Unit]]] = {}

        def lettered(rm: Roadmap, line: int) -> tuple[Unit, list[Unit]]:
            """The lettered layer defined at `line`, which no unit carries, as a layer, and the items a need
            of it stands for. Its text runs to the next heading of its level or a higher one; defined by a
            bold label, to the next heading or the next bold label of a layer, as a numeric layer's label
            does. A need of it is a need of every unit in its text, through the layers nested in it, as for
            a layer that has sections (`work`); when its text holds none, of nothing."""
            if (rm, line) not in lettered_layers:
                heads = dict(rm.heading_rows())
                if line in heads:
                    end = next((no - 1 for no, lvl in heads.items() if no > line and lvl <= heads[line]),
                               len(rm.readme.lines))
                else:
                    end = next((no - 1 for no, kind, label, _r in rm.readme.rows
                                if no > line and (kind == "heading" or kind == "bold" and layer_heading_id(label))),
                               len(rm.readme.lines))
                layer = Unit(rm, line, heads.get(line, 7), None, "layer", end, False, "heading")
                items = list(dict.fromkeys(w for p in rm.contents(layer) for w in work(p)))
                lettered_layers[(rm, line)] = (layer, items)
            return lettered_layers[(rm, line)]

        recording = True                          # a unit of the goal: its set-aside references are counted
        self.consumed: set[int] = set()           # the references some unit's statement reads (`clause_refs`)
        # (roadmap, statement) -> the units of the goal in an excluded layer that read the statement
        self.read_inside: dict[tuple[str, int], set] = collections.defaultdict(set)
        all_keys: dict[Unit, dict] = collections.defaultdict(lambda: collections.defaultdict(set))
        self.serves: dict[Unit, set] = collections.defaultdict(set)
        self.without_needs: collections.Counter = collections.Counter()
        self.unstated: list[Unit] = []            # units of the goal that state no need (`stated`)
        self.own_layer = 0
        self.set_aside: dict[tuple[str, int], tuple] = {}       # clauses whose references create no need
        self.excluded_needs: list[tuple[Unit, Ref]] = []         # the goal's needs of a unit of an excluded layer
        self.holds: dict[Unit, list[str]] = collections.defaultdict(list)   # why an item waits for a reader
        self.edge_where: dict[tuple[Unit, Unit], list[str]] = collections.defaultdict(list)   # `Citer:line`
        edge_rank: dict[tuple[Unit, Unit], int] = {}
        roots = self.start(work)
        # the items the layers outside the goal would have been
        excluded_items = {w for rm in self.excluded_spans for u in rm.units().values() if self.excluded(u)
                          for w in work(u)}
        deps: dict[Unit, list[Unit]] = {}
        met: dict[int, Ref] = {}                  # refs that create no dependency, by identity
        queue, seen = list(reversed(roots)), set(roots)
        while queue:
            u = queue.pop()
            rm = u.roadmap
            out = []
            mine = enclosing_layers(u)
            for rank, r in (layer_stated(u) if u.kind == "layer" else stated(u)):
                if r.heading is not None:                 # a lettered layer outside the goal: followed
                    layer, needed = lettered(*r.heading)
                    if layer.roadmap is rm and layer.line < u.line <= layer.end:
                        self.own_layer += 1               # a unit never needs the layer it is in
                        continue
                    self.excluded_needs.append((u, r))
                else:
                    target, key = (r.target, r.key) if r.target is not None else self.archived_target(r)
                    if target is None:
                        met[id(r)] = r
                        if self.hold_unresolved and r.why != "completed":
                            hold(u, "unresolved reference " + r.what.replace(" (*Needs:*)", "")
                                 .replace(" (Dependencies)", ""))
                        continue
                    if target is u:                       # a self-dependency, dropped
                        continue
                    if target in mine:
                        self.own_layer += 1               # a unit never needs the layer it is in
                        continue
                    if self.excluded(target):             # followed, as any need
                        self.excluded_needs.append((u, r))
                    needed = work(target)
                    if needed == [target]:
                        all_keys[target][key].add(rm.name)
                for v in needed:
                    out.append(v)
                    edge_rank[(u, v)] = min(edge_rank.get((u, v), rank), rank)
                    if r.where not in self.edge_where[(u, v)]:
                        self.edge_where[(u, v)].append(r.where)
                    if rm.name in family and v.roadmap is not rm:
                        self.serves[v].add(rm.name)
            deps[u] = list(dict.fromkeys(v for v in out if v is not u))     # self-dependencies dropped
            for v in deps[u]:
                if v not in seen:
                    seen.add(v)
                    queue.append(v)
        # and those of their units in the goal that only a citation finds
        self.excluded_items = len(excluded_items | {u for u in seen if self.excluded(u)})
        # the units of the member roadmaps outside the goal read their statements too, so that the net
        # (`find_unread`) asks only about what no unit reads; nothing they read is counted
        recording = False
        self.reached = {u.roadmap.name for u in seen}     # the READMEs the goal itself reads
        areas = {u.roadmap.area for u in seen} | {self.root}
        self.member_roadmaps = sorted((r for r in tree.roadmaps.values() if not r.completed and r.area in areas),
                                      key=lambda r: r.rel)
        for r in self.member_roadmaps:
            for u in sorted(r.units().values(), key=lambda u: u.line):
                if u not in seen and not self.excluded(u):
                    if u.kind != "layer":
                        stated(u)
                    elif work(u) == [u]:
                        layer_stated(u)
        units = sorted(seen, key=self.order)
        # cycles: inside a strongly connected component keep only the dependencies on an earlier unit
        rank = {u: i for i, u in enumerate(units)}
        edges = {u: sorted(deps[u], key=rank.get) for u in units}
        self.stated_edges = {u: list(e) for u, e in edges.items()}
        comps = [c for c in strongly_connected(units, edges) if len(c) > 1]
        dropped = []
        self.edge_rank = edge_rank
        for comp in comps:
            # A stated need (rank 1) outranks an inferred one (rank 2). The cycles among stated
            # needs alone are broken by the order: inside each, a need is kept when it points to an
            # earlier unit. A stated need on a later unit is then tried again, the nearest first,
            # and kept unless it would close a cycle with what is kept, so that none is dropped
            # that could stay. Then each inferred need is added in the same way, those pointing to
            # an earlier unit first.
            comp = sorted(comp, key=rank.get)
            inside = set(comp)
            kept = {u: [v for v in edges[u] if v in inside and edge_rank[(u, v)] == 1] for u in comp}
            again = []
            for sub in strongly_connected(comp, kept):
                within = set(sub)
                for u in sub if len(sub) > 1 else ():
                    for v in [v for v in kept[u] if v in within and rank[v] > rank[u]]:
                        kept[u].remove(v)
                        again.append((u, v))

            def closes(u, v) -> bool:             # does u lie on a kept path from v?
                seen_v, todo = {v}, [v]
                while todo and u not in seen_v:
                    for w in kept[todo.pop()]:
                        if w not in seen_v:
                            seen_v.add(w)
                            todo.append(w)
                return u in seen_v

            inferred = [(u, v) for u in comp for v in edges[u] if v in inside and edge_rank[(u, v)] == 2]
            for u, v in (sorted(again, key=lambda e: (rank[e[1]] - rank[e[0]], rank[e[0]], rank[e[1]]))
                         + sorted(inferred, key=lambda e: (rank[e[1]] > rank[e[0]], rank[e[0]], rank[e[1]]))):
                if closes(u, v):
                    dropped.append((u, v))
                else:
                    kept[u].append(v)
            for u in comp:
                edges[u] = sorted([v for v in edges[u] if v not in inside] + kept[u], key=rank.get)
        assert not [c for c in strongly_connected(units, edges) if len(c) > 1]
        # the longest chain of needs, along a topological order of the acyclic graph
        order: list[Unit] = []                   # every unit after the units it needs
        done: set = set()
        for start in units:
            work_stack = [(start, 0)]
            while work_stack:
                u, i = work_stack.pop()
                if i == 0:
                    if u in done:
                        continue
                    done.add(u)
                if i < len(edges[u]):
                    work_stack.append((u, i + 1))
                    if edges[u][i] not in done:
                        work_stack.append((edges[u][i], 0))
                else:
                    order.append(u)
        depth: dict[Unit, int] = {}              # the units on its longest chain of needs
        for u in order:
            depth[u] = 1 + max((depth[v] for v in edges[u]), default=0)
        self.depth = depth
        self.units, self.edges, self.dropped, self.comps = units, edges, dropped, comps
        refs = list(met.values())
        self.completed = sum(1 for r in refs if r.why == "completed")
        self.unresolved = sorted((r for r in refs if r.why != "completed"),
                                 key=lambda r: (r.where.split(":")[0], int(r.where.split(":")[1]), r.what))
        self.name_units(all_keys)

    def name_units(self, all_keys) -> None:
        """Each unit's (kind, id), from its README alone (`Roadmap.unit_name`); only a line that names
        no id resolving to it is named by the id it is cited by. A slug starts with the roadmap's id
        (`roadmap_ids.py`), which archival keeps, so a section has one key in every list."""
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
            slug = make_slug(self.tree.id_of[u.roadmap], *key)
            if not valid_slug(slug):
                raise SystemExit(f"{u.roadmap.rel}/README.md:{u.line}: the item's name {slug!r} is not a "
                                 "valid slug")
            if slug in slugs:
                o = slugs[slug]
                raise SystemExit(f"two items would be named {slug}: {o.roadmap.rel}/README.md:{o.line} and "
                                 f"{u.roadmap.rel}/README.md:{u.line}")
            slugs[slug] = u
        self.slug = {u: s for s, u in slugs.items()}
        self.duplicates = sum(n - 1 for rm in {u.roadmap for u in self.units} for n in rm.leading().values() if n > 1)

    def net_statements(self, rm: Roadmap):
        """(line, start, end of the reader's statement or None, end) of each statement of dependency of
        `rm` the net looks at: each `*Needs:*` or `*Prerequisites:*` paragraph, to the next label in it
        (`*Lean:*`, as the reader ends it) or else to a blank line, a heading, a fence, a quote, a table or
        a line that opens with a label (`NET_PARAGRAPH_END`), a list after the label included; and the text
        of each subsection whose heading starts with `Dependencies`. A label that opens its line opens a
        statement; one in running text named as a word of it (`the *Needs:* lines here name ...`,
        `NET_LABEL_AS_WORD`) does not."""
        rd = rm.readme
        lines, starts = rd.lines, rd.starts
        for no, a, b in rm.needs:
            before = rd.text[starts[no - 1]:a]
            before = before[:[m.start() for m in NEEDS_LABEL.finditer(before)][-1]]
            if NET_OPENS_LINE.fullmatch(before):        # a label that opens its line opens a statement,
                if no > 1 and lines[no - 2].strip() and NET_WORD_BEFORE_LABEL.search(lines[no - 2]):
                    continue                            # unless a sentence goes on into it (`... on the⏎*Needs:*`)
            elif NET_LABEL_AS_WORD.match(rd.text, a) or NET_WORD_BEFORE_LABEL.search(before) or \
                    before.rstrip()[-1:] not in tuple(".):*]\"”"):
                continue                                # the label named in running text (`; *Needs:* at the end`)
            end = b
            if b >= len(rd.text) or rd.text[b] == "\n":       # not cut at a label: the paragraph, and a list after it
                j = bisect.bisect_right(starts, b)
                while j < len(lines) and lines[j].strip() and not NET_PARAGRAPH_END.match(lines[j]):
                    j += 1
                end = max(b, starts[j - 1] + len(lines[j - 1]))
            yield no, a, b, end
        heads = rm.heading_rows()
        for i, (no, lvl) in enumerate(heads):
            title = HEADING.match(lines[no - 1]).group(2).strip()
            if not title.startswith("Dependencies"):
                continue
            end = next((nxt - 1 for nxt, nl in heads[i + 1:] if nl <= lvl), len(lines))
            a = starts[no] if no < len(lines) else len(rd.text)
            b = max(a, starts[end - 1] + len(lines[end - 1]))
            yield no, a, (b if title == "Dependencies" else None), b

    def excluded_unit(self, rm: Roadmap, kind: str, ident: str) -> tuple[int, str] | None:
        """(line, label) of the unit of an excluded layer that `ident` names in the README of `rm`, as a layer
        (`Layer 8`), a section (`§8.1`) or a bare section id (`8.1`), looked up as the reader looks it up;
        None when it names none."""
        rd = rm.readme
        d = rd.find_definition(ident, kind == "layer")
        as_layer = d is not None and kind == "layer"
        if d is None and (kind == "section" or kind == "layer" and not ident.isdigit()):
            d = rd.find_definition(ident, kind == "section")
            as_layer = d is not None and kind == "section"
        if d is None or not self.excluded_line(rm, d[0]):
            return None
        row = rm.row(d[0])
        is_layer = row[0] == "heading" and layer_heading_id(row[1]) is not None and kind != "bare" and \
            _id_at_start(row[1], ident, True, False) is not None
        if kind == "bare" and row[0] != "other" and (own_label(row[1]) or ("section", ""))[0] == "layer":
            return None
        return d[0], (f"Layer {ident}" if as_layer or is_layer else f"§{ident}")

    def net_names(self, t: str) -> list[tuple[int, int, str]]:
        """(start, end, name) of each roadmap named in `t` by its directory name (`FamRoute`, `FamRoute's`,
        `FamRoute.8.1`), and of each roadmap with a layer outside the goal named in words (`Fam Route`,
        `fam-route`: its words in any case, joined by spaces, hyphens or a line break)."""
        present = frozenset(WORDS.findall(t)) & self.tree.names
        if present not in self.net_patterns:
            self.net_patterns[present] = re.compile(r"\b(?:" + name_alternation(present) + r")\b")
        out = [(m.start(), m.end(), m.group(0)) for m in self.net_patterns[present].finditer(t)] if present else []
        taken = {(a, b) for a, b, _n in out}
        for name, pattern in self.net_words.items():
            out += [(m.start(), m.end(), name) for m in pattern.finditer(t) if (m.start(), m.end()) not in taken]
        return sorted(out)

    def net_defines(self, name: str, ident: str) -> bool:
        rd = self.tree.roadmaps[name].readme
        return rd.find_definition(ident, True) is not None or rd.find_definition(ident, False) is not None

    def find_unread(self) -> list[str]:
        """The net under the exclusion check: each place in a statement of dependency of a member roadmap
        (`net_statements`) that names a layer or section `exclude_layers` sets outside the goal
        (`net_mentions`, on the text as it shows, `net_visible`; the units inside a range included), where
        the reader took no reference to that unit at that very place (a `Ref` of `self.consumed` whose span
        covers it: a need, or set aside by a cue). Whose unit an id is: that of the roadmap of
        `of Name` right after it (`net_owner_after`), whether that roadmap has it or not; else of a name that
        governs the list it stands in (`net_owner`, `net_list_only`), when that roadmap has the id or the id
        follows the name with no joiner between (`Name §3.3`), and else the README's own; no roadmap's
        when a source stands right before it (`net_attributed`: `Lee I §2.2`, `AMFSW §4.3`, and a locator
        word, `Theorem 2.1`); else of the README's own roadmap and of every roadmap its clause names
        (`net_clause`: `§8.1 in FamRoute`, `FamRoute, in particular §8.1`). An id the reader read as a unit
        of another roadmap (`Alpha §8.1`, `§8.1 of Alpha`, a unit of the README's own roadmap) is that
        roadmap's. As an error: the place, at the label of a `*Needs:*` paragraph, and what to do. Nothing
        in the text of a layer outside the goal is an error; in what a unit of the goal reads there (the
        lines of a statement it reads, `clause_refs`, that lie in the excluded layers that hold it, wherever
        the statement starts, headings aside) the same finding is a warning (`self.unread_inside`), and the
        rest of that text is not looked at."""
        self.unread_inside: list[str] = []
        if not self.excluded_spans:
            return []
        tree, out, warn = self.tree, {}, {}
        by_name = {q.name: q for q in self.excluded_spans}
        self.net_patterns: dict[frozenset, re.Pattern] = {}
        self.net_words = {name: re.compile(r"(?<![\w-])" + r"[\s-]*".join(
            re.findall(r"[A-Z]+(?=[A-Z][a-z]|\d|$)|[A-Z]?[a-z]+|\d+", name)) + r"(?![\w-])", re.I) for name in by_name}
        for rm in self.member_roadmaps:
            refs = tree.refs(rm)
            pos = [r.pos for r in refs]
            own = {r.pos for r in refs if not r.citation and (r.target is not None or r.heading)}
            local = sorted((at, at + len(i), rm.name) for clauses in rm.statements.values() for c in clauses
                           for _k, i, _r, at in c.ids if at in own)
            cited = sorted(rm.cite_spans)
            both = sorted(cited + local)
            for no, a, b, end in self.net_statements(rm):
                seg, src = net_visible(rm.plain[a:end])   # the text as it reads, and where each character is
                seg = named_in_words(seg, tree.words, rm.name)   # `[class field theory](…) Layer 7`
                names = self.net_names(seg)
                if rm not in self.excluded_spans and not any(n in by_name for _s, _e, n in names):
                    continue
                read = [(r.span, (r.heading[0].name, r.heading[1]) if r.heading
                         else (r.target.roadmap.name, r.target.line))
                        for r in refs[bisect.bisect_left(pos, a):bisect.bisect_left(pos, end)]
                        if id(r) in self.consumed and (r.heading or r.target)]
                source_end, sourced_leads = None, set()   # the references that are a source's: their end, lists
                links = [(m.start(1), m.end(1), m.group(0)[m.end(1) - m.start():].startswith("](#"))
                         for m in NET_LINK.finditer(rm.plain, a, end)]    # link texts, and whether to an anchor here
                for kind, ident, off, frm, plural, lead in net_mentions(seg, tree.names):
                    at = a + src[off]                     # where the id stands in the README
                    link = next((here for p, e, here in links if p <= at < e), None)
                    rest = NET_THIS_ROADMAP.search(seg, off + len(ident), net_clause(seg, off)[1])
                    said = rest is not None and net_list_only(seg[off + len(ident):rest.start()])
                    mine = said or link is True        # the README's own, said so in words or by a link to here
                    line = bisect.bisect_right(rm.readme.starts, at)
                    inside = self.excluded_line(rm, line)
                    readers = self.read_inside.get((rm.name, a), ())
                    if inside and (rm.row(line)[0] == "heading" or not any(not self.excluded_line(rm, line, v)
                                                                           for v in readers)):
                        continue                     # inside: a heading, or a line no unit of the goal reads
                    if not rm.readme.lines[no - 1].lstrip().startswith("#"):
                        line = no                    # a *Needs:* paragraph: at its label, as the reader's references
                    # `§8.1 from this roadmap` is the README's own whatever stands before it; `§10.1 of Alpha` is
                    # Alpha's, whether Alpha has it or not
                    explicit = rm.name if said else net_owner_after(seg, off + len(ident), names, plural)
                    owner = explicit
                    found = None if owner else net_owner(seg, off, names)
                    if found and net_list_only(seg[found[1]:found[2]]):
                        owner = found[0]                 # the name governs the list (`Alpha 3.1, 2.1`)
                        # right after the name (`Name §3.3`, `` `Name §3.3` ``) it is that roadmap's in any case
                        explicit = None if NET_JOINER.search(seg, found[1], found[2]) else owner
                    governed = owner is not None
                    if owner is not None and not explicit and owner != rm.name and not self.net_defines(owner, ident):
                        owner = None                     # that roadmap has no such unit: it may be the README's own
                    # a link to an anchor here, or `from this roadmap`, says it is no source's (`Import §8.1 from
                    # this roadmap`, `Kato §9.1; [Layer 8](#…)`)
                    sourced = owner is None and not governed and not mine and (lead in sourced_leads or net_attributed(
                        seg, lead, kind, tree.names) or link is None and source_end is not None and
                        source_end <= lead and NET_SOURCE_GAP.fullmatch(seg, source_end, lead) is not None)
                    if sourced:
                        source_end = max(source_end or 0, off + len(ident))
                        sourced_leads.add(lead)
                    if owner is not None:
                        qs = [by_name[owner]] if owner in by_name else []
                    elif sourced:
                        qs = []                          # a source's (`Lee I §2.2`, `AMFSW §4.3`), no roadmap's
                    elif governed:
                        qs = [rm] if rm in self.excluded_spans else []
                    elif mine:                           # `§8.1 above`, `[§8.1](#81-…)`: the README's own
                        qs = [rm] if rm in self.excluded_spans else []
                    else:                                # the README's own roadmap, or one named in the clause
                        c0, c1 = net_clause(seg, off)
                        qs = ([rm] if rm in self.excluded_spans else []) + [by_name[n] for n in sorted(
                            {n for p, e, n in names if c0 <= p and e <= c1 and n in by_name and n != rm.name})]
                    for q in qs:
                        spans = cited if q is rm else both
                        k = bisect.bisect_right(spans, (at, float("inf"), ""))
                        if any(p <= at < e and name != q.name for p, e, name in spans[max(0, k - 8):k]):
                            continue                 # read as another roadmap's unit
                        inner = q.readme.expand_range(frm, ident, kind == "layer") if frm else None
                        for i in [ident] + [i for i in inner or () if i not in (frm, ident)]:
                            hit = self.excluded_unit(q, kind, i)
                            # read here: a reference the reader took at this very place, to this unit
                            if hit and not any(s0 <= at < s1 and key == (q.name, hit[0]) for (s0, s1), key in read):
                                named_as = hit[1] if q is rm else f"{q.name} {hit[1]}"
                                (warn if inside else out)[(rm.rel, line, q.name, hit[1])] = (
                                    f"{UMBRELLA_DIR}/{self.path.name}: {rm.rel}/README.md:{line}: names {q.name} "
                                    f"{hit[1]}, a unit of a layer that `exclude_layers` names, in a form that is not "
                                    f"read: if the need is real, write `{named_as}` on a *Needs:* line of the unit "
                                    f"that needs it; if it is stated in error, correct it")
        self.unread_inside = [warn[k] for k in sorted(warn)]
        return [out[k] for k in sorted(out)]

    def excluded_problems(self) -> list[str]:
        """Each need of a unit of the goal on a unit of a layer outside it, or on a lettered layer
        outside it, which the goal follows, as a line of information for `--stats`: the place, the
        unit that needs, the reference, the innermost excluded layer that holds the unit needed and its
        title; by file, line and the reference."""
        out = []
        for u, r in self.excluded_needs:
            line = r.where.rsplit(":", 1)[1]
            rm, at = r.heading or (r.target.roadmap, r.target.line)
            _a, _b, ident, title = self.excluded_layer_of(rm, at)
            out.append(((u.roadmap.rel, int(line), r.what),
                        f"{u.roadmap.rel}/README.md:{line}: {self.slug[u]} needs {r.what}, in {rm.name} Layer {ident} "
                        f"({title})"))
        return list(dict.fromkeys(text for _key, text in sorted(out)))

    # --- the files ---

    def members(self) -> list[str]:
        areas = sorted({u.roadmap.area for u in self.units} - {self.root})
        return [self.root] + areas

    def unit_label(self, u: Unit) -> str:
        label = label_of(*self.name[u])
        return f"{u.roadmap.name} {label}" if self.tree.area_size[u.roadmap.area] > 1 else label

    def title(self, u: Unit) -> str:
        kind, ident = self.name[u]
        d = u.roadmap.readme.find_definition(ident, kind == "layer")
        if d is not None and d[0] == u.line:
            return d[2]
        kind_, label = u.roadmap.row(u.line)
        own = own_label(label) if kind_ != "other" else None
        if own:                                # a leading id that another heading has first
            m = _id_at_start(label, own[1], own[0] == "layer", False) or _id_at_start(label, own[1], False, True)
            if m:
                return label.lstrip()[m.end():].strip(" :.—–-")
        return ""

    def saved(self, u: Unit) -> tuple[str, list[str]]:
        """The mark and the clauses recorded for the unit that its item shows."""
        return self.state.get(self.slug[u], (" ", []))

    def item(self, u: Unit) -> str:
        kind, ident = self.name[u]
        label = label_of(kind, ident)
        if self.aliases[u]:                    # the other ids of its heading stay visible
            label += " [" + ", ".join(self.aliases[u]) + "]"
        desc = description(label, self.title(u), ": " if kind == "layer" else " ")
        clauses = []
        citers = [n for n in self.family if n in self.serves[u]]
        if citers:
            shown = ", ".join(citers[:SERVES_MAX])
            more = len(citers) - SERVES_MAX
            clauses.append(f"serves: {shown}" + (f" and {more} more" if more > 0 else ""))
        mark, kept = self.saved(u)
        clauses += kept                       # recorded in the file, kept by slug, before `needs:`
        if self.holds.get(u) and mark not in "xX~":
            mark = "~"
            clauses.append("held: " + ", ".join(self.holds[u]))
        clauses.append(f"fp: {self.tree.fingerprint(u)[:FP_SHOWN]}")
        needs = sorted(self.edges[u], key=self.file_order)
        clauses.append("needs: " + (", ".join(self.slug[v] for v in needs) if needs else "none"))
        return f"- [{mark}] `{self.slug[u]}` — {desc} ({'; '.join(clauses)})"

    def targets_text(self) -> str:
        tree, root = self.tree, self.root
        title = self.stem
        if self.index:
            for line in self.index.readme.lines:
                if line.startswith("# "):
                    title = f"{self.stem}: " + re.sub(r"(?i)^roadmap:\s*", "", line[2:].strip())
                    break
        goal = self.config.get("goal") or self.config.get("description") or \
            f"what the roadmaps under {ROADMAP_DIR}/{root}/ state."
        paragraphs = [
            f"Goal: {goal}",
            f"Each item is a section of a roadmap that the goal needs, directly or through other items, or a "
            f"layer that has no sections; a need of a layer that has sections is a need of each of its "
            f"sections. `needs:` names every item it depends on: what its *Needs:* or *Prerequisites:* lines "
            f"name or, for a section that has none, what the sentences about it in the Dependencies subsection "
            f"of its layer name (a sentence that names none of the layer's sections is about every one); for "
            f"a layer, also what its own Dependencies subsection names; a reference that a negation governs, "
            f"or that is named as a consumer, creates no need. An item marked `[~]` with a `held:` clause waits "
            f"until its README says what it needs: a Dependencies sentence names its layer's sections in more "
            f"than one place. `serves:` names the roadmaps under "
            f"{ROADMAP_DIR}/{root}/ whose units need the item directly. An item is done when its targets are "
            f"in the library. Its slug is the roadmap's name and the id its heading starts with; other ids of "
            f"the heading follow the id in brackets. The area {root} comes last.",
            "`fp:` is the start of the item's fingerprint under the rule the `fingerprint-rule` line names: a "
            "SHA-256 of the item's own text, its roadmap's opening material, its layer's introduction and "
            "Dependencies subsection, and the signatures of the `Suggested.lean` declarations its text names. "
            "It changes when what the item asks for may have changed, and not when another section is edited; "
            "a goal's items file gives the same section the same fingerprint.",
            f"This file is generated by `{SCRIPT}` from the roadmaps' READMEs. Everything is regenerated "
            f"except an item's mark and the clauses the generator does not write, which are kept by slug; the "
            f"worker detects completed items from merged pull requests, and a tick records one in the file. "
            f"It is regenerated once a day, and at once when the umbrella's own files or the generator change. "
            f"A line starting with `>` records a dependency dropped to break a cycle.",
        ]
        out = [f"# {title}", FP_RULE_LINE]
        for i, p in enumerate(paragraphs):
            out += ([""] if i else []) + textwrap.wrap(p, WRAP, break_long_words=False, break_on_hyphens=False)
        by_area = collections.defaultdict(list)
        for u in sorted(self.units, key=self.file_order):
            by_area[u.roadmap.area].append(u)
        dropped = collections.defaultdict(list)
        for u, v in sorted(self.dropped, key=lambda e: (self.file_order(e[0]), self.file_order(e[1]))):
            dropped[u.roadmap.area].append(f"> Dropped to break a cycle: `{self.slug[u]}` needs `{self.slug[v]}`.")
        for area in self.members()[1:] + [root]:
            out += ["", f"## {area}"]
            out += [self.item(u) for u in by_area[area]]
            out += dropped[area]
        return list_text(out, MARKER)

    def toml_text(self) -> str:
        stem, root = self.stem, self.root
        excluding = "exclude_layers" in self.config
        by_hand = "`description`, `goal`, `root` and `exclude_layers`" if excluding else \
            "`description`, `goal` and `root`"
        header = [
            f"The umbrella {stem}, for `tauceti work --roadmap-only {stem}`: the roadmap areas that the "
            f"roadmaps under {ROADMAP_DIR}/{root}/ need. With `--roadmap-only {stem}` alone the worker authors "
            f"in a member it draws, preferring the targets of its `sections`. The target list alone keeps new "
            f"authoring to its items: a round takes an open item of the list whose needs are done, and when the "
            f"list offers none, it authors nothing:",
            [f"  tauceti work --roadmap-targets {UMBRELLA_DIR}/{self.targets_name}"],
            f"Adding `--roadmap-only {stem}` takes the items only from the members that exist as roadmap areas, "
            f"scopes the maintenance of open pull requests to the members, as `--roadmap-only` does to an area, "
            f"and names the umbrella and its description in the agent's prompt:",
            [f"  tauceti work --roadmap-only {stem} --roadmap-targets {UMBRELLA_DIR}/{self.targets_name}"],
            f"Generated by {SCRIPT} from the roadmaps' READMEs; do not edit it by hand. Only {by_hand} are "
            f"written by hand: the generator reads them and keeps them as they are. "
            f"It is regenerated once a day, and at once when the umbrella's own files or the generator change.",
            f"A member is an area, a top-level directory of {ROADMAP_DIR}/, that contains a unit the goal "
            f"needs. The goal needs every section of the roadmaps under {ROADMAP_DIR}/{root}/ and, "
            f"transitively, what a needed section needs: what its *Needs:* or *Prerequisites:* lines name or, "
            f"when it has none, what the sentences about it in the Dependencies subsection of its layer name. "
            f"A need of a layer that "
            f"has sections is a need of each of its sections; a layer counts as a unit only when it has none, "
            f"and then needs what the *Needs:* lines in it and its own Dependencies subsection name. "
            f"Roadmaps under {COMPLETED_DIR}/ are never members."
            + (f" A layer under {ROADMAP_DIR}/{root}/ whose heading's title is one of `exclude_layers` is outside "
               f"the goal with every unit in it that the goal does not need, and what those need is not followed; "
               f"a unit of such a layer that a unit of the goal needs is in the goal, with what it needs."
               if excluding else ""),
            "`sections` lists the units of a member that the goal needs, in README order, with "
            "the roadmap's name in front in an area of several roadmaps. The root's area has no `sections`: "
            + ("with `--roadmap-only` alone all of it is in scope, the layers that `exclude_layers` sets "
               "outside the goal included, though of their units only those the goal needs are items of the "
               "target list. "
               if excluding else "all of it is in scope. ")
            + "`targets` is the target list that orders the work, item by item. Finishing the target list "
            "establishes the goal. It need not complete every roadmap of the members: a unit of a member that the "
            "goal does not need"
            + (", such as one of a layer that `exclude_layers` sets outside the goal," if excluding else "")
            + " is no item of the list.",
        ]
        out = []
        for i, p in enumerate(header):
            out += (["#"] if i else []) + (["# " + line for line in p] if isinstance(p, list) else
                                           textwrap.wrap(p, WRAP - 2, initial_indent="# ", subsequent_indent="# ",
                                                         break_long_words=False, break_on_hyphens=False))
        out.append("")
        for key in ("description", "goal"):
            if key in self.config:
                out.append(f"{key} = {toml_string(self.config[key])}")
        out.append(f"root = {toml_string(root)}")
        if excluding:
            out.append("exclude_layers = [" + ", ".join(map(toml_string, self.config["exclude_layers"])) + "]")
        out.append(f"targets = {toml_string(self.targets_name)}")
        by_area = collections.defaultdict(list)
        for u in sorted(self.units, key=self.file_order):
            by_area[u.roadmap.area].append(u)
        for area in self.members():
            out += ["", "[[area]]", f"name = {toml_string(area)}"]
            if area != root:
                out.append("sections = [")
                out += [f"  {toml_string(self.unit_label(u))}," for u in by_area[area]]
                out.append("]")
        text = "\n".join(out) + "\n"
        back = tomllib.loads(text)
        assert [a["name"] for a in back["area"]] == self.members() and back["root"] == root
        assert all(back.get(k) == self.config[k] for k in ("description", "goal", "exclude_layers") if k in self.config)
        return text

    def files(self) -> list[tuple[pathlib.Path, str]]:
        return [(self.path, self.toml_text()), (self.path.with_name(self.targets_name), self.targets_text())]

    def cycle_through(self, start: Unit, comp: set) -> list[Unit]:
        """A shortest cycle through `start` among the stated dependencies inside `comp`."""
        back = {start: None}
        frontier = [start]
        while frontier:
            nxt = []
            for u in frontier:
                for v in self.stated_edges[u]:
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

    def stats(self, files) -> list[str]:
        units = self.units
        fam = [u for u in units if u.roadmap.area == self.root]
        layers = sum(1 for u in units if u.kind == "layer")
        out = [
            f"umbrella {self.stem} (root {self.root}, {len(self.family)} roadmaps)",
            f"  members: {len(self.members())} areas, {len({u.roadmap.name for u in units})} roadmaps",
            f"  items: {len(units)} ({len(units) - layers} sections, {layers} layers without sections); "
            f"of the root family: {len(fam)}",
            f"  sections in the closure without a *Needs:* or *Prerequisites:* line: "
            f"{sum(self.without_needs.values())}; "
            "most in: " + ", ".join(f"{n} {c}" for n, c in sorted(self.without_needs.items(),
                                                                   key=lambda x: (-x[1], x[0]))[:10]),
            f"  dependencies: {sum(len(v) for v in self.stated_edges.values())} stated, {len(self.dropped)} "
            f"dropped for cycles in {len(self.comps)} strongly connected components, "
            f"{sum(len(v) for v in self.edges.values())} written; {self.own_layer} of a unit on the layer it "
            f"is in, ignored",
            f"  names: {self.naming['alias']} items named by an id in their heading's parenthesis or their "
            f"label, {self.naming['ordinal']} by an ordinal (a leading id that is not unique in its README), "
            f"{self.naming['cited']} by the id they are cited by; {self.duplicates} leading ids in the "
            f"members' READMEs are not unique",
            f"  stated needs (rank 1) dropped for cycles: {sum(1 for e in self.dropped if self.edge_rank[e] == 1)}",
            f"  items that need nothing (eligible at the start): {sum(1 for u in units if not self.edges[u])}; "
            f"longest chain of needs: {max(self.depth.values(), default=0)} items",
        ]
        for comp in sorted(self.comps, key=lambda c: (-len(c), self.order(min(c, key=self.order))))[:3]:
            names = sorted({u.roadmap.name for u in comp})
            out.append(f"    component of {len(comp)} units in {len(names)} roadmaps: {', '.join(names[:8])}"
                       + (" ..." if len(names) > 8 else ""))
            inside = set(comp)
            first = self.cycle_through(min(comp, key=self.order), inside)
            rest = [u for u in sorted(comp, key=self.order) if u not in first]
            for cyc in (first, self.cycle_through(rest[0], inside) if rest else []):
                if cyc:
                    out.append("      cycle: " + " -> ".join(self.slug[u] for u in cyc))
        if "exclude_layers" in self.config:
            spans = [(rm, s) for rm in sorted(self.excluded_spans, key=lambda rm: rm.rel)
                     for s in self.excluded_spans[rm]]
            followed = self.excluded_problems()
            out.append(f"  layers outside the goal (exclude_layers): {len(spans)} in {len(self.excluded_spans)} "
                       f"roadmaps, standing for {self.excluded_items} items, of which "
                       f"{sum(1 for u in units if self.excluded(u))} are in the goal because the goal needs them; "
                       f"needs of them from the goal, followed: {len(followed)}")
            for rm, (no, _end, ident, title) in spans:
                out.append(f"    {rm.rel}/README.md:{no}: Layer {ident}: {title}")
            for p in followed:
                out.append(f"    followed: {p}")
            out.append(f"  names of units of layers that `exclude_layers` names in a statement of dependency, in a "
                       f"form that is not read (errors): {len(self.unread)}")
            for p in self.unread:
                out.append(f"    error: {p}")
            if self.unread_inside:
                out.append(f"  the same inside such layers, in a statement that a unit of the goal reads (warnings): "
                           f"{len(self.unread_inside)}")
                for p in self.unread_inside:
                    out.append(f"    warning: {p}")
            out.append(f"  exclude_layers titles that match no layer heading: {len(self.unmatched_titles)}"
                       + "".join(f"; {t!r}" for t in self.unmatched_titles))
        out.append(f"  citations of completed roadmaps met: {self.completed}")
        why = collections.Counter(self.tree.why(r) for r in self.unresolved)
        out.append(f"  ids not resolved (on *Needs:* and *Prerequisites:* lines and in Dependencies subsections): "
                   f"{len(self.unresolved)}"
                   + (f" ({'; '.join(f'{n} {w}' for w, n in why.most_common())})" if why else ""))
        for r in self.unresolved[:UNRESOLVED_SHOWN]:
            out.append(f"    {r.where}: {r.what}: {self.tree.why(r)}")
        for path, text in files:
            out.append(f"  {path.relative_to(self.tree.root).as_posix()}: {len(text.encode('utf-8'))} bytes")
            if path.suffix == ".md":
                blocks = [b for b in text.split("\n## ")[1:]]
                big = max(blocks, key=lambda b: len(b.encode("utf-8")))
                out.append(f"    largest area block: {big.split(chr(10), 1)[0]}, {len(big.encode('utf-8')) + 4} bytes")
        if self.dropped:
            out.append("  dependencies dropped for cycles (rank 1: stated on the first sentence of a *Needs:* line):")
            for u, v in sorted(self.dropped, key=lambda e: (self.file_order(e[0]), self.file_order(e[1]))):
                out.append(f"    {self.slug[u]} needs {self.slug[v]} (rank {self.edge_rank[(u, v)]})")
        rules = collections.Counter(rule for rule, _cue, _rm, _w in self.set_aside.values())
        out.append(f"  references set aside, creating no need: {rules['negation']} by a negation, "
                   f"{rules['consumer']} by a consumer cue")
        for (name, start), (rule, cue, rm, what) in sorted(self.set_aside.items()):
            line = bisect.bisect_right(rm.readme.starts, start)
            refs = "; ".join(w.replace(" (*Needs:*)", "").replace(" (Dependencies)", "") for w in what)
            out.append(f"    {rule}: {rm.rel}/README.md:{line}: {refs[:100]} (cue: {cue[:60]})")
        return out


def toml_string(s: str) -> str:
    """A TOML basic string: JSON's escapes are TOML's, except that TOML also escapes DEL."""
    return json.dumps(s, ensure_ascii=False).replace("\x7f", "\\u007F")


# --- the command -------------------------------------------------------------------------------

def load_config(path: pathlib.Path) -> dict | None:
    """The umbrella file's settings, or None when it has no `root` (it is not generated)."""
    try:
        config = tomllib.loads(path.read_text(encoding="utf-8"))
    except (UnicodeDecodeError, tomllib.TOMLDecodeError) as e:
        raise SystemExit(f"{UMBRELLA_DIR}/{path.name} does not parse: {e}")
    if "root" not in config:
        return None
    for key in ("root", "description", "goal"):
        if key in config and not isinstance(config[key], str):
            raise SystemExit(f"{UMBRELLA_DIR}/{path.name}: `{key}` must be a string")
    layers = config.get("exclude_layers", [])
    if not isinstance(layers, list) or not all(isinstance(t, str) and t for t in layers):
        raise SystemExit(f"{UMBRELLA_DIR}/{path.name}: `exclude_layers` must be a list of layer titles")
    return config


def first_difference(old: str, new: str) -> int:
    a, b = old.split("\n"), new.split("\n")
    return next((i + 1 for i, (x, y) in enumerate(zip(a, b)) if x != y), min(len(a), len(b)) + 1)


def main(argv: list[str]) -> int:
    if len(argv) > 1 or (argv and argv[0] not in ("--fix", "--stats")):
        print(f"usage: python3 {SCRIPT} [--fix | --stats]", file=sys.stderr)
        return 2
    mode = argv[0] if argv else "check"
    tree = Tree(ROOT)
    goals = []
    for path in sorted((ROOT / UMBRELLA_DIR).glob("*.toml")):
        config = load_config(path)
        if config is not None:
            goals.append(Goal(tree, path, config))
    files = [(g, g.files()) for g in goals]
    gone = [f"{UMBRELLA_DIR}/{g.targets_name}: {slug} [{mark}]" + (f" ({'; '.join(kept)})" if kept else "")
            + " is no longer an item; what the file recorded for it is dropped"
            for g in goals for slug, mark, kept in g.vanished]
    unread = [p for g in goals for p in g.unread]
    # inside a layer that `exclude_layers` names, what a unit of the goal reads unread fails nothing (`find_unread`)
    inside = sum(len(g.unread_inside) for g in goals)
    warning = (f"warning: {inside} name(s) of a unit of a layer that `exclude_layers` names, in a statement inside "
               "such a layer that a unit of the goal reads, in a form that is not read; `--stats` lists them")
    if mode == "--fix":
        for line in unread:
            print(f"error: {line}", file=sys.stderr)
    if mode in ("--stats", "--fix"):
        for line in gone:
            print(line, file=sys.stderr)
    if mode == "--stats":
        print(f"roadmaps read: {len(tree.active)} under {ROADMAP_DIR}/; completed roadmaps known: "
              f"{len(tree.roadmaps) - len(tree.active) + len(tree.shadowed)}")
        for p in tree.problems:
            print(f"  problem: {p}")
        reached = {name for g in goals for name in g.reached}       # not those only the net reads
        kept = [r for r in tree.ranges_kept if r.split(":", 1)[0] in reached]
        if kept:
            print(f"  ranges whose inner ids could not be listed (both ends kept): {len(kept)}")
            for r in kept[:UNRESOLVED_SHOWN]:
                print(f"    {r}")
        for g, fs in files:
            print("\n".join(g.stats(fs)))
        if not goals:
            print(f"no {UMBRELLA_DIR}/*.toml has a `root` key: nothing is generated")
        return 0
    if mode == "--fix":
        for _g, fs in files:
            for path, text in fs:
                if not path.exists() or path.read_text(encoding="utf-8") != text:
                    path.write_text(text, encoding="utf-8")
                    print(f"wrote {path.relative_to(ROOT).as_posix()}")
        # The files may lack a need that a statement names unread, so they may not state the goal in
        # full: they are written for the author to read, and the exit status keeps them from being committed.
        if unread:
            print(f"error: {len(unread)} statement(s) of dependency name a unit of a layer that `exclude_layers` "
                  "names in a form that is not read; the files may lack a need of it and are not to be committed",
                  file=sys.stderr)
        if inside:
            print(warning, file=sys.stderr)
        return 1 if unread else 0
    drift = []
    for _g, fs in files:
        for path, text in fs:
            rel = path.relative_to(ROOT).as_posix()
            if not path.exists():
                drift.append(f"{rel}: missing")
                continue
            old = path.read_text(encoding="utf-8")
            if old != text:
                drift.append(f"{rel}: differs from the generated file, first at line {first_difference(old, text)}")
    drift += gone
    if drift:
        print("The umbrellas are out of sync with the roadmaps' READMEs:\n")
        for d in drift:
            print(f"  - {d}")
        print(f"\nThey are generated, not edited by hand. Run\n  python3 {SCRIPT} --fix\nto regenerate them.")
    if unread:
        print(("\n" if drift else "") + "A statement of dependency names a unit of a layer that an umbrella's "
              "`exclude_layers` names, in a form the generator does not read:\n")
        for p in unread:
            print(f"  - {p}")
        print("\nA real need is recorded by naming the unit in a form that is read (`Layer 8`, `§8.1`, "
              "`FamRoute §8.1` on the *Needs:* line of the unit that needs it); it is then followed like any other "
              "need. Taking a title out of `exclude_layers` does not record the need, and it lifts only that title's "
              "exclusion in the root's roadmaps: a layer of that title inside another layer that `exclude_layers` "
              "still names stays excluded. A need stated in error is corrected instead: reword the sentence so that "
              "it names no such unit.")
    if inside:
        print(("\n" if drift or unread else "") + warning)
    if drift or unread:
        return 1
    print("Umbrellas in sync: " + (", ".join(f"{g.stem} ({len(g.members())} members, {len(g.units)} items)"
                                             for g in goals) or "none has a `root` key") + ".")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
