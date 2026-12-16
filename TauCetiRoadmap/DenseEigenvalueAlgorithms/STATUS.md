<!--tauceti-status:v1 {"roadmap":"DenseEigenvalueAlgorithms","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"existence of the real Schur form with prescribed block order (exists_orthogonal_isRealSchurForm, §1.2)","state":"partial"},{"id":"Layer 2","remaining":"the Hermitian dilation spectrum and eigenvectors (§2.2) and singular value interlacing under row or column deletion (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"QR phases, the normalized iteration and simultaneous iteration (§3.2); column flags and their convergence (§3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Householder Hessenberg reduction (§5.1); Wilkinson's shift and Wilkinson's convergence theorem (§5.4)","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"8d6f1d2f7724e9ac608bcbc346a99b3a34e017b46348a499a655239aa0065bce","roadmap":"DenseEigenvalueAlgorithms","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: DenseEigenvalueAlgorithms

This file documents the status of the DenseEigenvalueAlgorithms roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of the singular value decomposition (§2.1) is done, and so is the exact shifted QR step on Hessenberg matrices, deflation included (§§5.2–5.3). Real Schur forms, the QR iteration and Layer 5 as a whole are partial: the real Schur existence theorem, normalization and simultaneous iteration, Householder reduction and Wilkinson's shift are all missing. Convergence of the QR algorithm (Layer 4) and the Krylov and implicit Q theory (Layer 6) have not begun.

### Named results

- **The singular value decomposition** — every rectangular real or complex matrix `A` has unitary `U`, `V` such that `Uᴴ A V` is the rectangular diagonal of its singular values in decreasing order ([`exists_unitary_conjTranspose_mul_eq_singularValueDiagonal`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SingularValues/Decomposition.html#Matrix.exists_unitary_conjTranspose_mul_eq_singularValueDiagonal)).
- **Real triangularization** — a real matrix is orthogonally similar to an upper triangular matrix with diagonal `d` exactly when `d` enumerates its complex eigenvalues with multiplicity ([`exists_orthogonal_isUpperTriangular_diag_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Real.html#Matrix.exists_orthogonal_isUpperTriangular_diag_iff)).
- **The QR algorithm factors the powers of `A`** — for any exact QR iteration, the accumulated factors satisfy `Aᵏ = Pₖ Uₖ` with `Pₖ` unitary and `Uₖ` upper triangular ([`IsQRIteration.pow_eq_accumulatedQ_mul_accumulatedR`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/QRIteration.html#TauCeti.IsQRIteration.pow_eq_accumulatedQ_mul_accumulatedR)).
- **Unreduced shifted QR steps** — if `H` is unreduced Hessenberg and the shift `k` is not an eigenvalue, the step `R Q + k I` is again unreduced Hessenberg ([`IsUnreducedHessenberg.shiftedQRStep`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/HessenbergQRStep.html#Matrix.IsUnreducedHessenberg.shiftedQRStep)). Geometric multiplicity one is the key input: `H − μ I` has rank at least `n − 1` for every `μ` ([`le_rank_sub_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hessenberg/Basic.html#Matrix.IsUnreducedHessenberg.le_rank_sub_smul)).
- **Deflation at an eigenvalue shift** — when `k` is an eigenvalue of an unreduced Hessenberg `H`, every shifted QR step has last row `(0, …, 0, k)` ([`shiftedQRStep_apply_last_of_det_eq_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/HessenbergQRStep.html#Matrix.IsUnreducedHessenberg.shiftedQRStep_apply_last_of_det_eq_zero)), and its leading block stays unreduced ([`isUnreducedHessenberg_submatrix_castSucc_shiftedQRStep`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/HessenbergQRStep.html#Matrix.IsUnreducedHessenberg.isUnreducedHessenberg_submatrix_castSucc_shiftedQRStep)).

### Notable definitions and infrastructure

- **Real Schur forms** ([`IsRealSchurForm`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Real.html#Matrix.IsRealSchurForm)): block upper triangular, with blocks of order one or two and no real eigenvalue in the blocks of order two. This is the target shape for the existence theorem.
- **Exact QR iterations** ([`IsQRIteration`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/QRIteration.html#TauCeti.IsQRIteration), [`IsShiftedQRIteration`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/QRIteration.html#TauCeti.IsShiftedQRIteration)): predicates that allow an arbitrary QR factorization at each step, with accumulated products. The rest of Layers 3–5 is phrased in terms of them.
- **Unreduced Hessenberg and tridiagonal matrices** ([`IsUnreducedHessenberg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hessenberg/Basic.html#Matrix.IsUnreducedHessenberg), [`IsTridiagonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hessenberg/Basic.html#Matrix.IsTridiagonal)): the shapes that the shifted iteration, Wilkinson's theorem and the implicit Q theorem are stated for, with entry formulas for products with triangular matrices.

### Roadmap coverage

- **Partial: Layer 1.** §1.1 is done, and §1.2's fact that real Schur forms are Hessenberg is proved. The headline of §1.2, existence of a real Schur form with prescribed block order, is open.
- **Partial: Layer 2.** §2.1 is done in full, including uniqueness of the diagonal, the Gram eigenvalues, the rank and the Frobenius norm. The Hermitian dilation (§2.2) and singular value interlacing (§2.3) are untouched.
- **Partial: Layer 3.** §3.1 is done. §3.2 (phases, the normalized iteration, simultaneous iteration) and §3.3 (column flags) are untouched.
- **Partial: Layer 5.** §§5.2–5.3 are done. The README's single deflation theorem is proved as three separate statements, and its Hermitian-tridiagonal clause as two facts: a unitary step preserves Hermitian matrices, and a Hermitian Hessenberg matrix is tridiagonal. Householder reduction (§5.1) and Wilkinson's shift and theorem (§5.4) are untouched.
- **Untouched: Layers 4 and 6.**

## The frontier

- **Krylov matrices and the implicit Q theorem (§§6.1–6.3)** — nothing has landed. §6.1 and §6.2 need only Mathlib's Hessenberg and unitary API. Now that §5.2 is in place, the implicit shift in §6.3 waits only on §6.2.
- **Householder Hessenberg reduction (§5.1)** — reduction by `max(n − 2, 0)` reflectors to Hessenberg form, which is tridiagonal in the Hermitian case. It needs the reflectors of MatrixFactorizationsAndSparseElimination §5.1.
- **The real Schur form (§1.2)** — the existence theorem with prescribed block order. The definition, the block characteristic polynomial and the `2 × 2` criterion are ready. What remains is the induction that deflates by a real eigenvector or by the invariant real plane of a nonreal eigenvalue.
- **Wilkinson's shift and theorem (§5.4)** — the characterization of the shift is a direct computation. The convergence theorem for symmetric tridiagonal matrices needs Parlett's argument through the QL orientation, and it is the hardest target left in Layer 5.
- **Normalization and simultaneous iteration (§3.2)** — uniqueness of QR factorizations up to phases, and the positive-diagonal iteration. These rely on the QR uniqueness of MatrixFactorizationsAndSparseElimination §5.2, and they block all of Layer 4.
