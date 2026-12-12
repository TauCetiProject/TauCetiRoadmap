# Goals

A goal is a public, named objective: a short file that says which roadmap sections someone wants
formalized. Everything those sections need, across roadmaps, is read from the roadmaps' READMEs
and published beside it. A goal restates no mathematics, so it cannot drift from the roadmaps.

## The goal file

`goals/NAME.toml`, written by hand:

```toml
description = "Foundations for the p-adic Simpson correspondence"
exclude = [{ roadmap = "AInfCohomology", layer = "AI.6" }]

[[root]]
roadmap = "PerfectoidSpaces"
sections = ["P1.18", "P2.4"]

[[root]]
roadmap = "AInfCohomology"        # no sections: the whole roadmap
```

- **`description`** says what the goal is for and whom it serves.
- There is no owner field: `git blame` on the goal file says who set each root, and changes to
  goal files are approved as roadmap changes are.
- **`[[root]]`**, one or more. `roadmap` is the roadmap's id, its directory's name, or its path
  (`Completed/IntegralLattices`); see "Filing a roadmap" in the [README](../README.md) for ids.
  A name that could mean an archived roadmap or an active one is an error: write the id or the
  path of the one you mean. `sections` lists ids as the README writes them (`P1.18`, or
  `Layer 3` for a layer); without it, the root is every section of the roadmap.
- **`exclude`**, optional: layers outside the goal, each by roadmap and layer id (`AI.6` for
  `## Layer AI.6: ...`). A unit of an excluded layer is in the goal only when something in the
  goal needs it, and then with what it needs. A root section inside an excluded layer is in the
  goal.

A root, a section or an excluded layer that does not resolve fails the check.

A root in a roadmap under `Completed/` resolves. Its sections are items marked done, with an
`archived:` clause, and need nothing: archival declares them complete. A section of an archived
roadmap that an item cites is in the goal in the same way, done and never assigned; the citing
item's `needs:` leaves it out, since it is satisfied.

## What is generated

`goals/NAME-items.md`, by `.github/scripts/gen_goals.py`: every section the roots need, directly
or through other sections, each with its `needs:` list, in the item format of a target list.
Dependencies are read as for the umbrellas (`.github/scripts/README.md`, `gen_umbrella.py`), with
two additions: a list joined by `or` on a *Needs:* line (`§2.1 or §2.4`) is a choice of route, none
of which is a need, and a layer whose own text, outside its sections, states needs is an item for
that text beside its sections. An item the README does not settle is marked `[~]` with a `held:`
clause naming why: a choice of route, a Dependencies sentence that names its layer's sections in
more than one place, or a reference read as one of its needs that names a roadmap or a section in a
form the reader takes as a reference but that resolves to nothing (`Beta §9.9` where Beta has no
§9.9, or `Beta §9.9` where `Completed/Beta` has no §9.9). A name no roadmap has is read as a
roadmap's when it is written in CamelCase right before a section or layer sign and a number in a
statement of dependency (`MissingRoadmap §1.1`), unless the README uses it as a source (a
bibliography key `[BrionFlags]`, or before `Theorem`, `p.` and the like), whatever its form when it
has the package prefix there (`TauCetiRoadmap.PDE §1.1`), and in any form when it
was a roadmap's name at a commit the reader is given, so that deleting a supplier holds what cites
it. A recorded `[x]` outranks a hold, and a recorded `[~]` is kept and written without a `held:`
clause, so that only a `[~]` the hold wrote clears with it. A citation of a section an archived roadmap
defines is no such reference: it is satisfied. Text that names no roadmap and no section, such as an
author, a book or the library material a section uses, is not read as a reference at all.
Membership is computed on the stated dependencies.

Each item carries `fp:`, the first 12 hex digits of its section's fingerprint, and the file names
the rule in a line `<!-- fingerprint-rule: 1 -->`. A section id says which section; the fingerprint
says what it asks for. Rule 1 is a SHA-256 over, in order and separated, the rule number; the
roadmap's opening material (its README before the first layer heading); the introduction of the
section's layer (its text before its first section or nested layer) and the layer's Dependencies
subsection; the section's own text, heading included, without the units nested in it; and the
signatures of the declarations of the roadmap's `Suggested.lean` that the section names in code font,
by full name or a tail of it at least as long as the name the declaration writes. A declaration's
signature is its text up to `:=` (or `where`, or its first `|`), all of it for a structure, class or
inductive type, so that its fields and constructors count, after the commands in scope before it that
open a namespace or section or change what a statement means (`variable`, `universe`, `open`,
notation and the like); a proof is outside it. For a
layer that is itself an item, its own text takes the section's place and the layer around it gives
the introduction. Only line endings and white space at the end of a line or a part are ignored, so
editing one section changes its fingerprint alone and editing a roadmap's conventions changes all of
its. A later rule gets a new number; a fingerprint is compared only with one of the same rule.

`python3 .github/scripts/gen_goals.py --changed BASE`, `BASE` a commit, reads the roadmaps at `BASE`
from the local repository and lists, for each roadmap whose files differ: the ids whose fingerprint
changed, with the part that changed (opening material, layer introduction or Dependencies, own text,
Lean signatures) and the title if it changed; the ids removed; and the ids reassigned, whose title
changed beyond editing: fewer than half the words of the shorter title, lower-cased and leaving out
short words such as "the" and "of", kept in order in the other. It is meant for
reading on a pull request that edits READMEs; it always exits zero.

`goals/cycle-exceptions.toml`, written by hand and reviewed, lists the dependencies set aside to
order the work, each an `[[edge]]` with the `unit` and the unit it `needs`, by slug. The same edge is
set aside in every goal that contains it; the item it names stays in the goal, and the items file
lists it with `>`. A cycle among a goal's items that the file does not break fails the check, naming
its edges. The file is added with the first goal whose items hold a cycle; without it nothing is set
aside.

`goals/DIAGNOSTICS.md`, generated, lists for the goals' items what the reader could not settle: held
items, references that do not resolve, the edges set aside and the cycles left.
`python3 .github/scripts/gen_goals.py --graph FILE` writes the stated graph of every roadmap, with
the place of each dependency, as JSON; the goals workflow uploads it as an artifact.

The items file carries no target-list marker, so a worker does not take work from it yet. An
item's mark and any clause the generator does not write (`partial: #17`) are kept by slug when the
file is regenerated, and are one state per section: what any list records for a section, a goal's
items file or an umbrella's target list, is carried into every list that contains it. Two lists
that record different state for one section fail the check; change such a record in every list
that has it. A worker key, an item's area heading and slug, names one section across the lists, and
a section has one key in all of them: the check fails on a slug that names two different sections
under one area heading in two lists, and on a section that two lists name differently. Every list,
an umbrella's included, starts a slug with the roadmap's id, which archival keeps.

## An example

This directory holds no goal yet. A goal of two sections of one roadmap, as it would be written:

```toml
description = "Analytic substitution and the identity and maximum principles for restricted power series, with everything they rest on."

[[root]]
roadmap = "RestrictedPowerSeries"
sections = ["2.2", "2.4"]
```

An excerpt of the list it generates, to illustrate the format (`…` marks lines left out; the list
follows the roadmap's README, so today's may differ):

```markdown
# RestrictedPowerSeriesPrinciples: items
<!-- fingerprint-rule: 1 -->

Goal: Analytic substitution and the identity and maximum principles for restricted power series,
with everything they rest on.

Roots: RestrictedPowerSeries (2.2, 2.4).

This list is not yet a work list: it carries no target-list marker, so a worker refuses it. It
publishes what the goal contains and in what order its items depend on each other.
…

## RestrictedPowerSeries
- [ ] `RestrictedPowerSeries.0.1` — §0.1 Native restricted-series algebra (fp: a6c7601b12f6; needs: none)
- [ ] `RestrictedPowerSeries.0.2` — §0.2 Maps of coefficients (fp: 19ca12bcf320; needs: RestrictedPowerSeries.0.1)
…
- [ ] `RestrictedPowerSeries.2.2` — §2.2 Analytic substitution and translation (fp: 302be7b1582b; needs: RestrictedPowerSeries.0.1, RestrictedPowerSeries.0.2, RestrictedPowerSeries.0.3, RestrictedPowerSeries.1.1, RestrictedPowerSeries.1.2, RestrictedPowerSeries.1.3)
- [ ] `RestrictedPowerSeries.2.4` — §2.4 Identity and maximum principles (fp: 0fbe31c9bfa8; needs: RestrictedPowerSeries.2.1, RestrictedPowerSeries.3.3)
- [ ] `RestrictedPowerSeries.3.3` — §3.3 Integral structure at unit radii (fp: e2d8f99beda8; needs: RestrictedPowerSeries.0.2, RestrictedPowerSeries.2.1)
```

An item the README does not settle is held. In a goal that contains §3.2 of `ModularCurves`, whose
*Needs:* line offers a choice of route, it reads

```markdown
- [~] `ModularCurves.3.2` — §3.2 Naive level structures (held: route choice ModularCurves §0.8 or ModularCurves Layer 4; fp: 2dc3f6f72f94; needs: ModularCurves.0.3, ModularCurves.0.4, ModularCurves.0.7, ModularCurves.2.1)
```

and `goals/DIAGNOSTICS.md` lists it under "Held items", where the README states the choice:

```markdown
- `ModularCurves.3.2` (TauCetiRoadmap/ModularCurves/README.md:1902): route choice ModularCurves §0.8 or ModularCurves Layer 4. Goals: NAME.
```

To see the whole list, save the goal as `RestrictedPowerSeriesPrinciples.toml` anywhere outside
`goals/` and run

```
python3 .github/scripts/gen_goals.py --items PATH/RestrictedPowerSeriesPrinciples.toml
```

which prints the items file to standard output and writes nothing.

## Adding a goal

1. Write `goals/NAME.toml`.
2. Run `python3 .github/scripts/gen_goals.py --fix` and read the `goals/NAME-items.md` it writes.
3. Open a pull request with both files.

`python3 .github/scripts/gen_goals.py` (the check) fails when a goal does not resolve, a cycle among
its items is not set aside, or a generated file differs from what the READMEs give. The items files are regenerated on `main` once a day.
