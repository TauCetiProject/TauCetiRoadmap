<!--tauceti-status:v1 {"roadmap":"ExponentialIntegrators","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"evolution families, growth bounds and mild solutions (1.1) and the one-sided growth bound (1.2)","state":"untouched"},{"id":"Layer 2","remaining":"the weight identity h·phi(k+1)(hA), the power series, commutation with X, and the scalar facts on ℝ","state":"partial"},{"id":"Layer 3","remaining":"the exponential Euler step, its defect bound and its global error bound","state":"untouched"},{"id":"Layer 4","remaining":"the second-order exponential Runge–Kutta step, defect and global error","state":"untouched"},{"id":"Layer 5","remaining":"log-SNR coefficients and family, DDIM as exponential Euler, and the DDIM error bound","state":"untouched"}],"readme_sha":"f6a7402693e7be6c369093ccae53a4117714917d463f13bd09a06ba24f9830c1","roadmap":"ExponentialIntegrators","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: ExponentialIntegrators

This file documents the status of the ExponentialIntegrators roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 2, the φ-functions, has begun, and it is partial: the definition, the recursion, the value at zero and the norm bound are in, but the weight identity that links φ-functions to the methods is not. Evolution families (Layer 1), both exponential methods (Layers 3 and 4) and the DDIM layer (Layer 5) are untouched.

### Named results

- **The growth-rate bound for φ-functions** — if `‖exp(sX)‖ ≤ M e^(ωs)` along the segment from 0 to `X` in a complete normed algebra, then `‖φ_(k+1)(X)‖ ≤ M φ_(k+1)(ω)`, the scalar φ-function at the growth rate. This is Hochbruck–Ostermann's Lemma 2.4 with an explicit constant, and it is the estimate through which the later error bounds avoid the norm of the linear part ([`norm_phi_succ_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/Phi.html#TauCeti.ExponentialIntegrators.norm_phi_succ_le); the factorial corollary is [`norm_phi_succ_le_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/Phi.html#TauCeti.ExponentialIntegrators.norm_phi_succ_le_exp)).
- **The φ-recursion** — `φ_k(X) = 1/k! + X φ_(k+1)(X)` in a complete real normed algebra, with no invertibility of `X` assumed (`phi_eq_inv_factorial_smul_one_add_mul`).

### Notable definitions and infrastructure

- **The φ-functions** `phi k`, with `φ_0` the exponential and `φ_(k+1)(X) = ∫₀¹ θ^k/k! · exp((1 − θ)X) dθ`, on any normed real algebra. Together with the value [`φ_k(0) = 1/k!`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ExponentialIntegrators/Phi.html#TauCeti.ExponentialIntegrators.phi_apply_zero), this is the vocabulary in which the exponential Euler and second-order steps are written for a constant linear part.

### Roadmap coverage

Layer 2 is partial. Of 2.1, the definition, the recursion and `φ_k(0)` are proved. The norm-convergent series, the commutation of `X` with `φ_k(X)`, and the scalar facts on ℝ (closed forms for `φ_1` and `φ_2`, positivity, monotonicity, the factorial bound) are not established here. Of 2.2, the norm bound is proved. The weight identity `∫ ((r − t)/h)^k/k! · exp((t + h − r)A) dr = h φ_(k+1)(hA)` is not. Layers 1, 3, 4 and 5 are untouched. No evolution families, mild solutions, one-sided growth bound, exponential Euler or Runge–Kutta steps, log-SNR coefficients or DDIM statements have landed.

## The frontier

- **The weights of the methods (2.2)** — prove that the weight integrals of the methods equal `h φ_1(hA)` and `h φ_2(hA)` by the substitution `r = t + θh`. This needs only what Layer 2 already has, and it is what Layers 3 and 4 use to identify their steps for constant `A`.
- **The rest of 2.1** — the series `φ_k(X) = ∑ X^j/(j + k)!`, commutation with `X`, and the scalar facts on ℝ, which supply the positivity and monotonicity of the real φ-functions that appear in the bound above.
- **Evolution families and mild solutions (1.1)** — define `IsEvolutionFamily`, `HasGrowthBound` and `IsMildSolutionOn`, and connect them to Tau Ceti's semigroups and `exp((t − s)A)`. Everything in Layers 3–5 is stated in these terms. The time-dependent case also waits on the propagator of DiracScatteringAndNonlinearFourierTransform 1.3.
- **The one-sided growth bound (1.2)** — `‖x(t)‖ ≤ e^(ω(t − s))‖x(s)‖` when `⟪A(r)v, v⟫ ≤ ω‖v‖²`. It is self-contained apart from Mathlib's slope comparison and can proceed independently.
- **Exponential Euler convergence (3.1–3.3)** — the step, the defect bound `B M M₂ e^(ωh) h²/2` and the global error bound. These need 1.1 and the weight identity, and they are the gateway to Layer 4 and to DDIM in Layer 5.
