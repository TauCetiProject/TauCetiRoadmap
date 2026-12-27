<!--tauceti-status:v1 {"roadmap":"LineSystemsAndSwitching","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"cospectrality of the small pairs of 1.1 (K_{1,4} with K₁ ⊔ C₄, and Biggs's six-vertex pair)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the Gram classification (3.3), Cameron–Goethals–Seidel–Shult (3.4), and the inclusions D_n ⊆ D_{n+1}, E₆ ⊆ E₇ ⊆ E₈ of 3.1","state":"partial"},{"id":"Layer 4","remaining":"representations in D_n as generalized line graphs (4.3) and the generalized-line-graph-or-E₈ dichotomy (4.4)","state":"partial"},{"id":"Layer 5","remaining":"unions of cliques (5.3) and the counterexamples of 5.4","state":"partial"},{"id":"Layer 6","remaining":"regular graphs in regular two-graphs (6.3)","state":"partial"}],"readme_sha":"233830e74c36f8651fcfa2f9a4d15c35d39f5d471d2ec7c58cf37540e2a1f599","roadmap":"LineSystemsAndSwitching","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: LineSystemsAndSwitching

This file documents the status of the LineSystemsAndSwitching roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 (Smith's theorem and the index of a Dynkin diagram) is done. Every other layer is partial. The Gram classification and the theorem of Cameron, Goethals, Seidel and Shult have not begun, and they block the dichotomy between generalized line graphs and exceptional graphs.

### Named results

- **Smith's theorem** — a connected graph has index below two exactly when it is a simply-laced Dynkin diagram ([`Connected.largestEigenvalue_lt_two_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Smith.html#SimpleGraph.Connected.largestEigenvalue_lt_two_iff)). It has index exactly two exactly when it is the graph of a unique graphical affine type ([`Connected.largestEigenvalue_eq_two_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Smith.html#SimpleGraph.Connected.largestEigenvalue_eq_two_iff)).
- **Connected graphs with index below two are determined by their spectrum** — every graph cospectral with one of them, in particular with a path, is isomorphic to it ([`Connected.isDeterminedByAdjSpectrum_of_largestEigenvalue_lt_two`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/IndexBelowTwo.html#SimpleGraph.Connected.isDeterminedByAdjSpectrum_of_largestEigenvalue_lt_two)).
- **Spectral determination of regular graphs** — for a regular graph, being determined by the adjacency, Laplacian or signless Laplacian spectrum are the same condition, and it holds for the graph exactly when it holds for its complement ([`IsRegularOfDegree.isDeterminedBySpectrum_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SpectralDetermination.html#SimpleGraph.IsRegularOfDegree.isDeterminedBySpectrum_iff)). With it, `Kₙ`, `K_{m,m}` and `Cₙ` ([`isDeterminedByAdjSpectrum_cycleGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SpectralDetermination.html#SimpleGraph.isDeterminedByAdjSpectrum_cycleGraph)) and their complements are determined by all three spectra.
- **Godsil–McKay switching preserves the spectrum and the spectrum of the complement** — this is stated for spectrum multisets ([`GodsilMcKayPartition.adjSpectrum_switch`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/GodsilMcKay/Spectrum.html#SimpleGraph.GodsilMcKayPartition.adjSpectrum_switch)) as well as for characteristic polynomials over every commutative ring.
- **Root representations in `Aₙ` are line graphs of bipartite graphs** — a graph is represented in `Aₙ` exactly when it is the line graph of a bipartite graph on `n + 1` vertices ([`nonempty_rootRepresentation_rootsA_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LineGraph/RootRepresentation.html#SimpleGraph.nonempty_rootRepresentation_rootsA_iff)).

### Notable definitions and infrastructure

- **The coordinate root systems** ([`rootsE8`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/RootLattice/CoordinateRoots.html#TauCeti.rootsE8), with `rootsA` and `rootsD`). These are `Aₙ`, `Dₙ` and `E₈` as sets of rational vectors, with their root counts and coordinate lattice models. They are the concrete targets for the representation theorems of 3.4 and 4.3.
- **Root representations** ([`RootRepresentation`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RootRepresentation.html#SimpleGraph.RootRepresentation)). A root representation sends vertices to roots with the dot products of `A + 2I`, and it forces every eigenvalue to be at least `−2`. It underlies the `Aₙ` theorem and [the bound of 36 vertices and degree 28 on graphs represented in `E₈`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/ExceptionalGraph.html#SimpleGraph.RootRepresentation.card_le_and_degree_le).
- **Generalized line graphs** ([`generalizedLineGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LineGraph/Generalized.html#SimpleGraph.generalizedLineGraph)). These come with the incidence identity `CᵀC = A + 2I`, which is the backward direction of the `Dₙ` case of 4.3.

### Roadmap coverage

- **Layer 2** is done, including [the index `2 cos(π/h)` of a Dynkin diagram](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/DynkinIndex.html#TauCeti.DynkinType.largestEigenvalue_diagramGraph_cartanMatrix).
- **Layer 1** is partial. 1.2 and 1.3 are done. Biggs's six-vertex pair is defined and shown non-isomorphic, but neither small pair of 1.1 is proved cospectral.
- **Layer 3** is partial. 3.2 is done, and so is 3.1 apart from the inclusions `Dₙ ⊆ Dₙ₊₁` and `E₆ ⊆ E₇ ⊆ E₈`, which were not found. 3.3 and 3.4 are untouched.
- **Layer 4** is partial. 4.2, 4.5, the `Aₙ` half of 4.3 and the bound in 4.4 are done. The `Dₙ` half of 4.3 and the dichotomy in 4.4 are not. No `cocktailPartyGraph` abbreviation (4.1) exists; the work uses Mathlib's complete equipartite graph directly.
- **Layer 5** is partial. 5.1, 5.2 and 5.5 are done, and 5.3 is done except for unions of cliques. The counterexamples of 5.4 were not found.
- **Layer 6** is partial. 6.1, 6.2 and 6.4 are done; 6.3 is not.

## The frontier

- **Unions of cliques** (5.3) — show that a graph whose complement is complete multipartite is determined by its adjacency spectrum.
- **Small cospectral pairs and counterexamples** (1.1, 5.4) — prove that `K_{1,4}` and `K₁ ⊔ C₄` are cospectral, that Biggs's pair is cospectral, and that `K₅ ⊔ 5K₂` is Laplacian-cospectral with the Petersen graph plus five isolated vertices. The statement that `K_{1,4}` is not determined by its spectrum then follows from the first.
- **Representations in `Dₙ`** (4.3) — show that a graph has a root representation in `Dₙ` exactly when it is a generalized line graph. The `Aₙ` case, the inclusion `Aₙ ⊆ Dₙ₊₁` and the incidence identity are all in place.
- **Regular graphs in regular two-graphs** (6.3) — the Seidel characterisation of regular two-graphs ([`exists_isRegularTwoGraph_oddTripleSet_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SeidelMatrix/TwoGraph.html#SimpleGraph.exists_isRegularTwoGraph_oddTripleSet_iff)) and [the strongly regular equation](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Basic.html#SimpleGraph.exists_isSRGWith_iff_exists_adjMatrix_sq_eq) are present. The criterion that a regular graph has exactly two restricted eigenvalues exactly when it is strongly regular was not found.
- **The Gram classification and Cameron–Goethals–Seidel–Shult** (3.3, 3.4) — the main missing input to the dichotomy in 4.4; nothing towards them has landed.
