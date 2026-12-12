<!--tauceti-status:v1 {"roadmap":"KatoEulerSystems","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rational independence of c (0.1); GL2 determinant action and two-coordinate distribution (0.2); algebraic comparison and integral descent; algebraic degeneracy product","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"3.2 weight two (dlog g = -F^(2)), smoothing, F^(k) distribution, GL2(Z/N) action; the modular filtration (3.1), zeta forms and periods (3.3), real regulator (3.4)","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"e9a77d924bb6bf9df97cedf62c4524d5cbd9050f613818dfe36fb9839d64f1ed","roadmap":"KatoEulerSystems","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: KatoEulerSystems

This file documents the status of the KatoEulerSystems roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are partial. In Layer 0 the smoothed Siegel units exist analytically and as functions on `X(N)`, but none of their algebraic statements is proved. In Layer 3, Kato's Eisenstein series exist in weight one and in weights at least three, with q-expansions, but weight two and targets 3.1, 3.3 and 3.4 are missing. The other layers are unassessed, and none of the summit theorems (the canonical zeta morphism, Kato's finiteness theorem, the elliptic divisibility) is established.

### Named results

- **The degeneracy product of smoothed Siegel units** — Kato's Lemma 2.12 as an identity on the upper half-plane: a smoothed Siegel unit evaluated at `Aτ` is the product of the units at `τ` over the `A` second-coordinate roots. ([`smoothedTheta_natCast_mul_eq_prod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/Basic.html#TauCeti.ModularForm.smoothedTheta_natCast_mul_eq_prod))
- **Cusp orders of the smoothed Siegel units** — at every cusp of `X(N)` the order is the smoothed Bernoulli exponent `c²B₂/2 − B₂/2`, read through the matrix of that cusp. ([`order_smoothedSiegelUnit_ofCusp`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/ModularUnit.html#TauCeti.ModularForm.order_smoothedSiegelUnit_ofCusp))
- **The distribution relation for Kato's Eisenstein series** — summing `E^(k)` over the `A²` torsion indices of level `AN` above a given index gives `A^k` times the series at that index (Kato's Lemma 3.7(2) for `E`). ([`sum_coe_katoEisensteinE_eq_pow_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.sum_coe_katoEisensteinE_eq_pow_smul))
- **Kato's identity in weight one** — `E^(1) = F^(1)`: the symplectic Fourier transform fixes the weight-one series, a coincidence special to weight one (Prop. 3.11(1)). ([`katoEisensteinF1_eq_katoEisensteinE1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.katoEisensteinF1_eq_katoEisensteinE1))
- **The q-expansion of `F^(k)` through partial zeta values** — the constant term is `N^(1−k) ζ(a₀, 1 − k)`, and the higher coefficients are explicit divisor sums twisted by roots of unity (Prop. 3.10). ([`qExpansion_katoEisensteinF_coeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.qExpansion_katoEisensteinF_coeff))

### Notable definitions and infrastructure

- **Kato's smoothed theta function** `c-θ(τ, z)` is built from the q-theta product. Its distribution relation along `z ↦ Az` and its Siegel-function values at torsion points drive the Layer 0 results so far. ([`smoothedTheta`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/Basic.html#TauCeti.ModularForm.smoothedTheta))
- **The smoothed Siegel unit on `X(N)`** is the signed quotient `g_(a/N)^(c²)/g_(ca/N)` as a meromorphic function on the compactified curve. It lets cusp orders and the `SL(2, ℤ)` action be stated on the curve, where for `c` prime to six the action permutes the units with no root of unity. ([`smoothedSiegelUnit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed/ModularUnit.html#TauCeti.ModularForm.smoothedSiegelUnit))
- **Kato's Eisenstein series** `E^(k)` and `F^(k)` of level `Γ(N)` carry Kato's normalization (`E^(4)_(0,0) = E₄/120`) for `k ≥ 3`. In weight one a weighted series stands in for the divergent sum. Fourier inversion and the `SL(2, ℤ)` action on the index come with them. ([`katoEisensteinE`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.katoEisensteinE), [`katoEisensteinE1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Kato.html#TauCeti.EisensteinSeries.katoEisensteinE1))

### Roadmap coverage

**Layer 0 is partial.** Its complex-analytic content is proved: the Tate expansion with its full phase, cusp orders at every cusp, the `SL(2, ℤ)` action, and the one-coordinate degeneracy product on the half-plane. Several pieces are not established: 0.1 (the rational unit and its independence of `c`), the determinant part of the `GL₂(ℤ/N)` action and the two-coordinate distribution of 0.2, the algebraic comparison and integral descent of 0.3, and the algebraic descent of 0.4.

**Layer 3 is partial.** In 3.2, the following are done:
- the series in weights one and `k ≥ 3`;
- the integer-lattice form;
- the distribution relation for `E^(k)`;
- Fourier inversion;
- `E^(1) = F^(1)`;
- the q-expansions.

Still missing from 3.2 are weight two (`Ẽ^(2)` and `dlog g = −F^(2)`), smoothing, the distribution relation for `F^(k)`, and the action of the full `GL₂(ℤ/N)` beyond `SL(2, ℤ)`. 3.1, 3.3 and 3.4 are not established.

**Layers 1, 2 and 4–7 are unassessed**, because the material reports nothing for them.

## The frontier

- **Weight two and the bridge to Siegel units (3.2)** — define `Ẽ^(2)` and prove `dlog g = −F^(2)` (Prop. 3.11(2)). This identity ties the Eisenstein series back to the Layer 0 units, and the roadmap checks its sign against the constant term `B₂(a/N)/2` of the product formula.
- **The rest of 3.2** — the smoothed `c-E^(k)` and `c-F^(k)`, the distribution relation for `F^(k)`, and the full `GL₂(ℤ/N)` action, where the determinant acts on the constants.
- **Analytic product versus algebraic c-unit, and integral descent (0.3)** — identify the analytic unit with the algebraic c-unit in `O(Y_ℚ)^× ⊗ ℚ`, then extend it from `ℤ[1/Nc]` to `ℤ[1/N]`. This needs the analytification comparison of `ModularCurvesPartII` §3.14.
- **Full Galois action and two-coordinate distribution (0.2)** — extend the `SL(2, ℤ)` action on the Siegel units to `GL₂(ℤ/N)`, and prove the `A²`-point distribution, which does not follow from the one-coordinate product.
- **Rational auxiliary independence (0.1)** — define the rational Siegel unit `[c-g]/(c² − 1)` and show it does not depend on `c`, using the theta-unit uniqueness of `PadicFamilies` §4.0.1.
