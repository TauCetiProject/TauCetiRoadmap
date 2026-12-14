<!--tauceti-status:v1 {"roadmap":"BestArmIdentification","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniform allocation (1.3); whether the 1.1 bandit model has been copied from MultiArmedBandits is not established","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the error bound P(gap \u003e ε) ≤ δ of median elimination; plays per phase and the schedule-length count are proved","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"14bbbeea74507e5ad8544f82eb60456c004c32371a043439e2a0740f9a143e71","roadmap":"BestArmIdentification","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: BestArmIdentification

This file documents the status of the BestArmIdentification roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 is done: the deterministic guarantee of successive halving on loss sequences is proved. The halving schedule of 1.2 is now complete, both as arithmetic and as a sampling condition on a policy with almost-sure exact play counts, and the round count of median elimination is proved. No probabilistic error bound has landed yet: there is nothing for uniform allocation, sequential halving or median elimination, and no lower bound.

### Named results

- **The guarantee of successive halving** — when loss sequences converge to their limits at the rate of an antitone envelope tending to `0`, a budget above `2L · max_{1≤i<n} (i + 1)(1 + envelopeInv γ (max(ε/4, (ν i − ν 0)/2)))` leaves only arms whose limits are within `ε/2` of arm `0`'s. It holds with any tie-breaking and with arms in any order, using the strict inverse and the `⌈m/2⌉` rule that repair the source. ([`limit_sub_le_of_isSuccessiveHalving`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SuccessiveHalving.html#TauCeti.limit_sub_le_of_isSuccessiveHalving))
- **Exact play counts under sequential halving** — under any Markov environment, a policy following the halving schedule plays every survivor exactly `T ℓ` times in phase `ℓ`, almost surely and simultaneously for all phases and arms. Both the sequential-halving bounds and median elimination's error bound start from this. ([`ae_phaseCount_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/SequentialHalving.html#TauCeti.Bandit.IsSequentialHalving.ae_phaseCount_eq))
- **The length of median elimination** — with `L` phases on at most `2^L` arms and `δ ≤ 1`, the schedule ends by round `(256c·2^L/ε²)(9 log(3/δ) + 81 log 2) + 2·2^L`. The source gives this count only in `O` form. ([`phaseStart_medianEliminationPlays_le`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/MedianElimination.html#TauCeti.Bandit.phaseStart_medianEliminationPlays_le))
- **Pigeonhole for a phase** — if each of the `|A|·T` rounds of a phase plays an arm of `A` that has had fewer than `T` plays in that phase, then every arm of `A` is played exactly `T` times. It is the deterministic core of the exact counts. ([`phaseCount_eq_of_forall_mem`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/HalvingSchedule.html#TauCeti.Bandit.phaseCount_eq_of_forall_mem))

### Notable definitions and infrastructure

- **The sequential-halving condition** — [`IsSequentialHalving`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/SequentialHalving.html#TauCeti.Bandit.IsSequentialHalving) ties a policy to predictable survivor sets and a final recommendation. Its policy may only play [permitted arms](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/SequentialHalving.html#TauCeti.Bandit.halvingAvailableArms), meaning current survivors still below quota, and that set is nonempty at every history, including unreachable ones. The pathwise part, [`IsHalvingSurvivors`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/HalvingSchedule.html#TauCeti.Bandit.IsHalvingSurvivors), already forces exactly `halvingSize` survivors after each phase. With at most `2^L` arms it leaves a single final arm.
- **Halving sizes and phase boundaries** — [`halvingSize`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/HalvingSchedule.html#TauCeti.Bandit.halvingSize) (`⌈k/2^ℓ⌉`) and [`phaseStart`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/HalvingSchedule.html#TauCeti.Bandit.phaseStart) fix the round at which each phase begins. Every count in sequential halving and median elimination is built on their bounds.
- **The strict envelope inverse** — [`envelopeInv`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SuccessiveHalving.html#TauCeti.envelopeInv) is the first index at which the envelope drops strictly below `y`. The strict inequality is what lets the successive-halving guarantee survive arbitrary tie-breaking.

### Roadmap coverage

Layer 3 is done. Layer 1 is partial. The halving schedule of 1.2 is in place, with the survivor sizes, the measurable and predictable survivor sets, the plays-in constraint and the almost-sure exact play counts. Uniform allocation (1.3) is missing. The supplied material does not show whether the 1.1 model has been copied from MultiArmedBandits: the play-count theorem is stated for a general Markov environment. Layer 4 is partial: the plays per phase and the bound on the schedule's length are proved, but the error bound `P(gap > ε) ≤ δ` is not. Layers 2 and 5 are untouched.

## The frontier

- **Median elimination's error bound (4.1)** — the per-phase estimate, using Markov's inequality on the number of bad arms that deviate, and then the sum over phases. The count and the halving condition are both in place, so what remains is the probabilistic argument through the weighted-noise sub-Gaussian bound of MultiArmedBandits 2.1.
- **The phase-by-phase sequential-halving bound (2.1)** — `3 Σ exp(−T ℓ · j_ℓ/(4cH₂))` for any number of arms. Its stated prerequisites, the halving condition with its exact play counts, are now proved. It also needs MultiArmedBandits 2.1 and Markov's inequality.
- **Sequential halving with an even split (2.2)** — `3 L exp(−n/(16 c L H₂))` for `2^L` arms and a divisible budget. It follows quickly from 2.1.
- **Uniform allocation (1.3)** — the bound `Σ exp(−m Δ²/(4c))` by the weighted-noise bound and a union bound. It needs the 1.1 model, whose presence the supplied material does not confirm.
- **Lower bounds (5.1, 5.2)** — the fixed-budget change of measure and the Gaussian lower bound. They are independent of Layers 2–4 but rest on MultiArmedBandits 4.1 and on MathematicalStatisticsNonparametric 1.3–1.4, which the supplied material does not confirm are present.
