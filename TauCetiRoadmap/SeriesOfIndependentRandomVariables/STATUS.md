<!--tauceti-status:v1 {"roadmap":"SeriesOfIndependentRandomVariables","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Lévy–Ottaviani inequality (2.1) and Lévy's inequalities for symmetric summands (2.2)","state":"untouched"},{"id":"Layer 3","remaining":"the three-series theorem (3.2), Lévy's equivalence theorem (3.3) and the random-sign criterion (3.4)","state":"partial"},{"id":"Layer 4","remaining":"Kolmogorov's strong law with norming constants (4.1) and the Marcinkiewicz–Zygmund strong law (4.2)","state":"untouched"}],"readme_sha":"3fd67669aa900ffb7dbdc49a74c1dba65e2af7289c278dc9ea9975dfa6d41ff7","roadmap":"SeriesOfIndependentRandomVariables","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: SeriesOfIndependentRandomVariables

This file documents the status of the SeriesOfIndependentRandomVariables roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Kronecker's lemma (Layer 1) is done, and Layer 3 has its first theorem, the two-series theorem. The maximal inequalities of Layer 2, the rest of Layer 3 (the three-series theorem, Lévy's equivalence theorem, the random-sign criterion) and both strong laws of Layer 4 have not started.

### Named results

- **Kolmogorov's two-series theorem** — a series of independent square-integrable real random variables converges almost surely when its means form a convergent series and its variances have finite sum ([`ae_exists_tendsto_partialSum_of_summable_variance`](https://taucetiproject.org/docs/TauCeti/Probability/IndependentSeries/TwoSeries.html#TauCeti.Probability.ae_exists_tendsto_partialSum_of_summable_variance)). The centred variant needs only the variance condition ([`ae_exists_tendsto_partialSum_sub_integral_of_summable_variance`](https://taucetiproject.org/docs/TauCeti/Probability/IndependentSeries/TwoSeries.html#TauCeti.Probability.ae_exists_tendsto_partialSum_sub_integral_of_summable_variance)).
- **Kronecker's lemma** — for a monotone `b` tending to infinity, convergence of `∑ xᵢ / bᵢ` forces `(x₀ + ⋯ + xₙ₋₁) / bₙ → 0`, with no positivity assumed on `b` ([`tendsto_sum_div_of_tendsto_sum_div`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/Kronecker.html#TauCeti.tendsto_sum_div_of_tendsto_sum_div)). A version with scalar multiplication sits beside it ([`tendsto_inv_smul_sum_range_of_tendsto_sum_range_inv_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/Kronecker.html#TauCeti.tendsto_inv_smul_sum_range_of_tendsto_sum_range_inv_smul)).

### Notable definitions and infrastructure

- **Partial sums of a random sequence** — [`partialSum`](https://taucetiproject.org/docs/TauCeti/Probability/IndependentSeries/PartialSum.html#TauCeti.Probability.partialSum) is the roadmap's `Sₙ`, with the empty sum equal to `0`. It comes with measurability, `Lᵖ` membership and increment lemmas, so every later statement about `Sₙ` and its blocks `Sₙ − S_k` has a common vocabulary.
- **Weighted Cesàro means** — if `uₙ → l`, then so do the averages of `u` weighted by the increments of a monotone scale tending to infinity ([`tendsto_inv_smul_sum_range_sub_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/Cesaro/Basic.html#TauCeti.tendsto_inv_smul_sum_range_sub_smul)). This is the averaging step behind Kronecker's lemma.

### Roadmap coverage

Layer 1 is done: 1.1 is proved under the roadmap's own name and hypotheses. Layer 3 is partial: 3.1 (the two-series theorem) is proved, while 3.2 (the three-series theorem with `truncate` and `ThreeSeries`), 3.3 (Lévy's equivalence theorem) and 3.4 (series with random signs) have not landed. Layers 2 and 4 are untouched. `partialSum`, which the roadmap introduces in 2.1, exists, but neither the Lévy–Ottaviani inequality nor Lévy's inequalities for symmetric summands does, and neither strong law has been stated.

## The frontier

- **Kolmogorov's strong law with norming constants (4.1)** — its two inputs, 1.1 and 3.1, are both in place. What remains is to apply the two-series theorem to `(Xᵢ − E Xᵢ) / bᵢ`, moving the finitely many indices with `bᵢ ≤ 0` into a prefix, and then apply Kronecker's lemma.
- **The random-sign criterion, sufficiency half (3.4)** — `∑ aᵢ² < ∞` implies almost sure convergence of `∑ aᵢ εᵢ`. This follows directly from 3.1 and Tau Ceti's Rademacher moments. The converse waits on 3.2.
- **The Lévy–Ottaviani inequality (2.1)** — nothing about it has landed yet, and it needs only Mathlib's block independence. It unlocks the in-probability half of Lévy's equivalence theorem (3.3).
- **The three-series theorem (3.2)** — sufficiency should follow from 3.1 and the first Borel–Cantelli lemma once `truncate` and `ThreeSeries` are defined. Necessity also needs the characteristic-function bound for bounded centred variables, or the Lindeberg–Feller theorem from MathematicalStatisticsAsymptotic.
- **The Marcinkiewicz–Zygmund strong law (4.2)** — the summit. It needs 1.1 and 3.1, which are present, together with a truncation and Borel–Cantelli argument for each range of `p`.
