<!--tauceti-status:v1 {"roadmap":"MatrixFactorizationsAndSparseElimination","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"2^(n−1) stage and row bounds for partial pivoting (§4.2); Wilkinson's matrix (§4.3); no interchanges under column dominance (§4.4)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"the attained Cholesky pattern (§7.2); equivalent reorderings of the elimination tree and their matrix form (§7.3)","state":"partial"}],"readme_sha":"9ab9050726d489d80664b64e8d0ccea709b1278cb10e6c12f950850254d74cd1","roadmap":"MatrixFactorizationsAndSparseElimination","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: MatrixFactorizationsAndSparseElimination

This file documents the status of the MatrixFactorizationsAndSparseElimination roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The dense factorizations are complete: LU with and without partial pivoting, LDLᴴ, Householder QR and least squares. This also completes the matrix conventions of Layer 1. Two layers are partial. Growth factors (Layer 4) lack every partial-pivoting bound and Wilkinson's matrix. Sparse elimination (Layer 7) lacks the attained Cholesky pattern and the reorderings of the elimination tree.

### Named results

- **Existence and uniqueness of the LU factorization**: over a field, a square matrix, singular or not, has exactly one LU factorization if and only if its proper leading principal minors are nonzero ([`existsUnique_isLU_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/LU.html#Matrix.existsUnique_isLU_iff)).
- **Pivoted LU factorization of every matrix**: for every square matrix, some row permutation equals L U with L unit lower triangular with multipliers of modulus at most one, and U nonsingular exactly when A is ([`exists_isLU_submatrix_norm_le_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PartialPivoting.html#Matrix.exists_isLU_submatrix_norm_le_one)). Partial pivoting is shown to be [elimination without pivoting on P A](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PartialPivoting.html#Matrix.IsPartialPivotRun.gaussReduced_submatrix).
- **Growth under diagonal dominance**: elimination without pivoting keeps a matrix that is diagonally dominant by rows or by columns dominant at every stage, and its growth factor is at most two ([`growthFactor_le_two_of_diagDominant`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GrowthFactor.html#Matrix.growthFactor_le_two_of_diagDominant)). For positive definite matrices the growth factor is [exactly one](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GrowthFactor.html#Matrix.growthFactor_eq_one_of_posDef).
- **Uniqueness of the reduced QR factorization**: at full column rank, the reduced factorization whose triangular factor has a positive real diagonal is unique ([`existsUnique_isReducedQR`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/QR.html#Matrix.existsUnique_isReducedQR)).
- **The fill-path theorem of Rose, Tarjan and Lueker**: eliminating the vertices in order joins two vertices exactly when some walk connects them through smaller vertices only ([`filledGraph_adj_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/FilledGraph.html#SimpleGraph.filledGraph_adj_iff)). On the matrix side, [the nonzeros of LU factors lie in the filled graph](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Fill.html#Matrix.IsLU.adj_filledGraph).

### Notable definitions and infrastructure

- **Runs of partial pivoting** ([`IsPartialPivotRun`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PartialPivoting.html#Matrix.IsPartialPivotRun)) record the pivot rows and the stages, with [`pivotPerm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PartialPivoting.html#TauCeti.pivotPerm) as the accumulated interchange. The exponential growth bound and Wilkinson's matrix are meant to be stated on them.
- **The growth factor** ([`growthFactor`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GrowthFactor.html#Matrix.growthFactor)) is taken over an arbitrary sequence of stages, so the same definition serves elimination with and without pivoting. The one-stage entry bound [`norm_gaussStep_apply_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GrowthFactor.html#Matrix.norm_gaussStep_apply_le) is the step the 2^(n−1) bound needs.
- **The filled graph** ([`filledGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/FilledGraph.html#SimpleGraph.filledGraph)) is chordal and has the natural order as a perfect elimination ordering. It now bounds the fill of LU and Cholesky factors.

### Roadmap coverage

- **Layers 1, 2, 3, 5 and 6 are done.**
  - Layer 1's last items are in the tree: [complexification keeps the spectral norm](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/L2OpNorm.html#Matrix.l2_opNorm_map_ofReal), and the spectral radius is bounded by the [spectral](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralRadius/NormBounds.html#Matrix.spectralRadius_map_le_l2_opNorm) and [ℓ∞](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralRadius/NormBounds.html#Matrix.spectralRadius_map_le_linfty_opNorm) operator norms.
  - Layer 2 closed with [LDLᴴ as an LU factorization](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/LDL.html#Matrix.PosDef.isLU_ldl).
  - Layer 5's involution identity is [`one_sub_smul_vecMulVec_mem_unitary`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/UnitaryGroup/Householder/Basic.html#Matrix.one_sub_smul_vecMulVec_mem_unitary). It says that 1 − c v vᴴ with c² vᴴv = 2c is a Hermitian unitary involution. It is stated for that parametrized form rather than for a standalone `householder v`.
- **Layer 4 is partial.** The definitions, both diagonal-dominance headlines and growth one for positive definite matrices are proved. Three results are absent: the exponential bound and row bound for partial pivoting (§4.2), Wilkinson's matrix (§4.3), and the absence of interchanges under column dominance.
- **Layer 7 is partial.** Elimination graphs (§7.1) are done. Liu's theorem and row subtrees are proved, and the LU and Cholesky fill inclusions are in place. The attained Cholesky pattern (§7.2), equivalent reorderings and their matrix form (§7.3) are absent.

## The frontier

- **The exponential growth bound (§4.2)**: prove that after k stages of partial pivoting the largest entry is at most 2^min(k, n−1) times that of A, together with the row bound on U. Runs, multipliers of modulus at most one and the one-stage entry bound are all in place.
- **Wilkinson's matrix (§4.3)**: show that under the smallest-index tie rule partial pivoting makes no interchange and attains growth 2^(n−1). This follows the bound of §4.2.
- **No interchanges under column dominance (§4.4)**: show that for a matrix dominant by columns the pivot dominates its column at every stage, so partial pivoting with the smallest-index rule never interchanges. The preservation of dominance it needs is already proved.
- **The attained Cholesky pattern (§7.2)**: prove that n I − Adj(G) is positive definite and its Cholesky factor is nonzero exactly at the edges of the filled graph, so that no cancellation occurs.
- **Equivalent reorderings (§7.3)**: show that a topological relabelling of the elimination tree preserves the filled graph and the tree. Then prove the matrix form, which also needs the attained pattern.
