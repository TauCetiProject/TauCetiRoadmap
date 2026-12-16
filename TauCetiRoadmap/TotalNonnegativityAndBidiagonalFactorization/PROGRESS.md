# Progress log: TotalNonnegativityAndBidiagonalFactorization

An append-only record of what landed on the TotalNonnegativityAndBidiagonalFactorization roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"4acb288cb3396d41b7f4cb671e6b674f2342086d","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#15540"],"roadmap":"TotalNonnegativityAndBidiagonalFactorization","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
## TotalNonnegativityAndBidiagonalFactorization: 2026-12-15 to 2026-12-16 (`4acb288` to `ec0b239`)

A quiet window: one pull request (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/15540) added three small bounds to the sign-change counts behind Layer 3. A list of length `m` has [at most `m − 1` sign variations](https://taucetiproject.org/docs/TauCeti/Data/List/SignVariations/Basic.html#List.signVariations_le_length_sub_one). The maximal count `S⁺`, which signs each zero entry so as to get the most changes, is [at most `n`](https://taucetiproject.org/docs/TauCeti/Data/List/SignVariations/Max.html#TauCeti.maxSignVariations_le) on vectors of length `n + 1`, and the zero vector [attains that bound](https://taucetiproject.org/docs/TauCeti/Data/List/SignVariations/Max.html#TauCeti.maxSignVariations_zero). This is the roadmap's convention `S⁺(0) = n − 1` on `ℝⁿ`, and it is why the Gantmacher–Krein inequality needs `x ≠ 0`. That inequality, and Schoenberg's variation-diminishing theorem, are not yet stated.
