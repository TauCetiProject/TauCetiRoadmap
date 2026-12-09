<!--tauceti-status:v1 {"roadmap":"MeansMajorizationAndDiscreteInequalities","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"power-mean limits at infinity, log-convexity of moments, quasi-arithmetic means, the logarithmic mean with Lin's bound","state":"partial"},{"id":"Layer 2","remaining":"the equality case of Jensen, Jensen-Steffensen, the Hermite-Hadamard equality cases","state":"partial"},{"id":"Layer 3","remaining":"Gruss, reverse Minkowski, generalized Holder and the Holder and Minkowski equality cases","state":"partial"},{"id":"Layer 4","remaining":"the T-transform decomposition, Tomic-Weyl and doubly substochastic matrices, doubly stochastic contraction of seminorms","state":"partial"},{"id":"Layer 5","remaining":"Schur-convexity and Schur-Ostrowski, Muirhead's theorem, Schur-concavity and maximum of entropy","state":"partial"},{"id":"Layer 6","remaining":"the convex order via the stop-loss transform and its identification with majorization of empirical laws","state":"partial"}],"readme_sha":"a8399d10afafebd7f1bc6458fb29bedbe5b61229d31e89f60653fedf0eab08c6","roadmap":"MeansMajorizationAndDiscreteInequalities","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: MeansMajorizationAndDiscreteInequalities

This file documents the status of the MeansMajorizationAndDiscreteInequalities roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of majorization is proved: the definition, Hardy–Littlewood–Pólya, Rado, and Karamata with its converse and equality case. Every one of the six layers has at least one headline target done, and none is complete. Weak-majorization theory, Schur-convexity, Muirhead, entropy and the convex order have not begun, and neither have quasi-arithmetic and logarithmic means.

### Named results

- **The Hardy–Littlewood–Pólya theorem** — a real vector is majorized by `y` exactly when it is the image of `y` under a doubly stochastic matrix ([`majorizes_iff_exists_doublyStochastic`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/HardyLittlewoodPolya.html#TauCeti.majorizes_iff_exists_doublyStochastic)), proved on an arbitrary finite index type.
- **Rado's theorem** — the vectors majorized by `y` are exactly the convex hull of its rearrangements ([`mem_convexHull_range_comp_perm_iff_majorizes`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/HardyLittlewoodPolya.html#TauCeti.mem_convexHull_range_comp_perm_iff_majorizes)).
- **Karamata's inequality and its converse** — if `x ≺ y`, then `∑ φ(xᵢ) ≤ ∑ φ(yᵢ)` for every convex `φ` ([`Majorizes.sum_le_sum_of_convexOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/HardyLittlewoodPolya.html#TauCeti.Majorizes.sum_le_sum_of_convexOn)), and this property characterises majorization ([`majorizes_iff_forall_convexOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/HardyLittlewoodPolya.html#TauCeti.majorizes_iff_forall_convexOn)). For strictly convex `φ`, equality holds only when `x` is a rearrangement of `y` ([`Majorizes.sum_eq_sum_iff_of_strictConvexOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/HardyLittlewoodPolya.html#TauCeti.Majorizes.sum_eq_sum_iff_of_strictConvexOn)).
- **The power-mean inequality** — weighted power means increase with the exponent for all real exponents, and strictly so unless the entries of positive weight agree ([`powerMean_le_powerMean`](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/PowerMean.html#TauCeti.powerMean_le_powerMean), [`powerMean_lt_powerMean_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/PowerMean.html#TauCeti.powerMean_lt_powerMean_iff)).
- **Schur's inequality** — `x^t(x−y)(x−z) + y^t(y−z)(y−x) + z^t(z−x)(z−y) ≥ 0` for positive `x, y, z` and every real `t`, with equality only when `x = y = z` ([`schur_inequality`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Pow/SchurInequality.html#TauCeti.schur_inequality)). A natural-exponent form for nonnegative data covers the cubic case.

### Notable definitions and infrastructure

- **Majorization by largest subset sums** ([`Majorizes`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Majorization.html#TauCeti.Majorizes), [`WeaklyMajorizes`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Majorization.html#TauCeti.WeaklyMajorizes)) needs no order on the index type. Its sorted prefix-sum form and a bridge to Tau Ceti's older weak majorization of sorted tuples connect it to existing material.
- **The weighted power mean** ([`powerMean`](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/PowerMean.html#TauCeti.powerMean)) uses the geometric mean at exponent zero and is continuous in the exponent. It is the object that the quasi-arithmetic and logarithmic-mean targets compare against.

### Roadmap coverage

All six layers are partial. In Layer 1, power means are done apart from their limits at ±∞, while the log-convexity of moments, quasi-arithmetic means and the logarithmic mean are untouched. In Layer 2, Hermite–Hadamard (without its equality cases) and Kantorovich (with finite form and sharpness) are done, and the equality case of Jensen and Jensen–Steffensen are untouched. In Layer 3, weighted Chebyshev and Bergström's equality case are done, while Grüss, reverse Minkowski and the extended Hölder and Minkowski results are untouched. In Layer 4, sections 4.1 and 4.3 are complete and 4.2 lacks only the T-transform decomposition; Tomić–Weyl, doubly substochastic matrices and the doubly stochastic contraction of seminorms (4.4 and 4.5) are untouched. In Layer 5, only Schur's inequality (5.3) is done. In Layer 6, only the log-sum inequality with its equality case (6.3) is done.

## The frontier

- **T-transforms** — show that `x ≺ y` exactly when `x` comes from `y` by at most `card ι − 1` T-transforms. Schur–Ostrowski and Muirhead both rely on this, and Hardy–Littlewood–Pólya and Rado are already available to build on.
- **Entropy and Muirhead** — Schur-concavity and the maximum of Shannon entropy should follow from Karamata applied to `t log t`. Muirhead's theorem with its converse also needs Schur-convexity (5.1).
- **Tomić–Weyl and doubly substochastic matrices** — characterise weak majorization by increasing convex functions and by substochastic images, then prove the doubly stochastic contraction of permutation-invariant seminorms.
- **The convex order on ℝ** — define it, characterise it by the stop-loss transform, and identify it with majorization of empirical laws (6.1–6.2).
- **The remaining analytic inequalities** — power-mean limits at ±∞, log-convexity of moments, quasi-arithmetic means, the logarithmic mean with Lin's bound, Jensen's equality case, Jensen–Steffensen, Grüss, reverse Minkowski, and the extended Hölder and Minkowski results.
