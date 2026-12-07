# Progress log: RuinTheory

An append-only record of what landed on the RuinTheory roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"5821e8c38ba28ca207317b642a7bafef80810924","prs":[52929],"roadmap":"RuinTheory","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## RuinTheory: 2026-12-04 to 2026-12-05 (`5821e8c` to `2b41f50`)

The first work on ruin theory settles the equation `E[exp (R X)] = 1` that defines the adjustment coefficient, or Lundberg exponent (TauCeti#52929). A negative mean together with an exponential moment at some rate `r > 0` where the moment-generating function is at least one gives a solution in `(0, r]` ([`exists_adjustmentCoefficient`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/AdjustmentCoefficient.html#TauCeti.Probability.exists_adjustmentCoefficient)). That solution is unique unless the increment vanishes almost surely ([`adjustmentCoefficient_unique`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/AdjustmentCoefficient.html#TauCeti.Probability.adjustmentCoefficient_unique)). Conversely, an integrable nonzero increment that has an adjustment coefficient must have negative mean ([`integral_neg_of_mgf_eq_one`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/AdjustmentCoefficient.html#TauCeti.Probability.integral_neg_of_mgf_eq_one)). These are the three statements of the roadmap's item 2.1.

Underneath them is a small, reusable layer of moment-generating-function analysis: the function is [strictly convex](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Convex.html#TauCeti.strictConvexOn_mgf) on its integrability domain for a variable that is not almost surely zero, it is [continuous on a closed interval](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Convex.html#TauCeti.continuousOn_mgf_Icc) when exponentially integrable at both endpoints, and its [right derivative at zero](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Convex.html#TauCeti.hasDerivWithinAt_mgf_zero) is the mean. Nothing else has started yet. The ruin probability, the exponential martingale, Lundberg's inequality and the exponential-claims formula are all still open.
