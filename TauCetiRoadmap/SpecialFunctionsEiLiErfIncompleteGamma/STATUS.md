<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsEiLiErfIncompleteGamma","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"8.6.1 and the circle form 8.6.8","state":"partial"},{"id":"Layer 4","remaining":"inequalities 8.10.2-8.10.13","state":"partial"},{"id":"Layer 5","remaining":"5.3 (8.11.6-8.11.9), and 8.11.12 for complex z in the logarithmic sector","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"continued fraction 8.19.17 and inequalities 8.19.19-8.19.22 (7.4), integrals 8.19.23-8.19.27 (7.5)","state":"partial"},{"id":"Layer 8","remaining":"8.1 checks Ein expansion and E1(1) enclosure; integrals 6.7.1-6.7.8 and series 6.10; all of 8.4; integrals 6.14","state":"partial"},{"id":"Layer 9","remaining":"growth Shi, Chi ~ e^x/(2x) and 6.5.7; auxiliary functions 9.2; asymptotics, zeros and integrals 9.4-9.6","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"Goodwin-Staton, limits 7.2.4 and 7.2.9, 7.5.13, series 7.6.4-7.6.7, 7.10 beyond 7.10.2, Kummer forms 7.11.2-7.11.3 and 7.11.6-7.11.8","state":"partial"},{"id":"Layer 12","remaining":"integral representations 7.7.3-7.7.16, continued fractions 12.3, integrals 12.4","state":"partial"},{"id":"Layer 13","remaining":"13.1-13.2 expansions, zero enumerations and asymptotics in 13.3-13.4, transition point 13.5","state":"partial"},{"id":"Layer 14","remaining":"inverse error function expansions 14.1, continued fraction 7.18.13 and expansion 7.18.14","state":"partial"},{"id":"Layer 15","remaining":"Mellin-Barnes form 8.17.10","state":"partial"}],"readme_sha":"50eb4428c410597fba1dc8e07e41f56763ba8afb974306acc5e3f5c4f38a3013","roadmap":"SpecialFunctionsEiLiErfIncompleteGamma","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: SpecialFunctionsEiLiErfIncompleteGamma

This file documents the status of the SpecialFunctionsEiLiErfIncompleteGamma roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The incomplete Gamma functions are built over ℂ, and Layers 1, 2 and 6 are done. Their large-argument and large-parameter asymptotics now hold, and Layers 3, 14 and 15 each lack only a few items. Layers 4, 5, 7–9 and 11–13 are partial. The generalized sine and cosine integrals (Layer 10) have not begun.

### Named results

- **Pincherle's theorem**: a continued fraction `a₁/(b₁ + a₂/(b₂ + ⋯))` [converges if and only if](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/Pincherle.html#TauCeti.pincherle) its three-term recurrence has a minimal solution `f` with `f(0) ≠ 0`, and the value is then `−f(1)/f(0)`.
- **The large-argument expansion of `Γ(a, z)`**: [`z^{1−a} e^z Γ(a, z) ∼ ∑ (a − 1)⋯(a − k) z^{−k}`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/LargeArgument.html#Complex.hasAsymptoticExpansion_upperIncompleteGammaLog) in `|ph z| ≤ 3π/2 − δ` (DLMF 8.11.2–8.11.3). For real `a` and `x > 0`, the remainder lies between `0` and the first neglected term.
- **The continued fraction of the incomplete Beta function**: for `a, b > 0` and `0 ≤ x < 1` the fraction 8.17.22 [converges to `I_x(a, b)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteBeta/ContinuedFraction.html#TauCeti.tendsto_convs_regularizedIncompleteBeta). At integer `b` it is a [finite identity](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteBeta/ContinuedFraction.html#TauCeti.contFrac_convs_incompleteBetaContFracPartNum_natCast_add_one).
- **The Gibbs phenomenon**: at `x = π/(2n)` the partial sums of the square wave [tend to `Si(π)/2`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/SquareWave.html#TauCeti.tendsto_sum_sin_odd_div_odd_gibbs), and `π` is the first positive maximum of `Si`. DLMF's uniform bound 6.16.4 is [proved on `|x| ≤ b < π`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/SquareWave.html#TauCeti.abs_sum_sin_odd_div_odd_sub_le).
- **The zeros of Tricomi's function**: on the real line `γ*(a, ·)` has one negative zero in each band of negative `a`, plus [one positive zero](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/RealZeros.html#Complex.tricomiIncompleteGamma_real_zeros_of_even_band) in the even bands. In the parameter, two zeros [merge at a threshold `x*ₙ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Zeros.html#Complex.tricomiIncompleteGamma_param_zeros) (DLMF §8.13).

### Notable definitions and infrastructure

- [`upperIncompleteGammaLog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Continuation.html#Complex.upperIncompleteGammaLog) continues `Γ(a, z)` to the logarithmic plane. The sectorial results, such as 8.6.12, 8.11.3 and 8.20.3, are stated through it.
- [`expIntegralEin`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ExpIntegral/Ein.html#TauCeti.expIntegralEin), the entire function `∫₀^z (1 − e^{−t})/t dt`, is the regular part of `E₁`, `Ei`, `Cin`, `Si` and `Shi`.
- The [backward-recurrence convergence criterion](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/BackwardRecurrence.html#TauCeti.tendsto_convs_contFrac_of_backward) proves that a continued fraction converges once its backward recurrence has an eventually positive solution.

### Roadmap coverage

- **Done:** Layers 1, 2 and 6.
- **Untouched:** Layer 10.
- **Nearly done:** Layer 3 lacks only 8.6.1 and the circle form 8.6.8. The tree index also holds 8.6.2, 8.6.4 on the slit plane and 8.6.9, which no earlier report recorded ([8.6.4](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/StieltjesTypeIntegrals.html#Complex.upperIncompleteGamma_eq_cpow_mul_exp_neg_div_Gamma_mul_integral)). Layer 15 lacks only the Mellin–Barnes form 8.17.10. Layer 14 has all of 14.3 and all of 14.2 except 7.18.13–7.18.14, and the inverse error function expansions (14.1) are open.
- **Layer 5:** 5.1 and 5.2 are done. 5.4 is done except 8.11.12 for complex `z`, and 5.3 is open.
- **Layer 7:** 7.1–7.3 and 7.6 are done. The continued fraction and inequalities (7.4) and the integrals (7.5) are open.
- **Layer 8:** 8.2 is done, including [6.2.8 as a principal value](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/LogIntegral/PrincipalValue.html#TauCeti.Real.tendsto_integral_inv_log_principalValue) and the `Ei(1)`, `li(2)` enclosures. 8.1 lacks the checks `Ein(z) = z − z²/4 + O(z³)` and the `E₁(1)` enclosure. 8.5 has the zero of `Ei` but not the integrals 6.14. The integrals 6.7.1–6.7.8, the series 6.10 and all of 8.4 are open.
- **Layer 9:** 9.7 is done. 9.1 and 9.3 are done except the growth `Shi, Chi ∼ eˣ/(2x)` and 6.5.7. 9.2 and 9.4–9.6 are open.
- **Layers 4, 11, 12, 13:** partial. Of 4.3 only 8.10.1 is there. Layer 11 now has 7.10.2 but still lacks Goodwin–Staton, 7.2.4, 7.2.9, 7.5.13, 7.6.4–7.6.7, the rest of 7.10 and several Kummer forms. Layer 12 has 12.2 and 7.7.1–7.7.2. Layer 13 has the zeros of `erf` in the first quadrant and the leading behaviour of `erfc` on the real line, but not the expansions or zero asymptotics.

## The frontier

- **The remaining continued fractions**: 7.9.1–7.9.3 for `erfc`, 7.18.13 for `iⁿ erfc`, and 8.19.17 for `E_p`, whose case `p = 1` is 6.9.1. The README gives an explicit minimal solution for each, and the backward-recurrence criterion that settled 8.17.22 offers a route.
- **Asymptotics of `E₁`, `Ei`, `erfc` and `iⁿ erfc`**: 6.12.1 is 8.20.2 at `p = 1`, and 7.12.1 follows from 8.11.3 through `Γ(½, z²) = √π erfc z`. None of 6.12.1, 6.12.2, 7.12.1 or 7.18.14 is stated yet.
- **The auxiliary functions `f`, `g` of the sine integrals (9.2)**: the asymptotics 9.4 and the zeros 9.5 wait on them.
- **The generalized sine and cosine integrals (Layer 10)**: the large-argument expansion 5.1 that 10.4 needed is now in place.
- **The fixed-ratio regime 8.11.6–8.11.9 (5.3)** and the circle integral 8.6.8. The route to 8.11.11 in 13.5 also uses 8.6.8.
