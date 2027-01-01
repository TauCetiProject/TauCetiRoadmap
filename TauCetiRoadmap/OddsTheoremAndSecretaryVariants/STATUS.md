<!--tauceti-status:v1 {"roadmap":"OddsTheoremAndSecretaryVariants","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"worked examples only: three-candidate orderings and the n ≤ 9 value tables for the postdoc and best-or-worst problems","state":"done"},{"id":"Layer 3","remaining":"worked example only: the extremal laws at n = 1","state":"done"}],"readme_sha":"00cce6b35aaa9fd2e923b6c456671b51ba9490a0a644bec6e7402d1beddb4072","roadmap":"OddsTheoremAndSecretaryVariants","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: OddsTheoremAndSecretaryVariants

This file documents the status of the OddsTheoremAndSecretaryVariants roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every numbered milestone of all three layers is proved. That covers Bruss's odds theorem with its `1/e` lower bound and sharpness, the postdoc and best-or-worst problems over all rank-based stopping times, and the Allaart–Islas full-information bound together with the laws that attain it. What the tree index does not hold are the worked examples of Layers 2 and 3 and the limits of the rank-problem values.

### Named results

- **Bruss's odds theorem** — for trials adapted to a filtration, each independent of the past, stopping at the first success from the odds threshold on maximises the probability of stopping on the last success ([`isGreatest_integral_stoppedValue_lastSuccessReward`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Odds/Optimality.html#TauCeti.isGreatest_integral_stoppedValue_lastSuccessReward)).
- **Bruss's `1/e` bound** — when the odds of all `n` trials sum to at least one, the optimal value is at least `(n/(n+1))^n` ([`pow_le_oneSuccessProb_oddsThreshold`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Odds/LowerBound.html#TauCeti.pow_le_oneSuccessProb_oddsThreshold)), hence above `1/e`. Uniform odds attain that power exactly, and `1/e` is the greatest lower bound uniform in `n` ([`isGLB_oneSuccessProb_oddsThreshold`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Odds/LowerBound.html#TauCeti.isGLB_oneSuccessProb_oddsThreshold)).
- **The Allaart–Islas theorem for full information** — for `n + 1` independent atomless observations with possibly different laws, some stopping time picks the largest with probability at least `(n/(n+1))^n` ([`exists_stoppingTime_pow_le_bestChoice`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/FullInformation.html#TauCeti.exists_stoppingTime_pow_le_bestChoice)). For their explicit mixture laws this is the exact optimum ([`isGreatest_bestChoice_of_extremal`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/FullInformation.html#TauCeti.isGreatest_bestChoice_of_extremal)).
- **The postdoc problem** — for `n ≥ 2` candidates seen through their relative ranks, the best chance of selecting the second-best is `⌊n/2⌋(n − ⌊n/2⌋)/(n(n − 1))`. It is attained by passing over the first `⌊n/2⌋` candidates and then taking the first one who is second best so far ([`isGreatest_integral_stoppedValue_postdocReward`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/Postdoc.html#TauCeti.isGreatest_integral_stoppedValue_postdocReward)).
- **The best-or-worst problem** — the best chance of selecting either the best or the worst candidate is twice the postdoc value, with the analogous half-way rule ([`isGreatest_integral_stoppedValue_bestOrWorstReward`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/BestOrWorst.html#TauCeti.isGreatest_integral_stoppedValue_bestOrWorstReward)). Both rank theorems also hold for i.i.d. atomless qualities.

### Notable definitions and infrastructure

- **The odds threshold** — the largest index from which no success is at most as likely as exactly one. It is the classical "odds sum to at least one" index, and it is also [the best starting trial](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Odds/Threshold.html#TauCeti.oneSuccessProb_le_oneSuccessProb_oddsThreshold) for the rule from a fixed index ([`oddsThreshold`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Odds/Threshold.html#TauCeti.oddsThreshold)). Through it, the classical secretary problem becomes [an instance of the odds problem](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/Optimality.html#TauCeti.secretaryValue_eq_oneSuccessProb_oddsThreshold).
- **Relative ranks of an i.i.d. sample are independent and uniform** — this turns OptimalStopping's `IsRelativeRanks` hypothesis into a theorem for genuine samples ([`isRelativeRanks_countAbove`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/CountAbove.html#TauCeti.isRelativeRanks_countAbove)).
- **A general value theorem for stopping on relative ranks** — whenever a reward's conditional expectation given the ranks so far is a function of the current rank, the optimal value comes from a backward recursion of constants ([`IsRelativeRanks.isGreatest_integral_stoppedValue`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/Rank/Reward.html#TauCeti.IsRelativeRanks.isGreatest_integral_stoppedValue)). It rests on [the Snell envelope of independent rewards](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/IndependentReward.html#TauCeti.snellEnvelope_ae_eq_max_of_indep). The postdoc and best-or-worst theorems are both instances, and other rank-based rewards can reuse it.

### Roadmap coverage

All three layers are done as far as their numbered milestones go. Layer 1 has 1.1–1.4 and its examples: the die, the uniform odds, and the secretary thresholds for one to ten candidates. Layer 2 has 2.1–2.3, but the tree index holds none of its examples: the three-candidate orderings and the value tables for `n ≤ 9`. Layer 3 has 3.1 and 3.2, but not its worked example at `n = 1`.

## The frontier

- **Tables for the rank problems** — the postdoc values `1/2, 1/3, 1/3, 3/10, …` and the best-or-worst values `1, 2/3, 2/3, 3/5, …` for `n = 2, …, 9` are not yet computed from the closed forms. Neither is the three-candidate example. These are direct evaluations of the proved formulas.
- **Limits of the rank values** — the tree index has no statement that the postdoc value tends to `1/4`, or that the best-or-worst value tends to `1/2`, though the README's summary quotes the first. The secretary analogue, convergence to `1/e`, is already present.
- **The full-information example at `n = 1`** — the roadmap's worked example of the extremal laws, where stopping at once and waiting both win with probability `1/2`, is not in the tree. It should follow from the Layer 3 sharpness theorem.
