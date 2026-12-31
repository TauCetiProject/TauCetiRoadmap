<!--tauceti-status:v1 {"roadmap":"BackwardErrorAnalysisOfMatrixAlgorithms","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"condTwo for m × n matrices and Wedin's least squares perturbation theorem (§1.3)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Demmel's success and failure criteria for Cholesky factorization (§3.2)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the computed two-sided rotation (§6.1)","state":"partial"}],"readme_sha":"eb82fb2008e27dc90db3970c75ac1c6a54eed19f0ac5fd6665c39a92678d84ea","roadmap":"BackwardErrorAnalysisOfMatrixAlgorithms","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: BackwardErrorAnalysisOfMatrixAlgorithms

This file documents the status of the BackwardErrorAnalysisOfMatrixAlgorithms roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Inner products and triangular systems (Layer 2), orthogonal transformations with Householder QR (Layer 4) and iterative refinement (Layer 5) are done. Three layers are still partial. Layer 1 lacks Wedin's least squares theorem, Layer 3 lacks Demmel's criteria for Cholesky, and Layer 6 lacks the computed two-sided rotation.

### Named results

- **Backward stability of Householder QR**: a computed run on an m × n matrix, with exact reflectors and computed vectors of relative accuracy η, gives A + ΔA = QR̂ for Q the product of the exact reflectors, under (m + 2)u < 1 ([`TauCeti.IsHouseholderQRRun.exists_eq`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/HouseholderQR.html#TauCeti.IsHouseholderQRRun.exists_eq)).
- **Backward stability of the Hessenberg reduction**: the Householder reduction of a square matrix to Hessenberg form is an exact orthogonal similarity of a nearby matrix, under (n + 2)u < 1 ([`TauCeti.IsHessenbergRun.exists_eq`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/Hessenberg.html#TauCeti.IsHessenbergRun.exists_eq)).
- **Backward stability of solving by LU factorization**: computed LU factors followed by the two substitutions give (A + ΔA)x̂ = b with |ΔA| ≤ (3γₙ + γₙ²)|L̂||Û|. This is the roadmap's correction of Higham's 2γₙ, which fails ([`TauCeti.IsRoundedLU.exists_solve_backwardError`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/LU/Solve.html#TauCeti.IsRoundedLU.exists_solve_backwardError)). The Cholesky analogue and its normwise form are also proved ([`TauCeti.IsRoundedCholesky.exists_solve_backwardError`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/Cholesky/Solve.html#TauCeti.IsRoundedCholesky.exists_solve_backwardError)).
- **The Jeannerod–Rump bound n·u for inner products**: with rounding to nearest under any tie rule, every summation order gives a computed inner product within n·u Σ|xᵢyᵢ| of the exact one, with no restriction on n ([`TauCeti.abs_roundedEval_sub_dotProduct_le_of_isRoundToNearest`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/InnerProduct.html#TauCeti.abs_roundedEval_sub_dotProduct_le_of_isRoundToNearest)).
- **Wedin's sin Θ theorem**: when singular subspaces are selected by a spectral gap δ, δ times the sine of the angle between those of A and of B is at most ‖B − A‖₂. Ties among singular values are allowed ([`LinearMap.mul_max_norm_sinThetaMap_singularSubspace_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SingularSubspace/Wedin.html#LinearMap.mul_max_norm_sinThetaMap_singularSubspace_le)).

### Notable definitions and infrastructure

- **Algorithms as predicates on computed quantities.** [`TauCeti.IsComputedDot`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/InnerProduct.html#TauCeti.IsComputedDot) and its relatives describe each algorithm by the rounding at every operation, with the summation order left free. These cover residuals, substitution, LU, Cholesky, and the stages and runs of QR and the Hessenberg reduction. Every bound therefore holds for every rounding function and every evaluation order.
- **Computed orthogonal steps.** The bounds for a [rank-one update](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/RankOneUpdate.html#TauCeti.IsComputedRankOneUpdate.abs_sub_le), a reflector or rotation applied with computed data, and a [computed two-sided reflection](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/TwoSidedReflection.html#TauCeti.IsComputedTwoSidedReflection.exists_eq) supply the error of each step. Without that per-step error, the accumulation lemmas would have nothing to accumulate.
- **Accumulation of orthogonal steps.** The [one-sided](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/OneSidedSteps.html#TauCeti.exists_eq_prod_mul_of_column_steps) and [two-sided](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/OrthogonalSimilarity.html#TauCeti.exists_eq_conj_of_two_sided_steps) lemmas turn the per-step errors into one backward perturbation of size ((1 + η)^r − 1). Both QR and the Hessenberg reduction are built on them, and so is the backward stability of symmetric diagonalization.

### Roadmap coverage

- **Done:** Layers 2, 4 and 5.
- **Layer 1 (partial):** §§1.1, 1.2 and 1.4 are done. §1.3 has neither `condTwo` for rectangular matrices nor Wedin's least squares perturbation theorem. Only the square case of κ₂ = σ₀/σ_(n−1) is in the tree ([`Matrix.conditionNumber_eq_singularValues_div`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ConditionNumber.html#Matrix.conditionNumber_eq_singularValues_div)).
- **Layer 3 (partial):** LU is done. So is all of Cholesky except Demmel's success and failure criteria.
- **Layer 6 (partial):** the two-sided accumulation and reflection of §6.1, the Hessenberg reduction of §6.2 and the symmetric diagonalization of §6.3 are done. Only the computed two-sided rotation of §6.1 remains.

## The frontier

- **The computed two-sided rotation (§6.1)**: the analogue of the two-sided reflection bound for a Givens rotation, with constant K_G = √2((1 + η)(1 + γ₂) − 1). The one-sided [rotation bound](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/Rotation.html#TauCeti.IsComputedRotation.norm_sub_givens_mulVec_le) and the [single two-sided step lemma](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/OrthogonalSimilarity.html#TauCeti.exists_eq_conj_of_two_sided_step) are in place, so the reflection proof should carry over.
- **Demmel's failure criterion (§3.2)**: if λ_min of the unit-diagonal scaling is at most −nγ_(n+1)/(1 − γ_(n+1)), no run of Cholesky completes. The README's route uses the diagonal of the residual bound, which is now available as a [bound on the size of a computed factor](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BackwardError/Cholesky/Basic.html#TauCeti.IsRoundedCholeskyUpTo.one_sub_roundingGamma_mul_sum_sq_le).
- **Demmel's success criterion (§3.2)**: if λ_min of the scaled matrix exceeds the same threshold, every partial run continues. The README's homotopy argument still needs concavity of λ_min and interlacing for the scaled leading blocks.
- **Wedin's least squares perturbation theorem (§1.3)**: define `condTwo` for m × n matrices of full column rank and prove Higham's Theorem 19.1. Least squares solutions are available through `toEuclideanLin`, for instance [`Matrix.exists_isLeastSquares_toEuclideanLin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LeastSquares/Matrix.html#Matrix.exists_isLeastSquares_toEuclideanLin).
