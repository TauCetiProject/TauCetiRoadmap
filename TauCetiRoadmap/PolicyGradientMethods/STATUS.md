<!--tauceti-status:v1 {"roadmap":"PolicyGradientMethods","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"gradientDomination: the gap bounded by C/(1−γ) times a directional derivative towards some policy","state":"untouched"},{"id":"Layer 3","remaining":"the softmax parametrization, its policy gradient (3.1), and the non-uniform Łojasiewicz inequality (3.2)","state":"untouched"},{"id":"Layer 4","remaining":"Fisher matrix, NPG step as multiplicative weights, the improvement lemma, and the NPG convergence rate","state":"untouched"}],"readme_sha":"ffd9a816f244ef5f901bd25387e3abf92c2c65fc7608ffe8b40755e7137289fd","roadmap":"PolicyGradientMethods","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: PolicyGradientMethods

This file documents the status of the PolicyGradientMethods roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the value theory of real weight tables and the direct policy gradient theorem. Nothing has landed yet for gradient domination (Layer 2), the softmax parametrization and its Łojasiewicz inequality (Layer 3), or natural policy gradient (Layer 4).

### Named results

- **The policy gradient theorem, direct parametrization** — the derivative of `V^π(μ)` with respect to the weight table in direction `h` is `Σ_s Σ_a h s a · d^π_μ(s) · Q^π(s, a) / (1 − γ)`, wherever `1 − γ P^π` is invertible, which includes every policy when `γ < 1`. See [`fderiv_objective`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Direct.html#TauCeti.MDP.fderiv_objective).
- **The performance difference identity** — for a policy `π'`, any weight table `π` and any `ρ`, `V^{π'}(ρ) − V^π(ρ)` equals `(1 − γ)⁻¹ Σ_s d^{π'}_ρ(s) Σ_a π'(a | s) A^π(s, a)`. Every later layer runs on this identity. See [`objective_sub_objective`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Value.html#TauCeti.MDP.objective_sub_objective).
- **The evaluation equation** — at a policy, `V^π = r^π + γ P^π V^π`, so the advantage has `π`-mean zero at every state. See [`policyValue_eq_meanReward_add`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Value.html#TauCeti.MDP.policyValue_eq_meanReward_add).
- **The discrete maximum principle** — for a row-stochastic `P` and `0 ≤ c < 1`, a solution of `x = b + c P x` with `b ≥ 0` is nonnegative. From this, the visitation vector is nonnegative, has the mass of `μ`, and dominates `(1 − γ) μ`. See [`Matrix.nonneg_of_eq_add_smul_mulVec`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Stochastic.html#Matrix.nonneg_of_eq_add_smul_mulVec).

### Notable definitions and infrastructure

- **Values of weight tables.** The [value](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Value.html#TauCeti.MDP.policyValue) `V^π = (1 − γ P^π)⁻¹ r^π` is defined through `Ring.inverse` for any real table `π`, not only policies. This makes the value a function on a normed space, so it can be differentiated.
- **The discounted visitation vector** [`visitation`](https://taucetiproject.org/docs/TauCeti/Probability/MDP/PolicyGradient/Value.html#TauCeti.MDP.visitation), `d^π_μ = (1 − γ) μ (1 − γ P^π)⁻¹`. Its lower bound `d^π_μ ≥ (1 − γ) μ` is the comparison that gradient domination needs.

### Roadmap coverage

Layer 1 is done. Both milestones, 1.1 and 1.2, are proved, and the performance difference identity is proved with only `π'` assumed to be a policy. The facts at policies are proved directly from the row-stochastic resolvent. The declaration list does not show the README's identification of these objects with those of MarkovDecisionProcesses (its `value_eq_inverse` and occupancy measure), so it is unclear whether that bridge exists. Layers 2, 3 and 4 are untouched.

## The frontier

- **Gradient domination (2.1)** — `gradientDomination` for every real `C` is not yet proved. Every ingredient the README's route needs is now in place: the performance difference identity, the mean-zero advantage, the bound `d^π_μ ≥ (1 − γ) μ` and the direct gradient.
- **The softmax policy gradient (3.1)** — the `softmax` parametrization, `softmaxGrad` and `fderiv_objective_softmax` remain. They follow from 1.2 by the chain rule.
- **The non-uniform Łojasiewicz inequality (3.2)** — `lojasiewicz_softmax` remains. It depends on 3.1.
- **Natural policy gradient (4.1–4.3)** — still to come: the Fisher matrix, the step and its multiplicative-weights form, the improvement lemma, and the `log |A| / (ηT) + 1/((1 − γ)² T)` rate. These need 3.1, MathematicalStatisticsFoundations 4.3 for positive semidefiniteness, and Tau Ceti's covariance pseudoinverse.
- **The bridge to MarkovDecisionProcesses** — showing that at a policy `fun s a ↦ (p s a).toReal`, these values, Q-functions and visitation vectors agree with that roadmap's objects. No later layer needs it, but the remark about the optimal value does.
