<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsEiLiErfIncompleteGamma","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"8.6.1 and the circle form 8.6.8","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"8.11.12 for complex z in the logarithmic sector","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"continued fraction 8.19.17 and inequalities 8.19.19-8.19.22 (7.4)","state":"partial"},{"id":"Layer 8","remaining":"8.1 checks (Ein expansion, E1(1) enclosure); inequalities 6.8.1-6.8.3, fraction 6.9.1, inverse factorial series 6.10","state":"partial"},{"id":"Layer 9","remaining":"growth Shi, Chi ~ e^x/(2x) and 6.5.7; auxiliary functions 9.2; asymptotics 9.4 and zeros 9.5","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"Goodwin-Staton, 7.5.13, series 7.6.4-7.6.7, 7.10 beyond 7.10.2, Kummer forms 7.11.2-7.11.3 and 7.11.6-7.11.8","state":"partial"},{"id":"Layer 12","remaining":"Mellin-Barnes integrals 7.7.13-7.7.14 and continued fractions 7.9.1-7.9.3 (12.3)","state":"partial"},{"id":"Layer 13","remaining":"zero asymptotics 7.13.1-7.13.4; Fresnel zero enumeration in 0 \u003c ph z \u003c pi/4 and 7.13.5-7.13.7","state":"partial"},{"id":"Layer 14","remaining":"continued fraction 7.18.13 and expansion 7.18.14","state":"partial"},{"id":"Layer 15","state":"done"}],"readme_sha":"1a369e37f02f3540bfd81975296c16b425b978c92100e6239e21dc4dce60e219","roadmap":"SpecialFunctionsEiLiErfIncompleteGamma","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: SpecialFunctionsEiLiErfIncompleteGamma

This file documents the status of the SpecialFunctionsEiLiErfIncompleteGamma roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2, 4, 6 and 15 are done. Layers 3, 5, 7 and 14 each lack one or two items. Layers 8, 9 and 11–13 are partial, and their main gaps are continued fractions, the zeros of the error and Fresnel functions, and the auxiliary functions of the sine integrals. The generalized sine and cosine integrals (Layer 10) have not begun.

### Named results

- **Pincherle's theorem** — a continued fraction `a₁/(b₁ + a₂/(b₂ + ⋯))` [converges if and only if](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/Pincherle.html#TauCeti.pincherle) its three-term recurrence has a minimal solution `f` with `f(0) ≠ 0`, and the value is then `−f(1)/f(0)`.
- **The large-argument expansion of `Γ(a, z)`** — [`z^{1−a} e^z Γ(a, z) ∼ ∑ (a − 1)⋯(a − k) z^{−k}`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/LargeArgument.html#Complex.hasAsymptoticExpansion_upperIncompleteGammaLog) holds in `|ph z| ≤ 3π/2 − δ` (DLMF 8.11.2–8.11.3).
- **The transition-point asymptotics of `P`** — with `x = a + √(2a) y`, [`P(a + 1, x) = ½ erfc(−y) − ⅓ √(2/(πa)) (1 + y²) e^{−y²} + O(a⁻¹)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Transition.html#Real.isBigO_regularizedGamma_transition_sub) uniformly for bounded `y` (DLMF 8.11.10). Its companion [8.11.11](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Transition.html#Real.tricomiIncompleteGamma_transition_isBigO) expresses `γ*(1 − a, −x)` through Dawson's integral.
- **The zeros of the error function** — `erf` has infinitely many zeros, all simple, and its zero set is [`0` together with the images of an enumeration by increasing modulus](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Erf/Zeros.html#TauCeti.Complex.exists_erf_zero_enumeration) of its zeros in the open first quadrant. `erfc` and `w` have the analogous description (DLMF §7.13(i)–(ii)).
- **The Gibbs phenomenon** — at `x = π/(2n)` the partial sums of the square wave [tend to `Si(π)/2`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/SquareWave.html#TauCeti.tendsto_sum_sin_odd_div_odd_gibbs). DLMF's bound 6.16.4 holds in a corrected form, on `|x| ≤ b < π`.

### Notable definitions and infrastructure

- [`upperIncompleteGammaLog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Continuation.html#Complex.upperIncompleteGammaLog) continues `Γ(a, z)` to the logarithmic plane. The sectorial statements beyond `|ph z| < π`, such as 8.11.3, 8.11.7 and 6.12.1, are made through it.
- [`expIntegralEin`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/ExpIntegral/Ein.html#TauCeti.expIntegralEin), the entire function `∫₀^z (1 − e^{−t})/t dt`, is the regular part of `E₁`, `Ei`, `Cin`, `Si` and `Shi`.
- [The uniform Gaussian estimate with a moving endpoint](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gaussian/SaddlePoint.html#Real.exists_abs_exp_mul_log_sub_gaussian_le) approximates `e^{a log(1 + s√(2/a)) − s√(2a)}` by `e^{−s²}(1 + (2√2/3) s³/√a)` up to `O(a⁻¹)`. It is the saddle-point step behind the transition-point formulas, and it fills a case that AsymptoticExpansions §5.2 does not cover.

### Roadmap coverage

- **Done:** Layers 1, 2, 4, 6 and 15.
- **Untouched:** Layer 10.
- **One or two items left:** Layer 3 lacks 8.6.1 and the circle form 8.6.8. A search of the tree finds neither. Layer 5 lacks only 8.11.12 for complex `z`. Its [real case](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Diagonal/Basic.html#TauCeti.isBigO_Gamma_sub_lowerIncompleteGamma_diag) and the fixed-ratio regime 8.11.6–8.11.9 are in place. Layer 7 lacks the continued fraction 8.19.17 and the inequalities 8.19.19–8.19.22. Layer 14 lacks 7.18.13–7.18.14.
- **Layer 8:** 8.2, 8.5, the expansions 6.12.1–6.12.2 and the integrals 6.14 are done. The checks of 8.1 (`Ein(z) = z − z²/4 + O(z³)` and the `E₁(1)` enclosure), the inequalities 6.8.1–6.8.3, the fraction 6.9.1 and the series 6.10 are open.
- **Layer 9:** 9.6 and 9.7 are done. 9.1 and 9.3 are done except the growth `Shi, Chi ∼ eˣ/(2x)` and 6.5.7. 9.2, 9.4 and 9.5 are open.
- **Layers 11–13:** Layer 11 lacks Goodwin–Staton, 7.5.13, 7.6.4–7.6.7, 7.10 beyond 7.10.2, and the Kummer forms 7.11.2–7.11.3 and 7.11.6–7.11.8. Layer 12 lacks the Mellin–Barnes integrals 7.7.13–7.7.14 and the continued fractions 7.9.1–7.9.3. Layer 13 now has 13.1 in full, including the [remainder bound with `csc(2|ph z|)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Erf/LargeArgument.html#TauCeti.Complex.norm_erfc_sub_sum_le_mul), and it also has 13.2, the zero sets of 13.3 and the transition point 13.5. It lacks the zero asymptotics 7.13.1–7.13.4 and most of 13.4.

## The frontier

- **The remaining continued fractions**: 7.9.1–7.9.3 for `erfc`, 7.18.13 for `iⁿ erfc`, and 8.19.17 for `E_p`, whose case `p = 1` is 6.9.1. The README reduces 7.9.1 and 8.19.17 to Legendre's fraction 8.9.2. The [backward-recurrence criterion](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/BackwardRecurrence.html#TauCeti.tendsto_convs_contFrac_of_backward) that settled 8.17.22 offers a route.
- **Where the zeros of `erf` and `erfc` lie**: the enumerations exist. What remains is the expansions 7.13.1–7.13.4 of their real and imaginary parts, which the README proposes to prove by Rouché's theorem near the asymptotic positions.
- **The zeros of the Fresnel integrals (13.4)**: the zeros at `0` and the absence of zeros on the rays `ph z ∈ (π/4)ℤ` are proved. The enumeration in `0 < ph z < π/4` and 7.13.5–7.13.7 remain.
- **The auxiliary functions `f`, `g` of the sine integrals (9.2)**: they are not defined yet. The asymptotics 9.4 and the zeros 9.5 depend on them.
- **The generalized sine and cosine integrals (Layer 10)**: nothing has started. The large-argument expansion that 10.4 needs is in place.
