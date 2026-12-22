<!--tauceti-status:v1 {"roadmap":"MeansMajorizationAndDiscreteInequalities","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the theorem that homogeneous quasi-arithmetic means are power means","state":"partial"},{"id":"Layer 2","remaining":"the equality case of Jensen, the strict case of Jensen-Steffensen, the Hermite-Hadamard equality cases","state":"partial"},{"id":"Layer 3","remaining":"Gruss, and the equality cases of Holder, Minkowski and reverse Minkowski","state":"partial"},{"id":"Layer 4","remaining":"the T-transform decomposition and the doubly stochastic contraction of permutation-invariant seminorms (4.5)","state":"partial"},{"id":"Layer 5","remaining":"Schur-convexity and Schur-Ostrowski, Muirhead's theorem, Schur-concavity and maximum of entropy","state":"partial"},{"id":"Layer 6","remaining":"the convex order via the stop-loss transform and its identification with majorization of empirical laws","state":"partial"}],"readme_sha":"a8399d10afafebd7f1bc6458fb29bedbe5b61229d31e89f60653fedf0eab08c6","roadmap":"MeansMajorizationAndDiscreteInequalities","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: MeansMajorizationAndDiscreteInequalities

This file documents the status of the MeansMajorizationAndDiscreteInequalities roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of majorization is proved. That means Hardy–Littlewood–Pólya, Rado, Karamata with its converse and equality case, and now the full Tomić–Weyl theory of weak majorization. The theory of means is complete except for one theorem. All six layers are still partial: Schur-convexity, Muirhead, entropy and the convex order have not begun, and several equality cases in Layers 2 and 3 are open.

### Named results

- **The Hardy–Littlewood–Pólya theorem**: a real vector is majorized by `y` exactly when it is the image of `y` under a doubly stochastic matrix ([`majorizes_iff_exists_doublyStochastic`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/HardyLittlewoodPolya.html#TauCeti.majorizes_iff_exists_doublyStochastic)). Rado's convex-hull form ([`mem_convexHull_range_comp_perm_iff_majorizes`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/HardyLittlewoodPolya.html#TauCeti.mem_convexHull_range_comp_perm_iff_majorizes)) comes with it.
- **Karamata's inequality and its converse**: majorization is exactly the order under which `∑ φ(xᵢ) ≤ ∑ φ(yᵢ)` for every convex `φ` ([`majorizes_iff_forall_convexOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/HardyLittlewoodPolya.html#TauCeti.majorizes_iff_forall_convexOn)). For strictly convex `φ`, equality holds only at rearrangements.
- **The Tomić–Weyl theorem**: weak majorization is exactly the order tested by increasing convex functions ([`weaklyMajorizes_iff_forall_monotone_convexOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/WeakMajorization.html#TauCeti.weaklyMajorizes_iff_forall_monotone_convexOn)). For nonnegative vectors it is equivalent to being a doubly substochastic image ([`weaklyMajorizes_iff_exists_doublySubstochastic`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/WeakMajorization.html#TauCeti.weaklyMajorizes_iff_exists_doublySubstochastic)).
- **The reverse Minkowski inequality**: for `0 < p ≤ 1`, the `p`-quasi-norms of nonnegative functions are superadditive. This holds with no measurability hypothesis and is proved through a reverse Hölder inequality ([`lintegral_rpow_add_rpow_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/ReverseMinkowski.html#TauCeti.lintegral_rpow_add_rpow_le)).
- **The comparison theorem for quasi-arithmetic means**: `M_φ ≤ M_ψ` for all finite weighted data exactly when `ψ ∘ φ⁻¹` is convex ([`quasiArithMean_le_quasiArithMean_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/QuasiArithmetic.html#TauCeti.quasiArithMean_le_quasiArithMean_iff)). Lin's sharp bound `√(ab) < L(a, b) < M_{1/3}(a, b)` for the logarithmic mean sits beside it.

### Notable definitions and infrastructure

- **Majorization by largest subset sums** ([`Majorizes`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Majorization.html#TauCeti.Majorizes), [`WeaklyMajorizes`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Majorization.html#TauCeti.WeaklyMajorizes)) needs no order on the index type. Its stop-loss form ([`weaklyMajorizes_iff_forall_sum_max_sub_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Majorization.html#TauCeti.weaklyMajorizes_iff_forall_sum_max_sub_le)) is the finite counterpart of the stop-loss characterisation that the convex order will need.
- **The weighted power mean** ([`powerMean`](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/PowerMean.html#TauCeti.powerMean)) is continuous in the exponent through the geometric mean at zero. It is the yardstick for the logarithmic mean and the intended target of the homogeneity theorem.
- **Doubly substochastic matrices** ([`doublySubstochastic`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/WeakMajorization.html#TauCeti.doublySubstochastic)) form a convex set that contains the doubly stochastic matrices and is closed under transposition. They do for weak majorization what doubly stochastic matrices do for majorization.

### Roadmap coverage

All six layers are partial.

- **Layer 1** is done except for the theorem that homogeneous quasi-arithmetic means are power means. The log-convexity of moments (1.2) now holds in its finite form and in its integral form, the latter for nonnegative exponents.
- **Layer 2** has Jensen–Steffensen, Hermite–Hadamard and Kantorovich. It still lacks Jensen's equality case, the strict case of Jensen–Steffensen and the Hermite–Hadamard equality cases.
- **Layer 3** has weighted Chebyshev, Bergström's equality case, generalized Hölder and reverse Minkowski. It still lacks Grüss and the equality cases of Hölder, Minkowski and reverse Minkowski.
- **Layer 4** has 4.1, 4.3 and 4.4 complete. Section 4.2 lacks only the T-transform decomposition, and 4.5, the doubly stochastic contraction, is untouched.
- **Layer 5** has only Schur's inequality (5.3).
- **Layer 6** has only the log-sum inequality with its equality case (6.3).

## The frontier

- **Doubly stochastic contraction (4.5)**: prove `p (D x) ≤ p x` for every permutation-invariant seminorm `p`. A bound on the permutation hull already exists, but only for symmetric gauges, which are also sign-invariant ([`IsSymmetricGauge.apply_le_of_mem_convexHull`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Majorization.html#Seminorm.IsSymmetricGauge.apply_le_of_mem_convexHull)). The general statement should follow from Birkhoff and the triangle inequality.
- **T-transforms**: show that `x ≺ y` exactly when `x` comes from `y` by at most `card ι − 1` T-transforms. A T-transform predicate and a transfer-closure theorem for sorted tuples exist, but the decomposition itself is not stated. Schur–Ostrowski and Muirhead depend on it.
- **Schur-convexity, Muirhead and entropy**: Schur-concavity and the maximum of Shannon entropy should follow from Karamata applied to `t log t`. Muirhead's theorem with its converse also needs Schur-convexity (5.1).
- **The convex order on ℝ**: define it, characterise it by the stop-loss transform, and identify it with majorization of empirical laws (6.1–6.2). The vector stop-loss form above is the discrete model to follow.
- **Equality cases and the homogeneity theorem**: the remaining targets of Layers 1–3 are these:
  - homogeneous quasi-arithmetic means are power means;
  - Jensen's equality case;
  - the strict case of Jensen–Steffensen;
  - the Hermite–Hadamard equality cases;
  - Grüss;
  - the equality cases of Hölder, Minkowski and reverse Minkowski.
