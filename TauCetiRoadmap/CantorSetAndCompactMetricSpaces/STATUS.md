<!--tauceti-status:v1 {"roadmap":"CantorSetAndCompactMetricSpaces","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 closed embeddings of zero-dimensional Polish spaces in Baire space; 1.3 Polish spaces as bijective images of closed subsets of Baire space","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.1 Alexandrov–Urysohn, 3.2 the irrationals, 3.3 sequences with infinitely many ones","state":"untouched"},{"id":"Layer 4","state":"done"}],"readme_sha":"fd7df499de1f31f1d6492d1491cf9b3508624fd600884cf1e57ac4d7cc3fbdff","roadmap":"CantorSetAndCompactMetricSpaces","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: CantorSetAndCompactMetricSpaces

This file documents the status of the CantorSetAndCompactMetricSpaces roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the roadmap's four headline characterisations are proved: Brouwer's (for Cantor space, in both its abstract and its real-line forms), Sierpiński's (for `ℚ`) and the embedding criterion for Cantor space. Layers 2 and 4 are done. Layer 1 is partial because the two Baire-space theorems are missing. Layer 3 (Alexandrov–Urysohn and the irrationals) has not begun.

### Named results

- **Brouwer's characterisation of Cantor space**: a topological space is homeomorphic to `ℕ → Bool` if and only if it is nonempty, compact, metrizable, totally disconnected and has no isolated points ([`nonempty_homeomorph_cantor_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/CantorSpace/Characterization.html#TauCeti.nonempty_homeomorph_cantor_iff)).
- **Cantor sets in the real line**: a set of reals is homeomorphic to Cantor space if and only if it is nonempty, compact and perfect with empty interior ([`nonempty_homeomorph_cantor_iff_of_real`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/CantorSpace/Characterization.html#TauCeti.nonempty_homeomorph_cantor_iff_of_real)). It also holds in any second countable, densely ordered, conditionally complete linear order ([`nonempty_homeomorph_cantor_iff_of_orderTopology`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/CantorSpace/Characterization.html#TauCeti.nonempty_homeomorph_cantor_iff_of_orderTopology)).
- **Sierpiński's theorem**: a topological space is homeomorphic to `ℚ` if and only if it is nonempty, countable, metrizable and has no isolated points ([`nonempty_homeomorph_rat_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/Rat/Characterization.html#TauCeti.nonempty_homeomorph_rat_iff)).
- **Universality of Cantor space**: a space embeds in `ℕ → Bool` if and only if it is T0, second countable and zero-dimensional ([`exists_isEmbedding_nat_bool_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Embedding/Cantor.html#TauCeti.exists_isEmbedding_nat_bool_iff)).

### Notable definitions and infrastructure

- **Lexicographic order on Cantor space as a topology**: if an inducing map into Cantor space has dense range and every image point takes each value infinitely often, then the order pulled back from the lexicographic order induces the original topology ([`orderTopology_of_isInducing_nat_bool`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/Rat/Characterization.html#TauCeti.orderTopology_of_isInducing_nat_bool)). Sierpiński's theorem uses this in place of the README's binary expansion into `(0, 1)`, and it applies to any space presented as a lexicographically ordered subspace of Cantor space.
- **Total disconnectedness in ordered spaces**: in a nontrivial, densely ordered, conditionally complete linear order, a set is totally disconnected exactly when it has empty interior ([`isTotallyDisconnected_iff_interior_eq_empty`](https://taucetiproject.org/docs/TauCeti/Topology/Order/IntermediateValue.html#TauCeti.isTotallyDisconnected_iff_interior_eq_empty)).

### Roadmap coverage

Layers 2 and 4 are done: milestones 2.1, 2.2 and 4.1 are all in the library. Layer 1 is partial. Milestone 1.1 (embeddings in Cantor space) is done. A search of the library found nothing for 1.2 (zero-dimensional Polish spaces as the spaces with a closed embedding into Baire space) or 1.3 (every Polish space as a continuous bijective image of a closed subset of Baire space). Layer 3 is untouched: the library has nothing for the Alexandrov–Urysohn theorem (3.1), the irrationals (3.2) or the sequences with infinitely many ones (3.3).

## The frontier

- **Sequences with infinitely many ones (3.3)**: the run-length homeomorphism from Baire space onto the sequences in `ℕ → Bool` with infinitely many `true` values. It is self-contained and needs only the cylinder basis.
- **Closed embeddings into Baire space (1.2)**: build a disjoint clopen scheme with vanishing diameters on a zero-dimensional Polish space, refining each clopen set into countably many small ones. The splitting step is close to the one the infinitely branching Alexandrov–Urysohn construction needs, so the two could share it.
- **The Alexandrov–Urysohn theorem (3.1, then 3.2)**: a nonempty zero-dimensional Polish space in which every compact set has empty interior is homeomorphic to Baire space. The irrationals (3.2) then follow quickly from the theorem and Mathlib's facts that the irrationals form a dense Gδ set.
- **Polish spaces as bijective images (1.3)**: the same scheme technique with Fσ pieces in place of clopen ones gives a continuous bijection from a closed subset of Baire space. This is the last milestone of Layer 1.
