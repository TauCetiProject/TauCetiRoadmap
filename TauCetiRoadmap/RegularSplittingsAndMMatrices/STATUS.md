<!--tauceti-status:v1 {"roadmap":"RegularSplittingsAndMMatrices","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.4: the Stein–Rosenberg dichotomy between the Jacobi and Gauss–Seidel spectral radii","state":"partial"},{"id":"Layer 3","remaining":"3.2: Jacobi and Gauss–Seidel spectral radius below one under irreducible or column diagonal dominance","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"d028634fa7983bf841638d029e0bd2a6c054f5dc2bb522351e875335dd814a33","roadmap":"RegularSplittingsAndMMatrices","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: RegularSplittingsAndMMatrices

This file documents the status of the RegularSplittingsAndMMatrices roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (nonnegative matrices) and Layer 4 (Hermitian splittings) are done. Layer 2 is done apart from the Stein–Rosenberg theorem, and Layer 3 has Taussky's theorem but not its Jacobi and Gauss–Seidel consequences.

### Named results

- **Convergence of regular splittings** — if `A = M − N` with `M` invertible, `M⁻¹ ≥ 0` and `N ≥ 0`, then `ρ(M⁻¹N) < 1` exactly when `A` is invertible with entrywise nonnegative inverse. A weak-regular form, which only needs `M⁻¹N ≥ 0`, is also proved. [`Matrix.spectralRadius_inv_mul_lt_one_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/WeakRegularSplitting.html#Matrix.spectralRadius_inv_mul_lt_one_iff)
- **The rate of a regular splitting** — `ρ(M⁻¹N) = τ/(1 + τ)` with `τ = ρ(A⁻¹N)`. As a consequence, of two regular splittings of the same `A`, the one with the smaller `N` converges at least as fast ([comparison](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/RegularSplittingRate.html#Matrix.spectralRadius_inv_mul_le_spectralRadius_inv_mul_of_le)). [`Matrix.spectralRadius_inv_mul_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/RegularSplittingRate.html#Matrix.spectralRadius_inv_mul_eq)
- **Jacobi and SOR for nonsingular M-matrices** — for a real matrix with nonpositive off-diagonal entries and nonnegative inverse, the Jacobi matrix and the SOR matrices with `0 < ω ≤ 1` have spectral radius below one. [`Matrix.spectralRadius_map_jacobiMatrix_lt_one_of_inv_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/MMatrix/Basic.html#Matrix.spectralRadius_map_jacobiMatrix_lt_one_of_inv_nonneg), [`Matrix.spectralRadius_map_sorMatrix_lt_one_of_inv_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/MMatrix/Basic.html#Matrix.spectralRadius_map_sorMatrix_lt_one_of_inv_nonneg)
- **The Householder–John theorem with its converse** — if `M` is invertible and `Mᴴ + N` is positive definite, then `ρ(M⁻¹N) < 1` if and only if `A` is positive definite. [`Matrix.spectralRadius_inv_mul_lt_one_iff_posDef`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IterativeMethods/HouseholderJohn.html#Matrix.spectralRadius_inv_mul_lt_one_iff_posDef)
- **The Jacobi criterion for positive definite matrices** — for positive definite `A`, the Jacobi matrix has spectral radius below one exactly when `2D − A` is positive definite. [`Matrix.PosDef.spectralRadius_jacobiMatrix_lt_one_iff_posDef`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/PosDef.html#Matrix.PosDef.spectralRadius_jacobiMatrix_lt_one_iff_posDef)

### Notable definitions and infrastructure

- **The Neumann series criterion** — a nonnegative `B` has spectral radius below one exactly when `1 − B` is invertible with nonnegative inverse. Every regular-splitting argument reduces to this step, and it is what the Stein–Rosenberg key equivalence will use. [`Matrix.spectralRadius_map_lt_one_iff_isUnit_one_sub_and_inv_nonneg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PerronFrobenius/NeumannSeries.html#Matrix.spectralRadius_map_lt_one_iff_isUnit_one_sub_and_inv_nonneg)
- **Irreducible diagonal dominance**, stated by rows, with Taussky's theorem: such a matrix over a normed field has nonzero determinant. Taussky's theorem is the invertibility step that 3.2 still needs. [`Matrix.IsIrreduciblyDiagDominant`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IrreduciblyDiagDominant.html#Matrix.IsIrreduciblyDiagDominant), [`Matrix.det_ne_zero_of_isIrreduciblyDiagDominant`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IrreduciblyDiagDominant.html#Matrix.det_ne_zero_of_isIrreduciblyDiagDominant)
- **A converse discrete Lyapunov theorem** — if the powers of `G` tend to zero and `A − GᴴAG` is positive definite, then `A` is positive definite. This gives the converse half of Householder–John. [`IsTopologicallyNilpotent.posDef_of_posDef_sub_conjTranspose_mul_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/DiscreteLyapunov.html#IsTopologicallyNilpotent.posDef_of_posDef_sub_conjTranspose_mul_mul)

### Roadmap coverage

Layers 1 and 4 are done: comparison, strict irreducible comparison and the Neumann criterion (1.1–1.3), then Householder–John and the Jacobi criterion (4.1–4.2). Layer 2 is partial: convergence (2.1), the rate and comparison (2.2) and the M-matrix results (2.3) are proved, and the Stein–Rosenberg theorem (2.4) has nothing in the tree. Layer 3 is partial: Taussky's theorem (3.1) is proved. For 3.2, the only Jacobi and Gauss–Seidel convergence results in the tree assume strict dominance by rows, which is IterativeMethodsForLinearSystems territory. Nothing covers irreducible or column dominance.

## The frontier

- **Jacobi and Gauss–Seidel under irreducible or column dominance (3.2)** — show that both iteration matrices have spectral radius below one when `A` or its transpose is irreducibly diagonally dominant, or `A` is strictly dominant by columns. Every prerequisite is in place. What remains is to show that `λD + L + U` and `λ(D + L) + U` inherit the dominance for `|λ| ≥ 1`, and then to apply Taussky's theorem.
- **The Stein–Rosenberg theorem (2.4)** — prove the four-way dichotomy between the Jacobi and Gauss–Seidel spectral radii for a real matrix with positive diagonal and nonpositive off-diagonal entries. All its prerequisites (1.1, 1.2, 1.3, 2.1) are now proved. The longest step is the reduction to irreducible classes through block-triangular determinants.
