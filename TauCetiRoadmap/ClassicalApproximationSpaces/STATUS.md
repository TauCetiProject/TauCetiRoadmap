<!--tauceti-status:v1 {"roadmap":"ClassicalApproximationSpaces","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Part A","remaining":"CA-A04–CA-A10: derivative bounds, Marchaud, equivalent orders, K-functional, interval/cube moduli, Whitney's inequality","state":"partial"},{"id":"Part B","state":"untouched"},{"id":"Part C","state":"untouched"},{"id":"Part D","state":"untouched"},{"id":"Part E","state":"untouched"}],"readme_sha":"955890777efd9f00c6b7270bd7a69ce5417c8c7ff23ae014a99f78bb4a071d62","roadmap":"ClassicalApproximationSpaces","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: ClassicalApproximationSpaces

This file documents the status of the ClassicalApproximationSpaces roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundation of Part A is done on `ℝ^d` and on the torus. This covers translations and differences, the modulus of smoothness `ω_r(f, t)_p` for every `0 < p ≤ ∞`, and all of its elementary properties (CA-A01–CA-A03). Work has not started on the rest of Part A, from derivative bounds and Marchaud's inequality through to Whitney's inequality, or on Parts B–E.

### Named results

- **The dilation bound** — `ω_r(f, λt)_p ≤ r^{(1/p − 1)_+} (1 + λ)^{r + (1/p − 1)_+} ω_r(f, t)_p` for every `λ ≥ 0` and `r ≠ 0`. It is proved on real normed spaces ([`modulusOfSmoothness_mul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness.html#MeasureTheory.Measure.modulusOfSmoothness_mul_le)) and on the torus ([`modulusOfSmoothness_mul_le_unitAddTorus`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness.html#MeasureTheory.Measure.modulusOfSmoothness_mul_le_unitAddTorus)), together with the integer form `ω_r(f, mt)_p^ρ ≤ m^r ω_r(f, t)_p^ρ` ([`modulusOfSmoothness_mul_rpow_min_le`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness.html#MeasureTheory.Measure.modulusOfSmoothness_mul_rpow_min_le)).
- **Vanishing of the modulus** — for `p < ∞` and `f ∈ L_p`, `ω_r(f, t)_p → 0` as `t → 0`, under a translation-invariant, locally finite, inner regular measure. This holds in the quasi-normed range `p < 1` as well ([`tendsto_modulusOfSmoothness_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness.html#MeasureTheory.Measure.tendsto_modulusOfSmoothness_zero)).
- **ρ-subadditivity of the modulus** — `ω_r(f + g, t)_p^ρ ≤ ω_r(f, t)_p^ρ + ω_r(g, t)_p^ρ` with `ρ = min(1, p)`, which makes each `ω_r(·, t)_p` a `ρ`-seminorm ([`modulusOfSmoothness_add_rpow_min_le`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness.html#MeasureTheory.Measure.modulusOfSmoothness_add_rpow_min_le)).
- **Raising the order** — `ω_{r+k}(f, t)_p^ρ ≤ 2^k ω_r(f, t)_p^ρ`, with the companion bound `ω_r(f, t)_p^ρ ≤ 2^r ‖f‖_p^ρ` ([`modulusOfSmoothness_order_add_rpow_min_le`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness.html#MeasureTheory.Measure.modulusOfSmoothness_order_add_rpow_min_le)).
- **The ρ-triangle inequality for `L_p`** — `‖f + g‖_p^ρ ≤ ‖f‖_p^ρ + ‖g‖_p^ρ` for every exponent, with a version for finite sums. This underlies every quasi-normed estimate here ([`eLpNorm_add_rpow_min_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/LpSeminorm/TriangleInequality.html#TauCeti.eLpNorm_add_rpow_min_le)).

### Notable definitions and infrastructure

- **The modulus of smoothness** ([`modulusOfSmoothness`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/ModulusOfSmoothness.html#MeasureTheory.Measure.modulusOfSmoothness)) is defined in `ℝ≥0∞` on any normed additive group with a measure. The same definition therefore serves `ℝ^d` and the torus, and it is the quantity that every Jackson and inverse inequality in Parts C–E is measured against.
- **Sums of translates with few shifts** ([`eLpNorm_sum_comp_add_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Translation.html#TauCeti.eLpNorm_sum_comp_add_le)) bounds a sum of translates by the number of *distinct* shifts rather than the number of terms. Combined with the expansion of `Δ_{mh}^r` into `m^r` translates of `Δ_h^r` ([`fwdDiff_iter_nsmul_eq_sum`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/ForwardDiff.html#TauCeti.fwdDiff_iter_nsmul_eq_sum)), it gives the sharp `p < 1` constant in the dilation bound.
- **Continuity of translation in `L_p` for every `p < ∞`** ([`MemLp.tendsto_eLpNorm_comp_add_sub`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Translation.html#MeasureTheory.MemLp.tendsto_eLpNorm_comp_add_sub)) extends to the range `p < 1` and is what drives the vanishing of the modulus.

### Roadmap coverage

**Part A** is partial. Milestone A1's first three targets are done: translation invariance, the difference expansion `Δ_{mh} = ∑ τ_{ih} Δ_h`, continuity of translation (CA-A01), the modulus (CA-A02), and its full list of elementary properties including both dilation bounds (CA-A03). The landed declarations do not include CA-A02's check that `ω_1` at `p = ∞` recovers the modulus of continuity. CA-A04–CA-A07 are not started: derivatives, Marchaud's inequality, equivalent orders and the K-functional. Milestone A2 has not been started either: interval and cube moduli and Whitney's inequality in both forms (CA-A08–CA-A10). **Parts B, C, D and E** are untouched: nothing for the full-range Besov formula, trigonometric or band-limited approximation, or splines and steps has landed.

## The frontier

- **Derivative bounds (CA-A04)**: prove `ω_r(f, t)_p ≤ t^r ‖∇^r f‖_p` for `1 ≤ p ≤ ∞` and `f ∈ W^r_p`, on `ℝ^d` and periodically on the torus. This requires Tau Ceti's `Wkp`.
- **Marchaud's inequality (CA-A05)**: bound the lower-order modulus by an integral of the higher-order one in the full range `0 < p ≤ ∞`, with the extra `t^k ‖f‖_p` term on the torus. It rests on CA-A03, now done, and on AS-A02 from ApproximationSpaces. Equivalent orders and the integral form (CA-A06) follow directly.
- **Moduli on intervals and cubes (CA-A08)**: define the interval modulus and the isotropic and coordinate moduli on `[0, 1]^d`, then redo CA-A03, CA-A05 and CA-A06 there. This is the gateway to Whitney's inequality (CA-A09, CA-A10) and to all of Part E.
- **The K-functional of `(L_p, W^r_p)` (CA-A07)**: the Johnen–Scherer equivalence for `p ≥ 1`. It needs CA-A04 together with PDE Layer 1 and AS-B01.
- **Part B foundations (CA-B01–CA-B04)**: the vector-valued maximal inequality, Nikolskii's inequality below `1`, and Peetre's maximal function. These do not depend on Part A and can start in parallel on Tau Ceti's Littlewood–Paley theory and AS-A15.
