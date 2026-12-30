<!--tauceti-status:v1 {"roadmap":"OddsTheoremAndSecretaryVariants","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3, the lower bound (n/(n+1))^n \u003e 1/e at the odds threshold, and 1.4, its sharpness at p = 1/(n+1)","state":"partial"},{"id":"Layer 2","remaining":"2.2, the postdoc value, and 2.3, the best-or-worst value, over the relative-rank filtration","state":"partial"},{"id":"Layer 3","remaining":"3.2: the extremal laws attaining (n/(n+1))^n, now unblocked since the odds theorem 1.2 is proved","state":"partial"}],"readme_sha":"00cce6b35aaa9fd2e923b6c456671b51ba9490a0a644bec6e7402d1beddb4072","roadmap":"OddsTheoremAndSecretaryVariants","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: OddsTheoremAndSecretaryVariants

This file documents the status of the OddsTheoremAndSecretaryVariants roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Each of the three layers now has its central theorem: Bruss's odds theorem over all stopping times (1.1 and 1.2), the independence and uniformity of relative ranks (2.1), and the Allaart–Islas full-information lower bound (3.1). Layer 1 still lacks the `(n/(n+1))^n` lower bound and its sharpness. Layer 2 lacks the postdoc and best-or-worst problems, and Layer 3 lacks the extremal laws that make its bound exact.

### Named results

- **Bruss's odds theorem** — for trials adapted to a filtration, each independent of the past, stopping at the first success from the odds threshold on maximises the probability of stopping on the last success, and that maximum is the probability of exactly one success from the threshold on ([`isGreatest_integral_stoppedValue_lastSuccessReward`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Odds/Optimality.html#TauCeti.isGreatest_integral_stoppedValue_lastSuccessReward)).
- **The rule from a fixed trial** — stopping at the first success from trial `k` on wins exactly when there is exactly one success among trials `k, …, n − 1`, so its winning probability is `oneSuccessProb p k n` ([`integral_stoppedValue_lastSuccessReward_hittingBtwn`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Odds/LastSuccess.html#TauCeti.integral_stoppedValue_lastSuccessReward_hittingBtwn)).
- **Relative ranks of an i.i.d. sample are independent and uniform** — for i.i.d. qualities whose law has no atoms, the `i`-th relative rank is uniform on `{0, …, i}` and the ranks are independent, so OptimalStopping's `IsRelativeRanks` hypothesis holds for real samples ([`isRelativeRanks_countAbove`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/CountAbove.html#TauCeti.isRelativeRanks_countAbove)).
- **The Allaart–Islas lower bound for full information** — for `n + 1` independent real observations with atomless but possibly different laws, some stopping time picks the largest with probability at least `(n/(n+1))^n` ([`exists_stoppingTime_pow_le_bestChoice`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/FullInformation.html#TauCeti.exists_stoppingTime_pow_le_bestChoice)).

### Notable definitions and infrastructure

- **The odds threshold** — the largest index from which no success is at most as likely as exactly one. Its backward-induction equation and its translation into "the odds sum to at least one" are what the lower bound (1.3) and the extremal laws (3.2) will compute with ([`oddsThreshold`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Odds/Threshold.html#TauCeti.oddsThreshold), [`prod_le_oneSuccessProb_iff_one_le_sum_div`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Odds/Threshold.html#TauCeti.prod_le_oneSuccessProb_iff_one_le_sum_div)).
- **Relative ranks and their law** — `countAbove` counts the earlier candidates above a given one, and [`measure_forall_countAbove_eq`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/CountAbove.html#TauCeti.measure_forall_countAbove_eq) gives each of the `n!` admissible rank vectors probability `1/n!`. The postdoc and best-or-worst arguments start from this.
- **The arithmetic–geometric mean step** — the product of the `1 + r i` is at most `(1 + x/#s)^#s` when the `r i` sum to at most `x`. The full-information bound uses it, and the odds lower bound needs it in the same form ([`Real.prod_one_add_le_one_add_div_card_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/ProdOneAdd.html#Real.prod_one_add_le_one_add_div_card_pow)).

### Roadmap coverage

All three layers are partial. In Layer 1, 1.1 and 1.2 are done, but nothing in the tree index realises the lower bound `(n/(n+1))^n > 1/e` (1.3) or its sharpness at uniform odds (1.4). In Layer 2, 2.1 is done, and the tree index has nothing for the postdoc value `⌊n/2⌋(n − ⌊n/2⌋)/(n(n − 1))` (2.2) or the best-or-worst value (2.3). In Layer 3, 3.1 is done and 3.2, the extremal laws, is not.

## The frontier

- **Sharpness of the full-information bound (3.2)** — show that for the explicit mixture laws no stopping time beats `(n/(n+1))^n`. Its prerequisite, the odds theorem over a filtration that carries the observations themselves, is now available, so what remains is the reduction and the threshold computation at odds `1/n`.
- **The odds lower bound (1.3)** — when the odds sum to at least one, the value at the threshold is at least `(n/(n+1))^n`, which exceeds `1/e`. The threshold API and the arithmetic–geometric mean step are both in place.
- **Sharpness at uniform odds (1.4)** — at `p ≡ 1/(n+1)` the value is exactly `(n/(n+1))^n`, and `1/e` is the greatest lower bound. This needs 1.3.
- **The postdoc problem (2.2)** — the optimal probability of choosing the second-best candidate. It needs the conditional winning probabilities given the ranks, then a Snell-envelope induction. With 2.1 done, nothing blocks it.
- **The best-or-worst problem (2.3)** — the optimal probability of choosing either the best or the worst candidate, `2⌊n/2⌋(n − ⌊n/2⌋)/(n(n − 1))`. It follows the same pattern as 2.2.
