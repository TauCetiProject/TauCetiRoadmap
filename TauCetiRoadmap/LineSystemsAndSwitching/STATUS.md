<!--tauceti-status:v1 {"roadmap":"LineSystemsAndSwitching","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"cospectrality of the small pairs of 1.1 (K_{1,4} with K₁ ⊔ C₄, and Biggs's six-vertex pair)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the Gram classification (3.3), Cameron–Goethals–Seidel–Shult (3.4), and the inclusions D_n ⊆ D_{n+1}, E₆ ⊆ E₇ ⊆ E₈ of 3.1","state":"partial"},{"id":"Layer 4","remaining":"the generalized-line-graph-or-E₈ dichotomy (4.4), which waits on 3.4","state":"partial"},{"id":"Layer 5","remaining":"the counterexamples of 5.4 (K_{1,4} and the Laplacian pair K₅ ⊔ 5K₂)","state":"partial"},{"id":"Layer 6","state":"done"}],"readme_sha":"233830e74c36f8651fcfa2f9a4d15c35d39f5d471d2ec7c58cf37540e2a1f599","roadmap":"LineSystemsAndSwitching","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: LineSystemsAndSwitching

This file documents the status of the LineSystemsAndSwitching roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2 (Smith's theorem and the index of a Dynkin diagram) and 6 (regular two-graphs and the relative bound) are done. Layers 1, 3, 4 and 5 are partial. The Gram classification and the theorem of Cameron, Goethals, Seidel and Shult have not begun, and they are now the only missing input to the dichotomy between generalized line graphs and exceptional graphs.

### Named results

- **Smith's theorem** — a connected graph has index below two exactly when it is a simply-laced Dynkin diagram ([`Connected.largestEigenvalue_lt_two_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Smith.html#SimpleGraph.Connected.largestEigenvalue_lt_two_iff)), and index exactly two exactly when it is the graph of a unique graphical affine type ([`Connected.largestEigenvalue_eq_two_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Smith.html#SimpleGraph.Connected.largestEigenvalue_eq_two_iff)).
- **Root representations in `Dₙ` are generalized line graphs** — a graph has a root representation in some `Dₙ` exactly when it is isomorphic to a generalized line graph `L(H; a)` ([`exists_rootRepresentation_rootsD_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LineGraph/RootRepresentation/D.html#SimpleGraph.exists_rootRepresentation_rootsD_iff)). The companion statement for `Aₙ` and line graphs of bipartite graphs is [`nonempty_rootRepresentation_rootsA_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LineGraph/RootRepresentation.html#SimpleGraph.nonempty_rootRepresentation_rootsA_iff).
- **Graphs determined by their spectrum** — connected graphs with index below two ([`Connected.isDeterminedByAdjSpectrum_of_largestEigenvalue_lt_two`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/IndexBelowTwo.html#SimpleGraph.Connected.isDeterminedByAdjSpectrum_of_largestEigenvalue_lt_two)), `Kₙ`, `K_{m,m}`, `Cₙ` and disjoint unions of complete graphs ([`isDeterminedByAdjSpectrum_of_isCompleteMultipartite_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SpectralDetermination/CliqueUnion.html#SimpleGraph.isDeterminedByAdjSpectrum_of_isCompleteMultipartite_compl)) are all determined by their adjacency spectrum.
- **Godsil–McKay switching preserves the spectrum and the spectrum of the complement** — stated for spectrum multisets ([`GodsilMcKayPartition.adjSpectrum_switch`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/GodsilMcKay/Spectrum.html#SimpleGraph.GodsilMcKayPartition.adjSpectrum_switch)) and for characteristic polynomials over every commutative ring.
- **Regular graphs in regular two-graphs** — a `k`-regular graph on `n` vertices that is neither complete nor edgeless has a regular two-graph exactly when it is strongly regular and `k − n/2` is an adjacency eigenvalue ([`IsRegularOfDegree.exists_isRegularTwoGraph_oddTripleSet_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SeidelMatrix/RegularTwoGraph.html#SimpleGraph.IsRegularOfDegree.exists_isRegularTwoGraph_oddTripleSet_iff)).

### Notable definitions and infrastructure

- **Root representations** ([`RootRepresentation`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RootRepresentation.html#SimpleGraph.RootRepresentation)). A root representation sends the vertices to roots whose dot products are the entries of `A + 2I`, and it forces every eigenvalue to be at least `−2`. Representations can now be transported along maps between root systems, and [two with the same set of vectors determine isomorphic graphs](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RootRepresentation.html#SimpleGraph.RootRepresentation.isoOfRangeEq). The `Aₙ` and `Dₙ` theorems and [the bound of 36 vertices and degree 28 for graphs represented in `E₈`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/ExceptionalGraph.html#SimpleGraph.RootRepresentation.card_le_and_degree_le) all rest on them.
- **The coordinate root systems** ([`rootsE8`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/RootLattice/CoordinateRoots.html#TauCeti.rootsE8), with `rootsA` and `rootsD`). These are `Aₙ`, `Dₙ` and `E₈` as sets of rational vectors, with their root counts and lattice models and the inclusions `Aₙ ⊆ Dₙ₊₁` and `D₈ ⊆ E₈`.
- **Generalized line graphs** ([`generalizedLineGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LineGraph/Generalized.html#SimpleGraph.generalizedLineGraph)). They come with the incidence identity `CᵀC = A + 2I`, and [any such integer factorization gives a representation in `Dₙ`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LineGraph/RootRepresentation/D.html#SimpleGraph.RootRepresentation.ofTransposeMulEq).

### Roadmap coverage

- **Layers 2 and 6** are done.
- **Layer 1** is partial. 1.2 and 1.3 are done. Biggs's six-vertex pair is defined and shown non-isomorphic, but neither small pair of 1.1 is proved cospectral.
- **Layer 3** is partial. 3.2 is done, and so is 3.1 apart from the inclusions `Dₙ ⊆ Dₙ₊₁` and `E₆ ⊆ E₇ ⊆ E₈`, which were not found. 3.3 and 3.4 are untouched.
- **Layer 4** is partial. 4.2, 4.3, 4.5 and the bound in 4.4 are done. The dichotomy in 4.4 is not. No `cocktailPartyGraph` abbreviation (4.1) exists; the work uses Mathlib's complete equipartite graph directly.
- **Layer 5** is partial. 5.1, 5.2, 5.3 and 5.5 are done. The counterexamples of 5.4 were not found.

## The frontier

- **The Gram classification** (3.3) — show that an integral positive semidefinite matrix with diagonal `2` and connected diagram is the Gram matrix of a spanning family in the root lattice of exactly one simply-laced type.
- **Cameron, Goethals, Seidel and Shult** (3.4) — a connected graph with least eigenvalue at least `−2` has a root representation in some `Aₙ`, some `Dₙ` or `E₈`. It needs 3.3, and also `E₆` and `E₇` placed inside `E₈`, which was not found.
- **Generalized line graphs or `E₈`** (4.4) — with both halves of 4.3 and the inclusion `Aₙ ⊆ Dₙ₊₁` in place, this follows once 3.4 lands.
- **Small cospectral pairs and counterexamples** (1.1, 5.4) — prove that `K_{1,4}` and `K₁ ⊔ C₄` are cospectral, that Biggs's pair is cospectral, and that `K₅ ⊔ 5K₂` is Laplacian-cospectral with the Petersen graph plus five isolated vertices. That `K_{1,4}` is not determined by its spectrum then follows from the first.
- **The remaining root-system inclusions** (3.1) — `Dₙ ⊆ Dₙ₊₁` and `E₆ ⊆ E₇ ⊆ E₈` as roots orthogonal to suitable subsystems.
