<!--tauceti-status:v1 {"roadmap":"MarkovDecisionProcesses","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d","ts":"2026-12-17T08:57:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"5.2: the state-action occupancy x^π and its feasibility, recovering a policy from a feasible occupancy, and equality of the primal and dual values","state":"partial"},{"id":"Layer 6","remaining":"asynchronous stochastic approximation (6.2), Q-learning (6.3) and TD(0) (6.4)","state":"partial"}],"readme_sha":"fb22ea640cee6873fceca8ba374ba576f7868352979a7af2eb4eadd521a8cd74","roadmap":"MarkovDecisionProcesses","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d"}-->
# Status: MarkovDecisionProcesses

This file documents the status of the MarkovDecisionProcesses roadmap up until `8e0c5c9` (2026-12-17T08:57:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Discounted dynamic programming is complete through Layer 4. That covers the foundations, backward induction, optimality against every history-dependent policy, the occupancy measure with the performance difference lemma, and both value iteration and policy iteration. The linear programs are half done: the primal is finished, and the dual has only weak duality. Stochastic approximation has only its scalar noise lemma.

### Named results

- **Optimality of `V⋆` among all policies** — for `γ < 1`, the fixed point of the Bellman optimality operator is the largest expected discounted return of any history-dependent randomized policy, and a deterministic stationary policy greedy for it attains it ([`isGreatest_expectedReturn`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Evaluation.html#TauCeti.MDP.isGreatest_expectedReturn), [`exists_value_ofDet_eq_optimalValue`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Optimality.html#TauCeti.MDP.exists_value_ofDet_eq_optimalValue)).
- **Backward induction** — for every discount, `γ ≥ 1` included, `T^N g` is the largest `N`-step return over history-dependent policies, attained by a greedy deterministic Markov policy ([`isGreatest_finiteReturn`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/FiniteHorizon.html#TauCeti.MDP.isGreatest_finiteReturn)).
- **The performance difference lemma** — for `γ < 1`, the difference of the values of two randomized stationary policies is `1/(1 − γ)` times the integral of one policy's advantage against the other's discounted occupancy measure ([`value_sub_value_eq_integral_occupancy`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Occupancy.html#TauCeti.MDP.value_sub_value_eq_integral_occupancy)).
- **Convergence and termination of policy iteration** — policy iteration approaches `V⋆` at least as fast as value iteration. On a finite state space, with the rule that keeps an action that is already a maximizer, it is optimal once `|A|^|S| ≤ k + 1` ([`value_eq_optimalValue_of_card_pow_le`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyIteration.html#TauCeti.MDP.IsPolicyIteration.value_eq_optimalValue_of_card_pow_le)). Value iteration has its rates, the greedy bound `2γ/(1 − γ) ‖v − V⋆‖`, and eventual optimality of its greedy policies.
- **The primal linear program** — on a finite state space with `γ < 1`, `V⋆` is the least `v` with `v ≥ T v`, and for positive weights `μ` it is the unique minimizer of `Σ_s μ s v s` over that set ([`isLeast_setOf_isPrimalFeasible`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/LinearProgram.html#TauCeti.MDP.isLeast_setOf_isPrimalFeasible), [`isMinOn_sum_mul_iff_eq_optimalValue`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/LinearProgram.html#TauCeti.MDP.isMinOn_sum_mul_iff_eq_optimalValue)).

### Notable definitions and infrastructure

- **The value of a stationary policy as its expected return** ([`expectedReturn_eq_value`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Evaluation.html#TauCeti.MDP.expectedReturn_eq_value)) — this joins the trajectory law, built by Ionescu-Tulcea, to the Bellman operators, and it turned stationary optimality into optimality over all policies.
- **The discounted occupancy measure** ([`occupancy`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Occupancy.html#TauCeti.MDP.occupancy)) — a probability measure `(1 − γ) Σ_n γ^n (κ^π)^n s`, described both through the trajectory law and, on a finite state space, as the row vector `(1 − γ) e_s (1 − γ P^π)⁻¹`. It is the object the dual linear program is built on.
- **Blackwell's sufficient conditions** ([`lp.lipschitzWith_of_mono_of_le_add_const`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Lp/Infty.html#lp.lipschitzWith_of_mono_of_le_add_const)) — a monotone operator on bounded functions that shifts constants by at most `γ c` is `γ`-Lipschitz. This gives the contraction of every Bellman-type operator here.

### Roadmap coverage

Layers 1 to 4 are done. They contain the trajectory law, the Bellman operators and `expectedReturn = V^π`; backward induction; optimal policies, Q-functions, policy improvement, the occupancy measure and performance difference; and value iteration and policy iteration. Layer 5 is partial. Section 5.1 is complete. Of 5.2, the feasible occupancies, their total mass and weak duality against `V⋆` are proved. The state-action occupancy `x^π`, its feasibility, the recovery of a policy from a feasible occupancy, the reward identity and equality of the two programs' values are not. Layer 6 has 6.1, the noise lemma. A search of the tree finds nothing for 6.2 to 6.4: no weighted max-norm, no asynchronous iteration, no Q-learning and no TD(0).

## The frontier

- **The state-action occupancy (5.2)** — define `x^π` from the occupancy measure, show that it is a feasible occupancy for `μ ≥ 0`, and prove `Σ reward · x^π = Σ μ V^π`. Both the occupancy measure and the flow equations it must satisfy are now in place.
- **Strong duality and the converse (5.2)** — show that every feasible occupancy is `x^π` for the normalized policy `x (s, a) / Σ_b x (s, b)`, and that weak duality is attained at an optimal policy, so the two programs have the same value.
- **Asynchronous stochastic approximation (6.2)** — define the weighted max-norm and the asynchronous iteration with delays, and prove boundedness and almost-sure convergence under a weighted max-norm contraction, using the noise lemma.
- **Q-learning and TD(0) (6.3, 6.4)** — these follow by applying 6.2 to the contractions of 3.2 and 1.2, so they wait on 6.2.
