<!--tauceti-status:v1 {"roadmap":"LawOfTheIteratedLogarithm","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Kolmogorov's law (2.1) via Doob's maximal inequality and Borel–Cantelli on geometric blocks; Khinchin's law (2.2) as its corollary","state":"untouched"},{"id":"Layer 3","remaining":"the bounded-part argument and the Hartman–Wintner law itself (3.1), then the cluster set (3.2); the truncation remainder is done","state":"partial"}],"readme_sha":"55da9009a3348296f154f923c220ab81a66cc1b15c4fc67b32c1164dce9244d4","roadmap":"LawOfTheIteratedLogarithm","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: LawOfTheIteratedLogarithm

This file documents the status of the LawOfTheIteratedLogarithm roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, Kolmogorov's lower exponential bound, is proved. Layer 3 is partial: the truncation remainder of the Hartman–Wintner argument is done, and the bounded-part argument, the law itself and its cluster set are not. Layer 2, Kolmogorov's and Khinchin's laws, has not begun.

### Named results

- **Kolmogorov's lower exponential bound** — for a sum of independent centred variables bounded by `M`, with total variance `B`, at a level `x` where `xM/B` is small and `x²/B` large, `P(S > x)` exceeds `exp(−(x²/2B)(1 + ε))`; with Bernstein's upper bound, this pins the tail at the Gaussian rate. The roadmap's statement adds the hypothesis `ε ≤ 1`, which Kolmogorov's statement lacks but his proof uses. ([`kolmogorov_lower_exponential_bound`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/KolmogorovExponential.html#ProbabilityTheory.iIndepFun.kolmogorov_lower_exponential_bound))
- **Negligibility of the truncation remainder in the Hartman–Wintner law** — for identically distributed square-integrable summands truncated at `η √(k / log log k)` and recentred, the sum of the discarded unbounded parts is almost surely `o(√(n log log n))`. This is the remainder half of the route to 3.1. ([`ae_tendsto_sum_sub_integral_sub_centeredTruncation_div_sqrt_mul_log_log`](https://taucetiproject.org/docs/TauCeti/Probability/LawOfTheIteratedLogarithm/TruncationRemainder.html#TauCeti.Probability.ae_tendsto_sum_sub_integral_sub_centeredTruncation_div_sqrt_mul_log_log))
- **A lower bound for the moment-generating function of an independent sum** — for independent centred summands bounded by `b` with total variance `v`, `E exp(tS) ≥ exp(v t²/2 · (1 − |t| b))`. This is the tilting estimate at the start of Kolmogorov's proof. ([`exp_le_mgf_sum_of_abs_le`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Bounded.html#ProbabilityTheory.iIndepFun.exp_le_mgf_sum_of_abs_le))

### Notable definitions and infrastructure

- **Kolmogorov's error term** — [`kolmogorovEpsilon`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/KolmogorovExponential.html#TauCeti.kolmogorovEpsilon), `max (32 √(log λ / λ)) (64 √ω)`, is one of the two constants the roadmap owns. It comes with [a criterion](https://taucetiproject.org/docs/TauCeti/Probability/Moments/KolmogorovExponential.html#TauCeti.kolmogorovEpsilon_le_iff) that turns a cutoff on it into two squared bounds, which makes the bound easy to use with `ε` small, as Layers 2 and 3 will need.
- **A Kronecker-style summation lemma** — if a scale `d` increases to infinity and `∑ ‖z k‖ / d k` converges, then [the partial sums of `z` are `o(d n)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/NormalizedSum.html#TauCeti.tendsto_inv_smul_sum_range_of_summable_norm_div). This is the summation by parts that the roadmap's route carries out inside 3.1.
- **Estimates for the `√(k log log k)` scale** — it is [monotone](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Log/LogLog.html#TauCeti.monotone_sqrt_mul_log_log) and tends to infinity, and its increments are controlled, which is what the remainder argument needs. The roadmap's normalising function `iteratedLogScale` is not among the landed declarations.

### Roadmap coverage

Layer 1 is done: its single milestone, 1.1, is proved. Layer 2 is untouched: neither Kolmogorov's law (2.1) nor Khinchin's law (2.2) has landed, and neither has the maximal-inequality and Borel–Cantelli block argument they share. Layer 3 is partial. The remainder half of 3.1 is done. The bounded-part argument, the Hartman–Wintner law, and the cluster set (3.2) are not.

## The frontier

- **Kolmogorov's law of the iterated logarithm (2.1)** — everything remains. The upper half needs the submartingale `exp(a S_n)`, Doob's maximal inequality and the first Borel–Cantelli lemma along geometric blocks. The lower half applies the now-proved lower exponential bound to independent block sums together with the second Borel–Cantelli lemma. The roadmap requires proving inside this route that the block events are mutually independent.
- **The bounded part of the Hartman–Wintner law (3.1)** — show that the truncated, recentred sums have upper limit within `σ(1 ± c(η))` of `σ`, by repeating the 2.1 block arguments with error terms controlled by `η`. Then let `η → 0` and combine with the landed remainder result. In practice this waits on the block machinery of 2.1.
- **The normalising function `iteratedLogScale`** — the roadmap owns this definition and every law is stated through it, but it has not landed. The remainder result is phrased with `√(n log log n)` directly.
- **Khinchin's law (2.2)** — a corollary of 2.1 with `B_n = n` and `m_n = 1`, once 2.1 is in.
- **The cluster set (3.2)** — follows from 3.1, together with `X_n/√n → 0` and the fact that a sequence whose successive differences tend to `0` has a connected set of limit points.
