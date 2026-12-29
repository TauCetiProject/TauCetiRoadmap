<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsEiLiErfIncompleteGamma","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"real-line integrals 8.6.1-8.6.7 (8.6.4 has only Re z \u003e 0), contour integrals 3.2, Mellin-Barnes 3.3 and the integrals 8.14","state":"partial"},{"id":"Layer 4","remaining":"inequalities 8.10.2-8.10.13","state":"partial"},{"id":"Layer 5","remaining":"5.1-5.3, and 8.11.12 for complex z in the logarithmic sector","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"continued fraction and inequalities 7.4, integrals 7.5, asymptotics 7.6 beyond the A_k","state":"partial"},{"id":"Layer 8","remaining":"two 8.1 checks; li as principal value 6.2.8 and Ei(1), li(2) enclosures; 8.3 integrals and 6.10; asymptotics 8.4; zeros and integrals 8.5","state":"partial"},{"id":"Layer 9","remaining":"growth Shi, Chi ~ e^x/(2x) and 6.5.7; auxiliary functions 9.2; asymptotics, zeros, integrals and Gibbs phenomenon 9.4-9.7","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"Goodwin-Staton, limits 7.2.4 and 7.2.9, 7.5.13, series 7.6.4-7.6.7, derivatives 7.10, Kummer forms 7.11.2-7.11.3 and 7.11.6-7.11.8","state":"partial"},{"id":"Layer 12","remaining":"integral representations 7.7.3-7.7.16, continued fractions 12.3, integrals 12.4","state":"partial"},{"id":"Layer 13","remaining":"13.1-13.2 expansions, zero enumerations and asymptotics in 13.3-13.4, transition point 13.5","state":"partial"},{"id":"Layer 14","remaining":"inverse error function expansions 14.1, continued fraction 7.18.13 and expansion 7.18.14, Voigt functions 14.3","state":"partial"},{"id":"Layer 15","remaining":"Mellin-Barnes form 8.17.10, continued fraction 15.4, large-a expansion 15.5","state":"partial"}],"readme_sha":"50eb4428c410597fba1dc8e07e41f56763ba8afb974306acc5e3f5c4f38a3013","roadmap":"SpecialFunctionsEiLiErfIncompleteGamma","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: SpecialFunctionsEiLiErfIncompleteGamma

This file documents the status of the SpecialFunctionsEiLiErfIncompleteGamma roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The incomplete Gamma functions are built over ℂ, and Layers 1, 2 and 6 are done. Both incomplete Gamma continued fractions now hold in full. The sine and cosine integrals have their series and their relations to `Ei` and `E₁`, and Layer 14 has begun with the repeated integrals of `erfc`. Layers 3–5, 7–9 and 11–15 are partial. The generalized sine and cosine integrals (Layer 10) have not begun.

### Named results

- **Pincherle's theorem**: a continued fraction `a₁/(b₁ + a₂/(b₂ + ⋯))` [converges if and only if](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/Pincherle.html#TauCeti.pincherle) its three-term recurrence has a minimal solution `f` with `f(0) ≠ 0`, and the value is then `−f(1)/f(0)`. Through it, Legendre's fraction 8.9.2 holds for every `a`. At a positive integer `a` it is a [finite identity](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/LegendreFraction.html#Complex.contFrac_convs_upperIncompleteGammaContFracPartNum_natCast_add_one).
- **The monodromy of `E_p`**: on the `m`-th sheet of the logarithmic plane, [`E_p(e^{w+2πim}) = 2πi e^{mpπi} Γ(p)⁻¹ (sin mpπ / sin pπ) e^{(p−1)w} + E_p(e^w)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ExpIntegral/Generalized.html#TauCeti.expIntegralELog_add_two_pi_mul_I) for `p` not a positive integer (DLMF 8.19.18).
- **`Ei` as a principal value and as a boundary value of `E₁`**: [`Ei(x) = ⨍_{−∞}^x eᵗ/t dt`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ExpIntegral/Ei.html#TauCeti.Real.tendsto_expIntegralEi) (6.2.5). For `x > 0`, [`Ei(x)` is minus the average of `E₁` on the two banks of the cut](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ExpIntegral/Ei.html#TauCeti.Real.ofReal_expIntegralEi_eq_expIntegralELog) at `−x` (6.5.1–6.5.2).
- **The zeros of Tricomi's function**: on the real line `γ*(a, ·)` has no zero for `a ≥ 0`. In each band of negative `a` it has one negative zero, plus [one positive zero](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/RealZeros.html#Complex.tricomiIncompleteGamma_real_zeros_of_even_band) in the even bands. In the parameter, two zeros [merge at a threshold `x*ₙ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Zeros.html#Complex.tricomiIncompleteGamma_param_zeros) (DLMF §8.13).
- **The repeated integrals of `erfc`**: [`iⁿ erfc`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Erf/Iterated.html#TauCeti.iteratedErfc) is entire and positive on the real line. It has its Maclaurin series, recurrence, and Hermite and Kummer forms, and is [a rescaled repeated Gaussian integral `Hh_n`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Erf/Iterated.html#TauCeti.iteratedErfc_eq_repeatedGaussianIntegral) (7.18.12).

### Notable definitions and infrastructure

- [`upperIncompleteGammaLog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Continuation.html#Complex.upperIncompleteGammaLog) continues `Γ(a, z)` to the logarithmic plane with the monodromy 8.2.9.
- [`expIntegralEin`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ExpIntegral/Ein.html#TauCeti.expIntegralEin) is the entire function `∫₀^z (1 − e^{−t})/t dt`. It is the regular part of `E₁`, `Ei`, `Cin`, `Si` and `Shi`.
- The sine and cosine integrals [`sinIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ExpIntegral/SinCosIntegral/Basic.html#TauCeti.sinIntegral) and [`cosIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ExpIntegral/SinCosIntegral/Basic.html#TauCeti.cosIntegral) and their companions now carry [power series](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ExpIntegral/SinCosIntegral/Series.html#TauCeti.hasSum_sinIntegral) and small-argument expansions, which Layer 10 and the auxiliary functions of 9.2 build on.

### Roadmap coverage

- **Done:** Layers 1, 2 and 6.
- **Untouched:** Layer 10.
- **Layer 4:** 4.1 and 4.2 are done. Of the inequalities 4.3, only 8.10.1 is there.
- **Layer 9:** 9.1 is done except the growth `Shi, Chi ∼ eˣ/(2x)`. 9.3 is done except 6.5.7. The auxiliary functions 9.2 and everything in 9.4–9.7 are open.
- **Layer 12:** 12.2 is done. 12.1 has only 7.7.1 and 7.7.2, and the continued fractions 12.3 and the integrals 12.4 are open.
- **Layer 14:** 14.2 is done except the continued fraction 7.18.13 and the expansion 7.18.14. The inverse error function expansions (14.1) and the Voigt functions (14.3) are not stated, though `Real.erfInv` exists as a prerequisite.
- **Layer 15:** 15.1, 15.3 and 15.2 are done, except 8.17.10 in 15.2. The continued fraction 15.4 and the large-`a` expansion 15.5 are open.
- **Layers 3, 5, 7, 8, 11 and 13:** unchanged and partial. Layer 3 has the incomplete zeta function and 8.6.4 only for `Re z > 0`, and Layer 7 lacks 7.4–7.6 beyond the `A_k`.

## The frontier

- **The error-function continued fractions (12.3)**: 7.9.1 is 8.9.2 at `a = ½` combined with `Γ(½, z²) = √π erfc z`, and both are now in the tree. What remains is the equivalence transformation and, for 7.9.2, the even contraction. The same Pincherle route leads to 7.18.13, 8.17.22 and the exponential-integral fraction 8.19.17.
- **Finish Layer 9's first and third subsections**: the growth `Shi(x), Chi(x) ∼ eˣ/(2x)` and 6.5.7. Then come the auxiliary functions `f`, `g` of 9.2, on which the asymptotics 9.4, the zeros 9.5 and the Gibbs phenomenon 9.7 wait.
- **The generalized sine and cosine integrals (10.1–10.3)**: their prerequisites in Layer 1 and the definitions of 9.1 are in place. 10.4 waits on 5.1.
- **Large-argument expansion (5.1)**: 8.11.1–8.11.3 by Watson's lemma applied to the Laplace form. The asymptotics of `E_p` (7.6), of `E₁` and `Ei` (8.4), of the sine and cosine integrals (9.4) and of `iⁿ erfc` (7.18.14) wait on it.
- **Finish `Ei` and `li` (8.2, 8.5)**: still missing are 6.2.8 as the symmetric principal value of `∫ dt/ln t`, the zero of `Ei`, and the enclosures. For `li(2)` the tree has only [`0.96 < li 2`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/LogIntegral/Bounds.html#TauCeti.Real.lt_li_two) and `li 2 < 1.14`, not the ten-digit enclosure.
