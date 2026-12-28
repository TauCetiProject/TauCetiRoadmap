<!--tauceti-status:v1 {"roadmap":"ExponentialIntegrators","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the norm-convergent series phi k X = ∑ X^j/(j + k)! of 2.1","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the O(h_max²) global error bound norm_sub_oneStepSeq_expRK2Increment_le (4.3) and the φ₂ form of the step for exp((t − s)A) (4.1)","state":"partial"},{"id":"Layer 5","state":"done"}],"readme_sha":"f6a7402693e7be6c369093ccae53a4117714917d463f13bd09a06ba24f9830c1","roadmap":"ExponentialIntegrators","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: ExponentialIntegrators

This file documents the status of the ExponentialIntegrators roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 3 and 5 are done. Evolution families come with the one-sided growth bound, the exponential Euler method is proved convergent, and DDIM is proved to be exponential Euler, with its error bound. Layer 4 is partial: the second-order exponential Runge–Kutta method has its step and defect bound but not its global error. Layer 2 lacks only the power series of the φ-functions.

### Named results

- **DDIM is exponential Euler** — in log signal-to-noise time, the deterministic DDIM update is the exponential Euler step for the scalar family `α(t)/α(s)`, with weight `−σ` and the noise predictor as the nonlinearity. It is also the DPM-Solver-1 step ([`ddimStep_eq_expEulerStep`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/DDIM.html#TauCeti.ExponentialIntegrators.ddimStep_eq_expEulerStep)).
- **The error of DDIM** — for a Lipschitz noise predictor, the DDIM iterates follow the probability-flow solution to first order in the largest step on every mesh, with explicit constants ([`norm_sub_ddimSeq_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/DDIM.html#TauCeti.ExponentialIntegrators.norm_sub_ddimSeq_le)).
- **Convergence of the exponential Euler method** — for an evolution family with growth bound `(M, ω)`, `ω ≥ 0`, the error after `n` steps is first order in the largest step. The constants never involve the norm of the linear part ([`norm_sub_oneStepSeq_expEulerIncrement_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/ExponentialEuler.html#TauCeti.ExponentialIntegrators.IsMildSolutionOn.norm_sub_oneStepSeq_expEulerIncrement_le)).
- **The one-sided growth bound** — on a real inner product space, if `⟪A(t)v, v⟫ ≤ ω‖v‖²`, every solution of `x' = A(t)x` satisfies `‖x(t)‖ ≤ e^(ω(t − s))‖x(s)‖`, with no bound on `‖A(t)‖`. Propagators and operator exponentials inherit the growth bound `(1, ω)` ([`norm_le_exp_mul_norm_of_inner_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Propagator/OneSided.html#TauCeti.norm_le_exp_mul_norm_of_inner_le)).
- **The growth-rate bound for φ-functions** — if `‖exp(sX)‖ ≤ M e^(ωs)` on `[0, 1]`, then `‖φ_(k+1)(X)‖ ≤ M φ_(k+1)(ω)`. This is Hochbruck–Ostermann's Lemma 2.4 with an explicit constant ([`norm_phi_succ_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/Phi.html#TauCeti.ExponentialIntegrators.norm_phi_succ_le)).

### Notable definitions and infrastructure

- **Evolution families, growth bounds and mild solutions** ([`IsEvolutionFamily`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/EvolutionFamily.html#TauCeti.ExponentialIntegrators.IsEvolutionFamily), [`IsMildSolutionOn`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/EvolutionFamily.html#TauCeti.ExponentialIntegrators.IsMildSolutionOn)). Every layer is stated in this language. It covers propagators, semigroups and scalar families uniformly.
- **The log-SNR family** ([`lsnrFamily`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/LogSNR.html#TauCeti.ExponentialIntegrators.lsnrFamily)). It is the propagator of `σ²·1`, with growth bound `(1, 1)`. This is what lets the general exponential Euler theory apply to diffusion sampling with `M = B = ω = 1`.
- **The exponential Runge–Kutta step and its defect identity** ([`expRK2Step`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/ExponentialRK2.html#TauCeti.ExponentialIntegrators.expRK2Step), [`sub_expRK2Step_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/ExponentialRK2.html#TauCeti.ExponentialIntegrators.IsMildSolutionOn.sub_expRK2Step_eq)). The one-step error from an arbitrary state is written as a propagated error plus an interpolation integral. That is the form the error recursion of 4.3 needs.

### Roadmap coverage

Layers 1, 3 and 5 are done. In Layer 1, 1.1 was already proved, and 1.2 now is, with its propagator and constant-generator corollaries. In Layer 5, the log-SNR identities, the family and its mild solutions (5.1), DDIM as exponential Euler with the DPM-Solver-1 form (5.2) and the DDIM error bound (5.3) are all in the index. Layer 2 is partial. 2.2 is done, and 2.1 is done apart from the norm-convergent series `φ_k(X) = ∑_j X^j/(j + k)!`: the recursion, commutation with `X`, the closed forms on ℝ, positivity, monotonicity and the factorial bound are all proved. Layer 4 is partial. 4.1 has the step, its value at `h = 0` and the reduction to Heun's step, but not its φ-function form for `exp((t − s)A)`. 4.2, the `h³` defect bound, is proved. 4.3, the global error, is not in the index.

## The frontier

- **The global error of exponential Runge–Kutta (4.3)** — prove `norm_sub_oneStepSeq_expRK2Increment_le`, the `O(h_max²)` bound with the explicit constants `C` and `D`. The defect bound, the one-step error identity, the discrete variation-of-constants formula and the discrete Grönwall inequality are all in place.
- **The φ-function form of the second-order step (4.1)** — for `U t s = exp((t − s)A)` and `b = 1`, show that the step is `v + h φ₂(hA)(F(t + h, v) − F(t, u))`. This is the weight identity at `k = 1`, which is already proved, applied as in the Euler case.
- **The φ-function series (2.1)** — `φ_k(X) = ∑_j X^j/(j + k)!`, norm convergent. Nothing downstream depends on it.
