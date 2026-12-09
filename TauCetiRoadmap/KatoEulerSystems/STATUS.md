<!--tauceti-status:v1 {"roadmap":"KatoEulerSystems","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rational independence of c (0.1); GL2 determinant action and two-coordinate distribution (0.2); algebraic comparison and integral descent; algebraic degeneracy product","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"3.2 in weights one and two, q-expansions, smoothing, GL2(Z/N) action; the modular filtration (3.1), zeta forms and periods (3.3), real regulator (3.4)","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"a8a04c2a447034433722235b70bc904f23aa22c0b3c666cfa9c87d516f5d481b","roadmap":"KatoEulerSystems","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: KatoEulerSystems

This file documents the status of the KatoEulerSystems roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are partial. In Layer 0, the smoothed Siegel units exist analytically and as functions on `X(N)`, but none of their algebraic statements are proved. In Layer 3, Kato's Eisenstein series of weight at least three exist. The other layers are unassessed, and none of the summit theorems (the canonical zeta morphism, Kato's finiteness theorem, the elliptic divisibility) is established.

### Named results

- **The degeneracy product of smoothed Siegel units** — Kato's Lemma 2.12 as an identity on the upper half-plane: a smoothed Siegel unit evaluated at `Aτ` is the product of the units at `τ` over the `A` second-coordinate roots. ([`smoothedTheta_natCast_mul_eq_prod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/Basic.html#TauCeti.ModularForm.smoothedTheta_natCast_mul_eq_prod))
- **`SL(2, ℤ)` permutes the smoothed Siegel units** — for `c` prime to six, `γ` sends `c-g_(a/N)` to `c-g_(aγ/N)` with no root of unity, which is the row convention of 0.2 restricted to `SL(2, ℤ)`. ([`unop_modularFunctionAction_smoothedSiegelUnit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/ModularUnit.html#TauCeti.ModularForm.unop_modularFunctionAction_smoothedSiegelUnit))
- **Cusp orders of the smoothed Siegel units** — at every cusp of `X(N)` the order is the smoothed Bernoulli exponent `c²B₂/2 − B₂/2`, read through the matrix of that cusp. ([`order_smoothedSiegelUnit_ofCusp`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/ModularUnit.html#TauCeti.ModularForm.order_smoothedSiegelUnit_ofCusp))
- **The distribution relation for Kato's Eisenstein series** — summing `E^(k)` over the `A²` torsion indices of level `AN` above a given index gives `A^k` times the series at that index (Kato's Lemma 3.7(2) for `E`). ([`sum_coe_katoEisensteinE_eq_pow_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.sum_coe_katoEisensteinE_eq_pow_smul))
- **Fourier inversion between `E^(k)` and `F^(k)`** — the symplectic character sum of the `F^(k)` returns `N^(2−k)` times `E^(k)`, the inverse transform of Kato 3.6 with the powers of `N` the roadmap's Checks require. ([`katoEisensteinE_eq_sum_katoEisensteinF`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.katoEisensteinE_eq_sum_katoEisensteinF))

### Notable definitions and infrastructure

- **Kato's smoothed theta function** `c-θ(τ, z)` is built from the q-theta product. It is periodic under `ℤτ + ℤ`, nonzero off its divisor, and given at torsion points by Siegel functions. Its distribution relation along `z ↦ Az` gives the degeneracy product. ([`smoothedTheta`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/Basic.html#TauCeti.ModularForm.smoothedTheta))
- **The smoothed Siegel unit on `X(N)`** is the signed quotient `g_(a/N)^(c²)/g_(ca/N)` as a meromorphic function on the compactified curve. It is nonzero exactly when the Kubert–Lang conditions hold. This lets cusp orders and the modular action be stated on the curve and not only on the half-plane. ([`smoothedSiegelUnit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/ModularUnit.html#TauCeti.ModularForm.smoothedSiegelUnit))
- **Kato's Eisenstein series** `E^(k)` and `F^(k)` of weight `k ≥ 3` and level `Γ(N)` come with Kato's normalization, so that `E^(4)_(0,0) = E₄/120`. They also come with independence of the level and the integer-lattice form of the defining sum. ([`katoEisensteinE`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.katoEisensteinE), [`katoEisensteinF`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.katoEisensteinF))

### Roadmap coverage

Layer 0 is partial. The complex-analytic content is proved:
- the Tate expansion with its full phase ([`siegelFunction_pow_div_eq_qTheta`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/TateExpansion.html#TauCeti.ModularForm.siegelFunction_pow_div_eq_qTheta));
- cusp orders at every cusp of `X(N)`;
- the `SL(2, ℤ)` action;
- the one-coordinate degeneracy product on the half-plane.

Not established are 0.1 (the rational unit and its independence of `c`), the determinant part of the `GL₂(ℤ/N)` action and the two-coordinate distribution of 0.2, the comparison with the algebraic c-unit and integral descent in 0.3, and the algebraic descent of 0.4.

Layer 3 is partial. 3.2 is done for `k ≥ 3` except for these parts of its API: the `GL₂(ℤ/N)` action, the distribution relation for `F^(k)`, q-expansions, smoothing, and everything in weights one and two. 3.1, 3.3 and 3.4 are not established here.

Layers 1, 2 and 4–7 are unassessed: the material reports nothing for them.

## The frontier

- **Weights one and two, and the rest of 3.2** — `Ẽ^(2)`, `E^(1) = F^(1)`, the identity `dlog g = −F^(2)` linking back to the Siegel units of Layer 0, q-expansions through partial zeta values, the smoothed `c-E^(k)` and `c-F^(k)`, and the distribution relation for `F^(k)`.
- **Analytic product versus algebraic c-unit, and integral descent (0.3)** — identify the analytic unit with the algebraic c-unit in `O(Y_ℚ)^× ⊗ ℚ`, then extend it from `ℤ[1/Nc]` to `ℤ[1/N]`. This needs the analytification comparison of `ModularCurvesPartII` §3.14 and the full-level Tate chart.
- **Full Galois action and two-coordinate distribution (0.2)** — extend the `SL(2, ℤ)` action to `GL₂(ℤ/N)`, where the determinant acts on constants, and prove the `A²`-point multiplication distribution. The one-coordinate product does not imply the latter.
- **Algebraic degeneracy product (0.4)** — descend the analytic identity to the finite locally free level map. This needs the degeneracy maps of `ModularCurvesPartII`.
- **Rational auxiliary independence (0.1)** — define the rational Siegel unit `[c-g]/(c² − 1)` and show it does not depend on `c`, using the theta-unit uniqueness of `PadicFamilies` §4.0.1.
