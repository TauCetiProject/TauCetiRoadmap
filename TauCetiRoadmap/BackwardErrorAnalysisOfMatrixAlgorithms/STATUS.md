<!--tauceti-status:v1 {"roadmap":"BackwardErrorAnalysisOfMatrixAlgorithms","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"condTwo and Wedin's least squares perturbation theorem (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"the n·u bound for inner products under rounding to nearest (§2.2)","state":"partial"},{"id":"Layer 3","remaining":"Cholesky solve and normwise bound, Demmel's success and failure criteria (§3.2)","state":"partial"},{"id":"Layer 4","remaining":"Householder QR stage/run predicates and their backward stability (§4.2)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"computed two-sided reflection and rotation (§6.1) and backward stability of the Hessenberg reduction (§6.2)","state":"partial"}],"readme_sha":"eb82fb2008e27dc90db3970c75ac1c6a54eed19f0ac5fd6665c39a92678d84ea","roadmap":"BackwardErrorAnalysisOfMatrixAlgorithms","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: BackwardErrorAnalysisOfMatrixAlgorithms

This file documents the status of the BackwardErrorAnalysisOfMatrixAlgorithms roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Iterative refinement (Layer 5) is done. LU factorization and the rank-one, reflector and rotation bounds of §4.1 are now complete too. Every other layer is partial. Still missing are Wedin's least squares theorem, the n·u inner-product bound, the Cholesky solve and Demmel's criteria, Householder QR, the computed two-sided reflection and the Hessenberg reduction.

### Named results

- **Backward stability of solving by LU factorization**: computed LU factors followed by the two substitutions give (A + ΔA)x̂ = b with |ΔA| ≤ (3γₙ + γₙ²)|L̂||Û|. The constant is the roadmap's correction of Higham's 2γₙ, which fails. The proof also gives a componentwise relative bound for nonnegative factors and a normwise bound through the growth factor ([`TauCeti.IsRoundedLU.exists_solve_backwardError`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/LU/Solve.html#TauCeti.IsRoundedLU.exists_solve_backwardError)).
- **Backward error of Cholesky factorization**: for symmetric A, a completed computed factorization satisfies |R̂ᵀR̂ − A| ≤ γ_(n+1)|R̂ᵀ||R̂|, with no positive definiteness assumed ([`TauCeti.IsRoundedCholesky.abs_residual_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/Cholesky.html#TauCeti.IsRoundedCholesky.abs_residual_le)).
- **The condition number of inversion**: for real or complex matrices in the spectral norm, the relative condition number of X ↦ X⁻¹ at A is κ₂(A). It is deduced from a statement for C⋆-rings ([`Matrix.relativeCondition_inv`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/InversionCondition.html#Matrix.relativeCondition_inv)).
- **Wedin's sin Θ theorem**: when singular subspaces are selected by a spectral gap δ, δ times the sine of the angle between those of A and of B is at most ‖B − A‖₂. Ties among singular values are allowed ([`LinearMap.mul_max_norm_sinThetaMap_singularSubspace_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SingularSubspace/Wedin.html#LinearMap.mul_max_norm_sinThetaMap_singularSubspace_le)).
- **Limiting accuracy of iterative refinement**: if each step contracts with ‖Gᵢ‖∞ ≤ q < 1 up to an error ‖gᵢ‖∞ ≤ c, then limsup ‖xᵢ − x*‖∞ ≤ c/(1 − q) ([`TauCeti.limsup_norm_sub_le_of_isRefinementStep`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/IterativeRefinement.html#TauCeti.limsup_norm_sub_le_of_isRefinementStep)).

### Notable definitions and infrastructure

- **Algorithms as predicates on computed quantities.** [`TauCeti.IsComputedDot`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/InnerProduct.html#TauCeti.IsComputedDot) and its relatives for residuals, substitution, LU and Cholesky record the rounding at each operation and leave the summation order free. Every bound therefore holds for every rounding function and every evaluation order.
- **Computed orthogonal steps.** The [rank-one update](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/RankOneUpdate.html#TauCeti.IsComputedRankOneUpdate.abs_sub_le) bound holds with γ_(m+2), sharper than the γ_(m+3) the roadmap asked for. With the bounds for a [reflector](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/RankOneUpdate.html#TauCeti.IsComputedRankOneUpdate.norm_sub_reflection_mulVec_le) and a [rotation](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/Rotation.html#TauCeti.IsComputedRotation.norm_sub_givens_mulVec_le) applied with computed data, it supplies the per-step error that Householder QR and the Hessenberg reduction need.
- **Accumulation of orthogonal steps.** The [one-sided](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/OneSidedSteps.html#TauCeti.exists_eq_prod_mul_of_column_steps) and [two-sided](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/OrthogonalSimilarity.html#TauCeti.exists_eq_conj_of_two_sided_steps) lemmas turn per-step errors into one backward perturbation of size ((1 + η)^r − 1). The symmetric diagonalization bound already follows from the two-sided lemma.

### Roadmap coverage

- **Done:** Layer 5.
- **Layer 1 (partial):** §§1.1, 1.2 and 1.4 are done. §1.3 has neither `condTwo` nor Wedin's least squares perturbation theorem in the tree.
- **Layer 2 (partial):** everything is done except the n·u bound for inner products under rounding to nearest.
- **Layer 3 (partial):** §3.1 is done. Of §3.2, the predicates, the unit diagonal scaling and the residual bound are done. The solve, the normwise bound and Demmel's success and failure criteria remain.
- **Layer 4 (partial):** §4.1 and the accumulation lemma of §4.2 are done. The Householder QR stage and run predicates and their backward stability are absent.
- **Layer 6 (partial):** the two-sided accumulation of §6.1 and the symmetric diagonalization of §6.3 are done. The computed two-sided reflection and rotation of §6.1 and the Hessenberg reduction of §6.2 are absent.

## The frontier

- **Solution by Cholesky factorization (§3.2)**: (A + ΔA)x̂ = b with |ΔA| ≤ (3γ_(n+1) + γ²_(n+1))|R̂ᵀ||R̂|, then the normwise bound. The residual bound, the substitution bounds and the [composition lemma](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/LU/Basic.html#TauCeti.exists_backwardError_of_factors) are all in place, so this is mainly assembly.
- **Backward stability of Householder QR (§4.2)**: define `IsHouseholderQRStage` and `IsHouseholderQRRun` and prove the column-wise bound. Both ingredients, the reflector bound and the one-sided accumulation, are now in the tree.
- **The computed two-sided reflection and the Hessenberg reduction (§§6.1–6.2)**: these combine two applications of the reflector bound with the two-sided accumulation. The rotation analogue follows from the rotation bound.
- **Demmel's criteria for Cholesky (§3.2)**: the success and failure criteria in terms of λ_min of the scaled matrix. The scaling exists as [`Matrix.unitDiagonalScaling`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/DiagonalScaling.html#Matrix.unitDiagonalScaling). The success criterion still needs the README's homotopy argument, which uses concavity of λ_min and interlacing.
- **Wedin's least squares perturbation theorem (§1.3)**: define `condTwo` and prove Higham's Theorem 19.1. Least squares solutions for matrices are available through `toEuclideanLin`, for instance [`Matrix.exists_isLeastSquares_toEuclideanLin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LeastSquares/Matrix.html#Matrix.exists_isLeastSquares_toEuclideanLin).
