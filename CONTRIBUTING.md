# Contributing

This repository holds the human-curated roadmaps for
[Tau Ceti](https://github.com/TauCetiProject/TauCeti). A roadmap is the definitive
specification of an area: it says what we want built, in enough detail that an AI contributor
and its reviewers can act on it without guessing. Writing and reviewing roadmaps is where human
judgement is worth the most, so that is what this repository asks of you.

There are three ways to contribute, in rough order of how much they ask of you:

- **Register an intention** to work on part of an existing roadmap; registering claims it. See
  [Coordinating work](README.md#coordinating-work-intentions-and-claims).
- **Report a problem** with a roadmap's content, using the **Roadmap issue** template, or with
  how this repository operates, using the **Meta** template.
- **Open a pull request** adding a new roadmap or revising an existing one. The rest of this
  document is mostly about that.

Reviewing someone else's roadmap PR is welcome at any time and does not require permissions.
Substantive review, especially from a subject-area expert, is the thing we are shortest of.

## Getting started

Read these before you start, in this order:

1. **[Writing a roadmap](README.md#writing-a-roadmap)** in the README. This is the standing
   checklist, and it is what reviewers will hold your
   PR against. Build the library rather than racing to a headline theorem; ground every
   milestone in material that exists or is itself a target; use Mathlib's vocabulary; pin
   conventions; nothing is "optional".
2. **The [Getting started: roadmaps][zulip-topic] topic on the Lean Zulip.** This is the
   running discussion of what roadmaps are for and what makes a good one, including the
   questions that produced most of the README checklist. It is also the right place to ask
   about a roadmap you are planning, and to ask for review once you have opened a PR.
3. **Two or three merged roadmaps** from the [list in the README](README.md#roadmaps), in an
   area close to yours. The review discussion on their pull requests is often more instructive
   than the merged result.

[zulip-topic]: https://leanprover.zulipchat.com/#narrow/channel/610393-Tau-Ceti/topic/Getting.20started.3A.20roadmaps/with/614905192

Additional guidance for authors:

- **Roadmaps are not scoped to Mathlib.** Anything that would be good to have in a central,
  coordinated library is in scope. But a roadmap must make contact with material that already
  exists in Mathlib or Tau Ceti. A roadmap whose lowest rung is still far above what has been
  formalized just makes agents thrash and produce bad code.
- **A roadmap for work you have already formalized is welcome**, and is a good way to bring
  existing material up to Tau Ceti quality. Write it so someone could implement it fresh, and
  treat your existing repository as a cited source rather than as the specification. The point
  of the review process is to improve the material, not to ratify it.
- **Do not tail off into an under-specified ambitious extension.** If the last section of your
  roadmap gestures at something much larger, label it explicitly as a roadmap-for-a-roadmap and
  tell contributors not to follow it, so that it reads as motivation for a future roadmap
  rather than as work to attempt now.
- **Attribute AI assistance.** Most roadmaps here are written with AI help and that is fine,
  but unlike the code repository this one is human-curated, so say which models you used, in
  the PR description. The same goes for review comments written with AI assistance: mark them,
  conventionally with a :robot: prefix. Nobody should post a roadmap or a review comment they
  have not read carefully themselves.
- **Help find a subject-area expert.** Reviewers are frequently working outside their
  mathematical expertise. If you can name or recruit someone who knows your area, whether or
  not they know Lean, say so on the PR or in the Zulip topic. That is often the difference
  between a roadmap merging and sitting.

## The roadmap writing process

Writing a roadmap can combine human guidance, AI writing, and human and AI review. It involves
several connected activities, and contributors may return to earlier decisions as the interfaces
and review reveal more.

1. **Gather or develop source material, when useful.** This varies by the situation and can
   involve a complicated mix of human guidance with AI writing and review. An existing guide or
   formalization can supply source material. Alternatively, you can develop a guide or
   formalization in a separate guide repo, targeted for partial migration into Tau Ceti; this
   is not needed for every roadmap. Follow the README's
   [porting guidance](README.md#porting-existing-work).
2. **Select what to include in Tau Ceti.** This heavily relies on human judgement, but that
   judgement may be expressed through prompting rather than in any single part of the written
   PR. The resulting scope and boundaries should be clear in the roadmap itself.
3. **Design the various layers and how they connect to Tau Ceti and Mathlib.** This can be
   seeded by human suggestions, benefits from an AI survey of what Tau Ceti and Mathlib
   currently contain, and benefits from human checking afterwards.
4. **Prototype the interfaces in Lean.** These usually go in `Suggested.lean`, though a roadmap
   can instead embed Lean prototypes in its markdown. They can be human- or AI-written,
   depending on preference, with human review of the intended statements and design, supported
   by detailed AI checks. The roadmap's `README.md` stays definitive; suggested Lean interfaces
   help check and communicate the design.
5. **Revise through repeated detailed review.** Careful AI review can help find mathematical
   errors, missing prerequisites, unjustified connections, and incorrect hypotheses, as well as
   checking signatures, references, and consistency across the prose and Lean. Findings can
   reveal a need to revisit the scope or layers.

## Reviewing a roadmap

Human review is often closest to a journal's "quick opinion": is the mathematics worth
developing, is the scope appropriate, and is the overall approach sound? AI review can do much
of the detailed work of looking for gaps, errors, and inconsistencies in the proposed interfaces
and dependencies.

There are several important aspects of reviewing a roadmap PR. A review may address one or
several of them, and different reviewers can contribute different expertise.
A human reviewer can give a useful assessment of the scope and overall approach without
independently repeating every detailed check; the review should make clear which aspects they
assessed. Because an approval from a roadmap reviewer merges the PR once the build is green,
submit a scope-only assessment as a comment. Approve once the detailed aspects have been
adequately covered, either by your own review or by reviews you have checked.

| Aspect | Review question | What to emphasize |
| --- | --- | --- |
| **1. What is included** | Is this the mathematics we want in Tau Ceti? | A human subject-matter expert is key here: scope, significance, intended generality, and the needs of consumers. |
| **2. How it is done** | Do the layers and interfaces express the intended mathematics and connect to the existing libraries? | Human mathematical and Lean/Mathlib expertise helps assess the overall architecture and important design choices. AI review checks the proposed dependencies, assumptions, definitions, and interfaces in detail. |
| **3. Tau Ceti format** | Does the roadmap meet the project's conventions? | The scaffold reaches the ground, nothing is optional, and nothing is slated for upstreaming to Mathlib. A careful AI can help check these against the [README's standing guidance](README.md#writing-a-roadmap). |
| **4. Repeated detailed review** | Are there mathematical errors or gaps, and are the prose, signatures, references, and examples consistent? | Careful AI review can help find errors and gaps that earlier passes missed, as well as inconsistencies in the details. Check the evidence for each finding; repeated passes do not by themselves establish that the mathematics or design is sound. |

When reporting a review, say what you checked and what remains outside its scope. For example,
checking that `Suggested.lean` compiles is useful evidence about the interfaces, but does not
establish that its admitted targets are true or that the roadmap covers the intended subject.
Distinguish an author's self-review from a review by another contributor, and identify AI
assistance as described above. See [Opening a pull request](#opening-a-pull-request) for the
approval requirements.

For example, a review note might say: ":robot: AI-assisted review using [model]: I checked the layer
dependencies and the proposed interfaces against the pinned Mathlib sources. I have not reviewed
the choice of mathematical scope." An author might say: "I selected the scope and reviewed the
resulting roadmap; [model] helped survey the libraries, draft `Suggested.lean`, and check details."
Use descriptions that reflect the work actually done.

The automated rubrics in [TauCetiReview](https://github.com/TauCetiProject/TauCetiReview) assess
implementation PRs against existing roadmaps. They offer useful review questions, but roadmap
changes follow this repository's human-review process.

## Opening a pull request

Open the PR against `main`. Anyone can open one; no permissions are needed.

It merges automatically once a member of the `@TauCetiProject/roadmap-reviewers` team approves
it and the `build` check passes. Roadmap content is owned by that team; infrastructure files
(the workflows, the Lake config, the toolchain pin) stay with `@TauCetiProject/humans`, so a PR
touching those needs their approval too.

Apply the **`awaiting-review`** label when you open it. You can do this without triage
access by posting `awaiting-review` on its own line in a new PR comment; see
[Changing labels by comment](#changing-labels-by-comment).

**A pull request may change more than one roadmap.** Roadmaps cite one another and are reviewed
against one another, so a change to one often needs changes to others: a statement that another
roadmap should state and does not, citations that follow a renumbering, a boundary that moves
between two roadmaps. Make those changes in the same pull request, and say in its description
which roadmaps it touches and why. Put unrelated changes in separate PRs. In particular, when
your roadmap needs a statement that belongs in another roadmap, add it to that roadmap, where it
belongs in its layers, and cite it from yours like any other section. Do not leave it as a
request for someone else to fill (a `gap:` marker, or a line saying what the other roadmap "must
provide"): nothing guarantees that anyone will.

**Leave the generated lists of roadmaps alone.** Four files
list the roadmaps, and all four are derived from the set of directories that contain a
`README.md`: the "Roadmaps" list in `README.md`, the `area` dropdown in each of the two issue
templates, and the root `TauCetiRoadmap.lean`. The first three are regenerated and committed by
the sync bot within about two hours of your PR merging, and `TauCetiRoadmap.lean` carries no
import list at all because `lakefile.toml` globs every module under `TauCetiRoadmap/`. Adding your
roadmap to any of them by hand does nothing except conflict with every other open roadmap PR,
so leave them alone; if you want to check what the generated list will look like, run
`python3 .github/scripts/check_roadmap_areas.py --fix` locally and then discard the result.

**Section tags move with their sections.** A heading or bold label may end in an anchor such as
`<a id="7k2qxb"></a>`: the permanent tag of that section, which stays with it whatever its number or
title. Do not delete or alter a tag. When a section moves, into another README too, its anchor moves
with it; renumbering or retitling a section leaves its anchor as it is. When you delete a section's
content, add its tag to `.github/scripts/retired_section_tags.txt`. To tag the new sections of your
roadmap, run `python3 .github/scripts/section_tags.py assign TauCetiRoadmap/YourRoadmap`, naming
only your own roadmap's folder. `section_tags.py check` runs in CI;
[`.github/scripts/README.md`](.github/scripts/README.md#section_tagspy) gives the rules for
splitting and merging sections and what the check fails on.

**A new roadmap's directory holds a `metadata.toml` naming its arXiv topic**, and `core = true`
if it is in a core area, as described under [Filing a roadmap](README.md#filing-a-roadmap). The
`build` check fails without one; run `python3 .github/scripts/check_roadmap_topics.py` to see the
error, and the list of classes, before you push.

**A change to an existing section's fingerprint is classified in the same pull request** (a numbered
item or labelled paragraph inside a section has a fingerprint of its own, and is classified beside it), as
`editorial` or `strengthened`, as described under [Changing a section](README.md#changing-a-section).
Run `python3 .github/scripts/check_fingerprint_changes.py --base main` for the entries to add, save
them in a new file `goals/fingerprint-changes/NAME.toml` (the check suggests a name), and choose each
entry's kind; the goals workflow fails while one is missing or unchosen. Reviewers check that each `editorial` entry really leaves
what must be proved unchanged.

## The review workflow: labels

Two labels track whose turn it is. Keeping them accurate is the single most useful thing you
can do for the people reviewing, because it is how they find work.

| Label | Meaning |
| --- | --- |
| `awaiting-review` | The ball is with a reviewer. Nothing is expected of the author right now. |
| `awaiting-author` | A review has landed. The ball is with the author. |

These labels change through direct label edits or explicit comment commands, not through
pushes or review submission. The convention is:

- **The author** applies `awaiting-review` when opening the PR, and again each time they have
  finished responding to a round of review.
- **A reviewer** replaces `awaiting-review` with `awaiting-author` when they leave a review that
  asks for changes.
- **The author** replaces `awaiting-author` with `awaiting-review` once they believe they have
  dealt with the comments. Do this when you are done with the round, not after each individual
  fix.

Pushing a commit does not move the label, and reviewers should not have to infer from the
commit log that you are ready. If you have pushed a partial response and are still working,
leave `awaiting-author` in place.

## Changing labels by comment

Anyone who can comment can add or remove the labels below, without triage access.
Post a new issue or pull request conversation comment with the exact label on its own
line to add it, or prefix it with `-` to remove it. For example:

```text
-awaiting-author
awaiting-review
```

Names are case-sensitive; surrounding whitespace is ignored. You can put several commands
on separate lines, and the last command for each label wins. Other text is ignored.
Editing or deleting a comment does not undo a command; post a new comment instead.
Review bodies and inline review comments are not processed.

The allowed labels are `awaiting-author`, `awaiting-review`, `awaiting-dependencies`,
`roadmap-feedback`, `meta`, `documentation`, `enhancement`, `help wanted`, and
`dont-repair-in-queue`. The last label records the
same repair preference used by TauCeti's implementation merge queue; it does not change
Roadmap's human approval or GitHub merge-queue requirements.

To hand a PR back to reviewers, post both `-awaiting-author` and `awaiting-review` on
separate lines; the workflow changes only the labels you name. `administrative-hold`,
`ai-found-no-errors`, CI labels, and generated roadmap-area labels remain outside this allowlist.

## Resolving review conversations

When you respond to a round of review:

- **Reply to every review thread**, even the ones you agree with. A thread with no reply reads
  as one you have not seen. "Done in abc1234" is a complete reply.
- **Resolve the threads you are confident you have dealt with correctly.** As the PR author you
  can resolve conversations on your own PR without any special permissions.
- **Leave a thread open** if you disagree, if you are unsure the change is what was asked for,
  or if you want the reviewer to look again. Say which of those it is.

The reviewer's next pass then reduces to the open threads, which is much faster than rereading
everything. If a thread was resolved but the underlying problem survives, a reviewer will
reopen it; that is not a reprimand, just the mechanism working.

## Permissions

Rights accrue as you contribute, and the reviewer pool grows out of people who have
demonstrably moved a roadmap forward.

- **Opening your first pull request** gets you invited to `@TauCetiProject/roadmap-triage`,
  which carries triage on this repository: enough to label, assign, and manage issues and pull
  requests. GitHub cannot add you to an organization without your say-so, so watch for the
  invitation and accept it. Triage starts when you accept, not when the PR opens.
- **Two merged roadmap PRs** adds you to `@TauCetiProject/roadmap-reviewers`, and you can start
  approving others' roadmap work.

## Building

The Lean files in this repository are checked by the `build` check. To build them locally, follow
[Building](README.md#building) in the README: it fetches Tau Ceti's compiled modules from its
public cache, without which `lake build` compiles them from source.
