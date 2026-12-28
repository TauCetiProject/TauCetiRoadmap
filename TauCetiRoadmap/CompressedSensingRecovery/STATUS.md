<!--tauceti-status:v1 {"roadmap":"CompressedSensingRecovery","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"square-root lifting as the scalar lemma for nonincreasing sequences (3.3); it is proved only in vector form","state":"partial"},{"id":"Layer 4","remaining":"the σ_min tail of 4.2, Gaussian restricted isometry (4.3–4.4), and restricted isometry from concentration and for JL entry laws (4.5–4.6)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the upper bound for the Gelfand widths of the ℓ¹ ball (6.6) and the two-sided compressive widths; waits on 4.3","state":"partial"}],"readme_sha":"0ef99360110c67343609e520e6630fd8f4df19af75abd2c8c4e2acf549d88f5c","roadmap":"CompressedSensingRecovery","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: CompressedSensingRecovery

This file documents the status of the CompressedSensingRecovery roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 5 are done: the null space properties, the ℓᵖ error bounds, and the whole coherence theory including the Welch equality case. Layer 3 lacks only square-root lifting in scalar form. The widths layer has everything except the upper bound for the ℓ¹ ball. The random-matrix layer has begun, but it has only the upper tail of the largest Gaussian singular value.

### Named results

- **Robustness in ℓᵖ** — assume the ℓ²-robust null space property of order s ≥ 1. Then every feasible ℓ¹ minimiser has ℓᵖ error at most 2C·s^(1/p − 1)σ_s(x)₁ + 2D·s^(1/p − 1/2)η, for every 1 ≤ p ≤ 2 ([`Matrix.lpNorm_sub_le_of_isMinOn`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/Robust/Basic.html#Matrix.lpNorm_sub_le_of_isMinOn)).
- **The 4/√41 theorem** — a restricted isometry constant δ₂ₛ below 4/√41 gives the ℓ²-robust null space property of order s with explicit ρ < 1 and τ, and with them exact and stable recovery by basis pursuit ([`Matrix.hasRobustNullspace_of_restrictedIsometryConstant_lt`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/Robust/Basic.html#Matrix.hasRobustNullspace_of_restrictedIsometryConstant_lt)).
- **Orthogonal matching pursuit under the coherence condition** — for unit columns with μ₁(s) + μ₁(s − 1) < 1, every run of s steps of OMP from the measurements of an s-sparse vector reaches it, whichever way ties are broken (Foucart–Rauhut, Theorem 5.14; [`Matrix.exists_le_eq_of_isOMPRun_of_coherenceFunction`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/CoherenceMatchingPursuit.html#Matrix.exists_le_eq_of_isOMPRun_of_coherenceFunction)).
- **Equality in the Welch bound** — for at least two unit columns, the coherence attains μ² = (N − m)/(m(N − 1)) exactly when the columns form an equiangular tight frame ([`Matrix.welch_bound_eq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Coherence.html#Matrix.welch_bound_eq_iff)).
- **Measurements needed for exact ℓ¹ recovery** — if every 2s-sparse vector is a basis pursuit solution, then m ≥ s log(N/(5s))/log 9 ([`Matrix.le_of_forall_isBasisPursuitSolution`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/MeasurementBound.html#Matrix.le_of_forall_isBasisPursuitSolution)). From it comes the lower bound for the Gelfand widths of the ℓ¹ ball, Foucart–Rauhut's Theorem 10.10 ([`PiLp.le_gelfandWidth_l1Ball`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/GelfandWidth/L1Ball/LowerBound.html#PiLp.le_gelfandWidth_l1Ball)).

### Notable definitions and infrastructure

- **The restricted isometry constant** δ_s is the largest deviation from the identity of the Gram matrix of at most s columns. The coherence bounds and the 4/√41 theorem are stated for it, and the random-matrix theorems will be too ([`Matrix.restrictedIsometryConstant`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/RestrictedIsometry.html#Matrix.restrictedIsometryConstant)).
- **The ℓ¹ ball in ℓᵖ** is the set of vectors whose absolute coordinates sum to at most 1, carried by the ℓᵖ norm. Its Gelfand widths are identified with the [Gelfand numbers of the inclusion](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/GelfandWidth/L1Ball/Basic.html#PiLp.gelfandWidth_l1Ball_eq_gelfandNumber), and it is where both width bounds are stated ([`PiLp.l1Ball`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Lp/PiLp/L1/Ball.html#PiLp.l1Ball)).
- **An OMP run** is a relation, not an algorithm. It allows any maximally correlated column and any supported least-squares solution at each step, so the recovery theorems hold under every tie-breaking rule ([`Matrix.IsOMPRun`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/MatchingPursuit.html#Matrix.IsOMPRun)).

### Roadmap coverage

Layers 1, 2 and 5 are done. Layer 5 now includes the Welch bound with its equality case, restricted isometry constants bounded by coherence, and recovery by both OMP and basis pursuit.

Layer 3 is done except square-root lifting (3.3). That result is proved only as a bound on truncated vectors ([`EuclideanSpace.norm_toLp_indicator_le_div_sqrt_add`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Euclidean/Sparsity.html#EuclideanSpace.norm_toLp_indicator_le_div_sqrt_add)). A search found no scalar lemma for nonincreasing sequences. The 4/√41 theorem now has δ₂ₛ < 4/√41 as its hypothesis, and the [explicit stable recovery bounds](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/Robust/Basic.html#Matrix.HasRIP.stable_recovery_of_lt) follow.

Layer 6 is done through 6.5: widths, widths versus recovery, the ℓ¹ ball, the measurement lower bound and the Gelfand width lower bound. The upper bound (6.6) and the two-sided compressive width corollary were not found.

Layer 4 is partial. Of 4.2 it has only the [upper tail of σ_max](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/Ginibre/UpperTail.html#TauCeti.Probability.singularValues_toMatrix_upper_tail), P(σ_max(G/√m) ≥ 1 + √(s/m) + t) ≤ exp(−mt²/2). A search found no lower tail for σ_min and no restricted isometry theorem for Gaussian, concentration-type or Johnson–Lindenstrauss matrices (4.3–4.6).

## The frontier

- **The σ_min tail (4.2, second half)**: prove P(σ_min(G/√m) ≤ 1 − √(s/m) − t) ≤ exp(−mt²/2). By the README's route this is the mirror of the proved upper tail, using the expected smallest singular value from GaussianComparisonInequalities in place of the expected norm.
- **Gaussian restricted isometry (4.3–4.4)**: the explicit tail for δ_s(G/√m) and its simplified form. This needs both halves of 4.2 and a union bound over supports.
- **Restricted isometry from concentration (4.5–4.6)**: the net argument for any random matrix with a concentration inequality, then Gaussian, Rademacher and sparse sign entries via the Johnson–Lindenstrauss supplier. This is independent of 4.2.
- **The upper width bound (6.6)**: d^m(B₁ᴺ, ℓᵖ) ≤ C min(1, log(eN/m)/m)^(1 − 1/p) for 1 ≤ p ≤ 2, and with 6.5 the two-sided compressive widths. This waits on 4.3. The 4/√41 theorem, ℓᵖ robustness and the factor-two comparison it also needs are in place.
- **Scalar square-root lifting (3.3)**: state FR Lemma 6.14 for nonincreasing nonnegative sequences. The proved vector form should give it quickly.
