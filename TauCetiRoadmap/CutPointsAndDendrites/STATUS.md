<!--tauceti-status:v1 {"roadmap":"CutPointsAndDendrites","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the separation order of §0.2: exists_linearOrder_separates and the comparison with the subspace topology","state":"partial"},{"id":"Layer 1","remaining":"irreducible subcontinua (§1.3), local connectedness from finite frontiers (§1.4), and §1.5","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"e215135069414de12a4bcbb5c2f39262b01cd44f576eb200e9adeacf3334bafa","roadmap":"CutPointsAndDendrites","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: CutPointsAndDendrites

This file documents the status of the CutPointsAndDendrites roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are done: local path connectedness and arcs in locally connected complete metric spaces (Layer 4). Two more have their main results: separation and boundary bumping (Layers 0 and 1). The separation order, irreducible subcontinua and the local connectedness criteria are not there yet. Nothing has been started on cut points, the arc and circle theorems, dendrites or the order of a point.

### Named results

- **Boundary bumping** — in a compact connected Hausdorff space, the closure of each component of a proper subset meets the closure of the complement; the forms for closed sets, frontiers and closures are proved alongside it. [`Ne.closure_connectedComponentIn_inter_closure_compl_nonempty`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/BoundaryBumping.html#Ne.closure_connectedComponentIn_inter_closure_compl_nonempty)
- **Boundary bumping in locally connected spaces** — the same conclusion holds in any connected, locally connected space, with no compactness and no separation axiom. [`Ne.closure_connectedComponentIn_inter_closure_compl_nonempty_of_locallyConnectedSpace`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/BoundaryBumping.html#Ne.closure_connectedComponentIn_inter_closure_compl_nonempty_of_locallyConnectedSpace)
- **Local path connectedness of locally connected complete spaces** — every locally connected, completely pseudometrizable space is locally path-connected. [`TauCeti.locallyPathConnectedSpace_of_isCompletelyPseudoMetrizableSpace`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/CompletelyMetrizable.html#TauCeti.locallyPathConnectedSpace_of_isCompletelyPseudoMetrizableSpace)
- **Arcwise connectedness** — two distinct points of a connected, locally connected, completely metrizable space are the ends of an arc; the same holds in connected open subsets, and a space irreducible between two points is an arc with those ends. [`TauCeti.exists_injective_path_of_isCompletelyMetrizableSpace`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/CompletelyMetrizable.html#TauCeti.exists_injective_path_of_isCompletelyMetrizableSpace)
- **Enlarging subcontinua** — in a compact connected Hausdorff space, a proper subcontinuum inside an open set lies strictly inside another subcontinuum of that open set. [`IsClosed.exists_isClosed_isConnected_ssuperset`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/BoundaryBumping.html#IsClosed.exists_isClosed_isConnected_ssuperset)

### Notable definitions and infrastructure

- **Separation of two points by a set**, [`Set.Separates`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/Separates.html#Set.Separates), is the relation that the separation order, cut points and the dendrite characterisations are all stated in. Its clopen and open-set forms, its symmetry and monotonicity, and its behaviour under preimages and homeomorphisms are proved.
- **Separation versus components**: [`IsClosed.separates_iff_notMem_connectedComponentIn`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/Separates.html#IsClosed.separates_iff_notMem_connectedComponentIn) shows that for closed sets in locally connected spaces, separation is the same as lying in different components of the complement. This is the bridge that the dendrite arguments of §5.3 rely on.

### Roadmap coverage

Layer 4 is done, in slightly more generality than asked for §4.1. Layer 0 is partial. §0.1 is complete, but the separation order of §0.2, the linear order on separating points and its comparison with the subspace topology, is absent. Layer 1 is partial. §§1.1–1.2 are done, while irreducible subcontinua (§1.3), local connectedness from finite frontiers (§1.4) and the subcontinuum produced by a failure of local connectedness (§1.5) are absent. Layers 2, 3, 5 and 6 are untouched. A search of the tree finds no non-cut point theorems, no characterisation of the arc or the circle, no `DendriteSpace` class and no `HasMengerOrderLE`.

## The frontier

- **Existence of non-cut points (§2.1)** — the theorem that a compact connected T₁ space with more than one point has two non-cut points. Its main supplier, UnicoherentSpaces §2.1, is present as [`IsPreconnected.union_of_compl_eq_union`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/Complement.html#IsPreconnected.union_of_compl_eq_union). This result unlocks Layer 3.
- **The separation order (§0.2)** — the linear order on the points that separate `p` from `q`, and the fact that its topology is coarser than the subspace topology in a T₁ space. It needs only §0.1 and the same complement lemma.
- **Irreducible subcontinua and the local connectedness criteria (§§1.3–1.5)** — the Zorn's lemma argument of §1.3 can use [`TauCeti.isPreconnected_iInter_of_directed`](https://taucetiproject.org/docs/TauCeti/Topology/Continuum.html#TauCeti.isPreconnected_iInter_of_directed). §1.5 builds on the boundary bumping now in place and the Vietoris topology on compact sets.
- **The arc and the circle (Layer 3)** — the recognition theorems for the interval and the circle by cut points, and their monotone images. They need §0.2 and §2.1, and the interval characterisation for ordered spaces from ArcwiseConnectedness §1.2.
- **The dendrite class (§§5.1–5.2)** — define `DendriteSpace`, and prove that arcs with the same ends coincide when there is no simple closed curve. The arc results of Layer 4 that these sections need are now available.
