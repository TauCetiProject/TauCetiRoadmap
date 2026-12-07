<!--tauceti-status:v1 {"roadmap":"BackwardErrorAnalysisOfMatrixAlgorithms","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"componentwise condition number and its limit (§1.1), condition number of inversion (§1.2), Wedin's least squares theorem (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"backward error of a residual on any summation tree (§2.1), then inner products and substitution","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"eb82fb2008e27dc90db3970c75ac1c6a54eed19f0ac5fd6665c39a92678d84ea","roadmap":"BackwardErrorAnalysisOfMatrixAlgorithms","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: BackwardErrorAnalysisOfMatrixAlgorithms

This file documents the status of the BackwardErrorAnalysisOfMatrixAlgorithms roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four sections of Layer 1's exact perturbation theory are well advanced. Wedin's singular subspace theorem (§1.4) is complete, and Skeel's condition numbers (§1.1) are done except for the componentwise condition number. The condition number of inversion (§1.2), Wedin's least squares theorem (§1.3) and all of the rounding analysis in Layers 2–6 have not begun.

### Named results

- **Wedin's sin Θ theorem**: if B's selected singular values are at least a + δ and A has none above a outside its own selection, then δ times the sine of the angle between corresponding right and left singular subspaces is at most ‖B − A‖. Subspaces are selected by a spectral gap, so ties are allowed. Stated for [linear maps](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SingularSubspace/Wedin.html#LinearMap.mul_max_norm_sinThetaMap_singularSubspace_le) and for [matrices](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SingularSubspace/Wedin.html#Matrix.mul_max_norm_sinThetaMap_singularSubspace_le).
- **The componentwise forward error bound**: Higham's Theorem 7.4, which bounds the error of a linear system whose matrix and right-hand side are perturbed entrywise, relative to tolerances E and f. It is the ∞-norm case of the result: [`Matrix.norm_sub_le_of_componentwise`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SkeelCondition.html#Matrix.norm_sub_le_of_componentwise).
- **The forward error through Skeel's condition numbers**: for |ΔA| ≤ ε|A| and ε cond(A) < 1, the relative error is controlled by cond(A, x): [`Matrix.norm_sub_le_skeelCond`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SkeelCondition.html#Matrix.norm_sub_le_skeelCond).
- **Optimal row scaling**: cond(A) is the least value of κ∞(DA) over nonsingular diagonal D (Higham (7.12)): [`Matrix.isLeast_conditionNumber_diagonal_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SkeelCondition.html#Matrix.isLeast_conditionNumber_diagonal_mul).
- **Row-scaling invariance of Skeel's condition number**: cond(DA) = cond(A) and cond(DA, x) = cond(A, x) for nonsingular diagonal D ([matrix form](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SkeelCondition.html#Matrix.skeelCondMat_diagonal_mul), [vector form](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SkeelCondition.html#Matrix.skeelCond_diagonal_mul)).

### Notable definitions and infrastructure

- **Skeel's condition numbers** [`Matrix.skeelCond`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SkeelCondition.html#Matrix.skeelCond) and [`Matrix.skeelCondMat`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SkeelCondition.html#Matrix.skeelCondMat): ‖ |A⁻¹||A||x| ‖∞ / ‖x‖∞ and ‖ |A⁻¹||A| ‖∞. They are compared with κ∞ and are the quantities in which the forward errors of substitution (§2.3) and refinement (Layer 5) are to be stated.
- **Geometry of singular subspaces**: complements of selected singular subspaces are the subspaces for the complementary selection ([`LinearMap.orthogonal_rightSingularSubspace`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SingularSubspace/Basic.html#LinearMap.orthogonal_rightSingularSubspace)). The corresponding projections intertwine A with its adjoint, and A expands or contracts each subspace according to the selected singular values. Wedin's proof runs on these facts, and they can be reused for other gap-based perturbation bounds.
- **Perturbed units in a normed ring**: a unit stays a unit under a relative perturbation of norm below one, and its inverse moves by a controlled amount ([`NormedRing.isUnit_add_of_norm_inv_mul_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/Units.html#NormedRing.isUnit_add_of_norm_inv_mul_lt_one)).

### Roadmap coverage

Layer 1 is partial. §1.4 is done. In §1.1 the definitions of Skeel's numbers, the componentwise forward error bound, the comparison cond(A, x) ≤ cond(A) ≤ κ∞(A), row-scaling invariance and optimal row scaling have landed. Still missing there are the componentwise sensitivity and condition number cond_(E,f), the formula for its limit, and the two-sided comparison with cond(A, x). §1.2 (inversion) and §1.3 (least squares) are untouched. Layers 2 through 6 are untouched: residuals and inner products on summation trees, substitution, LU and Cholesky, Householder QR, iterative refinement and orthogonal similarity reductions.

## The frontier

- **The componentwise condition number (§1.1)**: define the sensitivity as a supremum in ℝ≥0∞ and cond_(E,f) as its limit superior. Then prove `componentwiseCond_eq` (the upper bound is the forward error bound already proved; the lower bound is a sign-matrix attainment argument) and cond(A, x) ≤ cond_(|A|,|b|)(A, x) ≤ 2 cond(A, x).
- **Backward error of a residual on any summation tree (§2.1)**: the entry point to all rounding analysis. Every later layer consumes it. It needs the standard model, `roundingGamma` and `SumTree` from FloatingPointArithmetic.
- **Inner, matrix–vector and matrix products (§2.2) and substitution (§2.3)**: these follow §2.1. The forward error of substitution can then use the componentwise bound and Skeel's numbers that are already in place.
- **The condition number of inversion (§1.2)**: κ₂(A) as the relative condition number of X ↦ X⁻¹. This waits on `relativeCondition` and Rice's formula from MatrixFunctionsAndMatrixEquations.
- **Wedin's least squares perturbation theorem (§1.3)**: it needs `condTwo` and least squares solutions from MatrixFactorizationsAndSparseElimination §6.1.
