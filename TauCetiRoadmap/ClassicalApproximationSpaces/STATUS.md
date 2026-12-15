<!--tauceti-status:v1 {"roadmap":"ClassicalApproximationSpaces","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Part A","remaining":"CA-A04 derivative bounds, CA-A07 K-functional, CA-A08 interval/cube moduli, CA-A09–A10 Whitney's inequality","state":"partial"},{"id":"Part B","state":"untouched"},{"id":"Part C","state":"untouched"},{"id":"Part D","state":"untouched"},{"id":"Part E","state":"untouched"}],"readme_sha":"49fd395d0f6216778bdb8e22bf4a33febc767216d65aebfd0143348aacf8032a","roadmap":"ClassicalApproximationSpaces","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: ClassicalApproximationSpaces

This file documents the status of the ClassicalApproximationSpaces roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Milestone A1 of Part A is done on `ℝ^d` and on the torus, for every `0 < p ≤ ∞`. This covers the modulus of smoothness and its elementary properties, Marchaud's inequality, and the equivalence of orders together with the integral form (CA-A01–CA-A03, CA-A05, CA-A06). The derivative bound and the K-functional are still missing. Milestone A2, with moduli on intervals and cubes and Whitney's inequality, has not been started, and neither have Parts B–E.

### Named results

- **Marchaud's inequality** — for `1 ≤ k ≤ r`, `ρ = min(1, p)` and `f ∈ L_p`, `ω_k(f, t)_p^ρ ≤ C t^{kρ} ∫_t^∞ (u^{−k} ω_r(f, u)_p)^ρ du/u` under any translation-invariant measure ([`modulusOfSmoothness_rpow_min_le_lintegral_Ioi`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness/Marchaud.html#MeasureTheory.Measure.modulusOfSmoothness_rpow_min_le_lintegral_Ioi)). A companion form integrates over `(t, 1]` and adds a `‖f‖_p^ρ` term, as the torus requires ([`modulusOfSmoothness_rpow_min_le_lintegral_Ioc`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness/Marchaud.html#MeasureTheory.Measure.modulusOfSmoothness_rpow_min_le_lintegral_Ioc)).
- **Equivalence of orders** — for `k ≤ r` and `s < k`, the quasi-norms `‖f‖_p + ‖(2^{ns} ω_k(f, 2^{−n})_p)_n‖_{ℓ_q}` for `ω_k` and for `ω_r` are equivalent for all `0 < p, q ≤ ∞` ([`exists_eLpNorm_add_eLpNorm_two_rpow_mul_modulusOfSmoothness_le_mul_and_le_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness/EquivalentOrders.html#MeasureTheory.Measure.exists_eLpNorm_add_eLpNorm_two_rpow_mul_modulusOfSmoothness_le_mul_and_le_mul)).
- **The integral form of the Besov quasi-norm** — the dyadic quasi-norm is equivalent to `‖f‖_p + ‖t^{−s} ω_r(f, t)_p‖_{L_q((0, 1], dt/t)}` for every order, smoothness and pair of exponents ([`exists_eLpNorm_add_eLpNorm_two_rpow_mul_modulusOfSmoothness_le_mul_and_le_mul_multHaar`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness/EquivalentOrders.html#MeasureTheory.Measure.exists_eLpNorm_add_eLpNorm_two_rpow_mul_modulusOfSmoothness_le_mul_and_le_mul_multHaar)).
- **The dilation bound** — `ω_r(f, λt)_p ≤ r^{(1/p − 1)_+} (1 + λ)^{r + (1/p − 1)_+} ω_r(f, t)_p`, on real normed spaces ([`modulusOfSmoothness_mul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness.html#MeasureTheory.Measure.modulusOfSmoothness_mul_le)) and on the torus ([`modulusOfSmoothness_mul_le_unitAddTorus`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness.html#MeasureTheory.Measure.modulusOfSmoothness_mul_le_unitAddTorus)).
- **Vanishing of the modulus** — for `p < ∞` and `f ∈ L_p`, `ω_r(f, t)_p → 0` as `t → 0`, including the quasi-normed range `p < 1` ([`tendsto_modulusOfSmoothness_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness.html#MeasureTheory.Measure.tendsto_modulusOfSmoothness_zero)).

### Notable definitions and infrastructure

- **The modulus of smoothness** ([`modulusOfSmoothness`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness.html#MeasureTheory.Measure.modulusOfSmoothness)) is defined in `ℝ≥0∞` on any normed additive group with a measure, so a single definition serves `ℝ^d` and the torus. Every Jackson and inverse inequality in Parts C–E will be measured against it.
- **The ρ-triangle inequality for `L_p`** ([`eLpNorm_add_rpow_min_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/LpSeminorm/TriangleInequality.html#TauCeti.eLpNorm_add_rpow_min_le)), `‖f + g‖_p^ρ ≤ ‖f‖_p^ρ + ‖g‖_p^ρ`, underlies every estimate for `p < 1`.
- **Dyadic samples against `L_q(dt/t)`** ([`Monotone.eLpNorm_rpow_neg_mul_multHaar_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SumIntegralComparisons/Dyadic/MultHaar.html#Monotone.eLpNorm_rpow_neg_mul_multHaar_le)) compares the `ℓ_q` norm of the dyadic samples of a monotone function with its continuous norm, in both directions. The interval and cube moduli will need this comparison again.

### Roadmap coverage

**Part A** is partial. In Milestone A1, translations and differences, the modulus with its elementary properties, Marchaud's inequality and equivalent orders are done (CA-A01–CA-A03, CA-A05, CA-A06). Searching the index found no derivative bound `ω_r(f, t)_p ≤ t^r ‖∇^r f‖_p` (CA-A04), no Johnen–Scherer K-functional (CA-A07), and no check that `ω_1` at `p = ∞` recovers the modulus of continuity. Milestone A2 (CA-A08–CA-A10) is untouched: there is no interval or cube modulus and no Whitney inequality. **Parts B, C, D and E** are untouched. The index has no Peetre maximal function, no full-range Besov quasi-norm, no trigonometric or band-limited scheme and no dyadic spline space.

## The frontier

- **Moduli on intervals and cubes (CA-A08)**: define the interval modulus and the isotropic and coordinate moduli on `[0, 1]^d`, then redo CA-A03, CA-A05 and CA-A06 there. All of its prerequisites are now proved, and it is the gateway to Whitney's inequality and to Part E.
- **Whitney's inequality (CA-A09, CA-A10)**: the polynomial approximation bound on intervals and cubes for every `0 < p ≤ ∞`, and the averaged form for `p ≤ 1` that adds up over dyadic partitions. Both wait on CA-A08.
- **Derivative bounds (CA-A04)**: `ω_r(f, t)_p ≤ t^r ‖∇^r f‖_p` for `1 ≤ p ≤ ∞` and `f ∈ W^r_p`, on `ℝ^d` and periodically on the torus, using Tau Ceti's `Wkp`.
- **The K-functional of `(L_p, W^r_p)` (CA-A07)**: the Johnen–Scherer equivalence for `p ≥ 1`, which needs CA-A04 and AS-B01. For `r = 1` and `p < ∞`, Tau Ceti already [bounds the K-functional of `(L^p, W^{1,p})` by an averaged translation modulus](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/GraphStep/RealInterpolation.html#TauCeti.CompatibleCouple.exists_kFunctional_lpWeakDerivStep_le_setAverage), a possible starting point.
- **Part B foundations (CA-B01–CA-B03)**: the `r = ∞` case of the vector-valued maximal inequality, whose `r < ∞` cases Tau Ceti supplies ([`lintegral_tsum_maximalFunction_rpow_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction.html#TauCeti.lintegral_tsum_maximalFunction_rpow_le) and its companions), then Peetre's maximal function and Nikolskii's inequality below `1`. None of these depend on Part A.
