<!--tauceti-status:v1 {"roadmap":"LiCoefficientsArithmeticFormula","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"identify Re W(g, g) with Bombieri's (12.3) via the explicit formula and contour shift, then state weilForm_re_ge_of_tsupport_subset_Icc","state":"partial"}],"readme_sha":"4de68669b30e199ec8bdf73d89fc67a08402b26572bf0c62032091aea5d92644","roadmap":"LiCoefficientsArithmeticFormula","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: LiCoefficientsArithmeticFormula

This file documents the status of the LiCoefficientsArithmeticFormula roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 3 are done: the coefficients `η_j`, the Bombieri–Lagarias closed form for Li's coefficients, and the arithmetic limit for `η_j` with a uniform de la Vallée Poussin remainder. Layer 4, Yoshida's local positivity, is partial. Bombieri's lower bound for the pole and archimedean side of his (12.3) is proved, but the bound has not yet been carried over to Weil's form.

### Named results

- **The Bombieri–Lagarias arithmetic formula**: for `n ≥ 1`, `λₙ = 1 − (n/2)(γ + log 4π) + ∑_{j=2}^{n} (−1)^j C(n, j)(1 − 2^(−j)) ζ(j) − ∑_{j=1}^{n} C(n, j) η_{j−1}`, which evaluates Li's coefficients without mentioning the zeros. [`liCoeff_eq_arithmetic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/DerivativeFormula.html#TauCeti.LFunctions.liCoeff_eq_arithmetic)
- **The arithmetic limit for `η_j`**: there is one `c > 0` such that for every `j`, `∑_{m ≤ x} Λ(m)(log m)^j/m − (log x)^(j+1)/(j + 1) − (−1)^j j! η_j = O(exp(−c √(log x)))`. [`vonMangoldt_logPow_sum_sub_isBigO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/ArithmeticLimit.html#TauCeti.vonMangoldt_logPow_sum_sub_isBigO)
- **The arithmetic evaluation of Li's derivative formula**: `(1/(n−1)!) dⁿ/dsⁿ[s^(n−1) log ξ(s)]` at `s = 1` equals the same right-hand side, which is the analytic core of the closed form. [`iteratedDeriv_pow_mul_log_riemannXi_one_div_factorial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/ArithmeticFormula.html#TauCeti.LFunctions.iteratedDeriv_pow_mul_log_riemannXi_one_div_factorial)
- **Bombieri's local lower bound for the pole and archimedean terms**: for `g` supported in an interval of logarithmic length `a ≤ log 2`, the pole terms of (12.3) cost at most twice `∫ |g|²`, and the leading `log(1/a)` of the digamma integral survives. [`log_sub_mul_integral_norm_sq_le_pole_add_archimedean`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/LocalPositivity.html#TauCeti.LFunctions.log_sub_mul_integral_norm_sq_le_pole_add_archimedean)
- **The digamma estimate on the critical line**: under the same support hypothesis, the integral of `Re ψ` against `|ĝ|²` is at least `(log(1/a) − C) ∫ |g|²`, with `C` independent of the position and length of the support. [`integral_re_digamma_mul_norm_mellin_sq_ge`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/LocalPositivity.html#TauCeti.LFunctions.integral_re_digamma_mul_norm_mellin_sq_ge)

### Notable definitions and infrastructure

- **Lagarias's coefficients `η_j`**: [`zetaLogDerivCoeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/Coefficients.html#TauCeti.zetaLogDerivCoeff) reads `η_j` off the entire function `ζ₁ = (s − 1)ζ`, which avoids both the pole and any choice of branch. The sign check `η₀ = −γ` separates it from the Stieltjes constants.
- **The Mellin–Plancherel identity**: [the squared norm along `Re s = 1/2` is `2π ∫ |g|²`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/Plancherel.html#MeasureTheory.MemLp.integral_norm_mellin_one_half_add_mul_I_sq). With Cauchy–Schwarz bounds for interval-supported functions, it turns Bombieri's estimates (12.4)–(12.9) into statements about `g` itself rather than its additive avatar `F`.
- **Digamma on vertical lines**: [`Re ψ(s) ≥ log |Im s| − C`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/SectorialDigamma.html#Complex.log_abs_im_sub_le_re_digamma) on each positive vertical line. This is the source of the `log(1/a)` growth.

### Roadmap coverage

Layers 1, 2 and 3 are done: the definition of `η_j` (1.1), the closed form (2.1), and the uniform remainder estimate (3.1) together with the reality of each `η_j`. Layer 4 is partial. The estimates on the archimedean side of Bombieri's (12.3) are in place, but the target `weilForm_re_ge_of_tsupport_subset_Icc` is not; a search of the tree finds no statement bounding `Re W(g, g)` from below for small support. The pieces it would connect exist. [Weil's explicit formula](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/ExplicitFormula.html#TauCeti.LFunctions.riemannZeta_weilExplicitFormula) is available for `C²` tests with compact support in `(0, ∞)`. Weil's form is already expressed as a [sum over zeros of the Mellin transform of the autocorrelation](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/WeilForm.html#TauCeti.LFunctions.weilForm_eq_tsum_mellin).

## The frontier

- **Weil's form as Bombieri's (12.3)**: apply the explicit formula to the autocorrelation of `g`, observe that the prime side vanishes because the support lies inside `(1/2, 2)`, and shift the archimedean integral from `Re s = 2` to `Re s = 1/2`. The result identifies `Re W(g, g)` with the pole-plus-archimedean expression that is already bounded. The explicit formula and the autocorrelation form of `W` are in the tree. The contour shift needs Mellin decay of the autocorrelation on vertical strips.
- **Yoshida's local positivity in Bombieri's form (4.1)**: once the identification is made, combine it with the proved lower bound to obtain `weilForm_re_ge_of_tsupport_subset_Icc`, uniformly for `0 < a < log 2`. The bounds now in the tree keep the leading `log(1/a)`, and on this range that is enough for the README's factor `log(1/a) − log log(1/a) − C` after adjusting `C`, so the final step should need no new estimate.
