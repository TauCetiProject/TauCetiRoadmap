<!--tauceti-status:v1 {"roadmap":"CompressedSensingRecovery","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"only restatements: the 4/√41 theorem with hypothesis δ₂ₛ \u003c 4/√41 (proved for the RIP form) and scalar square-root lifting (proved in vector form)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Welch equality case, δ_s ≤ μ₁(s − 1) by Gershgorin, orthogonal matching pursuit and recovery under the coherence condition (5.4–5.7)","state":"partial"},{"id":"Layer 6","remaining":"the ℓ¹ ball in ℓᵖ, the s log(N/s) measurement lower bound, and the two-sided Gelfand width bounds for the ℓ¹ ball (6.3–6.6)","state":"partial"}],"readme_sha":"0ef99360110c67343609e520e6630fd8f4df19af75abd2c8c4e2acf549d88f5c","roadmap":"CompressedSensingRecovery","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: CompressedSensingRecovery

This file documents the status of the CompressedSensingRecovery roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the null space properties, the ℓ¹ and ℓᵖ error bounds, and Stechkin's bound are all proved. Layer 3 is done in substance, and only its last two headlines still need restating in the roadmap's exact form. Coherence (Layer 5) and Gelfand widths (Layer 6) have their definitions and first theorems. The random-matrix layer (Layer 4) has not begun.

### Named results

- **Robust recovery in ℓ¹**: if the robust null space property holds on every support of size at most s and the noise is at most η, every feasible ℓ¹ minimiser is within 2(1 + ρ)/(1 − ρ)·σ_s(x)₁ + 4τη/(1 − ρ) of the true signal (Foucart–Rauhut, Theorem 4.19; [`Matrix.restrictedL1Norm_sub_le_of_hasRobustNullspaceAt`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/Robust/At.html#Matrix.restrictedL1Norm_sub_le_of_hasRobustNullspaceAt)).
- **Robustness in ℓᵖ**: under the ℓ²-robust null space property of order s ≥ 1, the same minimiser has ℓᵖ error at most 2C·s^(1/p − 1)σ_s(x)₁ + 2D·s^(1/p − 1/2)η for every 1 ≤ p ≤ 2, with Foucart–Rauhut's constants C and D ([`Matrix.lpNorm_sub_le_of_isMinOn`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/Robust/Basic.html#Matrix.lpNorm_sub_le_of_isMinOn)).
- **The 4/√41 theorem with explicit constants**: suppose a matrix has the restricted isometry property of order 2s with constant δ. Then it has the ℓ²-robust null space property with ρ = 4δ/(4√(1 − δ²) − δ) and τ = 4√(1 + δ)/(4√(1 − δ²) − δ), and ρ < 1 exactly when δ < 4/√41 ([`Matrix.HasRIP.hasRobustNullspace`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/Robust/Basic.html#Matrix.HasRIP.hasRobustNullspace)).
- **The Welch bound**: N unit columns in 𝕜ᵐ, real or complex, have coherence satisfying μ² ≥ (N − m)/(m(N − 1)) ([`Matrix.welch_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Coherence.html#Matrix.welch_bound)).
- **Widths versus recovery**: for a symmetric set K with K + K ⊆ aK, the best worst-case error of m linear measurements lies between the Gelfand m-width and a times it ([`TauCeti.gelfandWidth_le_compressiveWidth`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/GelfandWidth.html#TauCeti.gelfandWidth_le_compressiveWidth), [`TauCeti.compressiveWidth_le_mul_gelfandWidth`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/GelfandWidth.html#TauCeti.compressiveWidth_le_mul_gelfandWidth)).

### Notable definitions and infrastructure

- **The restricted isometry constant** δ_s is the largest deviation from the identity of the Gram matrix of at most s columns. It is the quantity that the coherence and random-matrix estimates of Layers 4 and 5 bound ([`Matrix.restrictedIsometryConstant`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/RestrictedIsometry.html#Matrix.restrictedIsometryConstant)).
- **The robust null space property on a support** adds the measurement term τ‖Av‖ to the stable property. It is equivalent to a comparison inequality for every −1 ≤ ρ < 1 ([`Matrix.HasRobustNullspaceAt`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/Robust/At.html#Matrix.HasRobustNullspaceAt)).
- **The ℓ¹-coherence function** μ₁(s) is the largest sum of inner products between one column and at most s others. The Gershgorin bound and the recovery conditions of Layer 5 are stated in terms of it ([`Matrix.coherenceFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Coherence.html#Matrix.coherenceFunction)).

### Roadmap coverage

Layers 1 and 2 are done, 1.1 through 2.4.

Layer 3 is partial only in form. Sections 3.1–3.2 are proved. Square-root lifting is proved as a bound on truncated vectors ([`EuclideanSpace.norm_toLp_indicator_le_div_sqrt_add`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Euclidean/Sparsity.html#EuclideanSpace.norm_toLp_indicator_le_div_sqrt_add)) rather than as the scalar lemma for nonincreasing sequences. The explicit 4/√41 theorem is stated for the restricted isometry property rather than for δ₂ₛ. Combined with the explicit [stable recovery](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/Robust/Basic.html#Matrix.stable_recovery), it gives the explicit stable recovery headline of 3.4.

Layer 5 is partial. Coherence, the coherence function, μ ≤ μ₁(s) ≤ sμ and the Welch bound are proved. The Welch equality case, restricted isometry from coherence, and orthogonal matching pursuit and basis pursuit under the coherence condition (5.4–5.7) are absent.

Layer 6 is partial. The widths and their comparison (6.1–6.2) are proved. The measurement lower bound and the two-sided bounds for the ℓ¹ ball (6.4–6.6) are absent. A closed [ℓ¹ unit ball](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/L1Ball.html#TauCeti.l1Ball) exists in a finite real coordinate space; whether it serves as the roadmap's ball in ℓᵖ (6.3) is unclear.

Layer 4 is untouched.

## The frontier

- **Closing Layer 3**: restate the 4/√41 theorem with δ₂ₛ(A) < 4/√41 as its hypothesis, and state square-root lifting for nonincreasing nonnegative sequences. Both follow quickly from proved results.
- **Restricted isometry from coherence (5.4)**: prove δ₁ = 0, δ₂ = μ and δ_s ≤ μ₁(s − 1) for unit columns by Gershgorin's theorem.
- **Orthogonal matching pursuit and the coherence condition (5.5–5.7)**: define an OMP run, prove its recovery condition, and derive recovery by OMP and by basis pursuit when μ₁(s) + μ₁(s − 1) < 1. The Welch equality case (5.3) also remains.
- **The measurement lower bound (6.3–6.5)**: fix the ℓ¹ ball as a subset of ℓᵖ, prove m ≥ s log(N/(5s))/log 9 for exact ℓ¹ recovery, and derive the lower bound for the Gelfand widths of the ℓ¹ ball. It needs the high-dimensional statistics supplier's sparse packing.
- **Random matrices (Layer 4) and the upper width bound (6.6)**: nothing has started. The work needs Gaussian concentration from the low-rank approximation roadmap and the Gaussian-comparison and Johnson–Lindenstrauss suppliers.
