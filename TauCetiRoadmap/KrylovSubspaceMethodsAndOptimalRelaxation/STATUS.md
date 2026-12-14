<!--tauceti-status:v1 {"roadmap":"KrylovSubspaceMethodsAndOptimalRelaxation","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Arnoldi basis and relation, the least-residual Hessenberg charpoly, uniqueness up to phases, Kaniel–Paige–Saad; blocked on lanczosVec","state":"untouched"},{"id":"Layer 2","remaining":"Householder bidiagonalization and the Golub–Reinsch step as a shifted QR step","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"GMRES via the Arnoldi relation, the eigenvector-condition and field-of-values bounds, and Greenbaum–Pták–Strakoš","state":"untouched"},{"id":"Layer 6","remaining":"preconditioned CG iterates, the recurrence and its change of variables, and the pencil convergence bound","state":"untouched"}],"readme_sha":"013337e05d600836f8f3aaa599f39078f910efa35f89e5f1781370bc9738416b","roadmap":"KrylovSubspaceMethodsAndOptimalRelaxation","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: KrylovSubspaceMethodsAndOptimalRelaxation

This file documents the status of the KrylovSubspaceMethodsAndOptimalRelaxation roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The stationary-iteration half is done. Weak regular splittings, the M-matrix deletion theorem and the whole of Young's SOR theory are proved, up to the optimal relaxation parameter. The four Krylov layers have not begun: Arnoldi, Golub–Kahan bidiagonalization, GMRES and preconditioned conjugate gradients.

### Named results

- **The optimal relaxation parameter** — [`Matrix.IsConsistentlyOrdered.spectralRadius_sorMatrix_omegaOpt`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/OptimalRelaxation.html#Matrix.IsConsistentlyOrdered.spectralRadius_sorMatrix_omegaOpt). Take a consistently ordered matrix whose Jacobi matrix has real spectrum and spectral radius β < 1, and set ω_opt = 2/(1 + √(1 − β²)). Then SOR at ω_opt has spectral radius ω_opt − 1, every other real ω does strictly worse, and Gauss–Seidel has spectral radius β².
- **Young's formula** — [`Matrix.IsConsistentlyOrdered.spectralRadius_sorMatrix_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/YoungFormula.html#Matrix.IsConsistentlyOrdered.spectralRadius_sorMatrix_eq). Under the same hypotheses, ρ(L_ω) = 1 − ω + ω²β²/2 + ωβ√(1 − ω + ω²β²/4) for 0 ≤ ω ≤ ω_opt, and ω − 1 on (ω_opt, 2). [A companion](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/YoungFormula.html#Matrix.IsConsistentlyOrdered.spectralRadius_sorMatrix_lt_one) gives ρ(L_ω) < 1 on 0 < ω < 2.
- **Young's relation** — [`Matrix.IsConsistentlyOrdered.mem_spectrum_sorMatrix_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/ConsistentlyOrdered.html#Matrix.IsConsistentlyOrdered.mem_spectrum_sorMatrix_iff). A nonzero λ is an SOR eigenvalue exactly when (λ + ω − 1)² = λω²μ² for a Jacobi eigenvalue μ. It is proved over any algebraically closed field.
- **Deleting entries of an M-matrix** — [`Matrix.spectralRadius_inv_mul_lt_one_of_offDiag_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/MMatrix/Splitting.html#Matrix.spectralRadius_inv_mul_lt_one_of_offDiag_zero). If M keeps the diagonal of an M-matrix A and keeps or zeroes each off-diagonal entry, then A = M − (M − A) is a convergent regular splitting. This covers block Jacobi and block Gauss–Seidel.
- **The weak regular splitting criterion** — [`Matrix.spectralRadius_inv_mul_lt_one_iff_of_weakRegular`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/WeakRegularSplitting.html#Matrix.spectralRadius_inv_mul_lt_one_iff_of_weakRegular). For A = M − N with M⁻¹ ≥ 0 and M⁻¹N ≥ 0, ρ(M⁻¹N) < 1 exactly when A is invertible with A⁻¹ ≥ 0.

### Notable definitions and infrastructure

- **Consistently ordered matrices** — [`Matrix.IsConsistentlyOrdered`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/ConsistentlyOrdered.html#Matrix.IsConsistentlyOrdered). The definition goes through the characteristic polynomial, so it keeps multiplicities. It comes with Varga's level criterion and its monotone and tridiagonal special cases.
- **The M-matrix comparison principle** — [`Matrix.isUnit_and_inv_nonneg_of_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/MMatrix/Splitting.html#Matrix.isUnit_and_inv_nonneg_of_le). A Z-matrix that dominates a nonsingular M-matrix is again a nonsingular M-matrix. This is the step that makes every entry-deleting splitting regular.
- **The dominant Jacobi eigenvalue** — [`Matrix.IsConsistentlyOrdered.ofReal_toReal_spectralRadius_jacobiMatrix_mem_spectrum`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/YoungFormula.html#Matrix.IsConsistentlyOrdered.ofReal_toReal_spectralRadius_jacobiMatrix_mem_spectrum). When the Jacobi spectrum is real, β is itself an eigenvalue. This is what lets Young's formula pick μ = β.

### Roadmap coverage

**Layers 3 and 4 are done.** Every milestone of §§3.1–3.2 and §§4.1–4.4 is in the documented tree under the roadmap's own names. One small difference from the README: Young's formula is stated on 0 ≤ ω < 2, and the bound ρ(L_ω) < 1 is a separate theorem.

**Layers 1, 2, 5 and 6 are untouched.** A search of the tree finds none of the following:
- the Arnoldi basis or relation (`lanczosVec`, `arnoldi_relation`);
- a Kaniel–Paige–Saad bound;
- upper-bidiagonal Householder reduction or the Golub–Reinsch step;
- GMRES iterates;
- preconditioned conjugate-gradient iterates.

## The frontier

- **The Arnoldi relation (§§1.1–1.3)** — Build the Arnoldi basis and prove A Q_m = Q_{m+1} H̲_m. Then show that the characteristic polynomial of H_m is the monic polynomial of least residual. This is blocked on the Gram–Schmidt Krylov vectors `lanczosVec` from KrylovMethodsAndOrthogonalPolynomials §2.1, which do not appear in the documented tree. Layers 5 and 6 both build on it.
- **GMRES through the Arnoldi relation (§5.1)** — Once §1.2 exists, show that GMRES iterates are exactly the minimisers of the Hessenberg least-squares problem. The eigenvector-condition-number bound, the field-of-values bound and Greenbaum–Pták–Strakoš follow it.
- **Preconditioned conjugate gradients (§§6.1–6.3)** — This needs the Krylov characterization, the recurrence, and its identification with CG on the transformed system. The recurrence depends on `hsStep`/`hsIterate` from KrylovMethodsAndOrthogonalPolynomials §3.2, which are not in the documented tree either.
- **Householder bidiagonalization (§2.1)** — Reduce to upper-bidiagonal form by alternating left and right reflectors. This depends on the reflectors of MatrixFactorizationsAndSparseElimination §5.1. After it comes the Golub–Reinsch step as a shifted QR step on the Gram matrix (§2.2).
- **The Kaniel–Paige–Saad bound (§1.5)** — Bound the smallest Ritz value of a Hermitian matrix. This sits on top of the Arnoldi basis.
