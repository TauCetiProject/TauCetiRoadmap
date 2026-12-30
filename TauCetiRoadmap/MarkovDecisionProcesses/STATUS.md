<!--tauceti-status:v1 {"roadmap":"MarkovDecisionProcesses","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"6.2 boundedness of asynchronous iterates (so unconditional convergence), Q-learning (6.3) and TD(0) (6.4)","state":"partial"}],"readme_sha":"fb22ea640cee6873fceca8ba374ba576f7868352979a7af2eb4eadd521a8cd74","roadmap":"MarkovDecisionProcesses","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: MarkovDecisionProcesses

This file documents the status of the MarkovDecisionProcesses roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Discounted dynamic programming and its linear programs are complete: Layers 1 to 5 are done, from the trajectory law through value and policy iteration to strong duality. Stochastic approximation is partial. It has the scalar noise lemma and asynchronous convergence for iterates already known to be bounded. The boundedness theorem, Q-learning and TD(0) have not begun.

### Named results

- **Optimality of `V⋆` among all policies** — for `γ < 1`, the fixed point of the Bellman optimality operator is the largest expected discounted return of any history-dependent randomized policy, and a deterministic stationary policy greedy for it attains it ([`isGreatest_expectedReturn`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Evaluation.html#TauCeti.MDP.isGreatest_expectedReturn), [`exists_value_ofDet_eq_optimalValue`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Optimality.html#TauCeti.MDP.exists_value_ofDet_eq_optimalValue)).
- **Backward induction** — for every discount, `γ ≥ 1` included, `T^N g` is the largest `N`-step return over history-dependent policies, and a greedy deterministic Markov policy attains it ([`isGreatest_finiteReturn`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/FiniteHorizon.html#TauCeti.MDP.isGreatest_finiteReturn)).
- **The performance difference lemma** — for `γ < 1`, the difference of the values of two randomized stationary policies is `1/(1 − γ)` times the integral of one policy's advantage against the other's discounted occupancy measure ([`value_sub_value_eq_integral_occupancy`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Occupancy.html#TauCeti.MDP.value_sub_value_eq_integral_occupancy)).
- **Convergence and termination of policy iteration** — policy iteration approaches `V⋆` at least as fast as value iteration. On a finite state space, with the rule that keeps an action that is already a maximizer, it is optimal once `|A|^|S| ≤ k + 1` ([`value_eq_optimalValue_of_card_pow_le`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyIteration.html#TauCeti.MDP.IsPolicyIteration.value_eq_optimalValue_of_card_pow_le)).
- **Linear programming duality for MDPs** — on a finite state space with `γ < 1`, `V⋆` is the least `v` with `v ≥ T v` ([`isLeast_setOf_isPrimalFeasible`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/LinearProgram.html#TauCeti.MDP.isLeast_setOf_isPrimalFeasible)). For `μ ≥ 0`, the largest dual reward over feasible occupancies equals the primal value `Σ μ V⋆` ([`isGreatest_sum_reward_mul`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/StateActionOccupancy.html#TauCeti.MDP.isGreatest_sum_reward_mul)). For positive `μ`, an occupancy `x^π` is dual-optimal exactly when `π` is optimal.

### Notable definitions and infrastructure

- **The value of a stationary policy as its expected return** ([`expectedReturn_eq_value`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Evaluation.html#TauCeti.MDP.expectedReturn_eq_value)) — this joins the trajectory law, built by Ionescu-Tulcea, to the Bellman operators, and it turns stationary optimality into optimality over all policies.
- **The state-action occupancy** ([`stateActionOccupancy`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/StateActionOccupancy.html#TauCeti.MDP.stateActionOccupancy)) — the discounted occupancy measure spread over actions by `π`. It solves the flow equations, and the feasible occupancies are exactly these weights ([`exists_eq_stateActionOccupancy`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/StateActionOccupancy.html#TauCeti.MDP.IsFeasibleOccupancy.exists_eq_stateActionOccupancy)). This identification is what makes the dual program a program over policies.
- **Asynchronous stochastic approximation** ([`IsAsyncSA`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/Asynchronous.html#TauCeti.IsAsyncSA), [`weightedMaxNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/WeightedMaxNorm.html#TauCeti.weightedMaxNorm)) — this packages the hypotheses on steps, delays and martingale-difference noise for a coordinatewise iteration. Q-learning and TD(0) are meant to be instances of it.

### Roadmap coverage

Layers 1 to 5 are done. They hold the trajectory law, the Bellman operators and `expectedReturn = V^π`; backward induction; optimal policies, Q-functions, the occupancy measure and performance difference; value iteration and policy iteration; and both linear programs with strong duality, checked on the two-state example. Layer 6 is partial. Section 6.1, the noise lemma, is proved. For 6.2, the weighted max norm, the predicate `IsAsyncSA` and almost-sure convergence under a weighted max-norm contraction are proved, but only for iterates assumed almost surely bounded ([`ae_tendsto_asyncSA_of_ae_bddAbove`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/Asynchronous.html#TauCeti.ae_tendsto_asyncSA_of_ae_bddAbove)). A search of the tree finds no boundedness theorem, no Q-learning (6.3) and no TD(0) (6.4).

## The frontier

- **Boundedness of asynchronous iterates (6.2)** — prove that `sup_t ‖x t‖ < ∞` almost surely when `‖F x‖_ξ ≤ β ‖x‖_ξ + D` with `β < 1`. Combined with the existing conditional theorem, this gives the unconditional convergence `ae_tendsto_asyncSA`. The README's route compares `x` with averaged normalized noise between the times at which the running maximum grows by a fixed factor.
- **Q-learning (6.3)** — the iteration is 6.2 with `ι = S × A`, `F = qBellman` and `ξ = 1`. The `γ`-contraction of the Q-Bellman operator is already in place. What remains is the noise bookkeeping (conditional mean `0`, second moment at most `2C + 8γ² ‖q t‖²`), and the theorem waits on the boundedness result above.
- **Tabular TD(0) (6.4)** — the same reduction with `F = T^π`, also waiting on 6.2's boundedness theorem.
