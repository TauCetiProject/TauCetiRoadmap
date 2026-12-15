# Progress log: ChernoffBoundsForBoundedSums

An append-only record of what landed on the ChernoffBoundsForBoundedSums roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"8249e797f381fc48f1e6a20a4e9239f2be6ff430","prs":[59479],"roadmap":"ChernoffBoundsForBoundedSums","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
## ChernoffBoundsForBoundedSums: 2026-12-15 to 2026-12-15 (`8249e79` to `414a5ac`)

This roadmap's first work completes Layer 1, the moment generating function bounds that feed every tail bound later in the roadmap (TauCeti#59479). For a sum of independent variables with values in `[0, 1]`, [the bounded-sum moment bound](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/MGF.html#ProbabilityTheory.iIndepFun.mgf_sum_le_prod_of_mem_Icc) compares the moment generating function, at every real `t`, with that of independent Bernoulli variables with the same means. [The Panconesi–Srinivasan bound](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/MGF.html#TauCeti.Probability.mgf_sum_le_prod_of_cylinder) does without independence: it asks only that every product `E ∏_{i ∈ T} Xᵢ` be at most `∏_{i ∈ T} qᵢ`, and it holds under any finite measure.

Both results are stated through the roadmap's organising predicates, [the upper](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/MGF.html#TauCeti.Probability.HasPoissonUpperMGF) and [lower Poisson moment bounds](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/MGF.html#TauCeti.Probability.HasPoissonLowerMGF). These come with monotonicity in the parameter, and at `t = 0` each predicate gives total mass at most `1`. The one-variable step, [a `[0, 1]`-valued variable against a Bernoulli law](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Bounded.html#TauCeti.Probability.mgf_le_one_add_integral_mul_of_mem_Icc), now lives in a general module, and the PAC-Bayes Bernoulli comparison was revised alongside it. No tail bound is yet stated for the predicates, and the relative-entropy form, sampling without replacement and set balancing have not begun.
