<!--tauceti-status:v1 {"roadmap":"DiffusionODESamplerGuarantee","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1, the interpolant-velocity theorem of 1.2, continuousOn_exactVelocity (1.4) and 1.5; FlowMatching's interpolant and transport theorem are not in the tree","state":"partial"},{"id":"Layer 2","remaining":"wassersteinEDist_data_flow_le, waiting on 1.4 and 1.5","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the Euler sampler guarantee wassersteinEDist_data_euler_le (4.1), which waits on 2.1","state":"partial"}],"readme_sha":"a37667d552993b43c7e96aff245614ddd73fb0669b81dc955b2d9634199b250c","roadmap":"DiffusionODESamplerGuarantee","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: DiffusionODESamplerGuarantee

This file documents the status of the DiffusionODESamplerGuarantee roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two pieces are done: the pathwise Euler bound (Layer 3) and Heun's method in law (4.2). The exact velocity is defined and its Lipschitz constant for data in a ball is proved (1.3). Its identification as the interpolant velocity, its continuity in time and its flow are still open, so the continuous-time guarantee (Layer 2) and the Euler-sampler guarantee (4.1) have not begun.

### Named results

- **The Lipschitz constant of the exact velocity** — For data carried by the ball of radius `R`, the exact velocity at time `t` is Lipschitz with constant `max(|β′/β|, |β′/β + (α′ − α β′/β) α R²/β²|)`. This is the constant that the stability factor of Layers 2 and 4 is built from ([`lipschitzWith_exactVelocity`](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/ExactVelocity.html#TauCeti.Probability.lipschitzWith_exactVelocity)).
- **Heun's method in law** — For a field that is `K`-Lipschitz in space, the laws of the flow and of Heun's method at time `b` are within a second-order Grönwall bound of each other in `W₂` ([`wassersteinEDist_flow_heun_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Wasserstein/Heun.html#TauCeti.wassersteinEDist_flow_heun_le)).
- **The Euler error from regularity of the field** — The distance at time `b` between the flow and the explicit Euler iterate is at most a Grönwall bound of order `hmax`, with a constant affine in the starting point. The hypotheses are checkable on the field itself ([`norm_flow_sub_euler_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/EulerFlowError.html#TauCeti.norm_flow_sub_euler_le)).
- **Joint continuity of the denoiser** — For data with a finite first moment, the denoiser is continuous in signal level, noise level and observation wherever the noise is nonzero. This includes signal level zero, where the denoiser is the data mean. It is the analytic core of 1.4 ([`continuousOn_denoiser`](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser/Continuity.html#TauCeti.Probability.continuousOn_denoiser)).

### Notable definitions and infrastructure

- **The exact velocity** — It is the field `(β′/β) x + (α′ − α β′/β) D(x)`, written in denoiser form so that it stays finite at `t = 0`. Everything in Layers 1 and 2 is stated about it ([`exactVelocity`](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/ExactVelocity.html#TauCeti.Probability.exactVelocity)).
- **The derivative of the denoiser** — It is `(c/s²)` times the posterior covariance at every signal level, `c = 0` included. This turns Lipschitz questions about the field into Rayleigh-quotient bounds on the covariance ([`hasFDerivAt_denoiser`](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser/Basic.html#TauCeti.Probability.hasFDerivAt_denoiser)).
- **Linearity of the Grönwall bound** — The bound splits into an initial-value part and a forcing part ([`gronwallBound_eq_mul_exp_add_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Gronwall/Discrete.html#TauCeti.gronwallBound_eq_mul_exp_add_mul)). The Euler-sampler guarantee needs this to average the pathwise bound over the Gaussian.

### Roadmap coverage

Layer 3 is done. Layer 4 is partial: 4.2, Heun's method, is proved, and 4.1, the Euler sampler, is not. Layer 1 is partial. The definition of 1.2 and the Lipschitz theorem 1.3 are proved. A search of the tree index found no `map_interpolant_eq_bind` (1.1), no `isInterpolantVelocity_exactVelocity` (the theorem of 1.2), no `continuousOn_exactVelocity` (1.4) and no `map_flow_exactVelocity` (1.5). Layer 2 is untouched: there is no `wassersteinEDist_data_flow_le`.

## The frontier

- **Continuity of the exact velocity in time (1.4)** — The joint continuity of the denoiser in `(c, s, y)` is in place. What remains is to compose it with the `C¹` schedule on `[0, b]`, where `β > 0`, and state `continuousOn_exactVelocity`.
- **The law of the interpolant (1.1)** — This needs `π.map (interpolant α β t) = μ₁.bind (gaussianKernel (α t) (β t ^ 2))`. The Gaussian kernel and the affine image of a Gaussian law are in the tree. FlowMatching's `interpolant` is not, and that blocks the statement as written.
- **The exact velocity is the interpolant velocity (1.2)** — The posterior-mean identification ([`condExp_ae_eq_denoiser`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/Tweedie.html#TauCeti.Probability.condExp_ae_eq_denoiser)) and the density of the observation are present. A search found no `IsInterpolantVelocity` and no velocity–denoiser identity from FlowMatching 3.1, and those block this milestone.
- **The flow of the exact velocity (1.5)** — This needs 1.1 to 1.4 together with FlowMatching's transport theorem `map_interpolant_eq_map_flow`, which is not in the tree. Flows themselves exist (`exists_isFlowOn`).
- **The continuous-time and Euler-sampler guarantees (2.1, 4.1)** — The comparison of flows [`wassersteinEDist_map_flow_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Wasserstein/Flow.html#TauCeti.wassersteinEDist_map_flow_le) and the Wasserstein triangle inequality are present. 2.1 waits on 1.4 and 1.5. Once 2.1 lands, 4.1 needs only the coupling argument already used for Heun.
