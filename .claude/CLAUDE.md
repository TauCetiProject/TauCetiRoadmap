# Tau Ceti roadmaps

Read [`README.md`](../README.md) before doing anything in this repository. It is normative, not
background: the **Writing a roadmap** section is the standing checklist that all roadmap content is
held against, and it covers how we relate to Mathlib (defer to Mathlib, never wait for it, never
push work to it).

Read [`CONTRIBUTING.md`](../CONTRIBUTING.md) as well before opening or reviewing a pull request.

## Core roadmaps

A roadmap's `metadata.toml` names its arXiv topic and, if the roadmap is in a core area, has the
line `core = true`. The core areas are algebra, number theory, geometry, topology, analysis,
probability, combinatorics and logic, together with numerical analysis, approximation theory and
combinatorial optimization; [Filing a roadmap](../README.md#filing-a-roadmap) lists the areas that
leave the key out. Decide by what the roadmap builds rather than by its topic class: a `math.PR`
roadmap on queues is not core, and a `math.OC` roadmap on optimal transport is. Never write
`core = false`, which the `build` check refuses. A sub-roadmap has no `metadata.toml` and is core
when its parent is.

Workers that choose a roadmap for themselves skip one without the key, so a core roadmap that omits
it gets no work unless someone points a worker at it. When you open or revise a pull request that
adds a roadmap, set the key; when you review one, check it.

## Changing an existing section

An edit that changes a section's fingerprint (or that of a numbered item or labelled paragraph inside
it, which has its own) is classified in the same pull request, as `editorial`
(what must be proved is unchanged) or `strengthened` (the section requires more, or lost a result it
rested on), in a new file `goals/fingerprint-changes/NAME.toml`. Run
`python3 .github/scripts/check_fingerprint_changes.py --base main` for the entries to add and a file
name, and replace each entry's placeholder kind by reading the change; never mark a change
`editorial` to make the check pass, and never edit a file that has already landed. The
rule and its examples are under **Changing a section** in the README.

## Reviewing a pull request

Generic praise is not helpful and wastes the author's time. Don't open with an assessment of how
good the PR is, don't summarise back what it does, and don't pad each finding with a compliment.
Get straight to the defects that need fixing, most important first, and say concretely what is
wrong and what would fix it. Specific praise is fine where it carries information, for example that
a design choice resolves a problem the author raised or that a proof is already the right shape;
"this is nice work" carries none.
