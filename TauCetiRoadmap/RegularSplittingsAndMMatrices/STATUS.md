<!--tauceti-status:v1 {"roadmap":"RegularSplittingsAndMMatrices","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.1 convergence of regular splittings, then the rate 2.2, nonsingular M-matrices 2.3 and Stein–Rosenberg 2.4","state":"untouched"},{"id":"Layer 3","remaining":"3.2: Jacobi and Gauss–Seidel spectral radius below one under irreducible or column diagonal dominance","state":"partial"},{"id":"Layer 4","remaining":"4.1 Householder–John with its converse, then the Jacobi criterion 4.2","state":"untouched"}],"readme_sha":"d028634fa7983bf841638d029e0bd2a6c054f5dc2bb522351e875335dd814a33","roadmap":"RegularSplittingsAndMMatrices","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: RegularSplittingsAndMMatrices

This file documents the status of the RegularSplittingsAndMMatrices roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, comparing spectral radii of nonnegative matrices, is done, and Layer 3 has its first milestone, Taussky's theorem. Regular splittings, M-matrices, Stein–Rosenberg (Layer 2) and Hermitian splittings (Layer 4) have not begun.

### Named results

- **Taussky's theorem** — a matrix over a normed field whose matrix of norms is irreducible, whose rows are weakly diagonally dominant and one of whose rows is strictly dominant has nonzero determinant. [`Matrix.det_ne_zero_of_isIrreduciblyDiagDominant`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IrreduciblyDiagDominant.html#Matrix.det_ne_zero_of_isIrreduciblyDiagDominant)
- **The Neumann series criterion** — a nonnegative real matrix `B` has spectral radius below one exactly when `1 − B` is invertible with entrywise nonnegative inverse. This is the step every regular-splitting argument in Layer 2 reduces to. [`Matrix.spectralRadius_map_lt_one_iff_isUnit_one_sub_and_inv_nonneg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PerronFrobenius/NeumannSeries.html#Matrix.spectralRadius_map_lt_one_iff_isUnit_one_sub_and_inv_nonneg)
- **Comparison of spectral radii** — if `‖A i j‖ ≤ B i j` entrywise, the spectral radius of `A` is at most that of the real matrix `B`. It is proved for `A` over any normed field, which generalises the complex statement the roadmap asked for, and gives monotonicity for `0 ≤ A ≤ B` as a special case. [`Matrix.spectralRadius_le_spectralRadius_of_norm_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Comparison.html#Matrix.spectralRadius_le_spectralRadius_of_norm_le)
- **Strict comparison for irreducible matrices** — if `B` is irreducible, `0 ≤ A ≤ B` and `A ≠ B`, then `A` has strictly smaller spectral radius than `B`. The Stein–Rosenberg argument needs exactly this. [`Matrix.spectralRadius_lt_spectralRadius_of_le_of_ne`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Comparison.html#Matrix.spectralRadius_lt_spectralRadius_of_le_of_ne)

### Notable definitions and infrastructure

- **Irreducible diagonal dominance**, stated by rows: the matrix of norms is irreducible, every row is weakly dominant and at least one row is strictly dominant. Column dominance is the same condition for the transpose, which is how the Jacobi and Gauss–Seidel results of 3.2 are meant to use it. [`Matrix.IsIrreduciblyDiagDominant`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IrreduciblyDiagDominant.html#Matrix.IsIrreduciblyDiagDominant)

### Roadmap coverage

Layer 1 is done: the comparison 1.1, the strict irreducible comparison 1.2 and the Neumann criterion 1.3 are all proved. Layer 3 is partial: Taussky's theorem 3.1 is proved, and the convergence of Jacobi and Gauss–Seidel under irreducible or column dominance (3.2) is not. Layers 2 and 4 are untouched.

## The frontier

- **Convergence of regular splittings (2.1)** — show that for a regular splitting `ρ(M⁻¹ N) < 1` exactly when `A` is invertible with nonnegative inverse. Its prerequisite, the Neumann criterion, is in place, so it can start now. The rate formula 2.2 and the M-matrix result 2.3 both build on it.
- **Jacobi and Gauss–Seidel under irreducible dominance (3.2)** — show that both iteration matrices have spectral radius below one when `A` or its transpose is irreducibly diagonally dominant, or when `A` is strictly dominant by columns. Taussky's theorem supplies the invertibility step, and the iteration matrices come from IterativeMethodsForLinearSystems.
- **The Householder–John theorem (4.1)** — show that `ρ(M⁻¹ N) < 1` if and only if `A` is positive definite, given `M` invertible and `Mᴴ + N` positive definite. It depends on no other layer here, only on the `G^k → 0` criterion from IterativeMethodsForLinearSystems. The Jacobi criterion 4.2 then follows.
- **The Stein–Rosenberg theorem (2.4)** — prove the four-way dichotomy between the Jacobi and Gauss–Seidel spectral radii for a matrix with positive diagonal and nonpositive off-diagonal entries. All of Layer 1 is now available. It still needs 2.1, and the reduction to irreducible classes through block-triangular determinants is the longest part of the route.
