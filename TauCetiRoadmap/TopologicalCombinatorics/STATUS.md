<!--tauceti-status:v1 {"roadmap":"TopologicalCombinatorics","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Sperner's lemma with owners (1.3); public statements of the triangulation and two-cells-per-face facts of 1.1","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the ham sandwich theorem from Borsuk–Ulam, including continuity of half-space measures","state":"untouched"}],"readme_sha":"8f93f08711dd40e3bc88f70a05d22e968dd93ccd3c9063b694691047639ebb1c","roadmap":"TopologicalCombinatorics","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: TopologicalCombinatorics

This file documents the status of the TopologicalCombinatorics roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the five layers' summits are proved: Sperner's lemma, all three forms of Tucker's lemma, Kneser's conjecture and the Borsuk–Ulam theorem. Layer 1 is partial only because Sperner's lemma with owners is still missing. The ham sandwich theorem, Layer 5, has not begun.

### Named results

- **The Borsuk–Ulam theorem**: a continuous map from a sphere of any real normed space to a finite-dimensional real normed space of smaller dimension takes equal values at two antipodal points. Infinite-dimensional sources are included. [`borsuk_ulam`](https://taucetiproject.org/docs/TauCeti/Topology/BorsukUlam.html#TauCeti.borsuk_ulam), with its ball form on the `ℓ¹` cross-polytope, [`borsuk_ulam_crosspolytope`](https://taucetiproject.org/docs/TauCeti/Topology/BorsukUlam.html#TauCeti.borsuk_ulam_crosspolytope)
- **Sperner's lemma on the staircase subdivision**: for every Sperner labelling of the `N`-th staircase subdivision of the `n`-simplex, the number of fully labelled cells is odd. [`odd_card_fullyLabelledCells`](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Sperner.html#TauCeti.TopologicalCombinatorics.odd_card_fullyLabelledCells)
- **Kneser's conjecture (Lovász's theorem)**: for `k ≥ 1` and `2k ≤ n + 1`, the Kneser graph on the `k`-subsets of an `n`-set has chromatic number `n + 2 − 2k`. [`chromaticNumber_kneserGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser/ChromaticNumber.html#TauCeti.chromaticNumber_kneserGraph)
- **Dol'nikov's theorem**: suppose the Kneser graph of a family of nonempty sets is `r`-colourable. Then one can remove at most `r` points and 2-colour the rest so that no member avoiding the removed points is monochromatic. It is derived from the octahedral Tucker lemma. [`dolnikov`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser/Dolnikov.html#TauCeti.dolnikov)
- **Tucker's lemma on the lattice cross-polytope**: label the integer points of an `ℓ¹`-ball by `±1, …, ±n`, antipodally on its boundary. Then two close points carry opposite labels. This is the discrete input the roadmap routes Borsuk–Ulam through. [`lattice_tucker`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tucker/Lattice.html#TauCeti.lattice_tucker)

### Notable definitions and infrastructure

- **The staircase subdivision**: its [cells](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Cells.html#TauCeti.TopologicalCombinatorics.kuhnCells) are pairs of a base point and a step order, and different pairs give different vertex sets. There are [`Nⁿ` cells](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Enumeration.html#TauCeti.TopologicalCombinatorics.card_kuhnCells), and any two vertices of a cell are [within one step in every coordinate](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Basic.html#TauCeti.TopologicalCombinatorics.abs_kuhnVertex_sub_le_one). Owners advance by one along a cell, so [each owner occurs once](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Owners.html#TauCeti.TopologicalCombinatorics.kuhnOwner_kuhnVertex_bijective). Together these are everything Sperner's lemma with owners needs.
- **Tucker's lemma for a flag of hemispheres**: a parity count on an abstract complex with an involution, with no topology involved. Both the octahedral and the lattice forms are derived from it. [`flag_tucker`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tucker/Flag.html#TauCeti.flag_tucker)
- **Kneser graphs of set families**: the disjointness graph on an arbitrary family of finite sets. The general form is what Dol'nikov's theorem needs, and the classical graph on `k`-subsets is a special case. [`kneserGraphOf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser.html#TauCeti.kneserGraphOf)

### Roadmap coverage

Layers 2 (Tucker's lemma), 3 (Kneser graphs) and 4 (Borsuk–Ulam) are done. Layer 1 is partial. Sperner's lemma (1.2) is proved, and most of 1.1 is in: the grid, the cells, Sperner labellings, fully labelled cells, the cell count, closeness, owners, and the identification of the cells on the facet `x_n = 0` with the cells of one dimension lower. A search of the tree index found no public statement of two parts of 1.1: that the cells triangulate the simplex, and that each interior face lies in exactly two cells. They may be internal to the proof of 1.2. Sperner's lemma with owners (1.3, `exists_close_bijective_labels`) is not in the index. Layer 5 (ham sandwich) is untouched; the index holds no `ham_sandwich`.

## The frontier

- **Sperner's lemma with owners**: all the pieces are proved, namely the odd count, the owner bijection, the [owner-labelling equivalence](https://taucetiproject.org/docs/TauCeti/Combinatorics/TopologicalCombinatorics/Owners.html#TauCeti.TopologicalCombinatorics.labels_kuhnVertexByOwner_bijective_iff) and closeness. What remains is to assemble `exists_close_bijective_labels`: apply Sperner's lemma to the labelling `x ↦ L (own x) x` and read off one vertex per owner.
- **The ham sandwich theorem**: now unblocked. What remains is the continuity of half-space measures in the normal vector and the offset, by dominated convergence off a null hyperplane. Then comes the application of Borsuk–Ulam on the unit sphere of `E × ℝ`, together with the degenerate case `a = 0` in which all measures vanish.
- **The triangulation statements of 1.1**: the cells cover the scaled simplex and meet in common faces, and each face lies in two cells, or one on the boundary. These are worth stating publicly if they are not already proved inside Sperner's lemma. Nothing downstream in this roadmap waits on them.
