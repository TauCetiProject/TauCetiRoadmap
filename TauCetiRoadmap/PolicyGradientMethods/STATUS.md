<!--tauceti-status:v1 {"roadmap":"PolicyGradientMethods","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the Fisher matrix, npgStep, compatibility and softmax_npgStep (4.1); npgIterate and the NPG rate (4.3)","state":"partial"}],"readme_sha":"ffd9a816f244ef5f901bd25387e3abf92c2c65fc7608ffe8b40755e7137289fd","roadmap":"PolicyGradientMethods","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: PolicyGradientMethods

This file documents the status of the PolicyGradientMethods roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 3 are done: the value theory of real weight tables, both policy gradient theorems, gradient domination and the softmax Łojasiewicz inequality. Layer 4 is partial. The multiplicative-weights step and its improvement lemma are proved, but the Fisher matrix, the natural gradient step and the convergence rate have not begun.

### Named results

- **The policy gradient theorem, softmax parametrization** — for `γ < 1`, every `μ` and every `θ`, the derivative of `θ ↦ V^{π_θ}(μ)` in direction `h` is `Σ_s Σ_a h s a · d^{π_θ}_μ(s) · π_θ(a | s) · A^{π_θ}(s, a) / (1 − γ)`. See [`fderiv_objective_softmaxPolicy`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Softmax.html#TauCeti.MDP.fderiv_objective_softmaxPolicy).
- **The non-uniform Łojasiewicz inequality** — `min_s π_θ(d s | s)` times the gap between a deterministic policy `d` and `π_θ` is controlled by the Euclidean norm of the softmax gradient. So a small gradient forces a small gap unless the softmax policy has nearly abandoned the actions of `d`. See [`inf'_mul_objective_sub_objective_le_sqrt_sum_softmaxGrad_sq`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Lojasiewicz.html#TauCeti.MDP.inf'_mul_objective_sub_objective_le_sqrt_sum_softmaxGrad_sq).
- **The policy gradient theorem, direct parametrization** — the derivative of `V^π(μ)` in direction `h` is `Σ_s Σ_a h s a · d^π_μ(s) · Q^π(s, a) / (1 − γ)` wherever `1 − γ P^π` is invertible, which includes every policy when `γ < 1`. See [`fderiv_objective`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Direct.html#TauCeti.MDP.fderiv_objective).
- **Gradient domination** — for policies `π`, `π'`, `ρ ≥ 0` and any real `C` with `d^{π'}_ρ ≤ C μ`, some policy `π̄` gives `V^{π'}(ρ) − V^π(ρ) ≤ C/(1 − γ) · ∂_{π̄ − π} V^π(μ)`. The objective is not concave, but it has no spurious stationary points. See [`exists_isChannel_objective_sub_objective_le_fderiv`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/GradientDomination.html#TauCeti.MDP.exists_isChannel_objective_sub_objective_le_fderiv).
- **The improvement lemma for multiplicative weights** — at a policy, for `γ < 1` and `η ≥ 0`, one step raises the value at every state `s` by at least `(1 − γ)/η · log Z s ≥ 0`. See [`div_mul_log_le_policyValue_mwStep_sub_policyValue`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/MultiplicativeWeights.html#TauCeti.MDP.div_mul_log_le_policyValue_mwStep_sub_policyValue).

### Notable definitions and infrastructure

- **Values of weight tables.** The [value](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Value.html#TauCeti.MDP.policyValue) `V^π = (1 − γ P^π)⁻¹ r^π` and the visitation vector are defined for any real table, so they can be differentiated. At policies they satisfy [the performance difference identity](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Value.html#TauCeti.MDP.objective_sub_objective), which every layer runs on. Its supporting facts come from a [discrete maximum principle](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Stochastic.html#Matrix.nonneg_of_eq_add_smul_mulVec).
- **The softmax gradient** [`softmaxGrad`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Softmax.html#TauCeti.MDP.softmaxGrad) is the vector of partial derivatives `∂V^{π_θ}(μ)/∂θ(s, a)`. It is the right-hand side that the Fisher matrix must reproduce in 4.1, and it [sums to zero over the actions at each state](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Softmax.html#TauCeti.MDP.sum_softmaxGrad).
- **The multiplicative-weights step** [`mwStep`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/MultiplicativeWeights.html#TauCeti.MDP.mwStep) multiplies `π(a | s)` by `exp(η A^π(s, a)/(1 − γ))` and renormalizes. Milestone 4.1 must identify it with the natural gradient step, and 4.3 telescopes over it.

### Roadmap coverage

Layers 1, 2 and 3 are done. Layer 1 has 1.1 and 1.2. Layer 2's 2.1 is proved for every real `C`. Layer 3 has the softmax policy, its gradient and its policy gradient theorem (3.1), including the README's checks that the zero table gives the uniform policy and that state-only shifts change nothing. It also has the Łojasiewicz inequality (3.2). Layer 4 is partial. Milestone 4.2 is proved, for `η ≥ 0`, and `mwStep` is defined. The tree holds no Fisher matrix, no natural gradient step, no compatibility or identification theorem (4.1), and no iterates or rate (4.3).

## The frontier

- **Compatibility of the Fisher matrix (4.1)** — the Fisher matrix and `fisher_mulVec_advantage`, showing that `A^{π_θ}/(1 − γ)` solves `F_μ(θ) w = ∇_θ V^{π_θ}(μ)`, remain. The softmax gradient they need is now in place. Positive semidefiniteness needs MathematicalStatisticsFoundations 4.3.
- **Natural policy gradient is multiplicative weights (4.1)** — `npgStep` and `softmax_npgStep` remain. They need compatibility and Tau Ceti's covariance pseudoinverse, which is in the tree, together with the kernel of each Fisher block.
- **The convergence rate (4.3)** — `npgIterate` and the bound `log |A|/(ηT) + 1/((1 − γ)² T)` remain. The improvement lemma is available, but the telescoping needs 4.1 and Kullback–Leibler bookkeeping along the iterates.
- **The bridge to MarkovDecisionProcesses** — this is half done. [`coe_value_eq_policyValue`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/StationaryKernel.html#TauCeti.MDP.coe_value_eq_policyValue) identifies the value of a randomized stationary policy with `policyValue`, and the transition matrices are matched. No identification of `visitation` with the occupancy measure appears in the index. No layer's proofs need it.
