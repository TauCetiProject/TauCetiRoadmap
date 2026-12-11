<!--tauceti-status:v1 {"roadmap":"FlowMatching","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.4 solutions of the continuity equation are pushforwards; Liouville's determinant formula 1.2 as a stated theorem","state":"partial"},{"id":"Layer 2","remaining":"marginal velocities, the mixture theorem and the conditional flow-matching identity","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"5.2 the Wasserstein sampling-error bound","state":"partial"}],"readme_sha":"5e4a907bedb14fd8b087a5143192e9d1e52dde98b0a3cae0c060153651c8f6f5","roadmap":"FlowMatching","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: FlowMatching

This file documents the status of the FlowMatching roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the flow theory of Layer 1 is done: existence, uniqueness, bijectivity, pushforwards solving the continuity equation, and the density form of the transport. Uniqueness for the continuity equation is still missing. Layer 5 has its pointwise comparison of flows but not the Wasserstein bound. Layers 2, 3 and 4 (marginal velocities, interpolants and the probability-flow ODE) have not begun.

### Named results

- **Existence of flows for Lipschitz fields** — a field on a Banach space that is continuous in time and uniformly Lipschitz in space on `[a, b]` has a flow on `[a, b]` that is jointly continuous on all of `ℝ × E` ([`TauCeti.exists_isFlowOn`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Interval.html#TauCeti.exists_isFlowOn)). The assumption is only continuity in time, which is weaker than Tau Ceti's global time-dependent flow needs.
- **Time maps are bi-Lipschitz homeomorphisms** — each time map of such a flow is a homeomorphism, and both it and its inverse are `exp (K (t − a))`-Lipschitz ([`TauCeti.IsFlowOn.exists_homeomorph`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Interval.html#TauCeti.IsFlowOn.exists_homeomorph)).
- **Pushforwards by a flow solve the continuity equation** — for a jointly measurable flow and a finite initial measure with finite first moment, the curve of pushforwards solves the continuity equation with the field ([`TauCeti.IsFlowOn.isContinuityEquation_map`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/ContinuityEquation/Flow.html#TauCeti.IsFlowOn.isContinuityEquation_map)).
- **The density form of the transport** — in finite dimension and for a Haar measure, the flow carries a density `p` to the density obtained by dividing `p` along each trajectory by `exp ∫ div v` ([`TauCeti.IsFlowOn.map_withDensity`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Volume.html#TauCeti.IsFlowOn.map_withDensity)). The instantaneous change of variables follows from it: the log-density along a trajectory has derivative `−div v` ([`TauCeti.IsFlowOn.hasDerivWithinAt_log_toReal`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Volume.html#TauCeti.IsFlowOn.hasDerivWithinAt_log_toReal)).
- **Comparison of two flows** — the distance between the trajectories of a jointly continuous field `u` and a `K`-Lipschitz field `w` is at most `∫ exp (K (t − s)) ‖u − w‖` along the first trajectory, with no Lipschitz hypothesis on `u` ([`TauCeti.IsFlowOn.dist_le_integral`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Interval.html#TauCeti.IsFlowOn.dist_le_integral)).

### Notable definitions and infrastructure

- **Flows on an interval** — [`TauCeti.IsFlowOn`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Interval.html#TauCeti.IsFlowOn) asks only that the map start at the identity and follow the field on `[a, b]`. It is the common hypothesis for the transport, rectification and probability-flow statements of the later layers.
- **Grönwall's inequality with a forcing term** — a norm whose right derivative is bounded by `K ‖f‖ + δ` is bounded by the solution of `B' = K B + δ` ([`TauCeti.norm_le_mul_exp_add_integral_of_norm_deriv_right_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Gronwall/Forcing.html#TauCeti.norm_le_mul_exp_add_integral_of_norm_deriv_right_le)). This is the engine behind the flow comparison, and it should serve again for 5.2.
- **Change of variables for densities** — a differentiable bijection pushes one density to another whenever `p = |det f'| · q ∘ f` ([`Differentiable.map_withDensity_eq_withDensity`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Jacobian.html#Differentiable.map_withDensity_eq_withDensity)). The density form above reduces to this.

### Roadmap coverage

Layer 1 is partial. 1.1 (flows: existence, uniqueness, Lipschitz bounds, bijectivity, agreement with `TauCeti.timeDependentFlow`), 1.3 and 1.5 are done. 1.4, which says that solutions of the continuity equation are pushforwards, has not landed. Liouville's determinant formula of 1.2 (`IsFlowOn.det_fderiv`) does not appear as a stated declaration, although 1.5 is stated in terms of the integrated divergence. Layer 5 is partial: 5.1 is done and the Wasserstein bound 5.2 is open. Layers 2, 3 and 4 are untouched.

## The frontier

- **Liouville's formula for flows (1.2)** — state and prove `det (fderiv (φ t) x) = exp ∫ div v` together with the `C¹` regularity of the time maps. The density form already uses the integrated divergence, so the material may be close, but the theorem itself is not established here. 1.4 needs it.
- **Solutions are pushforwards (1.4)** — prove that every narrowly continuous solution of the continuity equation equals the pushforward of its initial measure by the flow. This completes the roadmap's transport headline. The prerequisite is 1.2, and the Lipschitz case also needs spatial mollification of the field. 3.2 and 4.2 both wait on it.
- **The Wasserstein sampling bound (5.2)** — integrate the flow comparison against the initial law, using the coupling `x ↦ (φ b x, ψ b x)` and Minkowski's integral inequality, both supplied by Tau Ceti according to the README. Nothing else blocks it.
- **Marginal velocities and conditional flow matching (Layer 2)** — not begun. This layer does not depend on Layer 1. The main step is factoring a conditional expectation given `(t, x)` through a measurable field.
- **From Fokker–Planck to the continuity equation (4.1)** — not begun. It is independent of Layer 1 and rests on integration by parts for line derivatives. Its consequence 4.2 also needs 1.4.
