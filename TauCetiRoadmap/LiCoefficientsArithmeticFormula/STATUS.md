<!--tauceti-status:v1 {"roadmap":"LiCoefficientsArithmeticFormula","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"weilForm_re_ge_of_tsupport_subset_Icc, following Bombieri's Theorem 12 via the Weil explicit formula and Mellin convolution","state":"untouched"}],"readme_sha":"4de68669b30e199ec8bdf73d89fc67a08402b26572bf0c62032091aea5d92644","roadmap":"LiCoefficientsArithmeticFormula","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: LiCoefficientsArithmeticFormula

This file documents the status of the LiCoefficientsArithmeticFormula roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 3 are done. The coefficients `η_j` are defined, the Bombieri–Lagarias closed form for Li's coefficients is in the tree, and the arithmetic limit for `η_j` with a uniform de la Vallée Poussin remainder is proved. Layer 4, Yoshida's local positivity of Weil's form, has not begun.

### Named results

- **The Bombieri–Lagarias arithmetic formula**: for `n ≥ 1`, `λₙ = 1 − (n/2)(γ + log 4π) + ∑_{j=2}^{n} (−1)^j C(n, j)(1 − 2^(−j)) ζ(j) − ∑_{j=1}^{n} C(n, j) η_{j−1}`. This evaluates Li's coefficients without reference to the zeros. [`liCoeff_eq_arithmetic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/DerivativeFormula.html#TauCeti.LFunctions.liCoeff_eq_arithmetic)
- **The arithmetic evaluation of Li's derivative formula**: the same right-hand side equals `(1/(n−1)!) dⁿ/dsⁿ[s^(n−1) log ξ(s)]` at `s = 1`. This is the analytic core of the closed form, combined with [Li's derivative formula](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/DerivativeFormula.html#TauCeti.LFunctions.liCoeff_eq_iteratedDeriv). [`iteratedDeriv_pow_mul_log_riemannXi_one_div_factorial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/ArithmeticFormula.html#TauCeti.LFunctions.iteratedDeriv_pow_mul_log_riemannXi_one_div_factorial)
- **The arithmetic limit for `η_j`**: there is one `c > 0` such that for every `j`, `∑_{m ≤ x} Λ(m)(log m)^j/m − (log x)^(j+1)/(j + 1) − (−1)^j j! η_j = O(exp(−c √(log x)))`. [`vonMangoldt_logPow_sum_sub_isBigO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/ArithmeticLimit.html#TauCeti.vonMangoldt_logPow_sum_sub_isBigO)
- **Reality of the `η_j`**: each `η_j` is real, read off from the limit above, as the README intends. [`zetaLogDerivCoeff_im`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/ArithmeticLimit.html#TauCeti.zetaLogDerivCoeff_im)

### Notable definitions and infrastructure

- **Lagarias's coefficients `η_j`**: [`zetaLogDerivCoeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/Coefficients.html#TauCeti.zetaLogDerivCoeff) reads `η_j` off the entire function `ζ₁ = (s − 1)ζ`, which avoids both the pole and any branch choice. The sign check [`η₀ = −γ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/Coefficients.html#TauCeti.zetaLogDerivCoeff_zero) separates it from the Stieltjes constants.
- **The splitting of `ξ'/ξ`**: [`logDeriv_riemannXi`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/Li/ArithmeticFormula.html#TauCeti.LFunctions.logDeriv_riemannXi) writes `ξ'/ξ = 1/s + Γℝ'/Γℝ + ζ₁'/ζ₁`, including at `s = 1`. Together with the [higher derivatives of `Γℝ'/Γℝ` as polygamma values](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/LogDeriv.html#Complex.iteratedDeriv_logDeriv_Gammaℝ), it reduces the closed form to coefficient bookkeeping.
- **The Dirichlet series of `Λ(n)(log n)^j`**: [`LSeries_logPowMul_vonMangoldt_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/Taylor.html#TauCeti.LSeries_logPowMul_vonMangoldt_eq) expresses it through derivatives of `ζ₁'/ζ₁`. This is what identifies the limit in Layer 3 with `η_j`.

### Roadmap coverage

Layers 1, 2 and 3 are done: the definition of `η_j` (1.1), the closed form `liCoeff_eq_arithmetic` (2.1), and the uniform remainder estimate `vonMangoldt_logPow_sum_sub_isBigO` (3.1), along with the reality of the `η_j`. Layer 4 is untouched: a search for Bombieri's lower bound `weilForm_re_ge_of_tsupport_subset_Icc`, or anything on positivity of Weil's form for small support, finds nothing. The definition [`weilForm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Zeros/Completion/RiemannZeta/WeilForm.html#TauCeti.LFunctions.weilForm), with its summability and the reality of `W(g, g)`, is available from the supplier roadmap.

## The frontier

- **Yoshida's local positivity in Bombieri's form (4.1)**: the whole of Bombieri's argument remains. It needs the autocorrelation `φ = g ⋆ g*` fed into the Weil explicit formula, the shift of the archimedean term to `Re s = 1/2` (his (12.3)), and the estimates (12.4)–(12.9) with `K = (1/a)(1 + log(1/a))⁻¹`, uniform for `0 < a < log 2`. The README routes it through the Weil explicit formula of ZerosOfLFunctions 8.4 and the Mellin convolution and decay results of AnalyticNumberTheoryPartIII 9.1–9.2. This report has not established whether those are in place.
