<!--tauceti-status:v1 {"roadmap":"LiCoefficientsArithmeticFormula","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the closed form liCoeff_eq_arithmetic, including the polygamma values at 1/2 from Gauss's integral","state":"untouched"},{"id":"Layer 3","remaining":"vonMangoldt_logPow_sum_sub_isBigO: Abel summation with the de la Vallée Poussin remainder and identification of the limit","state":"untouched"},{"id":"Layer 4","remaining":"weilForm_re_ge_of_tsupport_subset_Icc, following Bombieri's Theorem 12","state":"untouched"}],"readme_sha":"4de68669b30e199ec8bdf73d89fc67a08402b26572bf0c62032091aea5d92644","roadmap":"LiCoefficientsArithmeticFormula","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: LiCoefficientsArithmeticFormula

This file documents the status of the LiCoefficientsArithmeticFormula roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the coefficients `η_j` of `−ζ'/ζ(1 + t) − 1/t` are defined, with their power series and the sign check `η₀ = −γ`. None of the three main theorems (the Bombieri–Lagarias closed form for `λₙ`, the arithmetic limit for `η_j`, and Yoshida's local positivity) has begun.

### Notable definitions and infrastructure

- **Lagarias's coefficients `η_j`** — [`zetaLogDerivCoeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/Coefficients.html#TauCeti.zetaLogDerivCoeff) reads `η_j` off the entire function `ζ₁ = (s − 1)ζ`, so it avoids both the pole of `ζ` and any choice of branch. Layers 2 and 3 both depend on it.
- **The expansion at `1`** — [`hasFPowerSeriesAt_neg_logDeriv_riemannZeta₁`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/Coefficients.html#TauCeti.hasFPowerSeriesAt_neg_logDeriv_riemannZeta₁) says `−ζ₁'/ζ₁` has a power series at `1` with these coefficients. [`iteratedDeriv_logDeriv_riemannZeta₁_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/Coefficients.html#TauCeti.iteratedDeriv_logDeriv_riemannZeta₁_one) turns each coefficient back into a derivative. These are the forms that the Leibniz-rule computation in 2.1 and the derivative comparison in 3.1 will need.
- **The normalization check** — [`zetaLogDerivCoeff_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/Coefficients.html#TauCeti.zetaLogDerivCoeff_zero) proves `η₀ = −γ`, which fixes the sign the README warns about. A definition through the Laurent coefficients of `ζ` itself would get this sign wrong.

### Roadmap coverage

Layer 1 (1.1, the definition of `η_j`) is done. Layers 2, 3 and 4 are untouched: nothing toward the closed form `liCoeff_eq_arithmetic`, the remainder estimate `vonMangoldt_logPow_sum_sub_isBigO`, or Bombieri's lower bound `weilForm_re_ge_of_tsupport_subset_Icc` has landed. The README's remark that each `η_j` is real is to be read off from 3.1, so it is also still open.

## The frontier

- **The closed form for `λₙ` (2.1)** — the full route remains: Li's derivative formula, the factorization of `ξ` near `1`, the polygamma values `ψ^(m)(1/2)` obtained from Gauss's integral, and the final sum over `k`. It depends on Layer 1, which is now available, and also on WeilPositivityAndLiCriterion 3.4 and AnalyticNumberTheoryPartI §1.8a.
- **The arithmetic limit for `η_j` (3.1)** — Abel summation against `ψ(x) − x`, the uniform tail bound, and the identification of the limit through `F(s) = ∫ R(x) x^(−s−1) dx`. It depends on the de la Vallée Poussin remainder over `ℚ` from ZerosOfLFunctions 8.5/8.7.
- **Yoshida's local positivity (4.1)** — Bombieri's argument (12.3)–(12.9) and the choice of `K` that works uniformly for `a < log 2`. This needs the Weil explicit formula (ZerosOfLFunctions 8.4) and Mellin convolution with decay of the transform (AnalyticNumberTheoryPartIII 9.1–9.2). It is independent of Layers 1–3.
