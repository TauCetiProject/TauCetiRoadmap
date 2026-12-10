<!--tauceti-status:v1 {"roadmap":"RuinTheory","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"ruinProb and ruinTime (1.1), reduction of reserve ruin to the walk (1.2), the net-profit dichotomy (1.3)","state":"untouched"},{"id":"Layer 2","remaining":"the exponential martingale of a walk with independent increments (2.2)","state":"partial"},{"id":"Layer 3","remaining":"Lundberg's inequality (3.1) and the overshoot identity (3.2)","state":"untouched"},{"id":"Layer 4","remaining":"exact ruin probability for exponential claims (4.1) and with exponential waiting times (4.2)","state":"untouched"}],"readme_sha":"3d60b93863f13e88614dd199c47f1560b40a3b7093769c1913785f8f791c65cf","roadmap":"RuinTheory","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: RuinTheory

This file documents the status of the RuinTheory roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The theory of the adjustment coefficient (item 2.1: existence, uniqueness, and the sign of the drift) is proved. That is the first half of Layer 2. The exponential martingale that completes Layer 2 has not landed. Layers 1, 3 and 4 have not begun: there is no ruin probability, no time of ruin, no Lundberg's inequality and no exponential-claims formula yet.

### Named results

- **Existence of the adjustment coefficient**: if an increment has negative mean and its moment-generating function is at least one at some rate `r > 0`, then `E[exp (R X)] = 1` has a solution with `0 < R ≤ r` ([`exists_adjustmentCoefficient`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/AdjustmentCoefficient.html#TauCeti.Probability.exists_adjustmentCoefficient)).
- **Uniqueness of the adjustment coefficient**: unless the increment is almost surely zero, that equation has at most one positive solution ([`adjustmentCoefficient_unique`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/AdjustmentCoefficient.html#TauCeti.Probability.adjustmentCoefficient_unique)).
- **Sign of the drift**: an integrable increment that is not almost surely zero and has a positive adjustment coefficient has negative mean ([`integral_neg_of_mgf_eq_one`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/AdjustmentCoefficient.html#TauCeti.Probability.integral_neg_of_mgf_eq_one)).

### Notable definitions and infrastructure

- **Strict convexity of the moment-generating function**: it is strictly convex on its integrability domain whenever the variable is not almost surely zero ([`strictConvexOn_mgf`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Convex.html#TauCeti.strictConvexOn_mgf)). This is the engine behind uniqueness and the sign of the drift, and it is stated for any real random variable, not only for ruin increments.
- **Boundary behaviour of the moment-generating function**: it is continuous on a closed interval when exponentially integrable at both endpoints ([`continuousOn_mgf_Icc`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Convex.html#TauCeti.continuousOn_mgf_Icc)), and its right derivative at zero is the mean ([`hasDerivWithinAt_mgf_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Convex.html#TauCeti.hasDerivWithinAt_mgf_zero)). Together these supply the intermediate-value argument for existence.

### Roadmap coverage

Layer 2 is partial: 2.1 is done, and 2.2, the exponential martingale `exp (r Sₙ) / ∏ mgf (Y i) P r` of a walk with independent increments, is missing. Layers 1 (ruin probability and time of ruin, the reduction from the continuous-time reserve, the net-profit dichotomy), 3 (Lundberg's inequality and the overshoot identity) and 4 (exact ruin probabilities for exponential claims) are untouched.

## The frontier

- **The exponential martingale (2.2)**: show that `exp (r Sₙ)` divided by the product of the increments' moment-generating functions is a martingale. The filtration should make each `Y i` measurable at time `i + 1` and independent of time `i`. This depends on no other layer, and it closes Layer 2.
- **Ruin probability and time of ruin (1.1)**: define `ruinProb` with the strict event `u < Sₙ` and `ruinTime` as Mathlib's `hittingAfter`, and show that the time of ruin is a stopping time for the walk's natural filtration. Layer 3 needs this, and nothing blocks it.
- **The net-profit dichotomy (1.3)**: ruin probability below one and tending to zero under negative mean, and equal to one under positive mean, via the strong law and a restart-of-the-walk independence argument. It needs 1.1.
- **Lundberg's inequality (3.1)**: bound the probability that the walk ever reaches `u` by `exp (−R u)`, using Doob's maximal inequality applied to the exponential martingale. It needs 2.2, and the adjustment coefficient from 2.1 is now available to instantiate it.
- **The overshoot identity and exponential claims (3.2, Layer 4)**: optional stopping plus martingale convergence for 3.2. Then the memoryless overshoot gives the exact formula `(1 − R/δ) exp (−R u)`. Both wait on 1.1 and 2.2.
