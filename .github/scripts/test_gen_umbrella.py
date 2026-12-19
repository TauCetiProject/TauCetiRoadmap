#!/usr/bin/env python3
"""Regression tests for `gen_umbrella.py`, run on throwaway repository trees.

Each test writes a small tree of roadmaps with this repository's layout (`TauCetiRoadmap/`,
`Completed/`, `umbrellas/`), copies the generator into it and runs it there, exactly as CI and
the sync workflow invoke it, then reads the files it wrote.

    python3 .github/scripts/test_gen_umbrella.py
"""

from __future__ import annotations

import collections
import concurrent.futures
import itertools
import os
import pathlib
import random
import re
import shutil
import subprocess
import sys
import tempfile
import tomllib
import types
import unittest

SCRIPT = pathlib.Path(__file__).resolve().with_name("gen_umbrella.py")
IDS = SCRIPT.with_name("roadmap_ids.py")
ITEM = re.compile(r"^- \[(?P<mark>[ x~])\] `(?P<slug>[^`]+)` — (?P<desc>[^()]*) \((?P<clauses>[^()]*)\)$")

# The root family: an index and two roadmaps, linked in the order FamTwo, FamOne.
FAMILY = {
    "Fam": """# Roadmap: the goal

- [Two](FamTwo/README.md)
- [One](FamOne/README.md)
""",
    "Fam/FamOne": """# Roadmap: one

## Layer 1: citation forms

### 1.1 Sections, lists, ranges, layers and a prefixed id

*Needs:* Alpha §1.2; Alpha §§2.1–2.3 and 3.1; Alpha Layer 4; Beta A5.3; Done §1.1; Alpha §9.9.

The running text cites Gamma §3.2, which needs nothing.

### 1.2 An id of its own roadmap

*Needs:* 1.1; Mathlib `Foo.bar`.

### Dependencies

Gamma §3.3, unused: every section of this layer has a *Needs:* line.

## Layer 2: a section without a Needs line

### 2.1 Takes the layer's Dependencies subsection

A remark on Gamma §3.2.

### 2.2 A Prerequisites line is a statement of dependency too

*Prerequisites:* 2.1.

### Dependencies

Gamma §2.1 and Delta §1.1.
""",
    "Fam/FamTwo": """# Roadmap: two

## Layer 1: one section

### 1.1 The same supplier

*Needs:* Alpha §1.2; Alpha Layer 5.

### 1.2 Names in code font and with the package prefix

*Prerequisites:* 1.1; `TauCetiRoadmap.Gamma` §2.1; `Delta` §1.1; TauCetiRoadmap.Alpha §4.1;
`TauCetiRoadmap.Alpha` Layer 3.

### 1.3 A name in code font with nothing citable after it

*Needs:* `Gamma`, for its conventions; `TauCeti.Gamma` is a Lean name.
""",
}
SUPPLIERS = {
    "Alpha": """# Roadmap: alpha

## Layer 1: base

### 1.2 Base

*Needs:* Gamma §1.1.

## Layer 2: middle

### 2.1 First
### 2.2 Second
### 2.3 Third

## Layer 3: three

### 3.1 Needs its own layer

*Needs:* Layer 3.

## Layer 4: four

### 4.1 Four one
### 4.2 Four two

## Layer 5: a layer without sections

Its targets are stated here, in one piece.

## Layer 9: never needed

### 9.8 Never cited
""",
    "Group": "# Roadmap: an area of several roadmaps\n",
    "Group/Beta": """# Roadmap: beta

### A5.3 A roadmap-specific id

Nothing needed.
""",
    "Gamma": """# Roadmap: gamma

### 1.1 Gamma base
### 2.1 Gamma two
### 3.2 Cited only in running text
### 3.3 Cited only in an unused Dependencies subsection
### 4.1 Part of a cycle

*Needs:* Delta §1.1.
""",
    "Delta": """# Roadmap: delta

### 1.1 Part of a cycle

*Needs:* Gamma §4.1.
""",
}
UMBRELLA = 'description = "A goal, \\"quoted\\" verbatim."\nroot = "Fam"\nweight = 3\n'
COMPARISON = "Comparison with the standard theory"
EXCLUDING = UMBRELLA + f'exclude_layers = ["{COMPARISON}"]\n'
# the line of the umbrella file's header that names the worker's invocation for the target list
INVOCATION = "#   tauceti work --roadmap-only GRH --roadmap-targets umbrellas/GRH-targets.md"


def comment_text(toml: str) -> str:
    """The comment lines of a TOML file joined into one line of prose."""
    return " ".join(line[1:].strip() for line in toml.splitlines() if line.startswith("#"))


def comparison_family(route_needs: str = "Mathlib groups", other: str | None = None) -> dict:
    """A root family whose roadmap FamRoute ends with layers titled `COMPARISON` (after a colon, a
    dash and a full stop), and one titled in lower case; `route_needs` ends the *Needs:* line of
    the route section 1.2, and `other`, when given, is the *Needs:* line of a second roadmap."""
    route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.2.

**In standard terms.** Through 3.1 and §3.2, with Zeta §1.1, this is the standard theorem; Layer 3 says more.

### 1.2 Uses the base

*Needs:* 1.1; {route_needs}.

## Layer 2: an ordinary layer

### 2.1 Ordinary

*Needs:* Gamma §2.1.

## Layer 3: {COMPARISON}

### 3.1 The standard objects

*Needs:* 1.1; Zeta §1.1; Alpha Layer 5.

### 3.2 Another comparison

*Needs:* 3.1; Gamma §3.2.

## Layer 4 — {COMPARISON}

### 4.1 Under a dash

*Needs:* Delta §1.1.

## Layer 5. {COMPARISON}

A layer without sections.

*Needs:* Gamma §3.3.

## Layer 6: {COMPARISON.lower()}

### 6.1 Case counts

*Needs:* Gamma §1.1.
"""
    family = {"Fam": "# Roadmap: f\n\n- [Route](FamRoute/README.md)\n- [Other](FamOther/README.md)\n",
              "Fam/FamRoute": route,
              "Zeta": "# Roadmap: zeta\n\n### 1.1 Needed only by a comparison\n",
              **SUPPLIERS}
    if other is not None:
        family["Fam/FamOther"] = f"# Roadmap: other\n\n### 1.1 Cites the route\n\n*Needs:* {other}.\n"
    return family


def followed_family(route_needs: str = "Mathlib groups", other_needs: str = "Alpha §1.2") -> dict:
    """A root family whose two roadmaps end with a layer titled `COMPARISON`: FamRoute's Layer 2 (line 13),
    whose 2.1 needs the route's 1.1, FamOther's §3.1 and Zeta §1.1 (line 17), 2.2 needs 2.1 (line 21), 2.3
    needs Gamma §3.2, and 2.4 has no *Needs:* line, the layer's Dependencies subsection citing Beta A5.3;
    FamOther's Layer 3 (line 9), whose 3.1 needs Gamma §2.1 and 3.2 Gamma §3.3. `route_needs` ends the
    *Needs:* line of the route's 1.2 (line 11), `other_needs` is that of FamOther.1.1 (line 7)."""
    route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.2.

### 1.2 Uses the base

*Needs:* 1.1; {route_needs}.

## Layer 2: {COMPARISON}

### 2.1 The standard objects

*Needs:* 1.1; FamOther §3.1; Zeta §1.1.

### 2.2 Built on them

*Needs:* 2.1.

### 2.3 Needed by nothing of the route

*Needs:* Gamma §3.2.

### 2.4 Without a line of needs

The comparison map, stated in one piece.

### Dependencies

Beta A5.3.
"""
    other = f"""# Roadmap: other

## Layer 1: the other route

### 1.1 Cites the route

*Needs:* {other_needs}.

## Layer 3: {COMPARISON}

### 3.1 The other standard objects

*Needs:* Gamma §2.1.

### 3.2 Needed by nothing

*Needs:* Gamma §3.3.
"""
    return {"Fam": "# Roadmap: f\n\n- [Route](FamRoute/README.md)\n- [Other](FamOther/README.md)\n",
            "Fam/FamRoute": route, "Fam/FamOther": other,
            "Zeta": "# Roadmap: zeta\n\n### 1.1 Needed only by a comparison\n", **SUPPLIERS}


def route_family(route: str, **more) -> dict:
    """A root family of the one roadmap FamRoute, whose README is `route`, with the suppliers Alpha, Beta and
    Gamma, each of the one section 1.1; `more` adds or replaces READMEs."""
    return {"Fam": "# Roadmap: f\n\n- [Route](FamRoute/README.md)\n", "Fam/FamRoute": route,
            **{name: f"# Roadmap: {name.lower()}\n\n### 1.1 {name} base\n" for name in ("Alpha", "Beta", "Gamma")},
            **more}


def gap_route(under_one: str, under_two: str) -> str:
    """A route whose Layer 1 (line 3) holds 1.1, which needs §2.1, and whose excluded Layers 2 (line 9) and 3 hold
    2.1 and 3.1; `under_one` and `under_two` stand right under the headings of Layers 1 and 2."""
    return f"""# Roadmap: route

## Layer 1: the route
{under_one}
### 1.1 Base

*Needs:* Alpha §1.1; §2.1.

## Layer 2: {COMPARISON}
{under_two}
### 2.1 First

*Needs:* Alpha §1.1.

## Layer 3: {COMPARISON}

### 3.1 Third

*Needs:* Beta §1.1.
"""


def lettered_family(local: str, other: str) -> dict:
    """A root family whose roadmap FamRoute has the lettered layers A, PD and ALS.F and the numeric
    layer 8 titled `COMPARISON`, between them the lettered layers B and C of the route, and last the
    numeric layer 9 of the route; `local` is the *Needs:* line of the route section B.2 (line 19),
    `other` that of FamOther.1.1 (line 7). Both roadmaps name Layer A in running text as well."""
    route = f"""# Roadmap: route

## Layer A: {COMPARISON}

### A.1 The standard objects

*Needs:* Zeta §1.1.

## Layer B: the route

### B.1 Base

*Needs:* Alpha §1.2.

In standard terms, B.1 is what Layer A and FamRoute Layer A compare with the standard theory.

### B.2 Uses the base

*Needs:* {local}.

## Layer C: more of the route

### C.1 After the base

*Needs:* B.1.

## Layer PD. {COMPARISON}

### PD.1 Under a layer of two letters

## Layer ALS.F — {COMPARISON}

### ALS.F.1 Under a lettered layer with a dot

## Layer 8: {COMPARISON}

### 8.1 Under a numeric layer

## Layer 9: the route, numbered

### 9.1 Under a numeric layer of the goal
"""
    other_text = f"""# Roadmap: other

### 1.1 Cites the route

The comparison is FamRoute Layer A; Layer A of the route is not this roadmap's.

*Needs:* {other}.
"""
    return {"Fam": "# Roadmap: f\n\n- [Route](FamRoute/README.md)\n- [Other](FamOther/README.md)\n",
            "Fam/FamRoute": route, "Fam/FamOther": other_text,
            "Zeta": "# Roadmap: zeta\n\n### 1.1 Needed only by the comparison\n", **SUPPLIERS}


def range_family(local: str, other: str) -> dict:
    """A root family whose roadmap FamRoute has, after the layer 0 of its citing section 0.1, the
    layers of `RANGE_ORDER` in that order, each with one section `<k>.1`, those of `RANGE_EXCLUDED`
    titled `COMPARISON`; `local` is the *Needs:* line of 0.1, `other` that of FamOther.1.1."""
    route = "# Roadmap: route\n\n## Layer 0: the citing section\n\n### 0.1 Cites\n\n" + f"*Needs:* {local}.\n\n"
    route += "".join(f"## Layer {k}: {COMPARISON if k in RANGE_EXCLUDED else 'the route, ' + k}\n\n### {k}.1 Under "
                     f"layer {k}\n\n" for k in RANGE_ORDER)
    return {"Fam": "# Roadmap: f\n\n- [Route](FamRoute/README.md)\n- [Other](FamOther/README.md)\n",
            "Fam/FamRoute": route,
            "Fam/FamOther": f"# Roadmap: other\n\n### 1.1 Cites the route\n\n*Needs:* {other}.\n", **SUPPLIERS}


RANGE_ORDER = ["A", "B", "C", "D", "E", "1", "2", "3", "4", "5", "F"]
RANGE_EXCLUDED = {"A", "D", "2", "5"}
# for each kind of ends, a range with an excluded end and one with an excluded layer inside only
RANGES = {"L–L": {"end": ("B", "D"), "interior": ("C", "E")}, "L–N": {"end": ("E", "2"), "interior": ("E", "3")},
          "N–N": {"end": ("3", "5"), "interior": ("1", "3")}, "N–L": {"end": ("5", "F"), "interior": ("4", "F")}}
# The cues of the grid, before or after the references.
CUES = {"no cue": "{}", "negation before": "no {} input", "negation after": "{} are not needed",
        "consumer before": "used by {}", "consumer after": "{} consume it"}
# In `lettered_family` the lists take A and 8 (excluded) and C and 9 (of the goal).
EXCLUDED, KEPT = {"L": "A", "N": "8"}, {"L": "C", "N": "9"}


def spelled(ids: list[str]) -> str:
    return ", ".join(ids[:-1]) + " and " + ids[-1]


def layer_grid() -> list[dict]:
    """The cells of the grid of layer references on a statement of dependency, two shapes:
    - list: a list of two layers over `lettered_family`, the first and the later id lettered (`L`) or
      numeric (`N`), as `Layer x and Layer y` or `Layers x and y`, the excluded layer first or later;
      its control writes each layer's section (`§A.1 and §9.1`, `§§A.1 and 9.1`), both sentences
      needing C.1 besides, so that the lettered layer C of the goal, which needs nothing, and `§C.1`
      leave the same files;
    - range: `Layers x–y` over `range_family`, its ends lettered or numeric, an excluded layer at an
      end or only inside; its controls spell the range out (`Layers B, C and D`) and, for numeric
      ends, write its sections (`§§3.1, 4.1 and 5.1`);
    each written in FamRoute (local) or after `FamRoute` in FamOther (qualified), under each of `CUES`.
    A cell: name, family, citer, cue, the excluded layers, the (FamRoute citer, FamOther.1.1) *Needs:*
    lines of the sentence (`form`) and of each control."""
    cells = []

    def lines(family, citer, cue, refs):
        local, neutral = ("C.1; ", "C.1") if family == "lettered" else ("", "Alpha §1.2")
        sentence = CUES[cue].format(refs if citer == "local" else "FamRoute " + refs)
        if citer == "local":
            return (local + sentence, "Alpha §1.2")
        return (neutral, ("FamRoute §C.1; " if family == "lettered" else "") + sentence)

    for first, later, citer, number, excluded, cue in itertools.product(
            "LN", "LN", ("local", "qualified"), ("singular", "plural"), ("first", "later"), CUES):
        x, y = (EXCLUDED[first], KEPT[later]) if excluded == "first" else (KEPT[first], EXCLUDED[later])
        layers = f"Layer {x} and Layer {y}" if number == "singular" else f"Layers {x} and {y}"
        sections = f"§{x}.1 and §{y}.1" if number == "singular" else f"§§{x}.1 and {y}.1"
        cells.append({"name": f"list, {first} then {later}, {citer}, {number}, excluded {excluded}, {cue}",
                      "family": "lettered", "citer": citer, "cue": cue, "excluded": [x if excluded == "first" else y],
                      "form": lines("lettered", citer, cue, layers),
                      "controls": {"sections": lines("lettered", citer, cue, sections)}})
    for (ends, ranges), citer, where, cue in itertools.product(RANGES.items(), ("local", "qualified"),
                                                                ("end", "interior"), CUES):
        x, y = ranges[where]
        ids = RANGE_ORDER[RANGE_ORDER.index(x):RANGE_ORDER.index(y) + 1]
        controls = {"spelled out": lines("range", citer, cue, "Layers " + spelled(ids))}
        if ends == "N–N":
            controls["sections"] = lines("range", citer, cue, "§§" + spelled([f"{k}.1" for k in ids]))
        cells.append({"name": f"range, {ends}, {citer}, excluded at {where}, {cue}", "family": "range",
                      "citer": citer, "cue": cue, "excluded": [k for k in ids if k in RANGE_EXCLUDED],
                      "form": lines("range", citer, cue, f"Layers {x}–{y}"), "controls": controls})
    return cells


# The cue kinds, each with the place it is read in: before the references, after them, or (with `;`)
# in the clause it is written in.
CUE_KINDS = {"no cue": "{}", "negation before": "no {} input", "negated verb before": "does not use {}",
             "negation after": "{} are not needed", "consumer before": "used by {}",
             "consumer after": "{} consume it"}
CUE_BEFORE = ("negation before", "negated verb before", "consumer before")
# The forms a reference takes on a statement of dependency, over `lettered_family` (8 excluded, 9 of the
# goal): (name, local or qualified, the form, a plainer control naming the same units). FamRoute is the
# local roadmap (in B.2), FamOther writes the qualified forms.
REFERENCE_FORMS = [
    ("singular", "local", "Layer 8", "§8.1"),
    ("singular", "qualified", "FamRoute Layer 8", "FamRoute §8.1"),
    ("plural list", "local", "Layers 8 and 9", "§§8.1 and 9.1"),
    ("plural list", "qualified", "FamRoute Layers 8 and 9", "FamRoute §§8.1 and 9.1"),
    ("list with or", "local", "Layer 8 or Layer 9", "Layers 8 and 9"),
    ("list with or", "qualified", "FamRoute Layer 8 or Layer 9", "FamRoute Layers 8 and 9"),
    ("list with or, one sign", "local", "Layers 8 or 9", "Layers 8 and 9"),
    ("list with or, one sign", "qualified", "FamRoute Layers 8 or 9", "FamRoute Layers 8 and 9"),
    ("layer range", "local", "Layers 8–9", "Layers 8 and 9"),
    ("layer range", "qualified", "FamRoute Layers 8–9", "FamRoute Layers 8 and 9"),
    ("section range", "local", "§§8.1–9.1", "§§8.1 and 9.1"),
    ("section range", "qualified", "FamRoute §§8.1–9.1", "FamRoute §§8.1 and 9.1"),
    ("lettered range", "local", "Layers C–9", "Layers C, PD, ALS.F, 8 and 9"),
    ("lettered range", "qualified", "FamRoute Layers C–9", "FamRoute Layers C, PD, ALS.F, 8 and 9"),
    ("parenthesis of ids", "local", "(Layers 8 and 9)", "Layers 8 and 9"),
    ("parenthesis of ids", "qualified", "FamRoute (Layers 8 and 9)", "FamRoute Layers 8 and 9"),
    ("of Name", "qualified", "Layer 8 of FamRoute", "FamRoute Layer 8"),
    ("of Name, section", "qualified", "§8.1 of FamRoute", "FamRoute §8.1"),
    ("name in bold", "qualified", "**FamRoute** Layers 8 and 9", "FamRoute Layers 8 and 9"),
    ("name in code font", "qualified", "`FamRoute` Layers 8 and 9", "FamRoute Layers 8 and 9"),
    ("parenthesised title", "local", "Layer 8 (the comparison)", "Layer 8"),
    ("parenthesised title", "qualified", "FamRoute Layer 8 (the comparison)", "FamRoute Layer 8"),
    ("list past a parenthesis", "local", "Layers 8 (the comparison) and 9", "Layers 8 and 9"),
    ("list past a parenthesis", "qualified", "FamRoute Layers 8 (the comparison) and 9", "FamRoute Layers 8 and 9"),
    ("two citations with and", "qualified", "FamRoute Layer 8 and FamRoute Layer 9", "FamRoute Layers 8 and 9"),
    ("two clauses with ;", "local", "Layer 8; Layer 9", None),
    ("two clauses with ;", "qualified", "FamRoute Layer 8; FamRoute Layer 9", None),
    ("bare ids", "local", "8.1 and 9.1", "§§8.1 and 9.1"),
    ("bare ids", "qualified", "FamRoute 8.1 and 9.1", "FamRoute §§8.1 and 9.1"),
    ("Section sign", "local", "Sections 8.1 and 9.1", "§§8.1 and 9.1"),
    ("lower-case layer", "qualified", "FamRoute layers 8 and 9", "FamRoute Layers 8 and 9"),
    ("conventions", "qualified", "FamRoute (its Conventions and Layers 8 and 9)", "FamRoute Layers 8 and 9"),
    ("quoted heading", "qualified", 'FamRoute, "Layer 8: the comparison"', "FamRoute Layer 8"),
    ("wrapped over a line", "qualified", "FamRoute\nLayers 8 and 9", "FamRoute Layers 8 and 9"),
    ("name in words", "qualified", "Fam Route Layers 8 and 9", "FamRoute Layers 8 and 9"),
    ("package prefix", "qualified", "TauCetiRoadmap.FamRoute Layers 8 and 9", "FamRoute Layers 8 and 9"),
]


def form_cue_pairs() -> list[dict]:
    """Each (form, cue kind) with the *Needs:* lines (B.2, FamOther.1.1) of the form under the cue and
    of its control. Two clauses joined by `;` are read apart, a cue governing the clause it is in: the
    control writes the cue on that clause alone."""
    pairs = []
    for (name, citer, form, control), (cue, template) in itertools.product(REFERENCE_FORMS, CUE_KINDS.items()):
        sentence = template.format(form)
        if control is None:                        # `x; y`: the cue stays in its own clause
            x, y = form.split("; ")
            control = template.format(x) + "; " + y if cue in CUE_BEFORE else x + "; " + template.format(y)
        else:
            control = template.format(control)
        lines = {k: (s, "Alpha §1.2") if citer == "local" else ("B.1", s)
                 for k, s in (("form", sentence), ("control", control))}
        pairs.append({"name": f"{name}, {citer}, {cue}", "citer": citer, "cue": cue, **lines})
    return pairs


# a line of `--stats` for a need of a unit of an excluded layer of FamRoute, which the goal follows: (the unit
# that needs, the layer)
FOLLOWED_LINE = re.compile(r"^    followed: \S+: (\S+) needs .*, in FamRoute Layer (\S+) \(", re.M)


# --- statements composed from parts, read against what they mean ------------------------------------
#
# A statement of dependency is generated as a structure: one to three members, each a reference of a kind
# (`COMPOSE_POOLS`), local, qualified in front (`Name §2.1`) or behind (`§2.1 of Name`), joined by one of
# `JOINERS`, optionally under one plural sign (`§§2.1 and 3.1`), a member optionally followed by a gloss in
# parentheses (`Layer 3 (the gloss)`, `Layer 3 (§3.1, the gloss)`, an aside, see `compose_meaning`), in
# parentheses whole or from its second member on, under one of `CUE_KINDS`. What it means is computed from
# the structure (`compose_meaning`), its text rendered from it (`compose_text`); the reader must read the
# text as meant. It is written in a section of FamRoute, whose local members are FamRoute's, or of FamOther,
# and names FamRoute (in the root family, its layers in `RANGE_ORDER`, those of `RANGE_EXCLUDED` excluded)
# and Alpha (outside the family, the same layers, none excluded); each layer `k` has the one section `k.1`.
COMPOSE_POOLS = {"section": ["2.1", "3.1", "A.1", "B.1"], "bare id": ["2.1", "3.1", "B.1"], "layer": ["2", "3"],
                 "lettered layer": ["A", "B"], "section range": ["3.1–5.1", "3.1–4.1"], "layer range": ["3–5", "3–4"],
                 "lettered range": ["B–D", "B–C"], "mixed range": ["E–2", "E–1"]}
SECTION_LIKE = {"section", "section range"}
LAYER_LIKE = {"layer", "lettered layer", "layer range", "lettered range", "mixed range"}
JOINERS = [", ", " and ", " or ", ", and ", ", or "]
# phrases after a member that name nothing: `of` and a capitalised word that is no roadmap, other prepositions
DISTRACTORS = ["of Fermat’s last theorem", "of Theorem 3", "of Hecke operators", "of Layer-wise bounds",
               "of Section-level data", "in Lemma A", "for Galois groups"]
COMPOSE_QUALIFIERS = {"FamRoute": [("local", None), ("front", "Alpha"), ("behind", "Alpha")],
                      "FamOther": [("front", "FamRoute"), ("front", "Alpha"), ("behind", "FamRoute"),
                                   ("behind", "Alpha")]}
# What the reader does not read, or reads otherwise than the plain English, each kept out of the
# generator by the rule of this name (the first is generated, and must name nothing):
COMPOSE_UNREAD = {
    "unread before `of Name`":
        "only one reference with its sign right before `of Name` is read: `§§3.4 and 3.5 of Name`, "
        "`Layers 3–5 of Name`, `3.4 of Name` name nothing, neither Name's ids nor the list's before them",
    "unread form under a cue":
        "a cue reaches only the references it reads: in `no Layers 3–5 of Alpha and FamRoute §2.1 input` the "
        "negation does not reach past the unread range",
    "local after front":
        "an id of the citer's own right after another roadmap's citation reads as that roadmap's "
        "(`Alpha §2.1 and §3.1`): the name governs the list",
    "unqualified after behind":
        "a reference with no name of its own after `§2.1 of Alpha` may be Alpha's or the citer's",
    "behind after local": "`§2.1 and §3.1 of Alpha` may mean both of Alpha; the citer's id is not read",
    "bare id of another prefix":
        "an unsigned id continuing an unsigned list is read only with the prefix of the id before it "
        "(`Name 2.1, 3.1`, not `Name 2.1, B.1`): other words in a list are prose",
    "own id continuing a citation":
        "a bare id continuing a citation after a singular sign, in a README that defines that id itself, may be "
        "the citer's own (`drop_ambiguous`)",
    "unnamed member in a parenthesis with a name":
        "a parenthesis that holds a roadmap's name is an aside: an id in it with no name of its own (the "
        "citer's, or carried from a name before the parenthesis) is not read",
    "parenthesis in a parenthesis": "the parentheses the reader reads do not nest, nor follow one another",
    "unsigned parenthesis joined by or":
        "a parenthesis whose first id has no sign is read only with `,`, `;`, `and`, `&` or a dash between its ids, "
        "as `(1-T)`, `(1 or 8)` must stay asides: `(B.1, or §2.1)` is not read",
    "citation continued in a parenthesis":
        "a parenthesis after another roadmap's cited id is an aside: it locates the id or picks parts of it "
        "(`Name A7.RegularL2 (§7.3)`, `Name Layer 1 (§1.1, §1.22)`), so ids in it with no name of their own are "
        "not read as that roadmap's",
    "plural list continued in a parenthesis":
        "`Layers B–C (E–2)`: a parenthesis is read as ids only with their own signs, the plural sign before it "
        "does not reach in",
    # never generated:
    "Section after a name": "`Name Section 3.1`: a citation takes `§` and `Layer`, not `Section`",
    "hyphen after a lettered id":
        "`Layers A-C`: a lettered id is never followed by a hyphen and a word character (`C-1`, `B-modules`)",
    "section range across prefixes": "`§§B.1–D.1`: sections have no order across letter prefixes",
    "parenthesis opening with a joiner": "`§2.1 (or §3.1)` is a descriptive aside",
    # with a distractor after a member (`DISTRACTORS`):
    "unnamed member after a distractor":
        "a list does not go on past a phrase (`Alpha §2.1 in Lemma A and §3.1`): a reference after one needs a "
        "name of its own",
    "cue across a distractor":
        "a cue reaches a list, not past a phrase in it (`no Alpha §2.1 of Hecke operators and FamRoute §3.1 "
        "input`) nor after it (`Alpha §2.1 of Hecke operators are not needed`)",
}


def compose_layers(kind: str, ident: str) -> list[tuple[str, bool]]:
    """The layers a member names, in order, each with whether it names that layer's section (a unit) or
    a lettered layer (no unit)."""
    if kind in ("section", "bare id"):
        return [(ident.split(".")[0], True)]
    if kind in ("layer", "lettered layer"):
        return [(ident, any(c.isdigit() for c in ident))]
    a, b = (end.split(".")[0] for end in ident.split("–"))
    ids = RANGE_ORDER[RANGE_ORDER.index(a):RANGE_ORDER.index(b) + 1]
    return [(k, kind in ("section range", "layer range") or k.isdigit()) for k in ids]


def compose_meaning(home: str, members: list, cue: str) -> tuple[set, set]:
    """What the statement means: the sections it needs, as (roadmap, id), and the excluded layers of
    FamRoute it names, whose sections it needs as well (a need of an excluded layer is followed, a
    lettered one's too); under a cue, which governs the whole statement, nothing. A gloss names nothing,
    except one that opens with an id right after a name (`Layer 3 of Alpha (§3.1, the gloss)`), the
    citation `Name (§§1.9, 2.49)` of that roadmap."""
    needs, excluded = set(), set()
    if cue != "no cue":
        return needs, excluded
    for kind, ident, qual, name, _written, gloss, _distractor in members:
        roadmap = home if qual == "local" else name
        named = compose_layers(kind, ident)
        own = named[0][0]
        if qual == "behind" and kind not in ("section", "layer", "lettered layer"):
            named = []                                # unread before `of Name` (`COMPOSE_UNREAD`)
        if qual == "behind" and gloss == "id":
            named = named + [(own, True)]
        for layer, unit in named:
            if roadmap == "FamRoute" and layer in RANGE_EXCLUDED:
                excluded.add(layer)
                needs.add((roadmap, f"{layer}.1"))
            elif unit:
                needs.add((roadmap, f"{layer}.1"))
    return needs, excluded


def compose_named(home: str, members: list) -> set:
    """The excluded layers of FamRoute that the statement names as FamRoute's, by its structure, whether
    the reader reads them or not: each layer a member of FamRoute names, the inside of a range included."""
    return {layer for kind, ident, qual, name, *_rest in members if (home if qual == "local" else name) == "FamRoute"
            for layer, _unit in compose_layers(kind, ident) if layer in RANGE_EXCLUDED}


def compose_text(members: list, joiners: list, plural: bool, paren: str, cue: str) -> str:
    def body(kind, ident, first, later):
        if later:
            return ident
        if kind == "bare id":
            return ident
        if kind == "section":
            return ("§§" if first else "§") + ident
        if kind == "section range":
            return "§§" + ident
        return ("Layers " if first or kind in LAYER_LIKE - {"layer", "lettered layer"} else "Layer ") + ident

    parts = []
    for i, (kind, ident, qual, name, written, gloss, distractor) in enumerate(members):
        text = body(kind, ident, plural and i == 0, plural and i > 0)
        text = f"{name} {text}" if qual == "front" and written else f"{text} of {name}" if qual == "behind" else text
        text += f" {distractor}" if distractor else ""
        own = compose_layers(kind, ident)[0][0] + ".1"
        parts.append(text + {None: "", "words": " (the gloss)", "id": f" (§{own}, the gloss)"}[gloss])

    def join(ps, js):
        return ps[0] + "".join(j + p for j, p in zip(js, ps[1:]))
    if paren == "tail":
        text = parts[0] + " (" + join(parts[1:], joiners[1:]) + ")"
    else:
        text = join(parts, joiners)
        text = "(" + text + ")" if paren == "whole" else text
    return CUE_KINDS[cue].format(text)


def compose_valid(home: str, members: list, plural: bool) -> bool:
    """Whether the members make a statement: each qualifier one its home writes, a name not written
    only when carried from the member before (`Alpha §2.1 and §3.1`), a plural sign only over members of
    one kind and one roadmap."""
    for i, (_kind, _ident, qual, name, written, _gloss, _distractor) in enumerate(members):
        prev = members[i - 1] if i else None
        if (qual, name) not in COMPOSE_QUALIFIERS[home] or (not written and not (
                qual == "front" and prev and prev[2] == "front" and prev[3] == name)):
            return False
    if plural:
        kinds, first = {m[0] for m in members}, members[0]
        return (kinds <= SECTION_LIKE or kinds <= LAYER_LIKE) and not any(m[2] == "behind" for m in members) and all(
            m[2] == first[2] and m[3] == first[3] and m[4] == (i == 0 or first[2] == "local")
            for i, m in enumerate(members))
    return True


def compose_exclusion(home: str, members: list, plural: bool, paren: str, cue: str = "no cue",
                      joiners: list = ()) -> str | None:
    """The rule of `COMPOSE_UNREAD` that keeps the structure out, "invalid" when it is no structure
    (a carried name with nothing to carry, a plural sign over members it cannot govern), or None."""
    if not compose_valid(home, members, plural):
        return "invalid"
    if cue != "no cue" and any(m[2] == "behind" and m[0] not in ("section", "layer", "lettered layer")
                               for m in members):
        return "unread form under a cue"
    for i, (kind, _ident, qual, name, written, _gloss, distractor) in enumerate(members):
        prev = members[i - 1] if i else None
        if prev and prev[6] and (qual == "local" or not written):
            return "unnamed member after a distractor"
        if cue != "no cue" and distractor and (i < len(members) - 1 or cue in ("negation after", "consumer after")):
            return "cue across a distractor"
        if (qual, name) not in COMPOSE_QUALIFIERS[home] or (not written and not (
                qual == "front" and prev and prev[2] == "front" and prev[3] == name)):
            return "invalid"
        if prev and qual == "local" and prev[2] == "front":
            return "local after front"
        if prev and prev[2] == "behind" and not (qual in ("front", "behind") and written):
            return "unqualified after behind"
        if prev and qual == "behind" and prev[2] == "local":
            return "behind after local"
        if home == "FamRoute" and qual == "front" and not written and kind == "bare id" and not plural:
            return "own id continuing a citation"
        if qual == "front" and not written and kind == "bare id" and prev[0] == "bare id" and \
                _ident.split(".")[0].isdigit() != prev[1].split(".")[0].isdigit():
            return "bare id of another prefix"
    if plural:
        kinds = {m[0] for m in members}
        first = members[0]
        if not (kinds <= SECTION_LIKE or kinds <= LAYER_LIKE) or any(m[2] == "behind" for m in members) or not all(
                m[2] == first[2] and m[3] == first[3] and m[4] == (i == 0 or first[2] == "local")
                for i, m in enumerate(members)):
            return "invalid"
    if paren == "tail" and members[1][2] == "front" and not members[1][4]:
        return "citation continued in a parenthesis"
    if paren == "tail" and plural:
        return "plural list continued in a parenthesis"
    if paren != "none":
        inside = members if paren == "whole" else members[1:]
        joins = joiners if paren == "whole" else joiners[1:]
        if inside[0][0] == "bare id" and any(j in (" or ", ", and ", ", or ") for j in joins):
            return "unsigned parenthesis joined by or"
        if any(m[5] for m in inside) or paren == "tail" and members[0][5]:
            return "parenthesis in a parenthesis"
        if any(m[2] == "local" or not m[4] for m in inside) and any(m[2] == "behind" or m[2] == "front" and m[4]
                                                                    for m in inside):
            return "unnamed member in a parenthesis with a name"
    return None


def compose_cases() -> tuple[list[dict], dict, list[dict]]:
    """The statements of the compositional test, deterministic: every one-member statement; every pair
    of members under each joiner, singular, without parentheses or cue; and a fixed sample of two- and
    three-member statements over every dimension. Also the count kept out by each rule, and the
    statements kept out, each once, with the rule (`Y.<n>` in FamRoute, `P.<n>` in FamOther)."""
    rng = random.Random(3225)
    choices = {home: [(kind, qual, name, written) for kind in COMPOSE_POOLS for qual, name in quals
                      for written in ((True, False) if qual == "front" else (True,))]
               for home, quals in COMPOSE_QUALIFIERS.items()}
    cases, seen, kept_out, unread, unread_seen = [], set(), collections.Counter(), [], set()

    def add(home, members, joiners, plural, paren, cue):
        rule = compose_exclusion(home, members, plural, paren, cue, joiners)
        if rule:
            if rule != "invalid":
                kept_out[rule] += 1
                text = compose_text(members, joiners, plural, paren, cue)
                if (home, text) not in unread_seen:
                    unread_seen.add((home, text))
                    unread.append({"home": home, "text": text, "members": members, "cue": cue, "rule": rule,
                                   "citer": f"{home}.{'Y' if home == 'FamRoute' else 'P'}.{len(unread)}"})
            return
        text = compose_text(members, joiners, plural, paren, cue)
        if (home, text) in seen:
            return
        seen.add((home, text))
        citer = f"{home}.{'Z' if home == 'FamRoute' else 'Q'}.{len(cases)}"
        cases.append({"home": home, "text": text, "members": members, "plural": plural, "paren": paren,
                      "cue": cue, "joiners": joiners, "meaning": compose_meaning(home, members, cue), "citer": citer})

    def member(choice, ident=None, gloss=None, distractor=None, source=rng):
        kind, qual, name, written = choice
        return (kind, ident or source.choice(COMPOSE_POOLS[kind]), qual, name, written, gloss, distractor)

    for home, opts in choices.items():
        for kind, qual, name, written in opts:
            for ident, plural, paren, cue in itertools.product(COMPOSE_POOLS[kind], (False, True), ("none", "whole"),
                                                               CUE_KINDS):
                add(home, [(kind, ident, qual, name, written, None, None)], [], plural, paren, cue)
        for first, second in itertools.product(opts, repeat=2):
            for joiner in JOINERS:
                add(home, [member(first), member(second)], [joiner], False, "none", "no cue")
        for n, count in ((2, 2000), (3, 2000)):
            target = len(cases) + count
            for _ in range(50 * count):
                if len(cases) >= target:
                    break
                members = [member(rng.choice(opts), gloss=rng.choice((None, None, None, "words", "id")))
                           for _ in range(n)]
                add(home, members, [rng.choice(JOINERS) for _ in range(n - 1)], rng.random() < 0.3,
                    rng.choice(("none", "whole", "tail")), rng.choice(list(CUE_KINDS)))
    # the same with a distractor after a member, drawn apart so that the statements above stay as they are
    drawn = random.Random(32250)
    for home, opts in choices.items():
        for kind, qual, name, written in opts:
            for ident, distractor, cue in itertools.product(COMPOSE_POOLS[kind], DISTRACTORS, CUE_KINDS):
                add(home, [(kind, ident, qual, name, written, None, distractor)], [], False, "none", cue)
        for n, count in ((2, 1500), (3, 1500)):
            target = len(cases) + count
            for _ in range(50 * count):
                if len(cases) >= target:
                    break
                marks = [drawn.random() < 0.5 for _ in range(n)]
                marks[drawn.randrange(n)] = True
                members = [member(drawn.choice(opts), distractor=drawn.choice(DISTRACTORS) if mark else None,
                                  source=drawn) for mark in marks]
                add(home, members, [drawn.choice(JOINERS) for _ in range(n - 1)], drawn.random() < 0.3, "none",
                    drawn.choice(list(CUE_KINDS)))
    return cases, kept_out, [c for c in unread if (c["home"], c["text"]) not in seen]


def compose_tree(root: pathlib.Path, cases: list[dict], script: pathlib.Path = SCRIPT) -> None:
    """A tree holding every case in its citer's section: `Z.<n>` in FamRoute, `Q.<n>` in FamOther."""
    layers = "".join(f"## Layer {k}: {COMPARISON if k in RANGE_EXCLUDED else 'the route, ' + k}\n\n### {k}.1 Under "
                     f"layer {k}\n\n" for k in RANGE_ORDER)
    alpha = "".join(f"## Layer {k}: alpha, {k}\n\n### {k}.1 Alpha's {k}\n\n" for k in RANGE_ORDER)
    texts = {"FamRoute": "# Roadmap: route\n\n", "FamOther": "# Roadmap: other\n\n"}
    for case in cases:
        texts[case["home"]] += f"### {case['citer'].split('.', 1)[1]} Cites\n\n*Needs:* {case['text']}.\n\n"
    readmes = {"TauCetiRoadmap/Fam": "# Roadmap: f\n\n- [Route](FamRoute/README.md)\n- [Other](FamOther/README.md)\n",
               "TauCetiRoadmap/Fam/FamRoute": texts["FamRoute"] + layers,
               "TauCetiRoadmap/Fam/FamOther": texts["FamOther"], "TauCetiRoadmap/Alpha": "# Roadmap: alpha\n\n" + alpha}
    for rel, text in readmes.items():
        (root / rel).mkdir(parents=True, exist_ok=True)
        (root / rel / "README.md").write_text(text, encoding="utf-8")
    (root / "umbrellas").mkdir(exist_ok=True)
    (root / "umbrellas" / "GRH.toml").write_text(EXCLUDING, encoding="utf-8")
    scripts = root / ".github" / "scripts"
    scripts.mkdir(parents=True, exist_ok=True)
    shutil.copy(script, scripts)
    shutil.copy(SCRIPT.with_name("section_fingerprints.py"), scripts)
    shutil.copy(IDS, scripts)


def load_generator(script: pathlib.Path = SCRIPT) -> types.ModuleType:
    """The generator as a module, compiled from its source (no bytecode is written)."""
    module = types.ModuleType("gen_umbrella_under_test")
    module.__file__ = str(script)
    exec(compile(script.read_text(encoding="utf-8"), str(script), "exec"), module.__dict__)
    return module


FP_CLAUSE = re.compile(rb"fp: [0-9a-f]{12}; ")
NET_REPORT = re.compile(r"Fam/(\w+)/README\.md:(\d+): names FamRoute (?:Layer ([^\s,]+)|§([^.\s,]+)[^\s,]*),")


def compose_read(root: pathlib.Path, cases: list[dict], generator: types.ModuleType) -> dict:
    """What the generator, in process, reads for each case of the tree: citer -> (needs, excluded layers whose
    needs it follows, excluded layers the net reports, excluded layers set aside by a cue)."""
    tree = generator.Tree(root)
    path = root / "umbrellas" / "GRH.toml"
    goal = generator.Goal(tree, path, generator.load_config(path))
    unit = {slug: u for u, slug in goal.slug.items()}
    excluded, net, aside = (collections.defaultdict(set) for _ in range(3))
    for u, r in goal.excluded_needs:
        excluded[u].add(goal.excluded_layer_of(*(r.heading or (r.target.roadmap, r.target.line)))[2])
    at_line = {(u.roadmap.name, u.line + 2): u for u in unit.values()}      # each case's *Needs:* line
    for line in goal.unread:
        m = NET_REPORT.search(line)
        net[at_line[(m.group(1), int(m.group(2)))]].add((m.group(3) or m.group(4)).split(".")[0])
    for (_name, start), (_rule, _cue, rm, what) in goal.set_aside.items():
        u = at_line.get((rm.name, bisect_line(rm.readme.text, start)))
        for w in what:
            m = re.match(r"FamRoute (?:Layer |§)([^.\s,]+)", w)
            if u is not None and m and m.group(1) in RANGE_EXCLUDED:
                aside[u].add(m.group(1))
    return {c["citer"]: ({(v.roadmap.name, goal.name[v][1]) for v in goal.stated_edges[unit[c["citer"]]]},
                         excluded[unit[c["citer"]]], net[unit[c["citer"]]], aside[unit[c["citer"]]]) for c in cases}


def bisect_line(text: str, offset: int) -> int:
    return text.count("\n", 0, offset) + 1


def adversarial_family(local: str = "B.1.", other: str = "Alpha §1.2.", **override) -> dict:
    """A family of hard cases for the reader: FamRoute with the layers A, PD, ALS.F, 8 and 10
    titled `COMPARISON` (outside the goal under `EXCLUDING`) among the layers B, C, 1, 3 and 9 of the route,
    `local` the *Needs:* line of its section B.2; FamOther, whose section 1.1 has the *Needs:* line `other`;
    Alpha (layers 1, 3, 8, 9), Zeta and LFunctions outside the family. `override` replaces a README."""
    route = f"""# Roadmap: route

## Layer A: {COMPARISON}

### A.1 The standard objects

*Needs:* Zeta §1.1.

## Layer B: the route

### B.1 Base

*Needs:* Alpha §1.2.

### B.2 Uses the base

*Needs:* {local}

## Layer C: more of the route

### C.1 After the base

*Needs:* B.1.

## Layer PD. {COMPARISON}

### PD.1 Under a layer of two letters

## Layer ALS.F — {COMPARISON}

### ALS.F.1 Under a lettered layer with a dot

## Layer 1: numeric base

### 1.1 One one

### 1.10 One ten

## Layer 3: three

### 3.1 Three one

### 3.2 Three two

## Layer 8: {COMPARISON}

### 8.1 Under a numeric layer

### 8.2 Second under it

## Layer 9: the route, numbered

### 9.1 Under a numeric layer of the goal

## Layer 10: {COMPARISON}

### 10.1 Under ten
"""
    alpha = "".join(f"## Layer {k}: alpha {k}\n\n" + "".join(f"### {k}.{j} Alpha {k}.{j}\n\n" for j in sections)
                    for k, sections in (("1", (1, 2)), ("3", (1,)), ("8", (1, 2)), ("9", (1,))))
    out = {"Fam": "# Roadmap: f\n\n- [Route](FamRoute/README.md)\n- [Other](FamOther/README.md)\n",
           "Fam/FamRoute": route, "Fam/FamOther": f"# Roadmap: other\n\n### 1.1 Cites the route\n\n*Needs:* {other}\n",
           "Alpha": "# Roadmap: alpha\n\n" + alpha,
           "Zeta": "# Roadmap: zeta\n\n### 1.1 Needed only by the comparison\n",
           "LFunctions": "# Roadmap: l-functions\n\n## Layer 2: two\n\n### 2.1 An L-function\n"}
    out.update(override)
    return out


def _route_with(body: str) -> str:
    return "# Roadmap: route\n\n" + body + (f"## Layer 8: {COMPARISON}\n\n### 8.1 Under a numeric layer\n\n"
                                            "## Layer 9: the route, numbered\n\n### 9.1 Under nine\n")


# Sentences that name a unit outside the goal in a form the reader did not read, labelled by the class of
# form they were found in (F1, F2, F5–F13, F16, F20), over `adversarial_family`:
# (finding, where, the *Needs:* text or a family, the excluded layer of FamRoute it names). "local" is
# FamRoute's B.2, "other" FamOther's 1.1. Each must name that layer: the reader as a need it follows, which
# `--stats` lists, or the net as an error.
BYPASS_FINDINGS = [
    *[("F1", "local", s, "8") for s in ("the resolvent (1-T) of Layer 8.", "the two-dimensional case (2-D), Layer 8.",
                                        "the explicit formula (§9.1, GRH) and Layer 8.")],
    ("F2", "local", "Layer 1 or 3.1–9.1.", "8"),
    *[("F5", "local", s, "8") for s in (
        "the L-functions of Layer 8.", "Dirichlet characters and Layer 8.", "Requires Layer 8.",
        "Everything in Layer 8.", "Especially Layer 8.", "Definitions of §8.1.", "a G-torsor from §8.1.",
        "Uses 8.1.", "Both 8.1 and 9.1.", "the bound [HB, Thm 2] and Layer 8.", "§A and Layer 8.")],
    *[("F6", "other", s, "8") for s in (
        "FamRoute §9.1 as well as §8.1.", "FamRoute §9.1 together with §8.1.", "FamRoute §9.1 and also §8.1.",
        "FamRoute §9.1, then §8.1.", "FamRoute §9.1 / §8.1.", "FamRoute Layer 9 and all of Layer 8.",
        "FamRoute Layer 9 (the route), and also Layer 8.")],
    *[("F6", "local", s, "8") for s in ("Alpha §1.2 for the base, Layer 8 for the comparison.",
                                        "Alpha §1.2 as well as Layer 8.")],
    *[("F7", "local", s, "8") for s in ("FamRoute Layer 8.", "FamRoute §8.1.", "§8.1 of FamRoute.")],
    *[("F8", "other", s, "8") for s in (
        "FamRoute's Layer 8.", "FamRoute, in particular §8.1.", "the FamRoute roadmap, Layer 8.", "FamRoute: §8.1.",
        "FamRoute (see §8.1).", "FamRoute section 8.1.", "FamRoute.8.1.", "[FamRoute](../FamRoute/README.md) §8.1.",
        "*FamRoute* §8.1.", "Fam Route, Layer 8.", "Fam Route (§8.1).")],
    *[("F9", "other", s, "8") for s in (
        "§8.1 in FamRoute.", "§8.1 of the FamRoute roadmap.", "§8.1 (FamRoute).", "§8.1 of **FamRoute**.",
        "§8.1 of\nFamRoute.", "layer 8 of FamRoute.", "Section 8.1 of FamRoute.", "§8.1 (the comparison) of FamRoute.",
        "Alpha §1.2 and §8.1 of **FamRoute**.")],
    *[("F10", w, s, "8") for w, s in (
        ("local", "Layers 3—9."), ("local", "Layers 3 to 9."), ("local", "Layers 3 through 9."),
        ("local", "Layers 3−9."), ("local", "Layer 3–Layer 9."), ("local", "§3.1–§9.1."),
        ("other", "FamRoute Layer 3–Layer 9."), ("other", "FamRoute Layers 3--9."),
        ("local", "Layers 9 as well as 8."), ("local", "Layers 9/8."), ("local", "Layers 9 and/or 8."))],
    *[("F11", w, s, "8") for w, s in (
        ("local", "B.1 (see Layer 8)."), ("local", "B.1 (layer 8)."), ("local", "B.1 ( Layer 8 )."),
        ("local", "B.1 (Layer 8: the comparison)."), ("local", "B.1 (Layer 8, in full)."),
        ("local", "B.1 (§8.1 and\n§9.1)."), ("local", "B.1 (Layers 8/9)."), ("other", "FamRoute (§9.1; §8.1)."),
        ("other", "FamRoute (layer 8)."), ("other", "FamRoute (8.1)."))],
    *[("F12", w, s, "8") for w, s in (
        ("local", "[Layer 8](#layer-8-comparison-with-the-standard-theory)."),
        ("local", "[§8.1](#81-under-a-numeric-layer)."), ("local", "`Layer 8`."), ("local", "*Layer 8*."),
        ("other", "FamRoute **§8.1**."), ("other", "FamRoute Layers 9 and\u00a08."),
        ("other", "Layer 8 of\u00a0FamRoute."), ("other", "FamRoute, “Layer 8: the comparison”."),
        ("other", 'FamRoute, "Layer 9: the route" and "Layer 8: the comparison".'),
        ("other", "FamRoute Layer 9 and Layer\n8."), ("other", "FamRoute\nlayer 8."), ("other", "FamRoute\n(§8.1)."),
        ("other", "Alpha §1.2 and\n**FamRoute** §8.1."), ("local", "Layer 9 and\n**Layer 8** in full."),
        ("local", "Layers 3, 9 and\n8. Also B.1."))],
    ("F13", {"Fam/FamRoute": _route_with("## Layer 3: three\n\n*Needs:* Layer 8.\n\n### 3.1 Three one\n\n"
                                         "### 3.2 Three two\n\n")},
     "a *Needs:* line under the heading of a layer that has sections", "8"),
    ("F13", {"Fam/FamOther": "# Roadmap: other\n\n### 1.1 Cites\n\n*Needs:*\n- FamRoute §8.1\n- Alpha §1.2\n"},
     "a *Needs:* label followed by a bullet list", "8"),
    ("F13", {"Fam/FamRoute": _route_with("## Layer 3: three\n\n### 3.1 Three one\n\n### Dependencies\n\n"
                                         "Layer 8 and Alpha §1.2.\n\n")},
     "a Dependencies subsection naming the roadmap's own Layer 8, for a section without a *Needs:* line", "8"),
    ("F13", {"Fam/FamOther": "# Roadmap: other\n\n## Layer 1: citing\n\n### 1.1 Cites\n\nText.\n\n"
                             "### Dependencies and conventions\n\nFamRoute §8.1.\n"},
     "a subsection headed `Dependencies and conventions`", "8"),
    *[("F16", w, s, k) for w, s, k in (
        ("other", "Layers 8 and 9 of FamRoute.", "8"), ("other", "§§8.1 and 9.1 of FamRoute.", "8"),
        ("other", "8.1 of FamRoute.", "8"), ("other", "§8.1 and §9.1 of FamRoute.", "8"),
        ("other", "§9.1 of FamRoute and §8.1.", "8"), ("local", "Alpha §1.2, §10.1.", "10"),
        ("local", "Alpha Layer 1 and Layer A.", "A"),
        ("other", "FamRoute §9.1 (§8.1).", "8"), ("other", "FamRoute Layer 9 (Layer 8).", "8"),
        ("other", "FamRoute Layers 9 (8, 10).", "8"), ("local", "Layer 9 (and Layer 8).", "8"),
        ("local", "Layer 9 (Alpha §1.2; Layer 8).", "8"), ("local", "B.1 ((Layer 8)).", "8"),
        ("other", "FamRoute Section 8.1.", "8"), ("local", "Layers A-C.", "A"), ("other", "FamRoute Layers A-C.", "A"),
        ("other", "FamRoute 9.1, A.1.", "A"))],
    ("F16", "other", ("FamRoute §9.1, 8.1.", {"Fam/FamOther": "# Roadmap: other\n\n### 1.1 Cites the route\n\n*Needs:* "
                                             "FamRoute §9.1, 8.1.\n\n### 8.1 Other's own\n"}), "8"),
    *[("F20", w, s, "A") for w, s in (("local", "§A."), ("other", "FamRoute §C and §A."))],
]
# How often, at most, per rule of `COMPOSE_UNREAD`, an excluded layer of FamRoute a kept-out statement names
# goes unreported (the reader reads it as another roadmap's unit, a name before the list governs it, or the
# net sees no mention: a lettered id or an integer with no sign of its own, a parenthesis in a parenthesis),
# and the net reports a layer the structure gives to another roadmap (the id after a name whose roadmap the
# reader leaves open: `Alpha 3.1, 2.1`, `Alpha §2.1 in Lemma A and §3.1`): (missed, alarms)
NET_UNREAD_BOUNDS = collections.defaultdict(lambda: (0, 0), {
    "unread form under a cue": (641, 248), "cue across a distractor": (461, 1471), "local after front": (2086, 0),
    "unqualified after behind": (182, 0), "behind after local": (34, 0), "own id continuing a citation": (30, 3),
    "plural list continued in a parenthesis": (22, 0), "unnamed member after a distractor": (17, 313),
    "citation continued in a parenthesis": (8, 0), "parenthesis in a parenthesis": (2, 0)})
# Sentences over `adversarial_family`, read in process: (where, the *Needs:* text, the excluded layer of FamRoute
# the reader must follow or the net report, or None for none). Each occurrence counts on its own: one the reader reads
# (or sets aside) does not stand for another it does not (`find_unread`); the net reads the text as it shows
# (emphasis, code font and links left out, signs in any case); a label that opens its line opens a statement.
NET_OCCURRENCES = [
    ("other", "no FamRoute §8.1 input for existence; uniqueness uses FamRoute's §8.1.", "8"),
    ("other", "uniqueness uses FamRoute's §8.1; no FamRoute §8.1 input for existence.", "8"),
    ("other", "no FamRoute Layer 8 input for existence; uniqueness uses FamRoute's Layer 8.", "8"),
    ("other", "uniqueness uses FamRoute's Layer 8; no FamRoute Layer 8 input for existence.", "8"),
    ("local", "no Layers 7–9 input; the proof uses Layer 8.", "8"),
    ("local", "no Layers 3–9 input; the proof uses the L-functions of Layer 8.", "8"),
    ("local", "the L-functions of Layer 8; no Layers 3–9 input.", "8"),
    ("other", "items from FamRoute's Layer 8.", "8"), ("other", "clauses of FamRoute's Layer 8.", "8"),
    ("other", "FamRoute Layer **8**.", "8"), ("other", "FamRoute Layer [8](#layer-8).", "8"),
    ("other", "FamRoute LAYER 8.", "8"), ("other", "FamRoute, **Layer 8**.", "8"),
    ("other", "FamRoute, [Layer 8](#layer-8-comparison-with-the-standard-theory).", "8"),
    ("other", "FamRoute: `§8.1`.", "8"), ("other", "FamRoute, *§8.1*.", "8"), ("other", "FamRoute, §**8.1**.", "8"),
    ("local", "**Layer 8**.", "8"), ("local", "`§8.1`.", "8"), ("local", "*§8.1*.", "8"), ("local", "§**8.1**.", "8"),
    ("local", "[Layer 8](#layer-8-comparison-with-the-standard-theory).", "8"),
    # a number of a paper or a book, written with its source, is no roadmap's: no report
    ("local", "B.1. (Deligne, Theorem 8.1, p. 61.)", None), ("local", "B.1 (Skinner §8.1, p. 15).", None),
    ("local", "B.1; Kato §8.1.", None), ("local", "B.1; Lee I §§8.1–8.2 and 9.", None),
    ("local", "B.1; AMFSW §§8.1–8.2.", None), ("local", "B.1; PAI Layer 8.", None),
    ("local", "B.1 (Kedlaya, (8.1)).", None),
    ("local", "B.1; Lemmas 8.1 and 8.2 of [HB].", None), ("local", "B.1; Banerjee 2018 §8.", None),
    ("local", "B.1; Kato §8.1.", None), ("local", "B.1. Kato §8.1 gives the bound.", None),
    ("local", "B.1 (Dasgupta–Gupta, Theorem 8.1, p. 61).", None),
    # ... but an ordinary English word (a verb, a function word, a noun that heads a dependency), a word that
    # glosses the id before it, or a list member, is no source
    ("local", "Uses 8.1.", "8"), ("local", "Requires §8.1.", "8"), ("local", "See §8.1 and §9.1.", "8"),
    ("local", "By §8.1, the bound holds.", "8"), ("local", "Requires Layer 8.", "8"),
    ("local", "Everything in Layer 8.", "8"), ("local", "Results of §8.1.", "8"),
    ("other", "FamRoute: Requires §8.1.", "8"), ("local", "B.1; §3.1 Poisson, §8.1 Gamma.", "8"),
    ("local", "B.1; Layer B, §8.1.", "8"), ("local", "B.1; Foundations 8.1, 8.2.", "8"),
    # a source governs its own reference and list, not across `;`; a link to an anchor of this README, or
    # `from this roadmap`, makes a reference the README's own whatever word stands before it (each with its control)
    ("local", "B.1; Kato §9.1; [Layer 8](#layer-8-comparison-with-the-standard-theory).", "8"),
    ("local", "B.1; [Layer 8](#layer-8-comparison-with-the-standard-theory).", "8"),
    ("local", "Import §8.1 from this roadmap.", "8"), ("local", "Use §8.1 from this roadmap.", "8"),
    # an explicit `of Name` keeps the id that roadmap's, which the reader reports as unresolved where it has none
    ("local", "§10.1 of Alpha.", None),
]
# The ones no reader or net reports, and why: the excluded unit is read as another roadmap's
BYPASS_UNREPORTED = {
    ("F9", "other", "Alpha §1.2 and §8.1 in FamRoute."):
        "the reader reads §8.1 as Alpha's, which has a §8.1; the net takes the reader's reading of another "
        "roadmap's unit, and the name Alpha before the list governs it",
    ("F16", "local", "Alpha §1.2 and 8.1."):
        "the name Alpha governs its list, and Alpha has an 8.1: the net takes it as Alpha's, as the reader's "
        "documented reading of a list after a name does (`COMPOSE_UNREAD`, local after front)",
}


def followed_need(citer: str, ref: str, layer: str) -> str:
    """The line of `--stats` for a need of `ref` on the *Needs:* line of the unit `citer` of `lettered_family`,
    `ref` lying in FamRoute's layer `layer`, which the goal follows."""
    where = "FamRoute/README.md:19: FamRoute.B.2" if citer == "local" else "FamOther/README.md:7: FamOther.1.1"
    return (f"    followed: TauCetiRoadmap/Fam/{where} needs FamRoute {ref}"
            f"{' (*Needs:*)' if citer == 'local' else ''}, in FamRoute Layer {layer} ({COMPARISON})\n")


class GenUmbrellaTest(unittest.TestCase):
    def setUp(self) -> None:
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = pathlib.Path(tmp.name)
        self.tree(self.root)

    def tree(self, root: pathlib.Path, roadmaps: dict | None = None, umbrella: str = UMBRELLA) -> None:
        scripts = root / ".github" / "scripts"
        scripts.mkdir(parents=True)
        shutil.copy(SCRIPT, scripts)
        shutil.copy(SCRIPT.with_name("section_fingerprints.py"), scripts)
        shutil.copy(IDS, scripts)
        for rel, text in (roadmaps if roadmaps is not None else {**FAMILY, **SUPPLIERS}).items():
            d = root / "TauCetiRoadmap" / rel
            d.mkdir(parents=True, exist_ok=True)
            (d / "README.md").write_text(text, encoding="utf-8")
        done = root / "Completed" / "Done"
        done.mkdir(parents=True)
        (done / "README.md").write_text("# Roadmap: done\n\n### 1.1 Finished\n", encoding="utf-8")
        (root / "umbrellas").mkdir()
        (root / "umbrellas" / "GRH.toml").write_text(umbrella, encoding="utf-8")

    def run_script(self, *args: str, root: pathlib.Path | None = None, seed: str = "0") -> tuple[int, str]:
        script = (root or self.root) / ".github" / "scripts" / SCRIPT.name
        env = {**os.environ, "PYTHONHASHSEED": seed}
        result = subprocess.run([sys.executable, "-B", str(script), *args], capture_output=True, text=True, env=env)
        return result.returncode, result.stdout + result.stderr

    def fix(self) -> None:
        code, output = self.run_script("--fix")
        assert code == 0, output

    def items(self) -> dict[str, dict]:
        """slug -> {area, desc, serves, needs} of the generated target list."""
        out, area = {}, None
        text = (self.root / "umbrellas" / "GRH-targets.md").read_text(encoding="utf-8")
        for line in text.splitlines():
            if line.startswith("## "):
                area = line[3:]
            elif line.startswith("- ["):
                m = ITEM.match(line)
                assert m, line
                clauses = dict(c.split(": ", 1) for c in m.group("clauses").split("; "))
                needs = [] if clauses["needs"] == "none" else clauses["needs"].split(", ")
                out[m.group("slug")] = {"area": area, "desc": m.group("desc"), "needs": needs,
                                        "serves": clauses.get("serves", ""), "mark": m.group("mark"),
                                        "clauses": m.group("clauses"), "line": line}
        return out

    def test_citation_forms_and_closure(self) -> None:
        self.fix()
        items = self.items()
        needs = items["FamOne.1.1"]["needs"]
        for slug in ("Alpha.1.2", "Alpha.2.1", "Alpha.2.2", "Alpha.2.3", "Alpha.3.1", "Beta.A5.3"):
            assert slug in needs, (slug, needs)
        assert items["FamOne.1.2"]["needs"] == ["FamOne.1.1"]           # a bare id is the roadmap's own
        assert items["Alpha.1.2"]["needs"] == ["Gamma.1.1"]             # suppliers of suppliers are in
        assert "Gamma.1.1" in items and items["Gamma.1.1"]["area"] == "Gamma"
        assert "Alpha.9.8" not in items                                 # never needed

    def test_running_text_needs_nothing(self) -> None:
        self.fix()
        items = self.items()
        assert "Gamma.3.2" not in items                                 # cited only in running text
        assert "Gamma.3.3" not in items                                 # its layer's sections have *Needs:*

    def test_section_without_needs_takes_the_dependencies_subsection(self) -> None:
        self.fix()
        items = self.items()
        assert items["FamOne.2.1"]["needs"] == ["Delta.1.1", "Gamma.2.1"], items["FamOne.2.1"]

    def test_a_layer_with_sections_is_no_item_and_stands_for_its_sections(self) -> None:
        self.fix()
        items = self.items()
        assert not [s for s in items if s in ("Alpha.Layer4", "FamOne.Layer1", "FamOne.Layer2")], sorted(items)
        assert "Alpha.4.1" in items["FamOne.1.1"]["needs"] and "Alpha.4.2" in items["FamOne.1.1"]["needs"]
        # a layer without sections is the unit of work: an item that needs nothing
        assert items["Alpha.Layer5"]["needs"] == [] and "Alpha.Layer5" in items["FamTwo.1.1"]["needs"]

    def test_prerequisites_line_reads_as_a_needs_line(self) -> None:
        self.fix()
        items = self.items()
        # a statement of its own: the layer's Dependencies subsection does not apply
        assert items["FamOne.2.2"]["needs"] == ["FamOne.2.1"], items["FamOne.2.2"]

    def test_names_in_code_font_and_with_the_package_prefix(self) -> None:
        self.fix()
        items = self.items()
        assert items["FamTwo.1.2"]["needs"] == ["Alpha.3.1", "Alpha.4.1", "Delta.1.1", "Gamma.2.1", "FamTwo.1.1"], \
            items["FamTwo.1.2"]
        assert items["FamTwo.1.3"]["needs"] == [], items["FamTwo.1.3"]

    def test_a_section_never_needs_its_layer(self) -> None:
        self.fix()
        items = self.items()
        assert items["Alpha.3.1"]["needs"] == [], items["Alpha.3.1"]

    def test_completed_roadmap_is_no_member_and_no_item(self) -> None:
        self.fix()
        items = self.items()
        assert not [s for s in items if s.startswith("Done.")]
        assert not [n for i in items.values() for n in i["needs"] if n.startswith("Done.")]
        umbrella = tomllib.loads((self.root / "umbrellas" / "GRH.toml").read_text(encoding="utf-8"))
        assert "Done" not in [a["name"] for a in umbrella["area"]]

    def test_unresolved_id_is_reported(self) -> None:
        self.fix()
        assert "Alpha.9.9" not in self.items()
        code, output = self.run_script("--stats")
        assert code == 0, output
        assert re.search(r"FamOne:\d+: Alpha §9\.9 \(\*Needs:\*\)|FamOne:\d+: Alpha §9\.9:", output), output
        assert "ids not resolved (on *Needs:* and *Prerequisites:* lines and in Dependencies subsections): 1" \
            in output, output

    def test_cycle_is_broken_and_reported(self) -> None:
        self.fix()
        items = self.items()
        # Delta sorts before Gamma, so Delta's dependency on the later Gamma unit is the one dropped
        assert items["Gamma.4.1"]["needs"] == ["Delta.1.1"], items["Gamma.4.1"]
        assert items["Delta.1.1"]["needs"] == [], items["Delta.1.1"]
        text = (self.root / "umbrellas" / "GRH-targets.md").read_text(encoding="utf-8")
        delta = text[text.index("## Delta"):text.index("## Gamma")]
        assert "> Dropped to break a cycle: `Delta.1.1` needs `Gamma.4.1`." in delta, delta
        code, output = self.run_script("--stats")
        assert "Delta.1.1 needs Gamma.4.1" in output and "1 dropped for cycles" in output, output

    def test_serves_names_the_family_in_its_order(self) -> None:
        self.fix()
        items = self.items()
        assert items["Alpha.1.2"]["serves"] == "FamTwo, FamOne", items["Alpha.1.2"]
        assert items["Gamma.1.1"]["serves"] == "", items["Gamma.1.1"]     # needed only through Alpha.1.2

    def test_target_list_format(self) -> None:
        self.fix()
        text = (self.root / "umbrellas" / "GRH-targets.md").read_text(encoding="utf-8")
        lines = text.splitlines()
        assert lines[1] == "<!-- tauceti-targets:v1 -->", lines[:2]
        assert "gen_umbrella.py" in text[:text.index("\n## ")]
        headings = [line[3:] for line in lines if line.startswith("## ")]
        assert headings == ["Alpha", "Delta", "Gamma", "Group", "Fam"], headings   # the root's area last
        slugs = [line.split("`")[1] for line in lines if line.startswith("- [")]
        assert len(slugs) == len(set(slugs))
        for slug in slugs:
            assert re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._-]*", slug) and ".." not in slug, slug
        defined = set(slugs)
        assert all(n in defined for i in self.items().values() for n in i["needs"])

    def test_umbrella_file(self) -> None:
        self.fix()
        text = (self.root / "umbrellas" / "GRH.toml").read_text(encoding="utf-8")
        data = tomllib.loads(text)
        assert data["description"] == 'A goal, "quoted" verbatim.' and data["root"] == "Fam", data
        assert data["targets"] == "GRH-targets.md"
        assert "weight" not in text
        areas = data["area"]
        assert [a["name"] for a in areas] == ["Fam", "Alpha", "Delta", "Gamma", "Group"], areas
        assert "sections" not in areas[0]
        assert areas[1]["sections"] == ["§1.2", "§2.1", "§2.2", "§2.3", "§3.1", "§4.1", "§4.2", "Layer 5"], areas[1]
        assert areas[4]["sections"] == ["Beta §A5.3"], areas[4]     # an area of several roadmaps

    def test_an_umbrella_without_root_is_left_alone(self) -> None:
        other = self.root / "umbrellas" / "Other.toml"
        other.write_text('[[area]]\nname = "Alpha"\nweight = 2\n', encoding="utf-8")
        self.fix()
        assert other.read_text(encoding="utf-8") == '[[area]]\nname = "Alpha"\nweight = 2\n'
        assert not (self.root / "umbrellas" / "Other-targets.md").exists()

    def test_determinism(self) -> None:
        self.fix()
        second = self.root / "second"
        self.tree(second)
        code, output = self.run_script("--fix", root=second, seed="12345")
        assert code == 0, output
        for name in ("GRH.toml", "GRH-targets.md"):
            assert (self.root / "umbrellas" / name).read_bytes() == (second / "umbrellas" / name).read_bytes(), name
        code, output = self.run_script("--fix")
        assert code == 0 and "wrote" not in output, output       # a second run writes nothing

    def test_check_mode_detects_a_hand_edit(self) -> None:
        code, output = self.run_script()
        assert code == 1 and "GRH-targets.md: missing" in output, output
        self.fix()
        code, output = self.run_script()
        assert code == 0, output
        for name in ("GRH-targets.md", "GRH.toml"):
            path = self.root / "umbrellas" / name
            good = path.read_text(encoding="utf-8")
            path.write_text(good.replace("Alpha", "Alpha ", 1) if name.endswith(".md") else good + "weight = 2\n",
                            encoding="utf-8")
            code, output = self.run_script()
            assert code == 1 and f"umbrellas/{name}: differs" in output, output
            path.write_text(good, encoding="utf-8")
        code, output = self.run_script()
        assert code == 0, output

    def other_tree(self, name: str, roadmaps: dict) -> pathlib.Path:
        root = self.root / name
        self.tree(root, roadmaps)
        return root

    def items_of(self, root: pathlib.Path) -> dict[str, dict]:
        self.root, saved = root, self.root
        try:
            return self.items()
        finally:
            self.root = saved

    def test_needs_are_written_in_full(self) -> None:
        reduced = self.root / "reduced"
        self.tree(reduced, {"Fam": """# Roadmap: reduced

### 1.1 A chain: needs 1.2 and 1.3, and 1.2 needs 1.3

*Needs:* 1.2, 1.3.

### 1.2 B

*Needs:* 1.3.

### 1.3 C

### 2.1 A diamond: needs 2.2 and 2.3, which both need 2.4

*Needs:* 2.2, 2.3, 2.4.

### 2.2 E

*Needs:* 2.4.

### 2.3 F

*Needs:* 2.4.

### 2.4 G
"""})
        code, output = self.run_script("--fix", root=reduced)
        assert code == 0, output
        self.root, saved = reduced, self.root
        try:
            items = self.items()
        finally:
            self.root = saved
        # every stated need is written, the one another need implies too
        assert items["Fam.1.1"]["needs"] == ["Fam.1.2", "Fam.1.3"], items["Fam.1.1"]
        assert items["Fam.2.1"]["needs"] == ["Fam.2.2", "Fam.2.3", "Fam.2.4"], items["Fam.2.1"]
        code, output = self.run_script("--stats", root=reduced)
        assert "8 stated" in output and "8 written" in output, output

    def test_a_ticked_need_does_not_hide_a_new_one(self) -> None:
        root = self.other_tree("ticked", {"Fam": "# Roadmap: f\n\n### 1.1 A\n\n*Needs:* 1.2.\n\n### 1.2 B\n"})
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        path = root / "umbrellas" / "GRH-targets.md"
        path.write_text(path.read_text(encoding="utf-8").replace("- [ ] `Fam.1.2`", "- [x] `Fam.1.2`"),
                        encoding="utf-8")
        (root / "TauCetiRoadmap" / "Fam" / "README.md").write_text(
            "# Roadmap: f\n\n### 1.1 A\n\n*Needs:* 1.2, 1.3.\n\n### 1.2 B\n\n*Needs:* 1.3.\n\n### 1.3 C\n",
            encoding="utf-8")
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        items = self.items_of(root)
        assert items["Fam.1.1"]["needs"] == ["Fam.1.2", "Fam.1.3"], items["Fam.1.1"]
        assert items["Fam.1.2"]["mark"] == "x" and items["Fam.1.3"]["mark"] == " ", items

    def test_a_layer_item_needs_what_its_lines_and_dependencies_name(self) -> None:
        root = self.other_tree("layer", {
            "Fam": "# Roadmap: f\n\n### 1.1 Uses a layer\n\n*Needs:* Alpha Layer 2.\n",
            "Alpha": """# Roadmap: alpha

## Layer 1: base

### 1.5 Base

## Layer 2: a layer without sections

Its targets are stated here.

### An unnumbered subheading

*Needs:* Gamma §1.1.

### Dependencies

Delta §1.1; 1.5; Layer 2.
""",
            "Gamma": "# Roadmap: g\n\n### 1.1 G\n",
            "Delta": "# Roadmap: d\n\n### 1.1 D\n"})
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        items = self.items_of(root)
        assert items["Fam.1.1"]["needs"] == ["Alpha.Layer2"], items["Fam.1.1"]
        # its own *Needs:* line, the supplier and its own section in its Dependencies, not itself
        assert items["Alpha.Layer2"]["needs"] == ["Alpha.1.5", "Delta.1.1", "Gamma.1.1"], items["Alpha.Layer2"]

    def test_a_slug_comes_from_the_heading_not_from_how_it_is_cited(self) -> None:
        def family(needs: str) -> dict:
            return {"Fam": f"# Roadmap: f\n\n### 1.1 Cites alpha\n\n*Needs:* {needs}.\n",
                    "Alpha": "# Roadmap: alpha\n\n### 1.1 A result (A1.1)\n\n### 1.2 Another (A1.2)\n"}
        root = self.other_tree("slugs", family("Alpha §A1.1"))
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        items = self.items_of(root)
        assert sorted(s for s in items if s.startswith("Alpha.")) == ["Alpha.1.1"], sorted(items)
        assert items["Alpha.1.1"]["desc"] == "§1.1 [A1.1] A result", items["Alpha.1.1"]
        path = root / "umbrellas" / "GRH-targets.md"
        path.write_text(path.read_text(encoding="utf-8").replace("- [ ] `Alpha.1.1`", "- [x] `Alpha.1.1`"),
                        encoding="utf-8")
        readme = root / "TauCetiRoadmap" / "Fam" / "README.md"
        # the second form of citation, on the same dependency line: nothing is renamed or lost
        readme.write_text(family("Alpha §A1.1; see also Alpha §1.1")["Fam"], encoding="utf-8")
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "no longer an item" not in output, output
        items = self.items_of(root)
        assert items["Alpha.1.1"]["mark"] == "x" and sorted(items) == ["Alpha.1.1", "Fam.1.1"], items
        # citations added and removed elsewhere leave the slug of a unit that stays as it was
        for needs in ("Alpha §1.1", "Alpha §A1.2; Alpha §A1.1", "Alpha §1.2; Alpha §A1.1"):
            readme.write_text(family(needs)["Fam"], encoding="utf-8")
            code, output = self.run_script("--fix", root=root)
            assert code == 0 and "no longer an item" not in output, (needs, output)
            items = self.items_of(root)
            assert items["Alpha.1.1"]["mark"] == "x", (needs, items)
            assert not [s for s in items if s.startswith("Alpha.A")], (needs, sorted(items))

    def edit_list(self, change) -> None:
        path = self.root / "umbrellas" / "GRH-targets.md"
        old = path.read_text(encoding="utf-8")
        new = change(old)
        assert new != old, "the edit did not apply"
        path.write_text(new, encoding="utf-8")

    def test_marks_and_recorded_clauses_survive_regeneration(self) -> None:
        self.fix()
        self.edit_list(lambda t: t.replace("- [ ] `Alpha.2.1`", "- [x] `Alpha.2.1`")
                       .replace("- [ ] `Alpha.2.2`", "- [~] `Alpha.2.2`"))
        code, output = self.run_script()
        assert code == 0, output                                  # a change that only ticks passes
        # a recorded clause written after `needs:` is moved before it, and kept
        self.edit_list(lambda t: re.sub(r"(- \[ \] `Alpha\.2\.3` — .*)\)$", r"\1; partial: #12, #34)", t, flags=re.M))
        code, output = self.run_script()
        assert code == 1, output
        self.fix()
        first = (self.root / "umbrellas" / "GRH-targets.md").read_bytes()
        self.fix()
        assert (self.root / "umbrellas" / "GRH-targets.md").read_bytes() == first
        items = self.items()
        assert items["Alpha.2.1"]["mark"] == "x" and items["Alpha.2.2"]["mark"] == "~", items["Alpha.2.1"]
        assert re.fullmatch(r"serves: FamOne; partial: #12, #34; fp: [0-9a-f]{12}; needs: none",
                            items["Alpha.2.3"]["clauses"]), items["Alpha.2.3"]
        code, output = self.run_script()
        assert code == 0, output

    def test_a_vanished_ticked_slug_is_reported(self) -> None:
        self.fix()
        self.edit_list(lambda t: t.replace("## Delta\n", "## Delta\n- [x] `Delta.7.7` — gone (needs: none)\n"))
        code, output = self.run_script()
        assert code == 1 and "Delta.7.7 [x] is no longer an item" in output, output
        code, output = self.run_script("--fix")
        assert code == 0 and "Delta.7.7 [x] is no longer an item" in output, output
        assert "Delta.7.7" not in (self.root / "umbrellas" / "GRH-targets.md").read_text(encoding="utf-8")

    def test_check_mode_fails_on_a_hand_changed_needs(self) -> None:
        self.fix()
        self.edit_list(lambda t: re.sub(r"(- \[ \] `Gamma\.2\.1` — .*)needs: none\)$", r"\1needs: Gamma.1.1)", t,
                                        flags=re.M))
        code, output = self.run_script()
        assert code == 1 and "GRH-targets.md: differs" in output, output

    def test_section_ids_with_a_colon(self) -> None:
        colon = self.root / "colon"
        self.tree(colon, {
            "Fam": """# Roadmap: uses colon ids

### 1.1 A citation and a range

*Needs:* Colon §X.0:beta.1; Colon §§X.0:alpha.1–X.0:alpha.2.

### 1.2 A layer with a colon id

*Needs:* Colon Layer X.0:beta.

## Layer 3: An ordinary layer, whose colon ends the id

### 3.1 Untouched
""",
            "Colon": """# Roadmap: colon ids

## Layer X.0:alpha: Alpha

### X.0:alpha.1 First

### X.0:alpha.2 Second

## Layer X.0:beta: Beta

### X.0:beta.1 Third

### X.0:beta.2 Fourth

*Needs:* X.0:alpha.1.
"""})
        code, output = self.run_script("--fix", root=colon)
        assert code == 0, output
        self.root, saved = colon, self.root
        try:
            items = self.items()
            umbrella = tomllib.loads((colon / "umbrellas" / "GRH.toml").read_text(encoding="utf-8"))
        finally:
            self.root = saved
        assert sorted(s for s in items if s.startswith("Colon.")) == [
            "Colon.X.0-alpha.1", "Colon.X.0-alpha.2", "Colon.X.0-beta.1", "Colon.X.0-beta.2"], sorted(items)
        assert items["Colon.X.0-alpha.1"]["desc"] == "§X.0:alpha.1 First", items["Colon.X.0-alpha.1"]
        assert items["Fam.1.1"]["needs"] == ["Colon.X.0-alpha.1", "Colon.X.0-alpha.2", "Colon.X.0-beta.1"], \
            items["Fam.1.1"]
        assert items["Fam.1.2"]["needs"] == ["Colon.X.0-beta.1", "Colon.X.0-beta.2"], items["Fam.1.2"]
        assert items["Colon.X.0-beta.2"]["needs"] == ["Colon.X.0-alpha.1"], items["Colon.X.0-beta.2"]
        assert "Fam.3.1" in items and "Fam.Layer3" not in items
        sections = {a["name"]: a.get("sections") for a in umbrella["area"]}
        assert sections["Colon"] == ["§X.0:alpha.1", "§X.0:alpha.2", "§X.0:beta.1", "§X.0:beta.2"], sections

    def test_a_leading_id_that_is_not_unique_takes_the_alias(self) -> None:
        root = self.other_tree("restart", {
            "Fam": "# Roadmap: f\n\n### 1.1 Cites both\n\n*Needs:* Alpha §1.1; Alpha §B1.1.\n",
            "Alpha": "# Roadmap: alpha\n\n## Layer A: first\n\n### 1.1 First\n\n## Layer B: second\n\n"
                     "### 1.1 Second (B1.1)\n"})
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        items = self.items_of(root)
        assert items["Fam.1.1"]["needs"] == ["Alpha.1.1", "Alpha.B1.1"], items["Fam.1.1"]
        assert items["Alpha.B1.1"]["desc"] == "§B1.1 Second", items["Alpha.B1.1"]

    def test_local_references_resume_after_an_outside_name(self) -> None:
        root = self.other_tree("stretches", {
            "Fam": """# Roadmap: f

### 1.2 A section

### 1.3 Needs across sentences

*Needs:* Mathlib open subgroups. §1.2 and Layer 3; Alpha §2.1, 2.2. Layer 4.

## Layer 3: a layer without sections

Text.

## Layer 4: another

Text.

## Layer 6: the supplier

Text.

## Layer 7: after a sentence about Mathlib

Text.

### Dependencies

Mathlib: `Nat.add`. Layer 6 (the supplier).

## Layer 8: an aside that runs over a line break

Text.

### Dependencies

Tau Ceti `TauCeti.Foo` (an aside that
runs over a line break). Layer 6.

## Layer 9: a parenthesis left open

Text.

### Dependencies

Mathlib (left open. Layer 4.

## Layer 10: e.g. is no boundary

Text.

### Dependencies

Mathlib, e.g. Layer 6.
""",
            "Alpha": "# Roadmap: alpha\n\n### 2.1 A\n\n### 2.2 B\n"})
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        items = self.items_of(root)
        assert items["Fam.Layer7"]["needs"] == ["Fam.Layer6"], items["Fam.Layer7"]
        assert items["Fam.1.3"]["needs"] == ["Alpha.2.1", "Alpha.2.2", "Fam.1.2", "Fam.Layer3", "Fam.Layer4"], \
            items["Fam.1.3"]
        assert items["Fam.Layer8"]["needs"] == ["Fam.Layer6"], items["Fam.Layer8"]
        assert items["Fam.Layer9"]["needs"] == ["Fam.Layer4"], items["Fam.Layer9"]
        assert items["Fam.Layer10"]["needs"] == [], items["Fam.Layer10"]
        code, output = self.run_script("--stats", root=root)
        assert "Fam §2.1" not in output and "Fam §2.2" not in output, output     # Alpha's, not local

    def test_a_clause_that_negates_or_names_a_consumer_creates_no_need(self) -> None:
        root = self.other_tree("asides", {
            "Fam": """# Roadmap: f

### 4.4 Four

### 4.5 Five

*Needs:* §4.8.

### 4.6 These count

*Needs:* Mathlib groups. Alpha Layer 11 for the reciprocity map; Beta §9.2 supplies the Minkowski bound.

### 4.7 A consumer phrase

*Needs:* Mathlib groups; used by §§4.4 and 4.5.

### 4.8 A consumer verb

*Needs:* Mathlib groups. §4.5 consumes it.

## Layer 0: base

Text.

## Layer 1: a negation

Text.

### Dependencies

Mathlib `Nat.add`. Layer 0 is not needed.
""",
            "Alpha": "# Roadmap: alpha\n\n## Layer 11: reciprocity\n\nText.\n",
            "Beta": "# Roadmap: beta\n\n### 9.2 Minkowski\n"})
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        items = self.items_of(root)
        assert items["Fam.4.5"]["needs"] == ["Fam.4.8"], items["Fam.4.5"]
        assert items["Fam.4.8"]["needs"] == [] and items["Fam.4.7"]["needs"] == [], items
        assert items["Fam.4.6"]["needs"] == ["Alpha.Layer11", "Beta.9.2"], items["Fam.4.6"]
        assert items["Fam.Layer1"]["needs"] == [], items["Fam.Layer1"]
        assert "> Dropped" not in (root / "umbrellas" / "GRH-targets.md").read_text(encoding="utf-8")
        code, output = self.run_script("--stats", root=root)
        assert "1 by a negation, 3 by a consumer cue" in output, output
        assert "negation: TauCetiRoadmap/Fam/README.md:31: Fam Layer 0 (cue: is not)" in output, output

    def test_cues_act_on_the_reference_they_govern(self) -> None:
        root = self.other_tree("governed", {
            "Fam": """# Roadmap: f

### 0.1 Kept despite a negation elsewhere

*Needs:* Mathlib groups. Alpha §0.18, the character prime number theorem without an exceptional-zero term.

### 0.2 A negation inside a description

*Needs:* Mathlib groups. Layer 8.1 `Z_p^d`-extensions in which no finite prime splits completely.

### 0.3 One counts, one is set aside

*Needs:* Mathlib groups. The complex projective-tensor construction of §0.12, without using §0.16's colimit theorem.

### 0.4 A negation after a comma

*Needs:* Mathlib groups. §§10.0–10.2, with the relevant amplitude established, not assumed at real dyadic places.

### 0.5 The raw-quotient comparisons

*Needs:* Mathlib groups. The raw-quotient comparisons use §4.4, whose construction needs only that coreflection
portion, not the transported adjunction.

### 0.6 Set aside by a negation

*Needs:* Mathlib groups. Layer 0 is not needed; no Layer 6 input is needed; it does not consume Layer 7's computation.

### 0.7 Set aside as consumers

*Needs:* Mathlib groups. Beta R0.9 and Gamma R3.6 consume this section and are not inputs to it.

### 0.8 Feeds

*Needs:* Mathlib groups. D0.16 feeds D0.22, and D0.23 feeds D0.24.

### 0.9 Used by

*Needs:* Mathlib groups. §0.12 supplies analytic categories, §0.16 supplies comparisons used by §4.4, and §10.0 states
the rest; the dévissage criterion is used by the proper comparison of §10.2.

### 0.11 Independently of

*Needs:* Mathlib groups. §0.12 for the analytic categories, independently of §0.16.

### 0.12 A

### 0.16 B

### 4.4 C

### 10.0 D

### 10.1 E

### 10.2 F

### D0.16 G

### D0.22 H

### D0.23 I

### D0.24 J

## Layer 0: base

Text.

## Layer 6: six

Text.

## Layer 7: seven

Text.

## Layer 8: eight

### 8.1 Extensions
""",
            "Alpha": "# Roadmap: alpha\n\n### 0.18 Prime number theorem\n",
            "Beta": "# Roadmap: beta\n\n### R0.9 Beta\n",
            "Gamma": "# Roadmap: gamma\n\n### R3.6 Gamma\n"})
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        items = self.items_of(root)

        def needs(slug):
            return items[slug]["needs"]
        assert needs("Fam.0.1") == ["Alpha.0.18"], needs("Fam.0.1")
        assert needs("Fam.0.2") == ["Fam.8.1"], needs("Fam.0.2")
        assert needs("Fam.0.3") == ["Fam.0.12"], needs("Fam.0.3")
        assert needs("Fam.0.4") == ["Fam.10.0", "Fam.10.1", "Fam.10.2"], needs("Fam.0.4")
        assert needs("Fam.0.5") == ["Fam.4.4"], needs("Fam.0.5")
        assert needs("Fam.0.6") == [] and needs("Fam.0.7") == [], items
        # D0.16 and D0.23 feed: they count; D0.22 and D0.24 are fed: set aside
        assert needs("Fam.0.8") == ["Fam.D0.16", "Fam.D0.23"], needs("Fam.0.8")
        # the suppliers before `used by` count; what follows it is set aside, up to a new statement
        assert needs("Fam.0.9") == ["Fam.0.12", "Fam.0.16", "Fam.10.0"], needs("Fam.0.9")
        assert needs("Fam.0.11") == ["Fam.0.12"], needs("Fam.0.11")

    def test_a_table_row_and_cell_are_boundaries(self) -> None:
        root = self.other_tree("table", {"Fam": """# Roadmap: f

### 1.2 B

### 1.3 C

## Layer 1: a layer whose Dependencies subsection is a table

Text.

### Dependencies

| From | Items |
| --- | --- |
| Mathlib | 1.2 |
| Tau Ceti | 1.3 |
"""})
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        # without the boundaries `Mathlib` would stop the reading of the rest of the table
        assert self.items_of(root)["Fam.Layer1"]["needs"] == ["Fam.1.2", "Fam.1.3"]

    def test_a_sentence_opener_is_not_a_name(self) -> None:
        root = self.other_tree("openers", {"Fam": """# Roadmap: f

### 1.1 Openers

*Needs:* Mathlib groups. The proof uses §1.2. For the case of a field, see Section 1.3. Within the layer, 1.4
uses 1.2. Mathlib also gives §1.4.

### 1.2 B

### 1.3 C

### 1.4 D
"""})
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        # `The`, `For` and `Within` open sentences, after which an id after a sign is read but a bare
        # one is not; `Mathlib` is an outside name and stops the reading
        assert self.items_of(root)["Fam.1.1"]["needs"] == ["Fam.1.2", "Fam.1.3"]

    def test_a_roadmap_named_in_words_before_a_sign_is_a_citation(self) -> None:
        words = """# Roadmap: words

## Layer 1: roadmaps named in words

### 1.1 A hyphen

*Needs:* Zeta-functions Layer 2.

### 1.2 Several words, lower case after the first, a line break inside the run and before the sign

*Needs:* Mathlib groups; Gamma delta
epsilon §2.1; Gamma Delta Epsilon
§2.2.

### 1.3 The longest run, and a suffix of a run that names no roadmap

*Needs:* Hyper zeta-functions Layer 1; Modular zeta-functions Layer 3.

### 1.4 No sign after the words

*Needs:* Gamma delta epsilon 2.3.

### 1.5 The README's own roadmap named in words

*Needs:* Fam words §1.1.

### 1.6 A section sign after a semicolon is the README's own

*Needs:* Alpha Beta Layer 3; §2.1.

### 1.7 A layer after a semicolon is the README's own

*Needs:* Alpha Beta §1.2; Layer 6.

### 1.8 An id that does not resolve, after a line break inside the run

*Needs:* Gamma delta
epsilon §9.9.

### 2.1 Local

## Layer 6: local, without sections

Text.
"""
        root = self.other_tree("words", {
            "Fam": "# Roadmap: f\n\n- [Words](FamWords/README.md)\n",
            "Fam/FamWords": words,
            "AlphaBeta": "# Roadmap: alpha beta\n\n### 1.2 A\n\n### 2.1 B\n\n## Layer 3: three\n\nText.\n\n"
                         "## Layer 6: six\n\nText.\n",
            "GammaDeltaEpsilon": "# Roadmap: gamma\n\n### 2.1 A\n\n### 2.2 B\n\n### 2.3 C\n",
            "ZetaFunctions": "# Roadmap: zeta\n\n## Layer 1: one\n\nText.\n\n## Layer 2: two\n\nText.\n\n"
                             "## Layer 3: three\n\nText.\n",
            "HyperZetaFunctions": "# Roadmap: hyper\n\n## Layer 1: one\n\nText.\n"})
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        items = self.items_of(root)

        def needs(slug):
            return items[f"FamWords.{slug}"]["needs"]
        assert needs("1.1") == ["ZetaFunctions.Layer2"], needs("1.1")
        assert needs("1.2") == ["GammaDeltaEpsilon.2.1", "GammaDeltaEpsilon.2.2"], needs("1.2")
        # `Hyper zeta-functions` names a roadmap; `Modular zeta-functions` does not, its suffix does
        assert needs("1.3") == ["HyperZetaFunctions.Layer1", "ZetaFunctions.Layer3"], needs("1.3")
        assert needs("1.4") == [] and "GammaDeltaEpsilon.2.3" not in items, needs("1.4")
        assert needs("1.5") == ["FamWords.1.1"], needs("1.5")
        assert needs("1.6") == ["AlphaBeta.Layer3", "FamWords.2.1"], needs("1.6")
        assert needs("1.7") == ["AlphaBeta.1.2", "FamWords.Layer6"], needs("1.7")
        assert needs("1.8") == [], needs("1.8")
        code, output = self.run_script("--stats", root=root)
        line = words.split("\n").index("epsilon §9.9.") + 1         # the line of the id, as written
        assert f"FamWords:{line}: GammaDeltaEpsilon §9.9: not in the README" in output, output

    def test_a_stated_need_outranks_an_inferred_one(self) -> None:
        root = self.other_tree("ranks", {"Fam": """# Roadmap: f

### 4.5 Five

*Needs:* §4.8.

### 4.8 Eight

*Needs:* Mathlib groups. §4.5 treats the pointed case.
"""})
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        items = self.items_of(root)
        # the need stated first is kept; the one in a later sentence closes the cycle and goes
        assert items["Fam.4.5"]["needs"] == ["Fam.4.8"] and items["Fam.4.8"]["needs"] == [], items
        text = (root / "umbrellas" / "GRH-targets.md").read_text(encoding="utf-8")
        assert "> Dropped to break a cycle: `Fam.4.8` needs `Fam.4.5`." in text, text

    def test_a_stated_need_on_a_later_unit_is_kept_when_it_closes_no_cycle(self) -> None:
        root = self.other_tree("retry", {"Fam": """# Roadmap: f

### 3.1 Three

*Needs:* 6.2, 6.4.

### 4.1 Four

### 5.1 Five

### 6.2 The region

*Needs:* 6.4.

### 6.4 The region for all

*Needs:* 3.1.
"""})
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        items = self.items_of(root)
        # 6.4 needs the earlier 3.1: kept first. Of the needs on a later unit, 6.2 needs 6.4 is the
        # nearest (3.1 is three units before 6.2) and closes no cycle: kept. The two needs of 3.1
        # would then each close one: dropped.
        assert items["Fam.6.4"]["needs"] == ["Fam.3.1"] and items["Fam.6.2"]["needs"] == ["Fam.6.4"], items
        assert items["Fam.3.1"]["needs"] == [], items
        text = (root / "umbrellas" / "GRH-targets.md").read_text(encoding="utf-8")
        assert text.count("> Dropped to break a cycle:") == 2, text
        # no dropped dependency could be put back on its own
        needs = {s: set(i["needs"]) for s, i in items.items()}

        def reach(a, b, seen=None):
            seen = seen or set()
            return a == b or any(reach(c, b, seen | {a}) for c in needs[a] if c not in seen)
        for u, v in (("Fam.3.1", "Fam.6.2"), ("Fam.3.1", "Fam.6.4")):
            assert reach(v, u), (u, v)

    def test_a_needs_paragraph_goes_on_past_a_wrapped_italic_title(self) -> None:
        # a wrapped line that opens with an italic title is part of the list; an italic label
        # with a colon (`*Source:*`) opening a line ends the paragraph
        root = self.other_tree("wrapped", {
            "Fam": "# Roadmap: f\n\n- [Wrapped](FamWrapped/README.md)\n",
            "Fam/FamWrapped": """# Roadmap: wrapped

### 1.1 A list wrapped before an italic title

*Needs:* Alpha §1.2 (*Base* and
*Base, once more*); Gamma §2.1.
*Source:* Gamma §1.1.
""",
            **{k: SUPPLIERS[k] for k in ("Alpha", "Gamma", "Delta")}})
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        needs = self.items_of(root)["FamWrapped.1.1"]["needs"]
        assert needs == ["Alpha.1.2", "Gamma.2.1"], needs

    def test_a_list_goes_on_after_a_parenthetical_and_a_line_break(self) -> None:
        root = self.other_tree("aside", {
            "Fam": "# Roadmap: f\n\n- [Aside](FamAside/README.md)\n",
            "Fam/FamAside": """# Roadmap: aside

### 1.1 Titles in parentheses between the ids of one list

*Needs:* Alpha §2.1 (*First*), 2.2 (*Second*) and 2.3.

### 1.2 A list wrapped before its `and`

*Needs:* Alpha §§2.1, 2.2
and 2.3.

### 1.3 A title attached to an id, over a line break

*Needs:* Alpha §§2.1(*First
part*), 2.2 and 2.3.

### 1.4 An `and` that opens a quote ends the list

*Needs:* Alpha §§2.1
> and 2.2.
""",
            **{k: SUPPLIERS[k] for k in ("Alpha", "Gamma", "Delta")}})
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        items = self.items_of(root)
        for slug in ("FamAside.1.1", "FamAside.1.2", "FamAside.1.3"):
            assert items[slug]["needs"] == ["Alpha.2.1", "Alpha.2.2", "Alpha.2.3"], (slug, items[slug])
        assert items["FamAside.1.4"]["needs"] == ["Alpha.2.1"], items["FamAside.1.4"]

    def test_own_ids_past_titles_in_parentheses_and_code_font(self) -> None:
        forms = """# Roadmap: forms

## Layer 1: base

### 1.1 Base
### 1.2 Second base

## Layer 2: forms of a need

### 2.1 An own id after an italic title

*Needs:* *The Base Construction*, §1.1.

### 2.2 Stars in mathematics open no title

*Needs:* §1.1 for MU_*MU; §1.2 for P_*.

### 2.3 Parentheses that name only ids

*Needs:* *Base* (§1.1); *Second* (1.2).

### 2.4 A parenthesis with words is an aside

*Needs:* Alpha §2.1 (built as in 1.2).

### 2.5 An id in code font, and a Lean name

*Needs:* `1.2`; `Nat.card` is a Lean name.

### 2.6 A comma between a name and an id without a dot

*Needs:* Epsilon, E1.

### 2.7 A bare id that names a layer is the layer

*Needs:* Pi P1.
"""
        pi = """# Roadmap: pi

## Internal dependencies

#### P1

A table of the layer's internal needs.

## Layer P1: one

### P1.1 First
### P1.2 Second
"""
        root = self.other_tree("forms", {
            "Fam": "# Roadmap: f\n\n- [Forms](FamForms/README.md)\n",
            "Fam/FamForms": forms,
            "Pi": pi,
            "Epsilon": "# Roadmap: epsilon\n\n### E1 An undotted id\n",
            **{k: SUPPLIERS[k] for k in ("Alpha", "Gamma", "Delta", "Group", "Group/Beta")}})
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        items = self.items_of(root)

        def needs(slug):
            return set(items[f"FamForms.{slug}"]["needs"])
        assert needs("2.1") == {"FamForms.1.1"}, needs("2.1")
        assert needs("2.2") == {"FamForms.1.1", "FamForms.1.2"}, needs("2.2")
        assert needs("2.3") == {"FamForms.1.1", "FamForms.1.2"}, needs("2.3")
        assert needs("2.4") == {"Alpha.2.1"}, needs("2.4")
        assert needs("2.5") == {"FamForms.1.2"}, needs("2.5")
        assert needs("2.6") == {"Epsilon.E1"}, needs("2.6")
        assert needs("2.7") == {"Pi.P1.1", "Pi.P1.2"}, needs("2.7")
        assert "Pi.P1" not in items, sorted(items)

    def test_slugs_that_would_collide_stop_the_generator(self) -> None:
        clash = self.root / "clash"
        # `Aα1` loses its `α` in a slug and would become the slug of `A1`
        self.tree(clash, {"Fam": "# Roadmap: clash\n\n### A1 First\n### Aα1 Second\n"})
        code, output = self.run_script("--fix", root=clash)
        assert code == 1 and "two items would be named Fam.A1" in output, output

    def test_validation_names_what_stops_the_generator_whatever_the_base_holds(self) -> None:
        # nothing after what stops the generator is read, so `--validate` names it and fails, as the check does, with
        # no base, against a base without it and against one with it. A base that stops the generator cannot be
        # compared with: every error of a tree that does not stop is named, after a line saying why, even one that
        # the base's README holds as well; a tree without an error passes, and the base is not read
        clash, plain, both = self.root / "clash", self.root / "clash-plain", self.root / "clash-both"
        self.tree(clash, {"Fam": "# Roadmap: clash\n\n### A1 First\n### Aα1 Second\n"})
        self.tree(plain, {"Fam": "# Roadmap: clash\n\n### A1 First\n"})
        self.tree(both, {"Fam": "# Roadmap: clash\n\nAn overview.\n\n### A1 First\n### Aα1 Second\n"})
        for args in ((), ("--base", str(plain)), ("--base", str(both))):
            code, output = self.run_script("--validate", *args, root=clash)
            assert code == 1 and "error: two items would be named Fam.A1: TauCetiRoadmap/Fam/README.md:3 and " \
                                 "TauCetiRoadmap/Fam/README.md:4" in output, (args, output)
            assert "nothing after it is checked" in output, (args, output)
        unread = route_family(self.validation_route("1.1; the objects of FamRoute's §2.1.", "1.1."))
        stopped, root, clean = self.root / "stopped", self.root / "unread", self.root / "clean"
        self.tree(stopped, unread, EXCLUDING + "exclude_layers = []\n")       # a key twice: the file does not parse
        self.tree(root, unread, EXCLUDING)
        self.tree(clean, route_family(self.validation_route("1.1.", "1.1.")), EXCLUDING)
        code, output = self.run_script("--validate", "--base", str(stopped), root=root)
        assert code == 1 and f"The tree at {stopped.resolve()} cannot be compared with, since the generator stops on " \
                             "it: umbrellas/GRH.toml does not parse" in output and \
            "README.md:11: names FamRoute §2.1" in output and "\n1 error(s) that the check" in output, output
        code, output = self.run_script("--validate", "--base", str(stopped), root=clean)
        assert code == 0 and "cannot be compared" not in output, output

    def excluding_tree(self, name: str, umbrella: str = EXCLUDING, **family) -> pathlib.Path:
        root = self.root / name
        self.tree(root, comparison_family(**family), umbrella)
        return root

    def test_an_excluded_layer_is_outside_the_goal(self) -> None:
        root = self.excluding_tree("excluded")
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        items = self.items_of(root)
        route = sorted(s for s in items if s.startswith("FamRoute."))
        # the layers titled `COMPARISON` after a colon, a dash or a full stop, and every unit in them,
        # are no items; the title in lower case is another title
        assert route == ["FamRoute.1.1", "FamRoute.1.2", "FamRoute.2.1", "FamRoute.6.1"], route
        code, output = self.run_script(root=root)
        assert code == 0 and "Umbrellas in sync" in output, output
        text = (root / "umbrellas" / "GRH.toml").read_text(encoding="utf-8")
        umbrella = tomllib.loads(text)
        assert umbrella["exclude_layers"] == [COMPARISON], umbrella       # written by hand, kept
        # the header says what `--roadmap-only` alone does, names the target list alone, which keeps new
        # authoring to the items, and with the umbrella, and says what the umbrella adds; it says that
        # `--roadmap-only` alone still takes the excluded layers of the root, and that finishing the list
        # establishes the goal but need not complete every roadmap of the members
        assert "With `--roadmap-only GRH` alone the worker authors in a member it draws, preferring the targets of " \
               "its `sections`." in comment_text(text), text
        assert "#   tauceti work --roadmap-targets umbrellas/GRH-targets.md" in text.splitlines(), text
        assert INVOCATION in text.splitlines(), text
        assert "The target list alone keeps new authoring to its items: a round takes an open item of the list " \
               "whose needs are done, and when the list offers none, it authors nothing:" in comment_text(text), text
        assert "Adding `--roadmap-only GRH` takes the items only from the members that exist as roadmap areas, " \
               "scopes the maintenance of open pull requests to the members, as `--roadmap-only` does to an area, " \
               "and names the umbrella and its description in the agent's prompt:" in comment_text(text), text
        assert "Finishing the target list establishes the goal. It need not complete every roadmap of the members: " \
               "a unit of a member that the goal does not need, such as one of a layer that `exclude_layers` sets " \
               "outside the goal, is no item of the list." in comment_text(text), text
        assert "A layer under TauCetiRoadmap/Fam/ whose heading's title is one of `exclude_layers` is outside the " \
               "goal with every unit in it that the goal does not need, and what those need is not followed; a unit " \
               "of such a layer that a unit of the goal needs is in the goal, with what it needs." \
               in comment_text(text), text
        assert "with `--roadmap-only` alone all of it is in scope, the layers that `exclude_layers` sets " \
               "outside the goal included, though of their units only those the goal needs are items of the " \
               "target list." \
               in comment_text(text), text
        code, output = self.run_script("--stats", root=root)
        assert "layers outside the goal (exclude_layers): 3 in 1 roadmaps, standing for 4 items, of which 0 are in " \
               "the goal because the goal needs them; needs of them from the goal, followed: 0" in output, output

    def test_what_an_excluded_layer_needs_is_not_followed(self) -> None:
        root = self.excluding_tree("unfollowed")
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        items = self.items_of(root)
        # needed only by the excluded units: not in the goal, and Zeta is no member
        for slug in ("Zeta.1.1", "Alpha.Layer5", "Gamma.3.2", "Gamma.3.3", "Delta.1.1"):
            assert slug not in items, (slug, sorted(items))
        umbrella = tomllib.loads((root / "umbrellas" / "GRH.toml").read_text(encoding="utf-8"))
        assert "Zeta" not in [a["name"] for a in umbrella["area"]], umbrella["area"]
        # the route's own needs are followed as before; a paragraph in standard terms that names the
        # excluded sections is prose, no need and no error
        assert items["FamRoute.1.1"]["needs"] == ["Alpha.1.2"], items["FamRoute.1.1"]
        for slug in ("Alpha.1.2", "Gamma.1.1", "Gamma.2.1"):
            assert slug in items, (slug, sorted(items))

    def test_a_need_of_an_excluded_unit_is_followed(self) -> None:
        # a need of a unit of an excluded layer, by its id or by the layer, is followed: the unit is an item
        # of the goal, what it needs is followed (Zeta, Gamma §3.2, Delta, and §3.1 of its own layer), `--fix`
        # and the check pass, and `--stats` lists each such need; Layer 5, which nothing needs, stays outside
        root = self.excluding_tree("needs-excluded", route_needs="3.1",
                                   other="FamRoute §3.2; FamRoute Layer 4; Alpha §1.2")
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        items = self.items_of(root)
        assert items["FamRoute.1.2"]["needs"] == ["FamRoute.1.1", "FamRoute.3.1"], items["FamRoute.1.2"]
        assert items["FamOther.1.1"]["needs"] == ["Alpha.1.2", "FamRoute.3.2", "FamRoute.4.1"], items["FamOther.1.1"]
        assert items["FamRoute.3.1"]["needs"] == ["Alpha.Layer5", "Zeta.1.1", "FamRoute.1.1"], items["FamRoute.3.1"]
        assert items["FamRoute.3.2"]["needs"] == ["Gamma.3.2", "FamRoute.3.1"], items["FamRoute.3.2"]
        assert items["FamRoute.3.2"]["serves"] == "FamOther", items["FamRoute.3.2"]
        assert items["FamRoute.4.1"]["needs"] == ["Delta.1.1"], items["FamRoute.4.1"]
        assert "FamRoute.Layer5" not in items, sorted(items)
        umbrella = tomllib.loads((root / "umbrellas" / "GRH.toml").read_text(encoding="utf-8"))
        assert "Zeta" in [a["name"] for a in umbrella["area"]], umbrella["area"]
        expected = [
            f"FamRoute/README.md:13: FamRoute.1.2 needs FamRoute §3.1 (*Needs:*), in FamRoute Layer 3 ({COMPARISON})\n",
            f"FamOther/README.md:5: FamOther.1.1 needs FamRoute §3.2, in FamRoute Layer 3 ({COMPARISON})\n",
            f"FamOther/README.md:5: FamOther.1.1 needs FamRoute Layer 4, in FamRoute Layer 4 ({COMPARISON})\n",
            f"FamRoute/README.md:29: FamRoute.3.2 needs FamRoute §3.1 (*Needs:*), in FamRoute Layer 3 ({COMPARISON})\n",
        ]
        code, output = self.run_script(root=root)
        assert code == 0 and "Umbrellas in sync" in output, output
        assert not any(line.strip() in output for line in expected), output
        code, output = self.run_script("--stats", root=root)
        assert "standing for 4 items, of which 3 are in the goal because the goal needs them; needs of them from " \
               "the goal, followed: 4\n" in output, output
        for line in expected:
            assert "    followed: TauCetiRoadmap/Fam/" + line in output, (line, output)
        # an excluded layer without sections, named, is an item of the goal that needs what its lines name
        root = self.excluding_tree("needs-excluded-layer", other="FamRoute Layer 5")
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        items = self.items_of(root)
        assert items["FamOther.1.1"]["needs"] == ["FamRoute.Layer5"], items["FamOther.1.1"]
        assert items["FamRoute.Layer5"]["needs"] == ["Gamma.3.3"], items["FamRoute.Layer5"]

    def followed_tree(self, name: str, umbrella: str = EXCLUDING, **needs) -> pathlib.Path:
        root = self.root / name
        self.tree(root, followed_family(**needs), umbrella)
        return root

    def test_a_needed_unit_of_an_excluded_layer_is_an_item_of_the_goal(self) -> None:
        # FamOther.1.1 needs FamRoute §2.3: 2.3 is an item of the goal, in the root's area, serving FamOther,
        # with what it needs (Gamma §3.2), and `--fix` and the check pass; the other units of both comparison
        # layers, which nothing needs, stay outside, and so does what only they need
        root = self.followed_tree("followed", other_needs="Alpha §1.2; FamRoute §2.3")
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        items = self.items_of(root)
        assert items["FamOther.1.1"]["needs"] == ["Alpha.1.2", "FamRoute.2.3"], items["FamOther.1.1"]
        assert (items["FamRoute.2.3"]["area"], items["FamRoute.2.3"]["serves"], items["FamRoute.2.3"]["needs"]) == \
            ("Fam", "FamOther", ["Gamma.3.2"]), items["FamRoute.2.3"]
        assert "Gamma.3.2" in items, sorted(items)
        outside = ("FamRoute.2.1", "FamRoute.2.2", "FamRoute.2.4", "FamOther.3.1", "FamOther.3.2", "Zeta.1.1",
                   "Gamma.2.1", "Gamma.3.3", "Beta.A5.3")
        assert not [s for s in outside if s in items], sorted(items)
        umbrella = tomllib.loads((root / "umbrellas" / "GRH.toml").read_text(encoding="utf-8"))
        assert [a["name"] for a in umbrella["area"]] == ["Fam", "Alpha", "Gamma"], umbrella["area"]
        code, output = self.run_script(root=root)
        assert code == 0 and "Umbrellas in sync" in output, output

    def test_a_followed_unit_brings_in_what_it_needs(self) -> None:
        # the route's 1.2 needs §2.1, which needs FamOther's §3.1, a unit of another excluded layer, and Zeta
        # §1.1: all three join the goal, and so does what §3.1 needs (Gamma §2.1); 2.2, 2.3, 2.4 and 3.2,
        # which nothing needs, stay outside, with what only they need
        root = self.followed_tree("chain", route_needs="§2.1")
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        items = self.items_of(root)
        assert items["FamRoute.1.2"]["needs"] == ["FamRoute.1.1", "FamRoute.2.1"], items["FamRoute.1.2"]
        assert items["FamRoute.2.1"]["needs"] == ["Zeta.1.1", "FamOther.3.1", "FamRoute.1.1"], items["FamRoute.2.1"]
        assert (items["FamOther.3.1"]["serves"], items["FamOther.3.1"]["needs"]) == ("FamRoute", ["Gamma.2.1"]), \
            items["FamOther.3.1"]
        assert "Zeta.1.1" in items and "Gamma.2.1" in items, sorted(items)
        outside = ("FamRoute.2.2", "FamRoute.2.3", "FamRoute.2.4", "FamOther.3.2", "Gamma.3.2", "Gamma.3.3",
                   "Beta.A5.3")
        assert not [s for s in outside if s in items], sorted(items)
        umbrella = tomllib.loads((root / "umbrellas" / "GRH.toml").read_text(encoding="utf-8"))
        assert [a["name"] for a in umbrella["area"]] == ["Fam", "Alpha", "Gamma", "Zeta"], umbrella["area"]
        code, output = self.run_script(root=root)
        assert code == 0 and "Umbrellas in sync" in output, output

    def test_stats_lists_each_need_that_is_followed(self) -> None:
        # under the line on the layers outside the goal, which counts their items in the goal because the goal
        # needs them, one line per need: the place, the unit that needs, the reference, the layer and its title;
        # information, not an error, and the net is quiet
        root = self.followed_tree("chain-stats", route_needs="§2.1")
        self.run_script("--fix", root=root)
        code, stats = self.run_script("--stats", root=root)
        assert code == 0, stats
        block = (f"  layers outside the goal (exclude_layers): 2 in 2 roadmaps, standing for 6 items, of which 2 are "
                 f"in the goal because the goal needs them; needs of them from the goal, followed: 2\n"
                 f"    TauCetiRoadmap/Fam/FamOther/README.md:9: Layer 3: {COMPARISON}\n"
                 f"    TauCetiRoadmap/Fam/FamRoute/README.md:13: Layer 2: {COMPARISON}\n"
                 f"    followed: TauCetiRoadmap/Fam/FamRoute/README.md:11: FamRoute.1.2 needs FamRoute §2.1 "
                 f"(*Needs:*), in FamRoute Layer 2 ({COMPARISON})\n"
                 f"    followed: TauCetiRoadmap/Fam/FamRoute/README.md:17: FamRoute.2.1 needs FamOther §3.1, in "
                 f"FamOther Layer 3 ({COMPARISON})\n"
                 f"  names of units of layers that `exclude_layers` names in a statement of dependency, in a form "
                 f"that is not read (errors): 0\n")
        assert block in stats and "error:" not in stats, stats
        # with nothing followed, the line counts none and no line follows the layers
        root = self.followed_tree("unfollowed-stats")
        self.run_script("--fix", root=root)
        code, stats = self.run_script("--stats", root=root)
        assert "standing for 6 items, of which 0 are in the goal because the goal needs them; needs of them from the " \
               "goal, followed: 0\n" in stats and "followed: Tau" not in stats, stats

    def test_a_followed_unit_without_a_needs_line_takes_its_layers_dependencies(self) -> None:
        # §2.4 has no *Needs:* line: followed, it needs what the Dependencies subsection of its layer cites (Beta
        # A5.3), as any section does, and as it does when the layer is in the goal, under an umbrella without the key
        for umbrella in (EXCLUDING, UMBRELLA):
            root = self.followed_tree(f"no-needs-line{len(umbrella)}", umbrella, other_needs="FamRoute §2.4")
            code, output = self.run_script("--fix", root=root)
            assert code == 0 and "error" not in output, output
            items = self.items_of(root)
            assert items["FamOther.1.1"]["needs"] == ["FamRoute.2.4"], (umbrella, items["FamOther.1.1"])
            assert items["FamRoute.2.4"]["needs"] == ["Beta.A5.3"], (umbrella, items["FamRoute.2.4"])
            assert items["Beta.A5.3"]["area"] == "Group", (umbrella, items["Beta.A5.3"])

    def test_a_lettered_excluded_layer_named_as_a_whole_brings_in_each_of_its_units(self) -> None:
        # Layer A, excluded, holds A.1 and A.2: `Layer A`, in its roadmap and after `FamRoute` in another, is a need
        # of both, as `§A.1 and §A.2` is, with the same files; A.2's need of Layer A, the layer it is in, is
        # ignored, its need of A.1 is followed; `--stats` lists the three needs
        written = []
        for i, (local, other) in enumerate((("Layer A", "FamRoute Layer A"), ("§A.1; §A.2", "FamRoute §A.1 and §A.2"))):
            family = lettered_family(local, other)
            family["Fam/FamRoute"] = family["Fam/FamRoute"].replace(
                "## Layer B: the route", "### A.2 A second standard object\n\n*Needs:* A.1; Layer A.\n\n"
                                         "## Layer B: the route")
            root = self.root / f"lettered-whole{i}"
            self.tree(root, family, EXCLUDING)
            code, output = self.run_script("--fix", root=root)
            assert code == 0 and "error" not in output, (local, output)
            items = self.items_of(root)
            both = ["FamRoute.A.1", "FamRoute.A.2"]
            assert items["FamRoute.B.2"]["needs"] == items["FamOther.1.1"]["needs"] == both, (local, items)
            assert items["FamRoute.A.2"]["needs"] == ["FamRoute.A.1"], (local, items)
            assert items["FamRoute.A.1"]["needs"] == ["Zeta.1.1"], (local, items)
            code, stats = self.run_script("--stats", root=root)
            assert "of which 2 are in the goal because the goal needs them" in stats, (local, stats)
            assert "1 of a unit on the layer it is in, ignored" in stats, (local, stats)
            if i == 0:
                assert sorted(FOLLOWED_LINE.findall(stats)) == [("FamOther.1.1", "A"), ("FamRoute.A.2", "A"),
                                                                ("FamRoute.B.2", "A")], stats
                assert "FamRoute.B.2 needs FamRoute Layer A (*Needs:*), in FamRoute Layer A" in stats, stats
            written.append(self.files_of(root))
        assert written[0] == written[1]

    def test_a_cue_sets_a_need_of_an_excluded_unit_aside(self) -> None:
        # a negation or a consumer cue sets a reference to a unit of an excluded layer aside as it does any
        # reference: nothing joins, and the files are those of the tree without the references
        root = self.followed_tree("cued", route_needs="no §2.1 input",
                                  other_needs="Alpha §1.2; FamRoute §2.3 consumes it")
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        code, stats = self.run_script("--stats", root=root)
        assert "of which 0 are in the goal because the goal needs them; needs of them from the goal, followed: 0\n" \
               in stats, stats
        assert "references set aside, creating no need: 1 by a negation, 1 by a consumer cue" in stats, stats
        plain = self.followed_tree("uncued")
        self.run_script("--fix", root=plain)
        assert self.files_of(root) == self.files_of(plain)

    def test_the_net_warns_on_the_statements_of_a_followed_unit(self) -> None:
        # the net still fails on a unit of an excluded layer that a statement outside every excluded layer names in
        # a form the reader does not read: `--fix` (which writes the files, without the need) and the check exit 1.
        # In the statement of a unit that joins the goal (2.2, which the route's 1.2 needs), which lies inside an
        # excluded layer, the same finding is a warning: `--stats` lists it, the check and `--fix` print one line,
        # and both exit 0; the same statement of a unit outside the goal is not looked at
        root = self.followed_tree("unread", other_needs="Alpha §1.2; the objects of FamRoute's §2.3")
        code, output = self.run_script("--fix", root=root)
        assert code == 1 and "FamOther/README.md:7: names FamRoute §2.3, a unit of a layer that `exclude_layers` " \
                             "names, in a form that is not read" in output, output
        assert "FamRoute.2.3" not in self.items_of(root), sorted(self.items_of(root))
        code, output = self.run_script(root=root)
        assert code == 1 and "in a form the generator does not read" in output and "out of sync" not in output, output
        for route_needs, warned in (("§2.2", True), ("Mathlib groups", False)):
            family = followed_family(route_needs=route_needs)
            family["Fam/FamRoute"] = family["Fam/FamRoute"].replace(
                "*Needs:* 2.1.\n", "*Needs:* 2.1; the objects of FamOther's §3.2.\n")
            root = self.root / f"unread-inside{warned}"
            self.tree(root, family, EXCLUDING)
            code, output = self.run_script("--fix", root=root)
            assert code == 0 and "error" not in output, (route_needs, output)
            assert ("warning: 1 name(s) of a unit of a layer that `exclude_layers` names" in output) == warned, output
            code, check = self.run_script(root=root)
            assert code == 0 and "Umbrellas in sync" in check and ("warning: 1 name(s)" in check) == warned, check
            _code, stats = self.run_script("--stats", root=root)
            line = "    warning: umbrellas/GRH.toml: TauCetiRoadmap/Fam/FamRoute/README.md:21: names FamOther §3.2, " \
                   "a unit"
            assert (line in stats) == warned and ("(warnings): 1\n" in stats) == warned, stats
            assert "in a form that is not read (errors): 0" in stats, stats
            if warned:
                assert self.items_of(root)["FamRoute.2.2"]["needs"] == ["FamRoute.2.1"], self.items_of(root)

    def minimal(self, name: str, route: str, umbrella: str = EXCLUDING, **more) -> tuple[int, str, dict, str]:
        """`--fix`, then `--stats`, on a tree of `route_family`: the exit status and the output of `--fix`, the
        items, the output of `--stats`."""
        root = self.root / name
        self.tree(root, route_family(route, **more), umbrella)
        code, output = self.run_script("--fix", root=root)
        _code, stats = self.run_script("--stats", root=root)
        return code, output, self.items_of(root), stats

    def other_family(self) -> dict:
        """FamOther, whose excluded Layer 8 holds 8.1, needing Zeta §1.1, linked after FamRoute (for `minimal`)."""
        return {"Fam": "# Roadmap: f\n\n- [Route](FamRoute/README.md)\n- [Other](FamOther/README.md)\n",
                "Fam/FamOther": f"# Roadmap: other\n\n## Layer 1: other route\n\n### 1.1 Other base\n\n*Needs:* "
                                f"Alpha §1.1.\n\n## Layer 8: {COMPARISON}\n\n### 8.1 Other comparison\n\n"
                                f"*Needs:* Zeta §1.1.\n",
                "Zeta": "# Roadmap: zeta\n\n### 1.1 Zeta base\n"}

    def test_a_statement_inside_an_excluded_layer_that_no_unit_of_the_goal_reads_is_not_looked_at(self) -> None:
        # the Dependencies subsection of the excluded Layer 2 cites FamOther §8.1 in a plain form; 2.1, in the goal,
        # has a line of its own and does not read it, and 2.2, which would, is outside the goal: nothing is said, and
        # nothing fails. With 2.2 in the goal as well, it reads the citation, which is followed
        route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; §2.1.

## Layer 2: {COMPARISON}

### Dependencies

Beta §1.1; FamOther §8.1.

### 2.1 With a line of its own

*Needs:* Alpha §1.1.

### 2.2 Without a line, needed by nothing

The comparison map.
"""
        for name, text in (("one", route), ("both", route.replace("; §2.1.", "; §2.1; §2.2."))):
            code, output, items, stats = self.minimal(f"deps-unread-{name}", text, **self.other_family())
            assert code == 0 and "error" not in output and "warning" not in output + stats, (name, output, stats)
            code, check = self.run_script(root=self.root / f"deps-unread-{name}")
            assert code == 0 and "Umbrellas in sync" in check, (name, check)
            if name == "both":
                assert items["FamRoute.2.2"]["needs"] == ["Beta.1.1", "FamOther.8.1"], items

    def test_an_unread_name_in_what_a_followed_unit_reads_inside_is_a_warning(self) -> None:
        # the followed 2.1 has no *Needs:* line and reads the Dependencies subsection under 2.2, a unit outside the
        # goal, where FamOther's §8.1 is named in a form the reader does not read: a warning, never an error; so
        # is the followed 8.1's unread name of the lettered layer that holds it, a need the reader would ignore (a
        # known limit: a warning may be imprecise)
        route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; §2.1.

## Layer 2: {COMPARISON}

### 2.1 Followed, without a line of needs

The comparison map.

### 2.2 Not in the goal

*Needs:* Alpha §1.1.

#### Dependencies

Beta §1.1 and the objects of FamOther's §8.1.
"""
        holding = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; §8.1.

## Layer 8: {COMPARISON}

### Layer A: a part

#### 8.1 Inside the part

*Needs:* Alpha §1.1; the conventions of FamRoute's Layer A.

#### 8.2 A sibling

*Needs:* Beta §1.1.
"""
        for name, text, warned in (("under-a-sibling", route, "README.md:21: names FamOther §8.1"),
                                   ("own-lettered-layer", holding, "README.md:15: names FamRoute Layer A")):
            code, output, items, stats = self.minimal(f"warning-{name}", text, **self.other_family())
            assert code == 0 and "error:" not in output, (name, output)
            assert "warning: 1 name(s) of a unit of a layer that `exclude_layers` names, in a statement inside " \
                   "such a layer that a unit of the goal reads, in a form that is not read; `--stats` lists them" \
                   in output, output
            assert "the same inside such layers, in a statement that a unit of the goal reads (warnings): 1\n" \
                   in stats and f"    warning: umbrellas/GRH.toml: TauCetiRoadmap/Fam/FamRoute/{warned}" in stats, \
                (name, stats)
            assert "in a form that is not read (errors): 0" in stats, (name, stats)
            code, check = self.run_script(root=self.root / f"warning-{name}")
            assert code == 0 and "warning: 1 name(s)" in check and "Umbrellas in sync" in check, (name, check)
        assert items["FamRoute.8.1"]["needs"] == ["Alpha.1.1"], items

    def test_a_lettered_layer_without_units_never_stops_the_generator(self) -> None:
        # a lettered excluded layer whose text holds no unit, needed as a whole: first in its README, or with an id
        # in its heading's parenthesis, or cited by that id as well. The need is listed as followed and brings
        # nothing in; a citation of the parenthesis' id resolves to the heading, as any citation does, and makes
        # that unit an item (`FamRoute.CMP.1`); every mode runs
        first = f"""# Roadmap: route

## Layer A: {COMPARISON}

The comparison, stated in one piece.

*Needs:* Beta §1.1.

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; Layer A.
"""

        def alias(second: str) -> str:
            return f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; Layer A.

### 1.2 Second

*Needs:* {second}.

## Layer 8: {COMPARISON}

### Layer A: one piece (CMP.1)

The comparison, stated in one piece.

*Needs:* Beta §1.1.

### 8.1 A section

*Needs:* Alpha §1.1.
"""
        for name, text in (("first", first), ("alias", alias("1.1")), ("cited", alias("§CMP.1"))):
            code, output, items, stats = self.minimal(f"lettered-no-units-{name}", text)
            assert code == 0 and "error" not in output and "would be named" not in output + stats, (name, output, stats)
            code, check = self.run_script(root=self.root / f"lettered-no-units-{name}")
            assert code == 0 and "Umbrellas in sync" in check, (name, check)
            assert items["FamRoute.1.1"]["needs"] == ["Alpha.1.1"], (name, items)
            assert not [s for s in items if s.startswith("FamRoute.Layer")], (name, sorted(items))
            assert "FamRoute.1.1 needs FamRoute Layer A (*Needs:*), in FamRoute Layer " in stats, (name, stats)
            if name == "cited":
                assert items["FamRoute.1.2"]["needs"] == ["FamRoute.CMP.1"], items
                assert items["FamRoute.CMP.1"]["needs"] == ["Beta.1.1"], items
            else:
                assert "Beta.1.1" not in items, (name, sorted(items))

    def test_nested_excluded_layers_fail_nothing(self) -> None:
        # the outer layer's subsection names a unit of the inner layer, whose 8a.1 alone is in the goal; and a
        # layer nested in the excluded Layer 8, none of whose sections is in the goal, names §9.1 under its heading:
        # no unit of the goal reads either, and nothing fails
        outer = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; §8a.1.

## Layer 8: {COMPARISON}

### Dependencies

§8.1 feeds §8a.1.

### 8.1 Outer section

*Needs:* Alpha §1.1.

### Layer 8a: Second title

#### 8a.1 Inner section

*Needs:* Beta §1.1.
"""
        sublayer = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; §8.1.

## Layer 8: {COMPARISON}

### 8.1 Followed

*Needs:* Alpha §1.1.

### Layer 8a: a sub-layer

*Needs:* §9.1.

#### 8a.1 Not in the goal

*Needs:* Beta §1.1.

## Layer 9: {COMPARISON}

### 9.1 Elsewhere

*Needs:* Gamma §1.1.
"""
        two = UMBRELLA + f'exclude_layers = ["{COMPARISON}", "Second title"]\n'
        for name, text, umbrella, item in (("outer", outer, two, "FamRoute.8a.1"), ("sub-layer", sublayer, EXCLUDING,
                                                                                   "FamRoute.8.1")):
            code, output, items, stats = self.minimal(f"nested-{name}", text, umbrella)
            assert code == 0 and "error" not in output and item in items, (name, output, sorted(items))
            code, check = self.run_script(root=self.root / f"nested-{name}")
            assert code == 0 and "Umbrellas in sync" in check, (name, check)

    def test_what_a_followed_unit_reads_of_a_statement_that_starts_outside_is_looked_at(self) -> None:
        # the Dependencies subsection of Layer 1, of the goal, holds the excluded lettered Layer A, whose A.1 is in
        # the goal: A.1 inherits the subsection and reads its lines inside Layer A, so the unread `FamOther's §8.1`
        # there is a warning (exit 0); written `FamOther §8.1` it is read and followed; with no unit of Layer A in
        # the goal (1.2 reads the subsection and its lines outside Layer A), nothing in Layer A is looked at
        def route(needs: str, ref: str, more: str = "") -> str:
            return f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* {needs}
{more}
### Dependencies

Beta §1.1.

#### Layer A: {COMPARISON}

##### A.1 Comparison

Gamma §1.1; {ref}.
"""
        cases = [("unread", route("Alpha §1.1; §A.1.", "the objects of FamOther's §8.1"), ["Beta.1.1", "Gamma.1.1"]),
                 ("read", route("Alpha §1.1; §A.1.", "FamOther §8.1"), ["Beta.1.1", "Gamma.1.1", "FamOther.8.1"]),
                 ("unrelated", route("Alpha §1.1.", "the objects of FamOther's §8.1",
                                     "\n### 1.2 Without a line of needs\n\nThe base, again.\n"), None)]
        for name, text, needs in cases:
            code, output, items, stats = self.minimal(f"inherited-{name}", text, **self.other_family())
            assert code == 0 and "error" not in output, (name, output)
            code, check = self.run_script(root=self.root / f"inherited-{name}")
            assert code == 0 and "Umbrellas in sync" in check, (name, check)
            if needs is not None:
                assert items["FamRoute.A.1"]["needs"] == needs, (name, items)
            else:
                assert "FamRoute.A.1" not in items and items["FamRoute.1.2"]["needs"] == ["Beta.1.1"], (name, items)
            if name == "unread":
                assert "FamOther.8.1" not in items, sorted(items)
                assert "warning: 1 name(s) of a unit of a layer" in output and "warning: 1 name(s)" in check, \
                    (output, check)
                assert "(warnings): 1\n    warning: umbrellas/GRH.toml: TauCetiRoadmap/Fam/FamRoute/README.md:17: " \
                       "names FamOther §8.1, a unit of a layer that `exclude_layers` names" in stats, stats
            else:
                assert "warning" not in output + check + stats, (name, output, check, stats)

    def test_a_followed_sections_own_layer_fails_nothing(self) -> None:
        # §2.1, followed, has no *Needs:* line: it takes Beta §1.1 from its layer's Dependencies subsection, which
        # lies inside the excluded layer, and is held by the clause that names §2.2 and §2.1 apart; that clause
        # gives it §3.1 of another excluded layer, followed. The reader reads every name there (the layer, the
        # sections the clause is about, §3.1), so the net finds nothing, and nothing fails; nor with Layer 2 a
        # layer of the goal
        route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; §2.1.

## Layer 2: {COMPARISON}

### Dependencies

Layer 2 builds on Beta §1.1; §2.2 builds on §2.1.

### 2.1 Without a line of needs

The comparison map.

### 2.2 A sibling

*Needs:* Alpha §1.1.

## Layer 3: {COMPARISON}

### 3.1 Third
"""
        for umbrella in (EXCLUDING, UMBRELLA):
            code, output, items, _stats = self.minimal(f"own-layer{len(umbrella)}", route, umbrella)
            assert code == 0 and "error" not in output, (umbrella, output)
            assert items["FamRoute.2.1"]["needs"] == ["Beta.1.1"], items
            assert items["FamRoute.2.1"]["mark"] == "~" and "held: Dependencies line 13 names sections of the layer " \
                "in more than one place" in items["FamRoute.2.1"]["clauses"], items["FamRoute.2.1"]
        other = route.replace("builds on §2.1.", "builds on §2.1 and §3.1.")
        code, output, items, stats = self.minimal("own-layer-other", other)
        assert code == 0 and "error" not in output and "warning" not in output, output
        assert items["FamRoute.2.1"]["needs"] == ["Beta.1.1", "FamRoute.3.1"], items["FamRoute.2.1"]
        assert "followed: TauCetiRoadmap/Fam/FamRoute/README.md:11: FamRoute.2.1 needs FamRoute §3.1 (Dependencies)" in stats, stats
        code, output, _items, _stats = self.minimal("own-layer-goal", other.replace(f"## Layer 2: {COMPARISON}",
                                                                                     "## Layer 2: the route, again"))
        assert code == 0 and "error" not in output, output

    def test_the_stats_line_counts_its_items_alike(self) -> None:
        # 2.1.1 and 2.1.2, paragraphs labelled by their ids, are units because they are cited: followed, they count
        # among the items the layer stands for as well, so that `of which` is a part of the whole
        route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; §2.1.1; §2.1.2.

## Layer 2: {COMPARISON}

### 2.1 The standard objects

2.1.1. Prove the first comparison.

2.1.2. Prove the second comparison.
"""
        code, output, items, stats = self.minimal("labelled", route)
        assert code == 0 and items["FamRoute.1.1"]["needs"] == ["Alpha.1.1", "FamRoute.2.1.1", "FamRoute.2.1.2"], items
        assert "standing for 3 items, of which 2 are in the goal because the goal needs them; needs of them from the " \
               "goal, followed: 2\n" in stats, stats

    def test_a_lettered_layer_of_a_bold_label_ends_at_the_next_layer_label(self) -> None:
        # `Layer A`, a bold label in the excluded Layer 8, holds 8.1 and not 8.2, which stands under the next layer
        # label: a need of it is a need of 8.1 alone, as a need of `Layer 3` is in the numeric twin
        route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; Layer A.

## Layer 8: {COMPARISON}

**Layer A: first part.** The first part.

- **8.1** First.

**Layer B: second part.** The second part.

- **8.2** Second. *Needs:* Beta §1.1.
"""
        twin = route.replace("Layer A", "Layer 3").replace("Layer B", "Layer 4")
        for name, text in (("lettered", route), ("numeric", twin)):
            code, output, items, _stats = self.minimal(f"bold-{name}", text)
            assert code == 0 and items["FamRoute.1.1"]["needs"] == ["Alpha.1.1", "FamRoute.8.1"], (name, items)
            assert "Beta.1.1" not in items and "FamRoute.8.2" not in items, (name, sorted(items))

    def test_a_nested_excluded_layer_in_what_a_followed_unit_reads_fails_nothing(self) -> None:
        # the excluded Layer 3 stands inside the Dependencies subsection that the followed 2.1 reads: what the net
        # finds there is at most a warning, as nothing fails inside an excluded layer; with Layer 2 a layer of the
        # goal, the net skips Layer 3 as before
        route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; §2.1.

## Layer 2: {COMPARISON}

### 2.1 Without a line of needs

The comparison map.

### Dependencies

Beta §1.1.

#### Layer 3: {COMPARISON}

##### 3.1 Nested

*Needs:* Alpha §1.1.
"""
        control = route.replace(f"## Layer 2: {COMPARISON}", "## Layer 2: plain")
        for name, text in (("excluded", route), ("goal", control)):
            code, output, items, _stats = self.minimal(f"nested-dependencies-{name}", text)
            assert code == 0 and "error" not in output, (name, output)
            assert items["FamRoute.2.1"]["needs"] == ["Beta.1.1"] and "FamRoute.3.1" not in items, (name, items)

    def test_a_followed_unit_of_a_lettered_layer_reads_as_one_of_the_goal(self) -> None:
        # a lettered layer is no unit: a section of one without a *Needs:* line takes nothing from the lettered
        # layer's Dependencies subsection, excluded or of the goal alike, and the net asks nothing of the layer's
        # units there; nested in a numeric layer, the section takes that layer's Dependencies subsections, its own
        # lettered layer's included, alike
        route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; §A.1.

## Layer A: {COMPARISON}

### Dependencies

Beta §1.1 and the objects of §A.2.

### A.1 Without a line of needs

The comparison map.

### A.2 A sibling

*Needs:* Alpha §1.1.
"""
        framed = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; §A.1.

## Layer 5: the frame

### Dependencies

Gamma §1.1.

### 5.1 The frame's own

*Needs:* Alpha §1.1.

### Layer A: {COMPARISON}

#### Dependencies

Beta §1.1.

#### A.1 Without a line of needs

The comparison map.
"""
        for umbrella in (EXCLUDING, UMBRELLA):
            code, output, items, _stats = self.minimal(f"lettered-deps{len(umbrella)}", route, umbrella)
            assert code == 0 and "error" not in output, (umbrella, output)
            assert items["FamRoute.A.1"]["needs"] == [] and "Beta.1.1" not in items, (umbrella, items)
            code, output, items, _stats = self.minimal(f"lettered-framed{len(umbrella)}", framed, umbrella)
            assert code == 0 and "error" not in output, (umbrella, output)
            assert items["FamRoute.A.1"]["needs"] == ["Beta.1.1", "Gamma.1.1"], (umbrella, items)

    def test_an_excluded_layer_without_sections_that_the_goal_needs(self) -> None:
        # numeric: an item of the goal (`FamRoute.Layer7`), which needs what its own lines name, its own
        # Dependencies subsection's ids of its roadmap included; `--stats` counts it among the items of the
        # excluded layers and among those in the goal. Lettered: no unit carries its id, so the need is listed as
        # followed and brings nothing in
        for ident in ("7", "A"):
            route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; Layer {ident}.

### 1.2 Second

*Needs:* Alpha §1.1.

## Layer {ident}: {COMPARISON}

The comparison, stated in one piece.

*Needs:* Beta §1.1.

### Dependencies

§1.2.
"""
            code, output, items, stats = self.minimal(f"layer-item-{ident}", route)
            assert code == 0 and "error" not in output, (ident, output)
            if ident == "7":
                assert items["FamRoute.1.1"]["needs"] == ["Alpha.1.1", "FamRoute.Layer7"], items
                assert items["FamRoute.Layer7"]["needs"] == ["Beta.1.1", "FamRoute.1.2"], items
                assert "standing for 1 items, of which 1 are in the goal because the goal needs them; needs of them " \
                       "from the goal, followed: 1\n" in stats, stats
            else:
                assert items["FamRoute.1.1"]["needs"] == ["Alpha.1.1"] and "Beta.1.1" not in items, items
                assert not [s for s in items if s.startswith("FamRoute.Layer")], sorted(items)
                assert "standing for 0 items, of which 0 are in the goal because the goal needs them; needs of them " \
                       "from the goal, followed: 1\n" in stats, stats
            code, output = self.run_script(root=self.root / f"layer-item-{ident}")
            assert code == 0 and "Umbrellas in sync" in output, (ident, output)

    def test_a_need_read_by_a_unit_outside_the_goal_is_not_followed(self) -> None:
        # Alpha's 1.2, which the goal does not need, needs FamRoute §2.1: the reader reads it, so the net is quiet,
        # and nothing is followed
        route = f"# Roadmap: route\n\n## Layer 1: the route\n\n### 1.1 Base\n\n*Needs:* Alpha §1.1.\n\n" \
                f"## Layer 2: {COMPARISON}\n\n### 2.1 The standard objects\n\n*Needs:* 1.1.\n"
        alpha = "# Roadmap: alpha\n\n### 1.1 Base\n\n### 1.2 Needed by nothing\n\n*Needs:* FamRoute §2.1.\n"
        code, output, items, stats = self.minimal("read-outside", route, Alpha=alpha)
        assert code == 0 and "error" not in output and "FamRoute.2.1" not in items, (output, items)
        assert "of which 0 are in the goal because the goal needs them; needs of them from the goal, followed: 0\n" \
               in stats and "in a form that is not read (errors): 0" in stats, stats

    def test_the_messages_name_a_unit_of_an_excluded_layer_as_such(self) -> None:
        # §2.1 is in the goal (1.1 needs it), and 1.2 names it in a form that is not read: the messages call it a
        # unit of a layer that `exclude_layers` names, never a unit outside the goal
        route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; §2.1.

### 1.2 Second

*Needs:* 1.1; the objects of FamRoute's §2.1.

## Layer 2: {COMPARISON}

### 2.1 The standard objects

*Needs:* Alpha §1.1.
"""
        code, output, items, stats = self.minimal("messages", route)
        assert code == 1 and "FamRoute.2.1" in items, (output, items)
        assert "README.md:11: names FamRoute §2.1, a unit of a layer that `exclude_layers` names, in a form that is " \
               "not read" in output and "error: 1 statement(s) of dependency name a unit of a layer that " \
               "`exclude_layers` names in a form that is not read" in output, output
        assert "names of units of layers that `exclude_layers` names in a statement of dependency, in a form that is " \
               "not read (errors): 1" in stats, stats
        code, check = self.run_script(root=self.root / "messages")
        assert code == 1 and "names a unit of a layer that an umbrella's `exclude_layers` names, in a form the " \
                             "generator does not read" in check, check
        # the advice records a real need in a form that is read, says that taking the title out of
        # `exclude_layers` does not record it, and has a need stated in error corrected
        assert "in a form that is not read: if the need is real, write `§2.1` on a *Needs:* line of the unit that " \
               "needs it; if it is stated in error, correct it" in output, output
        assert "A real need is recorded by naming the unit in a form that is read (`Layer 8`, `§8.1`, " \
               "`FamRoute §8.1` on the *Needs:* line of the unit that needs it); it is then followed like any other " \
               "need. Taking a title out of `exclude_layers` does not record the need, and it lifts only that " \
               "title's exclusion in the root's roadmaps: a layer of that title inside another layer that " \
               "`exclude_layers` still names stays excluded. A need stated in error is corrected instead: reword the " \
               "sentence so that it names no such unit." in check, check
        rest = stats.replace("layers outside the goal (exclude_layers)", "")
        assert "outside the goal" not in output + check + rest, (output, check, stats)

    def validation_route(self, one: str, two: str, above: str = "") -> str:
        """A route whose Layer 1 holds 1.1, which needs Alpha §1.1, and 1.2 and 1.3, whose *Needs:* lines are `one`
        and `two` (lines 11 and 15 when `above` is empty and `one` one line), and whose excluded Layer 2 holds 2.1
        and 2.2; `above` stands between the title and Layer 1."""
        return f"""# Roadmap: route
{above}
## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1.

### 1.2 Second

*Needs:* {one}

### 1.3 Third

*Needs:* {two}

## Layer 2: {COMPARISON}

### 2.1 First

*Needs:* Alpha §1.1.

### 2.2 Second

*Needs:* Beta §1.1.
"""

    def tree_bytes(self, *roots: pathlib.Path) -> dict[pathlib.Path, bytes]:
        """Every file under the trees, with its bytes."""
        return {p: p.read_bytes() for root in roots for p in sorted(root.rglob("*")) if p.is_file()}

    def test_validation_fails_on_an_unread_name_and_not_on_stale_files(self) -> None:
        # `--validate` fails on what the check and `--fix` fail on besides a generated file that differs, and writes
        # nothing: a change of a README alone in which 1.2 needs §2.1 in a form that is read passes, though the
        # generated files do not match the roadmaps, and leaves every file of both trees as it was; one in which 1.2
        # names §2.1 in a form that is not read fails, with no base and against the tree before the change, and
        # passes against itself, where nothing is new
        root, base = self.root / "validate", self.root / "validate-base"
        self.tree(root, route_family(self.validation_route("1.1.", "1.1.")), EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        shutil.copytree(root, base)
        readme = root / "TauCetiRoadmap" / "Fam" / "FamRoute" / "README.md"
        readme.write_text(self.validation_route("1.1; §2.1.", "1.1."), encoding="utf-8")
        code, output = self.run_script(root=root)
        assert code == 1 and "umbrellas/GRH-targets.md: differs from the generated file" in output, output
        before = self.tree_bytes(root, base)
        for args in ((), ("--base", str(base))):
            code, output = self.run_script("--validate", *args, root=root)
            assert code == 0 and "error:" not in output and "differs" not in output, (args, output)
        assert self.tree_bytes(root, base) == before
        readme.write_text(self.validation_route("1.1; the objects of FamRoute's §2.1.", "1.1."), encoding="utf-8")
        before = self.tree_bytes(root, base)
        for args in ((), ("--base", str(base))):
            code, output = self.run_script("--validate", *args, root=root)
            assert code == 1 and "error: umbrellas/GRH.toml: TauCetiRoadmap/Fam/FamRoute/README.md:11: names " \
                                 "FamRoute §2.1, a unit of a layer that `exclude_layers` names, in a form that is " \
                                 "not read" in output and "differs" not in output, (args, output)
        assert self.tree_bytes(root, base) == before
        code, output = self.run_script("--validate", "--base", str(root), root=root)
        assert code == 0 and "error:" not in output, output

    def test_validation_against_a_base_fails_only_on_a_new_error(self) -> None:
        # on the base, 1.2 names §2.1 in a form that is not read; the change adds a paragraph above, which moves that
        # line, and has 1.3 name §2.2 so: only 1.3's error is new. A second such name of §2.1 in 1.2 is new as well, and
        # both places are printed, since which one is new cannot be told. A change that removes the base's error
        # passes; a base that is no tree of roadmaps is a usage error
        unread = "1.1; the objects of FamRoute's §2.1."
        base, root = self.root / "known-base", self.root / "known"
        self.tree(base, route_family(self.validation_route(unread, "1.1.")), EXCLUDING)
        self.tree(root, route_family(self.validation_route(unread, "1.1; the maps of FamRoute's §2.2.",
                                                           "\nAn overview.\n")), EXCLUDING)
        code, output = self.run_script("--validate", root=base)
        assert code == 1 and "README.md:11: names FamRoute §2.1" in output, output
        code, output = self.run_script("--validate", root=root)
        assert code == 1 and "README.md:13: names FamRoute §2.1" in output and \
            "README.md:17: names FamRoute §2.2" in output, output
        code, output = self.run_script("--validate", "--base", str(base), root=root)
        assert code == 1 and "names FamRoute §2.1" not in output and "README.md:17: names FamRoute §2.2" in output \
            and f"\n1 place(s) of an error new against {base.resolve()} " in output, output
        twice = unread + "\n\n*Prerequisites:* the maps of FamRoute's §2.1."
        (root / "TauCetiRoadmap" / "Fam" / "FamRoute" / "README.md").write_text(
            self.validation_route(twice, "1.1.", "\nAn overview.\n"), encoding="utf-8")
        code, output = self.run_script("--validate", "--base", str(base), root=root)
        assert code == 1 and "README.md:13: names FamRoute §2.1" in output and \
            "README.md:15: names FamRoute §2.1" in output and "\n2 place(s) of an error new against" in output, output
        (root / "TauCetiRoadmap" / "Fam" / "FamRoute" / "README.md").write_text(
            self.validation_route("1.1.", "1.1."), encoding="utf-8")
        code, output = self.run_script("--validate", "--base", str(base), root=root)
        assert code == 0 and "error:" not in output, output
        (self.root / "no-roadmaps").mkdir()
        for head in (base, root):                                   # with an error and without
            for missing in (self.root / "nowhere", self.root / "no-roadmaps"):
                code, output = self.run_script("--validate", "--base", str(missing), root=head)
                assert code == 2 and f"--base {missing.resolve()}: no TauCetiRoadmap/ there" in output, output

    def test_each_part_of_the_key_tells_a_new_error_from_the_bases(self) -> None:
        # on the base, FamRoute's 1.2 names §2.1 in a form that is not read; each change adds an error that agrees with
        # it in all but one part of the key, and only the added one is named: 1.3 names §2.1 (the unit that holds the
        # statement), 1.2 names §2.2 on a second paragraph (the unit named), FamOther's 1.2 names FamRoute's §2.1 (the
        # roadmap), a second umbrella over the same root (the umbrella)
        unread = "1.1; the objects of FamRoute's §2.1."
        base = self.root / "key-base"
        self.tree(base, route_family(self.validation_route(unread, "1.1.")), EXCLUDING)
        other = {"Fam/FamOther": "# Roadmap: other\n\n## Layer 1: other\n\n### 1.2 Other second\n\n"
                                 "*Needs:* the objects of FamRoute's §2.1.\n"}
        cases = [("holder", self.validation_route(unread, unread), {},
                  "GRH.toml: TauCetiRoadmap/Fam/FamRoute/README.md:15: names FamRoute §2.1"),
                 ("named", self.validation_route(unread + "\n\n*Prerequisites:* the maps of FamRoute's §2.2.", "1.1."),
                  {}, "GRH.toml: TauCetiRoadmap/Fam/FamRoute/README.md:13: names FamRoute §2.2"),
                 ("roadmap", self.validation_route(unread, "1.1."), other,
                  "GRH.toml: TauCetiRoadmap/Fam/FamOther/README.md:7: names FamRoute §2.1"),
                 ("umbrella", self.validation_route(unread, "1.1."), {},
                  "Other.toml: TauCetiRoadmap/Fam/FamRoute/README.md:11: names FamRoute §2.1")]
        for name, route, more, new in cases:
            root = self.root / f"key-{name}"
            self.tree(root, route_family(route, **more), EXCLUDING)
            if name == "umbrella":
                (root / "umbrellas" / "Other.toml").write_text(EXCLUDING, encoding="utf-8")
            code, output = self.run_script("--validate", "--base", str(base), root=root)
            named = [line for line in output.splitlines() if line.startswith("error: ")]
            assert code == 1 and len(named) == 1 and f"error: umbrellas/{new}" in named[0], (name, output)

    def test_taking_a_title_out_of_exclude_layers_lifts_only_that_titles_exclusion(self) -> None:
        # as the advice above says: Layer 3 lies in Layer 2, both titles excluded; taking out the inner title
        # alone leaves 3.1 excluded by the outer layer, and taking out both brings it into the goal
        route = """# Roadmap: route

## Layer 1: the route

### 1.1 Base

## Layer 2: Outer

### 2.1 Outer target

### Layer 3: Inner

#### 3.1 Inner target
"""
        for name, titles, inner in (("lift-none", '"Outer", "Inner"', False), ("lift-inner", '"Outer"', False),
                                    ("lift-both", "", True)):
            code, output, items, _stats = self.minimal(name, route, UMBRELLA + f"exclude_layers = [{titles}]\n")
            assert code == 0 and ("FamRoute.3.1" in items) == inner, (titles, output, sorted(items))

    def test_a_needs_line_under_a_layers_heading_is_no_units(self) -> None:
        # a *Needs:* line right under the heading of a layer that has sections is no unit's, and so is a subsection
        # headed `Dependencies and conventions`: under Layer 1, of the goal, the net reports §3.1 there, written in
        # a form that is read or not; under the excluded Layer 2, whose 2.1 is in the goal, no unit of the goal
        # reads them, and the net looks at nothing there
        for statement in ("*Needs:* the objects of FamRoute's §3.1.", "*Needs:* §3.1.",
                          "### Dependencies and conventions\n\nBeta §1.1 and §3.1."):
            at = 5 + (2 if statement.startswith("#") else 0)
            code, output, items, _stats = self.minimal(f"under-heading-goal{len(statement)}",
                                                       gap_route(f"\n{statement}\n", ""))
            assert code == 1 and f"README.md:{at}: names FamRoute §3.1, a unit of a layer" in output, \
                (statement, output)
            assert "FamRoute.2.1" in items and "FamRoute.3.1" not in items, (statement, sorted(items))
            code, output, items, stats = self.minimal(f"under-heading-excluded{len(statement)}",
                                                      gap_route("", f"\n{statement}\n"))
            assert code == 0 and "error" not in output and "warning" not in output + stats, (statement, output, stats)
            assert "FamRoute.2.1" in items and "FamRoute.3.1" not in items, (statement, sorted(items))

    def test_the_followed_line_names_the_innermost_excluded_layer(self) -> None:
        route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; §8a.1.

## Layer 8: {COMPARISON}

### Layer 8a: Second title

#### 8a.1 Nested

*Needs:* Alpha §1.1.
"""
        code, output, items, stats = self.minimal("innermost", route, UMBRELLA + f'exclude_layers = ["{COMPARISON}", '
                                                                      '"Second title"]\n')
        assert code == 0 and "FamRoute.8a.1" in items, (output, items)
        assert "    followed: TauCetiRoadmap/Fam/FamRoute/README.md:7: FamRoute.1.1 needs FamRoute §8a.1 " \
               "(*Needs:*), in FamRoute Layer 8a (Second title)\n" in stats, stats

    def test_the_followed_lines_are_sorted(self) -> None:
        # by file, line and reference, whatever order the closure meets them in (FamRoute's needs first here)
        root = self.followed_tree("sorted", route_needs="§2.1", other_needs="Alpha §1.2; FamRoute §2.3")
        self.run_script("--fix", root=root)
        _code, stats = self.run_script("--stats", root=root)
        followed = [line.split(": ", 2)[1] for line in stats.splitlines() if line.startswith("    followed: ")]
        assert followed == ["TauCetiRoadmap/Fam/FamOther/README.md:7", "TauCetiRoadmap/Fam/FamRoute/README.md:11",
                            "TauCetiRoadmap/Fam/FamRoute/README.md:17"], stats

    def test_a_followed_unit_reads_only_the_excluded_layers_that_hold_it(self) -> None:
        # 8.1, followed, has no *Needs:* line: it takes the citations of the Dependencies subsection of Layer 8,
        # not of the one in the excluded Layer 8b nested in it, which does not hold 8.1 (and which the net skips)
        route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; §8.1.

## Layer 8: {COMPARISON}

### 8.1 Without a line of needs

The comparison map.

### Dependencies

Beta §1.1.

### Layer 8b: {COMPARISON}

#### 8b.1 Nested

*Needs:* Alpha §1.1.

#### Dependencies

Gamma §1.1.
"""
        code, output, items, _stats = self.minimal("nested-excluded", route)
        assert code == 0 and "error" not in output, output
        assert items["FamRoute.8.1"]["needs"] == ["Beta.1.1"] and "Gamma.1.1" not in items, items

    def test_a_need_of_a_lettered_layer_reaches_into_its_nested_layers(self) -> None:
        # `Layer A` holds A.1 and the layer 3, which has sections: a need of it is a need of A.1, 3.1 and 3.2, from
        # FamRoute as from FamOther, whose 1.1 stands at a line that falls inside Layer A's in FamRoute's README
        route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Alpha §1.1; Layer A.

## Layer A: {COMPARISON}

### A.1 First

### Layer 3: a part

#### 3.1 Third

#### 3.2 Fourth
"""
        other = "# Roadmap: other\n" + "\nA line.\n" * 4 + "\n### 1.1 Cites\n\n*Needs:* FamRoute Layer A.\n"
        index = "# Roadmap: f\n\n- [Route](FamRoute/README.md)\n- [Other](FamOther/README.md)\n"
        code, output, items, _stats = self.minimal("lettered-nested", route, **{"Fam": index, "Fam/FamOther": other})
        assert code == 0 and "error" not in output, output
        needed = ["FamRoute.A.1", "FamRoute.3.1", "FamRoute.3.2"]
        assert items["FamRoute.1.1"]["needs"] == ["Alpha.1.1"] + needed and items["FamOther.1.1"]["needs"] == needed, \
            items
        assert "FamRoute.Layer3" not in items, sorted(items)

    def test_a_cue_sets_aside_a_reference_of_a_followed_unit(self) -> None:
        # 2.2, followed, needs 2.1 and, under a negation, Gamma §3.3: Gamma §3.3 stays outside the goal
        family = followed_family(route_needs="§2.2")
        family["Fam/FamRoute"] = family["Fam/FamRoute"].replace("*Needs:* 2.1.\n",
                                                                "*Needs:* 2.1; no Gamma §3.3 input.\n")
        root = self.root / "followed-cue"
        self.tree(root, family, EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        items = self.items_of(root)
        assert items["FamRoute.2.2"]["needs"] == ["FamRoute.2.1"] and "Gamma.3.3" not in items, items
        _code, stats = self.run_script("--stats", root=root)
        assert "references set aside, creating no need: 1 by a negation, 0 by a consumer cue" in stats, stats

    def test_a_cycle_through_a_followed_unit_is_broken(self) -> None:
        # the route's 1.2 needs 2.2, which needs 1.2: the cycle is broken by the fixed order, as among units of the
        # goal, and the dropped need is recorded; 2.2 stays an item
        family = followed_family(route_needs="§2.2")
        family["Fam/FamRoute"] = family["Fam/FamRoute"].replace("*Needs:* 2.1.\n", "*Needs:* 2.1; 1.2.\n")
        root = self.root / "followed-cycle"
        self.tree(root, family, EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        items = self.items_of(root)
        assert items["FamRoute.2.2"]["needs"] == ["FamRoute.1.2", "FamRoute.2.1"], items
        text = (root / "umbrellas" / "GRH-targets.md").read_text(encoding="utf-8")
        assert "> Dropped to break a cycle: `FamRoute.1.2` needs `FamRoute.2.2`." in text, text
        code, output = self.run_script(root=root)
        assert code == 0 and "Umbrellas in sync" in output, output

    def test_an_umbrella_without_the_key_is_unchanged(self) -> None:
        # without the key the comparison layers are in the goal, with all they need
        root = self.excluding_tree("unexcluded", umbrella=UMBRELLA)
        code, output = self.run_script("--fix", root=root)
        assert code == 0, output
        items = self.items_of(root)
        for slug in ("FamRoute.3.1", "FamRoute.3.2", "FamRoute.4.1", "FamRoute.Layer5", "Zeta.1.1",
                     "Alpha.Layer5", "Delta.1.1"):
            assert slug in items, (slug, sorted(items))
        text = (root / "umbrellas" / "GRH.toml").read_text(encoding="utf-8")
        assert "exclude_layers" not in text, text
        assert INVOCATION in text.splitlines(), text
        assert "The root's area has no `sections`: all of it is in scope." in comment_text(text), text
        assert "It need not complete every roadmap of the members: a unit of a member that the goal does not need " \
               "is no item of the list." in comment_text(text), text
        code, output = self.run_script("--stats", root=root)
        assert "exclude_layers" not in output, output
        # a key that names no layer of the tree changes no item
        self.fix()
        keyed = self.root / "keyed"
        self.tree(keyed, umbrella=EXCLUDING)
        code, output = self.run_script("--fix", root=keyed)
        assert code == 0, output
        name = "GRH-targets.md"
        assert (keyed / "umbrellas" / name).read_bytes() == (self.root / "umbrellas" / name).read_bytes()

    def test_an_excluded_layer_nested_in_a_layer_creates_no_need(self) -> None:
        # §1.1 has no *Needs:* line, so it takes the Dependencies subsections of Layer 1; a sibling
        # heading under Layer 1 holds the excluded Layer 2, whose Dependencies subsection holds the
        # roadmap's only citation of Zeta §1.1
        route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

The base, with no line of needs.

### Dependencies

Gamma §2.1.

### The comparison

#### Layer 2: {COMPARISON}

##### 2.1 The standard objects

*Needs:* 1.1.

##### Dependencies

Zeta §1.1.
"""
        root = self.root / "nested"
        self.tree(root, {"Fam": "# Roadmap: f\n\n- [Route](FamRoute/README.md)\n", "Fam/FamRoute": route,
                         "Zeta": "# Roadmap: zeta\n\n### 1.1 Cited only in the excluded layer\n", **SUPPLIERS},
                  EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        items = self.items_of(root)
        assert items["FamRoute.1.1"]["needs"] == ["Gamma.2.1"], items["FamRoute.1.1"]
        assert not [s for s in items if s.startswith(("Zeta.", "FamRoute.2"))], sorted(items)
        umbrella = tomllib.loads((root / "umbrellas" / "GRH.toml").read_text(encoding="utf-8"))
        assert "Zeta" not in [a["name"] for a in umbrella["area"]], umbrella["area"]
        code, output = self.run_script(root=root)
        assert code == 0 and "Umbrellas in sync" in output, output

    def test_a_layer_title_keeps_its_punctuation(self) -> None:
        # only the separator after the id is read off the heading: a final full stop is part of the
        # title, and so is the punctuation a title begins with
        route = f"""# Roadmap: route

## Layer 1: the route

### 1.1 Base

*Needs:* Gamma §1.1.

## Layer 2: {COMPARISON}.

### 2.1 Under the title with a final full stop

*Needs:* Gamma §2.1.

## Layer 3: {COMPARISON}

### 3.1 Under the title without it

*Needs:* Delta §1.1.

## Layer 4 -- `L`-functions and the standard theory

### 4.1 Under a title that begins with code font

*Needs:* Alpha §1.2.

## Layer 5: (k, c) models and the standard theory

### 5.1 Under a title that begins with a parenthesis

*Needs:* Alpha Layer 5.
"""
        family = {"Fam": "# Roadmap: f\n\n- [Route](FamRoute/README.md)\n", "Fam/FamRoute": route, **SUPPLIERS}
        cases = [
            ([COMPARISON], ["1.1", "2.1", "4.1", "5.1"]),
            ([f"{COMPARISON}."], ["1.1", "3.1", "4.1", "5.1"]),
            (["`L`-functions and the standard theory", "(k, c) models and the standard theory"], ["1.1", "2.1", "3.1"]),
        ]
        for i, (titles, kept) in enumerate(cases):
            root = self.root / f"titles{i}"
            listed = ", ".join('"' + t + '"' for t in titles)
            self.tree(root, family, UMBRELLA + f"exclude_layers = [{listed}]\n")
            code, output = self.run_script("--fix", root=root)
            assert code == 0 and "error" not in output, output
            route_items = sorted(s[len("FamRoute."):] for s in self.items_of(root) if s.startswith("FamRoute."))
            assert route_items == kept, (titles, route_items)
        code, output = self.run_script("--stats", root=self.root / "titles1")
        assert f"Layer 2: {COMPARISON}.\n" in output, output

    def test_a_layer_whose_units_are_all_excluded_is_an_item(self) -> None:
        # a layer stated in one piece, which another roadmap needs: FamClient.1.1 -> FamRoute.Layer1 ->
        # Alpha.1.2; an excluded comparison layer appended as its child, with a *Needs:* line and a
        # Dependencies subsection of its own, leaves the layer an item, the chain and both files as
        # they were
        route = """# Roadmap: route

## Layer 1: the route

A construction stated in one piece.

*Needs:* Alpha §1.2.
"""
        child = f"""
### Layer 2: {COMPARISON}

#### 2.1 The standard objects

*Needs:* Layer 1; Zeta §1.1.

#### Dependencies

Gamma §2.1.
"""
        family = {"Fam": "# Roadmap: f\n\n- [Client](FamClient/README.md)\n- [Route](FamRoute/README.md)\n",
                  "Fam/FamClient": "# Roadmap: client\n\n### 1.1 Needs the route\n\n*Needs:* FamRoute Layer 1.\n",
                  "Alpha": "# Roadmap: alpha\n\n### 1.2 Base\n",
                  "Gamma": "# Roadmap: gamma\n\n### 2.1 Cited only in the excluded layer\n",
                  "Zeta": "# Roadmap: zeta\n\n### 1.1 Needed only by the comparison\n"}
        chain = {"FamClient.1.1": ["FamRoute.Layer1"], "FamRoute.Layer1": ["Alpha.1.2"], "Alpha.1.2": []}
        files = {}
        for name, text in (("alone", route), ("child", route + child)):
            root = self.root / f"sole-{name}"
            self.tree(root, {**family, "Fam/FamRoute": text}, EXCLUDING)
            code, output = self.run_script("--fix", root=root)
            assert code == 0 and "error" not in output, output
            needs = {slug: item["needs"] for slug, item in self.items_of(root).items()}
            assert needs == chain, (name, needs)
            code, output = self.run_script(root=root)
            assert code == 0 and "Umbrellas in sync" in output, output
            files[name] = self.files_of(root)
        assert files["alone"] == files["child"]
        code, output = self.run_script("--stats", root=self.root / "sole-child")
        assert "items: 3 (2 sections, 1 layers without sections)" in output, output
        assert "layers outside the goal (exclude_layers): 1 in 1 roadmaps, standing for 1 items" in output, output
        # a need of the child's §2.1 brings it into the goal, an item of its own, which needs Zeta §1.1 (its need
        # of Layer 1, which holds it, is ignored, and with a *Needs:* line it takes no Dependencies subsection);
        # the layer stays an item that needs what its own lines name: a need of it does not reach into the child
        root = self.root / "sole-needed"
        client = "# Roadmap: client\n\n### 1.1 Needs the route\n\n*Needs:* FamRoute Layer 1; FamRoute §2.1.\n"
        self.tree(root, {**family, "Fam/FamRoute": route + child, "Fam/FamClient": client}, EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        needs = {slug: item["needs"] for slug, item in self.items_of(root).items()}
        assert needs == {**chain, "FamClient.1.1": ["FamRoute.Layer1", "FamRoute.2.1"], "FamRoute.2.1": ["Zeta.1.1"],
                         "Zeta.1.1": []}, needs

    def test_a_lettered_layer_is_excluded_by_its_title(self) -> None:
        # `Layer A`, `Layer PD` and `Layer ALS.F` carry no digit; `Layer notes` carries no id
        route = f"""# Roadmap: route

## Layer A: {COMPARISON}

### A.1 Under a layer of one letter

*Needs:* Zeta §1.1.

## Layer B: the route

### B.1 Kept

*Needs:* Alpha §1.2.

## Layer PD. {COMPARISON}

### PD.1 Under a layer of two letters

## Layer ALS.F — {COMPARISON}

### ALS.F.1 Under a lettered layer with a dot

## Layer notes: {COMPARISON}

### N.1 Under a heading without a layer id
"""
        family = {"Fam": "# Roadmap: f\n\n- [Route](FamRoute/README.md)\n- [Other](FamOther/README.md)\n",
                  "Fam/FamRoute": route,
                  "Zeta": "# Roadmap: zeta\n\n### 1.1 Needed only by the comparison\n", **SUPPLIERS}
        root = self.root / "lettered"
        self.tree(root, family, EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        items = self.items_of(root)
        route_items = sorted(s for s in items if s.startswith(("FamRoute.", "Zeta.")))
        assert route_items == ["FamRoute.B.1", "FamRoute.N.1"], route_items
        code, output = self.run_script("--stats", root=root)
        assert "layers outside the goal (exclude_layers): 3 in 1 roadmaps, standing for 3 items" in output, output
        for no, ident in ((3, "A"), (15, "PD"), (19, "ALS.F")):
            assert f"FamRoute/README.md:{no}: Layer {ident}: {COMPARISON}\n" in output, (ident, output)
        # a need of a unit of a lettered layer is followed, and `--stats` names that layer
        needing = self.root / "lettered-needed"
        other = "# Roadmap: other\n\n### 1.1 Cites\n\n*Needs:* FamRoute §PD.1.\n"
        self.tree(needing, {**family, "Fam/FamOther": other}, EXCLUDING)
        code, output = self.run_script("--fix", root=needing)
        assert code == 0 and "error" not in output, output
        assert self.items_of(needing)["FamOther.1.1"]["needs"] == ["FamRoute.PD.1"], self.items_of(needing)
        code, output = self.run_script(root=needing)
        assert code == 0 and "Umbrellas in sync" in output, output
        code, output = self.run_script("--stats", root=needing)
        assert "    followed: TauCetiRoadmap/Fam/FamOther/README.md:5: FamOther.1.1 needs FamRoute §PD.1, in " \
               f"FamRoute Layer PD ({COMPARISON})\n" in output, output

    def files_of(self, root: pathlib.Path) -> list[bytes]:
        """The umbrella's two files without the items' fingerprints, which follow the README's wording."""
        return [FP_CLAUSE.sub(b"", (root / "umbrellas" / name).read_bytes()) for name in ("GRH.toml", "GRH-targets.md")]

    def test_a_reference_to_an_excluded_lettered_layer_is_followed(self) -> None:
        # `Layer A` in the roadmap and `FamRoute Layer A` in another, each the whole *Needs:* line, are followed
        # as the control `§A.1` is: A.1, the one unit of Layer A, is an item both need, with what it needs,
        # `--fix` and the check exit 0, the files are those of the control, and `--stats` lists each need at the
        # dependency line; the running text that names Layer A in both roadmaps creates no need
        written = {}
        for i, ref in enumerate(("§A.1", "Layer A")):
            root = self.root / f"lettered-ref{i}"
            self.tree(root, lettered_family(ref, f"FamRoute {ref}"), EXCLUDING)
            expected = [followed_need("local", ref, "A"), followed_need("other", ref, "A")]
            code, output = self.run_script("--fix", root=root)
            assert code == 0 and "error" not in output, (ref, output)
            items = self.items_of(root)
            assert items["FamRoute.B.2"]["needs"] == items["FamOther.1.1"]["needs"] == ["FamRoute.A.1"], (ref, items)
            assert items["FamRoute.A.1"]["needs"] == ["Zeta.1.1"], (ref, items["FamRoute.A.1"])
            code, output = self.run_script(root=root)
            assert code == 0 and "Umbrellas in sync" in output, (ref, output)
            code, output = self.run_script("--stats", root=root)
            assert "needs of them from the goal, followed: 2\n" in output, (ref, output)
            assert all(line in output for line in expected), (ref, output)
            written[ref] = self.files_of(root)
        assert written["Layer A"] == written["§A.1"]
        # a reference to a lettered layer that is not excluded (Layer C), or that names no layer of its
        # roadmap (FamOther and Alpha have no Layer A), names no unit: no need and no error, the files and
        # the statistics those of the tree without it; so is Layer A itself under an umbrella without the key
        cases = [(EXCLUDING, "B.1; Layer C", "Alpha §1.2; FamRoute Layer C; Layer A; Alpha Layer A"),
                 (UMBRELLA, "B.1; Layer A", "Alpha §1.2; FamRoute Layer A")]
        for i, (umbrella, local, other) in enumerate(cases):
            runs = []
            for j, needs in enumerate(((local, other), ("B.1", "Alpha §1.2"))):
                root = self.root / f"lettered-kept{i}{j}"
                self.tree(root, lettered_family(*needs), umbrella)
                code, output = self.run_script("--fix", root=root)
                assert code == 0 and "error" not in output, (needs, output)
                items = self.items_of(root)
                assert items["FamRoute.B.2"]["needs"] == ["FamRoute.B.1"], (needs, items["FamRoute.B.2"])
                assert items["FamOther.1.1"]["needs"] == ["Alpha.1.2"], (needs, items["FamOther.1.1"])
                assert umbrella == UMBRELLA or "FamRoute.A.1" not in items, (needs, sorted(items))
                runs.append((self.files_of(root), self.run_script("--stats", root=root)))
            assert runs[0] == runs[1], (umbrella, runs)

    def test_a_lettered_layer_reference_is_read_in_its_forms(self) -> None:
        # (B.2's *Needs:* line, FamOther.1.1's, the excluded layers each needs, whose one section it needs and
        # `--stats` lists): a parenthesised title, a full stop or a `;` after the id, ids of several letters and
        # with a dot, lists, also past a parenthetical, and ranges (Layers B–ALS.F are B, C, PD and ALS.F, in the
        # order of the headings), the roadmap's name in bold; a reference to the numeric Layer 8 as well
        cases = [
            (f"Layer A ({COMPARISON})", f"FamRoute Layer A ({COMPARISON})", ["A"], ["A"]),
            ("Layer A; B.1", "FamRoute Layer A; Alpha §1.2", ["A"], ["A"]),
            ("B.1 and Layer PD", "Alpha §1.2, FamRoute Layer ALS.F", ["PD"], ["ALS.F"]),
            ("Layers A and PD", "FamRoute Layers PD, ALS.F", ["A", "PD"], ["PD", "ALS.F"]),
            ("Layers PD (two letters) and ALS.F", "**FamRoute**, Layers A (one letter) and PD", ["PD", "ALS.F"],
             ["A", "PD"]),
            ("Layers A–C", "FamRoute Layers B–ALS.F", ["A"], ["PD", "ALS.F"]),
            ("Layer 8", "FamRoute Layer 8", ["8"], ["8"]),
        ]
        for i, (local, other, local_layers, other_layers) in enumerate(cases):
            root = self.root / f"lettered-form{i}"
            self.tree(root, lettered_family(local, other), EXCLUDING)
            code, output = self.run_script("--fix", root=root)
            assert code == 0 and "error" not in output, (local, other, output)
            items = self.items_of(root)
            code, output = self.run_script("--stats", root=root)
            n = len(local_layers) + len(other_layers)
            assert f"needs of them from the goal, followed: {n}\n" in output, (local, other, output)
            for citer, layers in (("local", local_layers), ("other", other_layers)):
                needs = items["FamRoute.B.2" if citer == "local" else "FamOther.1.1"]["needs"]
                for layer in layers:
                    line = followed_need(citer, f"Layer {layer}", layer)
                    assert line in output and f"FamRoute.{layer}.1" in needs, (line, needs, output)

    def test_cues_set_a_lettered_layer_reference_aside_as_they_do_a_section_reference(self) -> None:
        # a negation or a consumer cue sets `Layer A` aside where it sets `§A.1` aside: no error, the same
        # files, and `--stats` lists the references set aside alike (a cue before a reference of the
        # roadmap's own is quoted with its sign, `no §`, `no Layer`); so after the roadmap's name in bold
        cases = [("no {} input", "negation", "FamRoute"), ("{} is not needed", "negation", "FamRoute"),
                 ("used by {}", "consumer", "FamRoute"), ("{} consumes it", "consumer", "FamRoute"),
                 ("no {} input", "negation", "**FamRoute**")]
        for template, rule, name in cases:
            runs = []
            for i, ref in enumerate(("§A.1", "Layer A")):
                root = self.root / f"lettered-cue{i}"
                shutil.rmtree(root, ignore_errors=True)
                self.tree(root, lettered_family("B.1; " + template.format(ref),
                                                "Alpha §1.2; " + template.format(f"{name} {ref}")), EXCLUDING)
                code, output = self.run_script("--fix", root=root)
                assert code == 0 and "error" not in output, (template, ref, output)
                code, output = self.run_script("--stats", root=root)
                sign = ref.split()[0] if " " in ref else "§"
                aside = output[output.index("references set aside"):].replace(f"FamRoute {ref}", "REF") \
                    .replace(f"(cue: no {sign})", "(cue: no SIGN)")
                runs.append((self.files_of(root), aside))
            assert runs[0] == runs[1], (template, runs)
            counts = {"negation": "2 by a negation, 0 by a consumer cue",
                      "consumer": "0 by a negation, 2 by a consumer cue"}
            assert f"references set aside, creating no need: {counts[rule]}" in runs[1][1], (template, runs[1][1])
            for rel, line in (("FamRoute", 19), ("FamOther", 7)):
                assert f"{rule}: TauCetiRoadmap/Fam/{rel}/README.md:{line}: REF (cue:" in runs[1][1], (template, runs)

    def run_pairs(self, prefix: str, jobs: list[tuple[str, str, tuple[str, str]]]) -> dict:
        """Run `--fix`, then `--stats`, in parallel, for each (key, family, (FamRoute citer's line,
        FamOther.1.1's line)) on a tree of that family (`lettered`: `lettered_family`, citer B.2; `range`:
        `range_family`, citer 0.1): key -> the exit status of `--fix`, the (unit, excluded layer) of each
        need `--stats` lists as followed, sorted, the needs of the two citers, the written files and the
        output of `--fix` with those lines of `--stats`."""
        families = {"lettered": (lettered_family, "FamRoute.B.2"), "range": (range_family, "FamRoute.0.1")}

        def run(job):
            key, family, lines = job
            make, citer = families[family]
            root = self.root / f"{prefix}-{key}"
            self.tree(root, make(*lines), EXCLUDING)
            code, output = self.run_script("--fix", root=root)
            _code, stats = self.run_script("--stats", root=root)
            followed = "".join(line + "\n" for line in stats.splitlines() if line.startswith("    followed: "))
            items = self.items_of(root)
            return {"code": code, "followed": sorted(FOLLOWED_LINE.findall(stats)), "output": output + followed,
                    "needs": (items[citer]["needs"], items["FamOther.1.1"]["needs"]), "files": self.files_of(root)}

        with concurrent.futures.ThreadPoolExecutor(max_workers=min(16, os.cpu_count() or 4)) as pool:
            return dict(zip((key for key, _f, _l in jobs), pool.map(run, jobs)))

    def test_every_cell_of_a_layer_list_or_range_reads_as_its_controls(self) -> None:
        # each cell of `layer_grid` against each of its controls: the same exit status, the same excluded
        # layers followed for the same units, the same needs of the citing units, the same files (a list
        # also the same output, `§A.1` and `§8.1` written `Layer A` and `Layer 8`); with no cue exactly the
        # excluded layers of the cell are followed, under a cue none is and the citers need nothing
        cells = layer_grid()
        jobs = [(f"{n}-{k}", cell["family"], lines) for n, cell in enumerate(cells)
                for k, lines in (("form", cell["form"]), *cell["controls"].items())]
        results = self.run_pairs("grid", jobs)
        assert len(cells) == 2 ** 5 * len(CUES) + len(RANGES) * 4 * len(CUES)
        for n, cell in enumerate(cells):
            with self.subTest(cell["name"]):
                form = results[f"{n}-form"]
                for k in cell["controls"]:
                    control = results[f"{n}-{k}"]
                    for part in ("code", "followed", "needs", "files"):
                        assert form[part] == control[part], (cell["name"], k, part, form[part], control[part])
                    if cell["family"] == "lettered":
                        expected = control["output"].replace("§A.1", "Layer A").replace("§8.1", "Layer 8")
                        assert form["output"] == expected, (cell["name"], form["output"], control["output"])
                layers = sorted(layer for _unit, layer in form["followed"])
                citing = form["needs"][0 if cell["citer"] == "local" else 1]
                if cell["cue"] == "no cue":
                    assert form["code"] == 0 and layers == sorted(cell["excluded"]), (cell["name"], form["followed"])
                    assert all(f"FamRoute.{k}.1" in citing for k in cell["excluded"]), (cell["name"], form["needs"])
                else:
                    assert form["code"] == 0 and not layers, (cell["name"], form["followed"])
                    if cell["family"] == "range":
                        assert citing == [], (cell["name"], form["needs"])

    def test_every_form_reads_as_its_control_under_every_cue(self) -> None:
        # each pair of `form_cue_pairs` against its control: the same exit status, the same excluded
        # layers followed for the same units, the same needs and files; with no cue every form names
        # the excluded Layer 8 (or the layers of the lettered range), which is followed, under a cue on
        # all of it nothing
        pairs = form_cue_pairs()
        results = self.run_pairs("pair", [(f"{n}-{k}", "lettered", p[k]) for n, p in enumerate(pairs)
                                          for k in ("form", "control")])
        assert len(pairs) == len(REFERENCE_FORMS) * len(CUE_KINDS)
        for n, pair in enumerate(pairs):
            with self.subTest(pair["name"]):
                form, control = results[f"{n}-form"], results[f"{n}-control"]
                for part in ("code", "followed", "needs", "files"):
                    assert form[part] == control[part], (pair["name"], part, form[part], control[part])
                if pair["cue"] == "no cue":
                    assert form["code"] == 0 and form["followed"], (pair["name"], form["followed"])
                elif ";" not in pair["form"][0] + pair["form"][1]:
                    assert form["code"] == 0 and not form["followed"], (pair["name"], form["followed"])

    def test_composed_statements_read_as_they_mean(self) -> None:
        # every statement of `compose_cases`, all in one tree, read in process: the citer's needs and the
        # excluded layers whose needs it follows are what the statement means, and the net reports no layer the
        # statement does not name. With the statements `COMPOSE_UNREAD` keeps out: an excluded layer of FamRoute
        # a statement names (`compose_named`) is followed by the reader, reported by the net, or set aside by a
        # cue the reader reads; where not (the reader reads it as another roadmap's unit, a name before the list
        # governs it, or it is no mention: `NET_UNREAD_BOUNDS`), or where the net reports a layer the
        # structure gives to another roadmap (an id whose roadmap the reader leaves open), no more often than
        # counted there. A few dozen, one tree each, through the script as CI runs it: the exit status, the
        # needs `--stats` lists as followed, the net's report and the needs alike
        cases, kept_out, unread = compose_cases()
        assert len(cases) > 10000 and set(kept_out) <= set(COMPOSE_UNREAD), (len(cases), kept_out)
        generator, read, everything = load_generator(), {}, cases + unread
        for n in range(0, len(everything), 500):          # trees of a few hundred sections read fast
            compose_tree(self.root / f"composed{n}", everything[n:n + 500])
            read.update(compose_read(self.root / f"composed{n}", everything[n:n + 500], generator))
            shutil.rmtree(self.root / f"composed{n}")
        wrong = [(c["home"], c["text"], c["meaning"], read[c["citer"]][:2]) for c in cases
                 if read[c["citer"]][:2] != c["meaning"]]
        assert not wrong, (len(wrong), wrong[:20])
        missed, alarms, counts = collections.Counter(), collections.Counter(), collections.Counter()
        examples = collections.defaultdict(list)
        for c in everything:
            rule = c.get("rule", "read as meant")
            _needs, excluded, net, aside = read[c["citer"]]
            named = compose_named(c["home"], c["members"])
            counts[rule, "statements"] += 1
            counts[rule, "named"] += bool(named)
            counts[rule, "by the net"] += bool(named & net)
            if named - excluded - net - aside:
                missed[rule] += 1
                examples[rule, "missed"].append((c["home"], c["text"], named - excluded - net - aside))
            if net - named:
                alarms[rule] += 1
                examples[rule, "alarm"].append((c["home"], c["text"], net - named))
        print(f"\n{'statements':>10} {'named':>7} {'by net':>7} {'missed':>7} {'alarms':>7}  rule", file=sys.stderr)
        for rule in sorted({r for r, _ in counts}, key=lambda r: -counts[r, "statements"]):
            print(f"{counts[rule, 'statements']:>10} {counts[rule, 'named']:>7} {counts[rule, 'by the net']:>7} "
                  f"{missed[rule]:>7} {alarms[rule]:>7}  {rule}", file=sys.stderr)
        assert not missed["read as meant"] and not alarms["read as meant"], examples
        over = {rule: (missed[rule], alarms[rule]) for rule in set(missed) | set(alarms)
                if rule != "read as meant" and (missed[rule] > NET_UNREAD_BOUNDS[rule][0]
                                                or alarms[rule] > NET_UNREAD_BOUNDS[rule][1])}
        assert not over, (over, {k: v[:5] for k, v in examples.items() if k[0] in over})
        picks = [lambda c: c["paren"] == "whole" and c["home"] == "FamRoute" and " or " in c["text"],
                 lambda c: [m[2] for m in c["members"]] == ["front", "behind"],
                 lambda c: c["paren"] == "tail" and c["home"] == "FamOther",
                 lambda c: c["cue"] in ("negation after", "consumer after"),
                 lambda c: any("range" in m[0] for m in c["members"]) and c["cue"] != "no cue",
                 lambda c: bool(read[c["citer"]][2])]
        sample = [c for pick in picks for c in [c for c in cases if pick(c)][:4]] + cases[::len(cases) // 16][:16]

        def run(n_case):
            n, case = n_case
            one = self.root / f"composed-{n}"
            compose_tree(one, [case])
            code, output = self.run_script("--fix", root=one)
            _code, stats = self.run_script("--stats", root=one)
            needs = {tuple(slug.split(".", 1)) for slug in self.items_of(one)[case["citer"]]["needs"]}
            net = {(m.group(3) or m.group(4)).split(".")[0] for m in NET_REPORT.finditer(output)}
            return case, code, needs, {layer for _unit, layer in FOLLOWED_LINE.findall(stats)}, net

        with concurrent.futures.ThreadPoolExecutor(max_workers=min(16, os.cpu_count() or 4)) as pool:
            for case, code, needs, layers, net in pool.map(run, enumerate(sample)):
                meant_needs, meant_excluded = case["meaning"]
                assert (code, needs, layers, net) == (int(bool(net)), meant_needs, meant_excluded,
                                                      read[case["citer"]][2]), \
                    (case["home"], case["text"], code, needs, layers, net)

    def test_every_unread_form_of_the_review_is_reported(self) -> None:
        # each sentence of `BYPASS_FINDINGS` names an excluded unit in a form the reader once read not at all:
        # the reader follows it as a need (`--stats` lists it), or the net reports it; each in `BYPASS_UNREPORTED`
        # neither, for the reason given
        generator, unreported = load_generator(), []

        def reported(n, finding, where, what, layer):
            if isinstance(where, dict):
                family = adversarial_family(**where)
            elif isinstance(what, tuple):
                family = adversarial_family(**what[1])
            else:
                family = adversarial_family(what) if where == "local" else adversarial_family(other=what)
            root = self.root / f"bypass{n}"
            self.tree(root, family, EXCLUDING)
            goal = generator.Goal(generator.Tree(root), root / "umbrellas" / "GRH.toml",
                                  generator.load_config(root / "umbrellas" / "GRH.toml"))
            net = re.compile(rf"names FamRoute (?:Layer {re.escape(layer)},|§{re.escape(layer)}\.)")
            return any(f", in FamRoute Layer {layer} (" in e for e in goal.excluded_problems()) or any(
                net.search(u) for u in goal.unread)

        for n, (finding, where, what, layer) in enumerate(BYPASS_FINDINGS):
            if not reported(n, finding, where, what, layer):
                unreported.append((finding, what))
        assert not unreported, unreported
        for n, (finding, where, sentence) in enumerate(BYPASS_UNREPORTED):
            assert not reported(f"kept{n}", finding, where, sentence, "8"), (finding, sentence)
        # as CI runs it: `--fix` writes the files and exits 1, the check exits 1, `--stats` counts the error
        for n, (where, sentence) in enumerate((("local", "the L-functions of Layer 8."),
                                               ("other", "FamRoute's Layer 8."), ("local", "Layers 3 to 9."),
                                               ("local", "Alpha §1.2, §10.1."))):
            root = self.root / f"bypass-cli{n}"
            self.tree(root, adversarial_family(sentence) if where == "local" else adversarial_family(other=sentence),
                      EXCLUDING)
            code, output = self.run_script("--fix", root=root)
            assert code == 1 and "wrote umbrellas/GRH-targets.md" in output and \
                "in a form that is not read" in output, (sentence, output)
            code, check = self.run_script(root=root)
            assert code == 1 and "in a form the generator does not read" in check and "out of sync" not in check, \
                (sentence, check)
            code, stats = self.run_script("--stats", root=root)
            assert code == 0 and "in a form that is not read (errors): 1" in stats, (sentence, stats)

    def test_the_review_regressions_read_as_main_does(self) -> None:
        # forms once read worse than before (F1, F2, F4) and a crash (F18): a parenthesis of a number and a capital
        # stays an aside (`(1-T)`); after `Layer k or` an id with a dot opens a list of sections, whose range
        # lists its inside; a capitalised word after a spaced dash or a comma, or a parenthesis of numbers
        # joined by `or`, is no lettered layer (`Layer 9 – A priori`), while a lettered layer closing a list
        # with `and` is one (`Layers B and A supply`); a superscript in an id breaks nothing
        three = adversarial_family()["Fam/FamRoute"].replace("### 3.2 Three two\n",
                                                             "### 3.2 Three two\n\n### 3.3 Three three\n")
        cases = [("local", "the factor det(1-T) from §3.1 and Layer 9.", ["FamRoute.3.1", "FamRoute.9.1"], []),
                 ("local", "the projector (1-P) and §3.2.", ["FamRoute.3.2"], []),
                 ("local", "Layer 9 or 3.1–3.3.", ["FamRoute.3.1", "FamRoute.3.2", "FamRoute.3.3", "FamRoute.9.1"], []),
                 ("local", "Layer 1 or 3.1–9.1.", ["FamRoute.1.1", "FamRoute.1.10", "FamRoute.3.1", "FamRoute.3.2",
                                                   "FamRoute.3.3", "FamRoute.8.1", "FamRoute.8.2", "FamRoute.9.1"],
                  ["8"]),
                 ("other", "FamRoute Layer 9 – A priori bounds.", ["FamRoute.9.1"], []),
                 ("local", "Layer 9 PD duality.", ["FamRoute.9.1"], []),
                 ("other", "FamRoute Layers 3 and 9, PD spaces.",
                  ["FamRoute.3.1", "FamRoute.3.2", "FamRoute.3.3", "FamRoute.9.1"], []),
                 ("local", "the base (Layer 9, A) and Layer 3.", ["FamRoute.3.1", "FamRoute.3.2", "FamRoute.3.3"], []),
                 ("local", "§9.1 (1 or 8).", ["FamRoute.9.1"], []),
                 ("other", "FamRoute Layers B and A supply the base.", ["FamRoute.A.1"], ["A"])]
        for n, (where, sentence, needs, layers) in enumerate(cases):
            root = self.root / f"review{n}"
            route = three.replace("*Needs:* B.1.\n", f"*Needs:* {sentence}\n", 1) if where == "local" else three
            family = adversarial_family(**{"Fam/FamRoute": route}, **({} if where == "local" else {"other": sentence}))
            self.tree(root, family, EXCLUDING)
            code, output = self.run_script("--fix", root=root)
            _code, stats = self.run_script("--stats", root=root)
            citer = "FamRoute.B.2" if where == "local" else "FamOther.1.1"
            got = (code, sorted(self.items_of(root)[citer]["needs"]),
                   sorted({k for _u, k in FOLLOWED_LINE.findall(stats)}))
            assert got == (0, needs, layers), (sentence, got, output, stats)
        root = self.root / "superscript"
        self.tree(root, adversarial_family("§8.1²3."), EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert "Traceback" not in output and "names FamRoute §8.1, a unit of a layer" in output, output

    def test_the_net_reports_nothing_the_reader_accounts_for(self) -> None:
        # no report where no unit outside the goal is named, or where the reader reads the name: another
        # roadmap's §8.1 in a statement that does not name FamRoute, or does but names Alpha's §8.1 too; a
        # statement inside the excluded layer; running text, the label named in it included; a reference a
        # cue the reader reads sets aside; integers in prose
        inside = adversarial_family()["Fam/FamRoute"].replace(
            "### 8.2 Second under it\n", "### 8.2 Second under it\n\n*Needs:* 8.1, Layer 10 and FamRoute §A.1.\n")
        prose = ("B.1.\n\nIn standard terms, Layer 8 is the comparison, §8.1 its first step and 10.1 its last. The "
                 "*Needs:* lines here name the route; Layer 8 is not part of it. Each section lists its inputs; "
                 "*Needs:* at the end of a statement names them, and the L-functions of Layer 8 none.")
        cases = [("another roadmap's §8.1", adversarial_family(other="Alpha §8.1."), ["FamRoute.B.1"], ["Alpha.8.1"]),
                 ("FamRoute and Alpha's §8.1", adversarial_family(other="FamRoute §9.1 and Alpha §8.1."),
                  ["FamRoute.B.1"], ["Alpha.8.1", "FamRoute.9.1"]),
                 ("inside the excluded layer", adversarial_family(**{"Fam/FamRoute": inside}), ["FamRoute.B.1"],
                  ["Alpha.1.2"]),
                 ("running text", adversarial_family(prose), ["FamRoute.B.1"], ["Alpha.1.2"]),
                 ("a cue the reader reads", adversarial_family("B.1; no Layer 8 input; §9.1, not §8.1."),
                  ["FamRoute.9.1", "FamRoute.B.1"], ["Alpha.1.2"]),
                 ("integers in prose", adversarial_family("B.1 (in 8 steps) and Layer 9, for 8 of the 10 cases."),
                  ["FamRoute.9.1", "FamRoute.B.1"], ["Alpha.1.2"])]
        for n, (name, family, local, other) in enumerate(cases):
            root = self.root / f"quiet{n}"
            self.tree(root, family, EXCLUDING)
            code, output = self.run_script("--fix", root=root)
            assert code == 0 and "error" not in output, (name, output)
            items = self.items_of(root)
            assert (sorted(items["FamRoute.B.2"]["needs"]), sorted(items["FamOther.1.1"]["needs"])) == (local, other), \
                (name, items["FamRoute.B.2"], items["FamOther.1.1"])
            code, stats = self.run_script("--stats", root=root)
            assert "in a form that is not read (errors): 0" in stats, (name, stats)

    def test_the_net_reads_each_occurrence_as_the_text_shows_it(self) -> None:
        # each sentence of `NET_OCCURRENCES`: the excluded layer it names followed by the reader or reported by the
        # net, or neither; as CI runs it, for a few: the exit status and the net's report
        generator, wrong = load_generator(), []
        for n, (where, sentence, layer) in enumerate(NET_OCCURRENCES):
            root = self.root / f"occurrence{n}"
            self.tree(root, adversarial_family(sentence) if where == "local" else adversarial_family(other=sentence),
                      EXCLUDING)
            goal = generator.Goal(generator.Tree(root), root / "umbrellas" / "GRH.toml",
                                  generator.load_config(root / "umbrellas" / "GRH.toml"))
            reports = goal.excluded_problems() + goal.unread
            named = {m.group(1) for m in re.finditer(r"(?:, in FamRoute Layer |names FamRoute (?:Layer |§))([^\s,.(]+)",
                                                     "\n".join(reports))}
            if (named != {layer}) if layer else bool(reports):
                wrong.append((sentence, reports))
        assert not wrong, wrong
        for n, (sentence, code_meant) in enumerate((("no FamRoute §8.1 input; uniqueness uses FamRoute's §8.1.", 1),
                                                    ("FamRoute Layer [8](#layer-8).", 1), ("FamRoute LAYER 8.", 1),
                                                    ("B.1 (Skinner §8.1, p. 15).", 0))):
            root = self.root / f"occurrence-cli{n}"
            self.tree(root, adversarial_family(other=sentence), EXCLUDING)
            code, output = self.run_script("--fix", root=root)
            assert code == code_meant and ("in a form that is not read" in output) == bool(code_meant), \
                (sentence, output)

    def test_an_explicit_of_name_and_a_fenced_example_name_nothing_of_the_route(self) -> None:
        # `§10.1 of Alpha`, Alpha having no §10.1, is Alpha's: no report on FamRoute's §10.1, and `--stats` lists it
        # among the ids not resolved; `FamRoute §8.1` in a fenced example under `### Dependencies` is read by
        # neither the reader nor the net
        root = self.root / "of-alpha"
        self.tree(root, adversarial_family("§10.1 of Alpha."), EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        code, stats = self.run_script("--stats", root=root)
        assert "Alpha §10.1" in stats and "in a form that is not read (errors): 0" in stats, stats
        other = ("# Roadmap: other\n\n## Layer 1: citing\n\n### 1.1 Cites\n\nText.\n\n### Dependencies\n\n"
                 "Alpha §1.2.\n\n```\nFamRoute §8.1, FamRoute Layer 8\n```\n")
        root = self.root / "fenced"
        self.tree(root, adversarial_family(**{"Fam/FamOther": other}), EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        assert self.items_of(root)["FamOther.1.1"]["needs"] == ["Alpha.1.2"], self.items_of(root)["FamOther.1.1"]

    def test_fenced_blocks_pair_as_in_commonmark(self) -> None:
        # a fence closes at the first later fence line of its character, at least as long, with nothing after
        # it: an empty block does not swallow the text after it, a longer fence holds a shorter one, a tilde
        # fence is a fence, and an unclosed one runs to the end of the README; neither the reader nor the net
        # reads a citation inside a block
        def deps(text):
            return adversarial_family(**{"Fam/FamOther": "# Roadmap: other\n\n## Layer 1: citing\n\n### 1.1 Cites\n\n"
                                                         "Text.\n\n### Dependencies\n\n" + text})
        cases = [("an empty block, then a citation, then a block",
                  "Alpha §1.2.\n\n```\n```\n\nFamRoute §8.1.\n\n```\nexample\n```\n",
                  ["Alpha.1.2", "FamRoute.8.1"]),
                 ("an empty block alone", "Alpha §1.2.\n\n```\n```\n\nFamRoute §9.1.\n", ["Alpha.1.2", "FamRoute.9.1"]),
                 ("a block of four backticks holding one of three",
                  "Alpha §1.2.\n\n````markdown\n```\nFamRoute §8.1\n```\nFamRoute §3.1\n````\n\nFamRoute §9.1.\n",
                  ["Alpha.1.2", "FamRoute.9.1"]),
                 ("a tilde fence", "Alpha §1.2.\n\n~~~\nFamRoute §8.1\n~~~\n\nFamRoute §9.1.\n",
                  ["Alpha.1.2", "FamRoute.9.1"]),
                 ("an unclosed fence", "Alpha §1.2.\n\n```\nFamRoute §8.1\n", ["Alpha.1.2"])]
        for n, (name, text, needs) in enumerate(cases):
            root = self.root / f"fence{n}"
            self.tree(root, deps(text), UMBRELLA)
            code, output = self.run_script("--fix", root=root)
            assert code == 0, (name, output)
            got = self.items_of(root)["FamOther.1.1"]["needs"]
            assert sorted(got) == needs, (name, got)
        root = self.root / "fence-excluding"
        self.tree(root, deps(cases[0][1]), EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and self.items_of(root)["FamOther.1.1"]["needs"] == ["Alpha.1.2", "FamRoute.8.1"], output
        code, output = self.run_script(root=root)
        assert code == 0 and "Umbrellas in sync" in output, output
        code, output = self.run_script("--stats", root=root)
        assert "followed: TauCetiRoadmap/Fam/FamOther/README.md:16: FamOther.1.1 needs FamRoute §8.1, in FamRoute " \
               f"Layer 8 ({COMPARISON})\n" in output and "needs of them from the goal, followed: 1\n" in output, output

    def test_headings_pair_fences_as_the_reader_does(self) -> None:
        # the heading scanner and the reader take the blocks of a README from its own lines: a block of four backticks
        # holding a line of three ends at the next line of four, so the *Needs:* paragraph and the heading after it
        # are live; backticks do not close a tilde fence, nor does a shorter fence or one with text after it close a
        # fence, and a longer one does; three backticks with a backtick after them open nothing, nor does a fence at
        # four spaces; an empty block hides nothing; an unclosed one runs to the end; a heading in a block defines no
        # unit and a *Needs:* line in one needs nothing; a fence closes before a CRLF line break; a roadmap's name
        # in code font after backticks, the README's own name in words on a line of a block, or a name in words
        # whose line break the reader moves, changes no block of the reader. Each line with text is a row of
        # `definitions` exactly when the reader's text keeps it
        def other(body, eol="\n"):
            readme = "# Roadmap: other\n\n### 1.1 Cites the route\n\n" + body
            return adversarial_family(**{"Fam/FamOther": readme.replace("\n", eol)})
        fixture = "````markdown\n```\n````\n\n*Needs:* FamRoute §8.1."
        alpha, after = "*Needs:* Alpha §1.2.\n\n", "\n\n### 1.3 After the block\n\n*Needs:* FamRoute §9.1.\n"
        live = {"FamOther.1.1": ["FamRoute.8.1"], "FamOther.1.3": ["FamRoute.9.1"]}
        behind = {"FamOther.1.1": ["Alpha.1.2"], "FamOther.1.3": ["FamRoute.9.1"]}
        cases = [("four backticks holding three", other(fixture + after), live),
                 ("a tilde fence holding backticks", other(alpha + "~~~\n```\n### 1.2 Inside\n~~~" + after), behind),
                 ("a shorter closing fence", other(alpha + "````\n```\n### 1.2 Inside\n````" + after), behind),
                 ("a longer closing fence", other(alpha + "```\n### 1.2 Inside\n`````" + after), behind),
                 ("a closing fence with text after it", other(alpha + "```\n``` text\n### 1.2 Inside\n```" + after),
                  behind),
                 ("a backtick after three", other(alpha + "```x``` is code." + after), behind),
                 ("a fence at four spaces", other(alpha + "    ```\n### 1.2 Not in a block\n    ```" + after),
                  {**behind, "FamOther.1.2": []}),
                 ("an empty block", other(alpha + "```\n```" + after), behind),
                 ("a heading and a *Needs:* line in a block",
                  other(alpha + "```markdown\n### 1.2 An example\n\n*Needs:* FamRoute §8.1.\n```" + after), behind),
                 ("an unclosed block", other(alpha + "```" + after), {"FamOther.1.1": ["Alpha.1.2"]}),
                 ("CRLF line breaks", other(alpha + "```\nexample\n```" + after, "\r\n"), behind),
                 ("a name in code font after backticks", other("``` `Alpha`\n\n*Needs:* FamRoute §8.1." + after), live),
                 ("the README's own name in words in a block",
                  other("~~~\n~~~ Fam-Other\n§1.1 is an example\n~~~\n\n*Needs:* FamRoute §8.1." + after), live),
                 ("a name in words across a line break",
                  other("*Needs:* Fam\nRoute §8.1.\n\n```\nexample\n```" + after), live)]
        generator = load_generator()
        for n, (name, family, units) in enumerate(cases):
            root = self.root / f"heading-fence{n}"
            self.tree(root, family, UMBRELLA)
            code, output = self.run_script("--fix", root=root)
            assert code == 0, (name, output)
            got = {slug: sorted(item["needs"]) for slug, item in self.items_of(root).items()
                   if slug.startswith("FamOther.")}
            assert got == units, (name, got)
            tree = generator.Tree(root)
            rm = tree.roadmaps["FamOther"]
            tree.refs(rm)
            rows, plain = {no for no, *_ in rm.readme.rows}, rm.plain.split("\n")
            assert all((no in rows) == bool(plain[no - 1].strip()) for no, line in enumerate(rm.readme.lines, 1)
                       if line.strip()), name
        # with the supplier excluded the live need is followed, and a name of its layer that the reader does not read
        # fails the check
        root = self.root / "heading-fence-excluding"
        self.tree(root, other(fixture + after), EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and self.items_of(root)["FamOther.1.1"]["needs"] == ["FamRoute.8.1"], output
        code, output = self.run_script("--stats", root=root)
        assert "followed: TauCetiRoadmap/Fam/FamOther/README.md:9: FamOther.1.1 needs FamRoute §8.1, in FamRoute " \
               f"Layer 8 ({COMPARISON})\n" in output, output
        root = self.root / "heading-fence-unread"
        self.tree(root, other("````markdown\n```\n````\n\n*Needs:* FamRoute's Layer 8.\n"), EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert code == 1 and "TauCetiRoadmap/Fam/FamOther/README.md:9: names FamRoute Layer 8," in output, output
        code, output = self.run_script(root=root)
        assert code == 1 and "in a form the generator does not read" in output, output

    def test_a_title_that_matches_no_heading_is_named(self) -> None:
        # an `exclude_layers` title that no layer heading has excludes nothing and is no error; `--stats` names it
        root = self.root / "unmatched"
        self.tree(root, adversarial_family(), UMBRELLA + 'exclude_layers = ["Comparison with the standard theory", '
                                                         '"comparison with the standard theory"]\n')
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        code, stats = self.run_script("--stats", root=root)
        assert "exclude_layers titles that match no layer heading: 1; 'comparison with the standard theory'" in stats, \
            stats

    def test_a_parenthesised_list_reads_as_the_list(self) -> None:
        # a parenthesis of ids joined by `or`, `, or` or `, and` is read as the list it holds: `(Layers 8 or 9)` on
        # B.2's line is the need of 8.1, followed, and of 9.1 that `Layers 8 or 9` is, and under a negation
        # nothing
        for i, refs in enumerate(("Layers 8 or 9", "§8.1 or §9.1", "Layer 8, or Layer 9", "§8.1, and §9.1")):
            runs = []
            for j, line in enumerate((refs, f"({refs})", f"no {refs} input", f"no ({refs}) input")):
                root = self.root / f"paren-list{i}{j}"
                self.tree(root, lettered_family(line, "Alpha §1.2"), EXCLUDING)
                code, output = self.run_script("--fix", root=root)
                _code, stats = self.run_script("--stats", root=root)
                runs.append((code, FOLLOWED_LINE.findall(stats), self.items_of(root)["FamRoute.B.2"]["needs"]))
            assert runs[0] == runs[1] == (0, [("FamRoute.B.2", "8")], ["FamRoute.8.1", "FamRoute.9.1"]), (refs, runs)
            assert runs[2] == runs[3] == (0, [], []), (refs, runs)

    def test_an_id_before_of_name_is_that_roadmaps(self) -> None:
        # `FamRoute §9.1 or §8.1 of Alpha` names FamRoute's §9.1 and Alpha's §8.1, each once, as
        # `FamRoute §9.1 or Alpha §8.1` does; so with `and`, `,`, layers, and after `§9.1 of FamRoute`
        alpha = SUPPLIERS["Alpha"] + "\n## Layer 8: eight\n\n### 8.1 Alpha's eight\n"
        lines = ("FamRoute §9.1 or Alpha §8.1", "FamRoute §9.1 or §8.1 of Alpha", "FamRoute §9.1 and §8.1 of Alpha",
                 "FamRoute §9.1, §8.1 of Alpha", "FamRoute Layer 9 or Layer 8 of Alpha",
                 "§9.1 of FamRoute, §8.1 of Alpha")
        for i, line in enumerate(lines):
            root = self.root / f"of-name{i}"
            self.tree(root, {**lettered_family("B.1", line), "Alpha": alpha}, EXCLUDING)
            code, output = self.run_script("--fix", root=root)
            assert code == 0 and "error" not in output, (line, output)
            needs = self.items_of(root)["FamOther.1.1"]["needs"]
            assert needs == ["Alpha.8.1", "FamRoute.9.1"], (line, needs)
        # `of Layer 8` names no roadmap: `§8.1 of Layer 8` goes on with FamRoute's list (an excluded layer, followed);
        # the net reports `Layer 8` itself, which the reader does not read
        root = self.root / "of-layer"
        self.tree(root, {**lettered_family("B.1", "FamRoute §9.1 and §8.1 of Layer 8"), "Alpha": alpha}, EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert code == 1 and self.items_of(root)["FamOther.1.1"]["needs"] == ["FamRoute.8.1", "FamRoute.9.1"], output
        assert "README.md:7: names FamRoute Layer 8, a unit of a layer" in output, output
        assert "names FamRoute §8.1" not in output, output
        code, output = self.run_script("--stats", root=root)
        assert followed_need("other", "§8.1", "8") in output, output

    def test_of_and_a_word_that_names_no_roadmap_keeps_the_citation(self) -> None:
        # `of` and a capitalised word that names no roadmap leave a citation whole: `FamRoute §8.1 of Fermat’s last
        # theorem` names the excluded §8.1, followed, `Alpha §1.2 of Fermat’s last theorem` needs Alpha.1.2. `of
        # Alpha`, in every form the reverse reader takes (`of_name`: plain, possessive, before a comma or a full stop,
        # in code font, with the package prefix, in bold, after `the roadmap`), gives §8.1 to Alpha once; `of
        # Alphabet` and `of Alph` name no roadmap, and §8.1 stays FamRoute's
        alpha = SUPPLIERS["Alpha"] + "\n## Layer 8: eight\n\n### 8.1 Alpha's eight\n"
        cases = [("the proof in FamRoute §8.1 of Fermat’s last theorem", True, ["FamRoute.8.1"]),
                 ("the proof in Alpha §1.2 of Fermat’s last theorem", False, ["Alpha.1.2"])]
        cases += [(f"FamRoute §9.1 or §8.1 of {name}", False, ["Alpha.8.1", "FamRoute.9.1"])
                  for name in ("Alpha", "Alpha’s eight", "Alpha, as stated", "`Alpha`", "TauCetiRoadmap.Alpha",
                               "**Alpha**", "the roadmap Alpha")]
        cases += [(f"FamRoute §9.1 or §8.1 of {word}", True, ["FamRoute.8.1", "FamRoute.9.1"])
                  for word in ("Alphabet soup", "Alph")]

        def run(n_case):
            n, (line, followed, needs) = n_case
            root = self.root / f"of-word{n}"
            self.tree(root, {**lettered_family("B.1", line), "Alpha": alpha}, EXCLUDING)
            got, output = self.run_script("--fix", root=root)
            _code, stats = self.run_script("--stats", root=root)
            return line, (got, FOLLOWED_LINE.findall(stats), self.items_of(root)["FamOther.1.1"]["needs"]), \
                (0, [("FamOther.1.1", "8")] if followed else [], needs)

        with concurrent.futures.ThreadPoolExecutor(max_workers=min(16, os.cpu_count() or 4)) as pool:
            for line, got, expected in pool.map(run, enumerate(cases)):
                assert got == expected, (line, got, expected)

    def test_of_and_a_word_that_names_no_roadmap_keeps_an_own_id(self) -> None:
        # on a section of the root family, `§8.1 of Fermat’s last theorem` is the roadmap's own §8.1, in an excluded
        # layer: a need, followed, which `--stats` lists; `§9.1 of …` is a need; so for `Layer 8 of …` and `Layer 9
        # of …`; `§8.1 of Alpha` is Alpha's (`of_name`), and nothing is followed
        alpha = SUPPLIERS["Alpha"] + "\n## Layer 8: eight\n\n### 8.1 Alpha's eight\n"
        cases = [("the proof in §8.1 of Fermat’s last theorem", ["FamRoute.8.1"], "§8.1"),
                 ("the proof in §9.1 of Fermat’s last theorem", ["FamRoute.9.1"], None),
                 ("the proof in Layer 8 of Fermat’s last theorem", ["FamRoute.8.1"], "Layer 8"),
                 ("the proof in Layer 9 of Fermat’s last theorem", ["FamRoute.9.1"], None),
                 ("the proof in §8.1 of Alpha", ["Alpha.8.1"], None)]
        for i, (line, needs, followed) in enumerate(cases):
            root = self.root / f"own-of-word{i}"
            self.tree(root, {**lettered_family(line, "Alpha §1.2"), "Alpha": alpha}, EXCLUDING)
            got, output = self.run_script("--fix", root=root)
            assert got == 0 and "error" not in output, (line, output)
            assert self.items_of(root)["FamRoute.B.2"]["needs"] == needs, (line, self.items_of(root)["FamRoute.B.2"])
            got, output = self.run_script(root=root)
            assert got == 0, (line, output)
            got, stats = self.run_script("--stats", root=root)
            assert (followed_need("local", followed, "8") in stats) if followed else "    followed: " not in stats, \
                (line, stats)

    def test_a_quoted_heading_wrapped_over_a_line_ends_at_its_quote(self) -> None:
        # a cue after a quoted heading reaches it when the heading wraps onto the next line of its paragraph
        for i, line in enumerate(('FamRoute, "Layer 8: the comparison" is not needed',
                                  'FamRoute, "Layer 8: the\ncomparison" is not needed')):
            root = self.root / f"quoted{i}"
            self.tree(root, lettered_family("B.1", line), EXCLUDING)
            code, output = self.run_script("--fix", root=root)
            assert code == 0 and "error" not in output and self.items_of(root)["FamOther.1.1"]["needs"] == [], output

    def test_a_cue_governs_a_local_range_whole(self) -> None:
        # a cue on a range of the roadmap's own layers governs it whole, both ends and the layers between:
        # `no Layers C–9 input` in B.2 is no need, of an excluded layer or another, as the range spelled out in
        # B.2 and the range after `FamRoute` in FamOther are; so `used by`, a negation after it, and a numeric
        # range. Without the cue, the excluded layers inside the range are followed
        bare = self.root / "range-uncued"
        self.tree(bare, lettered_family("Layers C–9", "Alpha §1.2"), EXCLUDING)
        code, output = self.run_script("--fix", root=bare)
        assert code == 0 and self.items_of(bare)["FamRoute.B.2"]["needs"] == [
            "FamRoute.PD.1", "FamRoute.ALS.F.1", "FamRoute.8.1", "FamRoute.9.1"], output
        sentences = ("no Layers C–9 input", "used by Layers C–9", "Layers C–9 are not needed", "no Layers 8–9 input")
        for i, sentence in enumerate(sentences):
            spelled_out = sentence.replace("C–9", "C, PD, ALS.F, 8 and 9").replace("8–9", "8 and 9")
            for j, (local, other, citer) in enumerate(((sentence, "Alpha §1.2", "FamRoute.B.2"),
                                                       (spelled_out, "Alpha §1.2", "FamRoute.B.2"),
                                                       ("B.1", sentence.replace("Layers", "FamRoute Layers"),
                                                        "FamOther.1.1"))):
                root = self.root / f"range-cued{i}{j}"
                self.tree(root, lettered_family(local, other), EXCLUDING)
                code, output = self.run_script("--fix", root=root)
                assert code == 0 and "error" not in output, (local, other, output)
                needs = self.items_of(root)[citer]["needs"]
                assert needs == [], (local, other, needs)
                joined = [s for s in self.items_of(root) if s.startswith(("FamRoute.PD", "FamRoute.ALS", "FamRoute.8"))]
                assert not joined, (local, other, joined)
                code, output = self.run_script(root=root)
                assert code == 0 and "Umbrellas in sync" in output, (local, other, output)

    def test_a_mixed_layer_list_keeps_its_qualifier(self) -> None:
        # `FamRoute Layers B and 8` names FamRoute Layer B, of the goal, which needs nothing, and FamRoute Layer 8,
        # excluded, which is followed: the needs, the report of `--stats` and the files of the two written apart
        runs = []
        for i, other in enumerate(("FamRoute Layers B and 8", "FamRoute Layer B; FamRoute Layer 8")):
            root = self.root / f"mixed-list{i}"
            self.tree(root, lettered_family("B.1", other), EXCLUDING)
            code, output = self.run_script("--fix", root=root)
            assert code == 0 and "error" not in output, (other, output)
            assert self.items_of(root)["FamOther.1.1"]["needs"] == ["FamRoute.8.1"], (other, self.items_of(root))
            check_code, check_output = self.run_script(root=root)
            assert check_code == 0 and "Umbrellas in sync" in check_output, (other, check_output)
            _code, stats = self.run_script("--stats", root=root)
            assert followed_need("other", "Layer 8", "8") in stats, (other, stats)
            followed = [line for line in stats.splitlines() if line.startswith("    followed: ")]
            runs.append((code, output, followed, self.files_of(root)))
        assert runs[0] == runs[1], runs

    def test_a_negation_governs_a_list_that_holds_a_lettered_layer(self) -> None:
        # `no` governs the whole list `FamRoute Layer A and FamRoute §8.1`, as it does with `FamRoute §A.1`
        # in place of the layer: no error, the same files, the same references set aside
        runs = []
        for i, ref in enumerate(("Layer A", "§A.1")):
            root = self.root / f"negated-list{i}"
            self.tree(root, lettered_family("B.1", f"no FamRoute {ref} and FamRoute §8.1 input"), EXCLUDING)
            code, output = self.run_script("--fix", root=root)
            assert code == 0 and "error" not in output, (ref, output)
            code, output = self.run_script(root=root)
            assert code == 0 and "Umbrellas in sync" in output, (ref, output)
            code, output = self.run_script("--stats", root=root)
            aside = output[output.index("references set aside"):].replace(f"FamRoute {ref}", "REF")
            runs.append((self.files_of(root), aside))
        assert runs[0] == runs[1], runs
        assert "references set aside, creating no need: 2 by a negation, 0 by a consumer cue" in runs[0][1], runs
        assert "negation: TauCetiRoadmap/Fam/FamOther/README.md:7: FamRoute §8.1 (cue: no)" in runs[0][1], runs

    def test_a_layer_range_with_a_lettered_end_runs_in_readme_order(self) -> None:
        # lettered ids have no order but the README's: `Layers C–9` is C, PD, ALS.F, 8 and 9, the layer
        # headings of one level from one end to the other, so the excluded PD, ALS.F and 8 inside it are
        # needs, followed, and so is 9; `Layers 9–C`, whose ends come the other way, is its two ends, reported
        # as a numeric range that cannot be listed is
        root = self.root / "range-mixed"
        self.tree(root, lettered_family("Layers C–9", "FamRoute Layers C–9"), EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        code, stats = self.run_script("--stats", root=root)
        assert "needs of them from the goal, followed: 6\n" in stats, stats
        for citer, layer in itertools.product(("local", "other"), ("PD", "ALS.F", "8")):
            assert followed_need(citer, f"Layer {layer}", layer) in stats, (citer, layer, stats)
        items = self.items_of(root)
        assert items["FamRoute.B.2"]["needs"] == items["FamOther.1.1"]["needs"] == [
            "FamRoute.PD.1", "FamRoute.ALS.F.1", "FamRoute.8.1", "FamRoute.9.1"], items
        root = self.root / "range-reversed"
        self.tree(root, lettered_family("Layers 9–C", "FamRoute Layers 9–C"), EXCLUDING)
        code, output = self.run_script("--fix", root=root)
        assert code == 0 and "error" not in output, output
        items = self.items_of(root)
        assert items["FamRoute.B.2"]["needs"] == items["FamOther.1.1"]["needs"] == ["FamRoute.9.1"], items
        code, output = self.run_script("--stats", root=root)
        assert "ranges whose inner ids could not be listed (both ends kept): 2" in output, output
        assert "    FamRoute:19: *Needs:* 9–C\n" in output and "    FamOther:7: FamRoute 9–C\n" in output, output

    def test_a_layer_title_may_end_in_a_hash(self) -> None:
        # as in CommonMark, a closing run of `#` is one after a space: `C#` keeps its `#`, `C ##` is `C`
        route = """# Roadmap: route

## Layer 1: C#

### 1.1 Under C sharp

## Layer 2: C ##

### 2.1 Under C, with a closing run

### 2.2 Over F#
"""
        family = {"Fam": "# Roadmap: f\n\n- [Route](FamRoute/README.md)\n", "Fam/FamRoute": route, **SUPPLIERS}
        for i, (title, kept) in enumerate([("C#", ["2.1", "2.2"]), ("C", ["1.1"])]):
            root = self.root / f"hash{i}"
            self.tree(root, family, UMBRELLA + f'exclude_layers = ["{title}"]\n')
            code, output = self.run_script("--fix", root=root)
            assert code == 0 and "error" not in output, output
            items = self.items_of(root)
            route_items = sorted(s[len("FamRoute."):] for s in items if s.startswith("FamRoute."))
            assert route_items == kept, (title, route_items)
            if title == "C#":                  # an item's title keeps its final `#` as well
                assert items["FamRoute.2.2"]["desc"] == "§2.2 Over F#", items["FamRoute.2.2"]

    def test_the_sync_checks_what_it_wrote_before_it_stages_it(self) -> None:
        # the check runs on the files `--fix` wrote, outside any condition and before they are
        # staged: the commit is made from what is staged, so a run whose check fails stops
        # (`set -e`) with no umbrella file in it
        workflow = SCRIPT.parents[2] / ".github" / "workflows" / "sync-main.yml"
        lines = [line.strip() for line in workflow.read_text(encoding="utf-8").splitlines()]
        start = lines.index("id: umbrellas")
        end = next(i for i in range(start, len(lines)) if lines[i].startswith("- name:"))
        step = lines[start:end]
        assert "set -euo pipefail" in step, step
        assert not [line for line in step if "without that need" in line], step    # the comments state the rule

        def first(test) -> int:
            return next(i for i, line in enumerate(step) if test(line))
        fix = first(lambda line: line == "python3 .github/scripts/gen_umbrella.py --fix")
        check = first(lambda line: line == "python3 .github/scripts/gen_umbrella.py")
        stage = first(lambda line: line == "git add umbrellas")
        unchanged = first(lambda line: "git diff --cached --quiet" in line)
        assert fix < check < stage < unchanged, (fix, check, stage, unchanged)


if __name__ == "__main__":
    unittest.main()
