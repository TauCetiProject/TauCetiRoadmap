<!--tauceti-status:v1 {"roadmap":"ArcwiseConnectedness","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: Cantor's order and topological characterisations of [0, 1] and of the real line","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"subarcs, chains of arcs, arcs as copies of unitInterval, and all of 4.2 (arcwise connectedness)","state":"partial"}],"readme_sha":"2bbc097a40d8a37dfad3e4080bf4eb219ff99965c4113a4df6f24a4321a14a83","roadmap":"ArcwiseConnectedness","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ArcwiseConnectedness

This file documents the status of the ArcwiseConnectedness roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The completion-by-cuts step of Layer 1 is done, and so is the first-hitting part of the arc calculus in Layer 4. Cantor's characterisation of the interval, the collapsing maps of Layer 2, the loop-cutting of Layer 3 and the arcwise connectedness theorems have not begun. So neither headline theorem, that a path contains an arc and that a path-connected Hausdorff space is arcwise connected, is proved yet.

### Named results

- **Completion by cuts** — a complete linear order is the Dedekind completion of each order-dense subset ([`DedekindCut.surjective_factorEmbedding_of_forall_lt`](https://taucetiproject.org/docs/TauCeti/Order/Completion.html#DedekindCut.surjective_factorEmbedding_of_forall_lt)). This holds more generally for join-dense and meet-dense parts of a complete lattice ([`DedekindCut.surjective_factorEmbedding`](https://taucetiproject.org/docs/TauCeti/Order/Completion.html#DedekindCut.surjective_factorEmbedding)).
- **Extension of order isomorphisms from dense subsets** — an order isomorphism between order-dense subsets of two complete linear orders extends uniquely to an order isomorphism of the orders ([`TauCeti.existsUnique_orderIso_extending`](https://taucetiproject.org/docs/TauCeti/Order/Completion.html#TauCeti.existsUnique_orderIso_extending)). It is the step that will turn Mathlib's back-and-forth theorem into Cantor's characterisation of `[0, 1]`.
- **First hitting of a closed set** — an injective path that starts outside a closed set and meets it contains an injective subpath that meets the set only at its end ([`Path.exists_injective_path_range_subset_inter_eq_singleton`](https://taucetiproject.org/docs/TauCeti/Topology/Path/Basic.html#Path.exists_injective_path_range_subset_inter_eq_singleton)). It rests on [`Path.exists_first_mem_of_isClosed`](https://taucetiproject.org/docs/TauCeti/Topology/Path/Basic.html#Path.exists_first_mem_of_isClosed).

### Notable definitions and infrastructure

- **Completeness from suprema** — [`TauCeti.completeLinearOrderOfIsLUB`](https://taucetiproject.org/docs/TauCeti/Order/CompleteLattice/OfIsLUB.html#TauCeti.completeLinearOrderOfIsLUB) makes a linear order in which every set has a least upper bound into a complete linear order with the same order. Layer 1 can therefore state its theorems with the `IsLUB` hypothesis and still use the lattice machinery.
- **Functoriality of Dedekind completion** — [`DedekindCut.map`](https://taucetiproject.org/docs/TauCeti/Order/Completion.html#DedekindCut.map) gives the order isomorphism of completions that an order isomorphism induces, and [`DedekindCut.factorIso`](https://taucetiproject.org/docs/TauCeti/Order/Completion.html#DedekindCut.factorIso) packages the completion as an isomorphism from the cuts.

### Roadmap coverage

Layer 1 is partial. Section 1.1, completion by cuts, is done, with all four of its bullets in the tree. Section 1.2, Cantor's characterisation of `[0, 1]` and of `ℝ` as ordered sets and as ordered spaces, is not there. Layer 2, the collapsing maps, and Layer 3, loop deletion, maximal loop cancellation and the arc inside a path, are untouched. Layer 4 is partial. Its first-hitting bullet exists, and Tau Ceti's earlier calculus of injective paths (reversal, concatenation, last points) and the arc-as-closed-ball homeomorphism [`Path.exists_homeomorph_range_closedBall`](https://taucetiproject.org/docs/TauCeti/Topology/Path/Basic.html#Path.exists_homeomorph_range_closedBall) stand beside it. Still missing from 4.1 are subarcs, chains of arcs, and the equivalence between ranges of injective paths and copies of `unitInterval`. All of 4.2 is missing.

## The frontier

- **Cantor's characterisation (1.2)** — prove that a nontrivial linear order with all suprema and a countable order-dense subset is order-isomorphic to `[0, 1]`, then derive the line and topological forms. The extension theorem above together with Mathlib's back-and-forth theorem supplies the route. Nothing else is missing.
- **Loop deletion and maximal loop cancellation (3.1)** — this needs only Zorn's lemma and compactness and is independent of Layers 1 and 2, so it can start now.
- **Arc calculus (4.1)** — subarcs of injective paths, concatenation of chains, and the comparison between ranges of injective paths and subsets homeomorphic to `unitInterval`. None of these is blocked.
- **Collapsing maps (2.1)** — the continuous nondecreasing surjection of `[0, 1]` that collapses a disjoint family of closed subintervals. This needs the interval form of 1.2.
- **A path contains an arc (3.2) and arcwise connectedness (4.2)** — these need 2.1 and 3.1. Section 4.2 then follows quickly from 3.2.
