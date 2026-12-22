<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsAiry","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Kummer relations 9.6.25-9.6.26 of 1.7, via Kummer's second transformation","state":"partial"},{"id":"Layer 2","remaining":"9.5.7 of 2.3 and the Laplace form of Ai' in 2.4","state":"partial"},{"id":"Layer 3","remaining":"all expansions 3.2-3.6; only the coefficients of 3.1 are in","state":"partial"},{"id":"Layer 4","remaining":"behaviour at the ends 4.4 and the analytic expansions of 4.5","state":"partial"},{"id":"Layer 5","remaining":"location and enumeration of the zeros 5.1-5.3 and the analytic expansions of 5.4","state":"partial"},{"id":"Layer 6","remaining":"the Mellin-Barnes integral 9.12.24, the asymptotic expansions 6.6 and the zeros 6.7","state":"partial"},{"id":"Layer 7","remaining":"7.2 beyond the integral of Ai over the positive axis, 7.3, and 7.5-7.7","state":"partial"},{"id":"Layer 8","remaining":"the limit in 9.11.3 and the auxiliary representation of 8.3, the integrals of 8.4 and the Airy kernel 8.5","state":"partial"},{"id":"Layer 9","remaining":"uniqueness 9.13.2 of 9.1, and 9.3-9.5: integral representation, asymptotics, other normalizations, Reid's integrals","state":"partial"}],"readme_sha":"e0804115e61254ae8f1e5a8bb9af3db025f821d709730b3b9fe370b95a73222a","roadmap":"SpecialFunctionsAiry","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: SpecialFunctionsAiry

This file documents the status of the SpecialFunctionsAiry roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for the Kummer relations, and the real and contour integrals of Layer 2 are in place. The Scorer functions are done through their series and integral representations. Every layer has started, but Layer 3 has only its coefficients, so no asymptotic expansion has been proved. That blocks most of what remains in Layers 4–7.

### Named results

- **The connection formulas**: [`airyBi_eq_airyAi_rotations`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Connection.html#TauCeti.airyBi_eq_airyAi_rotations) gives `Bi(z) = e^{−πi/6} Ai(z e^{−2πi/3}) + e^{πi/6} Ai(z e^{2πi/3})`, and the rest of DLMF 9.2.10–9.2.15 is proved too. They rest on [Airy's equation and uniqueness](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Equation.html#TauCeti.eq_airy_combination): every entire solution is an explicit combination `c₁ Ai + c₂ Bi`.
- **The Bessel relations**: [`airyAi_neg_eq_besselJ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Bessel.html#TauCeti.airyAi_neg_eq_besselJ) gives `Ai(−z) = (√z/3)(J_{1/3}(ζ) + J_{−1/3}(ζ))` for `|ph z| < 2π/3`. The [`I` forms](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Bessel.html#TauCeti.airyAi_eq_besselI) and the [inverse forms](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Bessel.html#TauCeti.besselJ_one_third_eq_airy) complete DLMF 9.6.2–9.6.14.
- **The real integrals**: [`airyAi_cos_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/RealIntegral.html#TauCeti.airyAi_cos_integral) gives `Ai(x) = π⁻¹ ∫₀^∞ cos(t³/3 + x t) dt` as an improper integral, with 9.5.2, 9.5.3 and `Gi`'s sine integral 9.12.19 alongside. The convergence is [locally uniform in `x`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/RealIntegral.html#TauCeti.tendstoLocallyUniformly_integral_cexp_I_mul_cube_div_three_add_mul).
- **The cubic integral and `∫₀^∞ Ai = ⅓`**: [`airyAi_eq_cubic_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/CubicIntegral.html#TauCeti.airyAi_eq_cubic_integral) proves DLMF 9.5.6 for `|ph z| ≤ π/6`. It yields [`∫₀^∞ Ai = ⅓`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/CubicIntegral.html#Real.integral_airyAi_Ioi), and it shows that `Ai` is positive and decreasing on `[0, ∞)`.
- **The modulus–phase forms**: [`real_airyAi_eq_modulus_mul_sin`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/ModulusPhase/Identities.html#TauCeti.real_airyAi_eq_modulus_mul_sin) shows `Ai = M sin θ` and `Bi = M cos θ` on the real line, and the identities 9.8.13–9.8.19 follow from it.

### Notable definitions and infrastructure

- **The Scorer functions** [`scorerHi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Scorer/Basic.html#TauCeti.scorerHi) and [`scorerGi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Scorer/Basic.html#TauCeti.scorerGi) have their equations, values, variation-of-parameters formulas, connection formulas and Maclaurin series. `Gi` also has the [absolutely convergent integral](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Scorer/Basic.html#TauCeti.scorerGi_eq_integral_cexp_mul_cos) of 9.12.21. Together these are what the Scorer asymptotics and the primitives of 7.2 will consume.
- **The Laplace integral for `Ai`**: [`airyAi_laplace_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/LaplaceIntegral.html#TauCeti.airyAi_laplace_integral) (DLMF 9.5.8) puts `Ai` in exactly the form Watson's lemma takes.
- **Generalized and incomplete Airy functions**: the [generalized functions `A_n`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Generalized/Basic.html#TauCeti.generalizedAiryA) and `B_n` have their Wronskian, rotation formulas and Bessel forms. The [incomplete function `Ai(a, z)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Incomplete.html#TauCeti.incompleteAiryAi) has all of DLMF §9.14 that the roadmap asks for.

### Roadmap coverage

- **Nearly done:** Layer 1 lacks only the Kummer relations 9.6.25–9.6.26. Layer 2 lacks 9.5.7 and the Laplace form of `Ai′`. Layer 6 has 6.1–6.4 and all of 6.5 except the Mellin–Barnes integral 9.12.24; the asymptotics 6.6 and the zeros 6.7 are open.
- **Partial:** Layer 4 has 4.1–4.3, but nothing of 4.4, and only the rational coefficients of 4.5. Layer 5 has the sector-zero framework and the coefficient series, but no zero has been located. Layer 7 has 7.1, 7.4 and 7.8; of 7.2 it has only `∫₀^∞ Ai = ⅓`, and 7.3 and 7.5–7.7 are open. Layer 8 has 8.1–8.2 and 9.11.4. Of 9.11.3 it has only a Gaussian-regularized form, and the auxiliary representation, 8.4 and 8.5 are open. Layer 9 has 9.2 and all of 9.1 except the uniqueness statement 9.13.2; 9.3–9.5 are untouched.
- **Coefficients only:** Layer 3 has 3.1 and nothing more.

## The frontier

- **The `J₀` integral for `Ai²` (9.11.3)**: the Gaussian-regularized identity and the locally uniform convergence of 9.5.1 are both proved. What remains is the `ε → 0+` limit.
- **The principal expansion (3.2)**: apply Watson's lemma (AsymptoticExpansions §§4.2–4.3) to the Laplace integral to get 9.7.5 for `Ai`. For 9.7.6, `Ai′` first needs its own Laplace form from 2.4. The ends of the phase (4.4), the primitives of 7.2–7.3 and the Scorer asymptotics of 6.6 all wait on this layer.
- **Kummer relations (1.7)**: 9.6.25–9.6.26 need Kummer's second transformation, which in turn needs Kummer's equation from SpecialFunctionsParabolicCylinder §1.3.
- **Generalized Airy uniqueness and integrals (9.1, 9.3)**: prove 9.13.2 by AsymptoticExpansions §10.2 and the identity theorem. Then the integral representation that the asymptotics 9.13.9–9.13.12 need.
- **The Mellin–Barnes integral for `Hi` (9.12.24)**: the series 9.12.17 is in, so the remaining step is the line shift of AsymptoticExpansions §8.2, with §8.6 for convergence.
