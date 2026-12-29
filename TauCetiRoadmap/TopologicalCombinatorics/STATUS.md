<!--tauceti-status:v1 {"roadmap":"TopologicalCombinatorics","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"public statement that the staircase cells cover the scaled simplex and meet in common faces (1.1)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"8f93f08711dd40e3bc88f70a05d22e968dd93ccd3c9063b694691047639ebb1c","roadmap":"TopologicalCombinatorics","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: TopologicalCombinatorics

This file documents the status of the TopologicalCombinatorics roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five summits are proved: Sperner's lemma with its owner form, Tucker's lemma in all three forms, Kneser's conjecture, the Borsuk–Ulam theorem and the ham sandwich theorem. Layers 2 to 5 are done. Layer 1 is partial only because the geometric triangulation statement of 1.1 has no public form.

### Named results

- **The ham sandwich theorem**: in a nontrivial real inner product space, finite measures that vanish on every affine hyperplane have a common bisecting hyperplane, provided there are no more of them than the dimension. Any finite family works if the space is infinite-dimensional. [`ham_sandwich`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/HamSandwich.html#TauCeti.ham_sandwich)
- **The Borsuk–Ulam theorem**: a continuous map from a sphere of any real normed space to a finite-dimensional real normed space of smaller dimension takes equal values at two antipodal points. Infinite-dimensional sources are included. [`borsuk_ulam`](https://taucetiproject.org/docs/TauCeti/Topology/BorsukUlam.html#TauCeti.borsuk_ulam)
- **Kneser's conjecture (Lovász's theorem)**: for `k ≥ 1` and `2k ≤ n + 1`, the Kneser graph on the `k`-subsets of an `n`-set has chromatic number `n + 2 − 2k`. The lower bound comes from [Dol'nikov's theorem](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser/Dolnikov.html#TauCeti.dolnikov). [`chromaticNumber_kneserGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser/ChromaticNumber.html#TauCeti.chromaticNumber_kneserGraph)
- **Sperner's lemma with owners**: suppose each of `n + 1` agents gives the staircase grid a Sperner labelling. Then there are `n + 1` pairwise close grid points at which the agents, one point each, choose `n + 1` different labels. It is derived from [Sperner's lemma](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Sperner.html#TauCeti.TopologicalCombinatorics.odd_card_fullyLabelledCells), which says the fully labelled cells are odd in number. [`exists_close_bijective_labels`](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Sperner.html#TauCeti.TopologicalCombinatorics.exists_close_bijective_labels)
- **Tucker's lemma on the lattice cross-polytope**: label the integer points of an `ℓ¹`-ball by `±1, …, ±n`, antipodally on its boundary. Then two close points carry opposite labels. This is the discrete input from which Borsuk–Ulam is derived. [`lattice_tucker`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tucker/Lattice.html#TauCeti.lattice_tucker)

### Notable definitions and infrastructure

- **The staircase subdivision**: its [cells](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Cells.html#TauCeti.TopologicalCombinatorics.kuhnCells) are pairs of a base point and a step order. There are `Nⁿ` of them. Owners occur once per cell, and the face opposite a vertex [lies in exactly two cells, or one on the boundary](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Faces.html#TauCeti.TopologicalCombinatorics.card_filter_erase_kuhnVertex_subset_kuhnCellVertices), through an explicit flip across the face. This is the combinatorics the door-counting proof runs on.
- **Tucker's lemma for a flag of hemispheres**: a parity count on an abstract complex with an involution, with no topology involved. Both the octahedral and the lattice forms are derived from it. [`flag_tucker`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tucker/Flag.html#TauCeti.flag_tucker)
- **Continuity of half-space measures**: for a finite measure, the mass of `{x | b < ⟪a, x⟫}` is jointly continuous in `(a, b)` wherever the hyperplane is null. This is what lets Borsuk–Ulam be applied to measures. [`continuousAt_measure_setOf_lt_inner`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/HalfSpace.html#MeasureTheory.Measure.continuousAt_measure_setOf_lt_inner)

### Roadmap coverage

Layers 2 (Tucker's lemma), 3 (Kneser graphs), 4 (Borsuk–Ulam) and 5 (ham sandwich) are done. Layer 5's statement is more general than the roadmap's `d` measures in dimension `d`. Layer 1 is partial. Sperner's lemma (1.2) and its form with owners (1.3) are proved. Most of 1.1 is public:
- the grid, Sperner labellings and fully labelled cells;
- injectivity of cells on vertex sets, the `Nⁿ` count and closeness;
- owners, and the faces in two cells or one;
- the identification of the faces on `x_n = 0` with lower-dimensional cells.

A search of the tree index found no statement that the cells cover the scaled simplex and meet in common faces.

## The frontier

- **The triangulation statement of 1.1**: what remains is to state that the cells cover the scaled simplex and that two of them meet in a common face. In partial-sum coordinates this is the Freudenthal triangulation of the order simplex. The combinatorial face count is already proved, and nothing else in the roadmap waits on this.
- **Envy-free division**: the README lists it as a downstream consumer, not a target here. It is the limit, as `N → ∞`, of Sperner's lemma with owners, applied to the agents' choices at cut-sets, and it is now unblocked. The tree index has nothing on it.
