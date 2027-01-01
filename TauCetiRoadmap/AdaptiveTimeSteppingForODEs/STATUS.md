<!--tauceti-status:v1 {"roadmap":"AdaptiveTimeSteppingForODEs","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"order checks two/one and three/two for both pairs, and the Heun–Euler indicator bound of 1.3","state":"partial"},{"id":"Layer 2","remaining":"the 2.2 worked checks: f = t exact, f = u with residual −s²/2","state":"partial"},{"id":"Layer 3","remaining":"acceptance from a certified residual envelope ε ≤ τ","state":"partial"},{"id":"Layer 4","remaining":"the componentwise small-step bound and C_w = C_Δ/a_min from absolute tolerances","state":"partial"},{"id":"Layer 5","remaining":"composing Euler/Heun residual envelopes with completion, and the I-controller on w = ε/τ, for a self-certifying run","state":"partial"}],"readme_sha":"98984d91a027653498a1f989ea2c22913bc80301980b4c0fd454ec788b2b08b3","roadmap":"AdaptiveTimeSteppingForODEs","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: AdaptiveTimeSteppingForODEs

This file documents the status of the AdaptiveTimeSteppingForODEs roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has substantial work and none is fully closed. The controller theory (rejection, the adaptive run, finite completion), the residual certificates for Euler and Heun, asymptotic exactness of the embedded indicator, and convergence under a vanishing step cap are all proved. Missing are order checks for the two pairs, the Heun–Euler indicator bound, componentwise constants, and residual-envelope acceptance.

### Named results

- **Asymptotic exactness of the embedded indicator** — if the scaled lower-order local error has a nonzero limit and the scaled higher-order error tends to zero, the embedded difference divided by the true lower-order error tends to one. See [`embedded_asymptotically_exact`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/AsymptoticExactness.html#TauCeti.embedded_asymptotically_exact), and [`heunEulerPair_asymptotically_exact`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/AsymptoticExactness.html#TauCeti.heunEulerPair_asymptotically_exact) for the Heun–Euler pair with a nonzero second derivative.
- **Finite completion of the adaptive run** — if small steps are accepted uniformly and proposals are bounded below linearly, every nonfinal accepted step is at least a fixed `m > 0`, so the run reaches `T` after finitely many steps. See [`adaptiveRun_completion`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Completion.html#TauCeti.adaptiveRun_completion) and its application to the clipped I-controller, [`indicatorRun_completion`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Completion.html#TauCeti.indicatorRun_completion).
- **A posteriori error bound for Heun's method** — on any mesh, Heun's values stay within the residual budget of the exact solution, computed from explicit residual envelopes of the quadratic reconstruction. See [`norm_sub_heunReconstruction_le_residualBudget`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Reconstruction.html#TauCeti.norm_sub_heunReconstruction_le_residualBudget). Euler's method has the same bound.
- **Residual-controlled global tolerance** — a reconstruction whose residuals stay below the threshold for a budget `R` is within `δ exp(K(T − a)) + R` of the solution, for global Lipschitz fields and for fields Lipschitz only on sets containing both curves. See [`global_reconstruction_error_le_tolerance`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/GlobalTolerance.html#TauCeti.global_reconstruction_error_le_tolerance).
- **Convergence without estimator reliability** — adaptive runs with step caps and initial errors tending to zero, using a method of positive order, have nodal errors tending to zero whatever their indicator reports. See [`nodal_error_tendsto_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Convergence.html#TauCeti.nodal_error_tendsto_zero). Worked examples show that the cap and the initial-data hypothesis cannot be dropped.

### Notable definitions and infrastructure

- **The adaptive run** — [`adaptiveRun`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Run.html#TauCeti.adaptiveRun) iterates the accepted-step transition for any step map, indicator, proposal rule and cap, and stops at `T`. Its accepted states are the supplier's one-step sequence on the accepted mesh.
- **The residual budget** — [`residualBudget`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Residual.html#TauCeti.residualBudget) propagates the initial error through `gronwallBound` interval by interval. Every residual certificate is measured against it.
- **The Heun reconstruction** — [`heunReconstruction`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Reconstruction.html#TauCeti.heunReconstruction) is the quadratic `u + s k₁ + (s²/2h)(k₂ − k₁)` ending at the Heun value. Its residual [`heunStepResidual`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Adaptive/Reconstruction.html#TauCeti.heunStepResidual) is what makes a second-order method certifiable.

### Roadmap coverage

All five layers are partial, and each gap is narrow. **Layer 1** has embedded pairs with shared stages, both named pairs, the conditional reliability bounds, asymptotic exactness and the zero-indicator counterexample. The tree holds no order checks for either pair and no Heun–Euler indicator bound from 1.3. **Layer 2** has all of 2.1 and the Euler and Heun certificates of 2.2, including the `C²` discharge of the residual constant. The only gap is the 2.2 worked checks (`f = t` exact, `f = u` with residual `−s²/2`). **Layer 3** lacks only acceptance from a certified residual envelope `ε ≤ τ`. **Layer 4** lacks the componentwise small-step bound and `C_w = C_Δ/a_min`. **Layer 5** has the residual threshold and global-tolerance theorem of 5.1 and the convergence theorem of 5.2, with its examples. What it lacks is the 5.1 composition: Euler or Heun envelopes feeding the completion theorems, and the I-controller on `w = ε/τ`.

## The frontier

- **Residual-envelope acceptance and the certified controller (3.1, 5.1)** — define acceptance by `ε ≤ τ` and run the I-controller on `w = ε/τ`. Using the uniform Euler or Heun envelope bounds as the power bound for `indicatorRun_completion` would give a run that both terminates and satisfies `global_reconstruction_error_le_tolerance`.
- **Heun–Euler indicator bound (1.3)** — prove `‖Δ‖ ≤ (M_t + L‖f(t,u)‖)h²/2`. Since `Δ = (h/2)(k₂ − k₁)` and the Euler residual at the end of the step is `k₁ − k₂`, this should follow from the Euler residual envelope. It supplies the exponent-two hypothesis of `indicatorRun_completion`.
- **Componentwise constants (4.1, 4.3)** — derive the small-step and power-bound hypotheses from `‖Δ‖ ≤ C_Δ hʳ` and `atolᵢ ≥ a_min > 0`, using the existing `scaledError` bounds.
- **Order checks for the embedded pairs (1.1)** — verify orders two/one and three/two, including failure of the next order, through the supplier's order conditions. The tree has order conditions for other tableaux but none for `heunEulerPair` or `bogackiShampinePair`.
- **Reconstruction checks (2.2)** — the exactness of the Heun reconstruction for `f = t` and its residual `−s²/2` for `f = u`.
