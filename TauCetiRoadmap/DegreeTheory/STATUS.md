<!--tauceti-status:v1 {"roadmap":"DegreeTheory","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"§1.2 cone avoidance, §1.3 universal order and embedding, existence of exact pairs (§1.4), §1.5 Friedberg and Shoenfield jump inversion","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"§3.2 Miller's outcome tree, §3.3 two-sided preservation, §3.5 iterated trees of strategies, §3.6 normalized uses","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"12715bdbc9fb5c178f45e8bc80cfc3a7d7e210fea2ef31e9e642ad9cf60713fe","roadmap":"DegreeTheory","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: DegreeTheory

This file documents the status of the DegreeTheory roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the degree structures, is done. Layer 1 has its 1-generic sets (§1.1) but none of cone avoidance, embeddings, exact-pair existence or jump inversion. Layer 3 has the true path (§3.1) and true stages (§3.4) but none of its other four sections. Layers 2 and 4, perfect trees and the c.e. degrees, have not begun.

### Named results

- **A low 1-generic set** — there is a 1-generic set computable from `∅′` ([`Set.exists_isOneGeneric_turingReducible_jump_empty`](https://taucetiproject.org/docs/TauCeti/Computability/OneGeneric/Existence.html#Set.exists_isOneGeneric_turingReducible_jump_empty)). Because the [jump of a 1-generic `G` is `G ⊕ ∅′`](https://taucetiproject.org/docs/TauCeti/Computability/OneGeneric/Jump.html#Set.IsOneGeneric.jump_turingEquivalent), it is low ([`Set.exists_isOneGeneric_low`](https://taucetiproject.org/docs/TauCeti/Computability/OneGeneric/Jump.html#Set.exists_isOneGeneric_low)).
- **Very independence of the columns of a 1-generic** — no column is computable from the join of all the others ([`Set.IsOneGeneric.isVeryIndependent_preimage_pair`](https://taucetiproject.org/docs/TauCeti/Computability/OneGeneric/Independence.html#Set.IsOneGeneric.isVeryIndependent_preimage_pair)). This is the input to the embedding of countable partial orders below `0′`.
- **The true path is the leftmost path visited infinitely often** — for stage guesses with liminf outcomes ([`TauCeti.TruePath.eq_node_or_leftOf_node`](https://taucetiproject.org/docs/TauCeti/Computability/Priority/TruePath.html#TauCeti.TruePath.eq_node_or_leftOf_node)). Its nodes are [initialized only finitely often](https://taucetiproject.org/docs/TauCeti/Computability/Priority/TruePath.html#TauCeti.TruePath.finite_initializedAt_node).
- **The simultaneous window** — at a true stage of an enumeration, every current commitment that obeys the hat convention is permanent ([`TauCeti.TrueStages.IsTrueStage.permanent_of_mem_current`](https://taucetiproject.org/docs/TauCeti/Computability/Priority/Permanence.html#TauCeti.TrueStages.IsTrueStage.permanent_of_mem_current)). With the [column lemma](https://taucetiproject.org/docs/TauCeti/Computability/Priority/Permanence.html#TauCeti.TrueStages.mem_stageLimit_of_le), it is the infrastructure the Sacks jump theorem needs.
- **The c.e. degrees are not linearly ordered** — the Friedberg–Muchnik theorem, restated in the set degrees ([`TauCeti.SetDegree.exists_isCE_incompRel`](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.SetDegree.exists_isCE_incompRel)).

### Notable definitions and infrastructure

- **The set degrees** [`TauCeti.SetDegree`](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.SetDegree) are the carrier for every theorem here: a join-semilattice with a least element, a jump, `0′` and the c.e. degrees. They are needed because, among degrees of partial functions, [no set degree covers ⊥](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#Set.not_bot_covBy_toAntisymmetrization_oracle).
- **Exact and minimal pairs** [`TauCeti.SetDegree.IsExactPair`](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.SetDegree.IsExactPair) and [`TauCeti.SetDegree.IsMinimalPair`](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.SetDegree.IsMinimalPair) state the targets of §§1.2, 1.4 and 4.4. Spector's corollaries are already reduced to the existence of exact pairs: an exact pair for a sequence with no greatest term [has no greatest lower bound](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.SetDegree.IsExactPair.not_isGLB), and the sequence [has no least upper bound](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.SetDegree.IsExactPair.not_isLUB). Minimality is phrased as being an atom of the order, with a [set-level characterization](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.SetDegree.isAtom_of_iff), and no separate `IsMinimal` predicate.
- **The finite-extension construction** [`Set.exists_isOneGeneric_turingReducible_of_prefix`](https://taucetiproject.org/docs/TauCeti/Computability/OneGeneric/Existence.html#Set.exists_isOneGeneric_turingReducible_of_prefix) works relative to any oracle that computes `∅′`. Cone avoidance and jump inversion are meant to reuse it.

### Roadmap coverage

Layer 0 is done: §§0.1–0.4 with their Checks, minimality being expressed through atoms. Layer 1 is partial. §1.1 is done: existence below `0′` and relative to any oracle above it, noncomputability, immunity (hence not c.e.), lowness and very independence. Whether its even-numbers Check landed is unclear from the index. A search finds nothing for §1.2 (cone avoidance in `D`, low minimal pair), §1.3 (the universal computable order and the embedding into `D(≤0′)`), the existence half of §1.4, or §1.5 (Friedberg and Shoenfield inversion). Layer 3 is partial. §3.1 and §3.4 are done, with their Checks. Nothing is found for §3.2 (Miller's outcomes and guesses), §3.3 (two-sided preservation), §3.5 (Lempp–Lerman iterated trees) or §3.6 (normalized uses). Layers 2 and 4 are untouched: there are no function trees, splitting trees, minimal degrees, jump theorem, density or Lachlan–Yates minimal pair.

## The frontier

- **Spector's exact pair theorem (§1.4).** Construct `b, c` with `IsExactPair a b c` for every ascending sequence, then extend it to countable ideals. The corollaries that `D` is not a lattice then follow at once from the existing lemmas.
- **The Sacks jump theorem (§4.1).** True stages, permanence, the column lemma and the unbounded-agreement lemma are all in place. What remains is the construction itself and its verification (A)–(D).
- **Miller's outcome tree (§3.2) and two-sided preservation (§3.3).** These need only §3.1 and Mathlib. Together they are the base for the Lachlan–Yates minimal pair.
- **Cone avoidance and embeddings (§§1.2–1.3).** Very independence has landed, so the embedding of countable partial orders needs the universal computable partial order. Cone avoidance needs an `A′`-computable finite-extension construction.
- **Function trees and splitting (§2.1).** The Computation Lemma and the density of splitting and non-splitting trees come first. Spector's and Sacks's minimal degrees follow.
