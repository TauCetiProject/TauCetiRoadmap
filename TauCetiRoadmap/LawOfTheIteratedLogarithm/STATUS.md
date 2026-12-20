<!--tauceti-status:v1 {"roadmap":"LawOfTheIteratedLogarithm","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Kolmogorov's law (2.1): block and Borel–Cantelli arguments on top of the landed maximal Bernstein inequality; Khinchin's law (2.2) as its corollary","state":"partial"},{"id":"Layer 3","remaining":"the bounded-part block estimate and the Hartman–Wintner law (3.1); the cluster set (3.2) then follows from the landed reduction","state":"partial"}],"readme_sha":"e3acc672785f4fd8f2a746703d4d172f68af1e8fbbea2f4a07dd2111642bebc7","roadmap":"LawOfTheIteratedLogarithm","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: LawOfTheIteratedLogarithm

This file documents the status of the LawOfTheIteratedLogarithm roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, Kolmogorov's lower exponential bound, is proved. Layers 2 and 3 are partial: neither law of the iterated logarithm has landed, but the maximal inequality behind Kolmogorov's law, the truncation remainder and second-moment asymptotics of the Hartman–Wintner argument, and the reduction of the cluster set to the Hartman–Wintner law are all in place.

### Named results

- **Kolmogorov's lower exponential bound** — for a sum of independent centred variables bounded by `M`, with total variance `B`, at a level `x` where `xM/B` is small and `x²/B` large, `P(S > x)` exceeds `exp(−(x²/2B)(1 + ε))`. The statement carries the extra hypothesis `ε ≤ 1`, which Kolmogorov's statement lacks but his proof uses. ([`kolmogorov_lower_exponential_bound`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/KolmogorovExponential.html#ProbabilityTheory.iIndepFun.kolmogorov_lower_exponential_bound))
- **The maximal Bernstein inequality** — for independent centred square-integrable summands bounded above, the probability that some partial sum up to `n` reaches a level obeys a Bernstein-type exponential bound, the estimate the upper half of Kolmogorov's law needs. ([`measureReal_exists_partialSum_ge_le_of_ae_le`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Bernstein/Maximal.html#ProbabilityTheory.iIndepFun.measureReal_exists_partialSum_ge_le_of_ae_le), [two-sided](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Bernstein/Maximal.html#ProbabilityTheory.iIndepFun.measureReal_exists_abs_partialSum_ge_le_of_abs_le))
- **The cluster set of normalised sums is an interval** — for identically distributed summands with a finite `p`-th moment and a normalising sequence growing at least like `n^(1/p)` with successive ratios tending to `1`, almost surely the limit points of `S_n / a_n` are exactly the points between its lower and upper limits. With the Hartman–Wintner law this yields the cluster set `[−σ, σ]` of 3.2. ([`ae_mapClusterPt_sum_div_iff_of_identDistrib`](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/ClusterSet.html#TauCeti.Probability.ae_mapClusterPt_sum_div_iff_of_identDistrib))
- **Negligibility of the truncation remainder** — for identically distributed square-integrable summands truncated at `η √(k / log log k)` and recentred, the sum of the discarded parts is almost surely `o(√(n log log n))`: the remainder half of the route to 3.1. ([`ae_tendsto_sum_sub_integral_sub_centeredTruncation_div_sqrt_mul_log_log`](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/TruncationRemainder.html#TauCeti.Probability.ae_tendsto_sum_sub_integral_sub_centeredTruncation_div_sqrt_mul_log_log))

### Notable definitions and infrastructure

- **Kolmogorov's error term** — [`kolmogorovEpsilon`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/KolmogorovExponential.html#TauCeti.kolmogorovEpsilon), with [a criterion](https://taucetiproject.org/docs/TauCeti/Probability/Moments/KolmogorovExponential.html#TauCeti.kolmogorovEpsilon_le_iff) that turns a cutoff on it into two squared bounds, so the lower bound is easy to apply with `ε` small.
- **Second moments of the truncations** — the recentred truncations of an identically distributed square-integrable sequence have second moments tending to `σ²`, and [their running sums grow like `n σ²`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/CenteredTruncation.html#TauCeti.Probability.tendsto_sum_integral_centeredTruncation_sq_div_of_identDistrib); together with lemmas that `log log` ignores constant factors, this lets the bounded part be normalised by `√(n log log n)` rather than by its own variance.
- **A Kronecker-style summation lemma** — if a scale `d` increases to infinity and `∑ ‖z k‖ / d k` converges, [the partial sums of `z` are `o(d n)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/NormalizedSum.html#TauCeti.tendsto_inv_smul_sum_range_of_summable_norm_div); this is the summation by parts the route carries out inside 3.1.

### Roadmap coverage

Layer 1 is done: its single milestone, 1.1, is proved. Layer 2 is partial only in the sense that its upper-half tool, the maximal Bernstein inequality, has landed; neither Kolmogorov's law (2.1) nor Khinchin's law (2.2) is proved. Layer 3 is partial: the truncation remainder of 3.1, the second-moment asymptotics of the bounded part, and the reduction of 3.2 to 3.1 are done; the bounded-part block estimate, the Hartman–Wintner law itself and the final cluster-set statement are not.

## The frontier

- **Kolmogorov's law of the iterated logarithm (2.1)** — the upper half now needs only the geometric choice of blocks, Bernstein's bound on the moment generating function and the first Borel–Cantelli lemma on top of the maximal inequality. The lower half applies the proved lower exponential bound to independent block sums with the second Borel–Cantelli lemma, including the mutual independence of the block events.
- **The bounded part of the Hartman–Wintner law (3.1)** — show that the truncated, recentred sums have upper limit within `σ(1 ± c(η))`, repeating the block arguments of 2.1 with error terms controlled by `η`, then let `η → 0` and add the landed remainder result. In practice this shares and waits on the block machinery of 2.1.
- **The cluster set (3.2)** — reduced to 3.1: with `p = 2` and the `√(2 n log log n)` scale, checking the normalisation hypotheses and supplying the limits `±σ` finishes it.
- **The normalising function `iteratedLogScale`** — owned by the roadmap and used in every statement of Layers 2 and 3, but not yet defined; the landed results use `√(n log log n)` or a general normalising sequence directly.
- **Khinchin's law (2.2)** — a corollary of 2.1 with `B_n = n` and `m_n = 1`, once 2.1 is in.
