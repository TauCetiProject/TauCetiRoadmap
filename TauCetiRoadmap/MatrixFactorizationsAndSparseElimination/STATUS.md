<!--tauceti-status:v1 {"roadmap":"MatrixFactorizationsAndSparseElimination","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"complexification keeps the spectral norm, condition number as σ₀/σₙ, spectral radius bounded by the spectral and ℓ∞ operator norms","state":"partial"},{"id":"Layer 2","remaining":"Gaussian elimination (§2.2): pivots and minors, elimination computes LU, Schur complements; LDLᴴ as an LU factorization (§2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Householder reflectors (§5.1): unitary Hermitian involutions that introduce zeros","state":"partial"},{"id":"Layer 6","remaining":"the QR solution x = R⁻¹Qᴴb of least squares (§6.2)","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"9ab9050726d489d80664b64e8d0ccea709b1278cb10e6c12f950850254d74cd1","roadmap":"MatrixFactorizationsAndSparseElimination","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: MatrixFactorizationsAndSparseElimination

This file documents the status of the MatrixFactorizationsAndSparseElimination roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The existence and uniqueness theory of the two dense factorizations is proved: LU (§2.1), QR with its Cholesky link (§5.2), and the least-squares characterizations that rest on them (§6.1). Layer 1 is mostly done. Elimination, pivoting, growth factors and sparse elimination have not begun.

### Named results

- **Existence and uniqueness of the LU factorization** — over a field, a square matrix, singular or not, has exactly one LU factorization if and only if its proper leading principal minors are nonzero ([`existsUnique_isLU_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/LU.html#Matrix.existsUnique_isLU_iff)); existence also holds over any commutative ring whose minors are units, and uniqueness over integral domains.
- **The full QR factorization** — every matrix, of any shape and rank, is a unitary matrix times an upper trapezoidal one ([`exists_unitary_mul_upperTrapezoidal`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/QR.html#Matrix.exists_unitary_mul_upperTrapezoidal)).
- **Uniqueness of the reduced QR factorization** — at full column rank the reduced factorization whose triangular factor has positive real diagonal exists and is unique ([`existsUnique_isReducedQR`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/QR.html#Matrix.existsUnique_isReducedQR)).
- **QR and the Cholesky factor** — for a real matrix of full column rank, that triangular factor is the transpose of Tau Ceti's Cholesky factor of AᵀA ([`IsReducedQR.transpose_eq_cholesky`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/QR.html#Matrix.IsReducedQR.transpose_eq_cholesky)).
- **Characterizations of least-squares solutions** — over ℝ or ℂ, minimizing the residual, solving the normal equations, having residual orthogonal to the range, and fitting the orthogonal projection of the right-hand side are equivalent ([`isLeastSquares_toEuclideanLin_tfae`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LeastSquares/Matrix.html#Matrix.isLeastSquares_toEuclideanLin_tfae)); a solution always exists and is unique exactly at full column rank ([`exists_isLeastSquares_toEuclideanLin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LeastSquares/Matrix.html#Matrix.exists_isLeastSquares_toEuclideanLin)).

### Notable definitions and infrastructure

- **Eigenvalue enumerations** ([`IsEigenvalueEnumeration`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Enumeration.html#Matrix.IsEigenvalueEnumeration)) fix the family's convention for a spectrum with multiplicity. They exist exactly when the characteristic polynomial splits; their values form the spectrum, their product and sum are the determinant and trace, and the spectral radius is their largest modulus.
- **The LU predicate and leading blocks** ([`IsLU`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/LU.html#Matrix.IsLU), [`leadingBlock`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/LU.html#Matrix.leadingBlock)) carry the minor calculus that Gaussian elimination, pivoting and the fill theorems of Layer 7 will reuse.
- **The reduced QR predicate** ([`IsReducedQR`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/QR.html#Matrix.IsReducedQR)) records the Gram identity RᴴR = AᴴA and, at full column rank, a nonsingular R and equal ranges for Q and A, the facts that the QR solution of least squares needs.

### Roadmap coverage

Layer 1 is partial: the spectra of §1.2 and the spectral norm as largest singular value are proved, while complexification keeping the spectral norm, the condition number as σ₀/σₙ, and the spectral radius bounds by the spectral and ℓ∞ operator norms are not. Layer 2 is partial: §2.1 is done, including the conjugate-transpose factorization, but Gaussian elimination (§2.2) and the LDLᴴ decomposition as an LU factorization (§2.3) have not landed. Layer 5 is partial: §5.2 is done, but the Householder reflector headlines of §5.1 have not landed as results of their own. Layer 6 is partial: §6.1 is done and the QR solution (§6.2) is missing. Layers 3, 4 and 7 are untouched.

## The frontier

- **The QR solution of least squares (§6.2)** — that x = R⁻¹Qᴴb solves the problem when det R ≠ 0. All the ingredients are in place: the normal equations characterization and the Gram identity of reduced QR.
- **Gaussian elimination (§2.2)** — `gaussStep`, the pivots as ratios of leading minors, elimination computing the LU factors, and reduced matrices as Schur complements. Partial pivoting (Layer 3), growth factors (Layer 4) and the matrix side of sparse elimination (§7.2) all depend on it.
- **The rest of Layer 1** — complexification keeps the spectral norm, κ(A) = σ₀/σₙ, and the spectral radius below the spectral and ℓ∞ operator norms.
- **Householder reflectors (§5.1)** — that reflectors are unitary Hermitian involutions and introduce zeros.
- **Elimination graphs and the elimination tree (§7.1, §7.3)** — the fill-path theorem, Parter's rule, minimality of the filled graph and Liu's theorem. This is pure graph theory that does not wait on Layer 2. Chordality of the filled graph leans on the Fulkerson–Gross theorem from PerfectAndChordalGraphs.
