<!--tauceti-status:v1 {"roadmap":"MultiArmedBandits","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 (reward kernel, banditLaw, gaps, pull counts, empirical means) and 1.3 (regret and its decomposition); 1.1 is done","state":"partial"},{"id":"Layer 2","remaining":"2.2 (prefixSum, the union bound for empirical means) and restating 2.1 under banditLaw once 1.2 lands","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"fc28d68a9ca2611a56993ac0fd9d1d871d51c4c85811362c5b5ea1a9ea32a56b","roadmap":"MultiArmedBandits","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: MultiArmedBandits

This file documents the status of the MultiArmedBandits roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The law of a policy's interaction with an environment (1.1) is complete. The sub-Gaussian bound for predictably weighted reward noises, the core of Layer 2, is proved, but for a general reward kernel rather than for the law of a bandit. Stochastic bandits, pull counts and regret (1.2, 1.3) do not exist yet, and nothing has landed for the first rewards of an arm (2.2) or for Layers 3 to 5.

### Named results

- **Sub-Gaussian concentration under adaptive sampling** — if the centred rewards of the arms in `s` are sub-Gaussian with proxy `c`, then under any policy a sum of reward noises with predictable weights vanishing off `s` is sub-Gaussian with proxy `c * V`, provided the squared weights used sum to at most `V` almost surely. This replaces independence in the analysis of adaptive sampling ([`hasSubgaussianMGF_weightedNoise`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/WeightedNoise.html#TauCeti.Bandit.hasSubgaussianMGF_weightedNoise)).
- **The exponential supermartingale bound** — the exponential of the weighted noise, compensated by the realised sum of squared weights, has expectation at most one, with no deterministic bound on the weights ([`lintegral_exp_weightedNoise_sub_le_one`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/WeightedNoise.html#TauCeti.Bandit.lintegral_exp_weightedNoise_sub_le_one)).
- **Uniqueness and congruence of the law of the interaction** — any measure with the right first round and one-step transitions is the law of the interaction, and policies whose kernels agree at almost every reachable history give the same law ([`eq_envLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.eq_envLaw), [`envLaw_congr`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.envLaw_congr)).
- **The conditional laws of arm and reward** — given the history, the next arm has law `π.next n`, and given also that arm, the reward has the environment's law there ([`condDistrib_arm_succ`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.condDistrib_arm_succ), [`condDistrib_reward_succ`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.condDistrib_reward_succ)).
- **Uniqueness of the trajectory measure** — in general Ionescu-Tulcea form, from a σ-finite initial law and the prefix-plus-next-coordinate laws ([`eq_trajMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/IonescuTulcea/Traj.html#ProbabilityTheory.Kernel.eq_trajMeasure)).

### Notable definitions and infrastructure

- **The law of the interaction** ([`envLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.envLaw)) — the trajectory measure of a [policy](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.Policy) played against an environment. It is the measure under which every later result is to be stated.
- **One-step product bounds** ([`lintegral_prod_range_envLaw_le_one`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.lintegral_prod_range_envLaw_le_one)) — a product of factors read from past rounds has expectation at most one if each factor averages to at most one under the selected arm's reward law. This is the reusable engine of the supermartingale argument.
- **Playing in a set of arms** ([`Policy.PlaysIn`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.Policy.PlaysIn)) — with [`ae_forall_mem_of_playsIn`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.ae_forall_mem_of_playsIn), this is how explore-then-commit and the upper confidence bound policy are to be specified.

### Roadmap coverage

Layer 1 is partial. 1.1 is done. A search of the current declarations finds no reward kernel, `banditLaw`, gap, pull count or empirical mean (1.2), and no bandit regret or regret decomposition (1.3). Layer 2 is partial. 2.1 is proved in a form more general than the roadmap's: it is stated over the law of the interaction with a reward kernel and a mean vector, and needs the bound on the squared weights only almost surely. Its restatement under `banditLaw` waits on 1.2. 2.2 (`prefixSum` and the union bound for empirical means) has not started. Layers 3 (explore-then-commit, the upper confidence bound policy), 4 (divergence decomposition, the Gaussian minimax bound, Lai–Robbins) and 5 (Exp3) are untouched. The halving-schedule and median-elimination modules in the same directory belong to best-arm identification, which this roadmap leaves out of scope.

## The frontier

- **Stochastic bandits and their statistics (1.2)** — define `rewardKernel`, `banditLaw`, `mean`, `gap`, `pullCount` and `empMean`, and prove the counting identities and `E_ν ([A_t = a] X_t) = mean ν a * P_ν (A_t = a)`. This now blocks everything else, including the bandit form of 2.1.
- **The regret decomposition (1.3)** — `regret ν π n = Σ_a gap ν a * E_ν (pullCount a n ω)` for finite means, with its corollaries; it needs only 1.2.
- **The first rewards of an arm (2.2)** — `prefixSum` and the bound `n * exp (−L)` on an empirical mean leaving its confidence interval. The concentration input is already in place in [`hasSubgaussianMGF_weightedNoise`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/WeightedNoise.html#TauCeti.Bandit.hasSubgaussianMGF_weightedNoise), so only the pull counts of 1.2 are missing.
- **The divergence decomposition (4.1)** — the opening of the lower-bound block, independent of Layers 2 and 3, which can proceed once 1.2 lands.
- **Oblivious adversaries (5.1)** — built on 1.1 alone except for its comparison with a bandit of Dirac laws, so it can start now.
