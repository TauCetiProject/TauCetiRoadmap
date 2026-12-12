# Progress log: LiCoefficientsArithmeticFormula

An append-only record of what landed on the LiCoefficientsArithmeticFormula roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"a9f67ee5d2e3953775f26f3136548ca71d50fa7d","prs":[52942],"roadmap":"LiCoefficientsArithmeticFormula","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## LiCoefficientsArithmeticFormula: 2026-12-04 to 2026-12-05 (`a9f67ee` to `2b41f50`)

The first layer of the roadmap is in place: Lagarias's coefficients `η_j` are now defined as [`zetaLogDerivCoeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/Coefficients.html#TauCeti.zetaLogDerivCoeff), the Taylor coefficients at `1` of the negative logarithmic derivative of the entire function `ζ₁(s) = (s − 1)ζ(s)` (TauCeti#52942). Defining them through `ζ₁` rather than `ζ` avoids both the pole and any choice of branch. The definition comes with [the power series expansion](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/Coefficients.html#TauCeti.hasFPowerSeriesAt_neg_logDeriv_riemannZeta₁) of `−ζ₁'/ζ₁` at `1` with these coefficients, two ways of moving between `η_j` and the `j`th derivative there ([one](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/Coefficients.html#TauCeti.zetaLogDerivCoeff_eq_neg_div), [the other](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/Coefficients.html#TauCeti.iteratedDeriv_logDeriv_riemannZeta₁_one)), and the sign check [`η₀ = −γ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/Coefficients.html#TauCeti.zetaLogDerivCoeff_zero), which separates `η_j` from the Stieltjes constants.

None of the three theorems has started: the closed arithmetic formula for Li's coefficients, the prime-power limit for `η_j`, and Yoshida's local positivity of Weil's form are all still to come.
