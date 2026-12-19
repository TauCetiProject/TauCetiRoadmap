<!--tauceti-status:v1 {"roadmap":"SeriesOfIndependentRandomVariables","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Lévy's inequalities for symmetric summands (2.2)","state":"partial"},{"id":"Layer 3","remaining":"the three-series theorem (3.2), Lévy's equivalence theorem (3.3) and the random-sign criterion (3.4)","state":"partial"},{"id":"Layer 4","remaining":"the Marcinkiewicz–Zygmund strong law (4.2)","state":"partial"}],"readme_sha":"3fd67669aa900ffb7dbdc49a74c1dba65e2af7289c278dc9ea9975dfa6d41ff7","roadmap":"SeriesOfIndependentRandomVariables","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: SeriesOfIndependentRandomVariables

This file documents the status of the SeriesOfIndependentRandomVariables roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Kronecker's lemma (Layer 1) is done. Each later layer now has its first theorem: the Lévy–Ottaviani inequality in Layer 2, the two-series theorem in Layer 3 and Kolmogorov's strong law with norming constants in Layer 4. The three headline theorems have not begun: the three-series theorem, Lévy's equivalence theorem and the Marcinkiewicz–Zygmund strong law.

### Named results

- **Kolmogorov's strong law with norming constants** — for independent square-integrable real variables and a monotone `b` tending to infinity, summable `Var(Xᵢ) / bᵢ²` forces `(∑_{i<n} (Xᵢ − E Xᵢ)) / bₙ → 0` almost surely. It has the roadmap's name and hypotheses ([`ae_tendsto_sum_sub_integral_div`](https://taucetiproject.org/docs/TauCeti/Probability/IndependentSeries/NormingConstants.html#TauCeti.Probability.ae_tendsto_sum_sub_integral_div)).
- **The Lévy–Ottaviani inequality** — let `c` bound from below the probabilities that the tail blocks `Sₙ − S_k` stay within `a`. Then `c` times the probability that some partial sum exceeds `2a` in absolute value is at most the probability that `Sₙ` exceeds `a`. It is proved for real variables ([`mul_measureReal_exists_two_mul_lt_abs_partialSum_le`](https://taucetiproject.org/docs/TauCeti/Probability/IndependentSeries/LevyOttaviani.html#ProbabilityTheory.iIndepFun.mul_measureReal_exists_two_mul_lt_abs_partialSum_le)) and for almost-everywhere measurable variables in a seminormed group ([`mul_measureReal_exists_two_mul_lt_norm_partialSum_le`](https://taucetiproject.org/docs/TauCeti/Probability/IndependentSeries/LevyOttaviani.html#ProbabilityTheory.iIndepFun.mul_measureReal_exists_two_mul_lt_norm_partialSum_le)).
- **Kolmogorov's two-series theorem** — a series of independent square-integrable real variables converges almost surely when its means form a convergent series and its variances have finite sum ([`ae_exists_tendsto_partialSum_of_summable_variance`](https://taucetiproject.org/docs/TauCeti/Probability/IndependentSeries/TwoSeries.html#TauCeti.Probability.ae_exists_tendsto_partialSum_of_summable_variance)). A [centred form](https://taucetiproject.org/docs/TauCeti/Probability/IndependentSeries/TwoSeries.html#TauCeti.Probability.ae_exists_tendsto_partialSum_sub_integral_of_summable_variance) needs only the variance condition.
- **Kronecker's lemma** — for a monotone `b` tending to infinity, convergence of `∑ xᵢ / bᵢ` forces `(x₀ + ⋯ + xₙ₋₁) / bₙ → 0`, with no positivity assumed on `b` ([`tendsto_sum_div_of_tendsto_sum_div`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/Kronecker.html#TauCeti.tendsto_sum_div_of_tendsto_sum_div)).

### Notable definitions and infrastructure

- **Partial sums of a random sequence**: [`partialSum`](https://taucetiproject.org/docs/TauCeti/Probability/IndependentSeries/PartialSum.html#TauCeti.Probability.partialSum) is the roadmap's `Sₙ`. It has lemmas for measurability, `Lᵖ` membership, increments and almost-everywhere congruence, so all statements about `Sₙ` and the blocks `Sₙ − S_k` share one vocabulary.
- **A maximal Chernoff bound for independent sums** ([`measureReal_exists_partialSum_ge_le_exp_mul_mgf`](https://taucetiproject.org/docs/TauCeti/Probability/IndependentSeries/MaximalChernoff.html#ProbabilityTheory.iIndepFun.measureReal_exists_partialSum_ge_le_exp_mul_mgf)) bounds the probability that some partial sum is large by the moment generating function. The roadmap does not ask for it, but it sits beside the Layer 2 inequalities.

### Roadmap coverage

Layer 1 is done. Layer 2 is partial: 2.1, the Lévy–Ottaviani inequality, is proved, but 2.2, Lévy's inequalities for general symmetric summands, has not landed. The only Lévy-type reflection inequality in the tree is for Rademacher sums on the sign cube. Layer 3 is partial: 3.1 is proved, and nothing exists for 3.2 (`truncate`, `ThreeSeries`, the three-series theorem), 3.3 or 3.4. Layer 4 is partial: 4.1 is proved and 4.2 is not.

## The frontier

- **Lévy's equivalence theorem, in-probability half (3.3)**: its input, the Lévy–Ottaviani inequality, is now in place. What remains is to show that convergence in probability of the partial sums implies almost sure convergence to the same limit. The convergence-in-distribution half needs characteristic-function work as well.
- **The random-sign criterion, sufficiency half (3.4)**: `∑ aᵢ² < ∞` should give almost sure convergence of `∑ aᵢ εᵢ` directly from the two-series theorem and Tau Ceti's Rademacher law. The converse waits on 3.2.
- **Lévy's inequalities for symmetric summands (2.2)**: the first-passage argument of 2.1 carries over, with symmetry giving the constant `2`. Only the sign-cube special case exists.
- **The three-series theorem (3.2)**: `truncate` and `ThreeSeries` need defining. Sufficiency should then follow from 3.1 and the first Borel–Cantelli lemma. Necessity also needs a characteristic-function bound for bounded centred variables, or the Lindeberg–Feller theorem from MathematicalStatisticsAsymptotic.
- **The Marcinkiewicz–Zygmund strong law (4.2)**: this is the summit. Kronecker's lemma and the two-series theorem are both present. It still needs a truncation and Borel–Cantelli argument for each range of `p`.
