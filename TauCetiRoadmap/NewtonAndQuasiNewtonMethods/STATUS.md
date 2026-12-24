<!--tauceti-status:v1 {"roadmap":"NewtonAndQuasiNewtonMethods","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"superlinear_iff_dennisMore: the Dennis–Moré characterization of superlinear convergence (4.1)","state":"untouched"},{"id":"Layer 5","remaining":"quadraticSeq_terminates: termination in at most n steps with H_n = A⁻¹ (5.2)","state":"partial"}],"readme_sha":"ae8eaa1d087b435007b3601e5b9934152c8337d8046928d0b7a6ab6e9d9e302e","roadmap":"NewtonAndQuasiNewtonMethods","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: NewtonAndQuasiNewtonMethods

This file documents the status of the NewtonAndQuasiNewtonMethods roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the five layers are done. Local convergence of Newton's method (Layer 1), the Newton–Kantorovich theorem with its quadratic rate (Layer 2), and the matrix theory of the BFGS and DFP updates through the least-change characterization (Layer 3) are all in the tree. Layer 5 has its definitions but not Broyden's termination theorem. The Dennis–Moré characterization (Layer 4) has not begun.

### Named results

- **The Newton–Kantorovich theorem** — this is Ferreira–Svaiter's Theorem 1. If `A = f'(x₀)` is invertible, `A⁻¹f'` is `L`-Lipschitz on `C`, `‖A⁻¹f(x₀)‖ ≤ b` and `2bL ≤ 1`, the Newton iterates from `x₀` converge to a zero of `f` in the ball whose radius is the smaller root of `Lt²/2 − t + b` ([`TauCeti.newtonSeq_kantorovich`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Kantorovich.html#TauCeti.newtonSeq_kantorovich)). Its quadratic-rate form for `2bL < 1` is Ferreira–Svaiter's inequality (4) ([`TauCeti.newtonSeq_kantorovich_quadratic`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Kantorovich.html#TauCeti.newtonSeq_kantorovich_quadratic)).
- **Local quadratic convergence of Newton's method** — this is Ferreira's radial Lipschitz form. At a zero with invertible derivative, the iterates from within `min(κ, 2/(3K))` stay in that ball, converge, and satisfy `‖x_(k+1) − x⋆‖ ≤ K‖x_k − x⋆‖² / (2(1 − K‖x_k − x⋆‖))` ([`TauCeti.newtonSeq_local_quadratic`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/RadialLipschitz.html#TauCeti.newtonSeq_local_quadratic)). The zero is the only one within `min(κ, 2/K)` ([`TauCeti.eq_of_mem_ball_of_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/RadialLipschitz.html#TauCeti.eq_of_mem_ball_of_eq_zero)).
- **The least-change characterization of DFP** — this is due to Greenstadt and Goldfarb. For a positive definite weight `W` with `Ws = y`, the DFP update of a symmetric `B` is the unique symmetric solution of `Xs = y` minimizing `trace(W⁻¹(X − B)W⁻¹(X − B))` ([`Matrix.dfpUpdate_least_change`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/LeastChange.html#Matrix.dfpUpdate_least_change)). The dual statement for the inverse BFGS update is also proved ([`Matrix.bfgsInvUpdate_least_change`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/LeastChange.html#Matrix.bfgsInvUpdate_least_change)).
- **Hereditary positive definiteness of BFGS and DFP** — a positive definite matrix stays positive definite under either update exactly when `sᵀy > 0`. This is proved in the direct and the inverse forms ([`Matrix.bfgsUpdate_posDef_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/PosDef.html#Matrix.bfgsUpdate_posDef_iff), [`Matrix.dfpUpdate_posDef_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/PosDef.html#Matrix.dfpUpdate_posDef_iff)).

### Notable definitions and infrastructure

- **The Newton map and Newton sequence** — the map is `x − (fderiv f x)⁻¹ f x`, and it is the identity where the derivative is not invertible. Its iterates are what every Layer 1 and Layer 2 statement is about ([`TauCeti.newtonMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Newton.html#TauCeti.newtonMap), [`TauCeti.newtonSeq`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Newton.html#TauCeti.newtonSeq)).
- **The Kantorovich radii** — these are the two roots of the scalar majorant, with its factorization and the fact that no zero lies strictly between them. That fact is what gives uniqueness in the larger ball ([`TauCeti.kantorovichRadius`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Kantorovich.html#TauCeti.kantorovichRadius), [`TauCeti.mem_closedBall_kantorovichRadius_of_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Kantorovich.html#TauCeti.mem_closedBall_kantorovichRadius_of_eq_zero)).
- **Exact line searches on a quadratic** — this is the sequence of pairs `(x_k, H_k)`, each advanced by an exact step and an update from Broyden's class. The termination theorem is stated about this sequence ([`Matrix.quadraticSeq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/Broyden.html#Matrix.quadraticSeq)).

### Roadmap coverage

**Layers 1, 2 and 3 are done.**

- **Layer 1** has the Newton map, the quadratic remainder estimate, local quadratic convergence and uniqueness.
- **Layer 2** has both Kantorovich radii, the theorem (2.1) and its quadratic rate (2.2). Its examples are in place: the scalar majorant at `2bL = 1` and `2bL > 1`, and the map on `ℝ²`. No example was found for the `2bL < 1` case with `L = 1`, `b = 0.4`. Only each theorem's first docstring sentence was available, so the full list of conclusions (halving of the error, uniqueness in the larger ball) has not been checked against the statements.
- **Layer 3** has the four updates, the secant equations, duality, symmetry, positive definiteness, the inverse formulas ([`Matrix.inv_bfgsUpdate`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/Inverse.html#Matrix.inv_bfgsUpdate)), and now the least-change characterization of 3.4.

**Layer 5 is partial.** Broyden's class and `quadraticSeq` (5.1) are in place. A search for a termination theorem about `quadraticSeq` finds nothing. Finite termination of conjugate gradients exists, which is a different statement.

**Layer 4 is untouched.** A search finds no Dennis–Moré characterization.

## The frontier

- **Quadratic termination for Broyden's class** (5.2) — every prerequisite from Layers 3 and 5.1 is in the tree. What remains is the induction: positive definiteness of `H_k`, `A`-conjugacy of the steps and the inherited secant relations `H_k y_j = s_j`. Together they give `x_l = A⁻¹b` for some `l ≤ n`, and `H_n = A⁻¹` when no earlier iterate hits the minimizer.
- **The Dennis–Moré characterization** (4.1) — the statement is that `x_(k+1) = x_k − B_k⁻¹ f(x_k)` converges superlinearly with `f(x⋆) = 0` if and only if `‖(B_k − f'(x⋆)) s_k‖ / ‖s_k‖ → 0`. Nothing has landed, and it depends on no other layer. The tree's [superlinear convergence of Newton's method](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Superlinear.html#TauCeti.newtonSeq_superlinear) is a separate result, not this characterization.
