<!--tauceti-status:v1 {"roadmap":"CharacteristicPolynomialsAndStarComplements","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"elementary edge sets with their component and cycle counts (1.1); Harary's determinant formula and Sachs's coefficient theorem (1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the complement formula in terms of main angles (3.2); the resolvent form and the walk generating function are proved","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"ad1b2aa7b6d7475bba705bb4bf0292938c6f9c855a7a6750dbd22f7f5da98eee","roadmap":"CharacteristicPolynomialsAndStarComplements","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: CharacteristicPolynomialsAndStarComplements

This file documents the status of the CharacteristicPolynomialsAndStarComplements roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2 and 4 are done. Layer 4 now includes star sets, reconstruction and the Bell–Rowlinson bound, the bound stated through the rank of `θI - A`. Layer 3 is done except for the main-angle form of the complement formula. Layer 1 has the isolated-vertex recurrence and the first three coefficients, but not elementary edge sets or Harary's and Sachs's formulas.

### Named results

- **The Bell–Rowlinson star complement bound** — for `θ ∉ {0, -1}`, a star complement of order `t` forces `2n ≤ t(t+1)`, unless `θ = 1` and `G` is `K₂` or `2K₂`. It is stated with `t` the rank of `θI - A` ([`SimpleGraph.two_mul_card_le_rank_mul_or_nonempty_iso`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/StarComplementBound.html#SimpleGraph.two_mul_card_le_rank_mul_or_nonempty_iso)).
- **The star-complement identity** — `X` is a star set for `θ` exactly when `θ` is not an eigenvalue of the star complement `C` and `θI - A_X = B(θI - C)⁻¹Bᵀ`. Hence a graph is determined by its star complement and the edges leaving `X` ([`SimpleGraph.isStarSet_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/StarSet.html#SimpleGraph.isStarSet_iff), [`SimpleGraph.adj_eq_of_isStarSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/StarSet.html#SimpleGraph.adj_eq_of_isStarSet)).
- **The sensitivity theorem, graph form** — every induced subgraph of the `d`-cube on `2^{d-1} + 1` vertices has maximum degree at least `√d`, by way of Huang's signing with eigenvalues `±√d` ([`SimpleGraph.sqrt_le_maxDegree_induce_hypercube`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hypercube/Sensitivity.html#SimpleGraph.sqrt_le_maxDegree_induce_hypercube)).
- **The Laplacian spectrum of a join** — for two nonempty graphs it is `0`, `n₁ + n₂`, and each side's Laplacian eigenvalues but one `0`, shifted by the order of the other side ([`SimpleGraph.lapSpectrum_join`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Join.html#SimpleGraph.lapSpectrum_join)).
- **The walk generating function** — `∑ N_h tʰ` is a quotient of the characteristic polynomials of the complement and the graph, evaluated at `-(t+1)/t` and `1/t` ([`SimpleGraph.hasSum_walkCount_mul_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Charpoly/Complement.html#SimpleGraph.hasSum_walkCount_mul_pow)).

### Notable definitions and infrastructure

- **Star sets** — [`SimpleGraph.IsStarSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/StarSet.html#SimpleGraph.IsStarSet) is condition (iii) of [CRS, Proposition 5.1.1]. Star sets [exist for every real `θ`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/StarSet.html#SimpleGraph.exists_isStarSet). The construction uses [a nonsingular principal submatrix of a symmetric matrix whose order is the rank](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Symmetric/PrincipalRank.html#Matrix.IsSymm.exists_card_eq_rank_isUnit_det_submatrix).
- **The join and the tensor product** — [`SimpleGraph.join`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Join.html#SimpleGraph.join) and [`SimpleGraph.tensorProd`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/TensorProduct.html#SimpleGraph.tensorProd) carry the operation spectra of 3.1. The tensor product's [spectrum](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/TensorProduct.html#SimpleGraph.adjSpectrum_tensorProd) is the multiset of pairwise products.
- **The complement through the resolvent** — [`p_Ḡ(-z-1)`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Charpoly/Complement.html#SimpleGraph.neg_one_pow_mul_eval_charpoly_adjMatrix_compl) is given off the spectrum by `p_G(z)` and the sum of the entries of the resolvent. It is the step before the main-angle form.

### Roadmap coverage

**Layer 2 is done.** It covers the nullity and the [determinant of a forest](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Forest.html#SimpleGraph.IsAcyclic.det_adjMatrix).

**Layer 4 is done.** It includes [tight interlacing](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Interlacing.html#Matrix.IsHermitian.mul_eq_of_isTightInterlacing) (4.1–4.2), all of 4.3 and the sensitivity theorem (4.4). The 4.3 bound is phrased with `rank(θI - A)`, which is the order of a star complement. It is not phrased with an `IsStarSet` hypothesis.

**Layer 3 is partial.** Section 3.1 (tensor product, join) and energy (3.3, e.g. [`energy_bounds`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Energy.html#SimpleGraph.energy_bounds)) are done. So is the walk generating function of 3.2. Only the complement formula in terms of main angles is missing.

**Layer 1 is partial.** The [isolated-vertex recurrence](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Charpoly.html#SimpleGraph.charpoly_adjMatrix_of_degree_eq_zero) (1.3) and the first three coefficients are done. Elementary edge sets (1.1) and Harary's and Sachs's formulas (1.2) are missing.

## The frontier

- **Elementary edge sets (1.1)** — edge degrees, supports, and the component and cycle counts of an elementary edge set. No such declarations for graphs were found in the index.
- **Harary and Sachs (1.2)** — the determinant as a signed sum over spanning elementary subgraphs, and each coefficient as the same sum on `j` vertices. They rest on 1.1. The first three coefficients are already proved directly.
- **The complement through main angles (3.2)** — the resolvent form exists. What remains is rewriting the entry sum of `((t+1)I + A)⁻¹` as `n∑β²/(t+1+θ)`. No main angles were found in the index, so this waits on GraphSpectra 3.9.
- **The star-set form of the Bell–Rowlinson bound** — a short corollary stating `n ≤ t(t+1)/2` for a star complement on `t` vertices. It would use the fact that [multiplicity is the nullity of `θI - A`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum.html#SimpleGraph.count_adjSpectrum_eq_card_sub_rank).
