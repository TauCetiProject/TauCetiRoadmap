<!--tauceti-status:v1 {"roadmap":"LaplacianEigenvaluesOfGraphs","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Grone's degree bound itself; only the principal-submatrix lemmas (positive definiteness, block form, nonnegative inverse) are in","state":"partial"},{"id":"Layer 6","remaining":"the weak nodal domain theorem (6.3) and the definition of weak nodal domains","state":"partial"},{"id":"Layer 7","remaining":"the unit network and the Kirchhoff index formula","state":"untouched"},{"id":"Layer 8","remaining":"the signless bottom, the bipartiteness ratio and the dual Cheeger inequality","state":"untouched"},{"id":"Layer 9","remaining":"Bai's proof of the Grone-Merris inequality","state":"untouched"}],"readme_sha":"6938a4b3aeebdff8c7345262b0cb0d5eaecfaa850a1774feccd22ec9bace7592","roadmap":"LaplacianEigenvaluesOfGraphs","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: LaplacianEigenvaluesOfGraphs

This file documents the status of the LaplacianEigenvaluesOfGraphs roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 4 are done. They cover the sorted spectrum, complements and added edges, Fiedler's bounds on the algebraic connectivity, and both bounds on the largest eigenvalue. Layer 6 lacks only the weak nodal domain theorem. Layer 5 has its block lemmas but not Grone's bound itself. Layers 7, 8 and 9 have not begun.

### Named results

- **Fiedler's nodal domain theorem** — if `Lψ = θψ` with `θ > 0` and `t ≤ 0`, the subgraph induced on `{ψ ≥ t}` has at most as many components as there are eigenvalues below `θ`. It holds without connectedness and with repeated eigenvalues ([`SimpleGraph.card_connectedComponent_induce_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/NodalDomain.html#SimpleGraph.card_connectedComponent_induce_le)).
- **The Anderson–Morley bound** — a graph with an edge has an edge `xy` with `ν₁ ≤ d(x) + d(y)` ([`SimpleGraph.exists_adj_largestLapEigenvalue_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/LargestEigenvalue.html#SimpleGraph.exists_adj_largestLapEigenvalue_le)). The same bound is proved for [every Laplacian eigenvalue](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/LargestEigenvalue.html#SimpleGraph.exists_adj_le_degree_add_degree_of_lapMatrix_mulVec_eq_smul).
- **The Grone–Merris lower bound** — a graph with an edge and maximum degree `Δ` has `Δ + 1 ≤ ν₁` ([`SimpleGraph.maxDegree_add_one_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/LargestEigenvalue.html#SimpleGraph.maxDegree_add_one_le)).
- **Fiedler's vertex-cut bound** — if deleting a vertex set `D` disconnects the graph, then `a(G) ≤ |D|` ([`SimpleGraph.algebraicConnectivity_le_card`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/AlgebraicConnectivity.html#SimpleGraph.algebraicConnectivity_le_card)).
- **The complement formula** — the nonzero Laplacian eigenvalues of `Gᶜ` are `n − νᵢ`, in reverse order ([`SimpleGraph.lapEigenvalues_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Complement.html#SimpleGraph.lapEigenvalues_compl)).

### Notable definitions and infrastructure

- **Sorted Laplacian eigenvalues and the algebraic connectivity** — [`SimpleGraph.lapEigenvalues`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Eigenvalues.html#SimpleGraph.lapEigenvalues) and [`SimpleGraph.algebraicConnectivity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Eigenvalues.html#SimpleGraph.algebraicConnectivity) fix the single decreasing convention in which every layer is stated.
- **Counting eigenvalues by subspaces** — if the quadratic form is at most `θ‖x‖²` on a subspace `W`, then at least `dim W` eigenvalues are at most `θ` ([`Matrix.IsHermitian.finrank_le_card_eigenvalues₀_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Inertia.html#Matrix.IsHermitian.finrank_le_card_eigenvalues₀_le)). There is also a [strict version](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Inertia.html#Matrix.IsHermitian.finrank_le_card_eigenvalues₀_lt). Both nodal domain theorems rest on these counts.
- **Principal Laplacian blocks** — the block on a vertex set `Z` is [positive definite exactly when `Z` contains no whole component](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Principal.html#SimpleGraph.posDef_submatrix_lapMatrix_iff), and its [inverse is entrywise nonnegative](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Principal.html#SimpleGraph.inv_submatrix_lapMatrix_apply_nonneg). These are the first steps of the block route to Grone's bound.

### Roadmap coverage

Layers 1, 2, 3 and 4 are done; every milestone they name is proved, including Fiedler's superadditivity of `a(G)`. Layer 6 is partial. Fiedler's theorem (6.1) and the strong nodal domain theorem (6.2) are proved, but the weak nodal domain theorem (6.3) is not, and no weak nodal domains are defined. Layer 5 is partial only in its groundwork: the principal-submatrix lemmas its route needs are in, but Grone's bound (5.1) is not. Layers 7, 8 and 9 are untouched. The tree holds no Kirchhoff index formula, no signless bottom or bipartiteness ratio, and no Bai's theorem.

## The frontier

- **The weak nodal domain theorem (6.3)** — define weak nodal domains and show that a connected graph has at most `1 + #{νᵢ < θ}` of them. It reuses the remainder computation behind 6.2.
- **Grone's degree bound (5.1)** — the inequality `h + Σ_{z ∈ Z} d(z) ≤ ν₁ + ⋯ + νₘ` remains. The block lemmas are in place. Still needed are the reduction to a connected graph, the Schur-complement factorisation `L = M Mᵀ`, the Ky Fan trace step, and the bound `tr(B⁻¹ D_Z) ≥ h`.
- **The Kirchhoff index formula (7.1)** — an [effective resistance](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.html#TauCeti.ElectricalNetwork.effResistance) already exists in the tree. What remains is the unit network of a graph and the identity `Σ_a Σ_z R(a ↔ z) = 2n Σ 1/νᵢ` for a connected graph.
- **The dual Cheeger inequality (8.1, 8.2)** — both `σ(G)` and `β(G)` still need defining, and then `σ/2 ≤ β ≤ √(2σ)` must be proved. The [signless Laplacian](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless/Basic.html#SimpleGraph.signlessLapMatrix) is already available.
- **Bai's theorem (9.1)** — the Grone–Merris inequality bounding partial eigenvalue sums by the conjugate degree sequence. It is the longest proof in the roadmap, and nothing for it has landed.
