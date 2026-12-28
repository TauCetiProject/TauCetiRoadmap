<!--tauceti-status:v1 {"roadmap":"KrylovMethodsAndOrthogonalPolynomials","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Lanczos vectors and matrix as the orthonormal polynomials and Jacobi matrix of μ (2.1), Ritz values (2.2), Gauss rule (2.3), J-fraction (2.4)","state":"untouched"},{"id":"Layer 3","remaining":"the residual polynomial and Gauss remainder (3.1, after Layer 2); the Hestenes–Stiefel recurrence (3.2), which needs only Layer 1","state":"untouched"},{"id":"Layer 4","remaining":"discrete lower bound, Greenbaum's theorem, outlier bound and the Chebyshev-to-heavy-ball comparison","state":"untouched"},{"id":"Layer 5","remaining":"the Kaniel–Paige–Saad bound and the Ritz residual, after Layer 2","state":"untouched"}],"readme_sha":"6d7895f054feb40915c9a4bd736c55b99aec09e48d974a5b42371593e51b36aa","roadmap":"KrylovMethodsAndOrthogonalPolynomials","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: KrylovMethodsAndOrthogonalPolynomials

This file documents the status of the KrylovMethodsAndOrthogonalPolynomials roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the spectral measure of a Hermitian matrix and a vector is defined, its moments, support and atom count are proved, and it is identified with the operator's diagonal measure. Exact termination and strict decrease of conjugate gradients follow from it. Nothing has landed for Layers 2 to 5, so none of the three main theorems (Lanczos as the Stieltjes procedure, conjugate gradients through Lanczos, the worst-case bounds) has begun.

### Named results

**Exact termination of conjugate gradients** — for positive definite `A`, the `k`-th iterate equals `A⁻¹ b` if and only if `k` is at least the number of atoms of the spectral measure of the initial residual ([`Matrix.IsCGIterate.eq_inv_mulVec_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/ConjugateGradient.html#Matrix.IsCGIterate.eq_inv_mulVec_iff)). Before that step the energy error strictly decreases at every iteration ([`Matrix.IsCGIterate.energyNorm_sub_inv_mulVec_lt_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/ConjugateGradient.html#Matrix.IsCGIterate.energyNorm_sub_inv_mulVec_lt_iff)).

**The grade formula** — the Krylov space `K_k(A, b)` has dimension `min(k, |supp μ|)`, so the grade of `b` is the number of atoms of `μ` ([`Matrix.IsHermitian.finrank_krylov`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Krylov.html#Matrix.IsHermitian.finrank_krylov)). Every later layer counts with this number.

**The moment identity** — the inner product of `p(A) b` and `q(A) b` is `∫ p q dμ` ([`Matrix.IsHermitian.pairing_vectorSpectralMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Moments.html#Matrix.IsHermitian.pairing_vectorSpectralMeasure)). This is the isometry that turns Krylov vectors into polynomials, and with it comes the spectral bound `‖p(A) b‖ ≤ M ‖b‖` when `|p| ≤ M` on the support.

**The spectral measure as a diagonal measure** — for complex Hermitian `A`, `μ` is the image under `z ↦ Re z` of the diagonal measure of `Matrix.toEuclideanCLM A` at `b` ([`Matrix.IsHermitian.vectorSpectralMeasure_eq_map_diagMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/DiagMeasure.html#Matrix.IsHermitian.vectorSpectralMeasure_eq_map_diagMeasure)). This connects the matrix picture to Tau Ceti's Borel functional calculus.

### Notable definitions and infrastructure

**The spectral measure of a matrix and a vector** — [`Matrix.IsHermitian.vectorSpectralMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Vector.html#Matrix.IsHermitian.vectorSpectralMeasure) puts mass `|c_i|²` at each eigenvalue, has total mass `‖b‖²` and integrates every function. It is the roadmap's `spectralMeasure` under another name; every Layer 1 result is stated for it, and no definition under the roadmap's name exists.

**Annihilating polynomials** — `p(A) b = 0` exactly when `p` vanishes on the support of `μ` ([`Matrix.IsHermitian.aeval_mulVec_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Krylov.html#Matrix.IsHermitian.aeval_mulVec_eq_zero_iff)), so a nonzero annihilator has degree at least the number of atoms. This is the counting argument behind exact termination, and it will be needed again for the junk values of Lanczos past the grade.

**Conjugate gradient iterates** — [`Matrix.IsCGIterate`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/ConjugateGradient.html#Matrix.IsCGIterate), the energy-norm minimiser over `x₀ + K_k(A, r₀)`, with its uniqueness, Galerkin condition and polynomial optimality. Layers 3 and 4 are stated for it.

### Roadmap coverage

Layer 1 is done: both milestones, 1.1 (moments, support, grade, spectral bound and the diagonal-measure comparison) and 1.2 (exact termination and strict decrease), are proved. Layers 2 to 5 are untouched. Searches of the tree find no Lanczos vectors or Lanczos matrix, no Hestenes–Stiefel recurrence, no discrete lower bound or Greenbaum theorem, no outlier bound, no Chebyshev-to-heavy-ball comparison and no Kaniel–Paige–Saad bound. Tau Ceti does have orthogonal polynomials of a measure with a [Gauss quadrature theorem](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/GaussQuadrature.html#TauCeti.OrthogonalPolynomials.gauss_quadrature), Chebyshev iteration and the heavy-ball method, all of which these layers draw on.

## The frontier

- **Lanczos as the Stieltjes procedure (2.1)** — define the Lanczos vectors and matrix by Gram–Schmidt on `A^j b`. Then identify them with the orthonormal polynomials and Jacobi matrix of `μ`, including the junk values past the grade. Everything it needs from Layer 1 is in place. The existing orthogonal polynomial theorems are stated for measures with infinite support, so the finite-support case needs care.
- **The Hestenes–Stiefel recurrence (3.2)** — show the classical recurrence produces the conjugate gradient iterates at every step. It depends only on Layer 1 and the conjugate gradient API, both now available, so it can proceed in parallel with Layer 2.
- **Greenbaum's worst-case theorem and the discrete lower bound (4.2, 4.1)** — both need only Layer 1 and the conjugate gradient API, not Lanczos.
- **Lanczos is Gauss quadrature (2.3)** — `b* q(A) b = ‖b‖² q(T_k)₀₀` for degree below `2k`; it follows 2.1 and the Ritz value statement 2.2.
- **Conjugate gradients through Lanczos (3.1) and Ritz value bounds (Layer 5)** — both wait on 2.1 to 2.3.
