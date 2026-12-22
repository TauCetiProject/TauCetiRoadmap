<!--tauceti-status:v1 {"roadmap":"CompressedSensingRecovery","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"only restatements: the 4/√41 theorem with hypothesis δ₂ₛ \u003c 4/√41 (proved for the RIP form) and scalar square-root lifting (proved in vector form)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the equality case of the Welch bound: equality exactly for equiangular tight frames (5.3)","state":"partial"},{"id":"Layer 6","remaining":"the ℓ¹ ball in ℓᵖ, the s log(N/s) measurement lower bound, and the two-sided Gelfand width bounds for the ℓ¹ ball (6.3–6.6)","state":"partial"}],"readme_sha":"0ef99360110c67343609e520e6630fd8f4df19af75abd2c8c4e2acf549d88f5c","roadmap":"CompressedSensingRecovery","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: CompressedSensingRecovery

This file documents the status of the CompressedSensingRecovery roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the null space properties, the ℓ¹ and ℓᵖ error bounds, and Stechkin's bound. Layer 3 is done in substance and lacks only two restatements in the roadmap's exact form. Layer 5, on coherence, is done apart from the equality case of the Welch bound, and it now includes recovery by orthogonal matching pursuit and by basis pursuit. Gelfand widths (Layer 6) have their definitions and the comparison with recovery, but not the ℓ¹-ball bounds. The random-matrix layer (Layer 4) has not begun.

### Named results

- **Robustness in ℓᵖ**: assume the ℓ²-robust null space property of order s ≥ 1. Then every feasible ℓ¹ minimiser has ℓᵖ error at most 2C·s^(1/p − 1)σ_s(x)₁ + 2D·s^(1/p − 1/2)η, for every 1 ≤ p ≤ 2 and with Foucart–Rauhut's constants ([`Matrix.lpNorm_sub_le_of_isMinOn`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/Robust/Basic.html#Matrix.lpNorm_sub_le_of_isMinOn)).
- **The 4/√41 theorem with explicit constants**: the restricted isometry property of order 2s with constant δ gives the ℓ²-robust null space property with ρ = 4δ/(4√(1 − δ²) − δ), and ρ < 1 exactly when δ < 4/√41 ([`Matrix.HasRIP.hasRobustNullspace`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/Robust/Basic.html#Matrix.HasRIP.hasRobustNullspace)).
- **Orthogonal matching pursuit under the coherence condition**: suppose the columns are unit vectors and μ₁(s) + μ₁(s − 1) < 1. Then every run of s steps of OMP from the measurements of an s-sparse vector reaches that vector, whichever way ties are broken (Foucart–Rauhut, Theorem 5.14; [`Matrix.exists_le_eq_of_isOMPRun_of_coherenceFunction`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/CoherenceMatchingPursuit.html#Matrix.exists_le_eq_of_isOMPRun_of_coherenceFunction)).
- **Basis pursuit under the coherence condition**: under the same hypothesis, every s-sparse vector is the unique basis pursuit solution for its measurements (Foucart–Rauhut, Theorem 5.15; [`Matrix.isBasisPursuitSolution_iff_of_coherenceFunction`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/CoherenceNullspace.html#Matrix.isBasisPursuitSolution_iff_of_coherenceFunction)).
- **Widths versus recovery**: take a symmetric set K with K + K ⊆ aK. The best worst-case error of m linear measurements then lies between the Gelfand m-width and a times it ([`TauCeti.gelfandWidth_le_compressiveWidth`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/GelfandWidth.html#TauCeti.gelfandWidth_le_compressiveWidth), [`TauCeti.compressiveWidth_le_mul_gelfandWidth`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/GelfandWidth.html#TauCeti.compressiveWidth_le_mul_gelfandWidth)).

### Notable definitions and infrastructure

- **The restricted isometry constant** δ_s is the largest deviation from the identity of the Gram matrix of at most s columns. Both the coherence bounds and the planned random-matrix estimates are stated for this quantity ([`Matrix.restrictedIsometryConstant`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/RestrictedIsometry.html#Matrix.restrictedIsometryConstant)).
- **The ℓ¹-coherence function** μ₁(s) is the largest sum of inner products between one column and at most s others. All of Layer 5's deterministic recovery conditions are phrased in terms of it ([`Matrix.coherenceFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Coherence.html#Matrix.coherenceFunction)).
- **An OMP run** is a relation, not an algorithm: it allows any maximally correlated column and any supported least-squares solution at each step, so the recovery theorems hold under every tie-breaking rule ([`Matrix.IsOMPRun`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/MatchingPursuit.html#Matrix.IsOMPRun)).

### Roadmap coverage

Layers 1 and 2 are done.

Layer 3 is partial only in form. Square-root lifting is proved as a bound on truncated vectors ([`EuclideanSpace.norm_toLp_indicator_le_div_sqrt_add`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Euclidean/Sparsity.html#EuclideanSpace.norm_toLp_indicator_le_div_sqrt_add)), not as the scalar lemma for nonincreasing sequences. The 4/√41 theorem is stated for the restricted isometry property, not for δ₂ₛ.

Layer 5 is done except 5.3's equality case. The tree has coherence, μ ≤ μ₁(s) ≤ sμ, and the [Welch bound](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Coherence.html#Matrix.welch_bound). It also has [δ₁ = 0, δ₂ = μ and δ_s ≤ μ₁(s − 1)](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/RestrictedIsometry/Coherence.html#Matrix.restrictedIsometryConstant_le_coherenceFunction) for unit columns, [the OMP recovery condition](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/MatchingPursuit.html#Finset.exists_le_eq_of_isOMPRun) (Proposition 3.5, sufficiency), and the two recovery theorems above. A search found no characterisation of equality in the Welch bound.

Layer 6 is partial. The widths and their comparison (6.1–6.2) are proved. A closed [ℓ¹ unit ball](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/L1Ball.html#TauCeti.l1Ball) exists in a finite real coordinate space, but it is unclear whether it serves as 6.3's ball in ℓᵖ. The measurement lower bound and the two-sided width bounds (6.4–6.6) were not found.

Layer 4 is untouched: the tree has no tail bound for Gaussian singular values and no restricted isometry theorem for random matrices.

## The frontier

- **Closing Layer 3**: restate the 4/√41 theorem with δ₂ₛ(A) < 4/√41 as its hypothesis, and state square-root lifting for nonincreasing nonnegative sequences. Both follow quickly from proved results.
- **The Welch equality case (5.3)**: for N ≥ 2, show that equality holds exactly for equiangular tight frames. Equiangular families are already defined ([`TauCeti.IsEquiangular`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Equiangular/Basic.html#TauCeti.IsEquiangular)).
- **The measurement lower bound (6.3–6.5)**: fix the ℓ¹ ball as a subset of ℓᵖ, then prove m ≥ s log(N/(5s))/log 9 for exact ℓ¹ recovery and derive the lower bound for Gelfand widths. Two ingredients exist: a [sparse Varshamov–Gilbert packing](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/Toolkit/SparsePacking.html#TauCeti.exists_sparse_packing) and the [volumetric packing bound](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/CoveringNumber.html#TauCeti.card_le_of_isSeparated_of_subset_closedBall). Whether its constants suit the route is unclear.
- **Random matrices (Layer 4)**: nothing has started. Next are the singular-value tails of Gaussian matrices (4.2) and restricted isometry from a concentration inequality (4.5), which needs the low-rank approximation roadmap's one-sided Gaussian concentration.
- **The upper width bound (6.6)**: waits on the Gaussian restricted isometry theorem (4.3).
