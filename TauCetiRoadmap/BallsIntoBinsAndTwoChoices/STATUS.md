<!--tauceti-status:v1 {"roadmap":"BallsIntoBinsAndTwoChoices","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"binomial_chernoff (both tails) and card_adapted_le_binomial","state":"untouched"},{"id":"Layer 2","remaining":"Poissonization 2.1, finite tail bounds 2.2, the log n / log log n law 2.3","state":"untouched"},{"id":"Layer 3","remaining":"the Erdős–Rényi limit tendsto_forall_le_load","state":"untouched"},{"id":"Layer 4","remaining":"allocation rules and greedy optimality (4.2); the upper and lower bounds of Azar, Broder, Karlin and Upfal (4.3, 4.4)","state":"partial"}],"readme_sha":"1306ade1b33e70f1bdcb22a955b3f744d822c6e4682c414a0b90803daa33e4d4","roadmap":"BallsIntoBinsAndTwoChoices","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: BallsIntoBinsAndTwoChoices

This file documents the status of the BallsIntoBinsAndTwoChoices roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the combinatorial base of Layer 4 has landed: the majorization step lemma (4.1), together with the exchange fact that the greedy-optimality proof needs. All of the probability is still to come. Layers 1–3 are untouched, and so are the three probabilistic theorems of Layer 4: greedy optimality and the two Azar–Broder–Karlin–Upfal bounds.

### Named results

- **The majorization step lemma of Azar, Broder, Karlin and Upfal**: if two nonincreasing load vectors in `Fin n → ℕ` satisfy `u ≺_w v`, then adding one ball at the same coordinate keeps `u + eᵢ ≺_w v + eᵢ`. This is their Lemma 3.4 and the induction step of 4.2. ([`weaklyMajorizes_add_single`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Majorization/AddSingle.html#TauCeti.weaklyMajorizes_add_single))

### Notable definitions and infrastructure

- **Moving a ball to a fuller bin**: if `u b ≤ u a`, then the vector with a step at `b` is majorized by the vector with the same step at `a`. This is fact (ii) in the route of 4.2, and it lets that route compare an arbitrary online rule with a greedy one. ([`majorizes_add_single_of_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Majorization/AddSingle.html#TauCeti.majorizes_add_single_of_le))
- **Prefix sums against largest subset sums**: for an antitone tuple, the largest sum of `i` coordinates is the sum of the first `i` ([`Antitone.maxSubsetSum_eq_prefixSum`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Sum/MaxSubsetSum.html#Antitone.maxSubsetSum_eq_prefixSum)). Companion bounds of prefix sums by largest subset sums, such as [`prefixSum_add_apply_le_maxSubsetSum`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Sum/MaxSubsetSum.html#TauCeti.prefixSum_add_apply_le_maxSubsetSum), landed alongside the step lemma.

### Roadmap coverage

Layer 1 (Chernoff bounds for the binomial law and the domination of adapted indicators), Layer 2 (Poissonization, finite tail bounds for the largest load and the `log n / log log n` law) and Layer 3 (the Erdős–Rényi covering limit) are untouched. Layer 4 is partial. 4.1 is done. For 4.2, the exchange fact is proved, but allocation rules, `allocLoads`, `IsGreedy` and the statement `greedy_maxLoad_tail_le` are not. 4.3 and 4.4 have not begun.

## The frontier

- **Greedy rules are optimal (4.2)**: this needs `AllocationRule`, `allocLoads` and `IsGreedy`, then the induction that builds bijections of offers under which greedy loads stay weakly majorized. Both majorization ingredients are now in place, so nothing upstream blocks it.
- **Chernoff bounds for the binomial law (1.1)**: `binomial_chernoff`, both tails, on Mathlib's binomial law. It is the prerequisite for 4.3 and 4.4 and depends on no other layer.
- **Adapted indicators are dominated by a binomial law (1.2)**: `card_adapted_le_binomial`, the other tool behind 4.3 and 4.4, proved by an averaging argument over one coordinate at a time.
- **Poissonization and the one-choice law (2.1–2.3)**: the `e √m` comparison with independent Poisson loads, then the tail bounds for the largest load, then the `log n / log log n` limit. This layer is independent of Layers 1 and 4.
- **The Erdős–Rényi limit (3.1)**: `tendsto_forall_le_load`, which contains the coupon collector's limit law. It is self-contained and uses Mathlib only.
