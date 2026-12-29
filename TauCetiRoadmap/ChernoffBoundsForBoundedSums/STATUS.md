<!--tauceti-status:v1 {"roadmap":"ChernoffBoundsForBoundedSums","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"b5a6f6aeb1a7d5e7888ec192ed101c0752353526b431e2d9c494a91e92b73d4f","roadmap":"ChernoffBoundsForBoundedSums","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: ChernoffBoundsForBoundedSums

This file documents the status of the ChernoffBoundsForBoundedSums roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are done. Every numbered target from 1.1 to 6.1 is in the tree index. Most of the README's worked examples are now proved too, including the hypergeometric tails. Two remain unstated: the explicit `(16/27)^{n/4}` tail and the `100 × 100` set-balancing instance.

### Named results

- **The multiplicative Chernoff bounds** — under the upper Poisson moment bound with parameter `m`, `P(S ≥ (1+δ)m) ≤ exp(−δ²m/(2+δ))`, and `≤ exp(−δ²m/3)` when `δ ≤ 1`. They hold for any source of the bound; [`HasPoissonUpperMGF.measureReal_ge_le_exp_neg_sq_mul_div_two_add`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/Tail.html#TauCeti.Probability.HasPoissonUpperMGF.measureReal_ge_le_exp_neg_sq_mul_div_two_add).
- **The quadratic lower tail** — under the lower Poisson moment bound, `P(S ≤ (1−δ)m) ≤ exp(−δ²m/2)` for every `δ ≥ 0`; [`HasPoissonLowerMGF.measureReal_le_le_exp_neg_sq_mul_div_two`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/Tail.html#TauCeti.Probability.HasPoissonLowerMGF.measureReal_le_le_exp_neg_sq_mul_div_two).
- **Hoeffding's relative-entropy bound** — for independent `[0, 1]`-valued summands whose means sum to at most `np`, `P(S ≥ qn) ≤ exp(−n klBin q p)` for `p ≤ q`. The lower tail is its mirror image, and the upper tail also holds under the Panconesi–Srinivasan condition; [`iIndepFun.measureReal_sum_ge_le_exp_klBin`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/BinaryRelativeEntropy.html#ProbabilityTheory.iIndepFun.measureReal_sum_ge_le_exp_klBin).
- **Hoeffding's comparison theorem** — for a population in a real vector space and convex `f`, the mean of `f` of a sample sum without replacement is at most its mean with replacement; [`integral_sum_sampleWithoutReplacement_le`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/ConvexOrder.html#TauCeti.Probability.integral_sum_sampleWithoutReplacement_le).
- **Chernoff bounds for the hypergeometric law** — a hypergeometric count with mean `m = nK/N` satisfies `P(H ≥ (1+δ)m) ≤ exp(−δ²m/3)` for `0 ≤ δ ≤ 1`, and `P(H ≤ (1−δ)m) ≤ exp(−δ²m/2)` for every `δ ≥ 0`; [`hypergeometricMeasure_real_ge_le_exp_neg_sq_mul_div_three`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Hypergeometric/Chernoff.html#TauCeti.Probability.hypergeometricMeasure_real_ge_le_exp_neg_sq_mul_div_three) and [`hypergeometricMeasure_real_le_le_exp_neg_sq_mul_div_two`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Hypergeometric/Chernoff.html#TauCeti.Probability.hypergeometricMeasure_real_le_le_exp_neg_sq_mul_div_two).

Set balancing is also proved: for an `r × n` matrix with entries in `[−1, 1]` and independent centred signs, some row sum reaches `√(4n log r)` with probability at most `2/r`. See [`iIndepFun.measureReal_exists_abs_sum_ge_le`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/SetBalancing.html#ProbabilityTheory.iIndepFun.measureReal_exists_abs_sum_ge_le).

### Notable definitions and infrastructure

- **The Poisson moment predicates** [`HasPoissonUpperMGF`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/MGF.html#TauCeti.Probability.HasPoissonUpperMGF) and [`HasPoissonLowerMGF`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/MGF.html#TauCeti.Probability.HasPoissonLowerMGF) connect the sources to the tails. Independent sums, the Panconesi–Srinivasan condition, both sampling schemes, and now the binomial, Poisson and hypergeometric laws all produce them. Every tail of Layers 2 and 3 consumes them.
- **The Poisson moment bounds for sampling without replacement**, [`hasPoissonMGF_sum_sampleWithoutReplacement`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/PoissonMGF.html#TauCeti.Probability.hasPoissonMGF_sum_sampleWithoutReplacement), carry the tails to finite-population samples. The hypergeometric law reaches them through [its identification with a 0/1 sample sum](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Hypergeometric/Sampling.html#Finset.map_sum_sampleWithoutReplacement_dirac_indicator).
- **Product moments without replacement** — the expected product of a set of draws is an elementary symmetric mean of the population, so a nonnegative population satisfies the Panconesi–Srinivasan condition ([`integral_prod_sampleWithoutReplacement_le`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/ProductMoments.html#TauCeti.Probability.integral_prod_sampleWithoutReplacement_le)). This gives a second route to the upper tail without replacement that does not need the convex comparison.

### Roadmap coverage

Layers 1 through 6 are all done. Layer 1 has the bounded-sum and Panconesi–Srinivasan moment bounds. Layers 2 and 3 have the exact, simplified and far tails for the predicates. Layer 4 has both relative-entropy tails and the cylinder-condition upper tail. Layer 5 has the convex comparison, the moment bounds with and without replacement, and the hypergeometric tails from its Examples. Layer 6 has set balancing. Example files check the README's coin, urn and Poisson-law cases against exact probabilities, including the cases where a bound is attained or fails.

## The frontier

- **Nothing remains on the roadmap as written.** Each numbered target, 1.1 through 6.1, is in the tree index.
- **The `(16/27)^{n/4}` tail** — the README's Layer 4 example. The value [`klBin (3/4) (1/2) = log(27/16)/4`](https://taucetiproject.org/docs/TauCeti/Examples/Probability/Moments/Poisson/Coins.html#TauCeti.Examples.PoissonChernoff.klBin_three_div_four_one_div_two) is proved, but the resulting tail `P(S ≥ 3n/4) ≤ (16/27)^{n/4}` for summands with means at most `1/2` does not appear as a result. It is a one-step corollary.
- **The `100 × 100` set-balancing instance** — the Layer 6 example, where every row sum stays below `43` outside an event of probability `1/50`, has no declaration in the tree index. It is optional.
