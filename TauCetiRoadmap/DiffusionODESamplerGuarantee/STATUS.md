<!--tauceti-status:v1 {"roadmap":"DiffusionODESamplerGuarantee","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"exactVelocity and 1.1–1.5; 1.2 and 1.5 need FlowMatching's interpolant velocity identity and transport theorem, not found in the tree","state":"untouched"},{"id":"Layer 2","remaining":"wassersteinEDist_data_flow_le, once Layer 1 lands","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the Euler sampler guarantee (needs 2.1) and Heun's method in law (independent of Layers 1–2)","state":"untouched"}],"readme_sha":"a37667d552993b43c7e96aff245614ddd73fb0669b81dc955b2d9634199b250c","roadmap":"DiffusionODESamplerGuarantee","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: DiffusionODESamplerGuarantee

This file documents the status of the DiffusionODESamplerGuarantee roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3, the pathwise Euler bound, is done. Nothing has landed for the exact velocity (Layer 1), the continuous-time guarantee (Layer 2) or the guarantees for the Euler and Heun samplers (Layer 4). Most of what those layers cite from other roadmaps is in the tree. The interpolant and the velocity–denoiser identity of FlowMatching are not.

### Named results

- **The Euler error from regularity of the field** — Take a flow on `[0, b]` of a field that is `K`-Lipschitz in space, Lipschitz in time with growth linear in the state, and bounded by `B₀` at the origin. Its distance at time `b` from the explicit Euler iterate is at most `gronwallBound 0 K (M x · hmax / 2) b`, where `M x` is affine in `‖x‖`. The flow form is [`norm_flow_sub_euler_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/EulerFlowError.html#TauCeti.norm_flow_sub_euler_le), and the form for an arbitrary solution on `[a, b]` is [`explicitEuler_error_le_of_norm_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/EulerFlowError.html#TauCeti.explicitEuler_error_le_of_norm_sub_le).

### Notable definitions and infrastructure

- **An a priori bound on integral curves** — Under linear growth `‖w t z‖ ≤ K‖z‖ + B₀`, an integral curve stays within `exp(K|t − s|)‖y s‖ + B₀ · gronwallBound 0 K 1 |t − s|` ([`IsIntegralCurveOn.norm_le_of_norm_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Gronwall/IntegralCurve.html#IsIntegralCurveOn.norm_le_of_norm_le)). This is the trajectory bound behind the Euler constant.
- **Linearity of the Grönwall bound** — `gronwallBound δ K ε` splits as `δ exp(Kx)` plus `ε` times the unit-forcing solution ([`gronwallBound_eq_mul_exp_add_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Gronwall/Discrete.html#TauCeti.gronwallBound_eq_mul_exp_add_mul)). The Euler-sampler guarantee needs this to integrate the pathwise bound against the Gaussian.
- **Comparison of two flows in Wasserstein distance** — This is the FlowMatching supplier that the continuous-time guarantee rests on, and it is already in the tree as [`wassersteinEDist_map_flow_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Wasserstein/Flow.html#TauCeti.wassersteinEDist_map_flow_le).

### Roadmap coverage

Layer 3 is done: its one milestone, 3.1, is proved. Layers 1, 2 and 4 are untouched. A search of the tree index found no exact velocity, no `map_interpolant_eq_bind`, no `wassersteinEDist_data_flow_le` and none of the Layer 4 sampler guarantees.

## The frontier

- **Heun's method in law (4.2)** — This does not depend on Layers 1 and 2, and its suppliers are all in the tree: the Heun defect and global-error bounds, the Lipschitz constant `L(1 + hL/2)` of the Heun increment, the one-step convergence theorem, the diagonal coupling and the pushforward coupling bound. What remains is to apply the pathwise bound with `M₂ x` and `M₃ x` and finish with Minkowski's inequality in `L²(γ)`.
- **Lipschitz constant and continuity of the exact velocity (1.3, 1.4)** — First `exactVelocity` has to be defined. The score-derivative bounds for data in a ball and the posterior covariance are in the tree. What remains is the Rayleigh-quotient argument for the constant `max(|β′/β|, |β′/β + κR²|)` and the dominated-convergence argument for continuity in time.
- **The law of the interpolant, the exact velocity and its flow (1.1, 1.2, 1.5)** — A search of the tree index found no FlowMatching interpolant, no `IsInterpolantVelocity`, no velocity–denoiser identity and no `map_interpolant_eq_map_flow`. Those FlowMatching 3.1 and 3.2 results are what 1.2 and 1.5 rest on, so they block these milestones.
- **The continuous-time guarantee (2.1)** — This waits on Layer 1. Its other suppliers are present: the comparison of flows, the early-stopping distance from ScoreBasedDiffusion 1.3, the Wasserstein triangle inequality and the existence of flows.
- **The Euler sampler (4.1)** — Its pathwise input, 3.1, is done, and so are the Gaussian second moment and the Grönwall linearity it needs. It waits only on 2.1.
