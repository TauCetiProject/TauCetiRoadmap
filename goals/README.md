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
Dependencies are read exactly as for the umbrellas (`.github/scripts/README.md`, `gen_umbrella.py`).
Membership is computed on the stated dependencies; an edge set aside to order a cycle is listed
with `>` and never removes a section from the goal.

The items file carries no target-list marker, so a worker does not take work from it yet. An
item's mark and any clause the generator does not write (`partial: #17`) are kept by slug when the
file is regenerated.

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

Goal: Analytic substitution and the identity and maximum principles for restricted power series,
with everything they rest on.

Roots: RestrictedPowerSeries (2.2, 2.4).

This list is not yet a work list: it carries no target-list marker, so a worker refuses it. It
publishes what the goal contains and in what order its items depend on each other.
…

## RestrictedPowerSeries
- [ ] `RestrictedPowerSeries.0.1` — §0.1 Native restricted-series algebra (needs: none)
- [ ] `RestrictedPowerSeries.0.2` — §0.2 Maps of coefficients (needs: RestrictedPowerSeries.0.1)
…
- [ ] `RestrictedPowerSeries.2.2` — §2.2 Analytic substitution and translation (needs: none)
- [ ] `RestrictedPowerSeries.2.4` — §2.4 Identity and maximum principles (needs: RestrictedPowerSeries.2.1, RestrictedPowerSeries.3.3)
- [ ] `RestrictedPowerSeries.3.3` — §3.3 Integral structure at unit radii (needs: RestrictedPowerSeries.0.2, RestrictedPowerSeries.2.1)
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

`python3 .github/scripts/gen_goals.py` (the check) fails when a goal does not resolve or an items
file differs from what the READMEs give. The items files are regenerated on `main` once a day.
