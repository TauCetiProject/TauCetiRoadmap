<!--tauceti-status:v1 {"roadmap":"BallsIntoBinsAndTwoChoices","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"finite tail bounds for the largest load (2.2) and the log n / log log n law (2.3)","state":"partial"},{"id":"Layer 3","remaining":"the Erdős–Rényi limit tendsto_forall_le_load","state":"untouched"},{"id":"Layer 4","remaining":"the upper and lower bounds of Azar, Broder, Karlin and Upfal (4.3, 4.4)","state":"partial"}],"readme_sha":"1306ade1b33e70f1bdcb22a955b3f744d822c6e4682c414a0b90803daa33e4d4","roadmap":"BallsIntoBinsAndTwoChoices","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: BallsIntoBinsAndTwoChoices

This file documents the status of the BallsIntoBinsAndTwoChoices roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: Chernoff bounds and the domination of adapted indicators by a binomial law. Layer 4 has its combinatorial half: the majorization step lemma and the optimality of greedy rules. Layer 2 has Poissonization but none of its load bounds, and Layer 3 (the Erdős–Rényi limit) has not begun. Neither of the two headline two-choice bounds of Azar, Broder, Karlin and Upfal is proved yet.

### Named results

- **Greedy allocation is optimal (Azar–Broder–Karlin–Upfal)** — for any numbers of balls, bins and choices, every greedy rule and every online rule, the probability that the largest load exceeds `k` is no larger under the greedy rule ([`greedy_maxLoad_tail_le`](https://taucetiproject.org/docs/TauCeti/Probability/BallsIntoBins/Greedy.html#TauCeti.Probability.greedy_maxLoad_tail_le)). It follows from a coupling of offer sequences that keeps the greedy loads weakly majorized ([`exists_equiv_weaklyMajorizes_allocLoads`](https://taucetiproject.org/docs/TauCeti/Probability/BallsIntoBins/Greedy.html#TauCeti.Probability.exists_equiv_weaklyMajorizes_allocLoads)).
- **Poissonization of the one-choice loads** — for `m ≥ 1` balls, any nonnegative function of the load vector has expectation at most `e √m` times its expectation under independent Poisson loads of mean `m/n` ([`lintegral_load_le_poisson`](https://taucetiproject.org/docs/TauCeti/Probability/BallsIntoBins/Poissonization.html#TauCeti.Probability.lintegral_load_le_poisson)).
- **Chernoff bounds for the binomial law** — if `N p ≤ m ≤ t` then `P(Bin(N, p) ≥ t) ≤ (m/t)^t e^(t − m)`, and symmetrically for the lower tail when `0 ≤ t ≤ m ≤ N p` ([`binomial_real_ge_le_rpow_mul_exp`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Binomial/Chernoff.html#TauCeti.Probability.binomial_real_ge_le_rpow_mul_exp), [`binomial_real_le_le_rpow_mul_exp`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Binomial/Chernoff.html#TauCeti.Probability.binomial_real_le_le_rpow_mul_exp)). The specialisations `P(B ≥ e m) ≤ e^(−m)` and `P(B ≤ m/2) ≤ e^(−m/8)`, needed by Layer 4, are proved too.
- **Adapted indicators are dominated by a binomial law** — if each indicator depends only on the draws so far and is true for at most (respectively at least) a proportion `p` of the current draw, their count has binomial-dominated upper (respectively lower) tails ([`card_card_filter_ge_le_binomial_of_adapted`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/AdaptedDomination.html#Finset.card_card_filter_ge_le_binomial_of_adapted), [`card_card_filter_le_le_binomial_of_adapted`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/AdaptedDomination.html#Finset.card_card_filter_le_le_binomial_of_adapted)).
- **The majorization step lemma** — if two nonincreasing load vectors satisfy `u ≺_w v`, adding one ball at the same coordinate keeps `u + eᵢ ≺_w v + eᵢ` ([`weaklyMajorizes_add_single`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Majorization/AddSingle.html#TauCeti.weaklyMajorizes_add_single)).

### Notable definitions and infrastructure

- **Online allocation rules** — [`AllocationRule`](https://taucetiproject.org/docs/TauCeti/Probability/BallsIntoBins/Greedy.html#TauCeti.Probability.AllocationRule), with the loads [`allocLoads`](https://taucetiproject.org/docs/TauCeti/Probability/BallsIntoBins/Greedy.html#TauCeti.Probability.allocLoads) after `t` balls and the predicate [`IsGreedy`](https://taucetiproject.org/docs/TauCeti/Probability/BallsIntoBins/Greedy.html#TauCeti.Probability.IsGreedy), fix the `d`-choice model of the Conventions; the bounds of 4.3 and 4.4 will be stated against them.
- **The upper Stirling bound** `n! ≤ e √n (n/e)^n` ([`factorial_le_exp_one_mul_sqrt_mul_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Log/Factorial.html#TauCeti.factorial_le_exp_one_mul_sqrt_mul_pow)), which turns the comparison of the multinomial law with a product of Poisson laws ([`multinomialMeasure_le_exp_one_mul_sqrt_smul_pi_poissonMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Multinomial/Poisson.html#Convexity.StdSimplex.multinomialMeasure_le_exp_one_mul_sqrt_smul_pi_poissonMeasure)) into the explicit factor of Poissonization.
- **The moment generating function of the binomial law is at most the Poisson one** ([`mgf_id_map_cast_binomial_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Binomial/Chernoff.html#TauCeti.Probability.mgf_id_map_cast_binomial_le)), the single estimate behind both Chernoff tails.

### Roadmap coverage

Layer 1 is done (1.1 and 1.2). Layer 2 is partial: Poissonization (2.1) is proved, but the finite tail bounds for the largest load (2.2) and the `log n / log log n` law (2.3) are not. Layer 3 is untouched; a search of the library finds no covering or coupon-collector limit. Layer 4 is partial: 4.1 and 4.2 are done, while the upper and lower bounds of Azar, Broder, Karlin and Upfal (4.3, 4.4) have not begun.

## The frontier

- **The upper bound of Azar, Broder, Karlin and Upfal (4.3)**: `greedy_maxLoad_upper`, the `log log n / log d + C` threshold with failure probability `C (log n)^d / n`. Its prerequisites, 1.1 and 1.2, are now both in place, so nothing upstream blocks it.
- **The lower bound of Azar, Broder, Karlin and Upfal (4.4)**: `greedy_maxLoad_lower`, by the windowed induction of the route. It also needs only 1.1 and 1.2. Combined with 4.2, it then applies to every online rule.
- **Finite tail bounds for the largest load (2.2)**: a union bound for the upper tail, and Poissonization applied to an indicator for the lower tail. Two largest-load definitions now coexist, one next to list scheduling ([`TauCeti.maxLoad`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/ListSchedule.html#TauCeti.maxLoad)) and one in the balls-into-bins module ([`TauCeti.Probability.maxLoad`](https://taucetiproject.org/docs/TauCeti/Probability/BallsIntoBins/Basic.html#TauCeti.Probability.maxLoad)), so the statement will need to pick one or connect them.
- **The `log n / log log n` law (2.3)**: `tendsto_maxLoad_log_div_log_log`, which follows from 2.2 by the asymptotics in the route.
- **The Erdős–Rényi limit (3.1)**: `tendsto_forall_le_load`, which contains the coupon collector's limit law. It is self-contained and uses Mathlib only.
