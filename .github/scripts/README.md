# `.github/scripts`

## `check_roadmap_areas.py`

The roadmap directories under `TauCetiRoadmap/` are the source of truth for the
list of roadmaps. That list is also copied into the `area` dropdowns of the
issue templates (`1-intention.yml`, `2-roadmap-issue.yml`) and, with prose
titles, into the README's "Roadmaps" list. GitHub issue forms have no
templating, so the dropdown copies cannot be removed.

- `python3 .github/scripts/check_roadmap_areas.py` checks all three against the
  directories and exits non-zero on drift (handy locally).
- `--fix` regenerates the two dropdowns from the directory list and heals the
  README list. The README heal fills gaps only: a missing roadmap is appended
  with the title taken from its own `# ` heading, an orphaned line is dropped,
  and the list is renumbered, but existing entries are left exactly as they
  are, so a curated order or a hand-shortened title is preserved.

The [`sync-main`](../workflows/sync-main.yml) workflow
runs `--fix` after every merge to `main` that changes the roadmap set and
lands the result, so contributors never update the dropdowns or remember to
list a new roadmap themselves. The result lands at once while the merge queue
is empty, and otherwise within about two hours, together with the waiting
progress reports: each move of `main` outside the queue makes it rebuild every
candidate. If they did already write a README line (with a
nicer title than the heading), the heal sees no gap and leaves it untouched.

### One-time setup for the auto-commit

The sync workflow moves `main`, which is protected, so that step authenticates as a
dedicated GitHub App that sits in the bypass list of main's protection ruleset.
A ruleset (not classic branch protection) is required here: classic protection
has no way to let an app bypass a required status check, so its direct push is
rejected with "Required status check 'build' is expected"; a ruleset's bypass
list waives every rule for the listed actor. One-time setup by an org admin:

1. **Create the app** (org Settings -> Developer settings -> GitHub Apps -> New).
   - Webhook: uncheck *Active* (it needs none).
   - Repository permissions: **Contents: Read and write**, nothing else
     (Metadata: Read-only is added automatically).
   - "Where can this app be installed": *Only on this account*.
2. **Generate a private key** (app page -> bottom -> Generate a private key)
   and note the numeric **App ID** near the top.
3. **Install it** on the `TauCetiProject` org, scoped to this repo.
4. **Store the credentials** on the repo:
   - `gh variable set SYNC_BOT_APP_ID --body <app-id>`
   - `gh secret set SYNC_BOT_APP_PRIVATE_KEY < path/to/key.pem`
5. **Add the app to the ruleset's bypass list.** `main` is governed by a
   repository ruleset (Settings -> Rules -> Rulesets -> "main"), which requires a
   pull request with code-owner review and the `build` check, and blocks
   force-pushes and deletion. Add the app to that ruleset's **Bypass list**
   (Bypass mode: *Always*). Those rules still apply to everyone else, so humans
   are protected exactly as before; only the app may push directly.

If setup is incomplete the workflow still runs and computes the fix, but its
`gate` job fails, which is a visible signal rather than a silent miss.

## `check_roadmap_topics.py`

Every roadmap directory (under `TauCetiRoadmap/` or `Completed/`) holds a
`metadata.toml` whose `topic` is an arXiv `math.*` subject class, and which may
list the roadmap's `facades` as TauCeti module names; see "Filing a roadmap" in
the root README. The script checks that each roadmap has a topic, that it names
a class from the arXiv taxonomy (the list is in the script), that any facades
are distinct `TauCeti.`-rooted module names, and that no sub-roadmap carries a
`metadata.toml` of its own, since a
sub-roadmap is filed under its parent's topic.

- `python3 .github/scripts/check_roadmap_topics.py` exits non-zero, listing
  every problem and the valid classes, if any roadmap lacks a valid topic.
  It needs Python 3.11 or later, for `tomllib`.

It runs early in the `build` job of [`ci.yml`](../workflows/ci.yml), so a valid
topic is a merge requirement. The step before it runs
`test_check_roadmap_topics.py`, which runs the script on throwaway trees with
missing, malformed, misspelled and misplaced metadata in both `TauCetiRoadmap/`
and `Completed/`, so the checker cannot quietly stop rejecting them while this
repository's own metadata stays valid.

The topic lives in its own file rather than in the roadmap's `README.md`
because the progress tooling identifies the specification a coverage assessment
was made against by a hash of the README (`readme_sha`); a README edit that only
changed the topic would mark that assessment as out of date.

## `roadmap_ids.py`

A roadmap's id is the `id` of its `metadata.toml`, or else its directory's name,
and it stays the same when the roadmap is archived to `Completed/`. Ids are
unique across `TauCetiRoadmap/` and `Completed/`, so a new roadmap cannot take
the id of an archived one. The module resolves a reference to a roadmap (an id,
a directory name, or a path such as `Completed/IntegralLattices`) to the one
roadmap it names, and reports a bare word that names two roadmaps, such as an
active roadmap's id that is also an archived roadmap's directory name, as
ambiguous. `gen_goals.py` resolves the roots of goal files with it.

- `python3 .github/scripts/roadmap_ids.py` exits non-zero, listing every
  problem, if two roadmaps share an id or an `id` is not a letter followed by
  letters and digits.

It runs in the `build` job of [`ci.yml`](../workflows/ci.yml), after
`test_roadmap_ids.py`.

## `gen_goals.py`

A goal `goals/NAME.toml` names root sections, or whole roadmaps, and layers to
leave out; [`goals/README.md`](../../goals/README.md) gives the format. The
script writes `goals/NAME-items.md`, every unit the roots need, read from the
READMEs as `gen_umbrella.py` reads them (it imports that module), in the item
format of a target list but without its marker, so the worker does not take
work from it, unless the goal sets `assignable = true` and nothing refuses it
(the goal resolves, its cycles are set aside, its exceptions are stated, and its
keys and recorded state agree with every other list). Roots resolve through
`roadmap_ids.py`; a root in `Completed/`, or a section of one that an item
cites, gives items marked done. Its module docstring is the specification.

Goals read three things the umbrellas do not: a list joined by `or` on a
`*Needs:*` line is a choice of route, which holds the section and creates no
need; a reference read as a need that resolves to nothing holds the section,
among them a section an archived roadmap does not define and a roadmap that
does not exist (a name with the `TauCetiRoadmap.` prefix, or a CamelCase name
that the README does not use as a source, right before a sign and a number in
a statement of dependency, or, under `--validate BASE`, a name of a roadmap at
`BASE`);
and a layer with sections whose own text states needs is an item for that
text. Their work is ordered on the stated graph less the edges
`goals/cycle-exceptions.toml` sets aside, one reviewed list for every goal.

A section has one state and one key across the umbrellas' target lists and
the goals' items files: what one list records for it (`[x]`, `partial: #17`)
is carried into the others, and an item's area heading and slug name one
section in all of them, which has that one key in every list.

The items files have list format 1. `LIST_FORMAT` in the script is the one
switch to format 2, which saves no completion in a list;
[`goals/README.md`](../../goals/README.md#list-format-2) describes it and what
must hold first.

Each item of an items file carries `fp:`, its section's fingerprint under
`fingerprint-rule: 1`: a SHA-256 of the section's own text, its roadmap's
opening material, its layer's introduction and Dependencies subsection, and the
signatures of the `Suggested.lean` declarations the section names in code font
(with the `variable`, `open` and other context commands in scope before them,
and the fields and constructors of a structure, class or inductive type; not
proofs).
Editing one section changes its fingerprint only; editing a roadmap's
conventions changes all of that roadmap's.

- `python3 .github/scripts/gen_goals.py` exits non-zero if a goal does not
  resolve, a cycle among a goal's items is not set aside, an exception is not
  a stated dependency, two lists record different state for a section, a
  worker key names two sections, an assignable goal is refused, or an items
  file, `goals/DIAGNOSTICS.md` or the state an umbrella's target list carries from the goals is stale;
  it exits 1 when a file is stale or cannot be generated and 3 when every file
  is as generated and a goal has a problem;
  `--fix` writes them, and exits 3 when it wrote every file and found a
  problem (an assignable goal's list is then written without its marker) and 1
  when it could not write them all; `--stats` prints counts; `--graph FILE` writes the
  stated graph of every roadmap as JSON (units, edges with their places,
  holds, edges set aside, the cycles left, unresolved references);
  `--changed BASE` lists, for the roadmaps whose files differ from the commit
  `BASE`, the section ids whose fingerprint changed and which part did, the ids
  removed, and the ids reassigned to a section of another title (fewer than half
  the shorter title's words kept in order in the other). It reads `BASE` from the local repository
  and always exits zero: it is for a reviewer to read.
  `--items FILE` prints the items file of a goal file kept anywhere, such as
  the example in `goals/README.md`, and writes nothing.
  `--material KEY [--at REV | --worktree]` prints, as JSON
  (`tauceti-section-material/v1`, described in `goals/README.md`), what the item
  `KEY` asks for: its text, the inherited text and `Suggested.lean` signatures
  its fingerprint hashes, the SHA-256 of each piece hashed, its stated needs and
  holds, as the commit `HEAD` of the local repository has them, or with `--at`
  the commit `REV`, and names that commit. `--worktree` reads the working tree
  instead and names `HEAD` only when none of the roadmap files it reads differs
  from it, `null` otherwise. It writes nothing; a key that names no item, or
  two, exits non-zero.

[`goals.yml`](../workflows/goals.yml) runs `test_gen_goals.py` and the check on
pull requests that touch them and uploads the graph as an artifact; on every
pull request that touches a roadmap it runs `--validate BASE`, which fails on a
goal the change makes invalid but not on items files it leaves stale, and puts
`--changed BASE` in the job summary. `sync-main.yml` regenerates the goals'
files on `main` with the umbrellas. The
check reads the umbrellas too, about twenty seconds with `GRH`; `stated_graph`, the dependencies
of every unit of the checkout, about fifty, which is most of what `--material` takes for an item of an
active roadmap.

## `check_sections.py`

Checks that roadmap READMEs, whether or not a goal contains them, state their
dependencies in a form goals can be computed from. It reads them with
`gen_goals.py`'s reader and prints one line per finding, starting with its
kind:

- `CYCLE: A -> B -> A (path:line; ...)`: sections mutually reachable through
  stated needs, one shortest cycle per group, with the README line of each
  edge (the edges `goals/cycle-exceptions.toml` sets aside are not followed);
- `UNRESOLVED: path:line: <reference>: <why>`: a reference on a `*Needs:*` or
  `*Prerequisites:*` line, or in Dependencies text, that names no unit;
- `PENDING: path:line: <reference>: resolves to <unit> in <Roadmap> at <rev>`:
  with `--pending`, an unresolved reference that a roadmap an open pull
  request adds resolves;
- `HELD: path:line: <unit>: <reason>`: a route choice (`A or B` on a `*Needs:*`
  line), or Dependencies text that names the layer's sections in more than one
  place;
- `NO-NEEDS: path:line: <unit>`: a section with no `*Needs:*` or
  `*Prerequisites:*` line (`*Needs:* none.` counts as one) and no sentence of
  its layer's Dependencies subsection about it, or a layer without sections
  that has neither such a line nor a Dependencies subsection;
- `UNSECTIONED: path:line: <layer>: N characters`: a layer without sections
  longer than `--layer-limit` (8000 by default), which cannot be cited or
  scheduled in parts;
- `SLUG: path:line: *slug*: <why>`: a slug in italics in a statement of
  dependency that no unit of the README defines, so that it creates no need (it
  may name another roadmap's statement); one that more than one unit defines
  is UNRESOLVED.

CYCLE, UNRESOLVED and HELD are errors and exit 1; NO-NEEDS and UNSECTIONED are
warnings unless `--strict`, and SLUG and PENDING are never errors. A last line
counts the findings by kind.

Before opening a pull request, check the roadmaps it changes, each named by an
id, a directory name or a path:

    python3 .github/scripts/check_sections.py --roadmap NAME [--roadmap NAME ...]
    python3 .github/scripts/check_sections.py --all     # every roadmap, about fifty seconds

`--base REV` compares the working tree with the commit `REV` and prints only
what is new in the READMEs whose text differs: a cycle group with a unit in
one of them whose units were not all in one group at `REV`, and any other
finding that `REV` did not have for the same unit and reference or reason,
line numbers aside. When a changed README loses an id of a unit that `REV`
has (a section removed or renumbered, an alias dropped from a heading's
parenthesis, a range heading shortened), the READMEs that cite its roadmap are read
too, and their references to the lost id are new, each line ending with the
README that removed it. A README the change deletes loses all its ids, and
its roadmap's name is still read where it is cited; one moved to `Completed/`
(where the archived roadmap has its id) loses only the ids the archived README
lacks. A README that `REV` does not have is held to everything:
all its findings are new, and its warnings are errors. With `--roadmap NAME`,
`--base` compares only the named roadmaps' READMEs: an unchanged one reports
nothing new, and no other README is read for a lost id. The `sections` job of
[`goals.yml`](../workflows/goals.yml) runs `--base HEAD^1` on GitHub's merge of
each pull request that touches a roadmap, fails on a new error, and writes the
findings to the job summary; it reads only the changed roadmaps and what they
need, usually a few seconds.

`--pending REV` (repeatable, with `--roadmap`, `--all` or `--base`) names a
commit of the local repository, the head of an open pull request the change
depends on, fetched by the caller. The roadmaps REV adds, directories under
`TauCetiRoadmap/` whose name no roadmap of the working tree has, active or
archived, are read beside the working tree: their `README.md` and
`metadata.toml` only, from REV's objects, with nothing of REV checked out or
run. A revision of a roadmap the working tree already has is not read, nor a
roadmap two REVs add differently. An UNRESOLVED reference that then resolves,
at the same line and as cited, to a unit of such a roadmap is printed as
PENDING instead, and a cycle that runs through one, with a member in a roadmap
checked, is a CYCLE error ending ` (through pending <Roadmap> at <rev>)`.
Every other finding comes from the working tree alone, and without `--pending`
the output is as it was. The `sections` job reads the pull request's
description for a block

    <!-- depends-on -->
    - [ ] #7170 BGGCategoryO
    <!-- /depends-on -->

and passes the fetched head of each pull request it names (at most twenty) as
`--pending`, so that a citation of a supplier that merges first is no error.

## `check_fingerprint_changes.py`

Checks that a change classifies every section whose fingerprint it alters,
in a file of `goals/fingerprint-changes/`, one per change, as `editorial`
(completion carries forward) or `strengthened` (the section is open for
its new text);
[`goals/README.md`](../../goals/README.md) gives the format and the rule.

    python3 .github/scripts/check_fingerprint_changes.py --base REV

reads the roadmaps at the commit `REV` and compares each active roadmap whose
`README.md`, `Suggested.lean` or `metadata.toml` differs, unit by unit, over
every unit a goal can publish as an item (`gen_goals.assignable_titles`):
the structural sections and layers `gen_goals.py --changed` compares, and
each line inside them that an id of a section's shape resolves to, such as
a numbered item (`Alpha.1.1.1`) or a labelled paragraph, whether or not
anything cites it, or that a citation or id on a `*Needs:*` line or in a
`Dependencies` subsection, or a goal root, names by any other id
(`**aux. Auxiliary bound.**` cited as `Alpha §aux`) at either commit
(`gen_goals.named_ids`).
An edit to such an item changes its section's fingerprint too, and both are
listed. A key that two lines of a README have (`**A.**` and `**Aα.**`,
`### 1.1` and `- Bound (§1.1): ...`) names each, as `gen_goals.py
--material` says when it calls the key ambiguous: each line is compared
with each line one of its ids reaches at `REV`, or else with each line of the
key that no id pairs (`paired_lines`), and each that
changes is a transition of its own. A unit whose id is at both commits and whose
fingerprint differs is classified by an entry of any of those files: a
`[[section]]` entry with its
`key`, `from_fp` and `to_fp`, or by a `[[roadmap]]` entry whose `digest`
(`bulk_digest`) is of exactly the roadmap's sections that no `[[section]]`
entry classifies. A new unit needs no entry, and a removed one is
`check_sections.py`'s to report. For each unclassified section it prints
`UNCLASSIFIED: path:line: key: fp FROM → TO (parts changed)`, ten per
roadmap and a count of the rest, then the entries that would classify them
(a `[[section]]` entry per section for a roadmap with ten or fewer, a
`[[roadmap]]` entry for each roadmap) and a file name for them. Their kind
is `"editorial or strengthened"`, which the check refuses, so an entry
pasted unedited classifies nothing. It fails as well on a malformed entry,
a file `REV` has that the change edits or removes, an entry of a file the
change adds that classifies nothing in it, a section classified both ways,
a file in the directory other than `NAME.toml` and its `README.md`, and a
goal file the change edits or renames so that it publishes an item from
another line of the item's key than at `REV` (`moved_items`: a root moved
from `Aα` to `A`), which would carry the item's mark to another section.

The `sections` job of [`goals.yml`](../workflows/goals.yml) runs it with
`--base HEAD^1` on GitHub's merge of each pull request that touches a
roadmap and writes its output to the job summary;
`test_check_fingerprint_changes.py` runs in the `check` job. It fingerprints
only the roadmaps whose files differ: about seventeen seconds for a change
that alters thirteen thousand units of 232 roadmaps (`--base 51d880d50`).

## `gen_umbrella.py`

An umbrella `umbrellas/NAME.toml` names the roadmap areas that one goal needs; the
library worker reads it for `tauceti work --roadmap-only NAME`. Its target list
`umbrellas/NAME-targets.md` breaks the goal into items, each naming the items it
needs, for the worker's `--roadmap-targets`. The worker's documentation
(`docs/umbrellas.md`, `docs/target-lists.md`) defines both formats. With
`--roadmap-only NAME` alone the worker draws a member and authors in it,
preferring the targets of its `sections`; the root's area has no `sections`, so
all of it is in scope, and `exclude_layers` (below) keeps nothing out of it. The
target list alone keeps new authoring to its items:

    tauceti work --roadmap-targets umbrellas/NAME-targets.md

A round takes an open item of the list whose needs are done, from any area of
the list outside `--roadmap-skip` when nothing else restricts the areas (no
`--roadmap-only`, by flag, environment or `workers.toml`), and when the list
offers none it authors nothing. Adding the umbrella

    tauceti work --roadmap-only NAME --roadmap-targets umbrellas/NAME-targets.md

takes the items only from the members that exist as roadmap areas, scopes the
maintenance of open pull requests (rebase, fix-ci, fix, review) to the members,
as `--roadmap-only` does to an area (pull requests of no roadmap area stay
shared, as in any scope), and names the umbrella and its description in the
agent's prompt. The generated umbrella file names both invocations in its
header.

Finishing the target list establishes the goal. It need not complete every
roadmap of the members: a unit of a member that the goal does not need, such as
one of a layer that `exclude_layers` sets outside the goal, is no item of the
list.

Both files are generated from the roadmaps' READMEs:

- The goal is every section of the roadmaps under `TauCetiRoadmap/<root>/`,
  where `root` is set in the umbrella file, and, transitively, everything they
  need. A section needs what its `*Needs:*` and
  `*Prerequisites:*` lines name (a label may say in a parenthesis what it is
  about, `*Needs (dimension):*`): bare ids and `Layer k` of its own roadmap
  (among bare ids, any of the shape of the README's own section labels that do
  not read as ids on their own: `V6` and `V4.Other` where a section is labelled
  `**V4.Core — ...**`), slugs of its own (a hyphenated name in italics,
  `*local-haar-character*`, needs the one unit whose heading has it in a
  parenthesis or that defines it right after a bold label, `**Normalized local
  Haar measures.** (*local-haar-character*)`; a slug no unit defines needs
  nothing, and `check_sections.py` lists it as `SLUG`; one several units define
  resolves to none of them and holds its item, as an id that does not resolve), and
  citations of other roadmaps (`Name §1.2`, `Name §§1.1–1.3 and 2.4`,
  `Name Layers 3 and 5`, `Name A5.3`; a name may also be written
  `` `Name` `` or `TauCetiRoadmap.Name`, or in words right before a sign,
  `L-functions Layer 3` for `LFunctions Layer 3`, case, spaces and hyphens
  ignored). After a sign, a section id with a hyphen (`Name §C-1.1`,
  `Name §§C-1.1–C-1.3`), which may be written as a minus or a Unicode hyphen
  (`Name §C−1.1`), is read whole, whether or not the cited roadmap defines it:
  one it does not define is unresolved, never read as the shorter id before
  the dash. A minus or Unicode hyphen never joins a range; a plain hyphen does
  only between two ids the cited roadmap defines (`Name §A-3` with sections `A`
  and `3`). Without a sign (`Name C-1.1`) a hyphenated id is read whole only
  where the cited roadmap defines it. A parenthesis that holds only ids is read as the list it holds
  (`(Layers 3 or 5)`), one whose first id has no sign only when its ids are
  joined by `,`, `;`, `and`, `&` or a dash (`(1-T)`, `(2-D)`, `(1 or 8)` and
  `(§9.1, GRH)` stay asides); one after another roadmap's id locates or details it
  (`Name A7.RegularL2 (§7.3)`) and is not read. After `Layer k or` an id with a
  dot opens a list of sections (`Layer 1 or 3.1–9.1`). An id followed by `of Name` is
  that roadmap's alone (`Name §2.1 or §3.4 of Other`) when Name is a roadmap's
  name; `of` and any other word leaves it as it is, the citing roadmap's own
  id (`§2.1 of Fermat's last theorem`) as a citation
  (`Name §2.1 of Fermat's last theorem`). `Mathlib`, `Tau Ceti`, and a
  capitalised word right before an id or a sign (`Kato §9.1`), end the reading
  of the clause as a roadmap's name does. Any other capitalised word (an author,
  a book, a term: `Peterson, §5.2`, `von Neumann algebra`) takes the ids after
  it for its locator, up to a separator right after a word, as does a source's
  word after it (`equations (2.14)`, `pp. 4–5`) and a key before a locator
  (`AT09 §1.1`); the README's own ids after that are read in the first sentence
  of a `*Needs:*` paragraph, where they resolve. The test file lists, in
  one place, the forms the reader does not read (`COMPOSE_UNREAD`); a
  generated test reads some twenty-six thousand composed statements against
  what they mean, and some seventy-six thousand of the forms it does not read
  against the net below.
  A layer id may be lettered (`Layer A`, `Layer PD`) wherever it may
  be numeric, at any place of a list or a range (`Name Layers B and 8`,
  `Name Layers A–C`), except after a dash with spaces around it
  (`Name Layer 9 – A priori bounds`) or, as a word of the sentence, after a
  comma (`Name Layers 3 and 9, PD spaces`); a range with a lettered end is the
  layer headings of one level from one end to the other, in README order. No unit carries a lettered
  id, so a reference to one needs nothing, unless the layer is excluded
  (`exclude_layers`, below). A section without such a line needs
  what the `### Dependencies` subsection of its layer names in the clauses
  about it: a clause that names sections of the layer by `§` or `Section` is
  about those (`§§2.1–2.3 use Layers 0–1`), one that names none about those of
  the clause before it in its sentence, or else about every section; a clause
  that names the layer's sections in more than one list (`§2.4 uses §2.1`)
  holds them, written `[~]` with a `held:` clause unless the list records
  `[x]` or `[~]`. Nothing else in a
  README (statements, checks, examples, remarks) creates a dependency, nor does
  a fenced code block inside such a line or subsection. A fence counts only at
  the start of its line after at most three spaces: a block fenced further in,
  as in a nested list item, or behind a list marker or a quote mark is read as
  text, as if it had no fences. Within
  those statements a reference creates no need when a negation governs it
  (`no Layer 6 input`, `Layer 0 is not needed`) or a cue names it a consumer
  (`§4.5 consumes it`, `§4.5 later uses it`, `used by §4.4`, `§4.6's form is a
  later application`, and the later of two in order: `§4.7` in `§4.4 precedes
  §4.7`, which states that §4.7 needs §4.4 and gives the section the sentence
  is about no need of §4.7); a cue acts only on the reference it
  governs, a list (references joined by `,`, `and`, `or`) and a range
  (`no Layers 3–6 input`, `used by Name Layers A–C`) whole. The cue words are
  one closed list in the script, and `--stats` lists every reference they set
  aside.
- A layer that has sections is not an item, since no pull request completes it
  as such: a need of it is a need of each of its sections. A layer without
  sections is an item, the unit of work; it needs what the `*Needs:*` and
  `*Prerequisites:*` lines in it name and what its own `### Dependencies`
  subsection names.
- A member of the umbrella is an area, a top-level directory of
  `TauCetiRoadmap/`, that contains a unit the goal needs; its `sections` list
  the units needed there. An item of the target list is one needed section or
  layer, with the slug
  `<Roadmap>.<id>` or `<Roadmap>.Layer<k>` (an id may go on with `:word` parts,
  `AI.0:integral.1`, whose colon the slug writes `-`), its `needs:`, and the roadmaps of
  the goal that need it directly (`serves:`), and its section fingerprint
  (`fp:`, under the rule the file's `fingerprint-rule` line names, the same as
  in a goal's items file). `needs:` lists every stated
  dependency that survives cycle breaking. The slug comes from the item's own
  README alone: the id its heading starts with (other ids of the heading, such
  as `(A1.1)`, are aliases that citations resolve through, shown in brackets in
  the item's text), so a citation added or removed elsewhere never renames it.
  A heading that opens with a range of dotted ids differing in their last
  number (`### R7.1–R7.8. Bundle identities`) is one unit, named by its first
  id, that each id of the range names where no other line of the README
  defines it (`R7.6`).
- Roadmaps under `Completed/` are never members or items, and citing one needs
  nothing.
- An umbrella file may set `exclude_layers`, a list of layer titles, such as
  `exclude_layers = ["Comparison with the standard theory"]`. A layer of a
  roadmap under `TauCetiRoadmap/<root>/` whose heading's title, the text after
  `Layer k` (`k` may be lettered, as in `Layer A` or `Layer PD`) and the colon,
  full stop or dash that follows it, up to the end of the heading with its final
  punctuation, equals one of these strings (case counts) is outside the goal:
  it and every unit in its text are not items unless the goal needs them, and
  what they need is not followed, so a section of another roadmap that only
  they need is not in the goal. As in CommonMark, a closing run of `#` ends a
  heading only after a space: `## Layer 1: C#` is titled `C#`. A unit of the
  goal whose statement of dependency names a unit of an excluded layer, by its
  id or by its layer, needs it as it needs any unit: the unit needed joins the
  goal, as an item whose own statements are read and followed, to units of
  excluded layers too, and `--stats` lists each such need with the unit that
  needs, the reference, the innermost excluded layer that holds the unit needed
  and its title. A need of an excluded layer is a need of each of its sections;
  a numeric excluded layer without sections is itself an item of the goal and
  needs what its own lines name. A lettered layer is read so only when it lies
  outside the goal: a need of one (`Layer A`, `Name Layers B and 8`) is a need
  of each unit in its text (a bold label's text runs to the next label of a
  layer); when it holds none, no unit carries its id, and the need is listed as
  followed and brings nothing in. A negation or a consumer cue sets such a
  reference aside as it does any reference, and then nothing joins. A mention of an excluded
  layer or of a section in one elsewhere in the text, as in a paragraph that
  relates a result to the standard theory, is not a statement of dependency and
  brings nothing in. Nothing written in the text of such a layer creates a need
  of a unit of the goal outside it: a section without a `*Needs:*` line does not
  take the citations of a `### Dependencies` subsection of an excluded layer
  nested in its own. A unit of an excluded layer that the goal needs is read as
  a unit of the goal in the same place is: its `*Needs:*` lines or, without
  one, what the `### Dependencies` subsections in the text of its layer cite,
  its layer being the nearest numeric one that holds it (a lettered layer is no
  unit: a section of one takes the subsections of the numeric layer around it,
  the lettered layer's own included, or nothing when no numeric layer holds
  it); a `*Needs:*` line right under the heading of a layer that has sections is
  read by no unit, in an excluded layer as in a layer of the goal (under a
  layer of the goal the check reports an excluded unit it names; inside an
  excluded layer nothing looks at it). A need of a layer of the goal does not reach
  into the excluded layers nested in it, whichever of their units the goal
  needs: a layer of the goal whose units all lie in such layers counts as a
  layer without sections, it is an item and needs what the lines of its text
  outside those layers name. The units of an excluded layer that the goal does
  not need stay in the root's area of the umbrella file, which has no
  `sections`, so only `--roadmap-targets` keeps the worker out of them.
- What the exclusion check does, and what it is known to get wrong, is set out
  below.
- The worker rejects a target list with a cycle. A dependency stated on the
  first sentence of a unit's own `*Needs:*` line outranks the others: inside
  each cycle the generator first keeps, among those stated ones, the
  dependencies that point to an earlier unit (by area, roadmap and position in
  the README), then tries each remaining stated one again, the nearest first,
  then each other dependency, keeping every one that closes no cycle. No
  dependency is dropped that could be put back on its own. Each dropped one is
  recorded in a line starting with `>`.

### What the exclusion check does and does not catch

A need of a unit of an excluded layer joins the goal only where the reader reads
it; one it does not read would be a need silently missing from the goal, with
what that unit needs, and the check looks for such needs.

The check fails only on statements of dependency that lie outside every
excluded layer. Inside an excluded layer it looks only at what a unit of the
goal reads there (the lines, headings aside, of the statements it reads that lie
in the excluded layers that hold it, wherever the statement starts), and what it
finds there is a warning: `--stats` lists each one, the check and `--fix` print
one line when there are any, and nothing fails. The comparison layers were
written before anything of the goal could need them, and the periodic job on
`main` must not fail because one of their sections becomes needed. A warning may
be imprecise.

The check is a lint
and not a proof. It reads English by rules of thumb and is known to err in both
directions: some ways of writing a dependency on an excluded unit pass, and some
statements that name no excluded unit fail. It is there to catch the ordinary
ways such a dependency gets written. A need it reports that is real is recorded
by writing it in a plain form, so that the reader reads it as a need; taking a
title out of `exclude_layers` does not record the need, and it lifts only that
title's exclusion in the root's roadmaps: a layer of that title inside another
layer that is still excluded stays outside the goal. A need stated in error is
corrected instead: reword the statement so that it names no excluded unit, or
negate the reference in the plain form. The plain form is a `*Needs:*`
label that opens its line, each reference with its own sign and, for another
roadmap, that roadmap's name (`§8.1`, `Layer 8`, `Name §8.1`, `Name Layer 8`),
and a negation in lower case after the label (`no Layer 8 input`, `Layer 8 is
not needed`).

The reader reads each statement of dependency of a unit of the goal, and a unit
of an excluded layer that it reads there as needed joins the goal. The check is
a net under the reader that does not rely on the reader understanding the
sentence: in every statement of dependency of a roadmap of a member area,
wherever it stands and whether or not a unit owns it, each place that names a
unit of an excluded layer must be a place where the reader read that unit: as a
need (followed when the unit reading it is in the goal), or set aside by a cue.
Each place counts on its own: a
reference the reader sets aside (`no FamRoute §8.1 input`) does not stand for
another it does not read (`uniqueness uses FamRoute's §8.1`); a unit inside a
range counts at the range.

- The statements: each `*Needs:*` or `*Prerequisites:*` paragraph, a list right
  after its label included, and each subsection whose heading starts with
  `Dependencies`; not a fenced block, which the reader skips as well. In the
  text of an excluded layer, only what a unit of the goal reads there, for
  warnings. A label that opens its line opens a statement; one
  in running text does only after the end of a sentence (`(…, p. 25). *Needs:*
  …`), not where it is a word of the sentence (`the *Needs:* lines here name`,
  `; *Needs:* at the end of a statement names`).
- The text as it shows: emphasis, code-font ticks and the syntax of a link left
  out, a link's target dropped (`Layer **8**`, `` `§8.1` ``, `[Layer 8](#layer-8)`
  name Layer 8 and §8.1), and the signs in any case (`LAYER 8`).
- A unit is named by an id after `Layer`, `Layers`, `§`, `§§` or `Section(s)`,
  directly or in the list or range after the word (`Layers 3, 8 and 9`,
  `§§3.1–9.1`, `Layers 3 to 9`, `Layers 9 (8, 10)`; the units inside a range
  count), or by an id with a dot or a letter standing alone (`8.1`, `A.1`; never
  a bare integer).
- Whose unit an id names: that of the roadmap of `of Name` right after it, even
  where that roadmap has no such unit (the reader then reports an unresolved
  reference); else of a name that governs the list it stands in (`Alpha §1.2,
  §8.1`, `Alpha 3.1, 2.1`) when that roadmap has such a unit or the id follows
  the name directly (`Name §3.3`), and the README's own otherwise; else of the
  README's own roadmap and of every roadmap its clause names,
  in any form (`FamRoute's`, `Fam Route`, `FamRoute.8.1`, `FamRoute:§8.1`,
  `§8.1 in FamRoute`). An id the reader read as another roadmap's unit is that
  roadmap's, and so is a citation's first id, or an id of its list under `§§` or
  `Layers`, where that roadmap has no such unit.
- A number of a paper or a book names no unit: an id right after a word such as
  `Theorem`, `Lemma`, `Proposition`, `Corollary`, `Definition`, `Remark`,
  `Example`, `Chapter`, `Appendix`, `Figure`, `Table`, `Equation`, `Step`,
  `Part`, `p.` or `pp.` (`Theorem 2.1`, `Lemmas 3.12–3.13`); and a reference right
  after its source: a key in capitals (`AMFSW §§4.1–4.3`, `PAI Layer 2`,
  `CS:Layer 1`, `L 1.1`), an author (`Lee I §§2.2–2.3`, `Hiai, §4.1`,
  `Kervaire–Milnor §4, p. 510, and §§5–6`) or a source by name (`the source
  paper §1.4`). An author is a name, never an ordinary English word: a verb, a
  function word or an adverb, a noun that heads a dependency or names a kind of
  unit, the last word of a title (`Requires §8.1`, `Uses 8.1`, `By §8.1`,
  `Results of §8.1`, `Targets 2.1–2.2`; the list is data in the script, drawn
  from the statements of the repository) is none, nor is a word that glosses
  the id before it (`§1.4 Poisson, §1.6`), a word with a colon (`Internal: 3.1`)
  or an id of a list (`Layer B, §A.1`). Where the word stands in its sentence
  decides nothing (`Kato §12.10 gives …` is a source). A source governs the
  reference right after it and that reference's list, never across `;`, a full
  stop or a link. A link to an anchor (`[Layer 8](#layer-8-…)`) is no source's,
  and a reference followed by `of this roadmap`, `from this roadmap`, `in this
  roadmap`, `above` or `below` is the README's own, whatever name stands before
  it.

A name the reader did not read, in a statement outside every excluded layer, is
an error: the check, and `--fix` after writing the files, exit non-zero and
name the line; `--stats` counts these on a line of their own. Inside an
excluded layer it is a warning, as above.

Known limits of the warnings inside an excluded layer:

- a statement there that no unit of the goal reads is not looked at at all: a
  layer's own `*Needs:*` line when its sections in the goal have lines of
  their own, the statements of an outer excluded layer
  when only a unit of a layer nested in it is in the goal, the lines of a layer
  nested in it none of whose sections is in the goal;
- a warning does not know what the reader ignores: an unread name of the
  layer that holds the reading unit, of the unit itself, or of a sibling in a
  `Dependencies` subsection that a section reads for its citations alone, is
  warned about all the same;
- a lettered layer of a bold label ends at the next bold label that starts with
  `Layer` and an id, even one that defines no layer, while a numeric layer of a
  bold label runs on through a lettered layer's label (no unit carries a
  lettered id); the message of the check calls a layer named by
  `exclude_layers` itself "a unit of a layer that `exclude_layers` names"; and
  "standing for N items" in `--stats` counts, besides the sections of the
  excluded layers, the units in them that only a citation finds, so it follows
  what the goal cites.

Known gaps. What neither the reader nor the net sees:

- a unit named by description (`the comparison layer`), and one the reader reads
  as another roadmap's (`Alpha §1.2 and §8.1 in FamRoute` names Alpha's §8.1,
  which Alpha has), or that a name governs as its list does (`Alpha §1.2 and 8.1`
  is Alpha's 8.1 where Alpha has one, though the README may mean its own);
- a cue the reader applies where a human would not (`cannot be stated without
  Layer 8`): a reference set aside counts as read;
- a section of the README's own roadmap right after a capitalised word that is
  a name and no ordinary word, where no source is meant (`Kummer 8.1`): the
  word is taken for an author;
- an id without a sign, a dot or a letter outside a list (`Layers 3 of the
  proof, 8`), a lettered id with no sign of its own after a phrase, an id in a
  parenthesis inside a parenthesis;
- a lettered layer named by its bare id, without the word `Layer`
  (`[P0](#layer-p0-…)`);
- a range with a sign on both ends, with other words or marks, or of lettered
  sections (`Layer 3 – Layer 9`, `§3.1 – §9.1`, `3.1 to 9.1`,
  `Layers 3 up to 9`, `Layers 3, …, 9`, `§§A.1–C.2`), and a range one of whose
  ends is no heading of the roadmap;
- a reference after a source in the same list (`Kato §9.1 and Layer 8`);
- an id in a parenthesis after another roadmap's citation, which is given to
  that roadmap (`Alpha §1.2 (in the model of 10.1)`);
- a label that does not open its line (`Some statement. *Needs:* …`, a table
  cell), a label of another form (`**Dependencies:** Layer 4.`), and a list
  separated from its label by a blank line;
- a sign joined to its id by an HTML entity, a tag or a hyphen (`Layer&nbsp;8`,
  `Layer <b>8</b>`, `Layer-8`), the slug of an item (`FamRoute.Layer8`), and a
  subsection id that is no heading (`§8.1.2`, `§8.1a`);
- a roadmap referred to by a pronoun or named in an earlier sentence (`Its
  Layer 8`).

The check is also known to report where nothing excluded is meant:

- a negation or a consumer's statement that begins with a capital or follows a
  full stop (`No Layer 8 input.`, `B.1. Used by Layer 8.`), and any such
  statement in a `Dependencies` subsection of a layer that has sections, whose
  cues no unit reads;
- another roadmap's units written with words between the name and the id
  (`Alpha Layers 3 to 9`, `the Alpha roadmap, Layer 8`, `Alpha, in particular
  §8.1`);
- a list of a paper's numbers after one locator word (`Theorems 9.1, 9.2, and
  8.1 of [HB]`), and a number in a bracketed key or after an author and a comma
  (`[HB, 8.1]`, `Heath-Brown, 8.1`, `Hartshorne IV, 2.1`).

The net does report, as the README's own, an id that continues a citation past
a phrase (`Name §2.1, decomposition groups, and §4.1`), a list of a roadmap that
has no such unit (`Name §5.2, and §§4.3`), a reference after a paper's number
and `and` (`HNR Theorem 2.1 and §5`), one after a roadmap named in words with
other letters (`Néron models §5.4`), and one after a roadmap abbreviated by an
ordinary word (`Foundations 4.3`): write the name again, or a sign on every id.
The reader does not read `to` or `through` as a range: statements in the
repository write ranges so, and reading them would change what those statements
need. The net does read them, so such a range under a cue (`no Layers 3 to 9
input`) is reported for an excluded layer inside it. An `exclude_layers` title
that matches no layer heading excludes nothing and is no error; `--stats` names
it on its own line.

Only `description`, `goal`, `root` and `exclude_layers` in an umbrella file are
written by hand; the generator keeps them and writes everything else. In a
target list, an item's mark (`[x]` done, `[~]` in flight) and the clauses of its trailing group
that the generator does not write (`partial: #N`, `in flight: #M`) are kept by
slug when it is regenerated, so an operator may tick items in the file and a
check of that change passes. A slug that is no longer an item loses what was
recorded for it, and `--fix` and `--stats` name it.

- `python3 .github/scripts/gen_umbrella.py` checks that the committed files equal
  the generator's output and exits non-zero on drift, or when a statement of
  dependency outside every excluded layer names a unit of a layer that
  `exclude_layers` names in a form that is not read.
- `--fix` writes them. When a statement outside every excluded layer names a
  unit of an excluded layer in a form that is not read, it writes them all the
  same and exits non-zero: the files may not state the goal in full and are not
  to be committed. The check and `--fix` print one line on the warnings inside
  excluded layers, when there are any, and fail on none.
- `--stats` writes nothing and prints counts and problems: ids that resolve in
  no README, dependencies stated and written, dependencies dropped to break
  cycles, the needs of units of excluded layers that the goal follows, names of
  excluded units that are not read (errors, and inside excluded layers
  warnings), `exclude_layers` titles that match no heading, the size of each
  file.

The [`sync-main`](../workflows/sync-main.yml) workflow runs `--fix` on `main`
on every run, then the check on what it wrote, and puts the result in whatever
it lands next: a dropdown sync or the waiting progress reports. If either fails,
the run fails and no umbrella file lands, so a target list that may lack a need
named in a form that is not read never reaches `main`; the dropdowns and the
reports land all the same. With nothing else to land, the umbrellas go alone
while the merge queue is empty, or once they were last written a day ago. They
do not land after every roadmap merge: a move of `main` outside the merge queue
makes the queue rebuild every candidate, and roadmaps merge many times a day,
so the umbrellas on `main` may lag the roadmaps by a day or more. The
[`publish-lists`](../workflows/publish-lists.yml) workflow keeps them current on the branch `lists`:
after every push to `main` it commits there `main`'s tree with the umbrellas and the goals' items
files regenerated (`publish_lists.sh`), and a file `.lists-source` naming the commit of `main`, once
both generators have written every file and both checks pass on the result (`gen_goals.py` exiting 3
is a warning); otherwise the run fails and `lists` keeps its tip. The
[`umbrellas`](../workflows/umbrellas.yml) workflow checks pull requests that touch
`umbrellas/` or the generator, at the pull request's head commit: it runs
`test_gen_umbrella.py`, which runs the generator on throwaway trees, and then the
check, against the roadmaps of that same commit. A pull request that only changes
roadmaps is not checked; the sync picks the change up. If the check fails,
run `--fix` on the branch and commit the result.

To add an umbrella, write `umbrellas/NAME.toml` with a one-line `description`
and the `root` directory (optionally a `goal`, the statement the target list
opens with, and `exclude_layers`), run `--fix`, and commit both files. An umbrella file without `root`
is left as it is.

The generator reads every README through `readme_text`, as it would be
written without section tags (below), and reports the line numbers of the file.

## `section_tags.py`

A roadmap README is divided into units, the structural units of
`gen_umbrella.py` (`Roadmap.units`): sections (`### 3.2 Title`), layers
(`## Layer 3: Title`) and bold labels (`**1.2 Title.**`). Dividing a README
anew changes the numbers of its units. A section tag is a permanent name for a
unit, which stays with the unit whatever its number. Tags are optional: an
untagged unit is never a problem.

- A tag is six characters: a digit from 2 to 9, then five of
  `23456789bcdfghjkmnpqrstvwxz`, at least one of them a letter. There is no
  vowel, no `0`, `1` or `l` and no capital, since GitHub lowercases anchor ids,
  and the letter keeps every number out.
- A unit carries its tag as an anchor `<a id="7k2qxb"></a>` on the line that
  defines it. On a heading the anchor is glued to the last character of the
  heading's text, with no space before it, and before a closing run of `#`
  (`### 3.2 Title<a id="7k2qxb"></a>`), so that the heading's text, and the
  anchor GitHub makes for the heading, do not change. On a bold label it
  follows the closing `**` (`- **1.2 Title.**<a id="7k2qxb"></a> Text`).
- The title of a unit is the text of its heading, or of its bold label between
  the `**`, after its id and the keyword before it (`Layer`, `Section`, `§`),
  without the separators around it (spaces, `:`, `.`, dashes). Normalised, it
  is also without Markdown emphasis (`*`, and `_` at the edge of a word),
  lower-cased, each run of white space one space. A heading or a label that is
  an id alone (`### 2.6`, `- **2.1.17**: in …`) has no title; the text after a
  label is not its title.
- `assign` derives the tag of a unit from the SHA-256 digest of its roadmap's
  name, its kind (`section` or `layer`), its own id, its normalised title and a
  counter, joined by NUL bytes, and counts on while the result has no letter
  or is taken: on an anchor anywhere in the tree, retired, named as the
  replacement of a retired tag, or given earlier in the same run (`derive`,
  `fresh_tag`). Two branches that tag the same unit give it the same tag, so
  their changes merge, unless its first derivation is taken in one tree and not
  in the other; then the two anchors differ, the merge is a git conflict on
  that line, and it is resolved by keeping one of them. Two branches that give
  two different units the same tag merge without a conflict, and the merged
  tree fails check 1 below; one side removes its anchor and runs `assign`
  again. A new section that takes the number of a
  deleted one under another title gets another tag, so the deleted section's
  tag is lost and must be retired. An untitled unit has only its id: a new
  untitled unit that takes a deleted untitled unit's id gets its tag, and
  nothing tells the two apart. Once given, a tag is only a string: nothing
  derives it again, and it stays with its unit when the unit's id or title
  changes.

The invariant: `strip_tags` (in `gen_umbrella.py`) removes the anchors of the
tag syntax and nothing else, so it changes no line, and the text that is left
is the README as it would be written without tags. Every other script here
reads a README's file through `gen_umbrella.readme_text`, which decodes it and
applies `strip_tags` (`gen_umbrella.py`, `check_sections.py`,
`check_roadmap_areas.py`); `section_tags.py`, which reads the anchors as well,
keeps the text as the file holds it and reads the units of `strip_tags` of it
(its `strip` command prints `readme_text` of the file). Any other tool that
parses a roadmap README, or hashes it to identify a version of it, reads
`strip_tags` of it, one substitution:

```python
re.sub(r'<a id="[2-9](?=[2-9]{0,4}[bcdfghjkmnpqrstvwxz])[2-9bcdfghjkmnpqrstvwxz]{5}"></a>', "", text)
```

For the same reason a roadmap README does not show the anchor of a real tag
in code font: it is read as a tag wherever it stands. Write `<a id="TAG"></a>`.

The commands run from anywhere in the checkout. A PATH is a README or a
directory, which stands for every roadmap's README in it.

- `python3 .github/scripts/section_tags.py assign PATH ...` gives an anchor to
  each structural unit of the named roadmaps that has none; `assign --all`
  does so for every roadmap under `TauCetiRoadmap/`. Without either it is a
  usage error (exit 2). It never writes under `Completed/`, nor a README that
  is not valid UTF-8, and it refuses a README whose text without tags would
  change. It leaves alone, and lists as `not tagged: path:line: reason`, a unit
  whose anchor would be wrong:
  - a unit on a line of an indented or a fenced code block, which would show
    the anchor as text, of an HTML block (raw HTML, a comment), which GitHub
    passes on without reading Markdown in it, or of a link reference
    definition (a label inside a title of several lines), which GitHub does
    not show and which the anchor would break. `read_blocks` finds these lines
    once per README by reading its block structure line by line as GitHub's
    parser, cmark-gfm, does: block quotes and list items (each with its content
    column) and the lines that go on in them, paragraphs and their lazy
    continuation lines, fences (in list items as well), HTML blocks of each
    kind, tables, a tab counting to the next multiple of four columns, and the
    link reference definitions a paragraph opens with (a destination whose
    parentheses nest up to 32 deep, a title over several lines), which leave
    the paragraph, and a list item that holds nothing else ends at a blank
    line. A line indented four columns or more beyond the content column of the
    container it goes on in is code unless the line before it is in a
    paragraph, and a code block goes on over blank lines;
  - a bold label that does not open a block: the line before it is text
    (neither blank, nor a heading, nor a code fence), and the label is no list
    item, each as GitHub reads it (only spaces and tabs make a line blank or
    follow a list marker or a heading's `#`; a no-break space or U+2003 is
    text). Such a line renders inside the paragraph above it. Most of these are
    bold ids in running prose (`AutomorphicGaloisRepresentations **§1.5** and` /
    `**§6.1**; and …`); a section label written so is tagged once a blank line
    separates it from the paragraph above;
  - a shape whose rendering the anchor would change: a label closed by `***`; a
    label whose closing `**` lies inside a code span (a backslash escapes a
    backtick outside a code span only), raw HTML (a tag's attribute, a
    comment), an autolink, a bare web address, the text, the destination or the
    label of a link, an image's description (a reference link or image resolved
    against the README's definitions), or `$…$` math; a closing `**` that closes
    nothing (escaped, after a space, or after punctuation and before a letter or
    a digit); a heading whose text ends in a backslash; and an anchor that would
    not stand alone (raw HTML left open before it would take it in), would
    change a link, would make the emphasis delimiters around it pair otherwise,
    or would change a link reference definition that opens its paragraph (end
    its title, or go into a title that GitHub keeps after it ended the
    definition before it). `read_inline` reads the paragraph that holds the
    label as cmark-gfm reads inline text, from left to right, and pairs its
    delimiters as cmark-gfm does, with and without the anchor;
  - a label whose paragraph, or a heading whose text, read with the anchor or
    without, meets a reference that GitHub may resolve otherwise than the tool
    can tell. The tool takes a reference to resolve only when its text or label
    matches a definition with ASCII letters folded alone (as every build of
    cmark-gfm folds them), and not to resolve when it is over 1000 bytes
    (cmark-gfm looks none up; a CRLF line break counts one byte) or matches no
    definition with every letter folded by Python (a character that Python's
    Unicode does not know may fold in any way). Every other reference is open,
    and a label or heading whose reading meets one is skipped;
  - a label whose paragraph, or a heading whose text, holds a `[` while the
    README's references may expand to more bytes than cmark-gfm allows (100,000
    or the size of the README, whichever is larger), past which it resolves
    none. The tool's bound on what they expand to is the number of `[` in the
    README outside the lines of its link reference definitions (which
    cmark-gfm takes out before it reads inline text) times its longest
    definition with the title cmark-gfm scanned for it: at least cmark-gfm's
    count, whatever labels it matches;
  - a label whose paragraph, or a heading whose text, holds `[` before `^`,
    `\^` or `&` (GitHub, with footnotes on, may read a footnote reference
    there, after an escaped caret or an entity as after `^`, and show the text
    up to the next `]` as written), or a bare web address (`www.` or `://`
    outside code, raw HTML and the destinations of links), whose extent GitHub
    decides by rules the tool does not follow to the character;
  - a label or heading where the anchor may change how the emphasis delimiters
    pair for some class of the characters outside ASCII next to them: whether
    such a character is punctuation depends on the Unicode tables of GitHub's
    build, so each is tried as punctuation and as none (unless the runs the
    anchor touches pair and are used up alike whatever the classes; more than
    eight such characters count as a change);
  - a heading for the generator that is no ATX heading for GitHub, or one whose
    text is not the generator's: white space other than a space or a tab after
    its `#` or around its text, which the generator leaves out and GitHub keeps;
  - a bold label on a row of a table, whose cells GitHub reads one by one, or
    in a paragraph whose last line GitHub reads as a table's header row (it
    then reads `\|` in the lines above as `|`, and no definition there);
  - every unit of a README that holds a carriage return that no line feed
    follows (GitHub breaks the line there, the scripts do not), that holds a
    backslash right before a CRLF line break (for GitHub the backslash stands
    before a line feed, for the tool before a carriage return, and inside
    `<…>` it passes that character), that opens with
    a byte order mark (which GitHub drops) or holds a NUL (which GitHub reads as
    U+FFFD), or that holds text that may be a footnote definition (`[^label]:`
    anywhere in a line), which GitHub reads and renders elsewhere or not at
    all, and the tool does not read;
  - every unit of a README that holds a vertical tab, a form feed or a
    character from U+001C to U+001F: Python, and so the generator, reads them
    as white space (some as line ends), GitHub as text, or the first two as
    white space in some constructs only;
  - every unit of a README with a line that goes on in a paragraph lazily with
    a tab before its text: GitHub writes the rest of a tab that a container
    takes in part as spaces, so a label over that line break may be over 1000
    bytes for GitHub and not for the tool;
  - every unit of a README whose references may expand past cmark-gfm's limit
    (by the bound above) and which, with an anchor on each unit, would hold
    more than 100,000 bytes: the anchors are part of the document whose size
    sets the limit, so an anchor anywhere could change which references
    resolve.

  Running it again changes nothing.
- `check [--base REV] [--all-problems]` is described below.
- `where TAG ...` prints `TAG  path:line  Roadmap §id  title` for each unit
  that carries the tag, `TAG  path:line  on a line that defines no unit` for
  an anchor elsewhere, or says that the tag is retired or unknown; it exits 1
  if one is unknown.
- `strip PATH` prints the README without the anchors.

The rules:

- A unit that moves, inside its README, to another roadmap or under
  `Completed/`, keeps its tag: the anchor moves with the heading or the label.
  Renumbering or retitling a unit leaves its anchor as it is.
- When a unit is split, the tag stays with the part that keeps the main
  statement, and the other part gets a new tag (`assign`).
- When units merge, one tag stays on the merged unit, and the other is retired.
- A tag is retired only when the content of its unit is deleted, or when its
  unit is merged into another: it is added, one per line, to
  `retired_section_tags.txt` (`#` starts a comment). A retired tag is never
  given again and never leaves the list.

`check` prints one line `path:line: message` per problem and exits 1, or
prints a summary line and exits 0. It fails on:

1. a tag that two units carry;
2. an anchor on a line that defines no structural unit (a heading inside a code
   fence is none), on a unit that `assign` does not tag (for a bold label in
   running prose: put a blank line before it), not where the syntax puts it on
   its line, or two anchors on one line. The message of an anchor on a line of
   a code block, an HTML block or a link reference definition says so;
3. a retired tag that a unit carries;
4. a line of `retired_section_tags.txt` that is no tag, or a tag listed twice. A
   line `TAG -> NEWTAG` is read as well, and fails when no unit carries NEWTAG
   and NEWTAG is not retired, or when such lines loop;
5. a README that is not valid UTF-8.

With `--base REV` it reads the READMEs and the retired list of the commit REV
from git, without a checkout and only the READMEs that differ from the
checkout, each README on its own, and fails as well on:

6. a tag that a unit carries at REV and no unit carries now, unless it is
   retired now;
7. a tag retired at REV and not now;
8. a tag that has left its section. For a tag that one unit A carries at REV
   (in roadmap R, with normalised title X and id i) and one unit B carries now,
   in a README that differs: B is the same section when it is in R and has the
   title X, whatever its id, or, X being empty, when it is in R with the id i.
   A README moved to another folder with its text as it was (a renamed roadmap,
   or one moved under `Completed/`) is still R: its units are the same
   sections, and one line `README moved: P -> Q` under `to confirm:` says so.
   Otherwise the tag has left its section when X is not empty, A was the one
   unit of R titled X at REV, one unit A' of R is titled X now, A' is not B,
   and A' carries no tag, or carries a tag that has itself left its own section
   (at REV it was on a unit of another title or roadmap): the section stands
   under its title, and the tag sits elsewhere. So are reported, one problem
   per tag, a rotation of tags among sections, and a run of tags shifted by
   one (a section inserted in front of a numbered run, the anchors left on
   their numbers, then `assign`). The message gives both ways out: put the
   anchor back on the section that keeps the title; or, if that section was
   split or rewritten, give the tag to the part that keeps the main statement
   and run `assign` for the other part. Two tags each of which sits on the
   unit that now stands, in that sense, for the other's section are one
   problem, a swap.

In every other case where B is not the same section, `check` prints a line
`tag T: was "R §i X", is "R' §j Y"` under `to confirm:` and does not fail: a
retitle, several sections retitled at once, a section moved to another
roadmap with its tag, a tag on a unit of another title while its old title is
gone, shared by two units, or carried by a tag that is in its own section, and
an untitled unit whose tag sits under another id. Two sections of one title
whose tags swap pass unseen.

A problem of the list 1–5 that the tree of REV has as well is printed under
`already at REV:` and does not fail: only what a change adds fails. Problems
are matched by what they are, not by their line: the tag, the README, the id
of the unit or the text of the line, and the units that carry a duplicate (in
any order), so that a duplicate that moves to another unit is new, two
sections that carry one tag and change places are not, and each problem of
REV matches one problem now. An empty or unknown REV is a usage error (exit 2).
`--all-problems` makes the problems of REV fail as well: it is the audit to
run on main, where `check` alone lists every problem of the list 1–5.

Known limits:

- a bold label whose `**…**` is longer than a line, re-wrapped onto two lines,
  is no unit any more, so its tag is lost and its anchor is on a line that
  defines no unit;
- nothing reads the text of a section, so a section rewritten under its title
  keeps its tag silently;
- a problem that REV already has counts as new once its unit is renumbered,
  its line edited or its README moved, since those are part of what names it;
- a second section under the old title of a section that a tag has left makes
  the title shared, and the problem a note;
- `check` reads each README on its own, so it reads a tree with two roadmaps
  of one name, which the generator refuses.

The [`section-tags`](../workflows/section-tags.yml) workflow runs on every pull
request and every merge-queue candidate, with no path filter, so that it can
be made a required check. Whether it is required is the repository ruleset's
business; until it is, a failing run stops no merge, and a problem can land.
On a pull request it checks GitHub's merge of the pull request into its base,
with the scripts of that merge; in the merge queue, the candidate on top of
what is ahead of it. In both cases the base is the commit's first parent,
`HEAD^1`. It runs `test_section_tags.py`, then `check --base`.
`test_section_tags.py` runs the commands on trees held in memory, the script
on throwaway trees and `--base` on throwaway git repositories, and the
generator on a tagged tree and its untagged twin; `test_gen_umbrella.py`
checks that the generator's files and `--stats` are the same on both.

## Compiled roadmap cache

The `build` job in [`ci.yml`](../workflows/ci.yml) restores `.lake/build`, including
Lake's dependency traces, from the latest compatible compiled-roadmap snapshot.
Mathlib and Tau Ceti still use their separate caches; `.lake/packages` is not part
of this snapshot. The build continues to run `lake build` on the entire target
set, letting Lake rebuild changed modules and their transitive dependents rather
than maintaining a second dependency scanner in CI. After a restore, the workflow
prunes cached module outputs and traces whose roadmap source no longer exists,
including old paths when a module moves into `Completed/`.

Cache keys include the runner OS/architecture, a hash of `lean-toolchain`,
`lake-manifest.json` and either Lake configuration file, and a fingerprint of
every tracked Lean source’s contents and path. Prefix restoration is allowed
only within the same pin/configuration hash. Changing a library pin therefore
starts with an empty roadmap cache and checks all targets. A missing or evicted
cache also falls back to a full build.

Only successful pushes to `main` save snapshots. PRs and merge candidates can
restore that shared cache. The `main` push skips Lean setup and build only when
an early lookup finds the exact snapshot and this workflow passed for the
pushed SHA under `merge_group`. Otherwise it builds and can publish a new
baseline. Merge candidates always run Lake across the entire target set, and
the existing Markdown-only PR skip rules still apply.

The job summary records the restore result and the unpacked sizes before
pruning, after pruning, and after compilation. The separate restore, build,
and save step durations are recorded in the Actions log. The save step also
logs the compressed archive size when a snapshot is uploaded.
