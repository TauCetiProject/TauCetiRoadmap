<!--tauceti-status:v1 {"roadmap":"KatoEulerSystems","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rational unit and c-independence (0.1); GL2(Z/N) action on c-units and two-coordinate distribution (0.2); algebraic comparison and descent (0.3, 0.4)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"3.2: GL2(Z/N) action and the algebraic dlog identity; the modular filtration (3.1), zeta forms and periods (3.3), real regulator (3.4)","state":"partial"},{"id":"Layer 3a","state":"untouched"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"092ba25c53800c18c2c9e4480ef30ac1bf6c1fb95087f0e778d0c2e2eadb3d3b","roadmap":"KatoEulerSystems","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: KatoEulerSystems

This file documents the status of the KatoEulerSystems roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 3 are partial, and both are still complex-analytic. Target 3.2 now has every Eisenstein series, smoothed ones included, and the bridge `dlog c-g = −c-F^(2)` to the smoothed Siegel units. It still lacks the `GL₂(ℤ/N)` action and any algebraic form. Layer 0 has the smoothed units analytically and on `X(N)`, but none of their algebraic statements. Layers 1, 2, 3a and 5 have not begun. No summit theorem is established.

### Named results

- **Kato's identity `dlog g = −F^(2)`, unsmoothed and smoothed** — Prop. 3.11(2): on the upper half-plane, the logarithmic derivative of the Siegel function `g_(α,β)` is `−2πi F^(2)_(α,β)`, and that of the smoothed unit `c-g_(α,β)` is `−2πi c-F^(2)_(α,β)`. ([`logDeriv_siegelFunction_eq_katoEisensteinF2`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/LogDeriv.html#TauCeti.ModularForm.logDeriv_siegelFunction_eq_katoEisensteinF2), [`logDeriv_smoothedTheta_eq_smoothedKatoEisensteinF2`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/LogDeriv.html#TauCeti.ModularForm.logDeriv_smoothedTheta_eq_smoothedKatoEisensteinF2))
- **The distribution relation for Kato's Eisenstein series** — Lemma 3.7(2), in every weight: summing over the `A²` indices of level `AN` above a given index multiplies `E^(k)` by `A^k` and `F^(k)` by `A^(2−k)`. ([`sum_coe_katoEisensteinE_eq_pow_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.sum_coe_katoEisensteinE_eq_pow_smul), [`sum_coe_katoEisensteinF_eq_zpow_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.sum_coe_katoEisensteinF_eq_zpow_smul))
- **Kato's identity in weight one** — `E^(1) = F^(1)`: the symplectic Fourier transform fixes the weight-one series (Prop. 3.11(1)). ([`katoEisensteinF1_eq_katoEisensteinE1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.katoEisensteinF1_eq_katoEisensteinE1))
- **The q-expansions through partial zeta values** — Prop. 3.10 in every weight: the constant term of `F^(k)` is `N^(1−k) ζ(a₀, 1 − k)`, which is `−B₂(a₀/N)/2` in weight two. ([`qExpansion_katoEisensteinF_coeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.qExpansion_katoEisensteinF_coeff))
- **The degeneracy product of smoothed Siegel units** — Kato's Lemma 2.12 on the half-plane: the smoothed unit at `Aτ` is the product over the `A` second-coordinate roots. ([`smoothedTheta_natCast_mul_eq_prod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/Basic.html#TauCeti.ModularForm.smoothedTheta_natCast_mul_eq_prod))

### Notable definitions and infrastructure

- **The smoothed Siegel unit on `X(N)`** is Kato's signed quotient `g_(a/N)^(c²)/g_(ca/N)`, a meromorphic function on the compactified curve. Its cusp orders and `SL(2, ℤ)` action are proved. ([`smoothedSiegelUnit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/ModularUnit.html#TauCeti.ModularForm.smoothedSiegelUnit))
- **Kato's Eisenstein series of level `Γ(N)` and their smoothings** are defined in every weight with Kato's normalization, so that `E^(4)_(0,0) = E₄/120`. The smoothed `c-E^(k)` and `c-F^(k)` are defined as rational smoothings of these series. They satisfy the roadmap's check `c-F^(2) = (c² − 1)F^(2)` at `c`-fixed indices, which ties them to the 24 and 48 of the smoothed units. ([`katoEisensteinE`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.katoEisensteinE), [`smoothedKatoEisensteinF`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato/Smoothed.html#TauCeti.EisensteinSeries.smoothedKatoEisensteinF))
- **A `GL(2, ℤ/N)` action on Siegel modular units** is proved for products whose exponents are multiples of `12N/gcd(6, N)`. As stated, it excludes the smoothed c-unit, whose exponents `c²` and `−1` are odd. ([`coe_unop_modularFunctionFieldGLAction_siegelMeromorphicFunction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/GeneralLinear.html#TauCeti.ModularForm.coe_unop_modularFunctionFieldGLAction_siegelMeromorphicFunction))

### Roadmap coverage

- **Layer 0 is partial.** The complex-analytic content is proved: the Tate expansion with its full phase, cusp orders, the `SL(2, ℤ)` action, the one-coordinate degeneracy product and the linear smoothing operation. Searches of the index find none of the algebraic content: the rational unit `[c-g]/(c² − 1)` and its independence of `c` (0.1), the `GL₂(ℤ/N)` action on c-units and the two-coordinate distribution (0.2), algebraic comparison and integral descent (0.3), or the algebraic degeneracy product (0.4). Kato's theta unit on an elliptic curve and the Beilinson symbols of 0.0 are also not found.
- **Layer 3 is partial.** Within 3.2 the following are proved on the half-plane: all series and their smoothings, Fourier inversion, `E^(1) = F^(1)`, the q-expansions, both distribution relations and `dlog g = −F^(2)`. What remains of 3.2 is the `GL₂(ℤ/N)` action, of which only `SL(2, ℤ)` is done, and the algebraic statements in `Γ(X(N), Ω¹(log cusps))`. Nothing was found for 3.1, 3.3 or 3.4.
- **Layers 1, 2, 3a and 5 are untouched.** Searches for Beilinson elements, zeta classes, reciprocity and zeta morphisms find nothing.
- **Layers 4, 6 and 7 are unassessed.**

## The frontier

- **The `GL₂(ℤ/N)` action on Kato's series (3.2)** — extend the `SL(2, ℤ)` slash action on the plain and smoothed series to `σ^* E^(k)_(α,β) = E^(k)_((α,β)σ)`, with the determinant acting on coefficients.
- **Galois action and two-coordinate distribution of the c-units (0.2)** — bring the existing `GL(2, ℤ/N)` action on Siegel modular units to the smoothed c-unit, which its exponent hypothesis currently excludes. Then prove the `A²`-point distribution, which does not follow from the one-coordinate product.
- **Rational auxiliary independence (0.1)** — identify the smoothing operation with the indexed unit, and show that `[c-g]/(c² − 1)` does not depend on `c`. This needs the theta-unit uniqueness of §0.0, which is not yet in place.
- **Algebraic `dlog c-g = −c-F^(2)` (3.2)** — move the identity from the half-plane to `Γ(X(N), Ω¹(log cusps))`, and obtain `c-E^(k)` from `D^(k−1) dlog(c-θ)`. This needs the algebraic theta unit of §0.0.
- **Algebraic comparison and integral descent (0.3)** — identify the analytic product with the algebraic c-unit in `O(Y_ℚ)^× ⊗ ℚ` and extend it to `ℤ[1/N]`. This depends on `ModularCurvesPartII` §3.14.
