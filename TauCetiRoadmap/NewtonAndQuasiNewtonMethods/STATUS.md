<!--tauceti-status:v1 {"roadmap":"NewtonAndQuasiNewtonMethods","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"ae8eaa1d087b435007b3601e5b9934152c8337d8046928d0b7a6ab6e9d9e302e","roadmap":"NewtonAndQuasiNewtonMethods","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: NewtonAndQuasiNewtonMethods

This file documents the status of the NewtonAndQuasiNewtonMethods roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done, and every headline theorem of the README is in the tree. Those are local quadratic convergence of Newton's method, the Newton–Kantorovich theorem, the matrix theory of BFGS and DFP, the Dennis–Moré characterization and Broyden's quadratic termination. What remains is a couple of the README's numerical checks.

### Named results

- **The Dennis–Moré characterization** — this is the Gâteaux form the roadmap asks for, over `ℝ` or `ℂ`. Let `x_(k+1) = x_k − B_k⁻¹ f(x_k)` tend to `x⋆` with `x_k ≠ x⋆`, where `f'` is continuous at `x⋆` and `f'(x⋆)` is invertible. Then the convergence is superlinear with `f(x⋆) = 0` exactly when `‖(B_k − f'(x⋆)) s_k‖ / ‖s_k‖ → 0` ([`TauCeti.superlinear_iff_dennisMore`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/DennisMore.html#TauCeti.superlinear_iff_dennisMore)). A Fréchet-derivative form is also proved ([`TauCeti.superlinear_iff_dennisMore_of_hasFDerivAt`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/DennisMore.html#TauCeti.superlinear_iff_dennisMore_of_hasFDerivAt)).
- **Broyden's quadratic termination theorem** — start from positive definite `A` and `H₀`, with nonnegative parameters. Then exact line searches with Broyden's class on `xᵀAx/2 − bᵀx` reach `A⁻¹b` within `n` steps, and if they do not reach it before step `n`, then `H_n = A⁻¹` ([`Matrix.quadraticSeq_terminates`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/Termination.html#Matrix.quadraticSeq_terminates)).
- **The Newton–Kantorovich theorem** — this is Ferreira–Svaiter's Theorem 1. Suppose `A⁻¹f'` is `L`-Lipschitz, `‖A⁻¹f(x₀)‖ ≤ b` and `2bL ≤ 1`. Then the Newton iterates stay in the Kantorovich ball and converge to the unique zero in its closure, with the error at least halving at each step ([`TauCeti.newtonSeq_kantorovich`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Kantorovich.html#TauCeti.newtonSeq_kantorovich)). Its quadratic rate and its usual form with `‖A⁻¹‖ ≤ β` are also proved ([`TauCeti.newtonSeq_kantorovich_of_lipschitzOnWith`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/Kantorovich.html#TauCeti.newtonSeq_kantorovich_of_lipschitzOnWith)).
- **Local quadratic convergence of Newton's method** — this is Ferreira's radial Lipschitz form. From within `min(κ, 2/(3K))` of a zero with invertible derivative, the iterates converge with `‖x_(k+1) − x⋆‖ ≤ K‖x_k − x⋆‖² / (2(1 − K‖x_k − x⋆‖))` ([`TauCeti.newtonSeq_local_quadratic`](https://taucetiproject.org/docs/TauCeti/Analysis/NonlinearEquations/RadialLipschitz.html#TauCeti.newtonSeq_local_quadratic)). The radius [cannot be enlarged](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/NonlinearEquations/RadialLipschitz.html#TauCeti.Examples.RadialLipschitz.not_tendsto_newtonSeq_sub_mul_mul_abs).
- **The least-change characterization of DFP** — this is due to Greenstadt and Goldfarb. For a positive definite weight `W` with `Ws = y`, the DFP update is the unique symmetric solution of `Xs = y` that is nearest to `B` in the `W⁻¹`-weighted Frobenius norm ([`Matrix.dfpUpdate_least_change`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/LeastChange.html#Matrix.dfpUpdate_least_change)).

### Notable definitions and infrastructure

- **The Newton map and Newton sequence** — the map is `x − (fderiv f x)⁻¹ f x`, and it is the identity where the derivative is not invertible. Every statement of Layers 1 and 2 is about this map. On real polynomials it [agrees with Mathlib's algebraic Newton map](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Newton/Polynomial.html#Polynomial.newtonMap_eq_newtonMap_eval) ([`TauCeti.newtonMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Newton.html#TauCeti.newtonMap)).
- **Exact line searches on a quadratic** — this is the sequence of pairs `(x_k, H_k)` advanced by an exact step and a Broyden-class update. The termination theorem is stated about it ([`Matrix.quadraticSeq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/Broyden.html#Matrix.quadraticSeq)). Its proof uses [hereditary positive definiteness for the whole class](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/PosDef.html#Matrix.broydenInvUpdate_posDef_iff).
- **The mean value inequality for directional derivatives** — this inequality turns Gâteaux derivatives into estimates along segments. It is what makes the Gâteaux form of Dennis–Moré possible ([`Convex.norm_image_sub_le_of_norm_hasLineDerivWithinAt_le'`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/LineDeriv/MeanValue.html#Convex.norm_image_sub_le_of_norm_hasLineDerivWithinAt_le')).

### Roadmap coverage

**All five layers are done.**

- **Layer 1** has the Newton map, the remainder estimate, local quadratic convergence and uniqueness. It also has the checks for affine maps, `x²`, `x² − 2` and polynomials.
- **Layer 2** has both Kantorovich radii, the theorem with halving of the error and uniqueness in the closed ball, its quadratic rate and its usual Lipschitz form.
- **Layer 3** has the four updates, the secant equations, positive definiteness, the inverses and the least-change characterization, each with its worked examples.
- **Layer 4** has the characterization. Its examples are in place: Newton's method, the secant method, the constant `B_k = 2` for `x + x²`, and a sequence on which the condition holds without `B_k → f'(x⋆)`.
- **Layer 5** has Broyden's class, `quadraticSeq` and the termination theorem. Its examples on `diag(1, 2)` and `diag(1, 3)` are in place, including the stalling parameter `−9`.

## The frontier

- **The numerical check of the quadratic rate** (2.2) — a search of the tree finds no example with `L = 1`, `b = 0.4`, `t⋆ ≈ 0.55279`. The theorem itself is proved.
- **The sharpness check of the remainder estimate** (1.2) — a search finds no example showing that the constant `1/2` cannot be improved for `g(x) = Lx²/2`. The estimate itself is proved.
- **Nothing else remains on this roadmap.** Its headline theorems and milestones are all in the tree, and further work belongs to whatever roadmap extends it.
