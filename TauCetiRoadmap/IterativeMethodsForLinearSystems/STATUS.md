<!--tauceti-status:v1 {"roadmap":"IterativeMethodsForLinearSystems","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"8098f1cfd9a3574c995256fe0c3214b8a172bfe67db71bf939df267fe45988e4","roadmap":"IterativeMethodsForLinearSystems","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: IterativeMethodsForLinearSystems

This file documents the status of the IterativeMethodsForLinearSystems roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. All five layers are proved: stationary iterations, Jacobi and SOR, Chebyshev iteration, conjugate gradients and minimal residuals. A few statements differ in form from the README, but none is weaker.

### Named results

- **The spectral radius criterion** — the powers of a complex square matrix tend to zero exactly when its spectral radius is below one. A real matrix uses the spectral radius of its complexification ([`Matrix.isTopologicallyNilpotent_iff_spectralRadius_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralPower.html#Matrix.isTopologicallyNilpotent_iff_spectralRadius_lt_one)). Together with [the convergence criterion for stationary iterations](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/StationaryIteration.html#Matrix.forall_exists_tendsto_stationaryIterate_iff), it gives the first headline.
- **The theorem of Ostrowski and Reich** — for a Hermitian positive definite matrix of size at least one and real `ω`, the SOR iterates converge to `A⁻¹ b` for every `b` and every starting vector exactly when `0 < ω < 2` ([`Matrix.forall_tendsto_sorIterate_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/OstrowskiReich.html#Matrix.forall_tendsto_sorIterate_iff)).
- **The Chebyshev min–max property on an interval** — for `0 ≤ α < β`, every real polynomial of degree at most `k` with value `1` at the origin reaches `1/T_k((β + α)/(β − α))` somewhere on `[α, β]`, and the Chebyshev residual polynomial attains this value ([`TauCeti.exists_inv_eval_T_le_abs_eval`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ShiftedResidual.html#TauCeti.exists_inv_eval_T_le_abs_eval)).
- **The conjugate gradient convergence bound** — for a Hermitian matrix with eigenvalues in `[α, β]` and `0 < α`, the energy norm of the CG error after `k` steps is at most `2((√κ − 1)/(√κ + 1))^k` times the initial error, where `κ = β/α` ([`Matrix.IsCGIterate.energyNorm_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/Chebyshev.html#Matrix.IsCGIterate.energyNorm_sub_le)). Beyond the README, the number of distinct eigenvalues is the exact worst-case step count for termination ([`Matrix.PosDef.forall_isCGIterate_eq_inv_mulVec_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/ConjugateGradient.html#Matrix.PosDef.forall_isCGIterate_eq_inv_mulVec_iff)).
- **The GMRES bound for normal matrices** — for a normal complex matrix, the `k`-th minimal residual is at most `M ‖r₀‖` whenever a normalised polynomial of degree at most `k` is bounded by `M` on the eigenvalues ([`Matrix.IsGMRESIterate.norm_sub_mulVec_le_mul_norm_sub_mulVec`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/MinimalResidual.html#Matrix.IsGMRESIterate.norm_sub_mulVec_le_mul_norm_sub_mulVec)).

### Notable definitions and infrastructure

- **Krylov spaces** ([`Matrix.krylov`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Krylov.html#Matrix.krylov)), with the dimension formula `min(k, g)` through the grade and the membership of `A⁻¹ r` once `k` reaches it. These give finite termination for both CG and GMRES.
- **The energy norm** ([`Matrix.energyNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/EnergyNorm.html#Matrix.energyNorm)), together with unique energy-orthogonal minimisers on affine subspaces. The conjugate gradient iterate is defined from it, by its minimisation property rather than by the recurrence ([`Matrix.IsCGIterate`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/ConjugateGradient.html#Matrix.IsCGIterate)).
- **The Chebyshev residual polynomial** ([`TauCeti.chebyshevResidual`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ShiftedResidual.html#TauCeti.chebyshevResidual)). Chebyshev iteration applies it to a matrix, and so does the CG bound, through polynomial optimality.

### Roadmap coverage

Layers 1 and 2 are done, including Kahan's bound and the theorem of Ostrowski and Reich. The roadmap's `tendsto_pow_…` names appear as `isTopologicallyNilpotent_…`.

Layer 3 is done. Layer 3.4 now has [Chebyshev iteration](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/Chebyshev.html#Matrix.chebyshevIterate) and [its `1/T_k(μ)` error bound](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/Chebyshev.html#Matrix.IsHermitian.energyNorm_chebyshevIterate_sub_le) in both norms.

Layer 4 is done. The previous report missed most of it, since existence and uniqueness, [the Galerkin characterisation](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/ConjugateGradient.html#Matrix.isCGIterate_iff), [orthogonal residuals](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/ConjugateGradient.html#Matrix.star_residual_dotProduct_residual_eq_zero), [conjugate steps](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/ConjugateGradient.html#Matrix.star_step_dotProduct_mulVec_step_eq_zero) and [termination at the grade](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/ConjugateGradient.html#Matrix.IsCGIterate.eq_of_finrank_le) were already in the tree. The convergence bound has now been added. Polynomial optimality (4.4) is split into a polynomial form and an inequality, and both assume invertibility.

Layer 5 is done. It has existence for every square matrix, polynomial optimality, the bound for normal matrices and [finite termination for invertible `A`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/MinimalResidual.html#Matrix.IsGMRESIterate.mulVec_eq_of_finrank_le).

## The frontier

- **No roadmap target remains** — every milestone from 1.1 to 5.3 is proved. Some names differ from the README: 5.2 is stated as a residual inequality under the name `norm_sub_mulVec_le_mul_norm_sub_mulVec`, not `energyNorm_one_residual_le`.
- **GMRES beyond normal matrices** — this is outside the roadmap's scope, but the tree already has [a condition-number bound for diagonalizable matrices](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/MinimalResidual/NonnormalBounds.html#Matrix.IsGMRESIterate.energyNorm_one_residual_le_conditionNumber) and [Elman's field-of-values bound](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/MinimalResidual/NonnormalBounds.html#Matrix.IsGMRESIterate.energyNorm_one_residual_le_of_fieldOfValues).
- **A rate for preconditioned conjugate gradients** — this is also outside the roadmap. Preconditioned CG iterates exist in the tree, and [they reduce to ordinary CG on the transformed system](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/PreconditionedConjugateGradient.html#Matrix.isPCGIterate_iff_isCGIterate). A search found no convergence bound for them in terms of the spectrum of `M⁻¹ A`. That bound would follow from the CG bound above.
