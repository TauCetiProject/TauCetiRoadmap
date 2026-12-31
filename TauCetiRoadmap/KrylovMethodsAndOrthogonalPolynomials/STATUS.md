<!--tauceti-status:v1 {"roadmap":"KrylovMethodsAndOrthogonalPolynomials","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the finite J-fraction (2.4): Σ w_i/(z − θ_i) = μ(ℝ) F_k(z), and at k = g the Stieltjes transform of μ","state":"partial"},{"id":"Layer 3","remaining":"3.1: the residual as monic μ k normalised at 0, the energy error as the Gauss remainder for 1/λ, and the iterate x₀ + ‖r₀‖ Q_k T_k⁻¹ e₀","state":"partial"},{"id":"Layer 4","remaining":"the discrete lower bound and Chebyshev case (4.1), Greenbaum's theorem (4.2), and the three-term Chebyshev recurrence with its heavy-ball limit (4.4)","state":"partial"},{"id":"Layer 5","remaining":"Kaniel–Paige–Saad for the largest Ritz value (5.1); only the smallest-Ritz-value version is in the tree","state":"partial"}],"readme_sha":"6d7895f054feb40915c9a4bd736c55b99aec09e48d974a5b42371593e51b36aa","roadmap":"KrylovMethodsAndOrthogonalPolynomials","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: KrylovMethodsAndOrthogonalPolynomials

This file documents the status of the KrylovMethodsAndOrthogonalPolynomials roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 2 is done except for the finite J-fraction (2.4), so the first main theorem is proved: Lanczos is the Stieltjes procedure of the spectral measure and computes its Gauss rule. Layers 3 to 5 are each partial. Conjugate gradients through Lanczos, the worst-case lower bounds and Greenbaum's theorem have not begun.

### Named results

**Lanczos is the Stieltjes procedure** — for Hermitian `A`, the Lanczos vectors are the orthonormal polynomials of the spectral measure `μ` applied to `b`, at every index ([`Matrix.IsHermitian.lanczosVec_eq_aeval_orthonormal_mulVec`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Lanczos.html#Matrix.IsHermitian.lanczosVec_eq_aeval_orthonormal_mulVec)). The Lanczos matrix is the Jacobi matrix of `μ` ([`Matrix.IsHermitian.lanczosMatrix_eq_map_orthonormalJacobiMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Lanczos.html#Matrix.IsHermitian.lanczosMatrix_eq_map_orthonormalJacobiMatrix)), and up to the grade its eigenvalues are the zeros of the monic orthogonal polynomials ([`Matrix.IsHermitian.roots_charpoly_lanczosMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Lanczos.html#Matrix.IsHermitian.roots_charpoly_lanczosMatrix)).

**Lanczos is Gauss quadrature** — for `k` up to the grade and `q` of degree below `2k`, `b* q(A) b = Σ w_i q(θ_i)`, where the nodes are the Ritz values and the weights are positive Christoffel numbers ([`Matrix.IsHermitian.star_dotProduct_aeval_mulVec_eq_sum_christoffelNumber`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Lanczos/GaussQuadrature.html#Matrix.IsHermitian.star_dotProduct_aeval_mulVec_eq_sum_christoffelNumber)). At the grade the Gauss measure is `μ` itself.

**The Hestenes–Stiefel recurrence computes conjugate gradients** — for positive definite `A`, the classical recurrence produces the conjugate gradient iterate at every step, including past the solution ([`Matrix.isCGIterate_fst_hsIterate`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/HestenesStiefel.html#Matrix.isCGIterate_fst_hsIterate)). Its step sizes are positive exactly below the grade.

**Exact termination of conjugate gradients** — the `k`-th iterate is `A⁻¹ b` exactly when `k` is at least the number of atoms of the spectral measure of the initial residual ([`Matrix.IsCGIterate.eq_inv_mulVec_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/ConjugateGradient.html#Matrix.IsCGIterate.eq_inv_mulVec_iff)).

**Conjugate gradients with outlying eigenvalues** — eigenvalues outside `[a, c]` each cost one step of the Chebyshev rate for `[a, c]` ([`Matrix.IsCGIterate.energyNorm_sub_le_of_outliers`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/Chebyshev.html#Matrix.IsCGIterate.energyNorm_sub_le_of_outliers)).

### Notable definitions and infrastructure

**The spectral measure of a matrix and a vector** — [`Matrix.IsHermitian.vectorSpectralMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Vector.html#Matrix.IsHermitian.vectorSpectralMeasure) is the roadmap's `spectralMeasure` under another name. With the moment identity ([`Matrix.IsHermitian.pairing_vectorSpectralMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Moments.html#Matrix.IsHermitian.pairing_vectorSpectralMeasure)), it turns Krylov vectors into polynomials.

**Orthogonal polynomials of a finitely supported measure** — the library's zeros, recurrence and Gauss quadrature theorems were originally stated for infinite supports. They now have versions for measures whose support has at least `n` points: real simple zeros, the finite three-term recurrence, positive Christoffel numbers and exactness of the rule ([`TauCeti.OrthogonalPolynomials.integral_eq_sum_christoffelNumber_of_le_encard`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/GaussQuadrature.html#TauCeti.OrthogonalPolynomials.integral_eq_sum_christoffelNumber_of_le_encard)).

**Lanczos quadrature in matrix form** — `b* q(A) b` is read off the first diagonal entry of `q(T_k)` for degree below `2k` ([`Matrix.IsHermitian.star_dotProduct_aeval_mulVec_eq_lanczosMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Lanczos/Quadrature.html#Matrix.IsHermitian.star_dotProduct_aeval_mulVec_eq_lanczosMatrix)).

### Roadmap coverage

- **Layer 1** is done.
- **Layer 2:** 2.1 to 2.3 are done: the Lanczos vectors, relation and matrix, the Ritz values strictly inside the hull of the support, and the Gauss rule. The finite J-fraction identity (2.4) is still missing. The general [`TauCeti.jFraction`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/JFraction.html#TauCeti.jFraction) and its convergents exist, but nothing links them to the Christoffel numbers of `μ`.
- **Layer 3:** the Hestenes–Stiefel recurrence (3.2) is done. The residual-polynomial and Gauss-remainder reading of conjugate gradients (3.1) is still missing.
- **Layer 4:** the outlier bound (4.3) and the heavy-ball half of 4.4 are done. That half shows that a single quadratic attains Polyak's bound and that no dimension-independent rate beats it ([`TauCeti.le_of_heavyBall_quadratic_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/HeavyBall.html#TauCeti.le_of_heavyBall_quadratic_bound)). The discrete lower bound (4.1), Greenbaum's theorem (4.2) and the three-term Chebyshev recurrence with its limit (4.4) are still missing.
- **Layer 5:** the Ritz residual and Kato–Temple enclosure (5.2) are done. Kaniel–Paige–Saad (5.1) exists only for the smallest Ritz value ([`Matrix.IsHermitian.exists_eigenvalue_lanczosMatrix_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/RitzValue.html#Matrix.IsHermitian.exists_eigenvalue_lanczosMatrix_le)), not in the roadmap's form for the largest one.

## The frontier

- **Conjugate gradients through Lanczos (3.1)** — show that the `k`-th residual is `monic μ k` applied to `r₀` and normalised at `0`. Then show that the squared energy error is the Gauss remainder for `1/λ`, and that the iterate is `x₀ + ‖r₀‖ Q_k T_k⁻¹ e₀`. Everything it needs from Layer 2 is now proved.
- **The discrete lower bound and its Chebyshev case (4.1)** — the explicit worst-case initial vector on `k + 1` points, and the Chebyshev instance showing that the `2 q^k` bound is sharp within a factor 2. It needs only Layer 1 and the conjugate gradient API.
- **Greenbaum's worst-case theorem (4.2)** — the largest error ratio is the least maximum of `|p|` on the spectrum. The README's route goes through Sion's minimax theorem.
- **Kaniel–Paige–Saad for the largest Ritz value (5.1)** — state it through `zeros μ (k + 1) (Fin.last k)` with a possibly multiple `λ₁`. The smallest-value version already in the tree, applied to `−A`, may give most of it.
- **The finite J-fraction (2.4) and the Chebyshev three-term recurrence (4.4)** — the J-fraction convergents and the Chebyshev iterates exist. What remains are the identities connecting them to `μ` and to the heavy-ball parameters.
