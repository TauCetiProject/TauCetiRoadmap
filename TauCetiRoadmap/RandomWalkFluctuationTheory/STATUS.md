<!--tauceti-status:v1 {"roadmap":"RandomWalkFluctuationTheory","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the nonnegative form P(S_j ≥ 0, j ≤ 2n) = u₂ₙ and the law of the first return time (1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"1feb0dfeddc227755a25c7eca31ae0a8ab506eda1602f92d2a570567a7782bf5","roadmap":"RandomWalkFluctuationTheory","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: RandomWalkFluctuationTheory

This file documents the status of the RandomWalkFluctuationTheory roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly done. The walk on the integers, its binomial law, the reflection principle, the law of the maximum, the ballot theorem and the avoiding-zero identity are all proved. What is left of it is the nonnegative form of avoiding zero and the law of the first return time. The arcsine laws (Layer 2) and Pólya's theorem (Layer 3) have not begun.

### Named results

- **The reflection principle** — the walk reaches level `a` by time `n` and ends at `b ≤ a` with the same probability as it ends at `2a − b` (Durrett, Theorem 4.9.1): [`measure_exists_le_partialSum_and_partialSum_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Reflection.html#TauCeti.Probability.IsSimpleRandomWalk.measure_exists_le_partialSum_and_partialSum_eq).
- **The law of the maximum** — the maximum of `S₀, …, Sₙ` is at least `a` with probability `P(Sₙ ≥ a) + P(Sₙ > a)`: [`measure_exists_le_partialSum`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Reflection.html#TauCeti.Probability.IsSimpleRandomWalk.measure_exists_le_partialSum).
- **The ballot theorem** — `n` times the probability that the walk stays positive at times `1, …, n` and ends at `k` is `k · P(Sₙ = k)`, in the multiplied form that stays true at `n = 0` (Durrett, Theorem 4.9.2): [`natCast_mul_measure_forall_pos_and_partialSum_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Ballot.html#TauCeti.Probability.IsSimpleRandomWalk.natCast_mul_measure_forall_pos_and_partialSum_eq).
- **Avoiding zero** — the walk misses `0` at times `1, …, 2n` with probability `u₂ₙ = P(S₂ₙ = 0)` (Durrett, Lemma 4.9.3), which is the `k = 0` case of the law of the last zero: [`measure_forall_ne_zero_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Ballot.html#TauCeti.Probability.IsSimpleRandomWalk.measure_forall_ne_zero_eq). Its [positive form](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Ballot.html#TauCeti.Probability.IsSimpleRandomWalk.two_mul_measure_forall_pos_eq) is proved too.
- **The binomial law of the position** — `P(Sₙ = x)` is `C(n, (n + x)/2) 2⁻ⁿ` when it can be positive and zero otherwise. In particular the [return probability at time `2n` is `C(2n, n)/4ⁿ`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Endpoints.html#TauCeti.Probability.IsSimpleRandomWalk.measure_partialSum_two_mul_eq_zero_eq_centralBinom_div), the quantity that Layers 2 and 3 both use: [`measure_partialSum_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Endpoints.html#TauCeti.Probability.IsSimpleRandomWalk.measure_partialSum_eq).

### Notable definitions and infrastructure

- **The simple random walk hypothesis** — [`IsSimpleRandomWalk`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Simple.html#TauCeti.Probability.IsSimpleRandomWalk) asks that the steps be independent with the fair-sign law [`signLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Int.html#TauCeti.Probability.signLaw). It is preserved by negating the steps and by injective reindexing, which gives the symmetry of the walk and lets a later argument restart the walk at a fixed time.
- **Reduction to counting** — the first `n` steps [have the product law](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Simple.html#TauCeti.Probability.IsSimpleRandomWalk.hasLaw_steps_fin), so [every finite path event has its sign-counting probability](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Endpoints.html#TauCeti.Probability.IsSimpleRandomWalk.measure_steps_mem_eq_card). Every remaining statement of Layers 1 and 2 becomes a count of sign vectors through this result.

### Roadmap coverage

Layer 1 is partial. Sections 1.1–1.3 are done: the walk, its finite law, its binomial law and symmetry, the comparison of `signLaw` with the Rademacher law, the reflection principle with the law of the maximum, and the ballot theorem. In 1.4, avoiding zero and its positive form are proved. The nonnegative form `P(S_j ≥ 0 for j ≤ 2n) = u₂ₙ` and the law of the first return time `R` are not. Layers 2 and 3 are untouched. The tree has no last zero, no time spent positive, no arcsine limit for the walk, no lattice step law and no return criterion for walks on `ℤ^d`.

## The frontier

- **The rest of avoiding zero (1.4)** — prove `P(S_j ≥ 0 for j = 1, …, 2n) = u₂ₙ` by removing the first up-step from the positive form. Then derive `P(R > 2n) = u₂ₙ` and `P(R = 2n) = u₂ₙ₋₂ − u₂ₙ` for the first return time. The time spent positive (2.2) needs both.
- **The law of the last zero (2.1)** — define `lastZero` and prove `P(lastZero ξ (2n) = 2k) = u₂ₖ u₂ₙ₋₂ₖ`. It splits the steps at time `2k` and applies avoiding zero to the second block. Avoiding zero and reindexing of the walk are already in place.
- **The time spent positive (2.2)** — define `timePositive` and prove that it has the same law as the last zero. The induction runs over the first return time, so it waits on the first item.
- **The return criterion on `ℤ^d` (3.2)** — identify the path of a walk with independent steps with Tau Ceti's `markovChainLaw` for the translation kernel, then read off the Green-sum criterion. The recurrence results it consumes from Tau Ceti are in the tree. It does not depend on Layer 1, so it can proceed in parallel.
- **The lattice step law (3.1)** — define `latticeStepLaw d` and `IsLatticeWalk` with the closed-path formula for `P(S₂ₙ = 0)`. Both halves of Pólya's theorem need it, together with 3.2.
