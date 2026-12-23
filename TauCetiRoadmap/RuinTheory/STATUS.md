<!--tauceti-status:v1 {"roadmap":"RuinTheory","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the reduction of ruin of the continuous-time reserve to ruin of the embedded walk (1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"exact ruin probability for exponential claims (4.1) and with exponential waiting times (4.2)","state":"untouched"}],"readme_sha":"3d60b93863f13e88614dd199c47f1560b40a3b7093769c1913785f8f791c65cf","roadmap":"RuinTheory","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: RuinTheory

This file documents the status of the RuinTheory roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The general theory of the embedded random walk is done: Layers 2 and 3 are complete, so the adjustment coefficient, the exponential martingale, Lundberg's inequality and the overshoot identity are all available. Layer 1 lacks only the reduction from the continuous-time reserve to the walk (1.2). Layer 4, the exact formulas for exponential claims, has not begun.

### Named results

- **Lundberg's inequality**: for independent, identically distributed increments and any `R ≥ 0` with `exp (R Y₀)` integrable and `E[exp (R Y₀)] ≤ 1`, the walk ever reaches level `u` with probability at most `exp (−R u)`, for every real `u` ([`measure_exists_le_sum_le_exp`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/Lundberg.html#TauCeti.Probability.measure_exists_le_sum_le_exp)). For a nonzero increment at its adjustment coefficient the bound on ruin is strict ([`ruinProb_lt_exp`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/Overshoot.html#TauCeti.Probability.ruinProb_lt_exp)).
- **The overshoot identity**: for increments that are not almost surely zero and their adjustment coefficient `R`, the integral of `exp (R ξ)` over the event of ruin equals `exp (−R u)`, where `ξ` is the overshoot at the time of ruin ([`setIntegral_exp_overshoot`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/Overshoot.html#TauCeti.Probability.setIntegral_exp_overshoot)).
- **The net-profit dichotomy**: under negative mean, ruin from nonnegative capital has probability less than one ([`ruinProb_lt_one`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/NetProfit.html#TauCeti.Probability.ruinProb_lt_one)) and that probability tends to zero as the capital grows ([`tendsto_ruinProb_atTop_nhds_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/NetProfit.html#TauCeti.Probability.tendsto_ruinProb_atTop_nhds_zero)). Under positive mean, ruin is certain ([`ruinProb_eq_one`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/NetProfit.html#TauCeti.Probability.ruinProb_eq_one)).
- **The exponential martingale**: if each increment is measurable at time `i + 1` and independent of time `i`, then `exp (r Sₙ)` divided by the product of the increments' moment-generating functions is a martingale ([`martingale_exp_mul_sum_div_prod_mgf`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/ExponentialMartingale.html#TauCeti.Probability.martingale_exp_mul_sum_div_prod_mgf)).
- **Existence and uniqueness of the adjustment coefficient**: a negative mean together with `E[exp (r X)] ≥ 1` at some `r > 0` gives a solution of `E[exp (R X)] = 1` with `0 < R ≤ r` ([`exists_adjustmentCoefficient`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/AdjustmentCoefficient.html#TauCeti.Probability.exists_adjustmentCoefficient)). That solution is unique unless `X` vanishes almost surely ([`adjustmentCoefficient_unique`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/AdjustmentCoefficient.html#TauCeti.Probability.adjustmentCoefficient_unique)).

### Notable definitions and infrastructure

- **Ruin probability and time of ruin**: [`ruinProb`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/Basic.html#TauCeti.Probability.ruinProb) uses the strict event `u < Sₙ`, and [`ruinTime`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/Basic.html#TauCeti.Probability.ruinTime) is the first such time, with `⊤` when ruin never happens. The time of ruin is a [stopping time](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/Basic.html#TauCeti.Probability.isStoppingTime_ruinTime) for the walk's natural filtration, and this is what makes optional stopping available for the overshoot identity.
- **Product martingales**: partial products of independent factors with mean one form a martingale ([`martingale_prod_range`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Product.html#TauCeti.MeasureTheory.martingale_prod_range)). This holds for any filtration, not only for walks.
- **Convexity of the moment-generating function**: it is strictly convex on its integrability domain for a variable that is not almost surely zero ([`strictConvexOn_mgf`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Convex.html#TauCeti.strictConvexOn_mgf)). This drives both the uniqueness of the adjustment coefficient and the sign of the drift.

### Roadmap coverage

Layers 2 and 3 are done: the adjustment coefficient (2.1), the exponential martingale (2.2), Lundberg's inequality (3.1) and the overshoot identity (3.2) are all proved. Layer 1 is partial. The ruin probability, the time of ruin and its stopping-time property (1.1) are proved, and so is the net-profit dichotomy (1.3). The reduction showing that the continuous-time reserve can only be ruined at claim instants (1.2) is missing. Layer 4 is untouched: the tree index has no exact ruin formula for exponential claims.

## The frontier

- **Exponential claims with arbitrary premium income (4.1)**: prove that the ruin probability is `(1 − R/δ) exp (−R u)` for `u ≥ 0`. Its prerequisites are all in place: the overshoot identity, the time of ruin, and the memoryless property of the exponential law ([`memoryless_expMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Exponential/Basic.html#TauCeti.Probability.memoryless_expMeasure)). What remains is the step that makes the overshoot at each ruin time exponential of rate `δ`.
- **Exponential waiting times (4.2)**: the formula `(λ/(c δ)) exp (−(δ − λ/c) u)` under `λ < c δ`. This should follow from 4.1 once the adjustment coefficient is computed with [`mgf_id_expMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Exponential/Basic.html#TauCeti.Probability.mgf_id_expMeasure), so it waits on 4.1.
- **Ruin happens at claim instants (1.2)**: show that the probability of the reserve `u + c t − (claims up to t)` ever going negative equals the walk's ruin probability. The renewal input it needs, that arrival times tend to infinity ([`ae_tendsto_arrival_atTop`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/Basic.html#TauCeti.Probability.ae_tendsto_arrival_atTop)), is available, and no other layer depends on this step.
