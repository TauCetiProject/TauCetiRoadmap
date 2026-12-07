# Progress log: ExponentialIntegrators

An append-only record of what landed on the ExponentialIntegrators roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"49da6c79ae43e8460dd8b8bd5fe920af8ed1821a","prs":[53019],"roadmap":"ExponentialIntegrators","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
## ExponentialIntegrators: 2026-12-04 to 2026-12-05 (`49da6c7` to `68e6e89`)

The φ-functions of exponential integrators now have their norm bound (TauCeti#53019). In a complete normed algebra, if `‖exp(sX)‖ ≤ M e^(ωs)` along the segment from 0 to `X`, then [`norm_phi_succ_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/Phi.html#TauCeti.ExponentialIntegrators.norm_phi_succ_le) bounds `‖φ_(k+1)(X)‖` by `M φ_(k+1)(ω)`, the scalar φ-function at the growth rate. This is the explicit-constant version of Hochbruck and Ostermann's Lemma 2.4, and it is what lets a growth bound stand in for the norm of a stiff linear part. A cruder [factorial form](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/Phi.html#TauCeti.ExponentialIntegrators.norm_phi_succ_le_exp) and the value [`φ_k(0) = 1/k!`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/Phi.html#TauCeti.ExponentialIntegrators.phi_apply_zero) came with it.

The rest of Layer 2 is still to come: the identity expressing the methods' weight integrals as `h φ_k(hA)`, the power series, and the closed forms on ℝ. Nothing has yet been done on evolution families, the exponential Euler and Runge–Kutta methods, or DDIM.
