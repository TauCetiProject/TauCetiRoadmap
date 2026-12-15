<!--tauceti-status:v1 {"roadmap":"MultiArmedBandits","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 (reward kernel, banditLaw, gaps, pull counts, empirical means) and 1.3 (regret and its decomposition); 1.1 is done","state":"partial"},{"id":"Layer 2","remaining":"the sub-Gaussian bound for predictably weighted reward noises and the first rewards of an arm","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"fc28d68a9ca2611a56993ac0fd9d1d871d51c4c85811362c5b5ea1a9ea32a56b","roadmap":"MultiArmedBandits","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: MultiArmedBandits

This file documents the status of the MultiArmedBandits roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first block of Layer 1 is in place: the law of a policy's interaction with an environment (1.1) has its conditional-law, uniqueness and congruence results proved. Stochastic bandits, regret (1.2, 1.3) and everything in Layers 2 to 5 have not been started.

### Named results

- **Uniqueness of the law of the interaction** — a measure on trajectories under which round `0` has law `π.first ⊗ₘ ρ 0` and each history is followed by the joint step of policy and environment is the law of the interaction ([`eq_envLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.eq_envLaw)).
- **Congruence of the law of the interaction** — two policies with the same first law whose kernels agree at almost every history the first one reaches produce the same law, so results transfer to policies that obey a rule only almost surely ([`envLaw_congr`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.envLaw_congr)).
- **The conditional laws of arm and reward** — given the history through round `n`, the next arm has conditional law `π.next n`, and given also that arm, the reward has law `ρ (n + 1)` at it; these are the only facts about the interaction that the later layers are meant to use ([`condDistrib_arm_succ`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.condDistrib_arm_succ), [`condDistrib_reward_succ`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.condDistrib_reward_succ)).
- **Uniqueness of the trajectory measure** — in general Ionescu-Tulcea form, a measure on trajectories with σ-finite time-zero marginal `μ₀` and the right prefix-plus-next-coordinate laws is `trajMeasure μ₀ κ` ([`eq_trajMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/IonescuTulcea/Traj.html#ProbabilityTheory.Kernel.eq_trajMeasure)); its companion says the trajectory measure ignores null-set changes of the kernels ([`trajMeasure_congr`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/IonescuTulcea/Traj.html#ProbabilityTheory.Kernel.trajMeasure_congr)).

### Notable definitions and infrastructure

- **Policies** ([`Policy`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.Policy)) — a law of the first arm and Markov kernels from histories to arms, with deterministic policies as a special case; every algorithm in Layers 3 to 5 is to be an instance.
- **The law of the interaction** ([`envLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.envLaw)) — the trajectory measure of the joint arm-and-reward steps, with integral forms of the one-step identity ready for the supermartingale argument of Layer 2.
- **Playing in a set of arms** ([`Policy.PlaysIn`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.Policy.PlaysIn)) — a constraint on a policy's kernels at every history, which [`ae_forall_mem_of_playsIn`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.ae_forall_mem_of_playsIn) turns into an almost-sure statement about the arms played; this is how the case analyses of explore-then-commit and the upper confidence bound policy will be expressed.

### Roadmap coverage

Layer 1 is partial: 1.1 has its definitions and all of its listed results, including the deterministic-policy and monotonicity facts for `PlaysIn`. The supplied material does not show whether the 1.1 Checks have been carried out as examples. 1.2 (the reward kernel, `banditLaw`, means, gaps, pull counts and empirical means) and 1.3 (regret and its decomposition) have nothing yet. Layers 2 (weighted sub-Gaussian noise), 3 (explore-then-commit and the upper confidence bound policy), 4 (divergence decomposition, the Gaussian minimax bound, Lai–Robbins) and 5 (Exp3) are untouched.

## The frontier

- **Stochastic bandits and their statistics (1.2)** — define `rewardKernel`, `banditLaw`, `mean`, `gap`, `pullCount` and `empMean`, and prove the counting identities and `E_ν ([A_t = a] X_t) = mean ν a * P_ν (A_t = a)` from the integral forms already in place.
- **The regret decomposition (1.3)** — `regret ν π n = Σ_a gap ν a * E_ν (pullCount a n ω)` for finite means, with its corollaries; needs only 1.2.
- **Weighted reward noises are sub-Gaussian (2.1)** — the supermartingale argument over `envLaw`; needs `banditLaw` and the statistics of 1.2, after which the 1.1 integral identities supply the one-step bound.
- **The divergence decomposition (4.1)** — the opening of the lower-bound block, which depends on Layer 1 but not on Layers 2 and 3, so it can proceed in parallel with them once 1.2 lands.
- **Oblivious adversaries (5.1)** — independent of Layers 2 to 4 and built on 1.1, so it can start now; only its comparison with a bandit of Dirac laws waits on 1.2 and 1.3.
