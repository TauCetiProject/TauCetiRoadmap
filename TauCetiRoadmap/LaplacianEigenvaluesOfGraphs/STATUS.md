<!--tauceti-status:v1 {"roadmap":"LaplacianEigenvaluesOfGraphs","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the Anderson-Morley bound and the Grone-Merris lower bound by the maximum degree","state":"untouched"},{"id":"Layer 5","remaining":"Grone's degree bound with the component count h","state":"untouched"},{"id":"Layer 6","remaining":"Fiedler's nodal domain theorem (6.1) and the weak nodal domain theorem (6.3)","state":"partial"},{"id":"Layer 7","remaining":"the unit network and the Kirchhoff index formula","state":"untouched"},{"id":"Layer 8","remaining":"the signless bottom, the bipartiteness ratio and the dual Cheeger inequality","state":"untouched"},{"id":"Layer 9","remaining":"Bai's proof of the Grone-Merris inequality","state":"untouched"}],"readme_sha":"6938a4b3aeebdff8c7345262b0cb0d5eaecfaa850a1774feccd22ec9bace7592","roadmap":"LaplacianEigenvaluesOfGraphs","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: LaplacianEigenvaluesOfGraphs

This file documents the status of the LaplacianEigenvaluesOfGraphs roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 3 are done: the sorted Laplacian spectrum, complements and added edges, and both of Fiedler's bounds on the algebraic connectivity. Layer 6 is partial, with only the strong nodal domain theorem in place. Layers 4, 5, 7, 8 and 9 have not begun.

### Named results

- **Fiedler's superadditivity** — for edge-disjoint graphs on one vertex set, `a(G) + a(H) ≤ a(G ⊔ H)` ([`SimpleGraph.algebraicConnectivity_add_le_sup`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/AlgebraicConnectivity.html#SimpleGraph.algebraicConnectivity_add_le_sup)).
- **Fiedler's vertex-cut bound** — if deleting a vertex set `D` leaves a graph that is not connected, then `a(G) ≤ |D|`. This includes the case where nothing is left ([`SimpleGraph.algebraicConnectivity_le_card`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/AlgebraicConnectivity.html#SimpleGraph.algebraicConnectivity_le_card)).
- **The strong nodal domain theorem** (Davies, Leydold and Stadler) — a Laplacian eigenvector for `θ` has at most as many strong nodal domains as there are eigenvalues at most `θ` ([`SimpleGraph.card_strongNodalDomains_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/NodalDomain.html#SimpleGraph.card_strongNodalDomains_le)).
- **The complement formula** — the nonzero Laplacian eigenvalues of `Gᶜ` are `n − νᵢ`, listed in reverse order ([`SimpleGraph.lapEigenvalues_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Complement.html#SimpleGraph.lapEigenvalues_compl)). It follows that `ν₁ = n` exactly when the complement is disconnected ([`SimpleGraph.largestLapEigenvalue_eq_card_iff_not_connected_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Complement.html#SimpleGraph.largestLapEigenvalue_eq_card_iff_not_connected_compl)).
- **Interlacing under added edges** — adding edges lowers no eigenvalue, and adding `r` edges raises none above the eigenvalue `r` places before it ([`SimpleGraph.lapEigenvalues_le_of_add_card_sdiff_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/AddEdges.html#SimpleGraph.lapEigenvalues_le_of_add_card_sdiff_le)).

### Notable definitions and infrastructure

- **Sorted Laplacian eigenvalues and the algebraic connectivity** — [`SimpleGraph.lapEigenvalues`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Eigenvalues.html#SimpleGraph.lapEigenvalues) and [`SimpleGraph.algebraicConnectivity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Eigenvalues.html#SimpleGraph.algebraicConnectivity) fix the single decreasing convention that every later layer is stated in. The [zero-eigenvalue count](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Eigenvalues.html#SimpleGraph.card_lapEigenvalues_eq_zero) ties the multiplicity of `0` to the number of components.
- **The variational form of `a(G)`** — `a(G)` bounds `xᵀLx / xᵀx` from below on vectors orthogonal to the all-ones vector ([`SimpleGraph.algebraicConnectivity_mul_dotProduct_self_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/AlgebraicConnectivity.html#SimpleGraph.algebraicConnectivity_mul_dotProduct_self_le)), and some such vector attains it. Every comparison argument for `a(G)` goes through this.
- **Counting eigenvalues by subspaces, and the product form** — if the quadratic form is at most `θ‖x‖²` on a subspace `W`, then at least `dim W` eigenvalues are at most `θ` ([`Matrix.IsHermitian.finrank_le_card_eigenvalues₀_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Inertia.html#Matrix.IsHermitian.finrank_le_card_eigenvalues₀_le)). This, together with the [Laplacian form of an entrywise product](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/QuadraticForm.html#SimpleGraph.mul_dotProduct_mulVec_lapMatrix_mul), is the machinery that the remaining nodal-domain theorems also need.

### Roadmap coverage

Layers 1, 2 and 3 are done; every milestone they name is proved. Layer 6 is partial: the strong nodal domain theorem (6.2) is proved, but Fiedler's nodal domain theorem (6.1) and the weak nodal domain theorem (6.3) are not. Nothing has landed for Layer 4 (the Anderson–Morley and Grone–Merris bounds on `ν₁`), Layer 5 (Grone's degree bound), Layer 7 (the Kirchhoff index), Layer 8 (the dual Cheeger inequality) or Layer 9 (Bai's theorem).

## The frontier

- **Fiedler's nodal domain theorem (6.1)** — the subgraph induced on `{ψ ≥ t}`, for `θ > 0` and `t ≤ 0`, has at most as many components as there are eigenvalues below `θ`. It is the nearest target. The subspace eigenvalue count is now available. What remains is the block argument on principal submatrices.
- **The weak nodal domain theorem (6.3)** — define weak nodal domains, and show that on a connected graph there are at most one more of them than there are eigenvalues below `θ`. It reuses the remainder computation behind 6.2.
- **The lower bound `Δ + 1 ≤ ν₁` (4.2)** — this is a single quadratic-form comparison with the star at a vertex of maximum degree. It needs only Layer 1 and the variational form of the largest eigenvalue.
- **The Anderson–Morley bound (4.1)** — `ν₁ ≤ d(x) + d(y)` for some edge. The route goes through the signless Laplacian, the unsigned incidence matrix and Gershgorin's theorem.
- **The Kirchhoff index formula (7.1)** — this first needs the network definitions copied from ElectricalNetworksAndRandomWalks. After that, the effective-resistance sum has to be identified with `2n Σ 1/νᵢ`.
