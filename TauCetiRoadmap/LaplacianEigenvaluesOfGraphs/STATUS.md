<!--tauceti-status:v1 {"roadmap":"LaplacianEigenvaluesOfGraphs","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"6e087253d9ee62252185ab2223d3d7ca644a48130165a7cd1aa11cc32403536d","roadmap":"LaplacianEigenvaluesOfGraphs","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: LaplacianEigenvaluesOfGraphs

This file documents the status of the LaplacianEigenvaluesOfGraphs roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All nine layers are done. The sorted spectrum, complements and added edges, algebraic connectivity, the largest eigenvalue, Grone's degree bound, the three nodal domain theorems, the Kirchhoff index formula and the dual Cheeger inequality were already proved, and Bai's proof of the Grone–Merris inequality now completes the last layer.

### Named results

- **The Grone–Merris inequality (Bai's theorem)** — for every `t`, `ν₁ + ⋯ + νₜ ≤ d*₁ + ⋯ + d*ₜ`, where `d*ⱼ` is the number of vertices of degree at least `j`. It is proved along Brouwer–Haemers' route through split graphs and the complement ([`SimpleGraph.prefixSum_lapEigenvalues_le_sum_conjDegree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/GroneMerris.html#SimpleGraph.prefixSum_lapEigenvalues_le_sum_conjDegree)). It is also stated as a [majorization of the spectrum by the conjugate degrees](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/GroneMerris.html#SimpleGraph.majorizes_lapEigenvalues_conjDegree).
- **The dual Cheeger inequality** — Trevisan's two-sided bound `σ(G)/2 ≤ β(G) ≤ √(2σ(G))` holds for every finite simple graph. It relates the bottom of the signless Rayleigh quotient to the bipartiteness ratio ([`SimpleGraph.signlessBottom_div_two_le_bipartitenessRatio`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless/DualCheeger.html#SimpleGraph.signlessBottom_div_two_le_bipartitenessRatio)).
- **The Kirchhoff index formula** — on a connected graph on `n` vertices, the effective resistances summed over ordered pairs equal `2n Σ 1/νᵢ` over the nonzero eigenvalues ([`SimpleGraph.sum_effResistance_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Kirchhoff.html#SimpleGraph.sum_effResistance_eq)).
- **Grone's degree bound** — for every vertex set `Z` of size `m`, `h + Σ_{z ∈ Z} d(z) ≤ ν₁ + ⋯ + νₘ`, in the strong Brouwer–Haemers form ([`SimpleGraph.card_add_sum_degree_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/DegreeBound.html#SimpleGraph.card_add_sum_degree_le)). Together with Grone–Merris, it pins the partial eigenvalue sums between degree sums and conjugate degree sums.
- **The weak nodal domain theorem** — on a connected graph, an eigenvector for `θ` has at most `1 + #{νᵢ < θ}` weak nodal domains (Davies, Leydold and Stadler) ([`SimpleGraph.ncard_weakNodalDomains_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/NodalDomain.html#SimpleGraph.ncard_weakNodalDomains_le)). Fiedler's theorem and the strong theorem are also proved.

### Notable definitions and infrastructure

- **Sorted Laplacian eigenvalues** — [`SimpleGraph.lapEigenvalues`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Eigenvalues.html#SimpleGraph.lapEigenvalues) fixes the single decreasing convention in which every layer is stated, from the algebraic connectivity to the partial sums of Layers 5 and 9.
- **Counting eigenvalues by subspaces** — if the quadratic form is at most `θ‖x‖²` on a subspace `W`, then at least `dim W` eigenvalues are at most `θ` ([`Matrix.IsHermitian.finrank_le_card_eigenvalues₀_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Inertia.html#Matrix.IsHermitian.finrank_le_card_eigenvalues₀_le)). The nodal domain theorems rest on these counts, and so do the clique and independent-set bounds used in Bai's proof.
- **Ky Fan's inequality for Hermitian matrices** — the sum of the `k` largest eigenvalues is subadditive ([`Matrix.IsHermitian.prefixSum_eigenvalues₀_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Variational.html#Matrix.IsHermitian.prefixSum_eigenvalues₀_add_le)). This is what lets the Grone–Merris proof delete and add edges while controlling the eigenvalue sum.

### Roadmap coverage

Layers 1 to 9 are done, and every milestone they name is proved. That covers the zero-eigenvalue count and the complement and added-edge formulas, Fiedler's superadditivity and vertex-cut bounds, the [Anderson–Morley bound](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/LargestEigenvalue.html#SimpleGraph.exists_adj_largestLapEigenvalue_le) and `Δ + 1 ≤ ν₁`, Grone's bound, the three nodal domain theorems, the Kirchhoff index formula, the dual Cheeger inequality and the Grone–Merris inequality. The path is worked out as an example for the nodal domain bound. An examples module for Grone–Merris was added alongside Bai's theorem, but the index records no declarations from it. Whether the README's Checks for 9.1 (equality for the star `K_(1,3)`, the values for the path on four vertices) are formalised is not established here.

## The frontier

- **Checks for 9.1** — the roadmap's targets are all met. The one thing left to confirm is whether the star and four-vertex path computations listed under 9.1 are carried out in the examples module. The supplied material does not show its contents.
- **Beyond the roadmap** — the README puts the equality cases of 4.1, 4.2, 5.1 and 9.1 (for instance, equality in Grone–Merris for threshold graphs), the Brouwer conjecture and weighted or normalized Laplacian spectra explicitly outside its scope. Any continuation would need a new roadmap rather than further work here.
