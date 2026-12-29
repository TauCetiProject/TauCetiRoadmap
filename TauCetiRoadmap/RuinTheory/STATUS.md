<!--tauceti-status:v1 {"roadmap":"RuinTheory","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"3d60b93863f13e88614dd199c47f1560b40a3b7093769c1913785f8f791c65cf","roadmap":"RuinTheory","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: RuinTheory

This file documents the status of the RuinTheory roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every target of the roadmap is proved. That covers the ruin probability of the embedded walk and its reduction from the continuous-time reserve, the net-profit dichotomy, the adjustment coefficient and the exponential martingale, Lundberg's inequality with the overshoot identity, and the exact ruin probabilities for exponential claims. What lies beyond is work the README explicitly leaves out of scope.

### Named results

- **The ruin probability for exponential claims**: with claims exponential of rate `δ`, an independent nonnegative premium income and adjustment coefficient `R`, ruin from `u ≥ 0` has probability exactly `(1 − R/δ) exp (−R u)` ([`ruinProb_eq_of_hasLaw_expMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/ExponentialClaims.html#TauCeti.Probability.ruinProb_eq_of_hasLaw_expMeasure)). For exponential waiting times of rate `λ` and premium rate `c` with `λ < c δ` this is `(λ/(c δ)) exp (−(δ − λ/c) u)` ([`ruinProb_eq_of_exponential_claims_and_waiting_times`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/ExponentialClaims.html#TauCeti.Probability.ruinProb_eq_of_exponential_claims_and_waiting_times)), so Lundberg's bound is off by exactly the factor `c δ/λ`.
- **Lundberg's inequality**: for independent, identically distributed increments and any `R ≥ 0` with `exp (R Y₀)` integrable and `E[exp (R Y₀)] ≤ 1`, the walk ever reaches level `u` with probability at most `exp (−R u)` ([`measure_exists_le_sum_le_exp`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/Lundberg.html#TauCeti.Probability.measure_exists_le_sum_le_exp)). At the adjustment coefficient the bound on ruin is strict ([`ruinProb_lt_exp`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/Overshoot.html#TauCeti.Probability.ruinProb_lt_exp)).
- **The overshoot identity**: for increments that are not almost surely zero, the integral of `exp (R ξ)` over the event of ruin equals `exp (−R u)`, where `ξ` is the overshoot at the time of ruin ([`setIntegral_exp_overshoot`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/Overshoot.html#TauCeti.Probability.setIntegral_exp_overshoot)).
- **Ruin happens at claim instants**: for waiting times that are not almost surely zero and nonnegative claims, the probability that the continuous-time reserve ever goes negative equals the ruin probability of the embedded walk ([`measure_exists_reserve_neg_eq_ruinProb`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/Reserve.html#TauCeti.Probability.measure_exists_reserve_neg_eq_ruinProb)).
- **The net-profit dichotomy**: under negative mean, ruin from nonnegative capital has [probability below one](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/NetProfit.html#TauCeti.Probability.ruinProb_lt_one) and [tends to zero](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/NetProfit.html#TauCeti.Probability.tendsto_ruinProb_atTop_nhds_zero) as the capital grows. Under positive mean, [ruin is certain](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/NetProfit.html#TauCeti.Probability.ruinProb_eq_one).

### Notable definitions and infrastructure

- **Ruin probability and time of ruin**: [`ruinProb`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/Basic.html#TauCeti.Probability.ruinProb) uses the strict event `u < Sₙ`, and [`ruinTime`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/Basic.html#TauCeti.Probability.ruinTime) is the first such time, with `⊤` when ruin never happens. The time of ruin is a [stopping time](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/Basic.html#TauCeti.Probability.isStoppingTime_ruinTime) for the walk's natural filtration, and that is what lets optional stopping reach the overshoot.
- **The exponential martingale**: if each increment is measurable at time `i + 1` and independent of time `i`, then `exp (r Sₙ)` divided by the product of the increments' moment-generating functions is a martingale ([`martingale_exp_mul_sum_div_prod_mgf`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/ExponentialMartingale.html#TauCeti.Probability.martingale_exp_mul_sum_div_prod_mgf)). Both Lundberg's inequality and the overshoot identity run through it.
- **The adjustment coefficient**: a negative mean together with `E[exp (r X)] ≥ 1` at some `r > 0` gives a root of `E[exp (R X)] = 1` in `(0, r]` ([`exists_adjustmentCoefficient`](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/AdjustmentCoefficient.html#TauCeti.Probability.exists_adjustmentCoefficient)), and the root is [unique](https://taucetiproject.org/docs/TauCeti/Probability/Ruin/AdjustmentCoefficient.html#TauCeti.Probability.adjustmentCoefficient_unique) unless `X` vanishes almost surely.

### Roadmap coverage

All four layers are done. Layer 1 has the ruin probability and time of ruin (1.1), the reduction from the reserve to the walk (1.2) and the net-profit dichotomy (1.3). Layer 2 has existence, uniqueness and the sign of the drift for the adjustment coefficient (2.1), and the exponential martingale (2.2). Layer 3 has Lundberg's inequality (3.1) and the overshoot identity (3.2). Layer 4 has both exponential-claims formulas (4.1, 4.2). The README's item 1.3 is realised as two theorems, one for the bound below one and one for the limit, rather than the single combined statement it names.

## The frontier

- **The roadmap's own targets are complete**: nothing listed in the README remains open. The bullets below are the extensions the README sets aside as "not treated here".
- **The Pollaczek–Khinchine formula** for the Cramér–Lundberg model: it needs the ladder heights of the walk, and a search of the tree index finds no ladder-height theory for random walks.
- **The Cramér–Lundberg approximation** `ψ(u) ∼ C exp (−R u)`: besides the ladder-height law, it needs a key renewal theorem for forcing terms that need not be monotone. The README notes that MarkovChainsAndRenewal states that theorem only for nonincreasing forcing.
- **The zero-mean case**, where a walk that is not almost surely zero reaches every level: it needs the oscillation of mean-zero walks. Ruin in finite time and heavy-tailed claims are likewise out of scope.
