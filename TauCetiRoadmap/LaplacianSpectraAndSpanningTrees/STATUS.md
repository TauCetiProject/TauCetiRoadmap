<!--tauceti-status:v1 {"roadmap":"LaplacianSpectraAndSpanningTrees","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the cut-space statement im Bᵀ = (ker B)^⊥ for the oriented incidence matrix (1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the cut- and flow-lattice descriptions K(G) ≅ C*/C ≅ F*/F (4.2)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Fiedler's lower bound ν_{n-1} ≥ 2κ'(1 - cos(π/n)) by edge connectivity (6.2)","state":"partial"},{"id":"Layer 7","remaining":"the multiplicity of the normalized eigenvalue 2 as the number of bipartite components (7.1)","state":"partial"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"the spectra of threshold graphs, ν_j = d*_j (10.2)","state":"partial"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"f9cd97734b784eda7b3f287e88739058fe6e5c480afc9a42de0a0274fedb6001","roadmap":"LaplacianSpectraAndSpanningTrees","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: LaplacianSpectraAndSpanningTrees

This file documents the status of the LaplacianSpectraAndSpanningTrees roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The matrix-tree theorems (Layer 2) are done, as are the distance matrix of a tree (Layer 5) and the spectral cut bounds (Layer 8). The incidence calculus, the critical group, Fiedler's bounds, the normalized Laplacian and threshold graphs are each done except for one target. Nothing has landed yet on effective resistance, the largest eigenvalue, generalized Laplacians or metric graphs.

### Named results

- **The rooted-forest theorem and Kirchhoff's matrix-tree theorem.** For real edge weights and any set `R` of roots, the principal minor of the weighted Laplacian off `R` is the total weight of the spanning forests rooted at `R`. With unit weights and one root, the minor counts spanning trees, over every commutative ring ([`det_submatrix_laplacian_weightMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/MatrixTree.html#SimpleGraph.det_submatrix_laplacian_weightMatrix), [`det_submatrix_lapMatrix_eq_numSpanningTrees`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/MatrixTree.html#SimpleGraph.det_submatrix_lapMatrix_eq_numSpanningTrees)).
- **Temperley's formula and the eigenvalue form.** The number of spanning trees satisfies `N = det(L + J/n²)` and `nN = ν₁ ⋯ ν_{n-1}` ([`det_lapMatrix_add_smul_of_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Temperley.html#SimpleGraph.det_lapMatrix_add_smul_of_one), [`card_mul_numSpanningTrees`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Temperley.html#SimpleGraph.card_mul_numSpanningTrees)).
- **The order of the critical group.** Integer vectors of sum zero modulo the image of the Laplacian form a group whose order is the number of spanning trees. It is infinite exactly when the graph is disconnected ([`natCard_criticalGroup`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/CriticalGroup.html#SimpleGraph.natCard_criticalGroup)).
- **The Graham–Pollak determinant.** The distance matrix of a tree on `n` vertices has determinant `(-1)^{n-1}(n - 1)2^{n-2}`. The Graham–Lovász inverse and the inertia theorem accompany it ([`IsTree.det_distMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistMatrix.html#SimpleGraph.IsTree.det_distMatrix)).
- **Fiedler's vertex-connectivity bound.** The algebraic connectivity of a graph that is not complete is at most its vertex connectivity ([`algebraicConnectivity_le_vertexConnectivity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Connectivity.html#SimpleGraph.algebraicConnectivity_le_vertexConnectivity)).

### Notable definitions and infrastructure

- **The oriented incidence matrix.** It satisfies `BBᵀ = L`, has rank `n - c`, and is totally unimodular. Its square minors off a root set are `±1` exactly on rooted forests. This is what the Cauchy–Binet route to the matrix-tree theorems expands, and what the cut and flow lattices will be built from ([`isTotallyUnimodular_orientedIncMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/IncMatrix/Oriented.html#SimpleGraph.isTotallyUnimodular_orientedIncMatrix)).
- **Spanning trees and rooted forests as edge sets.** They come with characterisations by edge count. These are the two sides of every Kirchhoff-type identity, including the resistance formula still to come ([`rootedForests`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RootedForest.html#SimpleGraph.rootedForests)).
- **Threshold graphs.** They are defined by vertex weights and a threshold, with the Chvátal–Hammer recursive characterisation and closure under complements and induced subgraphs. Conjugate degrees are defined alongside. This sets up the spectral theorem for threshold graphs ([`IsThreshold`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Threshold.html#SimpleGraph.IsThreshold)).

### Roadmap coverage

Layers 2, 5 and 8 are done.

Five layers are partial, each with one target missing:

- **Layer 1** has everything, cut vectors included, except the cut-space statement `im Bᵀ = (ker B)^⊥` for `B`.
- **Layer 4** has the critical group, its reduced presentation and its order, but not the cut- and flow-lattice descriptions (4.2).
- **Layer 6** has the upper bounds, energy minimization and the constant-degree bridge, but not Fiedler's lower bound by edge connectivity (6.2).
- **Layer 7** has the trace and extreme-eigenvalue bounds (7.2), but not the count of the multiplicity of the eigenvalue `2` by bipartite components (7.1).
- **Layer 10** has threshold graphs and conjugate degrees (10.1), but not their spectra (10.2).

Layers 3, 9, 11 and 12 are untouched. The tree index has no Kirchhoff resistance formula, no comparison `ν₁ ≤ q₁`, and no generalized Laplacians, Colin de Verdière invariant, minors or metric-graph eigenfunctions.

## The frontier

- **Kirchhoff's resistance formula (3.1).** This is now unblocked by the rooted-forest theorem. It needs the identification of a network's Laplacian with that of its weight matrix, and Cramer's rule for the grounded Laplacian. Random spanning trees (3.2) and resistance equal to distance in trees (3.3) follow from it.
- **The cut space (1.2).** This means specialising the existing orthogonal-complement fact for matrices to `B`, which closes Layer 1.
- **Fiedler's lower bound (6.2).** The target is `ν_{n-1} ≥ 2κ'(1 - cos(π/n))` by edge connectivity, which closes Layer 6. It rests on the path spectrum and the variational formula from neighbouring roadmaps.
- **The spectra of threshold graphs (10.2).** The target is `νⱼ = d*ⱼ`, by induction on the Chvátal–Hammer characterisation that is now in place. It needs the complement formula and the spectrum of a disjoint union with `K₁`.
- **Lattice descriptions of the critical group (4.2).** The target is `K(G) ≅ C*/C ≅ F*/F` for the cut and flow lattices. It depends on the cut space (1.2).
