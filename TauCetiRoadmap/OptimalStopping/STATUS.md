<!--tauceti-status:v1 {"roadmap":"OptimalStopping","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"permutation model of 2.1 (inversion-table bijection), threshold rules (2.2), optimality of the best threshold (2.3), and the 1/e limits (2.4)","state":"partial"},{"id":"Layer 3","state":"done"}],"readme_sha":"c8a9bcd71f71ec976cadf01ca76da669a6076560a5748687526c57dead75ebd2","roadmap":"OptimalStopping","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: OptimalStopping

This file documents the status of the OptimalStopping roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Snell-envelope theory (Layer 1) and the prophet inequality with its sharp constant (Layer 3) are done. Layer 2, the secretary problem, is partial. Relative ranks and the reduction to an adapted reward are in place. The permutation model, threshold rules, the optimality of the best threshold and the `1/e` limits have not been started.

### Named results

- **Optimality of the first meeting time**: from any time `n`, the first time the envelope meets the reward is a stopping time, and its conditional expected reward equals the envelope at `n` ([`condExp_stoppedValue_optimalStoppingTime`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Optimality.html#TauCeti.condExp_stoppedValue_optimalStoppingTime)).
- **The value of the optimal stopping problem**: the mean of the envelope at time zero is the greatest expected reward over stopping times bounded by the horizon ([`isGreatest_integral_stoppedValue`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Optimality.html#TauCeti.isGreatest_integral_stoppedValue)).
- **Minimality of the Snell envelope**: every supermartingale that dominates an integrable reward up to the horizon also dominates the envelope. The envelope is itself such a supermartingale ([`snellEnvelope_le_of_supermartingale`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/SnellEnvelope.html#TauCeti.snellEnvelope_le_of_supermartingale), [`supermartingale_snellEnvelope`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/SnellEnvelope.html#TauCeti.supermartingale_snellEnvelope)).
- **The prophet inequality**: for independent integrable rewards with the last one almost surely nonnegative, stopping at the first reward above half the expected maximum earns at least half that maximum ([`prophet_inequality`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/ProphetInequality.html#ProbabilityTheory.iIndepFun.prophet_inequality)).
- **Sharpness of the prophet constant**: for every `c < 2`, two independent nonnegative rewards on `Bool` defeat every stopping time by more than the factor `c` ([`prophet_inequality_sharp`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/ProphetInequality.html#TauCeti.prophet_inequality_sharp)).

### Notable definitions and infrastructure

- **The first meeting time**: a hitting time of the gap between the envelope and the reward. Its recursion lemmas carry the backward induction behind optimality ([`optimalStoppingTime`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Optimality.html#TauCeti.optimalStoppingTime)).
- **Relative ranks and the adapted secretary reward**: an axiomatic description of independent, uniform relative ranks ([`IsRelativeRanks`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/RelativeRanks.html#TauCeti.IsRelativeRanks)). With it, the probability of picking the best candidate at any bounded stopping time is [the expected adapted reward](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/RelativeRanks.html#TauCeti.integral_stoppedValue_secretaryReward) `(i + 1)/n · 1{R i = 0}`. This turns the secretary problem into a Layer 1 stopping problem.
- **Conditional optional sampling for supermartingales**: for a stopping time almost surely between `n` and `N`, the conditional expected stopped value given the information at `n` is at most the supermartingale at `n` ([`Supermartingale.condExp_stoppedValue_ae_le`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/OptionalSampling.html#MeasureTheory.Supermartingale.condExp_stoppedValue_ae_le)). The previous snapshot did not see this theorem; it is the standalone form of 1.2.

### Roadmap coverage

Layers 1 and 3 are done: 1.1 through 1.4 are all proved, and so are 3.1 and 3.2. Layer 2 is partial. In 2.1 the reward, the rank filtration and the reduction to the adapted reward are proved for any family satisfying `IsRelativeRanks`. The remaining part of 2.1 is to show that the relative ranks of a uniformly random permutation satisfy it, through the inversion-table bijection, and that the reward picks the best candidate. A search of the index finds nothing for threshold rules and their winning probabilities (2.2), the optimality of the best threshold (2.3), or the two `1/e` limits (2.4).

## The frontier

- **Relative ranks from random permutations (2.1)**: show that the relative ranks of a uniformly random permutation satisfy `IsRelativeRanks`, via the inversion-table bijection onto `∏_{i<n} {0, …, i}`, and that the secretary reward is `1` exactly at the best candidate.
- **Winning probability of threshold rules (2.2)**: define the rule that skips the first `r − 1` candidates as a hitting time of the rank filtration, and prove that it wins with probability `(r − 1)/n · Σ 1/(k − 1)`, using the case `r = 1` separately. The rank lemmas of 2.1 already give the needed probabilities.
- **Optimality of the best threshold (2.3)**: show that the first meeting time for the adapted reward is a threshold rule, and identify the least maximiser `secretaryThreshold n`. Layer 1's optimality and value theorems are available; this waits only on 2.2.
- **The `1/e` limits (2.4)**: the optimal value and the best threshold divided by `n` both tend to `e⁻¹`, through the harmonic-number asymptotics. This needs 2.3 for its definitions.
