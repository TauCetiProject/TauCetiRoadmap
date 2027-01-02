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

- **`assignable`**, optional, `false` unless set: `true` makes the items file a work list (see
  "Working from a goal").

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
has the package prefix there (`TauCetiRoadmap.PDE §1.1`), and, when a pull request is
validated (below), in any form when it is the name of a roadmap at `BASE`, so that deleting a
supplier holds what cites it. A recorded `[x]` outranks a hold, and a recorded `[~]` is kept and
written without a `held:` clause, so that only a `[~]` the hold wrote clears with it. A citation of
a section an archived roadmap
defines is no such reference: it is satisfied. Text that names no roadmap and no section, such as an
author, a book or the library material a section uses, is not read as a reference at all.
Membership is computed on the stated dependencies.

Each item carries `fp:`, the first 12 hex digits of its section's fingerprint, and the file names
the rule in a line `<!-- fingerprint-rule: 2 -->`. A section id says which section; the fingerprint
says what it asks for. Rule 2 is a SHA-256 over, in order and separated, the rule number; the
section's own text, heading included, without the units nested in it; and the
signatures of the declarations of the roadmap's `Suggested.lean` that the section names in code font,
by full name or a tail of it at least as long as the name the declaration writes. A declaration's
signature is its text up to `:=` (or `where`, or its first `|`), all of it for a structure, class or
inductive type, so that its fields and constructors count, after the commands in scope before it that
open a namespace or section or change what a statement means (`variable`, `universe`, `open`,
notation and the like); a proof is outside it. For a
layer that is itself an item, its own text takes the section's place and the layer around it gives
the introduction. Only line endings and white space at the end of a line or a part are ignored.

Before `fp:` stands `ctx:`, the section's context digest: the first 12 hex digits of the SHA-256 of the
roadmap's opening material (its README before the first layer heading), a `/`, and those of the
introduction of the section's layer (its text before its first section or nested layer) with the layer's
Dependencies subsection. Editing one section changes its fingerprint alone; editing a roadmap's
conventions changes the context of all of its sections and no fingerprint. A changed context ends no
completion: it makes a done section due for another audit, after every other reason for one. What a
section requires therefore belongs in its own text, which may cite the shared text.

A rule that hashes other text gets a new number, and a fingerprint is compared only with one of the same
rule. Rule 1 hashed the opening material and the layer text too, between the rule number and the section's
own text; what was recorded under it is carried over by
[`[[conversion]]` entries](#changes-to-what-a-section-requires).

`python3 .github/scripts/gen_goals.py --changed BASE`, `BASE` a commit, reads the roadmaps at `BASE`
from the local repository and lists, for each roadmap whose files differ: the ids whose fingerprint
changed, with the part that changed (own text, Lean signatures) and the title if it changed; whether
the opening material changed, and the ids whose layer's introduction or Dependencies did; the ids
removed; and the ids reassigned, whose title changed beyond editing: fewer than half the words of
the shorter title, lower-cased and leaving out words such as "the" and "of", kept in order in the
other. It is meant for reading on a pull request that edits READMEs; it always exits zero.

`goals/cycle-exceptions.toml`, written by hand and reviewed, lists the dependencies set aside to
order the work, each an `[[edge]]` with the `unit` and the unit it `needs`, by slug, under a comment
giving where the README states it and the cycle it closes. The same edge is set aside in every goal
that contains it; the item it names stays in the goal, and the items file lists it with `>`. A cycle
among a goal's items that the file does not break fails the check, naming its edges. Without the file
nothing is set aside.

`goals/DIAGNOSTICS.md`, generated, lists for the goals' items what the reader could not settle: held
items, references that do not resolve, the edges set aside and the cycles left.
`python3 .github/scripts/gen_goals.py --graph FILE` writes the stated graph of every roadmap, with
the place of each dependency, as JSON; the goals workflow uploads it as an artifact.

Unless the goal is assignable, the items file carries no target-list marker, so a worker does not
take work from it. An item's mark and any clause the generator does not write (`partial: #17`) are kept by slug when the
file is regenerated, and are one state per section: what any list records for a section, a goal's
items file or an umbrella's target list, is carried into every list that contains it. Two lists
that record different state for one section fail the check; change such a record in every list
that has it. This is so in list format 1, which every list has; "List format 2" below is without
saved marks. A worker key, an item's area heading and slug, names one section across the lists, and
a section has one key in all of them: the check fails on a slug that names two different sections
under one area heading in two lists, and on a section that two lists name differently. Every list,
an umbrella's included, starts a slug with the roadmap's id, which archival keeps.

## Published goals

- **GRH** (`GRH.toml`, list `GRH-items.md`): the Riemann hypothesis for Dirichlet L-functions, every
  roadmap under `TauCetiRoadmap/ShortGRH/` less their comparison layers. It is the goal of the
  umbrella `umbrellas/GRH`, which keeps working: `tauceti work --roadmap-only GRH --roadmap-targets
  umbrellas/GRH-targets.md` works from the umbrella's list, and what either list records for a
  section is carried into the other. The goal's list differs only where this directory's reading
  does: layers with needs of their own text are items, sections of archived roadmaps stay as done
  items, and a choice of route or an unresolved reference holds its section. `tauceti work --goal
  GRH` works from this list. Its stated needs have no cycle, so `cycle-exceptions.toml` sets no edge
  aside for it.
- **LMFDB** (`LMFDB.toml`, list `LMFDB-items.md`): the definitions and theorems that the objects
  displayed and searched in the LMFDB rest on, as sections and layers of 27 roadmaps and the 919
  items they need. It is not assignable: its list publishes what the goal contains and in what
  order, and no worker takes items from it. Much of what its sections ask is already in the
  library, and nothing yet records that per section.

## List format 2

`LIST_FORMAT` in `.github/scripts/gen_goals.py` is the format of every items file, and is 1. Set to 2, the
generator writes the same lists with no completion saved in them:

- a work list's marker line is `<!-- tauceti-targets:v2 -->` in place of the `v1` line, and the only marker
  in the file, so a worker that reads only format 1 refuses the file instead of missing what an assessment
  has reopened;
- an item is `[ ]`; it is `[~]` only with a `held:` clause and `[x]` only with an `archived:` clause;
- there is no `partial:` clause. Any other clause the generator does not write is still kept by slug.

The `fingerprint-rule` line and each item's `fp:` are there as in format 1, and are what a section's state
is computed from: the evidence recorded for that fingerprint, by the one calculation every reader shares
(`tauceti_tools/section_state.py`). An `[x]`, `[~]` or `partial:` that a file of format 1 had saved is
dropped, and the check and `--fix` name each one, that of an item archived since it was saved included.
The umbrellas' target lists, which `gen_umbrella.py` writes, keep format 1 and what is saved in them.

`LIST_FORMAT` becomes 2, in a pull request of its own that regenerates the files, only when all of these
hold:

1. every worker that takes items from a published list reads format 2 and computes state from evidence,
   and every fleet that names a goal runs such workers: an older one stops at the marker;
2. no list saves an `[x]` without `archived:`, or a `partial:` clause, whose section is not covered by
   evidence of its own, and every section done only by a marker without a fingerprint has an assessment,
   or is accepted as open until it has one: format 2 does not count a marker of unknown basis;
3. what else reads the items files, the website's goal pages among it, accepts the `v2` marker;
4. it is settled what becomes of an umbrella's list that has the same items (`umbrellas/GRH`), since a
   worker pointed at it still reads format 1.

## What a section asks for

`python3 .github/scripts/gen_goals.py --material KEY [--at REV | --worktree]` prints, as one JSON
object, what the item whose slug is `KEY` (`ModularCurves.10.4`) asks for, for a reader that judges
whether evidence completes it. It reads the roadmaps and goal files of the commit `HEAD` of the local
repository, or with `--at` those of the commit `REV`, so the commit it names holds the text it prints;
uncommitted edits are not read. `--worktree` reads those of the working tree instead, as a preview, and
writes nothing; the two options do not combine. A key that no roadmap or README defines, one that two
items would carry (`### A1` and a bold label `**Aα1.**` that a goal's `sections` names, both written
`A1`), an alias rather than the item's own key, or the id of something that is not an item (a layer
that has sections) exits 1 with one line on standard error. An item of an archived roadmap works, and
so does one that only a goal's `sections` can name, an item of a numbered list or a bold label that no
section cites. The object, schema `tauceti-section-material/v1`:

- `schema`, `key`; `section`, `{focus, id}` as a worker's target marker names it: the area heading
  of the item in a list (`Completed/NAME` for an archived roadmap) and the slug;
- `roadmap`, `{id, path, archived}`; `roadmap_commit`, the commit read in full, `HEAD` or `REV`;
  with `--worktree`, `HEAD` when no `README.md`, `Suggested.lean` or `metadata.toml` under
  `TauCetiRoadmap/` or `Completed/` is staged, modified, untracked or ignored, and otherwise `null`,
  as it is outside a repository: a reader that needs committed text refuses `null`;
- `fp`, the whole fingerprint, `fp_shown`, its first 12 hex digits as the lists show it, and
  `fp_rule`; `context_shown`, the context digest as the lists show it;
- `title` and `line`, the README line that defines the item;
- `text`, the item's own text, and `context`: `opening`, `layer_introduction` and `dependencies` (the
  layer's `Dependencies` subsections, joined by a blank line), each `""` when there is none, exactly
  as the context digest reads them;
- `needs`, the keys of the items it states it needs, before any edge is set aside for a cycle, and
  `held`, why the reader holds it (empty when it does not);
- `lean`, `[{name, signature}]`, the `Suggested.lean` declarations its text names, in the file's
  order, each signature as the fingerprint reads it;
- `parts`, `[{label, sha256}]`, the pieces the fingerprint hashes, in order: `rule`,
  `text`, then `lean NAME` for each entry of `lean`;
- `pins_exhaustive`, always `false`: reserved for a roadmap that states that a section's pins in
  `Suggested.lean` are its whole obligation, which none does yet.

`fp` and `context_shown` are recomputed from the object alone. The pieces are the strings `str(fp_rule)`;
`text`; and the `signature` of each entry of `lean`. Each piece's SHA-256 over its UTF-8 bytes is its
entry of `parts`, and `fp` is the SHA-256 of the pieces joined by `"\n\x1e\n"`. The layer text is
`layer_introduction` followed, when `dependencies` is not empty, by `"\n\n"` and `dependencies`. An object
of `fp_rule` 1, as an earlier commit prints it, has `opening` and the layer text between the first two
pieces and no `context_shown`:

```python
c = m["context"]
layer = c["layer_introduction"] + ("\n\n" + c["dependencies"] if c["dependencies"] else "")
pieces = [str(m["fp_rule"]), m["text"]] + [d["signature"] for d in m["lean"]]
assert sha256("\n\x1e\n".join(pieces).encode()).hexdigest() == m["fp"]
assert "/".join(sha256(t.encode()).hexdigest()[:12] for t in (c["opening"], layer)) == m["context_shown"]
```

An item of an active roadmap takes about fifty seconds, since its key and needs are read from the
stated graph of every roadmap; one of an archived roadmap, a few.

## An example

A goal of two sections of one roadmap, as it would be written:

```toml
description = "Analytic substitution and the identity and maximum principles for restricted power series, with everything they rest on."
assignable = true

[[root]]
roadmap = "RestrictedPowerSeries"
sections = ["2.2", "2.4"]
```

An excerpt of the list it generates, to illustrate the format (`…` marks lines left out; the list
follows the roadmap's README, so today's may differ):

```markdown
# RestrictedPowerSeriesPrinciples: items
<!-- tauceti-targets:v1 -->
<!-- fingerprint-rule: 2 -->

Goal: Analytic substitution and the identity and maximum principles for restricted power series,
with everything they rest on.

Roots: RestrictedPowerSeries (2.2, 2.4).

This list is a work list: `tauceti work --goal RestrictedPowerSeriesPrinciples` takes its open items
whose needs are done. An item of a roadmap under Completed/ is listed under its own heading, which a
worker skips.
…

## RestrictedPowerSeries
- [ ] `RestrictedPowerSeries.0.1` — §0.1 Native restricted-series algebra (ctx: f08c0f317167/c4a55355e140; fp: f2d092c95174; needs: none)
- [ ] `RestrictedPowerSeries.0.2` — §0.2 Maps of coefficients (ctx: f08c0f317167/c4a55355e140; fp: 0f70b86aae8a; needs: RestrictedPowerSeries.0.1)
…
- [ ] `RestrictedPowerSeries.2.2` — §2.2 Analytic substitution and translation (ctx: f08c0f317167/c86cb5c0f3f9; fp: 391e5e79bd75; needs: RestrictedPowerSeries.0.1, RestrictedPowerSeries.0.2, RestrictedPowerSeries.0.3, RestrictedPowerSeries.1.1, RestrictedPowerSeries.1.2, RestrictedPowerSeries.1.3)
- [ ] `RestrictedPowerSeries.2.4` — §2.4 Identity and maximum principles (ctx: f08c0f317167/c86cb5c0f3f9; fp: 8f779090c064; needs: RestrictedPowerSeries.2.1, RestrictedPowerSeries.3.3)
- [ ] `RestrictedPowerSeries.3.3` — §3.3 Integral structure at unit radii (ctx: f08c0f317167/a3732ebb8447; fp: 279eae314d72; needs: RestrictedPowerSeries.0.2, RestrictedPowerSeries.2.1)
```

An item the README does not settle is held. In a goal that contains §3.2 of `ModularCurves`, whose
*Needs:* line offers a choice of route, it reads

```markdown
- [~] `ModularCurves.3.2` — §3.2 Naive level structures (held: route choice ModularCurves §0.8 or ModularCurves Layer 4; ctx: 2711875806c5/ed876948920d; fp: 9ec3701c0e4c; needs: ModularCurves.0.3, ModularCurves.0.4, ModularCurves.0.7, ModularCurves.2.1)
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
its items is not set aside, an exception is not a stated dependency, two lists record different
state for a section, a worker key names two sections, an assignable goal is refused (below), or a
generated file differs from what the READMEs give: with exit status 1 when a generated file differs,
and 3 when the files are as generated and only a goal's problem remains. `--fix` exits 3 when it wrote
every file and a goal has a problem, and 1 when it could not write them.

## Pull requests that change a roadmap

A pull request that changes a README, a `Suggested.lean` or a `metadata.toml` under `TauCetiRoadmap/`
or `Completed/`, or moves a roadmap to `Completed/`, is checked by the goals workflow as well
(`.github/workflows/goals.yml`): `python3 .github/scripts/gen_goals.py --validate BASE`, on the
pull request merged into `main` with `BASE` the `main` it merges into, fails when the change makes a
goal invalid where it was not at `BASE`: a root that no longer resolves, a cycle among a goal's items
that `cycle-exceptions.toml` does not break, a worker key that names two sections or a section under
two keys, conflicting recorded state, or a reference among a goal's items that newly resolves to
nothing, a citation of a roadmap the change deletes among them. It does not fail because the generated items files are now stale: the author of a roadmap
change does not regenerate them. The workflow's summary lists what `--changed BASE` reports, the
sections whose fingerprint or title the change alters, the shared text it edits and the ids it removes
or reassigns, for the reviewers.

The same workflow fails when the change alters the fingerprint of a section and does not classify
that change (next section).

The items files on `main` are regenerated by the workflow that writes the umbrellas there
(`sync-main.yml`), and land with them: at once while the merge queue is empty or stuck, and
otherwise once the umbrellas were last written a day ago, or earlier with other generated files.
Until then an items file on `main` describes the READMEs as they were.

The branch `lists` has them current. After every push to `main`, `publish-lists.yml` commits there
`main`'s tree with the items files and the umbrellas' target lists regenerated, and a file
`.lists-source` holding the commit of `main` the tree was made from. It publishes only a tree whose
lists both generators wrote in full and whose checks pass, a goal with a problem written without its
target-list marker; a run that cannot fails, visibly, and the branch keeps the lists of an earlier
commit with that commit's READMEs. A reader of that branch has READMEs and lists of one commit; a
worker reads it when `TAUCETI_ROADMAP_LISTS_REF=lists` is set.
The branch is not a descendant of `main` and nothing is merged from it.

## Changes to what a section requires

Completion recorded against a section's fingerprint says nothing about another fingerprint, so a
pull request that changes the fingerprint of an existing section says which kind of change it is, in
a file of its own, `goals/fingerprint-changes/NAME.toml`:

- **`editorial`**: a correction, a rewording, a renumbering or a moved citation that leaves what must
  be proved unchanged. Completion recorded against the earlier text carries forward.
- **`strengthened`**: the section now requires more, or a result it rested on was removed. The section
  is open for its new text, and what depends on it is not eligible until there is evidence for that
  text.

An edit of the text a roadmap's sections share, its opening material, a layer's introduction or a layer's
Dependencies, changes no fingerprint and needs no entry. When it asks more of a section, say so in the
section, which is what a worker is given and an audit judges.

The file is written by hand, from the entries the check prints, and its reviewer is the reviewer of
the pull request. Its author chooses its name: short, made of letters, digits, `.`, `_` and `-`, and
not the name of a file already there; the check suggests one, the first roadmap the change alters
and a hash of the changes (`RestrictedPowerSeries-4f0c2a91.toml`). One file per change keeps two pull
requests from ever editing the same file. An entry is either one section or every section of one
roadmap that the change alters:

```toml
[[section]]
key = "RestrictedPowerSeries.2.2"
from_fp = "302be7b1582b"
to_fp = "9d04c1e7a3b0"
fp_rule = 2
kind = "editorial"
note = "a citation renumbered"

[[roadmap]]
roadmap = "RestrictedPowerSeries"
kind = "editorial"
fp_rule = 2
sections = 41
digest = "5be0c4b07d3e9a1f…"   # 64 hex digits, as the check prints it
```

- **`[[section]]`**: `key` is the roadmap's id and the section's id as in an item slug
  (`Layer3` for a layer); `from_fp` and `to_fp` are the first 12 hex digits of its fingerprint before
  and after the change, under rule `fp_rule`. The pair binds the entry to one change of that section.
- **`[[roadmap]]`**: classifies every section of the roadmap `roadmap` (its id) whose fingerprint the
  change alters and no `[[section]]` entry classifies, which is how one entry records an edit made
  throughout a roadmap. `digest` is a SHA-256 of the rule number and the
  sorted `key from_fp to_fp` of exactly those sections, and `sections` is how many there are. A later
  change starts from the fingerprints this one ends at, so its set has another digest: an entry
  cannot classify a change it was not computed for, and if the pull request goes on to alter
  another section of the roadmap, or `main` moves under it, the entry no longer matches and the check
  prints the one to replace it with.
- **`kind`** is `editorial` or `strengthened`; **`note`**, optional, says why.

A "section" here is every unit a goal can carry as an item of its own: a section or layer the README
structures by a heading or a bold label, and each line inside one that an id resolves to, such as
item n of the numbered list under §P (`P.n`), a paragraph labelled by its id (`2.2.3. Prove ...`), a
heading or label that names its id only in a parenthesis, or a paragraph naming it before a colon
(`Define X (3.2.1): ...`). An id of a section's shape (one with a digit, a capital-letter id such as
`A` or `ALS.F`, a lowercase letter or roman numeral) counts whether or not any goal or citation names
it yet. Any other word a heading or label starts with (`**Checks.**`, `**aux. Auxiliary bound.**`) is
nearly always the line's title, and counts once a goal's root, or a citation or id on a `*Needs:*`
line or in a `Dependencies` subsection, names it, before the change or after it; a citation in prose
names nothing, since no list follows it. Such an item's text is
also its enclosing section's, so an edit to it changes both fingerprints, and each needs an entry:
they have different keys, and the section's entry says nothing about the item. A `[[roadmap]]`
entry's set holds the items as well.

A key keeps only the letters, digits and a few signs of an id, so two lines of one README can have
the same key: `**A.**` and `**Aα.**` are both `A`, and `### 1.1` and `- Bound (§1.1): ...` are both
`1.1`. A goal publishes the line its id reaches (`gen_goals.py --material` calls such a key
ambiguous), so the check compares each of them with each line that one of its ids reached before
the change, and a change to either is a transition of its own: two `[[section]]` entries with one key
and different fingerprints. A word of no section's shape that the README writes as such a key
(`Aα` beside `A`) counts for this as a goal's root would read it, whether or not anything names it.
A line whose label is renamed within its key (`Aα` to `Aβ`) is compared with each line of the key
that no id pairs with it.

A goal that comes to publish a key from the other of its lines, its root moved from `Aα` to `A`,
publishes another section under the same key, and its list would keep the mark it recorded for the
key: the check fails on a goal file the change edits or renames so, and names the item and both
lines. Keep the root on the line it named, or give the line it now names a label of a key no other
line has, which makes it a new item. A citation among the goal's items that comes to name the other
line (`Alpha §Aα1` for `Alpha §A1`) moves the item in the same way, and the check sees it only when
the change edits that goal's roots or exclusions too: such an item is new too, and its mark must be
reset by hand.

A section that is new needs no entry. A section the change removes, or whose id a renumbering takes
away, needs none either; `check_sections.py` reports the READMEs that still cite its id. A title is
part of the section's text, so a retitled section is classified like any other; where the title
changed beyond editing, the check says that the id now names another section, whose earlier
completion is not its own. Sections of a roadmap under `Completed/` need none: they are done by
archival. Only fingerprints of the current rule are compared; entries of an earlier rule stay as
history. In a file a pull request adds, an entry of an earlier rule, written before the rule changed, is
named as ignored and classifies nothing.

What was recorded under rule 1 is carried over by entries of a third kind, which
`convert_fingerprints.py` writes into a file of their own:

```toml
[[conversion]]
key = "RestrictedPowerSeries.2.2"
from_rule = 1
from_fp = "302be7b1582b"
to_rule = 2
to_fp = "9d04c1e7a3b0"
context = "5be0c4b07d3e/9a1f77c02b64"
roadmap_commit = "804ff73d3387c482ca36b684be0fc910566c1bcd"
```

The two fingerprints are of one text of the section, its text at `roadmap_commit`, and `context` is its
context digest there; a reader takes the entry as an `editorial` change from the one to the other. A
credit, target marker or assessment of rule 1 that no entry leads from counts for nothing until it is
converted or the section is audited, and the audit queue names it.

The files are **history**: a file is never edited or removed once it has landed, and every entry of
the file a pull request adds must classify something in that pull request. An entry of any file
classifies a change it matches. To find what to add, run

```
python3 .github/scripts/check_fingerprint_changes.py --base main
```

which lists each section whose fingerprint differs from `main` and is not classified, and prints a
file name and the entries that would classify it, each with `kind = "editorial or strengthened"`.
That placeholder is refused, so an entry pasted unedited classifies nothing: replace it with
`editorial` or `strengthened` in each. It prints a `[[section]]` entry for each section of a roadmap
with ten or fewer, and a `[[roadmap]]` entry for each roadmap. In CI the `sections` job of the goals
workflow runs it against the `main` the pull request merges into, and fails while a change is
unclassified or a kind is unchosen, a file of `main` was edited or removed, or an added entry
classifies nothing.

A worker given a goal reads the `[[section]]` and `[[conversion]]` entries when it computes which sections
are done; a `[[roadmap]]` entry does not name its sections, so it carries no evidence across the change.

## Working from a goal

A goal becomes a list that workers take items from when its file sets `assignable = true`. Its items
file then carries the `<!-- tauceti-targets:v1 -->` marker, says in its header that it is a work list,
and is read by the worker as a target list:

```
tauceti work --goal NAME
```

reads `goals/NAME-items.md` from the roadmap checkout of each round and assigns an open item whose
`needs:` are done; `[~]` items, `held:` ones among them, are not assigned. When no item is eligible
the worker falls back to ordinary roadmap rounds in the goal's areas unless told to keep to the goal;
see the worker's documentation for the options. Items of an archived roadmap sit under a
`## Completed/...` heading, which the worker skips: they are done and nothing in the list needs them.

The check refuses `assignable = true`, names why, and writes the items file without the marker,
while the goal has any of:

- a cycle among its items that `cycle-exceptions.toml` does not break;
- an edge in `cycle-exceptions.toml` whose unit is one of its items and which it does not state;
- a worker key, area heading and slug, that names two sections across the published lists, or a
  section that two lists give different keys;
- a section whose state two lists record differently;
- an excluded layer named where the reader does not read it.

A goal whose root no longer resolves fails the check, and its items file loses the marker it had.
Because the files on `main` are regenerated even when the check reports a problem, a list never
carries the marker while one of these holds. Set `assignable` only on a goal whose check passes; the
list is then something anyone running workers can point them at.

A worker looks for the marker anywhere in the file, so the marker line is the only one a list has: a
comment of that form in the goal's `description` or in a clause of an item is written without its
`<!--` and `-->`, and a list that loses its marker keeps none in its text.
