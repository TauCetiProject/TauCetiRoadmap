<!--tauceti-status:v1 {"roadmap":"MultiArmedBandits","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"ucb_regret_le_sqrt (3.3), from IsUCB.integral_pullCount_le and the proved gap-free threshold lemma","state":"partial"},{"id":"Layer 4","remaining":"the Gaussian minimax bound exists_le_regret_gaussianBandit (4.2) and lai_robbins with its class form (4.3); ingredients are proved","state":"partial"},{"id":"Layer 5","remaining":"the Exp3 regret bounds exp3_advRegret_le and exp3_advRegret_le_sqrt (5.3)","state":"partial"}],"readme_sha":"fc28d68a9ca2611a56993ac0fd9d1d871d51c4c85811362c5b5ea1a9ea32a56b","roadmap":"MultiArmedBandits","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: MultiArmedBandits

This file documents the status of the MultiArmedBandits roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done, and so are both stochastic upper bounds of Layer 3, explore-then-commit and the upper confidence bound policy. Four named targets remain: the gap-free UCB bound, the Gaussian minimax lower bound, the Lai–Robbins bound and the regret of Exp3. For each of them the definitions and most of the ingredients are in place.

### Named results

- **The regret decomposition** — when every arm has a finite mean, the regret after `n` rounds is the sum over the arms of the gap times the expected pull count ([`regret_eq_sum_gap_mul_integral_pullCount`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Stochastic.html#TauCeti.Bandit.regret_eq_sum_gap_mul_integral_pullCount)). A Cauchy-arm example shows that the finite means are needed.
- **Sub-Gaussian concentration under adaptive sampling** — under any policy, a sum of reward noises with predictable weights is sub-Gaussian with proxy `c * V` when the squared weights used sum to at most `V` almost surely. This replaces independence throughout the analysis ([`hasSubgaussianMGF_weightedNoise`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/WeightedNoise.html#TauCeti.Bandit.hasSubgaussianMGF_weightedNoise)).
- **The regret of explore-then-commit** — on a `c`-sub-Gaussian bandit with `K` arms and `n ≥ m K`, a policy with `m` exploration plays, in any order, has regret at most `m Σ_a Δ_a + (n − m K) Σ_a Δ_a exp (−m Δ_a² / (4 c))` ([`etc_regret_le`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/ExploreThenCommit.html#TauCeti.Bandit.etc_regret_le)).
- **The regret of the upper confidence bound policy** — on a `c`-sub-Gaussian bandit, a UCB policy with confidence level `1 / n²` has regret at most `3 Σ_a Δ_a + Σ_{Δ_a > 0} 16 c log n / Δ_a`. This follows from the bound `3 + 16 c log n / Δ_a²` on each suboptimal arm's expected pull count ([`IsUCB.regret_le`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/UpperConfidenceBound.html#TauCeti.Bandit.IsUCB.regret_le)).
- **The divergence decomposition** — for one policy and two bandits, the relative entropy of the laws of the first `n` rounds is the sum over the arms of the expected pull count times the divergence of the arm laws. The two-bandit inequality `exp (−D) / 2 ≤ P_ν A + P_ν' Aᶜ` is derived from it ([`klDiv_map_restrict_banditLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Divergence.html#TauCeti.Bandit.klDiv_map_restrict_banditLaw)).

### Notable definitions and infrastructure

- **The law of the interaction** ([`envLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Policy.html#TauCeti.Bandit.envLaw)) — the Ionescu-Tulcea measure of a policy playing against per-round reward kernels. Stochastic bandits, adversarial tables and Exp3 are all stated under this one measure. When the policy ignores the history, the law is [a product measure](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/HistoryIndependent.html#TauCeti.Bandit.envLaw_eq_infinitePi_of_const).
- **Gaussian bandits** ([`gaussianBandit`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Gaussian.html#TauCeti.Bandit.gaussianBandit)) — arms `gaussianReal (μ a) v`, with means `μ`, `v`-sub-Gaussianity and the arm divergence `(μ a − μ' a)² / (2 v)`. Layers 3 and 4 can both be instantiated on them.
- **The Exp3 policy** ([`IsExp3`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Exp3.html#TauCeti.Bandit.IsExp3)) — softmax sampling from importance-weighted cumulative estimates. Each learning rate gives exactly one such policy, and its estimates are unbiased.

### Roadmap coverage

Layers 1 and 2 are done. In Layer 3, 3.1 and 3.2 are done, including the existence of both kinds of policy. 3.3 is partial. The threshold argument [`regret_le_two_mul_sqrt_add_of_integral_pullCount_le`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/GapFree.html#TauCeti.Bandit.regret_le_two_mul_sqrt_add_of_integral_pullCount_le) is proved, but a search finds no `ucb_regret_le_sqrt`. In Layer 4, 4.1 is done. 4.2 is partial. The Gaussian bandit is in place, along with the regret inequalities from many and from few plays of an arm and the choice of an arm with expected pull count at most `n / (K − 1)`, but there is no `exists_le_regret_gaussianBandit`. 4.3 is partial. Consistency, its asymptotic step and the regret consequence over a set of arms are proved, but `lai_robbins` is absent. In Layer 5, 5.1 and 5.2 are done. 5.3 is open, with no `exp3_advRegret_le`.

## The frontier

- **The gap-free UCB bound (3.3)** — `ucb_regret_le_sqrt` should be a short application. The pull-count bound of 3.2 is [`IsUCB.integral_pullCount_le`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/UpperConfidenceBound.html#TauCeti.Bandit.IsUCB.integral_pullCount_le). Feeding it into the threshold lemma with `A = 3` and `B = 16 c log n` gives `8 √(c n K log n) + 3 Σ_a Δ_a`.
- **The Gaussian minimax lower bound (4.2)** — state and prove `exists_le_regret_gaussianBandit`. The arm choice is [`exists_ne_mul_integral_pullCount_le`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Stochastic.html#MeasureTheory.Measure.exists_ne_mul_integral_pullCount_le), and the two regret inequalities are in Stochastic. The Gaussian divergence is [`klDiv_gaussianBandit`](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Gaussian.html#TauCeti.Bandit.klDiv_gaussianBandit). What remains is to combine them through the two-bandit inequality.
- **The Lai–Robbins bound (4.3)** — state `lai_robbins` and its class form. It joins the divergence decomposition, the two-bandit inequality, the few-plays regret inequality and [the asymptotic step](https://taucetiproject.org/docs/TauCeti/Probability/Bandit/Consistent.html#TauCeti.Bandit.IsConsistent.eventually_mul_log_le).
- **The Exp3 regret bound (5.3)** — prove `exp3_advRegret_le` and its tuned form `exp3_advRegret_le_sqrt`. Every item of 5.2 is in place. The potential argument has a full-information counterpart in [Hedge's second-order regret bound](https://taucetiproject.org/docs/TauCeti/GameTheory/Hedge.html#TauCeti.regret_hedge_le_of_le).
