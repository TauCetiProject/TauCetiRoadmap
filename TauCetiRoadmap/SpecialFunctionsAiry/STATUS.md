<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsAiry","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Bessel and Kummer relations of 1.7, including Kummer's second transformation","state":"partial"},{"id":"Layer 2","remaining":"real integrals 9.5.1-9.5.3 (2.2), 9.5.7 of 2.3, and the Laplace forms 9.5.8 (2.4)","state":"partial"},{"id":"Layer 3","remaining":"all expansions 3.2-3.6; only the coefficients of 3.1 are in","state":"partial"},{"id":"Layer 4","remaining":"modulus-phase forms 4.2, identities 4.3, behaviour at the ends 4.4 and the analytic expansions of 4.5","state":"partial"},{"id":"Layer 5","remaining":"location and enumeration of the zeros 5.1-5.3 and the analytic expansions of 5.4","state":"partial"},{"id":"Layer 6","remaining":"complex equation for Gi, values and variation of parameters 6.2, and 6.3-6.7","state":"partial"},{"id":"Layer 7","remaining":"7.2 beyond the integral of Ai over the positive axis, 7.3, and 7.5-7.8","state":"partial"},{"id":"Layer 8","remaining":"the limit in 9.11.3 and the auxiliary representation of 8.3, the integrals of 8.4 and the Airy kernel 8.5","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"13bdf6f5b5f2c4ef0fc71fa4e0e646422211fd5b7dc2f8817d0ecf02a4248207","roadmap":"SpecialFunctionsAiry","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: SpecialFunctionsAiry

This file documents the status of the SpecialFunctionsAiry roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for the Bessel and Kummer relations of 1.7. Layers 2, 4, 5, 6, 7 and 8 have each completed at least one section but remain partial. Layer 3 has only its coefficients, so no asymptotic expansion is proved yet, and Layer 9 has not started.

### Named results

- **Airy's equation and uniqueness** — [`airyAi_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Equation.html#TauCeti.airyAi_ode) and [`eq_airy_combination`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Equation.html#TauCeti.eq_airy_combination): `Ai″ = z Ai` and `Bi″ = z Bi`, and every entire solution is `c₁ Ai + c₂ Bi` with explicit constants (DLMF 9.2.1).
- **The connection formulas** — [`airyBi_eq_airyAi_rotations`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Connection.html#TauCeti.airyBi_eq_airyAi_rotations): `Bi(z) = e^{−πi/6} Ai(z e^{−2πi/3}) + e^{πi/6} Ai(z e^{2πi/3})`. With it come the rest of DLMF 9.2.10–9.2.15, including the forms for `Ai(−z)` and `Bi(−z)`.
- **The ray integrals** — [`airyAi_eq_ray_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/RayIntegral.html#TauCeti.airyAi_eq_ray_integral): `Ai` and `Bi` as integrals of `exp(t³/3 − z t)` along rays from `0` (DLMF 9.5.4–9.5.5).
- **The cubic integral and `∫₀^∞ Ai = ⅓`** — [`airyAi_eq_cubic_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/CubicIntegral.html#TauCeti.airyAi_eq_cubic_integral): for `|ph z| ≤ π/6`, `Ai(z) = (√3/(2π)) ∫₀^∞ exp(−t³/3 − z³/(3t³)) dt` (DLMF 9.5.6). Integrating it gives [`∫₀^∞ Ai = ⅓`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/CubicIntegral.html#Real.integral_airyAi_Ioi).
- **`Ai` is the recessive solution** — [`eq_smul_real_airyAi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Recessive.html#TauCeti.eq_smul_real_airyAi): a real solution of Airy's equation that tends to `0` at `+∞` is a multiple of `Ai`. On `[0, ∞)`, `Ai` is positive and decreasing, satisfies the [tail bound `√x Ai < −Ai′`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Recessive.html#Real.sqrt_mul_airyAi_lt_neg_deriv_airyAi), and is at most `Ai(0) e^{−ζ}`.

### Notable definitions and infrastructure

- **Modulus and phase** [`airyModulus`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/ModulusPhase.html#Real.airyModulus) and [`airyPhase`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/ModulusPhase.html#Real.airyPhase), with their derivative counterparts: `M` and `N` are positive, `θ` is strictly decreasing, and `M² θ′ = −1/π` (DLMF 9.8.14). The real zeros of `Ai` are meant to be located as the points where `θ` is a multiple of `π`.
- **Ordered zeros in a sector** [`sectorZero`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Sector/Zeros.html#TauCeti.sectorZero): enumerates the zeros of an entire function in an open sector by modulus, then phase. It also places the `k`th zero in a prescribed disc [by Rouché's theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Sector/Zeros.html#TauCeti.sectorZero_mem_ball_of_rouche). That is the framework 5.3 needs for the complex zeros of `Bi` and `Bi′`, once the expansions of Layer 3 supply the comparison functions.
- **Repeated tail integrals** [`iteratedTailIntegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IteratedTailIntegral/Basic.html#TauCeti.iteratedTailIntegral), with the class [`HasOscillatoryDecay`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Oscillatory.html#TauCeti.HasOscillatoryDecay) preserved under tail integration, and Abelian limits for Laplace moments. These are the tools 7.7 calls for to evaluate the repeated integrals of `Ai(−t)`.

### Roadmap coverage

- **Layer 1:** done except 1.7. That covers 1.1–1.6, including the derivative series 9.4.2 and 9.4.4, the rotated Wronskians and all the connection formulas.
- **Layer 2:** 2.1 is done. 2.3 has 9.5.6 and its consequences on `[0, ∞)` but not 9.5.7. 2.2 and 2.4 are untouched.
- **Layer 3:** has 3.1 and nothing more.
- **Layer 4:** 4.1 is done. Earlier windows supplied the third-order equation for `M²` and the rational coefficients of 4.5. Otherwise 4.2–4.5 are open.
- **Layer 5:** has the coefficient checks of 5.4, the sector-zero framework, and finiteness of the sector zeros of `Bi` and `Bi′` in each disc. No zero has been located.
- **Layer 6:** has `Hi` with its equation and rotations, and `Hi(0)`. The ray integrals are identified as values of `Hi`. `Gi″ = x Gi − 1/π` is proved on the real line only, and uniqueness for the inhomogeneous equation is proved for a general forcing term. 6.2–6.7 are otherwise open.
- **Layer 7:** 7.1 and 7.4 are done. 7.2 has only `∫₀^∞ Ai = ⅓`. 7.3 and 7.5–7.8 are untouched.
- **Layer 8:** 8.1 is done, including the determinant 9.11.2 and the basis `Ai²`, `Ai Bi`, `Bi²`, and so is 8.2. 8.3 has 9.11.4 and a Gaussian-regularized 9.11.3. 8.4 and 8.5 are untouched.
- **Layer 9:** untouched.

## The frontier

- **The Laplace form and the principal expansion (2.4, 3.2)**: derive 9.5.8 from the ray integrals for `z > 0` and extend it by the identity theorem. Watson's lemma (AsymptoticExpansions §§4.2–4.3) then gives 9.7.5–9.7.6.
- **Real integrals (2.2) and DLMF 9.11.3**: rotate the rays onto the imaginary axis to get 9.5.1–9.5.3. The locally uniform convergence that comes with them closes the `ε → 0+` limit in the regularized 9.11.3.
- **Modulus–phase forms (4.2–4.3)**: with `θ`, `φ` and 9.8.14 in place, `Ai = M sin θ` follows by showing `(Bi + i Ai) e^{−iθ}/M` is constant. 4.4 also needs 3.2 and 3.6.
- **Bessel and Kummer relations (1.7)**: the last part of Layer 1. It needs Kummer's second transformation and SpecialFunctionsParabolicCylinder §1.3.
- **Scorer 6.1–6.2**: prove the complex equation `Gi″ = z Gi − 1/π`, then the variation-of-parameters formulas and values 9.12.4–9.12.7.
