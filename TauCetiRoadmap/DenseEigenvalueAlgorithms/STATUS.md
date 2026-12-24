<!--tauceti-status:v1 {"roadmap":"DenseEigenvalueAlgorithms","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d","ts":"2026-12-17T08:57:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"existence of the real Schur form with prescribed block order (exists_orthogonal_isRealSchurForm, §1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"column flags of the accumulated Q factors and their convergence via subspace iteration (§3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Householder Hessenberg reduction (§5.1); Wilkinson's shift and Wilkinson's convergence theorem (§5.4)","state":"partial"},{"id":"Layer 6","remaining":"the Krylov form of a Hessenberg reduction, conjTranspose_mul_krylovMatrix (§6.1)","state":"partial"}],"readme_sha":"8d6f1d2f7724e9ac608bcbc346a99b3a34e017b46348a499a655239aa0065bce","roadmap":"DenseEigenvalueAlgorithms","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d"}-->
# Status: DenseEigenvalueAlgorithms

This file documents the status of the DenseEigenvalueAlgorithms roadmap up until `8e0c5c9` (2026-12-17T08:57:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The singular value decomposition layer is done, including the Hermitian dilation and interlacing. The exact QR algorithm, the shifted Hessenberg step and the implicit Q theorem are each in place except for one piece. Layers 1, 3, 5 and 6 are partial: they lack the real Schur existence theorem, column flags, Householder reduction with Wilkinson's shift, and Krylov matrices. Convergence of the QR algorithm (Layer 4) has not begun.

### Named results

- **The singular value decomposition**: every rectangular real or complex matrix `A` has unitary `U`, `V` such that `Uᴴ A V` is the rectangular diagonal of its singular values in decreasing order ([`exists_unitary_conjTranspose_mul_eq_singularValueDiagonal`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SingularValues/Decomposition.html#Matrix.exists_unitary_conjTranspose_mul_eq_singularValueDiagonal)).
- **Interlacing of singular values**: if `B` keeps some of the columns of `A`, then `σ_{i+d}(A) ≤ σᵢ(B) ≤ σᵢ(A)`, where `d` is the number of deleted columns. The same holds for rows. This is more general than the single deletion the README asks for ([`singularValues_submatrix_interlace`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SingularValues/Interlacing.html#Matrix.singularValues_submatrix_interlace), [`singularValues_submatrix_rows_interlace`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SingularValues/Interlacing.html#Matrix.singularValues_submatrix_rows_interlace)).
- **The QR algorithm is simultaneous iteration**: with positive diagonals, the accumulated factors of the QR iteration are the iterates of simultaneous iteration and the products of its triangular factors ([`IsQRIteration.eq_simultaneousIteration`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/SimultaneousIteration.html#TauCeti.IsQRIteration.eq_simultaneousIteration)). It rests on uniqueness of QR factorizations up to a phase matrix ([`exists_phase_of_mul_eq_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/QR.html#TauCeti.exists_phase_of_mul_eq_mul)).
- **Deflation at an eigenvalue shift**: when `k` is an eigenvalue of an unreduced Hessenberg `H`, every shifted QR step has last row `(0, …, 0, k)` ([`shiftedQRStep_apply_last_of_det_eq_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/HessenbergQRStep.html#Matrix.IsUnreducedHessenberg.shiftedQRStep_apply_last_of_det_eq_zero)). For a shift that is not an eigenvalue, the step stays unreduced instead ([`IsUnreducedHessenberg.shiftedQRStep`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/HessenbergQRStep.html#Matrix.IsUnreducedHessenberg.shiftedQRStep)).
- **The implicit Q theorem**: a unitary reduction to Hessenberg form whose subdiagonal is nonzero except possibly at the last entry is determined by its first column, up to a phase matrix ([`exists_phase_eq_mul_of_isUpperHessenberg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/ImplicitQ.html#TauCeti.exists_phase_eq_mul_of_isUpperHessenberg)). As a consequence, the implicitly shifted step reproduces `R Q + k I` for every shift ([`exists_phase_eq_shiftedQRStep`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/ImplicitQ.html#TauCeti.exists_phase_eq_shiftedQRStep)).

### Notable definitions and infrastructure

- **Exact QR iterations** ([`IsQRIteration`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/QRIteration.html#TauCeti.IsQRIteration), [`IsSimultaneousIteration`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/SimultaneousIteration.html#TauCeti.IsSimultaneousIteration)): predicates that allow any QR factorization at each step. Because they work with any factorization, the convergence theory of Layer 4 can be stated invariantly under phases or for the normalized iteration.
- **Unreduced Hessenberg and tridiagonal matrices** ([`IsUnreducedHessenberg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hessenberg/Basic.html#Matrix.IsUnreducedHessenberg), [`IsTridiagonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hessenberg/Basic.html#Matrix.IsTridiagonal)): the shapes for which the shifted step, Wilkinson's theorem and the implicit Q theorem are stated.
- **Real Schur forms** ([`IsRealSchurForm`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Real.html#Matrix.IsRealSchurForm)): block upper triangular, with blocks of order one or two and no real eigenvalue in the blocks of order two. This is the target shape for the existence theorem that is still missing.

### Roadmap coverage

- **Done: Layer 2.** This covers §2.1 in full, the Hermitian dilation's spectrum, ordered eigenvalues and eigenvectors (§2.2), and interlacing for both rows and columns (§2.3).
- **Partial: Layer 1.** §1.1 is done ([real triangularization](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Real.html#Matrix.exists_orthogonal_isUpperTriangular_diag_iff)), and so is the fact that real Schur forms are Hessenberg. Existence of a real Schur form with prescribed block order is missing.
- **Partial: Layer 3.** §§3.1–3.2 are done. Column flags and their convergence (§3.3) are missing.
- **Partial: Layer 5.** §§5.2–5.3 are done. The README's deflation theorem is split across three statements. Householder reduction (§5.1) and Wilkinson's shift and theorem (§5.4) are missing.
- **Partial: Layer 6.** §§6.2–6.3 are done. The Krylov form of a Hessenberg reduction (§6.1) is missing.
- **Untouched: Layer 4.**

## The frontier

- **Krylov form of a reduction (§6.1)**: `Qᴴ K(A, q₀) = K(H, e₀)` is upper triangular with the products of the subdiagonal on its diagonal. It needs only the Hessenberg and unitary API, and it is the last piece of Layer 6.
- **Convergence of the unshifted QR algorithm (Layer 4)**: the QR uniqueness up to phases and the factorization of powers it was waiting on are now in place. What remains is the source's argument: write `X⁻¹` as an LU factorization, show `Dᵏ L D⁻ᵏ → I`, and compare the two QR factorizations of `Aᵏ`. After that come the diagonal limits (§4.2) and the symmetric rate (§4.3).
- **Column flags (§3.3)**: the span identity follows from `Aᵏ = Pₖ Uₖ`. Its convergence can use the subspace iteration bound that is already present ([`exists_projectionGap_map_pow_dominantSubspace_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SubspaceIteration/Basic.html#Module.End.exists_projectionGap_map_pow_dominantSubspace_le)).
- **Householder Hessenberg reduction (§5.1)**: reflectors that introduce zeros exist ([`exists_reflection_mulVec_eq_single`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/UnitaryGroup/Householder/Reflector.html#Matrix.unitaryGroupOf.exists_reflection_mulVec_eq_single)). The reduction by `max(n − 2, 0)` of them, tridiagonal in the Hermitian case, is not. Wilkinson's shift and theorem (§5.4) also remain; the theorem is the hardest target in Layer 5.
- **The real Schur form (§1.2)**: the induction that deflates by a real eigenvector or by the invariant real plane of a nonreal eigenvalue, with the blocks in a prescribed order.
