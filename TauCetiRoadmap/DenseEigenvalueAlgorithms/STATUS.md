<!--tauceti-status:v1 {"roadmap":"DenseEigenvalueAlgorithms","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"existence of the real Schur form with prescribed block order (exists_orthogonal_isRealSchurForm, §1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"O(r^k) convergence of the column flags to the dominant invariant subspace (§3.3, second headline)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Householder Hessenberg reduction (§5.1); Wilkinson's convergence theorem (tendsto_wilkinson, §5.4)","state":"partial"},{"id":"Layer 6","state":"done"}],"readme_sha":"8d6f1d2f7724e9ac608bcbc346a99b3a34e017b46348a499a655239aa0065bce","roadmap":"DenseEigenvalueAlgorithms","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: DenseEigenvalueAlgorithms

This file documents the status of the DenseEigenvalueAlgorithms roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The singular value decomposition (Layer 2) and the Krylov and implicit Q layer (Layer 6) are done. The exact QR algorithm, real Schur forms and the shifted Hessenberg theory each lack one or two headlines: convergence of the column flags, existence of the real Schur form, Householder reduction and Wilkinson's theorem. Convergence of the unshifted QR algorithm (Layer 4) has not begun.

### Named results

- **The singular value decomposition** — every rectangular real or complex matrix `A` has unitary `U`, `V` with `Uᴴ A V` the rectangular diagonal of its singular values in decreasing order ([`exists_unitary_conjTranspose_mul_eq_singularValueDiagonal`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SingularValues/Decomposition.html#Matrix.exists_unitary_conjTranspose_mul_eq_singularValueDiagonal)). Interlacing under deletion of any number of columns or rows goes beyond the single deletion the README asks for ([`singularValues_submatrix_interlace`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SingularValues/Interlacing.html#Matrix.singularValues_submatrix_interlace)).
- **The QR algorithm is simultaneous iteration** — with positive diagonals, the accumulated factors of the QR iteration are the iterates of simultaneous iteration ([`IsQRIteration.eq_simultaneousIteration`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/SimultaneousIteration.html#TauCeti.IsQRIteration.eq_simultaneousIteration)). For nonsingular `A`, the first `j` columns of `Pₖ` span `Aᵏ` applied to the first `j` coordinate vectors ([`IsQRIteration.span_accumulatedQ_cols`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/ColumnFlag.html#TauCeti.IsQRIteration.span_accumulatedQ_cols)).
- **Deflation at an eigenvalue shift** — when `k` is an eigenvalue of an unreduced Hessenberg `H`, every shifted QR step has last row `(0, …, 0, k)` ([`shiftedQRStep_apply_last_of_det_eq_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/HessenbergQRStep.html#Matrix.IsUnreducedHessenberg.shiftedQRStep_apply_last_of_det_eq_zero)).
- **The implicit Q theorem** — a unitary Hessenberg reduction whose subdiagonal is nonzero except possibly at the last entry is determined by its first column up to a phase matrix ([`exists_phase_eq_mul_of_isUpperHessenberg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/ImplicitQ.html#TauCeti.exists_phase_eq_mul_of_isUpperHessenberg)). As a consequence the implicitly shifted step reproduces `R Q + k I` for every shift ([`exists_phase_eq_shiftedQRStep`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/ImplicitQ.html#TauCeti.exists_phase_eq_shiftedQRStep)).
- **The Krylov form of a Hessenberg reduction** — if `H = Qᴴ A Q` is upper Hessenberg, then `Qᴴ K(A, q₀) = K(H, e₀)` is upper triangular with the products of the subdiagonal on its diagonal, so `K(A, q₀) = Q K(H, e₀)` is a QR factorization of the Krylov matrix ([`conjTranspose_mul_krylovMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/KrylovMatrix.html#Matrix.conjTranspose_mul_krylovMatrix)).

### Notable definitions and infrastructure

- **Exact QR iterations** ([`IsQRIteration`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/QRIteration.html#TauCeti.IsQRIteration)): a predicate that allows any QR factorization at each step, so that the convergence theory of Layer 4 can be stated invariantly under phases or for the normalized iteration.
- **Wilkinson's shift** ([`wilkinsonShift`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/WilkinsonShift.html#TauCeti.wilkinsonShift)): the source's formula, proved to be the eigenvalue of the trailing `2 × 2` block nearest to `c`, the smaller one on a tie ([`wilkinsonShift_spec`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/WilkinsonShift.html#TauCeti.wilkinsonShift_spec)).
- **Real Schur forms** ([`IsRealSchurForm`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Real.html#Matrix.IsRealSchurForm)): block upper triangular, with blocks of order one or two and no real eigenvalue in the blocks of order two. They are the target shape for the existence theorem.

### Roadmap coverage

- **Done: Layers 2 and 6.** Layer 2 covers the decomposition and its corollaries, the Hermitian dilation, and interlacing. Layer 6 covers the Krylov form (§6.1), the implicit Q theorem (§6.2) and the implicit shift (§6.3).
- **Partial: Layer 1.** Real triangularization ([`exists_orthogonal_isUpperTriangular_diag_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Real.html#Matrix.exists_orthogonal_isUpperTriangular_diag_iff)) and the 2 × 2 block criterion (§1.1) are done. The existence of a real Schur form with prescribed block order (§1.2) is missing.
- **Partial: Layer 3.** §§3.1–3.2 and the column-flag identity of §3.3 are done. The convergence of the flags is missing.
- **Partial: Layer 5.** §§5.2–5.3 and the shift half of §5.4 are done. Householder reduction (§5.1) and Wilkinson's theorem are missing.
- **Untouched: Layer 4.**

## The frontier

- **Convergence of the column flags (§3.3)**: the gap between the span of the first `j` columns of `Pₖ` and the dominant invariant subspace is `O(rᵏ)`. The span identity is now in place, and the subspace iteration bound ([`exists_projectionGap_map_pow_dominantSubspace_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SubspaceIteration/Basic.html#Module.End.exists_projectionGap_map_pow_dominantSubspace_le)) supplies the rest, with `W` the coordinate span.
- **Convergence of the unshifted QR algorithm (Layer 4)**: everything it waits on is present, namely QR uniqueness up to phases and the factorization `Aᵏ = Pₖ Uₖ`. What remains is the source's argument: factor `X⁻¹ = L R` as an LU factorization, show `Dᵏ L D⁻ᵏ → I`, and compare the two QR factorizations of `Aᵏ`. Then come the diagonal limits (§4.2) and the symmetric rate `cᵏ` (§4.3).
- **Householder Hessenberg reduction (§5.1)**: reflectors that introduce zeros exist ([`exists_reflection_mulVec_eq_single`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/UnitaryGroup/Householder/Reflector.html#Matrix.unitaryGroupOf.exists_reflection_mulVec_eq_single)). The reduction by `max(n − 2, 0)` of them, tridiagonal in the Hermitian case, does not.
- **Wilkinson's theorem (§5.4)**: with the shift now characterized, what remains is to show that the last subdiagonal entry of the shifted iteration on a real symmetric unreduced tridiagonal matrix tends to `0`. It is the hardest target in Layer 5.
- **The real Schur form (§1.2)**: the induction that deflates by a real unit eigenvector, or by the invariant real plane of a nonreal eigenvalue, with the blocks in a prescribed order.
