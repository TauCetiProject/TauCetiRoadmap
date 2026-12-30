# Progress log: AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials

An append-only record of what landed on the AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"fdf2e0f2580ef97d66d0187a32e83c9b6c0b7438","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#16683"],"roadmap":"AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
## AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials: 2026-12-18 to 2026-12-19 (`fdf2e0f` to `9c8134d`)

The Mehler–Heine limit for Laguerre polynomials is now proved ([`Polynomial.tendstoLocallyUniformly_laguerre_mehlerHeine`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Laguerre/MehlerHeine.html#Polynomial.tendstoLocallyUniformly_laguerre_mehlerHeine), https://git.taucetiproject.org/taucetiproject/tauceti/pulls/16683). It says that for every complex `α`, `n^{−α} Lₙ^{(α)}(z/n)` converges locally uniformly on `ℂ` to the regularized hypergeometric function `₀F̃₁(; α + 1; −z)`, which is `z^{−α/2} J_α(2√z)` wherever that Bessel expression is defined. The roadmap only asks for real `α`, so this is more general than the target. The Jacobi limit was already in the tree, so both Mehler–Heine targets of Layer 4 are now done.

The proof uses a Tannery theorem for power series. If the coefficients converge term by term and are dominated by a sequence that stays summable against every power `Rᵏ`, the series converge uniformly on closed balls ([`tendstoUniformlyOn_tsum_mul_pow_of_dominated`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Group/Tannery.html#TauCeti.tendstoUniformlyOn_tsum_mul_pow_of_dominated)) and so locally uniformly on `ℂ` ([`tendstoLocallyUniformly_tsum_mul_pow_of_dominated`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Group/Tannery.html#TauCeti.tendstoLocallyUniformly_tsum_mul_pow_of_dominated)). The coefficient that the Jacobi and Laguerre expansions share now has its own module, shared by both proofs. That module holds its Pochhammer formula, its limit `1/Γ(α + i + 1)` and the uniform bound that dominated convergence needs.
