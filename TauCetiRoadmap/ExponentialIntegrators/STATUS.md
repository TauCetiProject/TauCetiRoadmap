<!--tauceti-status:v1 {"roadmap":"ExponentialIntegrators","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the one-sided growth bound 1.2 (norm_le_exp_mul_norm_of_inner_le) on a real inner product space","state":"partial"},{"id":"Layer 2","remaining":"of 2.1: the norm-convergent series, commutation of X with phi k X, and the scalar facts on ℝ (closed forms, positivity, monotonicity)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the second-order exponential Runge–Kutta step, its h³ defect bound and its global error bound","state":"untouched"},{"id":"Layer 5","remaining":"log-SNR coefficients and family, DDIM as exponential Euler, and the DDIM error bound","state":"untouched"}],"readme_sha":"f6a7402693e7be6c369093ccae53a4117714917d463f13bd09a06ba24f9830c1","roadmap":"ExponentialIntegrators","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: ExponentialIntegrators

This file documents the status of the ExponentialIntegrators roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 is done: the exponential Euler method has its step, its defect bound and its global error bound for a general evolution family with a weight. Layers 1 and 2 are each done except for one piece: the one-sided growth bound in Layer 1, and the series and real-variable facts for the φ-functions in Layer 2. Layers 4 (second-order exponential Runge–Kutta) and 5 (DDIM) have not begun.

### Named results

- **Convergence of the exponential Euler method** — on every mesh, the error after `n` steps is bounded to first order in the largest step. This holds for an evolution family with growth bound `(M, ω)`, `ω ≥ 0`, a bounded weight, a Lipschitz nonlinearity and a solution along which the nonlinearity is Lipschitz in time. The constants never involve the norm of the linear part ([`norm_sub_oneStepSeq_expEulerIncrement_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/ExponentialEuler.html#TauCeti.ExponentialIntegrators.IsMildSolutionOn.norm_sub_oneStepSeq_expEulerIncrement_le)).
- **The exponential Euler defect bound** — along a mild solution the local defect is of order `h²`, with no Lipschitz condition on the nonlinearity in the state. It is exact for constant forcing ([`norm_oneStepDefect_expEulerIncrement_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/ExponentialEuler.html#TauCeti.ExponentialIntegrators.IsMildSolutionOn.norm_oneStepDefect_expEulerIncrement_le)).
- **The growth-rate bound for φ-functions** — if `‖exp(sX)‖ ≤ M e^(ωs)` along the segment from 0 to `X`, then `‖φ_(k+1)(X)‖ ≤ M φ_(k+1)(ω)`. This is Hochbruck–Ostermann's Lemma 2.4 with an explicit constant ([`norm_phi_succ_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/Phi.html#TauCeti.ExponentialIntegrators.norm_phi_succ_le)).
- **The weights of the methods are φ-functions** — over a step of length `h`, the integral of `((r − t)/h)^k/k! · exp((t + h − r)A)` is `h φ_(k+1)(hA)`. So for a constant bounded generator, exponential Euler is the usual `exp(hA)u + h φ_1(hA)F(t, u)` ([`integral_pow_smul_exp_eq_smul_phi`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/Weights.html#TauCeti.ExponentialIntegrators.integral_pow_smul_exp_eq_smul_phi), [`expEulerStep_exp_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/Weights.html#ContinuousLinearMap.expEulerStep_exp_smul)).
- **Solutions are mild solutions** — for a coefficient `P` integrable on `[a, c]`, a solution of `x' = P(t)x + b(t)F(t, x)` satisfies the variation-of-constants identity for the propagator of `P`. That propagator is an evolution family whenever `P` is locally integrable, with growth bound `(1, ω)` when `‖P‖ ≤ ω` ([`isMildSolutionOn_propagator`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/PropagatorFamily.html#MeasureTheory.IntegrableOn.isMildSolutionOn_propagator)).

### Notable definitions and infrastructure

- **Evolution families, growth bounds and mild solutions** ([`IsEvolutionFamily`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/EvolutionFamily.html#TauCeti.ExponentialIntegrators.IsEvolutionFamily), [`IsMildSolutionOn`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/EvolutionFamily.html#TauCeti.ExponentialIntegrators.IsMildSolutionOn)). These are the language every later layer is stated in. Scalar families get the growth bound `(1, ω)` from `p ≤ ω` alone, which is the shape the log-SNR family of Layer 5 will need.
- **The exponential Euler step** ([`expEulerStep`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/ExponentialEuler.html#TauCeti.ExponentialIntegrators.expEulerStep)) and its increment. Through the increment it plugs into the one-step-methods framework of meshes, numerical solutions and defects, and both Layer 4 and DDIM are phrased through it.
- **A discrete variation-of-constants formula and a discrete Grönwall inequality in sum form** ([`eq_apply_add_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/EvolutionFamily.html#TauCeti.ExponentialIntegrators.IsEvolutionFamily.eq_apply_add_sum), [`le_mul_exp_of_le_add_mul_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Gronwall/Discrete.html#TauCeti.le_mul_exp_of_le_add_mul_sum)). Together they make up the error-unrolling argument, and the Runge–Kutta global error of 4.3 can reuse it.

### Roadmap coverage

Layer 3 is done: all of 3.1, 3.2 and 3.3 are proved.

Layer 1 is partial. 1.1 is proved: the three notions, and the propagator, constant, scalar and semigroup families with their growth bounds and mild solutions. 1.2, the one-sided growth bound `norm_le_exp_mul_norm_of_inner_le`, is not in the index.

Layer 2 is partial. 2.2 is done, including the weight identity. Of 2.1, the definition, the recursion and `φ_k(0)` are proved. The norm-convergent series, the commutation of `X` with `φ_k(X)` and the scalar facts on ℝ are not in the index: the closed forms for `φ_1` and `φ_2`, positivity and monotonicity.

Layers 4 and 5 are untouched: the index holds no exponential Runge–Kutta step, log-SNR coefficient or DDIM step.

## The frontier

- **The second-order exponential Runge–Kutta method (4.1–4.3)** — define `expRK2Step`, prove its φ-form, the `h³` defect bound and the `O(h_max²)` global error. Every in-roadmap prerequisite is in place: the Euler stage, the defect identity, the weight identity at `k = 1`, and the discrete Grönwall machinery. The Heun comparison in its Checks needs OneStepMethodsForODEs 3.2, and the index holds no Heun method yet.
- **Log-SNR time and DDIM (5.1–5.3)** — define `α`, `σ` and `lsnrFamily`, and prove `ddimStep_eq_expEulerStep`. The error bound 5.3 then follows from 3.3 with `M = B = ω = 1`. The scalar-family results of 1.1 already cover the evolution-family and mild-solution parts of 5.1. Reading the equation as the probability flow draws on the diffusion roadmaps.
- **The one-sided growth bound (1.2)** — `‖x(t)‖ ≤ e^(ω(t − s))‖x(s)‖` when `⟪A(r)v, v⟫ ≤ ω‖v‖²`, with no bound on `‖A(r)‖`. It is self-contained, and it gives propagators growth bounds that do not depend on the operator norm.
- **The rest of 2.1** — the series `φ_k(X) = ∑ X^j/(j + k)!`, commutation with `X`, and the closed forms, positivity and monotonicity of the real φ-functions.
