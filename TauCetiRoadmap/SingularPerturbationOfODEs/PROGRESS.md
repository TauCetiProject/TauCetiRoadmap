# Progress log: SingularPerturbationOfODEs

An append-only record of what landed on the SingularPerturbationOfODEs roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"741e08d31d94119e7d1f54862b26ffeae5d6b114","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#14310"],"roadmap":"SingularPerturbationOfODEs","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
## SingularPerturbationOfODEs: 2026-12-09 to 2026-12-09 (`741e08d` to `e84b508`)

The first piece of this roadmap is in: the bounded-perturbation estimate of Layer 1 (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/14310). The constant-coefficient form, [`norm_exp_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Propagator/Perturbation.html#TauCeti.norm_exp_add_le), says that if `‖exp (σA)‖ ≤ C e^{−γσ}` for `σ ≥ 0`, then `exp (s(A + D))` obeys the same bound with the rate weakened to `−γ + C‖D‖`. So a stable map stays exponentially stable under any perturbation with `C‖D‖ < γ`.

A time-dependent companion, [`norm_propagator_add_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Propagator/Perturbation.html#TauCeti.norm_propagator_add_le), bounds the propagator of `z' = (A + D(t)) z` on an interval `[s, t]`. Here `D` only has to be integrable with `‖D(r)‖ ≤ δ` almost everywhere, and the exponential bound on `A` only has to hold for times up to `t − s`. This is the form that the roadmap's proof of Tikhonov's theorem applies piecewise along the reduced trajectory. The other two Layer 1 targets, uniform bounds on compact families and the decay of slowly varying fast systems, have not landed.
