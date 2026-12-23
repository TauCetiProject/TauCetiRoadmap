<!--tauceti-status:v1 {"roadmap":"ClassicalApproximationSpaces","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Part A","remaining":"CA-A04 on the torus, CA-A07 K-functional, CA-A08 Marchaud/equivalent orders on intervals and cube moduli, CA-A09–A10 Whitney's inequality","state":"partial"},{"id":"Part B","remaining":"CA-B02–B04 Nikolskii below 1, Peetre maximal function, multipliers; Milestone B2 Besov formula in the full range","state":"partial"},{"id":"Part C","state":"untouched"},{"id":"Part D","state":"untouched"},{"id":"Part E","state":"untouched"}],"readme_sha":"49fd395d0f6216778bdb8e22bf4a33febc767216d65aebfd0143348aacf8032a","roadmap":"ClassicalApproximationSpaces","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: ClassicalApproximationSpaces

This file documents the status of the ClassicalApproximationSpaces roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Milestone A1 of Part A is done on `ℝ^d` for every `0 < p ≤ ∞`, except for the K-functional. The derivative bound is still missing on the torus. Milestone A2 has started with the interval modulus and its elementary properties. Part B has its first result, the Fefferman–Stein inequality, and Parts C, D and E have not begun.

### Named results

- **Marchaud's inequality** — for `1 ≤ k ≤ r`, `ρ = min(1, p)` and `f ∈ L_p`, `ω_k(f, t)_p^ρ ≤ C t^{kρ} ∫_t^∞ (u^{−k} ω_r(f, u)_p)^ρ du/u` under any translation-invariant measure ([`modulusOfSmoothness_rpow_min_le_lintegral_Ioi`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness/Marchaud.html#MeasureTheory.Measure.modulusOfSmoothness_rpow_min_le_lintegral_Ioi)). A companion form for the torus integrates over `(t, 1]` and adds a `‖f‖_p^ρ` term ([`modulusOfSmoothness_rpow_min_le_lintegral_Ioc`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness/Marchaud.html#MeasureTheory.Measure.modulusOfSmoothness_rpow_min_le_lintegral_Ioc)).
- **Equivalence of orders and the integral form** — for `k ≤ r` and `s < k`, the dyadic Besov quasi-norms built from `ω_k` and from `ω_r` are equivalent for all `0 < p, q ≤ ∞` ([`exists_eLpNorm_add_eLpNorm_two_rpow_mul_modulusOfSmoothness_le_mul_and_le_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness/EquivalentOrders.html#MeasureTheory.Measure.exists_eLpNorm_add_eLpNorm_two_rpow_mul_modulusOfSmoothness_le_mul_and_le_mul)). Each is also equivalent to its continuous form over `L_q((0, 1], dt/t)` ([`…_multHaar`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness/EquivalentOrders.html#MeasureTheory.Measure.exists_eLpNorm_add_eLpNorm_two_rpow_mul_modulusOfSmoothness_le_mul_and_le_mul_multHaar)).
- **The Sobolev bound for the modulus** — `ω_r(f, t)_p ≤ t^r ‖D‖_p` on the whole space when `D` gives the repeated weak directional derivatives of `f` ([`MemWkp.modulusOfSmoothness_le`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness/Sobolev.html#TauCeti.MemWkp.modulusOfSmoothness_le)). A form in terms of the highest gradient of a `Wkp` function is also proved ([`Wkp.modulusOfSmoothness_value_le`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness/Sobolev.html#TauCeti.Wkp.modulusOfSmoothness_value_le)).
- **The Fefferman–Stein maximal inequality** — `‖(∑_j (M f_j)^r)^{1/r}‖_p ≤ C ‖(∑_j |f_j|^r)^{1/r}‖_p` for `1 < p < ∞` and `1 < r ≤ ∞`, as one theorem ([`eLpNorm_count_maximalFunction_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/MixedNorm.html#MeasureTheory.Measure.eLpNorm_count_maximalFunction_le)).
- **The dilation bound** — `ω_r(f, λt)_p ≤ r^{(1/p − 1)_+} (1 + λ)^{r + (1/p − 1)_+} ω_r(f, t)_p`, on real normed spaces and on the torus ([`modulusOfSmoothness_mul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness.html#MeasureTheory.Measure.modulusOfSmoothness_mul_le)).

### Notable definitions and infrastructure

- **The modulus of smoothness** ([`modulusOfSmoothness`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness.html#MeasureTheory.Measure.modulusOfSmoothness)) is defined in `ℝ≥0∞` on any normed additive group with a measure, so a single definition serves `ℝ^d` and the torus.
- **The interval modulus** ([`intervalModulus`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness/Interval.html#TauCeti.intervalModulus)) measures `Δ_h^r f` on `[a, b − rh]` and is bounded by the modulus on `ℝ` of `f` and of its extension by zero. It is the object that Whitney's inequality and the spline theory of Part E are stated for.
- **The ρ-triangle inequality for `L_p`** ([`eLpNorm_add_rpow_min_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/LpSeminorm/TriangleInequality.html#TauCeti.eLpNorm_add_rpow_min_le)) underlies every estimate for `p < 1`.

### Roadmap coverage

**Part A** is partial. CA-A01–CA-A03, CA-A05 and CA-A06 are done on `ℝ^d` and the torus. CA-A04 is done on the whole space, but a search found no periodic version on the torus. Searching the index also found no Johnen–Scherer K-functional (CA-A07) and no check that `ω_1` at `p = ∞` is the modulus of continuity. For CA-A08 the interval modulus has the elementary properties apart from the real dilation bound. Marchaud's inequality and equivalent orders on intervals are not there, and neither are the isotropic and coordinate moduli on the cube. Whitney's inequality (CA-A09, CA-A10) is untouched. **Part B** is partial: CA-B01 is done, but there is no Nikolskii inequality below `1`, no Peetre maximal function and no full-range Besov quasi-norm. **Parts C, D and E** are untouched: the index has no trigonometric or band-limited scheme of the roadmap's kind and no dyadic spline space.

## The frontier

- **Interval moduli, continued (CA-A08)**: Marchaud's inequality with the added `‖f‖_p` term, the equivalence of orders and the real dilation bound for `intervalModulus`. After that come the isotropic and coordinate moduli on `[0, 1]^d` and their comparison `ω^{(i)}_1 ≤ ω^iso_1`, `(ω^iso_1)^ρ ≤ ∑_i (ω^{(i)}_1)^ρ`.
- **Whitney's inequality (CA-A09, CA-A10)**: polynomial approximation on intervals and cubes for every `0 < p ≤ ∞`, and the averaged form for `p ≤ 1`. Both need the interval modulus, which now exists.
- **Peetre's maximal function and Nikolskii below `1` (CA-B02, CA-B03)**: with CA-B01 in place, the pointwise bound `g*_{R,a} ≤ C (M|g|^r)^{1/r}` and its vector-valued form are the next step. Nikolskii's inequality for `p < 1` follows from them.
- **The K-functional of `(L_p, W^r_p)` (CA-A07)**: the Johnen–Scherer equivalence for `p ≥ 1`. The whole-space derivative bound it needs is now proved. For `r = 1`, Tau Ceti already [bounds the K-functional of `(L^p, W^{1,p})` by an averaged translation modulus](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/GraphStep/RealInterpolation.html#TauCeti.CompatibleCouple.exists_kFunctional_lpWeakDerivStep_le_setAverage).
- **The periodic derivative bound (CA-A04 on `𝕋^d`)**: `ω_r(f, t)_p ≤ t^r ‖∇^r f‖_p` for periodic `f` with weak derivatives of order `r` in `L_p`.
