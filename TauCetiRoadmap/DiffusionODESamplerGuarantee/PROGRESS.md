# Progress log: DiffusionODESamplerGuarantee

An append-only record of what landed on the DiffusionODESamplerGuarantee roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"e897284b3367f9834bad02d90ee1c9e62a562af7","prs":[57619,"forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#15359"],"roadmap":"DiffusionODESamplerGuarantee","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
## DiffusionODESamplerGuarantee: 2026-12-12 to 2026-12-13 (`e897284` to `51781f9`)

The roadmap's first result is its pathwise Euler bound (Layer 3). [The Euler error from regularity of the field](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/EulerFlowError.html#TauCeti.norm_flow_sub_euler_le) controls the distance between the flow of a learned field at time `b` and the explicit Euler iterate on any mesh of `[0, b]`. It takes a Grönwall bound of order `hmax`, with a constant that is affine in the starting point. The hypotheses can be checked on the field itself: it must be `K`-Lipschitz in space, Lipschitz in time with growth linear in the state, and bounded at the origin. The bound does not need a Lipschitz constant for the trajectory's derivative. The same estimate is also stated for an arbitrary solution on `[a, b]` as [`explicitEuler_error_le_of_norm_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/EulerFlowError.html#TauCeti.explicitEuler_error_le_of_norm_sub_le) (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/15359).

Two Grönwall facts support it. The first is an [a priori bound on an integral curve](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Gronwall/IntegralCurve.html#IsIntegralCurveOn.norm_le_of_norm_le) of a field with linear growth. The second is the [linearity of the Grönwall bound](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Gronwall/Discrete.html#TauCeti.gronwallBound_eq_mul_exp_add_mul) in its initial value and forcing, which the Euler-sampler guarantee will use to average the pathwise bound over the Gaussian. Nothing has landed yet for the other three layers: the exact velocity, the continuous-time guarantee, and the guarantees for the laws of the Euler and Heun samplers.
