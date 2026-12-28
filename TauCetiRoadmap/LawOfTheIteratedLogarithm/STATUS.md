<!--tauceti-status:v1 {"roadmap":"LawOfTheIteratedLogarithm","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Kolmogorov's law (2.1) for general B_n with both halves; Khinchin's law (2.2) as its corollary","state":"partial"},{"id":"Layer 3","remaining":"the lower half of the Hartman–Wintner law (upper limit reaches σ) via blocks and the second Borel–Cantelli lemma; then the cluster set (3.2)","state":"partial"}],"readme_sha":"e3acc672785f4fd8f2a746703d4d172f68af1e8fbbea2f4a07dd2111642bebc7","roadmap":"LawOfTheIteratedLogarithm","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: LawOfTheIteratedLogarithm

This file documents the status of the LawOfTheIteratedLogarithm roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, Kolmogorov's lower exponential bound, is proved. In Layer 3, the upper half of the Hartman–Wintner law (upper limit at most `σ`, lower limit at least `−σ`) is proved, and the cluster set has already been reduced to the full law. In every layer above Layer 1, what is missing is the lower half: no law of the iterated logarithm is yet proved as an equality, and Khinchin's law has not begun.

### Named results

- **Kolmogorov's lower exponential bound**: take a sum of independent centred variables bounded by `M`, with total variance `B`, at a level `x` where `xM/B` is small and `x²/B` is large. Then `P(S > x)` exceeds `exp(−(x²/2B)(1 + ε))`. The statement adds the hypothesis `ε ≤ 1`, which Kolmogorov's statement lacks but his proof uses. ([`kolmogorov_lower_exponential_bound`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/KolmogorovExponential.html#ProbabilityTheory.iIndepFun.kolmogorov_lower_exponential_bound))
- **The upper half of the Hartman–Wintner law**: for independent, identically distributed centred summands with variance `σ²`, almost surely the upper limit of `S_n / √(2 n log log n)` is at most `σ` and, by symmetry, the lower limit is at least `−σ`. ([`ae_limsup_sum_div_sqrt_two_mul_log_log_le_of_identDistrib`](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/UpperHalf.html#TauCeti.Probability.ae_limsup_sum_div_sqrt_two_mul_log_log_le_of_identDistrib), [`ae_neg_le_liminf_sum_div_sqrt_two_mul_log_log_of_identDistrib`](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/UpperHalf.html#TauCeti.Probability.ae_neg_le_liminf_sum_div_sqrt_two_mul_log_log_of_identDistrib))
- **Kolmogorov's upper bound for bounded summands**: take independent centred summands with second moments at most `v` and almost-sure bounds `η √(n / log log n)`. Their partial sums are almost surely eventually controlled on the `√(2 v n log log n)` scale. This is the upper half of Kolmogorov's argument with a uniform variance bound, not yet with a general `B_n`. ([`ae_eventually_sum_le_mul_sqrt_two_mul_log_log`](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/UpperHalf.html#ProbabilityTheory.iIndepFun.ae_eventually_sum_le_mul_sqrt_two_mul_log_log))
- **The maximal Bernstein inequality**: for independent centred square-integrable summands bounded above, the probability that *some* partial sum up to `n` reaches a level obeys a Bernstein-type exponential bound. ([`measureReal_exists_partialSum_ge_le_of_ae_le`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Bernstein/Maximal.html#ProbabilityTheory.iIndepFun.measureReal_exists_partialSum_ge_le_of_ae_le))
- **The cluster set of normalised sums is an interval**: take identically distributed summands with a finite `p`-th moment, and a normalising sequence that grows at least like `n^(1/p)` with successive ratios tending to `1`. Almost surely the limit points of `S_n / a_n` are exactly the points between its lower and upper limits. ([`ae_mapClusterPt_sum_div_iff_of_identDistrib`](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/ClusterSet.html#TauCeti.Probability.ae_mapClusterPt_sum_div_iff_of_identDistrib))

### Notable definitions and infrastructure

- **Negligibility of the truncation remainder**: once identically distributed square-integrable summands are truncated at `η √(k / log log k)` and recentred, the discarded parts sum to `o(√(n log log n))` almost surely. This reduces 3.1 to bounded summands. ([`ae_tendsto_sum_sub_integral_sub_centeredTruncation_div_sqrt_mul_log_log`](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/TruncationRemainder.html#TauCeti.Probability.ae_tendsto_sum_sub_integral_sub_centeredTruncation_div_sqrt_mul_log_log))
- **Kolmogorov's error term**: [`kolmogorovEpsilon`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/KolmogorovExponential.html#TauCeti.kolmogorovEpsilon) comes with a criterion that turns a cutoff on it into two squared bounds. This makes the lower exponential bound easy to apply with `ε` small.
- **Geometric blocks**: the integer parts of consecutive powers of `c` have [ratio tending to `1/c`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/FloorPow.html#TauCeti.tendsto_nat_floor_pow_div_nat_floor_pow_succ). These are the block-index estimates of the block argument.

### Roadmap coverage

Layer 1 is done: its single milestone, 1.1, is proved. Layer 2 is partial. The maximal Bernstein inequality and an upper half for bounded summands with uniformly bounded variances are proved. Kolmogorov's law (2.1) in its general `B_n` form is not, and neither is Khinchin's law (2.2). Layer 3 is partial. The upper half of the Hartman–Wintner law, the truncation remainder and the reduction of the cluster set to the law are proved. The lower half of 3.1, and with it the equality of the limits with `±σ` and the cluster set 3.2, is not. The roadmap's normalising function `iteratedLogScale` is not defined: the landed statements write `√(2 n log log n)` directly.

## The frontier

- **The lower half of the Hartman–Wintner law (3.1)**: show that the upper limit of `S_n / √(2 n log log n)` is at least `σ` along geometric blocks. Apply the proved lower exponential bound to the truncated block sums, use the second Borel–Cantelli lemma (including the mutual independence of the block events), and use the landed upper half to control the previous block. Together with the upper half this gives 3.1.
- **The cluster set (3.2)**: once 3.1 supplies the limits `±σ`, the landed interval theorem with `p = 2` and the `√(2 n log log n)` scale finishes it.
- **Kolmogorov's law of the iterated logarithm (2.1)**: the upper half exists only with a uniform variance bound. The general statement needs the block argument for an arbitrary variance sequence `B_n → ∞` and the `o`-condition on `m_n`, plus the same lower half as 3.1.
- **Khinchin's law (2.2)**: a corollary of 2.1 with `B_n = n` and `m_n = 1`. It could also follow from 3.1, since signs are identically distributed with variance `1`.
- **The normalising function `iteratedLogScale`**: owned by the roadmap but not defined.
