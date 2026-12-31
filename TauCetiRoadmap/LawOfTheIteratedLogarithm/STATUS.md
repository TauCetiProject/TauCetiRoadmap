<!--tauceti-status:v1 {"roadmap":"LawOfTheIteratedLogarithm","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Kolmogorov's law (2.1) for a general variance sequence B_n → ∞ under the o-condition on m_n; Khinchin's law (2.2) is proved","state":"partial"},{"id":"Layer 3","state":"done"}],"readme_sha":"e3acc672785f4fd8f2a746703d4d172f68af1e8fbbea2f4a07dd2111642bebc7","roadmap":"LawOfTheIteratedLogarithm","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: LawOfTheIteratedLogarithm

This file documents the status of the LawOfTheIteratedLogarithm roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the roadmap's three summits are proved: the Hartman–Wintner law with its cluster set, which completes Layer 3, and Khinchin's law for sums of signs. Kolmogorov's lower exponential bound (Layer 1) is also proved. The one headline theorem still missing is Kolmogorov's law of the iterated logarithm for a general variance sequence `B_n`, so Layer 2 is partial.

### Named results

- **The Hartman–Wintner law of the iterated logarithm.** For independent, identically distributed centred summands with finite variance `σ²`, almost surely the upper and lower limits of `S_n / √(2 n log log n)` are `σ` and `−σ`. No boundedness is assumed. ([`hartman_wintner`](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/LowerHalf.html#TauCeti.Probability.hartman_wintner))
- **The Hartman–Wintner cluster set.** Under the same hypotheses, almost surely the limit points of `S_n / √(2 n log log n)` are exactly the points of `[−σ, σ]`. ([`hartman_wintner_clusterPt`](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/ClusterSet.html#TauCeti.Probability.hartman_wintner_clusterPt))
- **Khinchin's law of the iterated logarithm.** For independent fair signs, the normalised sums have upper limit `1` and lower limit `−1` almost surely, and their [cluster set](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/Khinchin.html#TauCeti.Probability.khinchin_lil_clusterPt) is `[−1, 1]`. ([`khinchin_lil`](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/Khinchin.html#TauCeti.Probability.khinchin_lil))
- **Kolmogorov's lower exponential bound.** Take a sum of independent centred variables bounded by `M`, with total variance `B`, at a level `x` where `xM/B` is small and `x²/B` is large. Then `P(S > x)` exceeds `exp(−(x²/2B)(1 + ε))`. The statement adds the hypothesis `ε ≤ 1`, which Kolmogorov's proof needs and his statement omits. ([`kolmogorov_lower_exponential_bound`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/KolmogorovExponential.html#ProbabilityTheory.iIndepFun.kolmogorov_lower_exponential_bound))
- **Finite variance is necessary.** If some moment of order below `2` is infinite, then almost surely `|S_n| / √(2 n log log n)` has upper limit `+∞` (Durrett, Exercise 8.5.1). ([`ae_limsup_abs_sum_div_sqrt_two_mul_log_log_eq_top`](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/InfiniteMoment.html#TauCeti.Probability.ae_limsup_abs_sum_div_sqrt_two_mul_log_log_eq_top))

### Notable definitions and infrastructure

- **Kolmogorov's lower bound along geometric blocks.** This is the lower half of Kolmogorov's argument for independent centred summands bounded by `η √(n / log log n)`. It assumes the averaged variances `B_n / n` converge, which is the case the Hartman–Wintner law needs. ([`ae_frequently_mul_sqrt_two_mul_log_log_lt_sum_sub`](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/LowerHalf.html#ProbabilityTheory.iIndepFun.ae_frequently_mul_sqrt_two_mul_log_log_lt_sum_sub))
- **The maximal Bernstein inequality.** It bounds the chance that some partial sum up to `n` reaches a level. The upper halves of the laws rest on it. ([`measureReal_exists_partialSum_ge_le_of_ae_le`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Bernstein/Maximal.html#ProbabilityTheory.iIndepFun.measureReal_exists_partialSum_ge_le_of_ae_le))
- **Geometric variance blocks.** If the summand bounds are `o(√B_{n+1})`, then for every `q > 1` there are monotone indices whose accumulated variances are asymptotic to `q^k`. This is the block choice the general Kolmogorov law needs. ([`exists_monotone_tendsto_sum_integral_sq_div_pow_of_ae_abs_le`](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/VarianceClock.html#TauCeti.Probability.exists_monotone_tendsto_sum_integral_sq_div_pow_of_ae_abs_le))

### Roadmap coverage

Layers 1 and 3 are done: 1.1, 3.1 and 3.2 are all proved. Layer 2 is partial. Khinchin's law (2.2) is proved, but Kolmogorov's law (2.1) is not. Its upper half exists only with a uniform variance bound, and its lower half only when `B_n / n` converges, not for a general `B_n → ∞` under the `o`-condition on `m_n`. Khinchin's law therefore did not come from 2.1, as the README planned. The roadmap's normalising function `iteratedLogScale` is not defined, and the landed statements write `√(2 n log log n)` directly.

## The frontier

- **Kolmogorov's law of the iterated logarithm (2.1).** Both block arguments have to be run along the new geometric variance blocks for an arbitrary `B_n → ∞`, with the `o`-condition `m_n = o(√(B_{n+1} / log log B_{n+1}))` taking the place of the bound `η √(n / log log n)`. The landed blocks lemma, maximal Bernstein inequality and lower exponential bound are the ingredients. The Checks of 2.1, weighted signs with polynomial and with doubling weights, would come with it.
- **The normalising function `iteratedLogScale`.** The roadmap owns it, but it is not defined. It becomes necessary once 2.1 is stated with `B_n` in place of `n`.
