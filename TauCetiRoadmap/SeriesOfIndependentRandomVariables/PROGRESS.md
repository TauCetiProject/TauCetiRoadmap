# Progress log: SeriesOfIndependentRandomVariables

An append-only record of what landed on the SeriesOfIndependentRandomVariables roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"24363996239a0b1ab5592ee4db5f9f3931232708","prs":[53154,"forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#10810"],"roadmap":"SeriesOfIndependentRandomVariables","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
## SeriesOfIndependentRandomVariables: 2026-12-04 to 2026-12-05 (`2436399` to `1b93b9e`)

The first two pieces of this roadmap are in. Kolmogorov's two-series theorem, [`ae_exists_tendsto_partialSum_of_summable_variance`](https://taucetiproject.org/docs/TauCeti/Probability/IndependentSeries/TwoSeries.html#TauCeti.Probability.ae_exists_tendsto_partialSum_of_summable_variance), says that a series of independent square-integrable real random variables converges almost surely when its means form a convergent series and its variances have finite sum. A [centred form](https://taucetiproject.org/docs/TauCeti/Probability/IndependentSeries/TwoSeries.html#TauCeti.Probability.ae_exists_tendsto_partialSum_sub_integral_of_summable_variance) needs only the variance condition (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/10810). It comes with the roadmap's [`partialSum`](https://taucetiproject.org/docs/TauCeti/Probability/IndependentSeries/PartialSum.html#TauCeti.Probability.partialSum) and a small API for it: measurability, membership in `Lᵖ`, and how partial sums behave under termwise sums, differences and increments.

On the deterministic side, Kronecker's lemma, [`tendsto_sum_div_of_tendsto_sum_div`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/Kronecker.html#TauCeti.tendsto_sum_div_of_tendsto_sum_div), landed in exactly the form the roadmap asks for: if `b` is monotone and tends to infinity and `∑ xᵢ / bᵢ` converges, then `(x₀ + ⋯ + xₙ₋₁) / bₙ → 0`, with no positivity assumed on `b`. It also comes in a [form with scalar multiplication](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/Kronecker.html#TauCeti.tendsto_inv_smul_sum_range_of_tendsto_sum_range_inv_smul) and rests on a lemma about [weighted Cesàro means](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/Cesaro/Basic.html#TauCeti.tendsto_inv_smul_sum_range_sub_smul) (TauCeti#53154).

Together these are the two inputs to Kolmogorov's strong law with norming constants, but that law has not been stated yet. Nothing has landed yet for the maximal inequalities, the three-series theorem, Lévy's equivalence theorem or the Marcinkiewicz–Zygmund law.
