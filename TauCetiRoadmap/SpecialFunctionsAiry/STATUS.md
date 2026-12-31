<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsAiry","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Laplace form of Ai' in 2.4","state":"partial"},{"id":"Layer 3","remaining":"3.3-3.4, the error bounds 9.7.15-9.7.17 of 3.5, and the reality of the zeros in 3.6","state":"partial"},{"id":"Layer 4","remaining":"behaviour at the ends 4.4 and the analytic expansions of 4.5","state":"partial"},{"id":"Layer 5","remaining":"location and enumeration of the zeros 5.1-5.3 and the analytic expansions of 5.4","state":"partial"},{"id":"Layer 6","remaining":"the asymptotic expansions 6.6 and the zeros 6.7","state":"partial"},{"id":"Layer 7","remaining":"negative-axis integrals 9.10.11-9.10.12, 7.3, 7.5, 9.10.18-9.10.19 of 7.6, and 7.7","state":"partial"},{"id":"Layer 8","remaining":"the limit in 9.11.3, the auxiliary representation of 8.3, and the integrals of 8.4","state":"partial"},{"id":"Layer 9","remaining":"uniqueness 9.13.2 of 9.1, and 9.3-9.5: integral representation, asymptotics, other normalizations, Reid's integrals","state":"partial"}],"readme_sha":"e0804115e61254ae8f1e5a8bb9af3db025f821d709730b3b9fe370b95a73222a","roadmap":"SpecialFunctionsAiry","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: SpecialFunctionsAiry

This file documents the status of the SpecialFunctionsAiry roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. The principal asymptotic expansions of `Ai` and `Ai′` now cover the full sector `|ph z| ≤ π − δ`, and Layers 2 and 6 each lack only one or two named formulas. Every other layer is partial. No zero of any Airy function has been located, and Sections 9.3–9.5 of Layer 9 have not begun.

### Named results

- **The large-argument expansions of `Ai` and `Ai′`**: [`isBigO_airyAi_sub_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/LargeArgument.html#TauCeti.isBigO_airyAi_sub_sum) and [`isBigO_deriv_airyAi_add_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/LargeArgument.html#TauCeti.isBigO_deriv_airyAi_add_sum) prove DLMF 9.7.5–9.7.6 to every order as `z → ∞` in `|ph z| ≤ π − δ`. On the positive axis this gives [`Ai(x) ∼ e^{−ζ}/(2√π x^{1/4})`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/LargeArgument.html#Real.isEquivalent_airyAi).
- **The connection formulas**: [`airyBi_eq_airyAi_rotations`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Connection.html#TauCeti.airyBi_eq_airyAi_rotations) gives `Bi(z) = e^{−πi/6} Ai(z e^{−2πi/3}) + e^{πi/6} Ai(z e^{2πi/3})`, and the rest of DLMF 9.2.10–9.2.15 is proved with it. They rest on [uniqueness](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Equation.html#TauCeti.eq_airy_combination): every entire solution of Airy's equation is an explicit combination `c₁ Ai + c₂ Bi`.
- **The Bessel and Kummer relations**: [`airyAi_neg_eq_besselJ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Bessel.html#TauCeti.airyAi_neg_eq_besselJ) writes `Ai(−z)` through `J_{±1/3}(ζ)`, and [`airyBi_eq_kummer`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Kummer.html#TauCeti.airyBi_eq_kummer) writes `Bi` through `₁F₁` for every `z` (9.6.25–9.6.26).
- **The modulus–phase forms**: [`real_airyAi_eq_modulus_mul_sin`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/ModulusPhase/Identities.html#TauCeti.real_airyAi_eq_modulus_mul_sin) gives `Ai = M sin θ` and `Bi = M cos θ` on the real line, and the identities 9.8.13–9.8.19 follow from it.
- **The Airy kernel in closed form**: [`airyKernel_eq_of_ne`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Kernel.html#TauCeti.airyKernel_eq_of_ne) evaluates `∫₀^∞ Ai(x + t) Ai(y + t) dt` as `(Ai(x) Ai′(y) − Ai′(x) Ai(y))/(x − y)`.

### Notable definitions and infrastructure

- **Laplace integrals and exact remainders.** The [Laplace integral of `Ai`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/LaplaceIntegral.html#TauCeti.airyAi_laplace_integral) (9.5.8) and its [form along a rotated ray](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/LaplaceIntegral.html#TauCeti.airyAi_exp_eq_rayLaplace) drive the expansions. The remainders [`R_N`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/LargeArgument.html#Nat.airyRemainderAi) and `S_N` of 9.7.18–9.7.19 are what the error bounds of 3.5 will be stated about.
- **The Scorer functions** [`scorerHi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Scorer/Basic.html#TauCeti.scorerHi) and [`scorerGi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Scorer/Basic.html#TauCeti.scorerGi). They have their equations, values, connection formulas, Maclaurin series and every integral representation of 6.5, including the [Mellin–Barnes integral](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Scorer/MellinBarnes.html#TauCeti.scorerHi_mellin_barnes) 9.12.24. Through them the complex primitives of `Ai` and `Bi` (9.10.1–9.10.3) are proved.
- **Generalized and incomplete Airy functions.** The [generalized functions `A_n`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Generalized/Basic.html#TauCeti.generalizedAiryA) and `B_n` have their Wronskian, rotation formulas and Bessel forms. The [incomplete function `Ai(a, z)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/Incomplete.html#TauCeti.incompleteAiryAi) has all of §9.14 that the roadmap asks for.

### Roadmap coverage

- **Done:** Layer 1.
- **Nearly done:** Layer 2 lacks only the Laplace form of `Ai′` in 2.4. The 9.5.7 Gaussian integral is now [proved](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/GaussianIntegral.html#TauCeti.airyAi_eq_gaussian_cos_integral), and the `Ai′` expansion went around the missing formula. Layer 6 has 6.1–6.5. Its asymptotics 6.6 and zeros 6.7 are open.
- **Partial:**
  - Layer 3 has 3.1, all of 3.2, the remainder definitions of 3.5, and the recessive-solution and tail-bound items of 3.6. Open are 3.3, 3.4, the bounds of 3.5, and the reality of the zeros.
  - Layer 4 has 4.1–4.3 and the coefficients of 4.5, but nothing of 4.4.
  - Layer 5 has the sector-zero framework and the coefficient series, but no located zero.
  - Layer 7 has 7.1, 7.4, 7.8, the complex primitives and `∫₀^∞ Ai = ⅓` of 7.2, and 9.10.17. Open are the negative-axis integrals, 7.3, 7.5, 9.10.18–9.10.19 and 7.7.
  - Layer 8 has 8.1, 8.2, 8.5 and 9.11.4, with 9.11.3 only in [Gaussian-regularized form](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/SquareBessel.html#TauCeti.integral_exp_cube_add_cube_mul_exp_neg_eq_integral_besselJ). The rest of 8.3 and all of 8.4 are open.
  - Layer 9 has 9.2 and 9.1 except the uniqueness statement 9.13.2. Sections 9.3–9.5 are untouched.

## The frontier

- **Expansions of `Bi` and the oscillatory forms (3.3–3.4)**: with 3.2 in the full sector and the connection formulas proved, both prerequisites the roadmap names are in place. What remains is to apply 3.2 at `z e^{±2πi/3}` and `z e^{±πi/3}` and combine.
- **Reality of the zeros (3.6), then Layer 5**: the decay from 3.2 and the positive integrals of 2.3 are both available. What remains is the integration of `w̄ w″ = z |w|²` along a horizontal ray. Locating and enumerating the real zeros of 5.1–5.2 comes next.
- **Error bounds (3.5)**: `R_N` and `S_N` exist, but none of 9.7.15–9.7.17 is proved. The route needs the binomial-remainder bounds on rays and Nemes's propositions for the Hankel expansions.
- **The `J₀` integral for `Ai²` (9.11.3)**: the regularized identity and the locally uniform convergence of 9.5.1 are proved. What remains is the `ε → 0+` limit.
- **Generalized Airy uniqueness (9.13.2)**: this is still missing, and it comes before the integral representation and asymptotics of 9.3.
