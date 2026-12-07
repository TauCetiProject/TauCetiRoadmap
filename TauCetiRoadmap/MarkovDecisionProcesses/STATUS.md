<!--tauceti-status:v1 {"roadmap":"MarkovDecisionProcesses","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: expectedReturn equals the value of a stationary policy, and the state process of a stationary policy is a Markov chain","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"expectedReturn bounded by the optimal value for history-dependent policies (3.1), and all of 3.3","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"asynchronous stochastic approximation (6.2), Q-learning (6.3) and TD(0) (6.4)","state":"partial"}],"readme_sha":"f5abdbcd16bc3b2b00cf79ab634593a712c45fa92a156d21e34c7fd70b5397ba","roadmap":"MarkovDecisionProcesses","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: MarkovDecisionProcesses

This file documents the status of the MarkovDecisionProcesses roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite-horizon layer is done. The Bellman operators, the optimality equation, optimal stationary policies and Q-functions are in place. What is missing is the link between expected returns and the values of stationary policies, and with it optimality against history-dependent policies. Policy improvement, the algorithms, the linear programs and everything in stochastic approximation after the scalar noise lemma have not begun.

### Named results

- **The Bellman optimality equation** — for `γ < 1` the optimal value is the unique fixed point of the optimality operator `T`, and the iterates of `T` from any bounded function converge to it ([`bellman_optimalValue`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Bellman.html#TauCeti.MDP.bellman_optimalValue)).
- **Existence of optimal deterministic stationary policies** — for `γ < 1` a policy greedy for the optimal value attains it, so an optimal deterministic stationary policy exists, and a policy is optimal exactly when it is greedy for its own value or for `V⋆` ([`exists_value_ofDet_eq_optimalValue`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Optimality.html#TauCeti.MDP.exists_value_ofDet_eq_optimalValue)). Optimality here is among randomized stationary policies ([`value_le_optimalValue`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Optimality.html#TauCeti.MDP.value_le_optimalValue)).
- **Backward induction** — for every discount, `γ ≥ 1` included, and every bounded terminal value `g`, `T^N g` is the largest `N`-step return over history-dependent randomized policies, attained by a greedy deterministic Markov policy ([`isGreatest_finiteReturn`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/FiniteHorizon.html#TauCeti.MDP.isGreatest_finiteReturn)).
- **The Bellman equation for Q-functions** — for `γ < 1` the optimal Q-function is the fixed point of a `γ`-contraction, its maximum over actions is `V⋆`, and a deterministic policy is optimal exactly when it maximizes `Q⋆` at every state ([`value_ofDet_eq_optimalValue_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/QFunction.html#TauCeti.MDP.value_ofDet_eq_optimalValue_iff)).
- **The noise lemma** — the averaged noise `W (t+1) = (1 − α t) W t + α t w t` of a square-integrable martingale difference with almost surely bounded conditional variance tends to zero almost surely, under random steps with infinite sum and finite sum of squares ([`ae_tendsto_zero_noise`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/Noise.html#TauCeti.ae_tendsto_zero_noise)).

### Notable definitions and infrastructure

- **The trajectory law of a history-dependent policy** ([`trajLaw`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/Trajectory.html#TauCeti.HistoryPolicy.trajLaw)), built by Ionescu-Tulcea, with the conditional laws of the next state and the next action. Together with the expected return and its tail bound, it is what the history-dependent optimality theorem will be stated against.
- **Blackwell's sufficient conditions** ([`lp.lipschitzWith_of_mono_of_le_add_const`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Lp/Infty.html#lp.lipschitzWith_of_mono_of_le_add_const)): a monotone operator on bounded functions that shifts constants by at most `γ c` is `γ`-Lipschitz. It is a general criterion for the contraction of Bellman-type operators.
- **The value as a resolvent** ([`coe_value_eq_policyValue`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/StationaryKernel.html#TauCeti.MDP.coe_value_eq_policyValue)): on a finite state space, `V^π = (1 − γ P^π)⁻¹ r^π`, with the Neumann series. This is the matrix form that occupancy measures and the linear programs need.

### Roadmap coverage

Layer 2 (backward induction) is done. Layer 1 is done except for 1.3, the identity `expectedReturn = V^π` for stationary policies, and the statement that the state process of a stationary policy is the Markov chain of its state kernel; a general lemma about state-action chains driven by a stationary control is in place toward the latter. Layer 3 is partial: 3.2 (Q-functions) is done, and 3.1 is done except the dominance of `V⋆` over the expected return of every history-dependent policy, which waits on 1.3. Section 3.3 (policy improvement, occupancy measures and the performance difference lemma) is untouched. Layer 6 is partial: 6.1 is done, 6.2 to 6.4 are untouched. Layers 4 and 5 are untouched.

## The frontier

- **Values of stationary policies (1.3)** — prove `expectedReturn M γ (ofStationary π) s = V^π s` and the Markov-chain description of the state process, using the Markov property of `markovChainLaw`. This is the bottleneck: it unlocks the rest of 3.1.
- **Optimality against all policies (3.1)** — combine the tail bound, backward induction and 1.3 to get `expectedReturn ≤ V⋆` for every history-dependent randomized policy, and `V⋆` as the supremum of expected returns.
- **Policy improvement and performance difference (3.3)** — define the discounted occupancy measure and prove the improvement and performance-difference theorems; the resolvent formula already supplies the matrix side.
- **Value iteration (4.1)** — the contraction rates follow from Mathlib's contraction API. What remains is the greedy suboptimality bound `2γ/(1 − γ)` and eventual optimality on a finite state space.
- **Asynchronous stochastic approximation (6.2)** — boundedness and convergence under a weighted max-norm contraction, from the noise lemma. Q-learning and TD(0) follow from it.
