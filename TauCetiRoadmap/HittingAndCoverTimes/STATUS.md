<!--tauceti-status:v1 {"roadmap":"HittingAndCoverTimes","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the mean hitting time formula via the fundamental matrix, hitting from stationarity, random target lemma, cycle identity","state":"untouched"},{"id":"Layer 3","remaining":"t_mix(1/4) ≤ 2 max_x E_π τ_x + 1 for lazy reversible chains","state":"untouched"},{"id":"Layer 4","remaining":"Matthews' upper and lower bounds (4.2, 4.3)","state":"partial"}],"readme_sha":"c5809f1ceebde952bfd83d810578f037927d42dc5da56128642fa097f2aa7ec2","roadmap":"HittingAndCoverTimes","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: HittingAndCoverTimes

This file documents the status of the HittingAndCoverTimes roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: mean hitting times, their characterisation as the least solution of the first-step equations, the real linear system, and the hitting time identity on networks. Layer 4 has its definitions, but neither of Matthews' bounds. The fundamental-matrix formulas of Layer 2 and the mixing bound of Layer 3 have not begun.

### Named results

- **The hitting time identity** — on a preconnected electrical network, the mean time for the walk from `a` to hit `z` is `Σ_x c(x) v(x)`, where `v` is the voltage of the unit current from `a` to `z`. This is Tetali's identity, Lyons–Peres Proposition 2.20 ([`meanHittingTime_walk_eq_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/HittingTime.html#TauCeti.ElectricalNetwork.meanHittingTime_walk_eq_sum)). A worked example with two unjoined vertices shows that the connectivity hypothesis cannot be dropped.
- **The real linear system for mean hitting times** — on a finite state space where `A` is reachable from every state, every `E_x τ_A` is finite, and `x ↦ E_x τ_A` is the unique real solution of the first-step equations ([`meanHittingTime_ne_top_and_eq_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/LinearSystem.html#ProbabilityTheory.Kernel.meanHittingTime_ne_top_and_eq_iff)).
- **The least solution of the first-step equations** — for any Markov kernel on a countable state space, `x ↦ E_x τ_A` is the least `[0, ∞]`-valued solution of `h = 0` on `A`, `h(x) = 1 + Σ_y P(x, y) h(y)` off `A`, with no irreducibility assumed. This is Norris's minimal-solution theorem ([`isLeast_meanHittingTime_of_countable`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime.html#ProbabilityTheory.Kernel.isLeast_meanHittingTime_of_countable)), and a measurable-space version uses an integral against the kernel ([`isLeast_meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime.html#ProbabilityTheory.Kernel.isLeast_meanHittingTime)).
- **First-step analysis of the mean return time** — the mean return time to `x` is `1 + ∫ E_y τ_x dκ(x)`, the identity that Layer 2's route combines with Kac's formula ([`meanReturnTime_eq_one_add_lintegral_meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime.html#ProbabilityTheory.Kernel.meanReturnTime_eq_one_add_lintegral_meanHittingTime)).
- **Hitting is no slower than covering** — the mean hitting time of any state in a target set is at most that set's mean cover time, LPW (11.2) ([`meanHittingTime_le_meanCoverTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CoverTime.html#ProbabilityTheory.Kernel.meanHittingTime_le_meanCoverTime)).

### Notable definitions and infrastructure

- **Mean hitting time** ([`meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime.html#ProbabilityTheory.Kernel.meanHittingTime)) — the expected first entrance time, counted from time zero and valued in `[0, ∞]`, so a set missed with positive probability has mean `⊤`. Every later layer is stated in terms of it.
- **Cover time and mean cover time** ([`Finset.coverTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CoverTime.html#Finset.coverTime), [`meanCoverTime`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CoverTime.html#ProbabilityTheory.Kernel.meanCoverTime)) — the largest of the target states' hitting times along a path, and its mean. The basic facts are in place: it is monotone in the target, reduces to the hitting time for a singleton, and is measurable. Matthews' bounds are statements about these objects.
- **The maximum principle off a reachable set** ([`nonpos_of_forall_le_sum_measureReal_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Transition.html#ProbabilityTheory.Kernel.nonpos_of_forall_le_sum_measureReal_mul)) — on a finite state space where `A` is reachable from every state, a real function dominated off `A` by its one-step average is controlled by its values on `A`. This is what gives uniqueness for the real linear system.

### Roadmap coverage

Layer 1 is done: all four sections (1.1–1.4) are proved, with the checks for 1.4 as worked examples. Layer 4 is partial: 4.1 (cover times) is done, and Matthews' upper and lower bounds (4.2, 4.3) remain. Layers 2 and 3 are untouched.

## The frontier

- **Matthews' upper bound (4.2)** — `E_x τ_cov ≤ (max_{a,b} E_a τ_b) H_(n − 1)`. It needs only 4.1 and Tau Ceti's strong Markov property, so it can start now. The work is the random-permutation argument.
- **Matthews' lower bound (4.3)** — the matching bound `(min_{a ≠ b ∈ A} E_a τ_b) H_(|A| − 1)` for the mean cover time of `A`. It uses the same machinery as 4.2, plus the strong Markov property at `τ_A` for starts outside `A`.
- **The mean hitting time formula (2.1)** — `E_x τ_y = (Z(y, y) − Z(x, y))/π(y)` for irreducible finite chains. The 1.3 prerequisite is now in place, as is the first-step return-time identity. It still needs Kac's formula from MarkovChainsAndRenewal and the fundamental matrix from MCMCAsymptoticVariance.
- **Hitting from stationarity, the random target lemma and the cycle identity (2.2–2.4)** — each follows 2.1. The random target lemma and the cycle identity need only 2.1, and 2.2 also needs MCMCAsymptoticVariance's identities for `Z`.
- **Hitting bounds mixing (3.1)** — `t_mix(1/4) ≤ 2 max_x E_π τ_x + 1` for lazy reversible chains. It waits on 2.2 and on MarkovChainMixing's mixing time and spectral decomposition.
