<!--tauceti-status:v1 {"roadmap":"ParabolicAndSpectralGalerkinMethods","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"strong-solution predicate, semidiscrete error and decay bounds, and the θ-scheme (backward Euler, Crank–Nicolson)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"scalar nodal superconvergence, the step for a self-adjoint operator (4.2), and the error estimates of 4.3","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"00d9a9c8c0e11725edfb7c05f19f9886b392c0c1f2448ed0cb5caeb1e584941f","roadmap":"ParabolicAndSpectralGalerkinMethods","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: ParabolicAndSpectralGalerkinMethods

This file documents the status of the ParabolicAndSpectralGalerkinMethods roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started on the time-discretization half and nowhere else. The scalar discontinuous Galerkin step (Layer 4.1) is complete except for nodal superconvergence. Layer 1 has its projections and the existence of the semidiscrete solution, but none of its error bounds yet. The heat-equation layers (2–3) and the whole spectral half (Layers 5–7) have not begun.

### Named results

- **The dG(1) step is a Padé approximant**: [`eval_one_of_isDGHeatStep_two`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/DiscontinuousTimeStep.html#TauCeti.eval_one_of_isDGHeatStep_two). With linear polynomials in time, the end value of the step for `u' + zu = 0` is `(1 - z/3) / (1 + 2z/3 + z²/6)`, the subdiagonal (2, 1) Padé approximant of `e^{-z}` (Thomée, p. 206).
- **Stability of the discontinuous Galerkin step**: [`abs_eval_one_le_of_isDGHeatStep`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/DiscontinuousTimeStep.html#TauCeti.abs_eval_one_le_of_isDGHeatStep). For every degree and every `z ≥ 0` the step satisfies `|U(1)| ≤ 1`. The proof uses the [energy identity](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/DiscontinuousTimeStep.html#TauCeti.sq_eval_one_add_sq_eval_zero_of_isDGHeatStep), which also gives [unique solvability](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/DiscontinuousTimeStep.html#TauCeti.existsUnique_isDGHeatStep).
- **Existence and uniqueness of the semidiscrete solution**: [`exists_isSemidiscreteSolution_uniqueOn`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Galerkin/Semidiscrete.html#TauCeti.PDE.exists_isSemidiscreteSolution_uniqueOn). Suppose the trial space is finite-dimensional, the pivot map is injective on it, and the load is continuous. Then each initial value has a solution, and it is unique on nonnegative time.
- **Existence and uniqueness of the Ritz projection**: [`existsUnique_isRitzProjection`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/Projection.html#TauCeti.existsUnique_isRitzProjection). This holds for a form that is nondegenerate on a finite-dimensional trial space, with a [positive-form version](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/Projection.html#TauCeti.existsUnique_isRitzProjection_of_pos). Symmetry is not assumed.
- **Stability of the pivot projection**: [`norm_le_of_isPivotProjection`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/Projection.html#TauCeti.norm_le_of_isPivotProjection). The discrete `L²` projection does not increase the norm, `‖ι p‖ ≤ ‖g‖`. It [exists uniquely](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/Projection.html#TauCeti.existsUnique_isPivotProjection) when the pivot map is injective on the trial space.

### Notable definitions and infrastructure

- [`IsSemidiscreteSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Galerkin/Semidiscrete.html#TauCeti.PDE.IsSemidiscreteSolution) is the predicate form of the spatially semidiscrete problem. Its solutions are closed under sums, differences and scalar multiples, matched with the forcing, so the error splitting `θ + ρ` needed for Layer 1.2 can be done directly on it.
- [`dgHeatForm`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/DiscontinuousTimeStep.html#TauCeti.dgHeatForm) is the upwind bilinear form of the scalar step, together with its [energy identity](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/DiscontinuousTimeStep.html#TauCeti.dgHeatForm_self) and nondegeneracy for `z ≥ 0`. It is the tool the superconvergence and operator-valued steps will reuse.
- The [Galerkin existence theorem](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Galerkin/Basic.html#TauCeti.PDE.existsUnique_galerkinSolution) gives a unique global `C¹` solution of the projected parabolic equation. It rests on the [invertibility of the Gram map](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/GelfandTriple.html#ContinuousLinearMap.isInvertible_gelfandDual_comp) for an injective pivot map, which turns the tested equation into an affine ODE in trial coordinates.

### Roadmap coverage

Layer 1 is partial. In 1.1, both projections, their uniqueness and pivot stability are done. In 1.2, the semidiscrete solution and its existence and uniqueness are done, but `IsStrongSolution`, the error bound in terms of the Ritz defect and the decay bound are not. 1.3, the θ-scheme, is untouched. Layer 4 is partial. 4.1 is done except nodal superconvergence, while 4.2 (the step for a self-adjoint operator) and 4.3 (global and nodal error estimates) are untouched. Layers 2, 3, 5, 6 and 7 are untouched.

## The frontier

- **Semidiscrete error bound** (`semidiscrete_error_le`, then `semidiscrete_error_le_exp`). Bound `‖ι(uh t - u t)‖` by the initial error, the Ritz defect and the integral of the Ritz defect of `u'`. This needs a strong-solution predicate, then the energy argument for `θ = uh - Ru`. The projections and the semidiscrete predicate it uses are in place.
- **Scalar nodal superconvergence** (`exists_dgHeatStep_error_le_pow`). Show `|U(1) - e^{-z}| ≤ C z^{2q}` for `0 ≤ z ≤ 1`, either by Thomée's duality argument or by identifying `U(1)` as the `(q, q - 1)` Padé approximant. Only the `q = 2` case of that identification exists.
- **The θ-scheme** (Layer 1.3). This needs a definition, unique solvability, and the backward Euler and Crank–Nicolson bounds. Unique solvability follows from the positivity of `‖ι χ‖² + kθ a(χ, χ)`, and the error bounds reuse the Layer 1.2 splitting.
- **The dG step for a self-adjoint operator** (Layer 4.2). It reduces to the scalar step on eigenvectors (`isDGStep_of_isDGHeatStep`), and it is the gateway to the Layer 4.3 error estimates.
- **Bernstein's inequality in `L²`** (`bernstein_fourierPoly`). This is the natural entry point to the spectral half: it needs only Parseval's identity and depends on none of Layers 1–4.
