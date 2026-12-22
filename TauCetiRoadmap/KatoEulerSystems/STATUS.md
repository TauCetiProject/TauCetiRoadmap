<!--tauceti-status:v1 {"roadmap":"KatoEulerSystems","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rational unit and c-independence (0.1); GL2 determinant action and two-coordinate distribution (0.2); algebraic comparison and integral descent (0.3); algebraic degeneracy product","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"3.2: dlog g = -F^(2), smoothing, F^(k) distribution, full GL2(Z/N) action; the modular filtration (3.1), zeta forms and periods (3.3), real regulator (3.4)","state":"partial"},{"id":"Layer 3a","state":"untouched"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"ff7eadc316b32917f60552d4a416d8234857a15e29a6a6ab6b1f0b7a44cdceec","roadmap":"KatoEulerSystems","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: KatoEulerSystems

This file documents the status of the KatoEulerSystems roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 3 are partial. Layer 0 has the smoothed Siegel units analytically and as functions on `X(N)`, but none of their algebraic statements. Layer 3 has Kato's Eisenstein series in every weight, with q-expansions, but not their link to the Siegel units, and nothing for 3.1, 3.3 or 3.4. Layers 1, 2 and 3a have not begun. None of the summit theorems (the canonical zeta morphism, Kato's finiteness theorem, the elliptic divisibility) is established.

### Named results

- **The degeneracy product of smoothed Siegel units** — Kato's Lemma 2.12 on the upper half-plane: the smoothed Siegel unit at `Aτ` is the product of the units at `τ` over the `A` second-coordinate roots. ([`smoothedTheta_natCast_mul_eq_prod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/Basic.html#TauCeti.ModularForm.smoothedTheta_natCast_mul_eq_prod))
- **Cusp orders of the smoothed Siegel units** — at every cusp of `X(N)`, the order is the smoothed Bernoulli exponent `c²B₂/2 − B₂/2`. ([`order_smoothedSiegelUnit_ofCusp`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/ModularUnit.html#TauCeti.ModularForm.order_smoothedSiegelUnit_ofCusp))
- **The distribution relation for Kato's Eisenstein series** — summing `E^(k)` over the `A²` torsion indices of level `AN` above a given index gives `A^k` times the series at that index (Lemma 3.7(2)), for `k ≥ 3` and for `Ẽ^(2)`. ([`sum_coe_katoEisensteinE_eq_pow_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.sum_coe_katoEisensteinE_eq_pow_smul), [`sum_coe_katoEisensteinE2_eq_pow_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.sum_coe_katoEisensteinE2_eq_pow_smul))
- **Kato's identity in weight one** — `E^(1) = F^(1)`: the symplectic Fourier transform fixes the weight-one series, which happens only in weight one (Prop. 3.11(1)). ([`katoEisensteinF1_eq_katoEisensteinE1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.katoEisensteinF1_eq_katoEisensteinE1))
- **The q-expansions through partial zeta values** — the constant term of `F^(k)` is `N^(1−k) ζ(a₀, 1 − k)`, and the higher coefficients are divisor sums twisted by roots of unity (Prop. 3.10). Now proved in every weight; in weight two the constant term is `−B₂(a₀/N)/2`. ([`qExpansion_katoEisensteinF_coeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.qExpansion_katoEisensteinF_coeff), [`qExpansion_katoEisensteinF2_coeff_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.qExpansion_katoEisensteinF2_coeff_zero))

### Notable definitions and infrastructure

- **Kato's smoothed theta function** `c-θ(τ, z)` is built from the q-theta product. The Layer 0 results so far come from its distribution relation along `z ↦ Az` and from its Siegel-function values at torsion points. ([`smoothedTheta`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/Basic.html#TauCeti.ModularForm.smoothedTheta))
- **The smoothed Siegel unit on `X(N)`** is the signed quotient `g_(a/N)^(c²)/g_(ca/N)` as a meromorphic function on the compactified curve, where cusp orders and the `SL(2, ℤ)` action are stated. ([`smoothedSiegelUnit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/ModularUnit.html#TauCeti.ModularForm.smoothedSiegelUnit))
- **Kato's Eisenstein series of level `Γ(N)`** carry Kato's normalization, which gives `E^(4)_(0,0) = E₄/120`. In weight one a weighted series replaces the divergent sum. In weight two the holomorphic form `Ẽ^(2)` is a Weierstrass `℘`-value at a torsion point. ([`katoEisensteinE`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.katoEisensteinE), [`katoEisensteinE2_apply`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.katoEisensteinE2_apply))

### Roadmap coverage

- **Layer 0 is partial.** Its complex-analytic content is proved: the Tate expansion with its full phase, cusp orders at every cusp, the `SL(2, ℤ)` action, and the one-coordinate degeneracy product on the half-plane. Several pieces are not established:
  - 0.1, the rational unit and its independence of `c`; only the linear smoothing operation exists;
  - 0.2, the determinant part of the `GL₂(ℤ/N)` action and the two-coordinate distribution;
  - 0.3, the algebraic comparison and integral descent;
  - 0.4, the algebraic descent.
- **Layer 3 is partial.** In 3.2, the series exist in all weights, with the integer-lattice form, Fourier inversion, `E^(1) = F^(1)`, the q-expansions and the distribution relation for `E`. Still missing from 3.2 are `dlog g = −F^(2)`, smoothing, the distribution relation for `F^(k)` and the full `GL₂(ℤ/N)` action. 3.1, 3.3 and 3.4 are not established.
- **Layers 1, 2 and 3a are untouched.** A search of the library finds no Beilinson elements, Euler-system classes or explicit reciprocity law.
- **Layers 4–7 are unassessed.**

## The frontier

- **The bridge to Siegel units (3.2)** — prove `dlog g_(α,β) = −F^(2)_(α,β)` (Prop. 3.11(2)). Both sides now exist, and the constant term of `F^(2)` already has the sign the roadmap's check requires.
- **The rest of 3.2** — the smoothed series `c-E^(k)` and `c-F^(k)`, with `Ẽ^(2)` in weight two; the distribution relation for `F^(k)` with factor `a^(2−k)`; and the full `GL₂(ℤ/N)` action, where the determinant acts on the constants.
- **Analytic product versus algebraic c-unit, and integral descent (0.3)** — identify the analytic unit with the algebraic c-unit in `O(Y_ℚ)^× ⊗ ℚ`, then extend it from `ℤ[1/Nc]` to `ℤ[1/N]`. This needs the analytification comparison of `ModularCurvesPartII` §3.14.
- **Rational auxiliary independence (0.1)** — define the rational Siegel unit `[c-g]/(c² − 1)` and show it does not depend on `c`, using the theta-unit uniqueness of §0.0. The [linear smoothing operation](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothing.html#TauCeti.ModularForm.rationalSmoothing) is in place, but its identification with the indexed unit is the geometric content still missing.
- **Full Galois action and two-coordinate distribution (0.2)** — extend the `SL(2, ℤ)` action on the Siegel units to `GL₂(ℤ/N)`, and prove the `A²`-point distribution, which does not follow from the one-coordinate product.
