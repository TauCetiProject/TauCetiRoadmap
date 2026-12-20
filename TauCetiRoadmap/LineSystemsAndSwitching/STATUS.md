<!--tauceti-status:v1 {"roadmap":"LineSystemsAndSwitching","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"cospectrality of the small pairs (1.1) and the spectrum-multiset forms of Godsil–McKay switching","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the Gram classification (3.3), Cameron–Goethals–Seidel–Shult (3.4), and the inclusions D_n ⊆ D_{n+1}, E₆ ⊆ E₇ ⊆ E₈ of 3.1","state":"partial"},{"id":"Layer 4","remaining":"representations in A_n and D_n (4.3) and the generalized-line-graph-or-E₈ dichotomy (4.4)","state":"partial"},{"id":"Layer 5","remaining":"regular graphs (5.2), the determined families (5.3) and the counterexamples (5.4)","state":"partial"},{"id":"Layer 6","remaining":"regular graphs in regular two-graphs (6.3)","state":"partial"}],"readme_sha":"233830e74c36f8651fcfa2f9a4d15c35d39f5d471d2ec7c58cf37540e2a1f599","roadmap":"LineSystemsAndSwitching","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: LineSystemsAndSwitching

This file documents the status of the LineSystemsAndSwitching roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done. It contains Smith's theorem, the embeddings into Smith graphs and the index `2 cos(π/h)` of a Dynkin diagram. Every other layer is partial. The largest gaps are the Gram classification and the theorem of Cameron, Goethals, Seidel and Shult, both still unbegun. Spectral determination is proved only for connected graphs with index below two.

### Named results

- **Smith's theorem** — a connected graph has index below two exactly when it is a simply-laced Dynkin diagram ([`Connected.largestEigenvalue_lt_two_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Smith.html#SimpleGraph.Connected.largestEigenvalue_lt_two_iff)), and index exactly two exactly when it is the graph of a unique graphical affine type ([`Connected.largestEigenvalue_eq_two_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Smith.html#SimpleGraph.Connected.largestEigenvalue_eq_two_iff)). Index at most two means being [an induced subgraph of a Smith graph](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Smith.html#SimpleGraph.Connected.exists_embedding_of_largestEigenvalue_le_two).
- **The index of a Dynkin diagram** — for a simply-laced type with Coxeter number `h`, the largest adjacency eigenvalue of its diagram is `2 cos(π/h)` ([`largestEigenvalue_diagramGraph_cartanMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/DynkinIndex.html#TauCeti.DynkinType.largestEigenvalue_diagramGraph_cartanMatrix)).
- **Connected graphs with index below two are determined by their spectrum** — every graph cospectral with one of them, and in particular with a path, is isomorphic to it ([`Connected.isDeterminedByAdjSpectrum_of_largestEigenvalue_lt_two`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/IndexBelowTwo.html#SimpleGraph.Connected.isDeterminedByAdjSpectrum_of_largestEigenvalue_lt_two)).
- **Godsil–McKay switching preserves the spectrum and the spectrum of the complement** — stated for the characteristic polynomials of the adjacency matrix and of its complement, over every commutative ring ([`GodsilMcKayPartition.charpoly_adjMatrix_switch`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/GodsilMcKay.html#SimpleGraph.GodsilMcKayPartition.charpoly_adjMatrix_switch)).
- **The exceptional graphs are bounded** — a graph with a root representation in `E₈` has at most 36 vertices and maximum degree at most 28 ([`RootRepresentation.card_le_and_degree_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/ExceptionalGraph.html#SimpleGraph.RootRepresentation.card_le_and_degree_le)).

### Notable definitions and infrastructure

- **The coordinate root systems** ([`rootsE8`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/RootLattice/CoordinateRoots.html#TauCeti.rootsE8), with `rootsA` and `rootsD`). These are `A_n`, `D_n` and `E₈` as sets of rational vectors, with their root counts, the inclusions [`A_n ⊆ D_{n+1}`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/RootLattice/CoordinateRoots.html#TauCeti.rootsA_subset_rootsD) and `D₈ ⊆ E₈`, and coordinate models as norm-two lattice vectors. They are the concrete targets that 3.4 and 4.3 need.
- **Root representations** ([`RootRepresentation`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RootRepresentation.html#SimpleGraph.RootRepresentation)). A root representation maps vertices to a set of roots with the dot products of `A + 2I`. It can be pulled back along embeddings and transported along isomorphisms, and it forces every eigenvalue to be at least `−2`.
- **Generalized line graphs** ([`generalizedLineGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LineGraph/Generalized.html#SimpleGraph.generalizedLineGraph)). This is the line graph of `H` with cocktail-party petals attached. It comes with the incidence identity `CᵀC = A + 2I` and the degree formulas, which are what the `D_n` case of 4.3 will use.

### Roadmap coverage

**Layer 2** is done: 2.1 through 2.4, together with the [Coxeter number](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Coxeter/Number.html#TauCeti.DynkinType.coxeterNumber) and its relation to the number of roots.

The other layers are partial:

- **Layer 1.** 1.2 is done, and 1.3 is done for characteristic polynomials. Biggs's six-vertex pair (1.1) is defined and shown non-isomorphic, but neither small pair is proved cospectral. The spectrum-multiset forms of switching are also absent.
- **Layer 3.** 3.2 is done. 3.1 is done except for the inclusions `D_n ⊆ D_{n+1}` and `E₆ ⊆ E₇ ⊆ E₈`, which were not found. 3.3 and 3.4 are untouched.
- **Layer 4.** 4.2, 4.5 and the bound in 4.4 are done. 4.3 and the dichotomy between generalized line graphs and `E₈` in 4.4 are untouched. No `cocktailPartyGraph` abbreviation (4.1) exists: the work uses Mathlib's complete equipartite graph directly.
- **Layer 5.** 5.1 and 5.5 are done. 5.2–5.4 are untouched.
- **Layer 6.** 6.1, 6.2 and the [relative-bound converse](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular.html#TauCeti.IsEquiangular.card_mul_eq_of_ncard_eigenvalues_seidelMatrix_eq_two) (6.4) are done. 6.3 is not.

## The frontier

- **Regular graphs and determined families** (5.2, 5.3) — show that for regular graphs the three notions of spectral determination agree, then show that complete graphs, `K_{m,m}`, cycles and unions of cliques are determined by their spectra. The [index of a cycle](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.largestEigenvalue_cycleGraph) is in place.
- **Small cospectral pairs and counterexamples** (1.1, 5.4) — prove that `K_{1,4}` and `K₁ ⊔ C₄` are cospectral, and that Biggs's pair is cospectral. 5.4's statement that `K_{1,4}` is not determined by its spectrum follows from the first of these.
- **Regular graphs in regular two-graphs** (6.3) — the Seidel-matrix characterisation of regular two-graphs is present ([`exists_isRegularTwoGraph_oddTripleSet_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SeidelMatrix/TwoGraph.html#SimpleGraph.exists_isRegularTwoGraph_oddTripleSet_iff)). The restricted-eigenvalue criterion of StronglyRegularGraphsAndDesigns 1.3, which the suggested route also needs, was not found in the tree.
- **Representations in `A_n` and `D_n`** (4.3) — show that a representation in `A_n` gives a line graph of a bipartite graph, and one in `D_n` a generalized line graph. The root systems, root representations and the incidence identity are all available.
- **The Gram classification and Cameron–Goethals–Seidel–Shult** (3.3, 3.4) — this is still the main missing input to the dichotomy in 4.4. Nothing towards it has landed.
