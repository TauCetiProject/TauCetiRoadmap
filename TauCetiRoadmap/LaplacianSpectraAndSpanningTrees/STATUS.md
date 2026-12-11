<!--tauceti-status:v1 {"roadmap":"LaplacianSpectraAndSpanningTrees","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the cut vectors B^T 1_S and the cut-space statement im B^T = (ker B)^perp for the incidence matrix","state":"partial"},{"id":"Layer 2","remaining":"the rooted-forest theorem (2.2), Temperley's formula and the eigenvalue form nN = product of nonzero eigenvalues (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Fiedler's lower bound by edge connectivity, energy minimization, and the constant-degree spectral-gap bridge (6.2-6.4)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"f9cd97734b784eda7b3f287e88739058fe6e5c480afc9a42de0a0274fedb6001","roadmap":"LaplacianSpectraAndSpanningTrees","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: LaplacianSpectraAndSpanningTrees

This file documents the status of the LaplacianSpectraAndSpanningTrees roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The distance matrix of a tree (Layer 5) and the Laplacian cut bounds (Layer 8) are done. The incidence calculus, the spanning-tree definitions and Fiedler's upper bounds are in place, but the matrix-tree theorems themselves have not landed, so everything downstream of them is still open. Nothing has landed yet on Kirchhoff's formulas, the critical group, the normalized Laplacian, the largest eigenvalue, threshold graphs, generalized Laplacians or metric graphs.

### Named results

- **The Graham–Pollak determinant** — the distance matrix of a tree on `n` vertices has determinant `(-1)^{n-1}(n - 1)2^{n-2}`, depending only on `n` ([`IsTree.det_distMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistMatrix.html#SimpleGraph.IsTree.det_distMatrix)).
- **The Graham–Lovász inverse** — for a tree on `n ≥ 2` vertices, `Δ⁻¹ = -½L + ττᵀ/(2(n - 1))` with `τ = 2 - deg`, a rank-one correction of the Laplacian ([`IsTree.inv_distMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistMatrix.html#SimpleGraph.IsTree.inv_distMatrix)).
- **The inertia of a tree's distance matrix** — it has exactly one positive and `n - 1` negative eigenvalues ([`IsTree.inertia_distMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistMatrix.html#SimpleGraph.IsTree.inertia_distMatrix)).
- **Fiedler's vertex-connectivity bound** — the algebraic connectivity of a graph that is not complete is at most its vertex connectivity; the companion bound `a(G) ≤ nδ/(n - 1)` by minimum degree has also landed ([`algebraicConnectivity_le_vertexConnectivity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Connectivity.html#SimpleGraph.algebraicConnectivity_le_vertexConnectivity), [`algebraicConnectivity_le_card_mul_minDegree_div`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/AlgebraicConnectivity.html#SimpleGraph.algebraicConnectivity_le_card_mul_minDegree_div)).
- **The spectral cut bounds** — the number of edges leaving a vertex set `S` lies between `ν_{n-1}|S|(n - |S|)/n` and `ν₁|S|(n - |S|)/n`; the maximum-cut and bisection bounds follow ([`cut_bounds`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Cut.html#SimpleGraph.cut_bounds)).

### Notable definitions and infrastructure

- **The oriented incidence matrix** `B` of an orientation, with `BBᵀ = L`, rank `n - c`, cycle space of dimension `m - n + c`, and a bridge to Tau Ceti's Serre-graph incidence boundary (which is `-B`). It is what the Cauchy–Binet route to the matrix-tree theorem expands ([`orientedIncMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/IncMatrix/Oriented.html#SimpleGraph.orientedIncMatrix)).
- **Spanning trees and rooted forests as edge sets**, with forests rooted at a single vertex identified with spanning trees, and a spanning tree existing exactly when the graph is connected. They are the two sides of the rooted-forest theorem ([`spanningTrees`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RootedForest.html#SimpleGraph.spanningTrees), [`rootedForests`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RootedForest.html#SimpleGraph.rootedForests)).
- **The weight matrix** of edge weights, whose Laplacian factors as `B diag(w) Bᵀ` and is positive semidefinite for nonnegative weights. It links these graphs to the networks of neighbouring roadmaps ([`weightMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Weighted.html#SimpleGraph.weightMatrix)).

### Roadmap coverage

Layers 5 (distance matrix of a tree) and 8 (cut bounds) are done. Layer 1 is partial: everything is there except the cut vectors `Bᵀ𝟙_S` and the cut-space statement `im Bᵀ = (ker B)^⊥` for `B` itself; only the general matrix fact that the row space is the orthogonal complement of the kernel has landed ([`Matrix.mem_range_mulVecLin_transpose_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Range.html#Matrix.mem_range_mulVecLin_transpose_iff)). Layer 2 has its basic layer 2.1 but neither the rooted-forest theorem (2.2) nor Temperley's formula and the eigenvalue form (2.3). Layer 6 has Fiedler's upper bounds (6.1) but not the lower bound, energy minimization or the constant-degree bridge (6.2–6.4). Layers 3, 4, 7, 9, 10, 11 and 12 are untouched.

## The frontier

- **The rooted-forest theorem (2.2)** — `det L_w[V ∖ R]` as the total weight of forests rooted at `R`. The incidence matrix, the weighted factorisation and both sides of the identity exist; what remains is the minor lemma for `B` and the Cauchy–Binet expansion. Layers 3 and 4 and the rest of Layer 2 wait on it.
- **Temperley's formula and `nN = ν₁ ⋯ ν_{n-1}` (2.3)** — immediate consequences of 2.2 with one root plus the principal-minor expansion of the characteristic polynomial.
- **The cut space (1.2) and cut vectors (1.1)** — specialise the general orthogonal-complement lemma to `B` and compute `Bᵀ𝟙_S`; short, and they close Layer 1.
- **Fiedler's lower bound (6.2)** — `ν_{n-1} ≥ 2κ'(1 - cos(π/n))` by edge connectivity, the last of Fiedler's bounds; energy minimization (6.3) rests on Tau Ceti's Ky Fan principle.
- **The normalized Laplacian and the largest eigenvalue (Layers 7 and 9)** — independent of the spanning-tree layers and resting on the neighbouring spectral roadmaps, so they can start at any time.
