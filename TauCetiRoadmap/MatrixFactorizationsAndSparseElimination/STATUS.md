<!--tauceti-status:v1 {"roadmap":"MatrixFactorizationsAndSparseElimination","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c","ts":"2026-12-09T21:47:57Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"complexification keeps the spectral norm; spectral radius bounded by the spectral and ℓ∞ operator norms","state":"partial"},{"id":"Layer 2","remaining":"the LDLᴴ decomposition as an LU factorization (§2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"reflectors as involutions (H H = I) in §5.1 not established here; zeros and Hermitian property are proved","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"fill of LU and Cholesky factors and the attained pattern (§7.2); equivalent reorderings and matrix form (§7.3)","state":"partial"}],"readme_sha":"9ab9050726d489d80664b64e8d0ccea709b1278cb10e6c12f950850254d74cd1","roadmap":"MatrixFactorizationsAndSparseElimination","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c"}-->
# Status: MatrixFactorizationsAndSparseElimination

This file documents the status of the MatrixFactorizationsAndSparseElimination roadmap up until `a225105` (2026-12-09T21:47:57Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Least squares (Layer 6) is done. The LU and QR factorizations are proved, Gaussian elimination is complete as an algorithm, and the graph theory of sparse elimination is largely in place. Layers 1, 2, 5 and 7 each lack a few headlines. Partial pivoting and growth factors have not begun.

### Named results

- **Existence and uniqueness of the LU factorization**: over a field, a square matrix, singular or not, has exactly one LU factorization if and only if its proper leading principal minors are nonzero ([`existsUnique_isLU_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/LU.html#Matrix.existsUnique_isLU_iff)).
- **Gaussian elimination computes the LU factorization**: when elimination without pivoting meets no zero pivot, A is the product of the unit lower triangular matrix of multipliers and the final reduced matrix ([`isLU_gaussLower_gaussReduced`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GaussianElimination.html#Matrix.isLU_gaussLower_gaussReduced)). The intermediate matrices are Schur complements, and the pivots are nonzero exactly when the leading minors are ([`gaussPivot_ne_zero_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GaussianElimination.html#Matrix.gaussPivot_ne_zero_iff)).
- **Uniqueness of the reduced QR factorization**: at full column rank, the reduced factorization whose triangular factor has a positive real diagonal is unique ([`existsUnique_isReducedQR`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/QR.html#Matrix.existsUnique_isReducedQR)). The full factorization exists for every matrix of any shape ([`exists_unitary_mul_upperTrapezoidal`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/QR.html#Matrix.exists_unitary_mul_upperTrapezoidal)).
- **The fill-path theorem of Rose, Tarjan and Lueker**: eliminating the vertices in order joins two vertices exactly when some walk in the original graph connects them through smaller vertices only ([`filledGraph_adj_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/FilledGraph.html#SimpleGraph.filledGraph_adj_iff)).
- **Liu's theorem**: every edge of the filled graph joins a vertex to one of its proper ancestors in the elimination tree ([`transGen_isEtreeParent_of_adj`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Elimination/Tree.html#SimpleGraph.transGen_isEtreeParent_of_adj)). This form is stronger than the source's version, which covers only the edges of the original graph. It yields the row subtree theorem ([`rowStructure_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Elimination/Tree.html#SimpleGraph.rowStructure_iff)).

### Notable definitions and infrastructure

- **The stages of elimination** ([`gaussReduced`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GaussianElimination.html#Matrix.gaussReduced), [`gaussLower`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GaussianElimination.html#Matrix.gaussLower)) are what partial pivoting, the growth factors and the matrix side of sparse elimination are meant to reuse.
- **The filled graph** ([`filledGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/FilledGraph.html#SimpleGraph.filledGraph)) is the union of the elimination graphs. It is chordal, and the natural order is a perfect elimination ordering for it. It is the target that the fill of LU and Cholesky factors will be compared against.
- **The reduced QR predicate** ([`IsReducedQR`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/QR.html#Matrix.IsReducedQR)) carries the Gram identity RᴴR = AᴴA and the equality of ranges. Through these, [least squares is solved by QR](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LeastSquares/QR.html#Matrix.isLeastSquares_toEuclideanLin_iff_of_isReducedQR) as x = R⁻¹Qᴴb.

### Roadmap coverage

- **Layer 6 is done**: the least-squares characterizations and the QR solution.
- **Layer 1 is partial**: the spectra, the spectral norm as largest singular value and [the condition number as σ₀/σ_(N−1)](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ConditionNumber.html#Matrix.conditionNumber_eq_singularValues_div) are proved. Complexification preserving the spectral norm and the spectral radius bounds are not.
- **Layer 2 is partial**: §2.1 and §2.2 are done, but LDLᴴ as an LU factorization (§2.3) has not landed.
- **Layer 5 is partial**: QR (§5.2) is done. Reflectors are built as reflections in the unitary group, and they [introduce zeros](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/UnitaryGroup/Householder/Reflector.html#Matrix.unitaryGroupOf.exists_reflection_mulVec_eq_single) and are Hermitian for the standard inner product. Whether the involution identity H H = I holds is not established here.
- **Layer 7 is partial**: §7.1 is done, and Liu's theorem and row subtrees from §7.3 are proved. The fill of factorizations (§7.2) and equivalent reorderings have not landed.
- **Layers 3 and 4 are untouched.**

## The frontier

- **LDLᴴ as an LU factorization (§2.3)**: this is the last headline of Layer 2, one step from Mathlib's `LDL` decomposition.
- **Fill of factorizations (§7.2)**: show that nonzeros of L and U lie in the filled graph, the same for Cholesky, and that some positive definite matrix attains the filled pattern exactly. Both prerequisites, elimination (§2.2) and the filled graph (§7.1), are now in place. The Cholesky case also needs §2.3.
- **Partial pivoting (Layer 3)**: pivot runs, P A = L U with multipliers of modulus at most one, and a pivoted factorization of every matrix. This is built on `gaussStep`, and the growth bounds of Layer 4 (2^(n−1), Wilkinson's matrix, diagonal dominance, positive definiteness) wait on it.
- **Equivalent reorderings (§7.3)**: show that a topological relabelling of the elimination tree preserves the filled graph and the tree, then give the matrix form. The matrix form also needs §7.2.
- **The rest of Layer 1**: complexification preserves the spectral norm, and the spectral radius is bounded by the spectral and ℓ∞ operator norms.
