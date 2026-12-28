<!--tauceti-status:v1 {"roadmap":"ChernoffBoundsForBoundedSums","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"b5a6f6aeb1a7d5e7888ec192ed101c0752353526b431e2d9c494a91e92b73d4f","roadmap":"ChernoffBoundsForBoundedSums","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ChernoffBoundsForBoundedSums

This file documents the status of the ChernoffBoundsForBoundedSums roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are done. The tree index holds every numbered target in the README: the moment bounds, the multiplicative tails for the Poisson moment predicates, Hoeffding's relative-entropy bound, Hoeffding's comparison theorem with its consequence for sampling without replacement, and set balancing.

### Named results

- **The multiplicative Chernoff bounds** — if `S` has the upper Poisson moment bound with parameter `m`, then `P(S ≥ (1+δ)m) ≤ exp(−δ²m/(2+δ))`, and `≤ exp(−δ²m/3)` when `δ ≤ 1`. Both are stated for any source of the moment bound; [`HasPoissonUpperMGF.measureReal_ge_le_exp_neg_sq_mul_div_two_add`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/Tail.html#TauCeti.Probability.HasPoissonUpperMGF.measureReal_ge_le_exp_neg_sq_mul_div_two_add).
- **The quadratic lower tail** — under the lower Poisson moment bound, `P(S ≤ (1−δ)m) ≤ exp(−δ²m/2)` for every `δ ≥ 0`, including the range `δ > 1`, where the probability is zero; [`HasPoissonLowerMGF.measureReal_le_le_exp_neg_sq_mul_div_two`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/Tail.html#TauCeti.Probability.HasPoissonLowerMGF.measureReal_le_le_exp_neg_sq_mul_div_two).
- **Hoeffding's relative-entropy bound** — for independent `[0, 1]`-valued summands whose means sum to at most `np`, `P(S ≥ qn) ≤ exp(−n klBin q p)` for `p ≤ q`, including the boundary values. The lower tail is its mirror, and the upper tail also holds under the Panconesi–Srinivasan condition; [`iIndepFun.measureReal_sum_ge_le_exp_klBin`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/BinaryRelativeEntropy.html#ProbabilityTheory.iIndepFun.measureReal_sum_ge_le_exp_klBin).
- **Hoeffding's comparison theorem** — for a population in a real vector space and convex `f`, the mean of `f` of a sample sum without replacement is at most its mean with replacement. It is proved by averaging over permutations of the population; [`integral_sum_sampleWithoutReplacement_le`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/ConvexOrder.html#TauCeti.Probability.integral_sum_sampleWithoutReplacement_le).
- **Set balancing** — for an `r × n` matrix with entries in `[−1, 1]` and independent centred `[−1, 1]`-valued `Xⱼ`, some row sum reaches `√(4n log r)` in absolute value with probability at most `2/r`; [`iIndepFun.measureReal_exists_abs_sum_ge_le`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/SetBalancing.html#ProbabilityTheory.iIndepFun.measureReal_exists_abs_sum_ge_le).

### Notable definitions and infrastructure

- **The Poisson moment predicates** [`HasPoissonUpperMGF`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/MGF.html#TauCeti.Probability.HasPoissonUpperMGF) and [`HasPoissonLowerMGF`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/MGF.html#TauCeti.Probability.HasPoissonLowerMGF) are the interface between sources and tails. Independent sums, the Panconesi–Srinivasan condition and both sampling schemes produce them, and every tail bound of Layers 2 and 3 consumes them. They are invariant under pushforward of the law, which is how the sampling results reach them.
- **The Poisson moment bounds for sampling without replacement**, [`hasPoissonMGF_sum_sampleWithoutReplacement`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/PoissonMGF.html#TauCeti.Probability.hasPoissonMGF_sum_sampleWithoutReplacement), make every multiplicative tail available for hypergeometric counts and other finite-population samples.
- **The row-wise union bound** [`iIndepFun.measureReal_exists_abs_sum_mul_ge_le_of_sum_sq_le`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/SubgaussianTail.html#ProbabilityTheory.iIndepFun.measureReal_exists_abs_sum_mul_ge_le_of_sum_sq_le) bounds the chance that some row of a linear map, applied to independent sub-Gaussian coordinates, exceeds a threshold. Set balancing is one instance of it.

### Roadmap coverage

Every layer is done. Layer 1 (1.1, 1.2) was already complete. Layers 2 and 3 now have the exact and simplified tails and the far tail `2^(−R)`, all stated for the predicates rather than for binomial laws only. Layer 4 has both relative-entropy tails for independent sums and the upper tail under the cylinder condition. Layer 5 has the convex comparison and the Poisson moment bounds without replacement, as well as with replacement. Layer 6 has set balancing.

## The frontier

- **Nothing remains on the roadmap as written.** The tree index holds a declaration for each numbered target, 1.1 through 6.1.
- **Uses of the tails** — the README's worked examples, such as the hypergeometric tails and `P(S ≥ 3n/4) ≤ (16/27)^{n/4}`, do not appear in the tree index as separate results. They are optional, and each is now a short corollary of the results above.
