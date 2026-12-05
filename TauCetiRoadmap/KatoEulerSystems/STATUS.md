<!--tauceti-status:v1 {"roadmap":"KatoEulerSystems","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"auxiliary independence, two-coordinate Galois action, algebraic comparison and integral descent; algebraic degeneracy product","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"10f323e183c58525e008318fa38706649222dc074287c44de3becdfcb56501a1","roadmap":"KatoEulerSystems","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: KatoEulerSystems

This file documents the status of the KatoEulerSystems roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the refinement of the Siegel units, is partial. Kato's smoothed theta function and its main analytic identities over the upper half-plane are proved, but the algebraic statements on the modular curve are not. This is the first report for the roadmap and it sees only one short stretch of work, so the material here does not settle the state of Layers 1–7. None of the summit theorems (the canonical zeta morphism, Kato's finiteness theorem, the elliptic divisibility) is established here.

### Named results

- **The degeneracy product of smoothed Siegel units** — Kato's Lemma 2.12, in its analytic form: evaluating a smoothed Siegel unit at `Aτ` gives a product of smoothed Siegel units at `τ` over the `A` second-coordinate roots. This is the analytic half of target 0.4. ([`smoothedTheta_natCast_mul_eq_prod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed.html#TauCeti.ModularForm.smoothedTheta_natCast_mul_eq_prod))
- **The distribution relation of the smoothed theta function** — for `A` prime to `c`, `∏_{j<A} c-θ(τ, z + j/A) = c-θ(Aτ, Az)`, so the norm of `c-θ` along the isogeny `z ↦ Az` is `c-θ`. ([`prod_smoothedTheta_add_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed.html#TauCeti.ModularForm.prod_smoothedTheta_add_div))
- **The cusp order at i∞ of a smoothed Siegel unit** — for `0 ≤ r₁ < 1`, its q-order is the smoothed Bernoulli exponent `c²B₂(r₁)/2 − B₂({cr₁})/2`, the cusp-order formula of 0.3 at the cusp i∞. ([`tendsto_log_norm_smoothedTheta_div_log_norm_q`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed.html#TauCeti.ModularForm.tendsto_log_norm_smoothedTheta_div_log_norm_q))
- **The Tate expansion at unreduced indices** — the smoothed quotient of Siegel functions equals the Tate theta quotient with the factor `q^((c²−1)/12)` and the full phase `(−t)^((c−c²)/2)` (Kato 1.3(3)). The roadmap's Checks show that this phase cannot be dropped. ([`siegelFunction_pow_div_eq_qTheta`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/TateExpansion.html#TauCeti.ModularForm.siegelFunction_pow_div_eq_qTheta))

### Notable definitions and infrastructure

- **Kato's smoothed theta function** `c-θ(τ, z)` — defined from the q-theta product and shown to be invariant under `ℤτ + ℤ`, nonzero off its divisor `c²[0] − E[c]`, and equal at torsion points to an explicit quotient of Siegel functions ([`smoothedTheta`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed.html#TauCeti.ModularForm.smoothedTheta), [Siegel-function form](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Smoothed.html#TauCeti.ModularForm.smoothedTheta_eq_siegelFunction)). This is the analytic object that the Layer 0 identities are first checked against.
- **The distribution relation of the theta product** — for a primitive `n`-th root of unity `ζ`, `∏_{j<n} θ_q(ζʲw) = θ_{qⁿ}(wⁿ)`. The distribution relation above is built on it ([`prod_qTheta_pow_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/QPochhammer.html#TauCeti.prod_qTheta_pow_mul)).

### Roadmap coverage

Layer 0 is partial. The analytic content of 0.3 and 0.4 is proved: the cusp order at i∞, the Tate expansion with its phase, and the degeneracy product as an identity of functions on the upper half-plane. Not established here are rational auxiliary independence (0.1); the Galois action and two-coordinate distribution (0.2); the comparison of the analytic product with the algebraic c-unit, cusp orders at the other cusps, and integral descent to `ℤ[1/N]` (0.3); and the descent of the degeneracy product to the algebraic level map (0.4). Layers 1–7 (Beilinson norm relations, the Euler system of a newform, the archimedean side, the inputs to the canonical map, the zeta morphisms, the regulators, and the divisibility and finiteness theorems) are unassessed: the supplied material reports nothing for them.

## The frontier

- **Algebraic degeneracy product (0.4)** — descend the proved analytic identity to the finite locally free level map, identifying both sides through the Tate parameter and the universal section. This needs the degeneracy maps of `ModularCurvesPartII`.
- **Analytic product versus algebraic c-unit (0.3)** — prove convergence and nonvanishing of the rational product, and its agreement with the algebraic c-unit in `O(Y_ℚ)^× ⊗ ℚ`. Then compute cusp orders at every cusp after the full-level action. This needs the analytification comparison of `ModularCurvesPartII` §3.14.
- **Rational auxiliary independence (0.1)** — define the rational Siegel unit `[c-g]/(c² − 1)` and prove that it does not depend on `c`, using the theta-unit uniqueness of `PadicFamilies` §4.0.1.
- **Two-coordinate distribution and Galois action (0.2)** — the `A²`-point multiplication distribution and the `GL₂(ℤ/N)` action with the row convention. The one-variable isogeny relation proved here does not imply it.
- **Integral descent (0.3)** — show that the c-unit, built over `ℤ[1/Nc]`, extends to a unit over `ℤ[1/N]`. This is a prerequisite for the integral Beilinson elements of Layer 1.
