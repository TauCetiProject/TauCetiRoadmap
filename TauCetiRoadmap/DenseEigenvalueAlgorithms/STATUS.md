<!--tauceti-status:v1 {"roadmap":"DenseEigenvalueAlgorithms","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"existence of the real Schur form with prescribed block order (exists_orthogonal_isRealSchurForm, §1.2)","state":"partial"},{"id":"Layer 2","remaining":"the Hermitian dilation spectrum and eigenvectors (§2.2) and singular value interlacing under row or column deletion (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"QR phases, the normalized iteration and simultaneous iteration (§3.2); column flags and their convergence (§3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Householder Hessenberg reduction, Hessenberg preservation, rank bound, unreduced steps and deflation (§5.2), Wilkinson's shift and theorem","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"4103c8c6a0af311d6063164de5e226576471f7400362f6750f2c87419b619214","roadmap":"DenseEigenvalueAlgorithms","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: DenseEigenvalueAlgorithms

This file documents the status of the DenseEigenvalueAlgorithms roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of the singular value decomposition (§2.1) is done. Real Schur forms, the exact QR iteration and the shifted iteration are partial: the definitions and the first identities are in place, but the existence theorem for the real Schur form and everything about normalization and simultaneous iteration are missing. Convergence of the QR algorithm (Layer 4) and the Krylov and implicit Q theory (Layer 6) have not begun.

### Named results

- **The singular value decomposition** — every rectangular real or complex matrix `A` has unitary `U`, `V` (orthogonal over `ℝ`) with `Uᴴ A V` the rectangular diagonal of its singular values in decreasing order ([`exists_unitary_conjTranspose_mul_eq_singularValueDiagonal`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SingularValues/Decomposition.html#Matrix.exists_unitary_conjTranspose_mul_eq_singularValueDiagonal)).
- **Uniqueness of the singular value diagonal** — in any two-sided unitary diagonalization with nonnegative decreasing diagonal, the diagonal entries are the singular values ([`singularValues_eq_of_conjTranspose_mul_eq_rectDiagonal`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SingularValues/Decomposition.html#Matrix.singularValues_eq_of_conjTranspose_mul_eq_rectDiagonal)).
- **Singular values as Gram eigenvalues** — the squared singular values are the decreasing eigenvalues of both `Aᴴ A` and `A Aᴴ`, padded by zeros. From this come the rank as the number of nonzero singular values, the Frobenius norm identity and the Hermitian case ([`sq_singularValues_eq_eigenvalues₀`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Gram.html#Matrix.sq_singularValues_eq_eigenvalues₀)).
- **Real triangularization** — a real matrix is orthogonally similar to an upper triangular matrix with diagonal `d` exactly when `d` enumerates its complex eigenvalues with multiplicity, so any order of a real spectrum can be realized ([`exists_orthogonal_isUpperTriangular_diag_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Real.html#Matrix.exists_orthogonal_isUpperTriangular_diag_iff)).
- **The QR algorithm factors the powers of `A`** — for any exact QR iteration, the accumulated factors satisfy `Aᵏ = Pₖ Uₖ` with `Pₖ` unitary and `Uₖ` upper triangular, without assuming `A` nonsingular ([`IsQRIteration.pow_eq_accumulatedQ_mul_accumulatedR`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/QRIteration.html#TauCeti.IsQRIteration.pow_eq_accumulatedQ_mul_accumulatedR)). With shifts, the same factors give the product of the shifted matrices `A − kᵢ I` ([`IsShiftedQRIteration.accumulatedR_sub_smul_one_eq_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/QRIteration.html#TauCeti.IsShiftedQRIteration.accumulatedR_sub_smul_one_eq_mul)).

### Notable definitions and infrastructure

- **Real Schur forms** ([`IsRealSchurForm`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Schur/Real.html#Matrix.IsRealSchurForm)): block upper triangular with blocks of order one or two, where the blocks of order two have no real eigenvalue. Several facts are already proved: these forms are upper Hessenberg, their characteristic polynomial is the product over the blocks, and a `2 × 2` block qualifies exactly when its discriminant is negative. This is the target shape for the existence theorem.
- **Rectangular diagonal matrices** ([`rectDiagonal`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SingularValues/Decomposition.html#Matrix.rectDiagonal)): `m × n` diagonals with multiplication, transpose and singular-value lemmas. They let the SVD be stated for every shape at once.
- **Exact QR iterations** ([`IsQRIteration`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/QRIteration.html#TauCeti.IsQRIteration), [`IsShiftedQRIteration`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/QRIteration.html#TauCeti.IsShiftedQRIteration), [`accumulatedQ`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Eigenvalue/QRIteration.html#TauCeti.accumulatedQ)): predicates that allow arbitrary QR factorizations at each step, with accumulated products. The rest of Layers 3–5 is phrased in terms of them.

### Roadmap coverage

- **Partial: Layer 1.** §1.1 is done, and the Hessenberg shape from §1.2 is proved. The headline of §1.2, existence of a real Schur form with prescribed block order, is open.
- **Partial: Layer 2.** §2.1 is done in full. The Hermitian dilation (§2.2) and singular value interlacing (§2.3) are untouched.
- **Partial: Layer 3.** §3.1 is done, including the zero-shift comparison. §3.2 (phases, the normalized iteration, simultaneous iteration) and §3.3 (column flags and their convergence) are untouched.
- **Partial: Layer 5.** Two pieces are proved: the shifted QR step is a unitary similarity (from §5.2), and accumulation with shifts (§5.3). Hessenberg reduction, preservation of Hessenberg form, the rank bound, deflation and Wilkinson's shift and theorem are untouched.
- **Untouched: Layers 4 and 6.**

## The frontier

- **The real Schur form (§1.2)** — the existence theorem with prescribed block order. The definition, the block characteristic polynomial and the `2 × 2` criterion are ready. What remains is the induction that deflates by a real eigenvector or by the invariant real plane of a nonreal eigenvector.
- **The shifted QR step on Hessenberg matrices (§5.2)** — preservation of Hessenberg form, the rank bound `n − 1` for unreduced Hessenberg matrices, unreduced steps and deflation at an eigenvalue shift. These need no input beyond Mathlib's Hessenberg and rank API, and they unlock §6.3.
- **Normalization and simultaneous iteration (§3.2)** — uniqueness of QR factorizations up to phases, the unique positive-diagonal iteration, and its identification with simultaneous iteration. These rely on the QR uniqueness of MatrixFactorizationsAndSparseElimination §5.2. §3.2 in turn blocks all of Layer 4.
- **The Hermitian dilation and interlacing (§§2.2–2.3)** — the dilation spectrum `±σᵢ` needs only §2.1 and a Schur-complement determinant. Interlacing under deletion of a row or column needs Cauchy interlacing from RandomMatrices §1.2.
- **Krylov matrices and the implicit Q theorem (§§6.1–6.2)** — nothing has landed, but §6.1 and §6.2 depend only on Mathlib's Hessenberg and unitary API, so they can start independently.
