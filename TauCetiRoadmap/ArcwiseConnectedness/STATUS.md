<!--tauceti-status:v1 {"roadmap":"ArcwiseConnectedness","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"2bbc097a40d8a37dfad3e4080bf4eb219ff99965c4113a4df6f24a4321a14a83","roadmap":"ArcwiseConnectedness","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: ArcwiseConnectedness

This file documents the status of the ArcwiseConnectedness roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is done. Every path between distinct points of a Hausdorff space contains an arc, path-connected Hausdorff spaces are arcwise connected, and each layer below these results has its milestones in the tree: Cantor's characterisation of the interval, the collapsing maps, maximal loop cancellation and the calculus of arcs.

### Named results

- **A path contains an arc** — in a Hausdorff space the range of a path between distinct points contains the range of an injective path between them ([`Path.exists_injective_path_range_subset`](https://taucetiproject.org/docs/TauCeti/Topology/Path/LoopCancellation.html#Path.exists_injective_path_range_subset)). The same holds in spaces where every path has closed range, and for any path that permits loop deletion ([`Path.exists_injective_path_range_subset_of_loopDeletion`](https://taucetiproject.org/docs/TauCeti/Topology/Path/LoopCancellation.html#Path.exists_injective_path_range_subset_of_loopDeletion)).
- **Arcwise connectedness** — a path-connected Hausdorff space is arcwise connected ([`PathConnectedSpace.exists_injective_path`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/Arcwise.html#PathConnectedSpace.exists_injective_path)). The relative and local forms hold too, and a connected open subset of a locally path-connected Hausdorff space is arcwise connected ([`IsOpen.exists_injective_path_of_isConnected`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/Arcwise.html#IsOpen.exists_injective_path_of_isConnected)).
- **Maximal loop cancellation** — a map of the interval that permits loop deletion has a closed set of parameters on which it takes equal values exactly at the ends of gaps ([`TauCeti.exists_isClosed_forall_eq_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Order/LoopCancellation.html#TauCeti.exists_isClosed_forall_eq_iff)). It follows Brazas, and it is the step that removes every self-intersection at once.
- **Cantor's characterisation of the interval** — a nontrivial linear order with all suprema and a countable order-dense subset is order-isomorphic to `[0, 1]` ([`TauCeti.nonempty_orderIso_Icc_of_isLUB`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/Real/Characterization.html#TauCeti.nonempty_orderIso_Icc_of_isLUB)). Its forms for the line and for spaces are also proved, including the statement that a compact, connected, separable ordered space is homeomorphic to `[0, 1]` ([`TauCeti.nonempty_homeomorph_unitInterval_of_compactSpace`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/Real/Characterization.html#TauCeti.nonempty_homeomorph_unitInterval_of_compactSpace)).
- **Collapsing intervals** — for disjoint closed subintervals of `[0, 1]`, none of them the whole interval, there is a continuous nondecreasing surjection that is constant on each interval and identifies no other points ([`TauCeti.exists_collapsing`](https://taucetiproject.org/docs/TauCeti/Topology/UnitInterval/Collapse.html#TauCeti.exists_collapsing)). Such a map is unique up to an increasing homeomorphism.

### Notable definitions and infrastructure

- **Arcs are the copies of the interval** — in a Hausdorff space a subset is the range of an injective path exactly when it is homeomorphic to `unitInterval` ([`Path.exists_injective_path_range_eq_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Path/Arc.html#Path.exists_injective_path_range_eq_iff)). Statements phrased with injective paths and statements phrased with copies of the interval can therefore be exchanged.
- **Subarcs and chains of arcs** — a subpath of an arc between distinct parameters is an arc ([`Path.injective_subpath`](https://taucetiproject.org/docs/TauCeti/Topology/Path/Basic.html#Path.injective_subpath)), and a chain of arcs whose consecutive members meet only at their shared ends concatenates to an arc ([`Path.exists_injective_path_of_chain`](https://taucetiproject.org/docs/TauCeti/Topology/Path/Basic.html#Path.exists_injective_path_of_chain)). These are the tools for building arcs piece by piece downstream.
- **Extension from dense subsets** — an order isomorphism between order-dense subsets of two complete linear orders extends uniquely ([`TauCeti.existsUnique_orderIso_extending`](https://taucetiproject.org/docs/TauCeti/Order/Completion.html#TauCeti.existsUnique_orderIso_extending)). Combined with the back-and-forth theorem, this is what turns countable density into Cantor's characterisation.

### Roadmap coverage

All four layers are done. Layer 1 has completion by cuts and every form of Cantor's characterisation: the order forms for `[0, 1]` and for `ℝ`, the topological forms, and the variants assuming separability. Layer 2 has the collapsing maps with the consequences the README asks to record: the fibres, countability of the family, and uniqueness up to homeomorphism. Layer 3 has loop deletion for Hausdorff spaces and for spaces with closed path images, maximal loop cancellation with the disjointness of its gap intervals, and all three forms of the arc inside a path. It also shows that injective paths are closed embeddings when path images are closed. Layer 4 has subarcs, chains, first hitting, the comparison with copies of `unitInterval`, and all five arcwise connectedness statements.

## The frontier

- **No roadmap target remains open.** Each milestone of the README has a realising declaration in the tree.
- **Endpoint-matching form of the embedding bullet (4.1)** — the tree shows that an injective path is a closed embedding when path images are closed, which covers Hausdorff spaces, and that its range is homeomorphic to `unitInterval`. The index does not show whether there is a homeomorphism stated to carry `x` to `0` and `y` to `1`. That is a small corollary if it is wanted.
- **Downstream use** — the README names the Poincaré–Bendixson roadmap and Tau Ceti's Jordan-curve material as consumers of these arcs. That work belongs to those roadmaps.
