<!--tauceti-status:v1 {"roadmap":"BestArmIdentification","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the policy-level IsSequentialHalving predicate with a.s. exact play counts, uniform allocation (1.3); the 1.1 model copy is not established","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the error bound P(gap \u003e ε) ≤ δ of median elimination; plays per phase and the schedule-length count are proved","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"5338330dbd8ea7fdde032226d77cffe0dacc3b2bef2924ee8e466ca4fe5e439b","roadmap":"BestArmIdentification","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: BestArmIdentification

This file documents the status of the BestArmIdentification roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 is done: the deterministic guarantee of successive halving on loss sequences is proved. The combinatorics of halving schedules (Layer 1.2) and the count of median elimination (part of 4.1) are in place. The supplied material does not establish any probabilistic statement: no bound on the probability of error for uniform allocation, sequential halving or median elimination, and no lower bound.

### Named results

- **The guarantee of successive halving** — when loss sequences converge to their limits at the rate of an antitone envelope tending to `0`, a budget above `2L · max_{1≤i<n} (i + 1)(1 + envelopeInv γ (max(ε/4, (ν i − ν 0)/2)))` leaves only arms whose limits are within `ε/2` of arm `0`'s. It holds with any tie-breaking and arms in any order, with the strict inverse and the `⌈m/2⌉` rule that repair the source. ([`limit_sub_le_of_isSuccessiveHalving`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SuccessiveHalving.html#TauCeti.limit_sub_le_of_isSuccessiveHalving))
- **The length of median elimination** — with `L` phases on at most `2^L` arms and `δ ≤ 1`, the schedule ends by round `(256c·2^L/ε²)(9 log(3/δ) + 81 log 2) + 2·2^L`, the explicit count that the source gives only in `O` form. ([`phaseStart_medianEliminationPlays_le`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/MedianElimination.html#TauCeti.Bandit.phaseStart_medianEliminationPlays_le))
- **Pigeonhole for a phase** — if each of the `|A|·T` rounds of a phase plays an arm of `A` that has had fewer than `T` plays in the phase, then every arm of `A` is played exactly `T` times. This is the deterministic core of the claim that the surviving arms are played equally often. ([`phaseCount_eq_of_forall_mem`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/HalvingSchedule.html#TauCeti.Bandit.phaseCount_eq_of_forall_mem))

### Notable definitions and infrastructure

- **Halving sizes and phase boundaries** — [`halvingSize`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/HalvingSchedule.html#TauCeti.Bandit.halvingSize) (`⌈k/2^ℓ⌉`) and [`phaseStart`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/HalvingSchedule.html#TauCeti.Bandit.phaseStart) fix the round at which each phase begins. Their bounds (exactly `2^(L−ℓ)` arms from `2^L`, at most that many from fewer) are what the counts of sequential halving and median elimination run on.
- **Pathwise survivor conditions** — [`IsHalvingSurvivors`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/HalvingSchedule.html#TauCeti.Bandit.IsHalvingSurvivors) records, trajectory by trajectory, the nested surviving sets that keep the better half by phase sum. They already force exactly `halvingSize` survivors after each phase and a single final arm, the recommendation, when there are at most `2^L` arms. These conditions are the deterministic half of the roadmap's `IsSequentialHalving`.
- **The strict envelope inverse** — [`envelopeInv`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SuccessiveHalving.html#TauCeti.envelopeInv), the first index at which the envelope drops strictly below `y`. Using the strict inequality is what makes the successive-halving guarantee hold under arbitrary tie-breaking.

### Roadmap coverage

Layer 3 is done (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/9524). Layer 1 is partial. The arithmetic and pathwise content of 1.2 has landed, but the policy-level predicate `IsSequentialHalving` (measurability, dependence on earlier rounds, the plays-in constraint) has not, and uniform allocation (1.3) is missing. The supplied material does not show whether the bandit model of 1.1 has been copied over from MultiArmedBandits. Layer 4 is partial: the plays per phase and the bound on the schedule's length are proved, but the error bound `P(gap > ε) ≤ δ` is not. Layers 2 and 5 are untouched.

## The frontier

- **The sequential-halving predicate (1.2)** — wrap `IsHalvingSurvivors` with measurable survivor sets that depend only on earlier phases and the plays-in condition on the policy. Then derive the almost-sure exact play counts from the pigeonhole lemma and `ae_forall_mem_of_playsIn`. This needs the 1.1 model from MultiArmedBandits.
- **Uniform allocation (1.3)** — the bound `Σ exp(−m Δ²/(4c))` via the weighted-noise sub-Gaussian bound of MultiArmedBandits 2.1 and a union bound. It needs 1.1 but not the halving predicate.
- **Median elimination's error bound (4.1)** — the per-phase estimate (Markov's inequality on the number of bad arms that deviate) and the sum over phases. The count is already done; the predicate of 1.2 is needed first.
- **Sequential halving (2.1, 2.2)** — the phase-by-phase bound `3 Σ exp(−T ℓ · j_ℓ/(4cH₂))` and the even-split corollary. Both need the predicate of 1.2.
- **Lower bounds (5.1, 5.2)** — the fixed-budget change of measure and the Gaussian lower bound. They are independent of Layers 2–4 but rest on MultiArmedBandits 4.1 and MathematicalStatisticsNonparametric 1.3–1.4, whose presence the supplied material does not confirm.
