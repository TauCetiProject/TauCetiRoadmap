<!--tauceti-status:v1 {"roadmap":"HigherRecursionTheory","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2 tree codes (IsTreeCode, treeOf, Π⁰₂ bound, computable subtree/product/sum codes); the rank n + 1 check for the length-n tree","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"ac29d598cf4f81a7fd69f66f1a76e270657b1455eace7b7b120e034fd2ca49eb","roadmap":"HigherRecursionTheory","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: HigherRecursionTheory

This file documents the status of the HigherRecursionTheory roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only just started. The rank convention of Layer 0 (§0.3) is proved, but tree codes (§0.2) are not yet defined. Nothing from Layers 1–9 is in the tree: no lightface pointclasses, no Kleene's `O` and no hyperarithmetic hierarchy.

### Named results

- **Well-foundedness from rank** — a nonempty tree is well-founded exactly when its rank is positive, because ill-founded trees have rank `0` ([`Descriptive.Tree.isWellFounded_iff_rank_pos`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Tree.html#Descriptive.Tree.isWellFounded_iff_rank_pos)).
- **Subtree recursion over the children present** — on a nonempty well-founded tree, the rank is the successor of the supremum of the ranks of the subtrees below the one-term sequences in the tree ([`Descriptive.Tree.IsWellFounded.rank_eq_succ_biSup`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Tree.html#Descriptive.Tree.IsWellFounded.rank_eq_succ_biSup)).
- **The successor and limit clauses** — a tree is well-founded with rank at most `succ β` exactly when every child present is well-founded with rank at most `β`. For the supremum of a strictly increasing family with no last index, the bound `succ (⨆ m, α m)` holds exactly when each child has rank at most `succ (α m)` for some `m` ([`Descriptive.Tree.isWellFounded_and_rank_le_succ_iff`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Tree.html#Descriptive.Tree.isWellFounded_and_rank_le_succ_iff), [`Descriptive.Tree.isWellFounded_and_rank_le_succ_iSup_iff`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Tree.html#Descriptive.Tree.isWellFounded_and_rank_le_succ_iSup_iff)). These are the clauses the bounded tree decision of §3.4 is built from.
- **Ranks are never limits** — a tree's rank is `0` or a successor ([`Descriptive.Tree.not_isSuccLimit_rank`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Tree.html#Descriptive.Tree.not_isSuccLimit_rank)).

### Notable definitions and infrastructure

- **The tree rank** [`Descriptive.Tree.rank`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Tree.html#Descriptive.Tree.rank) comes from Tau Ceti's supplier library, along with the boldface boundedness theorem below `ω₁`. This roadmap's lightface boundedness (Layer 4) will strengthen that theorem.
- **The Kleene–Brouwer order** [`Descriptive.KBLT`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/Tree.html#Descriptive.KBLT) is also supplied, and is well-founded on a tree's nodes exactly when the tree has no infinite branch. This is the input to the reduction of `WF` to `Owo` in §1.4.
- **Worked examples for Layer 0**: [the tree of strictly decreasing sequences below `a` has rank `a + 1`](https://taucetiproject.org/docs/TauCeti/Examples/SetTheory/Descriptive/WellFoundedTree.html#TauCeti.WellFoundedTreeExamples.rank_decBelow), which is the layer's stated example. [The tree of sequences of length at most `n`](https://taucetiproject.org/docs/TauCeti/Examples/SetTheory/Descriptive/Tree.html#TauCeti.TreeRankExamples.lengthTree) is defined and shown to be well-founded. No documented statement of its rank `n + 1`, which is one of the layer's checks, was found.

### Roadmap coverage

Layer 0 is partial. §0.3 is done, and its example is in place. For §0.1, the identification of a set oracle with its indicator function is available as [`Set.oracle_eq_indicator`](https://taucetiproject.org/docs/TauCeti/Computability/TuringDegree.html#Set.oracle_eq_indicator). §0.2 has nothing yet: searching the tree found no `IsTreeCode`, no `treeOf`, and no computable codes for subtrees, products or sums. Layers 1–9 are untouched. Searches for `Σ¹₁`/`Π¹₁` predicates, halting trees, Kleene's `O`, notations, `ω₁ᶜᵏ`, hyperarithmetic sets, Harrison orders, the Gandy–Harrington topology and computable infinitary formulas found no declarations for this roadmap. The only matches were the supplier material the README lists.

## The frontier

- **Tree codes (§0.2)** — define `IsTreeCode` and `treeOf`, prove that `IsTreeCode` is `Π⁰₂`, and compute codes of subtrees, products, synchronous products and countable sums. This is the last piece of Layer 0, and every later layer takes trees through their codes.
- **The rank checks of Layer 0** — state that the tree of sequences of length at most `n` has rank `n + 1`. The tree and its well-foundedness are already in place.
- **Arithmetical pointsets and `Σ¹₁` (§§1.1–1.2)** — define `Σ⁰ₙ` pointsets over Baire space by oracle programs and `IsSigma11` in Kleene normal form. These can build on the supplied bounded-evaluation and arithmetical-hierarchy API. The Cantor-space collapse to `Π⁰₁` is the test that the definition is correct.
- **Halting trees and Kleene normal form (§1.3)** — these need §0.2's tree codes and §1.2's definitions. Together with §1.4 they give the first headline result, that `WF` and `Owo` are `Π¹₁`-complete.
- **Kleene's `O` (Layer 2)** — the notation system and `ω₁ᶜᵏ` can be started in parallel with Layer 1. The suggested signatures in the roadmap fix the positive coding convention.
