<!--tauceti-status:v1 {"roadmap":"LargeDeviations","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.4 ball criterion deriving lower semicontinuity of the rate","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"differentiability of logMGF (4.1), the lower bound of Cramér on ℝ (4.3), Cramér in finite dimension (4.4), the Cramér–Chernoff limit (4.5)","state":"partial"},{"id":"Layer 5","remaining":"steepness, Rockafellar's lemma and the full Gärtner–Ellis theorem (5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"2b451aa7f5f0b1490317b41b9073cf034e404d22d82394dedb67df2ba399eeaa","roadmap":"LargeDeviations","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: LargeDeviations

This file documents the status of the LargeDeviations roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2 and 3 are done, and Layer 1 lacks only the ball criterion. The Gärtner–Ellis theorem has both of its bounds but not the full principle for essentially smooth limits. Cramér's theorem has its upper bound for every law on `ℝ`, but its lower bound is proved only for Gaussian laws. Sanov's theorem has not begun.

### Named results

- **The Gärtner–Ellis bounds** — if the normalized log-moment generating functions of probability measures on a finite-dimensional inner product space converge to `Λ`, with `0` interior to `{Λ < ⊤}`, then closed sets obey the [upper bound](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/GartnerEllis/Basic.html#TauCeti.Probability.gartnerEllis_upperBound) with the good rate `legendreRate Λ`. Open sets obey the [lower bound](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/GartnerEllis/Lower.html#TauCeti.Probability.gartnerEllis_lowerBound), with the infimum taken over exposed points whose exposing hyperplane is interior to `{Λ < ⊤}`.
- **The Dawson–Gärtner theorem for sequence spaces** — if the laws of the first `k` coordinates satisfy principles with good rates `I k`, the laws on the sequence space satisfy the principle with the good rate `sup_k I k` of the restrictions ([`hasLDP_pi`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/DawsonGartner.html#TauCeti.Probability.hasLDP_pi)).
- **The upper half of Cramér's theorem on `ℝ`** — for every law, with no moment assumption, the sample means satisfy `limsup (n + 1)⁻¹ log P(M_n ∈ F) ≤ −inf_F legendreRate (logMGF ν)` for every set `F` ([`limsup_coe_mul_log_sampleMeanLaw_le`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Cramer.html#MeasureTheory.Measure.limsup_coe_mul_log_sampleMeanLaw_le)).
- **Bryc's inverse Varadhan lemma** — an exponentially tight family whose normalized exponential moments converge to `Λ f` for every bounded continuous `f` satisfies the principle with the good rate `sup_f (f x − Λ f)` ([`IsExponentiallyTight.hasLDP_brycRate`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Bryc.html#TauCeti.Probability.IsExponentiallyTight.hasLDP_brycRate)).
- **Varadhan's lemma** — under a principle, `ε log ∫ exp (φ/ε) dμ` tends to `sup (φ − I)`, for unbounded `φ` under the tail condition ([`HasLDP.tendsto_coe_mul_log_lintegral_exp`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Varadhan.html#TauCeti.Probability.HasLDP.tendsto_coe_mul_log_lintegral_exp)). With a good rate on a pseudo-extended-metric space, it is [equivalent to the Laplace principle](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Varadhan.html#TauCeti.Probability.laplacePrinciple_iff_hasLDP).

### Notable definitions and infrastructure

- **Weak plus tight is full.** An exponentially tight family satisfying the weak principle [satisfies the full principle](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Weak.html#TauCeti.Probability.HasWeakLDP.hasLDP) with a good rate.
- **The Cramér rate.** The extended-real [`logMGF`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/LegendreRate.html#MeasureTheory.Measure.logMGF) and its Legendre transform give a convex, lower semicontinuous rate that vanishes at the mean, and it is good in finite dimension when exponential moments are finite near zero. Both Cramér's and the Gärtner–Ellis theorem are stated with it.
- **Exposed points.** The [predicate](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/GartnerEllis/Lower.html#TauCeti.Probability.IsExposedPoint) says that `y` is the strict maximizer of `x ↦ ⟪η, x⟫ − I x`. Rockafellar's lemma will produce such points from essential smoothness.

### Roadmap coverage

- **Layers 2 and 3** are done. Layer 3 closed with Dawson–Gärtner (3.3), on top of the contraction principle in both directions and exponential equivalence.
- **Layer 1** is done except the ball criterion of 1.4. A [local criterion](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Weak.html#TauCeti.Probability.hasWeakLDP_of_forall_nhds) for the weak principle exists, but it assumes lower semicontinuity of the rate instead of deriving it. Scaling, total mass and [normalization](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/RateFunction.html#TauCeti.Probability.HasLDP.normalize) (1.2) are now proved.
- **Layer 4** is partial. 4.1 is done except the differentiability of `logMGF`, which the tree index does not hold, and Chernoff's bound (4.2) is done. 4.3 has its upper bound for every law, but its lower bound only for [Gaussian laws](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Gaussian.html#ProbabilityTheory.iIndepFun.hasLDP_map_sum_range_div_of_hasLaw_gaussianReal). Neither 4.4 nor 4.5 has landed.
- **Layer 5** is partial: 5.1 and 5.2 are done. 5.3 is not: the tree index has no steepness predicate, no Rockafellar's lemma and no full Gärtner–Ellis theorem.
- **Layer 6** is untouched. The tree index has no empirical laws, method of types or Sanov principle.

## The frontier

- **Cramér's lower bound on `ℝ` (4.3)**: the upper half is done. What remains is the lower bound on small intervals, by tilting at the maximizing slope and applying the weak law, with truncation when `logMGF` is not finite everywhere.
- **The Cramér–Chernoff limit (4.5)**: this follows from Chernoff's bound together with the lower bound of 4.3, plus right-continuity of the rate on `[m, M)`.
- **The full Gärtner–Ellis theorem (5.3)**: both bounds are in place. What remains is the steep form of essential smoothness, Rockafellar's lemma placing every relative-interior point of the rate's domain among the exposed points, and the approximation argument.
- **Cramér's theorem in finite dimension (4.4)**: the log-moments of sample means scale exactly, so 5.1 gives the upper half. The lower half needs the differentiability of `logMGF` (4.1), or comes as the instance of 5.3 with `Λ = logMGF ν`.
- **Sanov's theorem for a finite alphabet (6.1)**: the largest-term principle it needs is done, but the method of types and the empirical-law setup have not begun.
