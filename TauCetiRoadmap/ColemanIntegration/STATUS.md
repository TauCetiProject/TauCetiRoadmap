<!--tauceti-status:v1 {"roadmap":"ColemanIntegration","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer L0","remaining":"L0.9, the residue functional L0.11, zero counts of L0.A2(d), branch equivariance L0.17, logarithmic primitives L0.20-L0.25; L0.10 unclear","state":"partial"},{"id":"Layer L1","state":"untouched"},{"id":"Layer L2","remaining":"completion element for L2.13, L2.14, exact p^r distances in L2.2, and Coleman's polylogarithms L2.3 onward","state":"partial"},{"id":"Layer L3","remaining":"positive moments and psi/rotation/Galois laws of L3.3; L3.7 and everything after need Coleman's Li_k and the regulator foundations","state":"partial"}],"readme_sha":"24a0343cdcf3eb29d906f2aca9c87277c041419c0af53ab035b5027771fe2729","roadmap":"ColemanIntegration","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: ColemanIntegration

This file documents the status of the ColemanIntegration roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the four layers have begun and all three are partial. Layer L0 has the analysis on discs, the branches `log_a` and point evaluation on annuli, but not the residue functional or logarithmic primitives. Layer L2 has the polylogarithm series on the open disc and the modified polylogarithm `ℓ_k`, but not Coleman's polylogarithms. L3 has the geometric measure and its negative moments. Coleman integration (L1) has not begun.

### Named results

- **The disc primitive with a chosen base value** — over a complete field of characteristic zero, a function given by one power series on an open disc has, for any base point `b` and value `c`, a unique primitive given by one power series on the whole disc with `F(b) = c` (L0.8, [`HasFPowerSeriesOnBall.existsUnique_primitive`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DiscAnalytic.html#HasFPowerSeriesOnBall.existsUnique_primitive)).
- **The characterisation of the logarithm branches** — a function on `ℂ_p` is additive on nonzero products, equal to the logarithm series on principal units and equal to `a` at `p` exactly when it agrees with `log_a = log_p + a·v_p` away from 0 (L0.15, [`TauCeti.isLogBranch_iff_eqOn_padicLogBranch`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Complex/LogarithmBranch.html#TauCeti.isLogBranch_iff_eqOn_padicLogBranch)).
- **Negative moments of the geometric measure** — for `w` outside the residue disc of 1, `∫_{ℤ_p^×} x^(−k) dμ_w = ℓ_k(w)`, the modified polylogarithm, for every integer `k` (L3.8, [`AbstractMeasure.geometricMeasure_apply_unitsZPowNeg`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Geometric.html#AbstractMeasure.geometricMeasure_apply_unitsZPowNeg)).
- **The distribution relation for the modified polylogarithm** — for a primitive `d`-th root of unity `ζ` with `p ∤ d`, `Σ_{i<d} ℓ_k(ζ^i z) = d^(1−k) ℓ_k(z^d)` whenever `z^d` lies off the residue disc of 1 ([`TauCeti.sum_modPolylogLimit_pow_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Polylogarithm/Modified.html#TauCeti.sum_modPolylogLimit_pow_mul)).
- **Exactness of differentials on an annulus** — a Laurent series converging on an open set of radii has a convergent primitive exactly when its `t⁻¹` coefficient vanishes (L0.12 in coefficient form, [`TauCeti.exists_laurentDerivative_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Primitive.html#TauCeti.exists_laurentDerivative_eq_iff)).

### Notable definitions and infrastructure

- [`TauCeti.polylogSer`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/Series.html#TauCeti.polylogSer) is `Li_k(z) = Σ zⁿ/nᵏ` on the open unit disc, with radius exactly 1 and `Li_1 = −L(1 − z)` for every branch `L`. Coleman's polylogarithms (L2.3) are normalised by it near 0.
- [`TauCeti.modPolylogLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Polylogarithm/Modified.html#TauCeti.modPolylogLimit) is the modified polylogarithm `ℓ_k`, the limit of explicit rational approximants. It links L2.13–L2.15 to the measures of L3.
- [`TauCeti.LaurentOn.eval`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Evaluation.html#TauCeti.LaurentOn.eval) evaluates a series converging on an annulus at a point, as an algebra homomorphism. L0.11 and L0.20 need it.

### Roadmap coverage

Layer L0 is partial. These targets are done: L0.F, L0.2–L0.8, L0.12 in coefficient form, the core of L0.13, L0.14, L0.15, L0.16, L0.18 (supplied, with `log_0 = log_p`) and L0.19. Older gaps remain: L0.5 lacks the constant `C(r,ρ)`, L0.6 the divergence at `X = 1`, L0.7 the identification with `R⁺`, and L0.1 the dichotomy. L0.A2 is done except the finiteness and count of zeros in a closed sub-annulus. Searches found nothing for L0.9, L0.11 or L0.20–L0.25. For L0.17 they found equivariance only for the Iwasawa logarithm, not for general branches. L0.10 is unclear: it has no separate ultrametric statement, but the branch results get local power series over any complete field of characteristic zero. Layer L1 is untouched. Layer L2 is partial. L2.1 is done, and so is L2.13 apart from the completion element and its restrictedness. L2.2 has exact distance 1 for orders that are not powers of `p`, and the exact distance for order `p`. Nothing was found for L2.3 onward. Layer L3 is partial. L3.8 is done, and L3.3 is done apart from the items listed under the frontier. The rest of L3 is untouched.

## The frontier

- **The residue on an annulus (L0.11)**: point evaluation is now in place. What remains is the residue as a functional with coordinate invariance, and the zero count of L0.A2(d).
- **Finishing L3.3**: what remains is the positive moments `∫ x^j dμ_w = Li_{−j}(w)`, `ψ(μ_w) = μ_{w^p}`, and the rotation and Galois compatibilities. With L3.8 done, L3.7 then needs only Coleman's `Li_k` and the distribution relation L2.8.
- **Logarithmic functions on annuli (L0.20–L0.22)**: the branches exist now. What remains is functions with `log` terms on an annulus, transcendence of the logarithm over them, and logarithmic primitives.
- **Overconvergence of `ℓ_k` (L2.14) and the rest of L2.13**: what remains is the series `g_k(v)` and `ℓ_k` as an element of the completion of `ℤ_p[t, (1 − t)⁻¹]`. L2.14 also needs the exact distance from 1 of roots of unity of order `p^r` with `r ≥ 2`, which was not found.
- **Coleman integration (L1)**: nothing has landed, starting from the good-reduction curve of L1.1. Coleman's polylogarithms (L2.3 onward) depend on it.
