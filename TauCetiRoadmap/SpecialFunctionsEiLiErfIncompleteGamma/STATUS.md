<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsEiLiErfIncompleteGamma","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"8.6.1 and the circle form 8.6.8","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"8.11.12 for complex z in the logarithmic sector","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"continued fraction 8.19.17 and inequalities 8.19.19-8.19.22 (7.4)","state":"partial"},{"id":"Layer 8","remaining":"8.1 checks (Ein expansion, E1(1) enclosure); inequalities 6.8.1-6.8.3, fraction 6.9.1, inverse factorial series 6.10","state":"partial"},{"id":"Layer 9","remaining":"growth Shi, Chi ~ e^x/(2x) and 6.5.7; auxiliary functions 9.2; asymptotics 9.4 and zeros 9.5","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"Goodwin-Staton, 7.5.13, series 7.6.4-7.6.7, 7.10 beyond 7.10.2, Kummer forms 7.11.2-7.11.3 and 7.11.6-7.11.8","state":"partial"},{"id":"Layer 12","remaining":"Mellin-Barnes integrals 7.7.13-7.7.14 and continued fractions 7.9.1-7.9.3 (12.3)","state":"partial"},{"id":"Layer 13","remaining":"erfc remainder bounds, zero asymptotics 7.13.1-7.13.4, Fresnel zero enumeration and 7.13.5-7.13.7, transition point 13.5","state":"partial"},{"id":"Layer 14","remaining":"continued fraction 7.18.13 and expansion 7.18.14","state":"partial"},{"id":"Layer 15","state":"done"}],"readme_sha":"50eb4428c410597fba1dc8e07e41f56763ba8afb974306acc5e3f5c4f38a3013","roadmap":"SpecialFunctionsEiLiErfIncompleteGamma","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: SpecialFunctionsEiLiErfIncompleteGamma

This file documents the status of the SpecialFunctionsEiLiErfIncompleteGamma roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2, 4, 6 and 15 are done, and Layers 3, 5 and 7 each lack one or two items. Layers 8, 9 and 11–14 are partial; their main gaps are continued fractions, zero asymptotics and the auxiliary functions of the sine integrals. The generalized sine and cosine integrals (Layer 10) have not begun.

### Named results

- **Pincherle's theorem**: a continued fraction `a₁/(b₁ + a₂/(b₂ + ⋯))` [converges if and only if](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/Pincherle.html#TauCeti.pincherle) its three-term recurrence has a minimal solution `f` with `f(0) ≠ 0`, and the value is then `−f(1)/f(0)`.
- **The large-argument expansion of `Γ(a, z)`**: [`z^{1−a} e^z Γ(a, z) ∼ ∑ (a − 1)⋯(a − k) z^{−k}`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/LargeArgument.html#Complex.hasAsymptoticExpansion_upperIncompleteGammaLog) holds in `|ph z| ≤ 3π/2 − δ` (DLMF 8.11.2–8.11.3).
- **Gautschi's inequalities**: for `0 < a < 1` and `x > 0`, [`x^{1−a} eˣ Γ(a, x)` lies between `(x/(2a))((1 + 2/x)^a − 1)` and `(x/(ac))((1 + c/x)^a − 1)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Inequalities/Gautschi.html#Complex.rpow_mul_exp_mul_upperIncompleteGamma_ofReal_re_mem_Ioo_gautschi), with `c = Γ(1 + a)^{1/(a−1)}` (DLMF 8.10.10).
- **The zeros of the error function**: `erf` has infinitely many zeros, all simple. Its zero set is [`0` together with the images of an enumeration by increasing modulus](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Erf/Zeros.html#TauCeti.Complex.exists_erf_zero_enumeration) of its zeros in the open first quadrant. `erfc` and `w` have the [analogous description](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Erf/Zeros.html#TauCeti.Complex.exists_erfc_zero_enumeration) in the sectors `π/2 < ±ph z < 3π/4` (DLMF §7.13(i)–(ii)).
- **The Gibbs phenomenon**: at `x = π/(2n)` the partial sums of the square wave [tend to `Si(π)/2`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/SquareWave.html#TauCeti.tendsto_sum_sin_odd_div_odd_gibbs), and DLMF's bound 6.16.4 holds in corrected form on `|x| ≤ b < π`.

### Notable definitions and infrastructure

- [`upperIncompleteGammaLog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Continuation.html#Complex.upperIncompleteGammaLog) continues `Γ(a, z)` to the logarithmic plane. The sectorial statements beyond `|ph z| < π`, such as 8.11.3, 8.11.7 and 6.12.1, are made through it.
- [`expIntegralEin`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ExpIntegral/Ein.html#TauCeti.expIntegralEin), the entire function `∫₀^z (1 − e^{−t})/t dt`, is the regular part of `E₁`, `Ei`, `Cin`, `Si` and `Shi`.
- The [enumeration of zeros by increasing norm](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/ZeroSet/Enumeration.html#AnalyticOnNhd.exists_injective_monotone_norm_range_eq) turns any infinite zero set of a nonzero entire function into a nondecreasing sequence. It gave the enumerations for `erf` and `erfc`, and 13.4 needs it for the Fresnel integrals.

### Roadmap coverage

- **Done:** Layers 1, 2, 4, 6 and 15.
- **Untouched:** Layer 10.
- **One or two items left:** Layer 3 lacks 8.6.1 and the circle form 8.6.8. Layer 5 lacks only 8.11.12 for complex `z`, since the [real case](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Diagonal/Basic.html#TauCeti.isBigO_Gamma_sub_lowerIncompleteGamma_diag) and the fixed-ratio regime 8.11.6–8.11.9 are in place. Layer 7 lacks the continued fraction and inequalities of 7.4. Its integrals 8.19.23–8.19.27, such as [8.19.26](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ExpIntegral/Integrals.html#TauCeti.integral_expIntegralE_mul_expIntegralE), are in the tree, unrecorded until now. Layer 14 lacks 7.18.13–7.18.14.
- **Layer 8:** 8.2, 8.5 and the expansions 6.12.1–6.12.2 are done. The tree also holds 6.14.1 and [6.14.4](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ExpIntegral/Integrals.html#TauCeti.integral_expIntegralE_one_sq), also unrecorded until now. The open items are the checks of 8.1 (`Ein(z) = z − z²/4 + O(z³)` and the `E₁(1)` enclosure), the series 6.10, the inequalities 6.8.1–6.8.3 and the fraction 6.9.1.
- **Layer 9:** 9.6 and 9.7 are done. 9.1 and 9.3 are done except the growth `Shi, Chi ∼ eˣ/(2x)` and 6.5.7. 9.2, 9.4 and 9.5 are open.
- **Layers 11–13:** Layer 11 now has 7.2.9 and, through `erfc → 0` in `|ph z| ≤ π/4`, the content of 7.2.4. It still lacks Goodwin–Staton, 7.5.13, 7.6.4–7.6.7, 7.10 beyond 7.10.2 and several Kummer forms. Layer 12 has 12.2, 12.4 and 12.1 except the Mellin–Barnes integrals 7.7.13–7.7.14, but not the continued fractions of 12.3. Layer 13 has 13.2, the zero sets of 13.3 and the `erfc` expansion of 13.1. It lacks the `erfc` remainder bounds, the zero asymptotics 7.13.1–7.13.4, the Fresnel zeros beyond the axes, and 13.5.

## The frontier

- **The remaining continued fractions**: 7.9.1–7.9.3 for `erfc`, 7.18.13 for `iⁿ erfc`, and 8.19.17 for `E_p`, whose case `p = 1` is 6.9.1. The README reduces 7.9.1 and 8.19.17 to Legendre's fraction 8.9.2, and the [backward-recurrence criterion](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/BackwardRecurrence.html#TauCeti.tendsto_convs_contFrac_of_backward) that settled 8.17.22 offers a route.
- **Where the zeros of `erf` and `erfc` lie**: the enumerations exist, and the expansions 7.13.1–7.13.4 of their real and imaginary parts remain.
- **The zeros of the Fresnel integrals (13.4)**: the simple and triple zeros at `0` and the absence of zeros on the rays `ph z ∈ (π/4)ℤ` are proved. The enumeration in `0 < ph z < π/4` and 7.13.5–7.13.7 remain.
- **The auxiliary functions `f`, `g` of the sine integrals (9.2)**: they are not defined yet, and the asymptotics 9.4 and the zeros 9.5 wait on them.
- **The generalized sine and cosine integrals (Layer 10)**: nothing has started. The large-argument expansion that 10.4 needs is in place.
