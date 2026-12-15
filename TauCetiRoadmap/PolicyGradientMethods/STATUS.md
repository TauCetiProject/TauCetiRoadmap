<!--tauceti-status:v1 {"roadmap":"PolicyGradientMethods","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the tabular softmax, its policy gradient fderiv_objective_softmax (3.1), and the non-uniform Łojasiewicz inequality (3.2)","state":"untouched"},{"id":"Layer 4","remaining":"Fisher matrix, npgStep, compatibility and softmax_npgStep (4.1); npgIterate and the NPG rate (4.3)","state":"partial"}],"readme_sha":"ffd9a816f244ef5f901bd25387e3abf92c2c65fc7608ffe8b40755e7137289fd","roadmap":"PolicyGradientMethods","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: PolicyGradientMethods

This file documents the status of the PolicyGradientMethods roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the value theory of real weight tables, the direct policy gradient theorem and gradient domination. Layer 4 is partial: the multiplicative-weights step and its improvement lemma are proved, but the Fisher matrix, the natural gradient step and the rate are not. The softmax parametrization of Layer 3 has not begun.

### Named results

- **The policy gradient theorem, direct parametrization** — the derivative of `V^π(μ)` in direction `h` is `Σ_s Σ_a h s a · d^π_μ(s) · Q^π(s, a) / (1 − γ)`, wherever `1 − γ P^π` is invertible, which includes every policy when `γ < 1`. See [`fderiv_objective`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Direct.html#TauCeti.MDP.fderiv_objective).
- **Gradient domination** — for policies `π`, `π'`, `ρ ≥ 0` and any real `C` with `d^{π'}_ρ ≤ C μ`, some policy `π̄` gives `V^{π'}(ρ) − V^π(ρ) ≤ C/(1 − γ) · ∂_{π̄ − π} V^π(μ)`. For `μ ≥ 0` the greedy `π̄` attains the largest directional derivative, so a non-concave objective has no spurious stationary points. See [`exists_isPolicy_objective_sub_objective_le_fderiv`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/GradientDomination.html#TauCeti.MDP.exists_isPolicy_objective_sub_objective_le_fderiv).
- **The improvement lemma for multiplicative weights** — at a policy, for `γ < 1` and `η ≥ 0`, one step raises the value at every state `s` by at least `(1 − γ)/η · log Z s`, which is nonnegative. See [`div_mul_log_le_policyValue_mwStep_sub_policyValue`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/MultiplicativeWeights.html#TauCeti.MDP.div_mul_log_le_policyValue_mwStep_sub_policyValue).
- **The performance difference identity** — `V^{π'}(ρ) − V^π(ρ) = (1 − γ)⁻¹ Σ_s d^{π'}_ρ(s) Σ_a π'(a | s) A^π(s, a)`, with only `π'` required to be a policy. Every layer runs on it. See [`objective_sub_objective`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Value.html#TauCeti.MDP.objective_sub_objective).
- **The discrete maximum principle** — for a row-stochastic `P` and `0 ≤ c < 1`, a solution of `x = b + c P x` with `b ≥ 0` is nonnegative. This gives the visitation vector's nonnegativity, its total mass, and the lower bound `d^π_μ ≥ (1 − γ) μ`. See [`Matrix.nonneg_of_eq_add_smul_mulVec`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Stochastic.html#Matrix.nonneg_of_eq_add_smul_mulVec).

### Notable definitions and infrastructure

- **Values of weight tables.** The [value](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Value.html#TauCeti.MDP.policyValue) `V^π = (1 − γ P^π)⁻¹ r^π` is defined for any real table, so it is a function on a normed space and can be differentiated. The [discounted visitation vector](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Value.html#TauCeti.MDP.visitation) is defined the same way.
- **The multiplicative-weights step** [`mwStep`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/MultiplicativeWeights.html#TauCeti.MDP.mwStep) multiplies `π(a | s)` by `exp(η A^π(s, a)/(1 − γ))` and renormalizes. It is the target that 4.1 must identify with the natural gradient step, and the object the rate of 4.3 telescopes over.
- **A generic softmax with its Jacobian** sits outside the roadmap. [`TauCeti.softmax`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/Basic.html#TauCeti.softmax) has derivative `diag p − p pᵀ`, and the Jacobian's kernel at a softmax point is [the line of constant vectors](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Softmax/Basic.html#TauCeti.ker_toLin'_softmaxJacobian_softmax). This is the per-state chain-rule factor of 3.1 and the kernel fact of 4.1, though the tabular `softmax θ` itself has not been defined.

### Roadmap coverage

Layers 1 and 2 are done. Layer 1 has its milestones 1.1 and 1.2. Layer 2's 2.1 is proved for every real `C` and arbitrary `μ`, with a variant towards any greedy table. Layer 3 is untouched: the tree holds no tabular softmax, no `softmaxGrad` and no softmax Łojasiewicz inequality. Layer 4 is partial. Milestone 4.2 is proved, stated for `η ≥ 0`. In 4.1, `mwStep` is defined, but the Fisher matrix, `npgStep`, compatibility and the multiplicative-weights identification are missing. The iterates and the rate of 4.3 are also missing. The identification of these objects with those of MarkovDecisionProcesses at policies does not appear in the index.

## The frontier

- **The softmax policy gradient (3.1)** — the tabular `softmax θ`, `softmaxGrad` and `fderiv_objective_softmax` remain. The direct gradient and the generic softmax Jacobian make this a chain-rule computation.
- **The non-uniform Łojasiewicz inequality (3.2)** — `lojasiewicz_softmax` remains, and needs 3.1. Its other inputs, the performance difference identity and Cauchy–Schwarz, are available.
- **Natural policy gradient is multiplicative weights (4.1)** — the Fisher matrix, `npgStep`, compatibility (`fisher_mulVec_advantage`) and `softmax_npgStep` remain. They need 3.1, MathematicalStatisticsFoundations 4.3 for positive semidefiniteness, and Tau Ceti's covariance pseudoinverse, which is in the tree.
- **The convergence rate (4.3)** — `npgIterate` and the bound `log |A|/(ηT) + 1/((1 − γ)² T)` remain. The improvement lemma is in place, but the telescoping also needs 4.1 and the Kullback–Leibler bookkeeping along the iterates.
- **The bridge to MarkovDecisionProcesses** — showing that at a policy `fun s a ↦ (p s a).toReal` these values and visitation vectors are that roadmap's objects. No layer's proofs need it. Only the overview's remark about the optimal value does.
