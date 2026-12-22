<!--tauceti-status:v1 {"roadmap":"FlowMatching","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.4: narrowly continuous solutions of the continuity equation for a Lipschitz field are pushforwards by the flow","state":"partial"},{"id":"Layer 2","remaining":"existence of a marginal velocity (2.1) and the conditional flow-matching identity (2.2)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"done"}],"readme_sha":"5e4a907bedb14fd8b087a5143192e9d1e52dde98b0a3cae0c060153651c8f6f5","roadmap":"FlowMatching","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: FlowMatching

This file documents the status of the FlowMatching roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The sampling-error layer is done, and so is all of the flow theory of Layer 1 except the theorem that solutions of the continuity equation are pushforwards. Layer 2 has its mixture theorem, but it still lacks the existence of marginal velocities and the conditional flow-matching identity. Interpolants (Layer 3) and the probability-flow ODE (Layer 4) have not begun.

### Named results

- **The Wasserstein sampling-error bound** — if `φ` and `ψ` are flows of `u` and of a `K`-Lipschitz field `w` on `[a, b]`, the `W_p` distance between the pushforwards of a common initial measure is at most the `exp (K (b − t))`-weighted time integral of the `Lᵖ` field error under the exact laws ([`TauCeti.wassersteinEDist_map_flow_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Wasserstein/Flow.html#TauCeti.wassersteinEDist_map_flow_le)).
- **The mixture theorem** — if almost every curve of a measurable family solves the continuity equation with its own field, the mixture of the curves solves it with every marginal velocity ([`TauCeti.IsMarginalVelocity.isContinuityEquation_mixture`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/ContinuityEquation/Mixture.html#TauCeti.IsMarginalVelocity.isContinuityEquation_mixture)).
- **Liouville's formula for flows** — the Jacobian determinant of a time map is the exponential of the integrated divergence along the trajectory ([`TauCeti.IsFlowOn.det_fderiv`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Volume.html#TauCeti.IsFlowOn.det_fderiv)). It comes with the [variational equation](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Interval.html#TauCeti.IsFlowOn.hasDerivWithinAt_fderiv) for the derivative of the flow.
- **The density form of the transport** — in finite dimension, the flow carries a density to that density divided along each trajectory by `exp ∫ div v`, and the log-density then has derivative `−div v` ([`TauCeti.IsFlowOn.map_withDensity`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Volume.html#TauCeti.IsFlowOn.map_withDensity)).
- **Pushforwards by a flow solve the continuity equation** — for a jointly measurable flow and a finite initial measure with finite first moment ([`TauCeti.IsFlowOn.isContinuityEquation_map`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/ContinuityEquation/Flow.html#TauCeti.IsFlowOn.isContinuityEquation_map)).

### Notable definitions and infrastructure

- **Flows on an interval** — [`TauCeti.IsFlowOn`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Interval.html#TauCeti.IsFlowOn), with [existence](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Interval.html#TauCeti.exists_isFlowOn) for fields that are continuous in time and Lipschitz in space, together with uniqueness, Lipschitz bounds and bijectivity. Every later transport statement is phrased in terms of it.
- **Marginal velocities** — [`TauCeti.IsMarginalVelocity`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/ContinuityEquation/Mixture.html#TauCeti.IsMarginalVelocity) asks that the flux against the [mixture](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/ContinuityEquation/Mixture.html#TauCeti.mixture) be the mixture of the conditional fluxes. It is [unique almost everywhere](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/ContinuityEquation/Mixture.html#TauCeti.IsMarginalVelocity.ae_eq), and its `p`-action is bounded by the expected conditional `p`-action. Interpolant velocities in Layer 3 are to be defined as a special case.
- **Comparison of two flows** — the distance between trajectories of a jointly continuous field and of a `K`-Lipschitz field is bounded by their exponentially weighted mismatch ([`TauCeti.IsFlowOn.dist_le_integral`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Interval.html#TauCeti.IsFlowOn.dist_le_integral)), and an [`Lᵖ` version](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/Interval.html#TauCeti.IsFlowOn.eLpNorm_dist_le_lintegral) of it feeds the Wasserstein bound.

### Roadmap coverage

Layer 5 is done. Both 5.1 and 5.2 are proved, although the explicit `p = 2` constants that follow by Cauchy–Schwarz are not stated as separate results. Layer 1 is done except for 1.4: 1.1, 1.2 (Liouville's formula, with differentiability of the time maps and the variational equation), 1.3 and 1.5 are all in the tree. Layer 2 is partial. Of 2.1, the definitions, uniqueness, the `p`-action bound and the mixture theorem are proved, but the existence of a marginal velocity is not. The conditional flow-matching identity 2.2 has not landed. Layers 3 and 4 are untouched: a search finds no interpolant velocities and no Fokker–Planck-to-continuity-equation statement.

## The frontier

- **Solutions are pushforwards (1.4)** — prove that a narrowly continuous solution of the continuity equation for a Lipschitz field is the pushforward of its initial measure by the flow. Its prerequisite 1.2 is now available. What remains is the duality argument, together with spatial mollification for the merely Lipschitz case; Tau Ceti's [space-time mollification](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/BumpFunction/SpaceTime.html#TauCeti.spaceTimeMollify) may serve there. 3.2 and 4.2 wait on this.
- **Existence of a marginal velocity (2.1)** — factor the conditional expectation of `u` given `(t, x)`, under `ρ ⊗ dt ⊗ μ z t`, through a measurable field. Without it the mixture theorem is conditional on a marginal velocity being supplied.
- **The conditional flow-matching identity (2.2)** — the Pythagorean decomposition of the conditional objective in `[0, ∞]`, and with it the statement that the marginal velocity minimizes that objective. Nothing of it is in the tree.
- **Interpolants and their velocities (3.1)** — this needs only 2.1 and Tau Ceti's moving-Dirac solutions. For the velocity–score identity, DenoisingDiffusion's [noisy score](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/SmoothedDensity.html#TauCeti.Probability.noisyScore) is already in the tree.
- **From Fokker–Planck to the continuity equation (4.1)** — not begun. It is independent of Layer 1, and its consequence 4.2 also needs 1.4.
