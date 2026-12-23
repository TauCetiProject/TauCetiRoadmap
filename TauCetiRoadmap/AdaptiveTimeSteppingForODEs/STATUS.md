<!--tauceti-status:v1 {"roadmap":"AdaptiveTimeSteppingForODEs","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"order checks for both pairs, asymptotic exactness, the zero-indicator counterexample, the Heun–Euler bound of 1.3","state":"partial"},{"id":"Layer 2","remaining":"the Euler and Heun reconstructions and residual certificates of 2.2","state":"partial"},{"id":"Layer 3","remaining":"acceptance from a certified residual envelope ε ≤ τ","state":"partial"},{"id":"Layer 4","remaining":"the componentwise small-step bound and C_w = C_Δ/a_min from absolute tolerances","state":"partial"},{"id":"Layer 5","remaining":"residualTolerance, global_reconstruction_tolerance and nodal_error_tendsto_zero under a step cap","state":"untouched"}],"readme_sha":"98984d91a027653498a1f989ea2c22913bc80301980b4c0fd454ec788b2b08b3","roadmap":"AdaptiveTimeSteppingForODEs","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: AdaptiveTimeSteppingForODEs

This file documents the status of the AdaptiveTimeSteppingForODEs roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The controller side is nearly complete. Geometric rejection, the adaptive run and finite completion are all in place, both for a general proposal rule and for the clipped I-controller. Layer 2 has its piecewise residual certificates but not the Euler and Heun reconstructions. Layer 1 still lacks order checks, asymptotic exactness and the Heun–Euler bound, and Layer 5 (global accuracy) has not begun.

### Named results

- **Finite completion of the adaptive run** — if small steps are accepted uniformly and the proposal rule is bounded below linearly, every nonfinal accepted step is at least a fixed `m > 0`, and the run reaches `T` after at most `⌈(T − t₀)/m⌉` accepted steps. See [`adaptiveRun_completion`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Completion.html#TauCeti.adaptiveRun_completion) and [`adaptiveRun_time_eq_of_ceil_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Completion.html#TauCeti.adaptiveRun_time_eq_of_ceil_le). The fixed-growth corollary is [`adaptiveRun_completion_of_le_proposal`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Completion.html#TauCeti.adaptiveRun_completion_of_le_proposal).
- **Completion for the clipped I-controller** — the run driven by the error-based proposal `h·G(w)` terminates, and a vanishing indicator is handled as its own case. See [`indicatorRun_completion`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Completion.html#TauCeti.indicatorRun_completion) and [`indicatorRun_completion_of_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Completion.html#TauCeti.indicatorRun_completion_of_eq_zero).
- **The glued residual certificate** — piecewise reconstructions with bounded residuals glue to a continuous curve that stays within the final residual budget of the exact solution on the whole interval. This holds for globally Lipschitz fields and for fields Lipschitz only on sets containing both curves. See [`exists_glued_reconstruction_error_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Residual.html#TauCeti.exists_glued_reconstruction_error_le) and the meshwise bound [`meshwise_reconstruction_error_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Residual.html#TauCeti.meshwise_reconstruction_error_le).
- **The accepted trace is a one-step solution** — the accepted states of the run are the supplier's numerical sequence on the mesh of accepted steps, so rejected trials leave no trace. See [`adaptiveRun_value_eq_oneStepSeq`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Run.html#TauCeti.adaptiveRun_value_eq_oneStepSeq).
- **Local termination of geometric rejection** — if every admissible step up to some `δ > 0` is accepted, shrinking by a fixed `θ ∈ (0,1)` reaches a first accepted trial of length at least `min H (θδ)`. See [`exists_firstAccepted`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Rejection.html#TauCeti.exists_firstAccepted).

### Notable definitions and infrastructure

- **The adaptive run** — [`adaptiveRun`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Run.html#TauCeti.adaptiveRun) iterates the accepted-step transition for any step map, proposal rule and cap, and stops at `T`. The completion theorems are stated about it, and the Layer 5 composition will be too.
- **The residual budget** — [`residualBudget`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Residual.html#TauCeti.residualBudget) is the recurrence `B₀ = δ`, `Bₙ₊₁ = gronwallBound Bₙ K εₙ hₙ`. Its unrolled form [`residualBudget_eq_mul_exp_add_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Residual.html#TauCeti.residualBudget_eq_mul_exp_add_sum) is the weighted exponential sum that the global tolerance of 5.1 will be calibrated against.
- **Embedded pairs** — [`EmbeddedPair`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Embedded.html#TauCeti.EmbeddedPair) has shared stages, with the [Heun–Euler](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Embedded.html#TauCeti.heunEulerPair) and [Bogacki–Shampine 3(2)](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/BogackiShampine.html#TauCeti.bogackiShampinePair) pairs as instances. Each comes with its difference identity, and the 3(2) pair also has its first-same-as-last fourth stage.

### Roadmap coverage

No layer is complete. Layer 5 is untouched, and Layers 1–4 are partial.

- **Layer 1** has the shared-stage identity, both named pairs with their differences and the Bogacki–Shampine fourth-stage property, and the conditional reliability bounds ([`norm_embeddedError_bounds_of_highError_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Reliability.html#TauCeti.norm_embeddedError_bounds_of_highError_bound)). The tree index holds no order checks for either pair, no asymptotic exactness, no zero-indicator counterexample and no Heun–Euler bound from 1.3.
- **Layer 2** has all of 2.1: the budget, the meshwise, nodal, uniform and glued bounds in global and local Lipschitz forms, the unrolled formula, the `K = 0` case and the sharpness check. The Euler and Heun certificates of 2.2 are absent.
- **Layer 3** has 3.1's componentwise scaling and all of 3.2. Only acceptance from a certified residual envelope `ε ≤ τ` is missing.
- **Layer 4** has local termination (4.1), the finite-progress theorem with its fixed-growth corollary (4.2) and I-controller completion (4.3). The componentwise small-step bound and the derivation `C_w = C_Δ/a_min` from absolute tolerances remain.

## The frontier

- **Heun–Euler indicator bound (1.3)** — prove `‖Δ‖ ≤ (M_t + L‖f(t,u)‖)h²/2` from the existing difference identity. This is the concrete exponent-two power bound that turns `indicatorRun_completion` into a completion theorem for the embedded Heun–Euler controller.
- **Componentwise constants (4.1, 4.3)** — derive the small-step and power-bound hypotheses from `‖Δ‖ ≤ C_Δ hʳ` and `atolᵢ ≥ a_min > 0`, using the existing `scaledError` bounds.
- **Euler and Heun residual certificates (2.2)** — build the two reconstructions and their residual envelopes, including the linear-interpolation remainder bound for Heun. They feed directly into the glued certificate.
- **Global residual tolerance (5.1)** — the residual budget and completion theorems are both in place. What remains is to define `residualTolerance`, prove `global_reconstruction_tolerance`, and add residual-envelope acceptance (the missing piece of Layer 3).
- **Order checks and asymptotic exactness (1.1, 1.2)** — verify orders two/one and three/two for the two pairs, including failure of the next order, using the supplier's order conditions. Prove `embedded_asymptotically_exact` and the `t(1 − t)` counterexample.
