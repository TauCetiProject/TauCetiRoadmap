<!--tauceti-status:v1 {"roadmap":"ColemanIntegration","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer L0","remaining":"L0.9, ultrametric log series L0.10, annulus evaluation L0.A2, residue functional L0.11, log branches and logarithmic primitives L0.14-L0.25","state":"partial"},{"id":"Layer L1","state":"untouched"},{"id":"Layer L2","remaining":"completion element and s-restrictedness for L2.13; the series L2.1, root-of-unity distances L2.2 and everything built on Coleman's polylogarithms","state":"partial"},{"id":"Layer L3","state":"untouched"}],"readme_sha":"24a0343cdcf3eb29d906f2aca9c87277c041419c0af53ab035b5027771fe2729","roadmap":"ColemanIntegration","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: ColemanIntegration

This file documents the status of the ColemanIntegration roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have begun, and both are partial. In Layer L0, the analysis on discs is essentially in place: analytic functions on an open disc, the disc primitive with a chosen base value, and exactness on annuli. The ultrametric logarithm series, the residue functional and the logarithm branches are not. Layer L2 has the modified polylogarithm `ℓ_k` of L2.13 with its functional equations, but not Coleman's polylogarithms themselves. Coleman integration (L1) and Coleman's formula with the regulators (L3) have not begun.

### Named results

- **The disc primitive with a chosen base value** — over a complete field of characteristic zero, a function given by one power series on an open disc has, for any base point `b` in the disc and value `c`, a unique primitive given by one power series on the whole disc with `F(b) = c`. This is L0.8 ([`HasFPowerSeriesOnBall.existsUnique_primitive`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DiscAnalytic.html#HasFPowerSeriesOnBall.existsUnique_primitive)).
- **The distribution relation for the modified polylogarithm** — for a primitive `d`-th root of unity `ζ` with `p ∤ d`, `Σ_{i<d} ℓ_k(ζ^i z) = d^(1−k) ℓ_k(z^d)` whenever `z^d` lies off the residue disc of 1 ([`TauCeti.sum_modPolylogLimit_pow_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Polylogarithm/Modified.html#TauCeti.sum_modPolylogLimit_pow_mul)).
- **The inversion relation for the modified polylogarithm** — off the residue disc of 1, `ℓ_k(1/z) = (−1)^(k+1) ℓ_k(z)`. ([`TauCeti.modPolylogLimit_inv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Polylogarithm/Modified.html#TauCeti.modPolylogLimit_inv)).
- **Exactness of differentials on an annulus** — a Laurent series that converges on an open set of radii has a convergent primitive exactly when its `t⁻¹` coefficient vanishes. This is L0.12 in coefficient form ([`TauCeti.exists_laurentDerivative_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Primitive.html#TauCeti.exists_laurentDerivative_eq_iff)).
- **Termwise integration fails on the closed disc** — if `‖p‖ < 1`, some series restricted at radius 1 has no antiderivative restricted at radius 1, so `d` is not surjective on the Tate algebra ([`TauCeti.exists_isRestricted_not_exists_isRestricted_derivative_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Primitive/Restricted.html#TauCeti.exists_isRestricted_not_exists_isRestricted_derivative_eq)).

### Notable definitions and infrastructure

- [`TauCeti.modPolylogLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Polylogarithm/Modified.html#TauCeti.modPolylogLimit) is the modified polylogarithm. It is the limit of explicit rational approximants, with error at most `p^(−m)` at level `m`. L2.15 and the measure-theoretic half of L3 (L3.7–L3.8) are about this function.
- [`TauCeti.discAnalytic`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DiscAnalytic.html#TauCeti.discAnalytic) is the algebra of functions given on a whole open disc by one power series. The residue discs of L1 will rest on it.
- [`PowerSeries.radius_primitive`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/OpenDisc/Primitive.html#PowerSeries.radius_primitive) says that termwise integration preserves the radius of convergence. It keeps primitives on the same disc, as L2.14's inductive construction of `g_k` needs.

### Roadmap coverage

Layer L0 is partial. These targets are done:

- the rational series L0.F;
- the formal primitive (L0.2–L0.4);
- the radius equality of L0.5;
- the closed-disc counterexample L0.6;
- L0.7;
- L0.8;
- L0.12 in coefficient form.

Some of these have gaps. L0.5 lacks the explicit constant `C(r,ρ)`, L0.6 does not state the divergence at `X = 1`, and L0.7 does not identify the unit disc with `R⁺`. L0.1 exists without the dichotomy. The core of L0.13 is also present, in a form that does not depend on L0.10: [the logarithm is a homomorphism on principal units](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Logarithm/Ultrametric.html#NormedSpace.log_mul_of_norm_sub_one_lt_one) of a complete ultrametric field. Searches found nothing for L0.9, the ultrametric logarithm series L0.10, or the residue functional L0.11. They also found no point evaluation on annuli (L0.A2) and nothing for the branches `log_a` and logarithmic primitives (L0.14–L0.25). Layer L2 is partial. L2.13 is done apart from the completion element and its restrictedness. Nothing was found for the `ℂ_p` series `Li_k^ser` of L2.1 or for anything built on Coleman's polylogarithms. Layers L1 and L3 are untouched.

## The frontier

- **Finishing L2.13**: what remains is `ℓ_k` as an element of the p-adic completion of `ℤ_p[t, (1 − t)⁻¹]`, and the restrictedness over `ℤ_p` of its expansion in `s = t/(1 − t)`.
- **The logarithm series over ultrametric fields (L0.10)**: what remains is radius at least 1 and the expansion of `log(1 + u)` without the `ContinuousSMul ℚ≥0` hypothesis, which fails p-adically. L0.11, L2.1 and L2.14 all need it.
- **The p-adic polylogarithm series (L2.1)**: what remains is the function `Li_k^ser` on the open unit disc of `ℂ_p`, with radius exactly 1 and its derivative law. Only the rational coefficient series `q_k` exists.
- **Overconvergence of `ℓ_k` (L2.14)**: what remains is the series `g_k(v)` with `ℓ_k(z) = g_k(1/(1 − z))`, converging beyond the closed disc. The disc primitive it needs is now in place. It still needs the exact distances of roots of unity from 1 (L2.2), of which only bounds were found.
- **The residue on an annulus (L0.11)**: what remains is the residue as a functional with coordinate invariance. That needs point evaluation on annuli (L0.A2) and L0.10.
