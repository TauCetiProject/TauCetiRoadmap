<!--tauceti-status:v1 {"roadmap":"ColemanIntegration","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer L0","remaining":"function-level disc primitive L0.8, L0.9, ultrametric log series L0.10, residue functional L0.11, log branches and logarithmic primitives L0.13-L0.25","state":"partial"},{"id":"Layer L1","state":"untouched"},{"id":"Layer L2","remaining":"completion element and s-restrictedness for L2.13; every other L2 target, starting with the series L2.1 and L2.2","state":"partial"},{"id":"Layer L3","state":"untouched"}],"readme_sha":"631e531b39acfc2ba23261a106ad3a008cc00152f46f0b6181427b4bf0ddbca1","roadmap":"ColemanIntegration","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: ColemanIntegration

This file documents the status of the ColemanIntegration roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have begun, and both are partial. In Layer L0, the p-adic analysis on discs and annuli, the analytic functions on an open disc, integration on open discs and exactness on annuli are in place. The logarithm branches and the residue functional are not. Layer L2 has the modified polylogarithm `ℓ_k` of L2.13 with its functional equations, but not Coleman's polylogarithms themselves. Coleman integration (L1) and Coleman's formula with the regulators (L3) have not begun.

### Named results

- **The distribution relation for the modified polylogarithm** — for a primitive `d`-th root of unity `ζ` with `p ∤ d`, `Σ_{i<d} ℓ_k(ζ^i z) = d^(1−k) ℓ_k(z^d)` whenever `z^d` lies off the residue disc of 1 ([`TauCeti.sum_modPolylogLimit_pow_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Polylogarithm/Modified.html#TauCeti.sum_modPolylogLimit_pow_mul)).
- **The inversion relation for the modified polylogarithm** — off the residue disc of 1, `ℓ_k(1/z) = (−1)^(k+1) ℓ_k(z)`. This is what extends `ℓ_k` from the closed unit disc to all of `ℙ¹` minus the residue disc of 1 ([`TauCeti.modPolylogLimit_inv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Polylogarithm/Modified.html#TauCeti.modPolylogLimit_inv)).
- **Exactness of differentials on an annulus** — a Laurent series that converges on an open set of radii has a convergent primitive exactly when its `t⁻¹` coefficient vanishes. This is the L0.12 criterion, stated for coefficient families ([`TauCeti.exists_laurentDerivative_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Primitive.html#TauCeti.exists_laurentDerivative_eq_iff)).
- **Termwise integration fails on the closed disc** — if `‖p‖ < 1`, some series restricted at radius 1 has no antiderivative restricted at radius 1, so `d` is not surjective on the Tate algebra ([`TauCeti.exists_isRestricted_not_exists_isRestricted_derivative_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Primitive/Restricted.html#TauCeti.exists_isRestricted_not_exists_isRestricted_derivative_eq)).
- **The identity principle on an open disc** — over a complete ultrametric field, two functions analytic on a whole open disc that agree on a nonempty open subset are equal ([`TauCeti.discAnalytic.eq_of_eqOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DiscAnalytic.html#TauCeti.discAnalytic.eq_of_eqOn)).

### Notable definitions and infrastructure

- [`TauCeti.modPolylogLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Polylogarithm/Modified.html#TauCeti.modPolylogLimit) is the modified polylogarithm, the limit of explicit rational approximants with error at most `p^(−m)` at level `m`. It is the function that L2.15 and the measure-theoretic half of L3 (L3.7–L3.8) are about.
- [`TauCeti.discAnalytic`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DiscAnalytic.html#TauCeti.discAnalytic) is the algebra of functions given on a whole open disc by one power series. The disc primitive of L0.8 and the residue discs of L1 rest on it.
- [`TauCeti.PowerSeries.OnOpenDisc.primitive`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/OpenDisc/Primitive.html#TauCeti.PowerSeries.OnOpenDisc.primitive) is termwise integration as an operator on series convergent on an open disc. With [`PowerSeries.onOpenDisc_derivative_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/OpenDisc/Primitive.html#PowerSeries.onOpenDisc_derivative_iff) it shows that integration does not shrink an open disc of convergence.

### Roadmap coverage

Layer L0 is partial. The following are done:

- the rational series L0.F, and the formal primitive with its laws (L0.2–L0.4);
- the closed-disc counterexample L0.6, apart from the stated divergence at `X = 1`;
- L0.7, apart from packaging the identification with `R⁺`;
- L0.12, in coefficient form.

The radius equality of L0.5, listed as open before, holds in open-disc form. Only the explicit constant `C(r,ρ)` is absent. L0.1 exists only without the dichotomy. For L0.8 the primitive exists and is unique at the series level about the centre ([`TauCeti.PowerSeries.OnOpenDisc.derivative_surjective`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/OpenDisc/Primitive.html#TauCeti.PowerSeries.OnOpenDisc.derivative_surjective)), but the function-level statement with an arbitrary base point is not assembled. Searches found nothing for L0.9, the ultrametric logarithm series L0.10, the residue functional L0.11, or the branches `log_a` and logarithmic primitives L0.13–L0.25. The one exception is a formal Laurent version with a single logarithmic term ([`TauCeti.existsUnique_logLaurentDerivative_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/LocalIndex.html#TauCeti.existsUnique_logLaurentDerivative_eq)). Layer L2 is partial: L2.13 is done apart from the completion element and its restrictedness. The series `Li_k^ser` of L2.1 and everything built on Coleman's polylogarithms have not landed. Layers L1 and L3 are untouched.

## The frontier

- **Finishing L2.13**: `ℓ_k` as an element of the p-adic completion of `ℤ_p[t, (1 − t)⁻¹]`, and the restrictedness over `ℤ_p` of its expansion in `s = t/(1 − t)`.
- **The disc primitive (L0.8)**: the series-level primitive, recentring and the passage from series of radius at least `r` to `discAnalytic` are all in place. What remains is to assemble `existsUnique_primitive_disc` with an arbitrary base point.
- **The logarithm series over ultrametric fields (L0.10)**: radius at least 1 and the expansion of `log(1 + u)` without the `ContinuousSMul ℚ≥0` hypothesis, which fails p-adically. L0.11 (coordinate invariance of the residue), L2.1 (weight one) and L2.14 all need it.
- **The p-adic polylogarithm series (L2.1)**: the function `Li_k^ser` on the open unit disc of `ℂ_p`, with radius exactly 1 and its derivative law. Only the coefficient map of the rational series `q_k` exists. This target does not need L1.
- **Overconvergence of `ℓ_k` (L2.14)**: the series `g_k(v)` with `ℓ_k(z) = g_k(1/(1 − z))`, converging beyond the closed disc. It needs L0.8 and L2.2.
