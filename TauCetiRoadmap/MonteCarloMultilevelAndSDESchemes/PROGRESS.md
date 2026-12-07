# Progress log: MonteCarloMultilevelAndSDESchemes

An append-only record of what landed on the MonteCarloMultilevelAndSDESchemes roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"4dde0b03c10e0c036a0872c824f647f05eab7037","prs":[52260],"roadmap":"MonteCarloMultilevelAndSDESchemes","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## MonteCarloMultilevelAndSDESchemes: 2026-12-05 to 2026-12-05 (`4dde0b0` to `2b41f50`)

The roadmap's first result is Giles's complexity theorem for multilevel Monte Carlo, in its deterministic form with level ratio 2 ([`exists_multilevel_sampleBudget`](https://taucetiproject.org/docs/TauCeti/Probability/MonteCarlo/MultilevelBudget.html#TauCeti.exists_multilevel_sampleBudget), TauCeti#52260). Suppose the bias decays like 2^(−αl), the level variances like 2^(−βl) and the level costs grow like 2^(γl). Then some finest level and integer sample sizes bring the mean square error below ε², at cost of order ε⁻² when γ < β, ε⁻²(log ε)² when β = γ, and ε^(−2−(γ−β)/α) when β < γ. Each regime is also stated as a separate theorem, for example [the balanced case](https://taucetiproject.org/docs/TauCeti/Probability/MonteCarlo/MultilevelBudget.html#TauCeti.exists_multilevel_sampleBudget_of_eq). The proof first chooses the finest level from the bias bound and then allocates the samples ([`exists_multilevel_sampleSizes_of_bias`](https://taucetiproject.org/docs/TauCeti/Probability/MonteCarlo/MultilevelBudget.html#TauCeti.exists_multilevel_sampleSizes_of_bias)), with help from a small geometric-sum bound.

This is a statement about numbers, not yet about an estimator. The multilevel estimator and its mean-square-error identity, the optimal allocation, and the estimator form of the theorem have not landed, so nothing yet connects these budgets to random samples. The rest of the roadmap has not started: the sample variance and studentized interval, the Itô–Taylor calculus, the Milstein scheme and the θ-method.
