<!--tauceti-status:v1 {"roadmap":"RegularSplittingsAndMMatrices","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"d028634fa7983bf841638d029e0bd2a6c054f5dc2bb522351e875335dd814a33","roadmap":"RegularSplittingsAndMMatrices","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: RegularSplittingsAndMMatrices

This file documents the status of the RegularSplittingsAndMMatrices roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every target of the roadmap is proved. All four layers are done: nonnegative comparison, regular splittings with the Stein–Rosenberg theorem, irreducible diagonal dominance with its Jacobi and Gauss–Seidel consequences, and Hermitian splittings.

### Named results

- **The Stein–Rosenberg theorem** — for a real matrix with positive diagonal and nonpositive off-diagonal entries, with no irreducibility assumed, the Jacobi and Gauss–Seidel spectral radii satisfy exactly one of `ρ_J = ρ_G = 0`, `0 < ρ_G < ρ_J < 1`, `ρ_J = ρ_G = 1`, `1 < ρ_J < ρ_G`. [`Matrix.stein_rosenberg`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/SteinRosenberg.html#Matrix.stein_rosenberg)
- **Convergence and rate of regular splittings** — if `A = M − N` with `M⁻¹ ≥ 0` and `N ≥ 0`, then `ρ(M⁻¹N) < 1` exactly when `A` is invertible with nonnegative inverse, and then `ρ(M⁻¹N) = τ/(1 + τ)` with `τ = ρ(A⁻¹N)`. [`Matrix.spectralRadius_inv_mul_lt_one_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/WeakRegularSplitting.html#Matrix.spectralRadius_inv_mul_lt_one_iff), [`Matrix.spectralRadius_inv_mul_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/RegularSplittingRate.html#Matrix.spectralRadius_inv_mul_eq)
- **Jacobi and Gauss–Seidel under irreducible diagonal dominance** — when `A` is irreducibly diagonally dominant (or its transpose is, or `A` is strictly dominant by columns), both iteration matrices have spectral radius below one. [`Matrix.IsIrreduciblyDiagDominant.spectralRadius_jacobiMatrix_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/DiagonalDominance.html#Matrix.IsIrreduciblyDiagDominant.spectralRadius_jacobiMatrix_lt_one), [`Matrix.IsIrreduciblyDiagDominant.spectralRadius_sorMatrix_one_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/DiagonalDominance.html#Matrix.IsIrreduciblyDiagDominant.spectralRadius_sorMatrix_one_lt_one)
- **The Householder–John theorem with its converse** — if `M` is invertible and `Mᴴ + N` is positive definite, then `ρ(M⁻¹N) < 1` if and only if `A` is positive definite. [`Matrix.spectralRadius_inv_mul_lt_one_iff_posDef`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/HouseholderJohn.html#Matrix.spectralRadius_inv_mul_lt_one_iff_posDef)
- **Jacobi and SOR for nonsingular M-matrices** — for a real matrix with nonpositive off-diagonal entries and nonnegative inverse, the Jacobi matrix and the SOR matrices with `0 < ω ≤ 1` have spectral radius below one. [`Matrix.spectralRadius_map_jacobiMatrix_lt_one_of_inv_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/MMatrix/Basic.html#Matrix.spectralRadius_map_jacobiMatrix_lt_one_of_inv_nonneg)

### Notable definitions and infrastructure

- **The Neumann series criterion** — a nonnegative `B` has spectral radius below one exactly when `1 − B` is invertible with nonnegative inverse. Every regular-splitting argument passes through it, including the key equivalence of Stein–Rosenberg. [`Matrix.spectralRadius_map_lt_one_iff_isUnit_one_sub_and_inv_nonneg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PerronFrobenius/NeumannSeries.html#Matrix.spectralRadius_map_lt_one_iff_isUnit_one_sub_and_inv_nonneg)
- **Irreducible diagonal dominance with Taussky's theorem** — such a matrix over a normed field has nonzero determinant. This is the invertibility step behind the Jacobi and Gauss–Seidel results of Layer 3. [`Matrix.det_ne_zero_of_isIrreduciblyDiagDominant`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IrreduciblyDiagDominant.html#Matrix.det_ne_zero_of_isIrreduciblyDiagDominant)
- **The second difference matrix, computed** — the roadmap's running example is irreducibly diagonally dominant, and its Jacobi matrix has spectral radius `cos(π/(n+1))`, with the square of that for Gauss–Seidel. [`TauCeti.spectralRadius_map_matrixJacobiMatrix_tridiagonalToeplitz_two_neg_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/TridiagonalToeplitz.html#TauCeti.spectralRadius_map_matrixJacobiMatrix_tridiagonalToeplitz_two_neg_one)

### Roadmap coverage

All four layers are done. Layer 1 has the comparison, the strict irreducible comparison and the Neumann criterion (1.1–1.3). Layer 2 has convergence, rate and comparison of regular splittings, the M-matrix results and now the Stein–Rosenberg theorem (2.1–2.4). Layer 3 has Taussky's theorem and now its Jacobi and Gauss–Seidel consequences under row-irreducible, column-irreducible and strict column dominance (3.1–3.2). Layer 3's results are separate theorems for each hypothesis and each iteration, not the single conjunction `spectralRadius_jacobiMatrix_lt_one_and_sorMatrix_one_lt_one` that the README names, which is not in the tree. Layer 4 has Householder–John with its converse and the Jacobi criterion for positive definite matrices (4.1–4.2).

## The frontier

- **The combined 3.2 statement** — the mathematics of 3.2 is proved. The only thing left is the README's single named theorem bundling the six spectral-radius bounds into one disjunctive hypothesis, which can be assembled directly from the existing results.
- **Beyond the roadmap's scope** — the README sets aside Young's theory, symmetric SOR and block iterations, strict comparison of regular splittings, and the Frobenius normal form. Young's theory of consistently ordered matrices is already well developed in the tree, including [Young's formula](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/YoungFormula.html#Matrix.IsConsistentlyOrdered.spectralRadius_sorMatrix_eq) and the optimal relaxation parameter. Any further work there belongs to a new roadmap, not this one.
