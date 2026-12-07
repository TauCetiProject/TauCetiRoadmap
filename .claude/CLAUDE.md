# Tau Ceti roadmaps

Read [`README.md`](../README.md) before doing anything in this repository. It is normative, not
background: the **Writing a roadmap** section is the standing checklist that all roadmap content is
held against, and it covers how we relate to Mathlib (defer to Mathlib, never wait for it, never
push work to it).

Read [`CONTRIBUTING.md`](../CONTRIBUTING.md) as well before opening or reviewing a pull request.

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
