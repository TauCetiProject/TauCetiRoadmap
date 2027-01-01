<!--tauceti-status:v1 {"roadmap":"NewtonAndQuasiNewtonMethods","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"only the README check that g(x) = Lx²/2 attains the constant 1/2 of the remainder estimate","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"edd46a8b6ee9e9c26a287a5ecdafc49516c3d361c650d161e586c7f760ee6db3","roadmap":"NewtonAndQuasiNewtonMethods","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: NewtonAndQuasiNewtonMethods

This file documents the status of the NewtonAndQuasiNewtonMethods roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done, and every headline theorem of the README is in the tree: local quadratic convergence of Newton's method, the Newton–Kantorovich theorem, the matrix theory of BFGS and DFP, the Dennis–Moré characterization and Broyden's quadratic termination. One small check from the README is still missing: the sharpness of the constant in the quadratic remainder estimate.

### Named results

- **The Dennis–Moré characterization** — this is the Gâteaux form the roadmap asks for. Let `x_(k+1) = x_k − B_k⁻¹ f(x_k)` tend to `x⋆` with `x_k ≠ x⋆`, where `f'` is continuous at `x⋆` and `f'(x⋆)` is invertible. The convergence is then superlinear with `f(x⋆) = 0` exactly when `‖(B_k − f'(x⋆)) s_k‖ / ‖s_k‖ → 0` ([`TauCeti.superlinear_iff_dennisMore`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/DennisMore.html#TauCeti.superlinear_iff_dennisMore)).
- **Broyden's quadratic termination theorem** — start from positive definite `A` and `H₀`, and take nonnegative parameters. Exact line searches with Broyden's class on `xᵀAx/2 − bᵀx` then reach `A⁻¹b` within `n` steps, and if they do not reach it before step `n`, then `H_n = A⁻¹` ([`Matrix.quadraticSeq_terminates`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/Termination.html#Matrix.quadraticSeq_terminates)).
- **The Newton–Kantorovich theorem** — this is Ferreira–Svaiter's Theorem 1. Suppose `A⁻¹f'` is `L`-Lipschitz, `‖A⁻¹f(x₀)‖ ≤ b` and `2bL ≤ 1`. Then the Newton iterates stay in the Kantorovich ball and converge to the unique zero in its closure, and the error at least halves at each step ([`TauCeti.newtonSeq_kantorovich`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Kantorovich.html#TauCeti.newtonSeq_kantorovich)). Its quadratic rate is proved too, and the rate's constant `L/(2√(1 − 2bL))` [cannot be lowered](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/NonlinearEquations/Kantorovich.html#TauCeti.Examples.Kantorovich.tendsto_kantorovichRadius_sub_newtonSeq_majorant_div_sq), as the scalar majorant shows.
- **Local quadratic convergence of Newton's method** — this is Ferreira's radial Lipschitz form. From within `min(κ, 2/(3K))` of a zero with invertible derivative, the iterates converge with `‖x_(k+1) − x⋆‖ ≤ K‖x_k − x⋆‖² / (2(1 − K‖x_k − x⋆‖))` ([`TauCeti.newtonSeq_local_quadratic`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/RadialLipschitz.html#TauCeti.newtonSeq_local_quadratic)). The radius [cannot be enlarged](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/NonlinearEquations/RadialLipschitz.html#TauCeti.Examples.RadialLipschitz.not_tendsto_newtonSeq_sub_mul_mul_abs).
- **The least-change characterization of DFP** — this is due to Greenstadt and Goldfarb. For a positive definite weight `W` with `Ws = y`, the DFP update is the unique symmetric solution of `Xs = y` nearest to `B` in the `W⁻¹`-weighted Frobenius norm ([`Matrix.dfpUpdate_least_change`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/LeastChange.html#Matrix.dfpUpdate_least_change)).

### Notable definitions and infrastructure

- **The Newton map and Newton sequence** — the map is `x − (fderiv f x)⁻¹ f x`, and it is the identity where the derivative is not invertible. On real polynomials it [agrees with Mathlib's algebraic Newton map](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Newton/Polynomial.html#Polynomial.newtonMap_eq_newtonMap_eval) ([`TauCeti.newtonMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Newton.html#TauCeti.newtonMap)).
- **Exact line searches on a quadratic** — the sequence of pairs `(x_k, H_k)` advanced by an exact step and a Broyden-class update. The termination theorem is stated about it ([`Matrix.quadraticSeq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/Broyden.html#Matrix.quadraticSeq)), and its proof uses [hereditary positive definiteness for the whole class](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/PosDef.html#Matrix.broydenInvUpdate_posDef_iff).
- **The mean value inequality for directional derivatives** — it turns Gâteaux derivatives into estimates along segments, and it is what makes the Gâteaux form of Dennis–Moré possible ([`Convex.norm_image_sub_le_of_norm_hasLineDerivWithinAt_le'`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/LineDeriv/MeanValue.html#Convex.norm_image_sub_le_of_norm_hasLineDerivWithinAt_le')).

### Roadmap coverage

**All five layers are done.**

- **Layer 1** has the Newton map, the [quadratic remainder estimate on a convex set](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/MeanValue/Quadratic.html#Convex.norm_image_sub_sub_le_of_lipschitzOnWith), local quadratic convergence and uniqueness. It also has the checks for affine maps, `x²`, `x² − 2`, polynomials and the radius `2/(3K)`. A search of the tree finds no check that the remainder's constant `1/2` is attained by `Lx²/2`.
- **Layer 2** has both Kantorovich radii, the theorem with halving of the error and uniqueness in the closed ball, its quadratic rate and its usual Lipschitz form. Every check is in place: `2bL = 1`, `2bL > 1`, the map on `ℝ²`, and now the numerical check at `L = 1`, `b = 2/5` with the sharpness of the quadratic constant.
- **Layer 3** has the four updates, the secant equations, positive definiteness, the inverses and the least-change characterization, each with its worked examples.
- **Layer 4** has the characterization and its examples, among them Newton's method, the secant method and the constant `B_k = 2` for `x + x²`.
- **Layer 5** has Broyden's class, `quadraticSeq` and the termination theorem, with its examples on `diag(1, 2)` and `diag(1, 3)`, including the stalling parameter `−9`.

## The frontier

- **The sharpness check of the remainder estimate** (1.2) — for `g(x) = Lx²/2` the remainder equals `L(y − x)²/2`, so the constant `1/2` cannot be lowered. A search of the tree finds no such example. The estimate itself is proved.
- **Nothing else remains on this roadmap.** Further work belongs to whatever roadmap extends it.
