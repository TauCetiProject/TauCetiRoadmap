<!--tauceti-status:v1 {"roadmap":"KrylovSubspaceMethodsAndOptimalRelaxation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Arnoldi basis and relation, the least-residual Arnoldi polynomial, uniqueness up to phases, and Kaniel–Paige–Saad for the smallest Ritz value","state":"untouched"},{"id":"Layer 2","remaining":"Householder bidiagonalization and the Golub–Reinsch step as a shifted QR step","state":"untouched"},{"id":"Layer 3","remaining":"§3.2: deleting off-diagonal entries of an M-matrix (block Jacobi and Gauss–Seidel) gives a convergent regular splitting","state":"partial"},{"id":"Layer 4","remaining":"§4.3 Young's formula for the SOR spectral radius and §4.4 the optimal relaxation parameter","state":"partial"},{"id":"Layer 5","remaining":"GMRES via the Arnoldi relation, the eigenvector-condition and field-of-values bounds, and Greenbaum–Pták–Strakoš","state":"untouched"},{"id":"Layer 6","remaining":"preconditioned CG iterates, the recurrence and its change of variables, and the pencil convergence bound","state":"untouched"}],"readme_sha":"013337e05d600836f8f3aaa599f39078f910efa35f89e5f1781370bc9738416b","roadmap":"KrylovSubspaceMethodsAndOptimalRelaxation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: KrylovSubspaceMethodsAndOptimalRelaxation

This file documents the status of the KrylovSubspaceMethodsAndOptimalRelaxation roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the stationary-iteration half has started. Young's eigenvalue relation for SOR and the weak regular splitting criterion are proved. Young's formula, the optimal relaxation parameter and the M-matrix deletion theorem are still open. The four Krylov layers have not begun: Arnoldi, Golub–Kahan, GMRES and preconditioned conjugate gradients.

### Named results

- **Young's relation** — [`Matrix.IsConsistentlyOrdered.mem_spectrum_sorMatrix_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/ConsistentlyOrdered.html#Matrix.IsConsistentlyOrdered.mem_spectrum_sorMatrix_iff). For a consistently ordered matrix with nonzero diagonal and ω ≠ 0, a nonzero λ is an eigenvalue of the SOR matrix exactly when (λ + ω − 1)² = λω²μ² for an eigenvalue μ of the Jacobi matrix. It is stated over any algebraically closed field, not just ℂ. [A companion](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/ConsistentlyOrdered.html#Matrix.IsConsistentlyOrdered.mem_spectrum_sorMatrix_iff_of_isSquare) holds over any field when λ is a square.
- **Symmetry of the Jacobi spectrum** — [`Matrix.IsConsistentlyOrdered.neg_mem_spectrum_jacobiMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/ConsistentlyOrdered.html#Matrix.IsConsistentlyOrdered.neg_mem_spectrum_jacobiMatrix). For a consistently ordered matrix, −μ is a Jacobi eigenvalue whenever μ is.
- **Varga's criterion for consistent ordering** — [`Matrix.isConsistentlyOrdered_of_levels`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/ConsistentlyOrdered.html#Matrix.isConsistentlyOrdered_of_levels). Levels that rise by one along every nonzero off-diagonal entry force consistent ordering. A [monotone-labelling version](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/ConsistentlyOrdered.html#Matrix.isConsistentlyOrdered_of_monotone) is the roadmap's §4.1 headline, and tridiagonal matrices [follow from it](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/ConsistentlyOrdered.html#Matrix.isConsistentlyOrdered_of_isUpperHessenberg_of_isUpperHessenberg_transpose).
- **The weak regular splitting criterion** — [`Matrix.spectralRadius_inv_mul_lt_one_iff_of_weakRegular`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/WeakRegularSplitting.html#Matrix.spectralRadius_inv_mul_lt_one_iff_of_weakRegular). For A = M − N with M⁻¹ ≥ 0 and M⁻¹N ≥ 0, ρ(M⁻¹N) < 1 exactly when A is invertible with A⁻¹ ≥ 0 (TauCeti#52251).

### Notable definitions and infrastructure

- **Consistently ordered matrices** — [`Matrix.IsConsistentlyOrdered`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/ConsistentlyOrdered.html#Matrix.IsConsistentlyOrdered). The definition uses the characteristic polynomial, so it records multiplicities, which the spectral-radius formula of §4.3 will need.
- **The determinant identity for SOR** — [`Matrix.det_scalar_sub_sorMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR.html#Matrix.det_scalar_sub_sorMatrix). It writes det(t − L_ω) through the scaled triangular parts of A. Together with [the charpoly invariance](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/ConsistentlyOrdered.html#Matrix.IsConsistentlyOrdered.charpoly_smul_add_inv_smul_eq_charpoly_jacobiMatrix), it carries the multiplicity information past the eigenvalue relation.

### Roadmap coverage

- **Layer 4:** partial. §4.1 (consistent ordering) is done and §4.2 (Young's relation) is done, more generally than stated. §4.3 (Young's formula for ρ(L_ω)) and §4.4 (the optimal parameter, and Gauss–Seidel's ρ = β²) remain.
- **Layer 3:** partial. §3.1 is done under the roadmap's own name; §3.2 (deleting off-diagonal entries of an M-matrix) remains.
- **Layers 1, 2, 5 and 6:** untouched. Nothing for Arnoldi, Golub–Kahan bidiagonalization, GMRES or preconditioned conjugate gradients appears in the documented tree.

## The frontier

- **Young's formula (§4.3)** — Solve the quadratic of Young's relation for μ ∈ [−β, β] to get ρ(L_ω) on 0 < ω < 2. This needs the Jacobi spectrum to be real with β < 1, and the eigenvalue relation is now in place.
- **The optimal relaxation parameter (§4.4)** — Show that ρ(L_ω) is minimised exactly at ω_opt, where it equals ω_opt − 1, and that Gauss–Seidel gives β². This follows once §4.3 is proved, together with Kahan's bound from IterativeMethodsForLinearSystems.
- **Block Jacobi and Gauss–Seidel for M-matrices (§3.2)** — Deleting off-diagonal entries of an M-matrix gives a convergent regular splitting. The proof uses the comparison and Neumann-series results of RegularSplittingsAndMMatrices.
- **The Arnoldi relation (§§1.1–1.3)** — The Arnoldi basis, A Q_m = Q_{m+1} H̲_m, and the least-residual property of the characteristic polynomial of H_m. This depends on the Gram–Schmidt Krylov vectors (`lanczosVec`) of KrylovMethodsAndOrthogonalPolynomials, which do not yet appear in the documented tree. Layers 5 and 6 build on the same Krylov carriers.
- **Householder bidiagonalization (§2.1)** — The Golub–Kahan reduction by alternating left and right reflectors, which depends on the reflectors of MatrixFactorizationsAndSparseElimination.
