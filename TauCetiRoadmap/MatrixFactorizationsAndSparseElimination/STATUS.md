<!--tauceti-status:v1 {"roadmap":"MatrixFactorizationsAndSparseElimination","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"involution identity is stated for the parametrized reflector 1 − c v vᴴ, not a standalone householder v","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"}],"readme_sha":"9ab9050726d489d80664b64e8d0ccea709b1278cb10e6c12f950850254d74cd1","roadmap":"MatrixFactorizationsAndSparseElimination","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: MatrixFactorizationsAndSparseElimination

This file documents the status of the MatrixFactorizationsAndSparseElimination roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer's prose targets are now proved. That covers the matrix conventions, LU with and without partial pivoting, growth factors, Householder QR, least squares and, as of this window, all of sparse elimination, including the attained Cholesky pattern and the reorderings of the elimination tree. What remains is bookkeeping against `Suggested.lean`, whose statements are partly realised under other names.

### Named results

- **Existence and uniqueness of the LU factorization** — over a field, a square matrix, singular or not, has exactly one LU factorization if and only if its proper leading principal minors are nonzero ([`existsUnique_isLU_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/LU.html#Matrix.existsUnique_isLU_iff)).
- **Pivoted LU factorization of every matrix** — some row permutation of every square matrix equals L U, with multipliers of modulus at most one and U nonsingular exactly when A is ([`exists_isLU_submatrix_norm_le_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PartialPivoting.html#Matrix.exists_isLU_submatrix_norm_le_one)).
- **The exponential growth bound for partial pivoting, attained by Wilkinson's matrix** — the growth factor of partial pivoting is at most 2^(n−1) ([`growthFactor_le_two_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GrowthFactor/PartialPivoting.html#Matrix.IsPartialPivotRun.growthFactor_le_two_pow)), and Wilkinson's matrix reaches it exactly ([`wilkinsonMatrix_growthFactor`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GrowthFactor/Wilkinson.html#Matrix.wilkinsonMatrix_growthFactor)).
- **The fill-path theorem of Rose, Tarjan and Lueker** — eliminating the vertices in order joins two vertices exactly when some walk connects them through smaller vertices only ([`filledGraph_adj_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/FilledGraph.html#SimpleGraph.filledGraph_adj_iff)).
- **The filled graph is attained** — every graph is the graph of a positive definite real matrix whose Cholesky factor is nonzero exactly at the filled edges below the diagonal ([`exists_posDefMatrix_cholesky_pattern`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Fill.html#TauCeti.exists_posDefMatrix_cholesky_pattern)). Behind it is the absence of cancellation when the off-diagonal entries are nonpositive ([`cholesky_ne_zero_iff_adj_filledGraph`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Fill.html#TauCeti.cholesky_ne_zero_iff_adj_filledGraph)).

### Notable definitions and infrastructure

- **Runs of partial pivoting** ([`IsPartialPivotRun`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PartialPivoting.html#Matrix.IsPartialPivotRun)) record the pivot rows and stages. A run [is elimination without pivoting on P A](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PartialPivoting.html#Matrix.IsPartialPivotRun.gaussReduced_submatrix), so the growth and fill results for unpivoted elimination carry over to the pivoted algorithm.
- **The growth factor** ([`growthFactor`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GrowthFactor.html#Matrix.growthFactor)) is taken over an arbitrary sequence of stages, so a single definition covers both algorithms.
- **The filled graph** ([`filledGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/FilledGraph.html#SimpleGraph.filledGraph)) is chordal and has the natural order as a perfect elimination ordering. It is exactly the Cholesky pattern in the sign-definite case, and it carries the elimination tree.

### Roadmap coverage

- **Layers 1 to 6 are done**, as before. Among their results is [uniqueness of the reduced QR factorization](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/QR.html#Matrix.existsUnique_isReducedQR) at full column rank. Layer 2 now also has [the pivot as a ratio of leading minors](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GaussianElimination.html#Matrix.gaussPivot_eq_det_leadingBlock_succ_div). One caveat carries over: Layer 5's involution identity is stated for the parametrized reflector 1 − c v vᴴ rather than for a standalone `householder v`.
- **Layer 7 is done.** §7.1 and the fill inclusions of §7.2 were already in place. The attained pattern now completes §7.2. §7.3 now has [equivalent reorderings](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Elimination/Reorder.html#SimpleGraph.filledGraph_map_of_isTopological), which keep the filled graph and the tree up to relabelling. It also has their matrix form: [the reordered Cholesky factor](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Fill.html#TauCeti.cholesky_eq_reindex_of_isTopological) and [an unchanged fill count](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Fill.html#TauCeti.card_filter_cholesky_ne_zero_eq_of_isTopological).

## The frontier

- **Reconciling `Suggested.lean`**: the roadmap counts as complete once every statement there is proved. Several suggested names do not occur in the tree, among them `isLeastSquaresSolution_tfae`, `exists_householder_mulVec_eq` and `householder_conjTranspose_and_mul_self`. Their content appears under other names, such as [`isLeastSquares_toEuclideanLin_tfae`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LeastSquares/Matrix.html#Matrix.isLeastSquares_toEuclideanLin_tfae). What remains is to confirm, statement by statement, that each one is covered, or to add the missing forms.
- **A standalone Householder reflector**: state the involution and unitarity identities for `householder v` itself, if the parametrized form is not accepted as meeting the target.
- **Beyond the boundary**: the README explicitly places fill-reducing orderings, symbolic factorization and the rounding errors of these algorithms outside this roadmap. They are not targets here.
