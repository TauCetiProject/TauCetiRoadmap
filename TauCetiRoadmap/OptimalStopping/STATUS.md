<!--tauceti-status:v1 {"roadmap":"OptimalStopping","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"optimality of the best threshold (secretary_isGreatest, secretaryValue), the value limit 1/e, and the random-permutation model of 2.1","state":"partial"},{"id":"Layer 3","state":"done"}],"readme_sha":"c8a9bcd71f71ec976cadf01ca76da669a6076560a5748687526c57dead75ebd2","roadmap":"OptimalStopping","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: OptimalStopping

This file documents the status of the OptimalStopping roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are done: the Snell-envelope theory (Layer 1) and the prophet inequality with its sharp constant (Layer 3). The secretary problem (Layer 2) is well advanced. Threshold rules, their winning probabilities and the asymptotics of the best threshold are proved. Still missing are the optimality of the best threshold rule, the limit of the optimal value, and the link to random permutations.

### Named results

- **The value of the optimal stopping problem**: the first time the envelope meets the reward is optimal from every starting time ([`condExp_stoppedValue_optimalStoppingTime`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Optimality.html#TauCeti.condExp_stoppedValue_optimalStoppingTime)). As a result, the greatest expected reward over stopping times bounded by the horizon is the mean of the envelope at time zero ([`isGreatest_integral_stoppedValue`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Optimality.html#TauCeti.isGreatest_integral_stoppedValue)).
- **Minimality of the Snell envelope**: the envelope is a supermartingale, and every supermartingale that dominates an integrable reward up to the horizon also dominates the envelope ([`snellEnvelope_le_of_supermartingale`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/SnellEnvelope.html#TauCeti.snellEnvelope_le_of_supermartingale)).
- **The prophet inequality**: for independent integrable rewards whose last term is almost surely nonnegative, stopping at the first reward above half the expected maximum earns at least half that maximum ([`prophet_inequality`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/ProphetInequality.html#ProbabilityTheory.iIndepFun.prophet_inequality)). A two-point example shows that the constant 2 is sharp ([`prophet_inequality_sharp`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/ProphetInequality.html#TauCeti.prophet_inequality_sharp)).
- **The winning probability of a threshold rule**: for independent uniform relative ranks, passing over the first `r − 1` candidates and then taking the next relatively best one selects the best candidate with probability `(r − 1)/n · Σ_{k=r}^{n} 1/(k − 1)`, or `1/n` when `r = 1` ([`integral_stoppedValue_thresholdRule`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/ThresholdRule.html#TauCeti.integral_stoppedValue_thresholdRule)).
- **The `1/e` law for the best threshold**: the least `r` with `1/r + ⋯ + 1/(n − 1) ≤ 1` lies between `n/e` and `(n − 1)/e + 2`, so dividing it by `n` gives a ratio that tends to `1/e` ([`tendsto_secretaryThreshold_div`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/OptimalThreshold.html#TauCeti.tendsto_secretaryThreshold_div)).

### Notable definitions and infrastructure

- **Relative ranks and the adapted secretary reward**: an axiomatic description of independent, uniform relative ranks ([`IsRelativeRanks`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/RelativeRanks.html#TauCeti.IsRelativeRanks)). It is realised by the relative ranks of i.i.d. qualities with an atomless law ([`isRelativeRanks_countAbove`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/CountAbove.html#TauCeti.isRelativeRanks_countAbove)). It also reduces the probability of picking the best candidate to [an adapted reward](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/RelativeRanks.html#TauCeti.integral_stoppedValue_secretaryReward) `(i + 1)/n · 1{R i = 0}`. This makes the secretary problem a Layer 1 stopping problem.
- **The increments of the winning probability**: the change in winning probability between consecutive thresholds `r` and `r + 1` is `(Σ_{k=r+1}^{n} 1/(k − 1) − 1)/n`. It is what singles out the best threshold as the place where the tail sum first falls to `1` ([`thresholdWinProb_add_one_sub`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/ThresholdRule.html#TauCeti.thresholdWinProb_add_one_sub)).
- **Conditional optional sampling for supermartingales**: for a stopping time lying between `n` and `N`, the conditional expected stopped value given the information at `n` is at most the supermartingale at `n` ([`Supermartingale.condExp_stoppedValue_ae_le`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/OptionalSampling.html#MeasureTheory.Supermartingale.condExp_stoppedValue_ae_le)).

### Roadmap coverage

Layers 1 and 3 are done: 1.1 through 1.4, 3.1 and 3.2 are all proved. Layer 2 is partial:

- **2.2 is done.**
- **2.1 is done for any family satisfying `IsRelativeRanks`**, and i.i.d. atomless qualities are shown to give such a family. What remains is the uniformly-random-permutation model: the inversion-table bijection, and the fact that the reward is `1` exactly at the best candidate of the permutation. A search of the index finds neither.
- **2.3** has its threshold `secretaryThreshold` but neither `secretaryValue` nor the optimality theorem `secretary_isGreatest`.
- **In 2.4** the threshold limit is proved. The value limit `tendsto_secretaryValue` is not.

## The frontier

- **Optimality of the best threshold (2.3)**: define `secretaryValue n` and prove that it is the greatest winning probability over stopping times of the rank filtration, attained by the rule with threshold `secretaryThreshold n`. The increment formula reduces the comparison among threshold rules to the tail-sum condition that defines the threshold. What remains is to state that comparison and to show that some threshold rule is optimal among all rules. This can go through Layer 1's first meeting time. Bruss's odds theorem ([`isGreatest_integral_stoppedValue_lastSuccessReward`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Odds/Optimality.html#TauCeti.isGreatest_integral_stoppedValue_lastSuccessReward)) is also in the library. The secretary reward is by definition its last-success reward, so it may give a shorter route.
- **The limit of the optimal value (2.4)**: show `secretaryValue n → e⁻¹`. The bounds on the threshold and the logarithmic estimates for harmonic differences are already in place, so this waits only on the definition in 2.3.
- **Relative ranks of a random permutation (2.1)**: show that the relative ranks of a uniformly random permutation satisfy `IsRelativeRanks`, through the bijection onto `∏_{i<n} {0, …, i}`, and that the secretary reward is `1` exactly at the best candidate.
