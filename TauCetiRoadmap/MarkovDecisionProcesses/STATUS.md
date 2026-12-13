<!--tauceti-status:v1 {"roadmap":"MarkovDecisionProcesses","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.3: the discounted occupancy measure, its trajectory and matrix descriptions, and the performance difference lemma","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"asynchronous stochastic approximation (6.2), Q-learning (6.3) and TD(0) (6.4)","state":"partial"}],"readme_sha":"fb22ea640cee6873fceca8ba374ba576f7868352979a7af2eb4eadd521a8cd74","roadmap":"MarkovDecisionProcesses","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: MarkovDecisionProcesses

This file documents the status of the MarkovDecisionProcesses roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of discounted dynamic programming is complete. The foundations, backward induction, optimality against every history-dependent policy, and both value iteration and policy iteration are proved. Two pieces are partial: the occupancy measure and the performance difference lemma are missing from Layer 3, and stochastic approximation has only its scalar noise lemma. The linear programs have not begun.

### Named results

- **Optimality of `V⋆` among all policies** — for `γ < 1`, the fixed point of the Bellman optimality operator is the largest expected discounted return achievable by any history-dependent randomized policy, and some deterministic stationary policy greedy for it achieves it ([`isGreatest_expectedReturn`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Evaluation.html#TauCeti.MDP.isGreatest_expectedReturn), [`exists_value_ofDet_eq_optimalValue`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Optimality.html#TauCeti.MDP.exists_value_ofDet_eq_optimalValue)).
- **The Bellman optimality equation** — for `γ < 1` the optimal value is the unique fixed point of `T`, and the iterates of `T` from any bounded function converge to it ([`bellman_optimalValue`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Bellman.html#TauCeti.MDP.bellman_optimalValue)).
- **Backward induction** — for every discount, `γ ≥ 1` included, `T^N g` is the largest `N`-step return over history-dependent policies, attained by a greedy deterministic Markov policy ([`isGreatest_finiteReturn`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/FiniteHorizon.html#TauCeti.MDP.isGreatest_finiteReturn)).
- **The greedy suboptimality bound and eventual optimality of value iteration** — a policy greedy for `v` is within `2γ/(1 − γ) ‖v − V⋆‖` of optimal, so on a finite state space the greedy policies of value iteration are eventually optimal ([`norm_value_ofDet_sub_optimalValue_le_of_isGreedy`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/ValueIteration.html#TauCeti.MDP.norm_value_ofDet_sub_optimalValue_le_of_isGreedy), [`eventually_isGreedy_iterate_bellman_imp_value_ofDet_eq_optimalValue`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/ValueIteration.html#TauCeti.MDP.eventually_isGreedy_iterate_bellman_imp_value_ofDet_eq_optimalValue)).
- **Convergence and termination of policy iteration** — policy iteration converges at least as fast as value iteration, `‖V^(π_k) − V⋆‖ ≤ γ^k ‖V^(π₀) − V⋆‖`. On a finite state space, with the tie-breaking rule that keeps an action that is already a maximizer, it is optimal once `|A|^|S| ≤ k + 1` ([`norm_value_sub_optimalValue_le`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyIteration.html#TauCeti.MDP.IsPolicyIteration.norm_value_sub_optimalValue_le), [`value_eq_optimalValue_of_card_pow_le`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyIteration.html#TauCeti.MDP.IsPolicyIteration.value_eq_optimalValue_of_card_pow_le)).

### Notable definitions and infrastructure

- **The value of a stationary policy as its expected return** ([`expectedReturn_eq_value`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Evaluation.html#TauCeti.MDP.expectedReturn_eq_value)) — this connects the trajectory law, built by Ionescu-Tulcea, to the Bellman operators, and it is what turned stationary optimality into optimality over all policies.
- **Blackwell's sufficient conditions** ([`lp.lipschitzWith_of_mono_of_le_add_const`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Lp/Infty.html#lp.lipschitzWith_of_mono_of_le_add_const)) — a monotone operator on bounded functions that shifts constants by at most `γ c` is `γ`-Lipschitz. This gives the contraction of every Bellman-type operator here.
- **The value as a resolvent** ([`coe_value_eq_policyValue`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/StationaryKernel.html#TauCeti.MDP.coe_value_eq_policyValue)) — on a finite state space `V^π = (1 − γ P^π)⁻¹ r^π`. This is the matrix form that the occupancy measure and the linear programs need.

### Roadmap coverage

Layers 1, 2 and 4 are done: the trajectory law, the Bellman operators and the identity `expectedReturn = V^π`; backward induction; value iteration with its rates, greedy bound and eventual optimality; and policy iteration with its rate and termination. Layer 3 is done apart from the second half of 3.3. Sections 3.1 (optimal policies) and 3.2 (Q-functions) are complete, as is policy improvement in its weak and strict forms, but the discounted occupancy measure, its matrix form and the performance difference lemma have not been started. Layer 6 has 6.1, the noise lemma, and nothing of 6.2 to 6.4. Layer 5 is untouched.

## The frontier

- **Occupancy measures and performance difference (3.3)** — define the discounted occupancy measure, show that it is a probability measure described by the trajectory law, prove its matrix form `(1 − γ) e_s (1 − γ P^π)⁻¹` from the resolvent formula, and prove the performance difference lemma.
- **The primal linear program (5.1)** — on a finite state space, show that `V⋆` is the unique minimizer of `Σ_s μ s v s` subject to `v ≥ T v`. This needs only Layers 1 and 3, which are in place.
- **The dual program (5.2)** — characterize the occupancy measures of policies as the feasible points of the dual. This waits on the occupancy measure of 3.3.
- **Asynchronous stochastic approximation (6.2)** — prove boundedness and convergence under a weighted max-norm contraction, building on the noise lemma.
- **Q-learning and TD(0) (6.3, 6.4)** — once 6.2 is in place, these follow by applying it to the contractions of 3.2 and 1.2.
