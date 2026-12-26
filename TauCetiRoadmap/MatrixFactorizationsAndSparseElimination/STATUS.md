<!--tauceti-status:v1 {"roadmap":"MatrixFactorizationsAndSparseElimination","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"the attained Cholesky pattern of n I − Adj(G) (§7.2); equivalent reorderings of the elimination tree and their matrix form (§7.3)","state":"partial"}],"readme_sha":"9ab9050726d489d80664b64e8d0ccea709b1278cb10e6c12f950850254d74cd1","roadmap":"MatrixFactorizationsAndSparseElimination","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: MatrixFactorizationsAndSparseElimination

This file documents the status of the MatrixFactorizationsAndSparseElimination roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All of dense elimination and factorization is done. That covers the matrix conventions, LU with and without partial pivoting, LDLᴴ, growth factors with the exponential bound and Wilkinson's matrix, Householder QR and least squares. Only sparse elimination (Layer 7) is partial. It lacks the attained Cholesky pattern and the reorderings of the elimination tree.

### Named results

- **Existence and uniqueness of the LU factorization**: over a field, a square matrix, singular or not, has exactly one LU factorization if and only if its proper leading principal minors are nonzero ([`existsUnique_isLU_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/LU.html#Matrix.existsUnique_isLU_iff)).
- **Pivoted LU factorization of every matrix**: some row permutation of every square matrix equals L U, with L unit lower triangular with multipliers of modulus at most one and U nonsingular exactly when A is ([`exists_isLU_submatrix_norm_le_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PartialPivoting.html#Matrix.exists_isLU_submatrix_norm_le_one)).
- **The exponential growth bound for partial pivoting, attained by Wilkinson's matrix**: after k stages the largest entry is at most 2^min(k, n−1) times that of A ([`growthFactor_le_two_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GrowthFactor/PartialPivoting.html#Matrix.IsPartialPivotRun.growthFactor_le_two_pow)). Wilkinson's matrix reaches growth exactly 2^(n−1) without any interchange ([`wilkinsonMatrix_growthFactor`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GrowthFactor/Wilkinson.html#Matrix.wilkinsonMatrix_growthFactor)).
- **Uniqueness of the reduced QR factorization**: at full column rank, the reduced factorization whose triangular factor has a positive real diagonal is unique ([`existsUnique_isReducedQR`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/QR.html#Matrix.existsUnique_isReducedQR)).
- **The fill-path theorem of Rose, Tarjan and Lueker**: eliminating the vertices in order joins two vertices exactly when some walk connects them through smaller vertices only ([`filledGraph_adj_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/FilledGraph.html#SimpleGraph.filledGraph_adj_iff)). On the matrix side, [the nonzeros of LU factors lie in the filled graph](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Fill.html#Matrix.IsLU.adj_filledGraph).

### Notable definitions and infrastructure

- **Runs of partial pivoting** ([`IsPartialPivotRun`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PartialPivoting.html#Matrix.IsPartialPivotRun)) record the pivot rows and stages. Because a run [is elimination without pivoting on P A](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PartialPivoting.html#Matrix.IsPartialPivotRun.gaussReduced_submatrix), every growth and fill result for unpivoted elimination transfers to the pivoted algorithm.
- **The growth factor** ([`growthFactor`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GrowthFactor.html#Matrix.growthFactor)) is taken over an arbitrary sequence of stages, so one definition serves both algorithms. Its general entry bound for multipliers of modulus at most τ, [(1 + τ)^min(m, i)](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GrowthFactor.html#Matrix.nnnorm_gaussReduced_apply_le_one_add_pow_mul), is what the 2^(n−1) bound specializes.
- **The filled graph** ([`filledGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/FilledGraph.html#SimpleGraph.filledGraph)) is chordal and has the natural order as a perfect elimination ordering. It bounds the fill of LU and Cholesky factors and carries the elimination tree.

### Roadmap coverage

- **Layers 1 to 6 are done.** Layer 1 includes the bounds of the spectral radius by the [spectral](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralRadius/NormBounds.html#Matrix.spectralRadius_map_le_l2_opNorm) and [ℓ∞](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralRadius/NormBounds.html#Matrix.spectralRadius_map_le_linfty_opNorm) operator norms. Layer 4 now has every headline. These are the stage and row bounds for partial pivoting, Wilkinson's matrix, [no interchanges under column dominance](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GrowthFactor/PartialPivoting.html#Matrix.noInterchange_of_diagDominant_cols), growth at most two under dominance, and growth one for positive definite matrices. Layer 5's involution identity is stated for the parametrized reflector 1 − c v vᴴ rather than for a standalone `householder v`.
- **Layer 7 is partial.** Elimination graphs and the filled graph (§7.1) are done. In §7.2 the LU and Cholesky fill inclusions are proved, but the attained pattern is not. In §7.3 Liu's theorem and row subtrees are proved, but equivalent reorderings and their matrix form are not.

## The frontier

- **The attained Cholesky pattern (§7.2)**: prove that n I − Adj(G) is positive definite and that its Cholesky factor is nonzero exactly at the edges of the filled graph below the diagonal. The fill inclusion [`cholesky_ne_zero_adj_filledGraph`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Fill.html#TauCeti.cholesky_ne_zero_adj_filledGraph) gives one direction. The other direction needs the sign argument that rules out cancellation.
- **Equivalent reorderings (§7.3)**: show that relabelling by a topological order of the elimination tree, such as a postorder, leaves the filled graph and the tree unchanged up to the relabelling. The fill-path theorem and Liu's theorem, its intended ingredients, are in place.
- **Matrix form and fill counts (§7.3)**: for a positive definite matrix and a topological reordering of its tree, the reordered matrix has the reordered Cholesky pattern and the same number of nonzeros in its factor. This needs both items above.
