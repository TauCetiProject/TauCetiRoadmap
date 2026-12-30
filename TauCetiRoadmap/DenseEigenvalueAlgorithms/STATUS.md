<!--tauceti-status:v1 {"roadmap":"DenseEigenvalueAlgorithms","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Wilkinson's theorem (tendsto_wilkinson, §5.4); possibly the Hermitian tridiagonal clause of Householder reduction (§5.1)","state":"partial"},{"id":"Layer 6","state":"done"}],"readme_sha":"89b617692adc52e2e295f2126e3be8d09e8319a60e5b0f02b626c4b6b11d814c","roadmap":"DenseEigenvalueAlgorithms","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: DenseEigenvalueAlgorithms

This file documents the status of the DenseEigenvalueAlgorithms roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Five of the six layers are done: real Schur forms, the singular value decomposition, the QR algorithm as an exact iteration, convergence of the unshifted QR algorithm, and Krylov matrices with the implicit Q theorem. Layer 5 is partial. It still lacks Wilkinson's theorem on the shifted symmetric tridiagonal iteration.

### Named results

- **The real Schur form with prescribed block order**: a real matrix is orthogonally similar to a real Schur form whose diagonal blocks have prescribed spectra, each a real number or a conjugate nonreal pair, exactly when those spectra add up to the spectrum of the matrix ([`exists_orthogonal_isRealSchurForm_aroots_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Real.html#Matrix.exists_orthogonal_isRealSchurForm_aroots_iff); plain existence is [`exists_orthogonal_isRealSchurForm`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Real.html#Matrix.exists_orthogonal_isRealSchurForm)).
- **The singular value decomposition**: every rectangular real or complex `A` has unitary `U`, `V` with `Uᴴ A V` the rectangular diagonal of its singular values ([`exists_unitary_conjTranspose_mul_eq_singularValueDiagonal`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SingularValues/Decomposition.html#Matrix.exists_unitary_conjTranspose_mul_eq_singularValueDiagonal)). Interlacing holds for the deletion of any number of columns or rows.
- **Convergence of the unshifted QR algorithm**: for `A = X D X⁻¹` with eigenvalues of strictly decreasing modulus and `X⁻¹` with nonzero leading minors, the iterates converge up to phases, with the eigenvalues appearing on the diagonal in order of decreasing modulus ([`IsQRIteration.tendsto_diag_and_tendsto_below`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/UnshiftedConvergence.html#TauCeti.IsQRIteration.tendsto_diag_and_tendsto_below)).
- **The symmetric QR algorithm with its rate**: for a real symmetric matrix, the iterates approach the diagonal of eigenvalues at rate `cᵏ`, where `c` is the largest ratio of consecutive moduli and the smallest eigenvalue may be zero ([`IsQRIteration.norm_sub_diagonal_le_of_isSymm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/SymmetricConvergence.html#TauCeti.IsQRIteration.norm_sub_diagonal_le_of_isSymm)).
- **The implicit Q theorem**: a unitary Hessenberg reduction whose subdiagonal is nonzero except possibly at the last entry is determined by its first column up to a phase matrix, so the implicitly shifted step reproduces `R Q + k I` for every shift ([`exists_phase_eq_mul_of_isUpperHessenberg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/ImplicitQ.html#TauCeti.exists_phase_eq_mul_of_isUpperHessenberg)).

### Notable definitions and infrastructure

- **Exact QR iterations** ([`IsQRIteration`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/QRIteration.html#TauCeti.IsQRIteration)): a predicate that admits any QR factorization at each step. Every convergence theorem is therefore stated up to phases and holds for all choices of factors.
- **Unitary block triangularization** ([`exists_unitary_blockTriangular_charpoly_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Block.html#Matrix.exists_unitary_blockTriangular_charpoly_iff)): a general ordered block form, built on the characterization of [characteristic polynomials of invariant subspaces](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Charpoly/InvariantSubspace.html#LinearMap.exists_invariant_charpoly_restrict_eq_iff) as the monic divisors. The real Schur form is its real case.
- **Wilkinson's shift** ([`wilkinsonShift`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/WilkinsonShift.html#TauCeti.wilkinsonShift)): the source's formula, proved to be the eigenvalue of the trailing `2 × 2` block nearest to its last diagonal entry. It is what the open Wilkinson theorem needs.

### Roadmap coverage

- **Done: Layers 1, 2, 3, 4 and 6.** Layer 1 gained the real Schur form with prescribed block order (§1.2), including the facts that [nonzero subdiagonal entries lie only in blocks of order two](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Real.html#Matrix.IsRealSchurForm.card_eq_two_of_apply_ne_zero) and that the form is upper Hessenberg. Layer 4 gained the real symmetric case with rate (§4.3).
- **Partial: Layer 5.** Householder reduction (§5.1), the shifted step with deflation (§5.2), the shifted iteration (§5.3) and Wilkinson's shift are done. Wilkinson's theorem (§5.4) is missing. From the supplied material it is still unclear whether the Householder theorem states the Hermitian tridiagonal clause of §5.1.

## The frontier

- **Wilkinson's theorem (§5.4)**: for a real symmetric unreduced tridiagonal matrix, show that the last subdiagonal entry of the iteration with Wilkinson's shift tends to `0`. The tree has no `tendsto_wilkinson`. The shift, the deflation step and the shifted accumulation identities are in place. What remains is Parlett's argument through the QL orientation and the residual of shifted inverse iteration. This is the last headline of the roadmap and the hardest one.
- **The Hermitian case of Householder reduction (§5.1)**: if [`exists_householder_isUpperHessenberg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hessenberg/Householder.html#Matrix.exists_householder_isUpperHessenberg) does not already say that `Qᴴ A Q` is Hermitian tridiagonal for Hermitian `A`, the clause is a corollary of [`IsHermitian.isTridiagonal_of_isUpperHessenberg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hessenberg/Basic.html#Matrix.IsHermitian.isTridiagonal_of_isUpperHessenberg).
