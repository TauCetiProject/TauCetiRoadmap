# Roadmap: Krylov subspace methods and optimal relaxation

**Summary.** This roadmap builds the exact theory, before any rounding, of the Krylov subspace
methods for general matrices and of the classical theory of optimal relaxation:
- the Arnoldi process: the orthonormal basis of the Krylov spaces of a matrix and a vector, the
  Arnoldi relation with its upper Hessenberg matrix, the characteristic polynomial of that matrix
  as the monic polynomial of least residual, and Arnoldi as a Hessenberg reduction that is unique
  up to phases;
- the Kaniel–Paige–Saad bound for the smallest Ritz value of a Hermitian matrix;
- Golub–Kahan bidiagonalization by Householder reflectors and the Golub–Reinsch step, which is a
  shifted QR step on the Gram matrix;
- weak regular splittings, and the splittings obtained by deleting off-diagonal entries of an
  M-matrix, which include the block Jacobi and block Gauss–Seidel iterations;
- Young's theory of successive over-relaxation: consistently ordered matrices, the relation
  between the eigenvalues of the SOR and Jacobi iteration matrices, Young's formula for the
  spectral radius and the optimal relaxation parameter;
- minimal residual (GMRES) iterates for general matrices: their computation from the Arnoldi
  relation, the bound through the condition number of an eigenvector matrix, the field-of-values
  bound, and the theorem of Greenbaum, Pták and Strakoš that every nonincreasing residual curve
  occurs with any prescribed nonzero spectrum;
- preconditioned conjugate gradients: the Krylov characterization, the recurrence, its
  equivalence with conjugate gradients for the transformed system, and the convergence bound in
  terms of the spectral constants of the pencil.

The roadmap is a synthesis of Trefethen and Bau, Saad's two monographs, Parlett, Stoer and
Bulirsch, Varga, Hackbusch, Liesen and Strakoš, and Greenbaum (see [References](#references));
it follows none of them section by section. Headlines that restate a source result cite a
theorem, equation or section with its printed page; corollaries and adaptations carry a proof
route.

It continues [IterativeMethodsForLinearSystems](../IterativeMethodsForLinearSystems/README.md),
which supplies Krylov spaces, the conjugate gradient and minimal residual iterates as minimisers,
the Jacobi and SOR iteration matrices, Kahan's bound and the conjugate gradient bound. The
Hermitian Lanczos process, the Hestenes–Stiefel recurrence and the Kaniel–Paige–Saad bound for the
largest Ritz value come from
[KrylovMethodsAndOrthogonalPolynomials](../KrylovMethodsAndOrthogonalPolynomials/README.md); regular
splittings, the M-matrix criteria and the comparison of spectral radii come from
[RegularSplittingsAndMMatrices](../RegularSplittingsAndMMatrices/README.md).
[MatrixFactorizationsAndSparseElimination](../MatrixFactorizationsAndSparseElimination/README.md)
and DenseEigenvalueAlgorithms supply the matrix conventions, Householder reflectors, Hessenberg
and tridiagonal matrices, the shifted QR step and the implicit Q theorem.

`Suggested.lean` states, against the pinned Mathlib and Tau Ceti, the headlines below that carry
a Lean name, each with every conclusion the README attaches to it, and the definitions those
statements need. It is not an exhaustive acceptance test; the other headlines are targets of the
same standing, stated in prose.

Suggested home: `TauCeti/LinearAlgebra/Matrix/` for Layers 1–2 and
`TauCeti/Analysis/Matrix/IterativeMethods/` for Layers 3–6.

## How to read the build

Layer 1 is the Arnoldi process for a general matrix. It reuses the Gram–Schmidt vectors of the
Krylov sequence that KrylovMethodsAndOrthogonalPolynomials §2.1 defines for Hermitian matrices;
for a general matrix they are the Arnoldi vectors, and their matrix of inner products is upper
Hessenberg instead of tridiagonal. Layer 1 ends with the Kaniel–Paige–Saad bound for the smallest
Ritz value, the mirror image of that roadmap's §5.1. Layer 2 is the bidiagonal counterpart of
Hessenberg reduction, used for singular values.

Layers 3 and 4 are the classical theory of stationary iterations. Layer 3 extends the regular
splittings of RegularSplittingsAndMMatrices §2.1 to weak regular splittings and treats the
splittings obtained by deleting entries of an M-matrix. Layer 4 is Young's theory of SOR, which
sharpens Kahan's bound and the theorem of Ostrowski and Reich of IterativeMethodsForLinearSystems
§§2.3–2.4 to an exact formula on consistently ordered matrices.

Layers 5 and 6 return to Krylov methods. Layer 5 treats minimal residual iterates of general
matrices through the Arnoldi relation of Layer 1. Layer 6 treats preconditioned conjugate
gradients, reduced to the conjugate gradients of IterativeMethodsForLinearSystems §4.2 and the
recurrence of KrylovMethodsAndOrthogonalPolynomials §3.2 by a change of variables.

The dependencies inside the layers: §1.2 uses §1.1; §1.3 uses §§1.1–1.2; §1.4 uses §§1.1–1.2 and
DenseEigenvalueAlgorithms §§6.1–6.2; §1.5 uses §1.1 and KrylovMethodsAndOrthogonalPolynomials §§2.1,
5.1; §2.1 uses MatrixFactorizationsAndSparseElimination §5.1 and DenseEigenvalueAlgorithms §5.1;
§2.2 uses §2.1 and DenseEigenvalueAlgorithms §§5.2, 6.2–6.3; §3.2 uses RegularSplittingsAndMMatrices
§§1.1, 1.3, 2.1, 2.3; §4.1 uses MatrixFactorizationsAndSparseElimination Layer 1; §4.2 uses §4.1 and
IterativeMethodsForLinearSystems §2.1; §4.3 uses §4.2; §4.4 uses §4.3 and
IterativeMethodsForLinearSystems §2.3; §5.1 uses §§1.1–1.2; §§5.2–5.4 use
IterativeMethodsForLinearSystems §5.1, and §5.4 also MatrixFactorizationsAndSparseElimination §1.2;
§6.2 uses §6.1 and KrylovMethodsAndOrthogonalPolynomials §3.2; §6.3 uses §6.1 and
IterativeMethodsForLinearSystems §4.5.

## Conventions

The matrix conventions are those of MatrixFactorizationsAndSparseElimination (Conventions and
Layer 1), and the Krylov carriers are those of IterativeMethodsForLinearSystems (Conventions and
§4.1); this roadmap introduces no competing definition.

- **Matrices and scalars.** Matrices are `Matrix ι ι 𝕜` over an `RCLike` field `𝕜` on a finite
  index type `ι`, possibly empty, acting on column vectors `ι → 𝕜` by `Matrix.mulVec`. Where a
  square unitary matrix of Arnoldi vectors, a Householder product or a first and last index
  enters, the index type is `Fin n`, and statements needing a first index are written for order
  `n + 1`. Over `ℝ`, `unitary` is the orthogonal group, so one statement over `𝕜` covers both
  cases. Layers 3 and 4 work with real matrices (Layer 3) and complex matrices (Layer 4), with
  the index order of `ι` defining the strictly lower and upper parts. §§5.2–5.4 are stated for
  complex matrices; §5.1 and Layer 6 work over `𝕜`.
- **Norms.** The Euclidean norm of a vector is `energyNorm 1 v`, and the energy norm of a
  Hermitian positive definite `A` is `energyNorm A v`, both copied from
  IterativeMethodsForLinearSystems §3.4; Mathlib's norm on `ι → 𝕜` is the sup norm and is not
  used. Matrix norms are Mathlib's scoped `Matrix.Norms.L2Operator`, opened only where a
  statement uses one (§§5.2–5.3); the condition number is Tau Ceti's `TauCeti.conditionNumber`,
  stated with an invertibility hypothesis.
- **Spectral radius and spectra.** The spectral radius is Mathlib's `spectralRadius ℂ`, in
  `ℝ≥0∞`; for a real matrix it is taken of the complexified matrix. A spectrum with multiplicity
  is an enumeration whose values are the roots of the characteristic polynomial
  (`IsEigenvalueEnumeration`, copied from MatrixFactorizationsAndSparseElimination §1.2).
- **Zero-based indexing.** The sources' first Arnoldi vector `q₁` is `lanczosVec A b 0`, their
  `h_{j+1, j}` is the entry `(j, j − 1)` of the Hessenberg matrix in zero-based indexing, and their
  `e₁` is `Pi.single 0 1`.
- **Arnoldi vectors.** `lanczosVec A b j` is Mathlib's normalized Gram–Schmidt orthogonalization
  of `b, A b, A² b, …`, copied from KrylovMethodsAndOrthogonalPolynomials §2.1. Mathlib's
  Gram–Schmidt returns `0` at a vector that depends on the earlier ones, so `lanczosVec A b j = 0`
  exactly when `j` is at least the grade of `b`, and every statement of Layer 1 holds for every
  `m`, with zero columns past the grade, unless it carries a hypothesis on `dim K_m(A, b)`.
- **Hessenberg and tridiagonal matrices.** Upper Hessenberg is Mathlib's
  `Matrix.IsUpperHessenberg`; `IsUnreducedHessenberg` and `IsTridiagonal` are copied from
  DenseEigenvalueAlgorithms §§5.1–5.2. A phase matrix is `diagonal s` with every `‖s i‖ = 1`.
- **Orders.** Entrywise inequalities of real matrices are written `∀ i j, 0 ≤ A i j`, as in
  RegularSplittingsAndMMatrices; an M-matrix is a real matrix with nonpositive off-diagonal
  entries that is invertible with nonnegative inverse. Inequalities between complex numbers use
  Mathlib's `ComplexOrder`; the Loewner order of Hermitian matrices is written through
  `Matrix.PosSemidef` of a difference.
- **Inverses.** `A⁻¹` is Mathlib's inverse, `0` at a singular matrix; every statement containing
  `⁻¹` carries a hypothesis that makes it genuine or is true at the junk value. The recurrence of
  §6.2 uses Lean's `x⁻¹` for its step sizes, so its states stop changing once the residual is
  zero, as in KrylovMethodsAndOrthogonalPolynomials §3.2.

## Layer 1: the Arnoldi relation and Hessenberg reduction

### 1.1 The Arnoldi basis

`arnoldiBasis A b m` is the matrix `Q_m` whose columns are the first `m` Arnoldi vectors
`q₀, …, q_{m−1}`.

- **The Arnoldi basis** (`lanczosVec_spec`). For every `A`, `b` and `j`, the first `j` Arnoldi
  vectors span `K_j(A, b)`; the `j`-th is nonzero exactly when `j` is below the grade
  `dim K_n(A, b)`; and if `dim K_m(A, b) = m` then Q_mᴴ Q_m = I [TB, Theorem 33.1, p. 255].
  Route: the defining property of Mathlib's Gram–Schmidt, with the
  invariance of Krylov spaces of IterativeMethodsForLinearSystems §4.1.
- **Krylov QR** (`exists_krylovColumns_eq_arnoldiBasis_mul`). If `dim K_m(A, b) = m`, the matrix
  with columns `b, A b, …, A^{m−1} b` is `Q_m R_m` with `R_m` upper triangular with positive
  diagonal [TB, (33.6)–(33.7), p. 253]. Route: `R_m` has entries `⟨q_i, A^j b⟩`, and the
  diagonal entries are the norms of the Gram–Schmidt vectors.

**Checks.**
- `krylov_le_succ`, a proved Check: `K_k(A, r) ≤ K_{k+1}(A, r)`.
- `A = [[0, 1], [0, 0]]`, `b = (0, 1)`: `q₀ = (0, 1)`, `q₁ = (1, 0)`, and the grade is `2`.
- Degenerate grade: `A = diag(1, 2, 3, 4)`, `b = (1, 1, 0, 0)` has grade `2`; `q₂ = q₃ = 0`, and
  Q_4ᴴ Q_4 is `diag(1, 1, 0, 0)`, not `I`, which is why orthonormality carries the hypothesis
  `dim K_m(A, b) = m`.

*Needs:* IterativeMethodsForLinearSystems §4.1; KrylovMethodsAndOrthogonalPolynomials §2.1
(`lanczosVec`); Mathlib `InnerProductSpace.gramSchmidtNormed`.

### 1.2 The Arnoldi relation

`arnoldiMatrix A b m` is the `(m + 1) × m` matrix `H̲_m = (⟨q_i, A q_j⟩)`; its leading `m × m`
block is `lanczosMatrix A b m = H_m`.

- **Hessenberg form** (`lanczosMatrix_isUpperHessenberg`). For every `A`, `b` and `m`, `H_m` is
  upper Hessenberg with real nonnegative subdiagonal entries, positive when `dim K_m(A, b) = m`
  [TB, (33.9), p. 254, and (33.12), p. 255; SaI, Proposition 6.5, p. 161]. Route: `A q_j` lies in
  `K_{j+2}(A, b)`, the span of `q₀, …, q_{j+1}`, and `⟨q_{j+1}, A q_j⟩` is the ratio of the
  diagonal entries `(j + 1, j + 1)` and `(j, j)` of `R` in §1.1.
- **The Arnoldi relation** (`arnoldi_relation`). For every `A`, `b` and `m`,
  `A Q_m = Q_{m+1} H̲_m`; the entries of `H̲_m` more than one below the diagonal vanish; and if
  `K_{m+1}(A, b) = K_m(A, b)` then `A Q_m = Q_m H_m` [TB, (33.3), p. 252, = (33.13), p. 255;
  SaI, (6.6)–(6.7), p. 161]. Route: `A q_j` lies in the span of `q₀, …, q_{j+1}`, and the
  coefficients of its expansion are the inner products, with zero columns contributing nothing.
- **Ritz values at an invariant space** (`spectrum_lanczosMatrix_subset`). If `dim K_m(A, b) = m`
  and `K_{m+1}(A, b) = K_m(A, b)`, every eigenvalue of `H_m` is an eigenvalue of `A`. Route:
  `A Q_m = Q_m H_m` with `Q_m` injective.

**Checks.**
- `arnoldiMatrix_castSucc`, a proved Check: the leading block of `H̲_m` is `H_m`.
- `A = [[0, 1], [0, 0]]`, `b = (0, 1)`: `H̲_1 = (0, 1)ᵀ` and H_2 = [[0, 0], [1, 0]], nilpotent
  like `A`.
- The degenerate example of §1.1 satisfies the relation for `m = 0, …, 4`, with zero columns of
  `Q` and zero rows of `H̲` past the grade.
- `A = [[1, 2, 3], [0, 1, 4], [5, 6, 0]]`, `b = e₀`: the Arnoldi vectors are `e₀, e₂, e₁`, and
  H_3 = [[1, 3, 2], [5, 0, 6], [0, 4, 1]], upper Hessenberg with subdiagonal `5, 4`; for example
  `A q₀ = (1, 0, 5) = 1 · q₀ + 5 · q₁`. The relation holds for `m = 0, …, 4`.
- Without invariance, `A Q_m = Q_m H_m` fails: for `A = [[0, 1], [0, 0]]`, `b = (0, 1)` and
  `m = 1`, `A q₀ = (1, 0)` while Q_1 H_1 = 0.

*Needs:* §1.1; IterativeMethodsForLinearSystems §4.1.

### 1.3 The Arnoldi polynomial

- **Least residual** (`charpoly_lanczosMatrix_spec`). If `dim K_m(A, b) = m`, the characteristic
  polynomial `χ` of `H_m` satisfies the Galerkin condition `χ(A) b ⊥ K_m(A, b)`, and it is the
  unique monic polynomial of degree `m` minimising `‖p(A) b‖` [TB, Theorem 34.1, p. 259; SaE,
  Theorem 6.1, p. 127]. Route: the monic polynomials of degree `m` give `p(A) b ∈ A^m b + K_m`,
  so the minimiser is the one with `p(A) b ⊥ K_m`; by the Arnoldi relation
  `Q_mᴴ p(A) b = ‖b‖ p(H_m) e₀` for `deg p ≤ m`, and `χ(H_m) = 0` by Cayley–Hamilton;
  uniqueness uses that `b, …, A^{m−1} b` are independent.

**Checks.**
- The example `A = [[1, 2, 3], [0, 1, 4], [5, 6, 0]]`, `b = e₀` of §1.2: for `m = 1, 2, 3` the
  characteristic polynomials of `H_m` are `X − 1`, `X² − X − 15` and `X³ − 2X² − 38X − 1`, and
  the least values of `‖p(A) b‖` over monic `p` of degree `m` (least squares) are `5`, `20` and
  `0`, attained by them; for `m = 2`, `χ(A) b = (0, 20, 0)` is orthogonal to
  `K_2 = span(e₀, e₂)`.
- `A = [[0, 1], [0, 0]]`, `b = (0, 1)`, `m = 1`: `χ = X`, and `‖(A − c) b‖ = ‖(1, −c)‖ ≥ 1` with
  equality at `c = 0`.
- Negative control for the hypothesis: for the degenerate example of §1.1 and `m = 3`, both
  `x(x − 1)(x − 2)` and `(x − 1)(x − 2)(x − 5)` give `p(A) b = 0`, so the minimiser is not unique.

*Needs:* §§1.1–1.2; IterativeMethodsForLinearSystems §4.1; Mathlib `Matrix.aeval_self_charpoly`.

### 1.4 Arnoldi as a Hessenberg reduction

- **Full grade** (`arnoldiBasis_isUnreducedHessenberg`). If the grade of `b` is the full order
  `n + 1`, the Arnoldi basis `Q` is unitary with first column `b/‖b‖`, and `Qᴴ A Q = H_{n+1}` is
  unreduced upper Hessenberg [TB, Theorem 33.1, p. 255, and Lecture 26, p. 196]. Route: §§1.1–1.2
  with `m = n + 1`.
- **Uniqueness up to phases** (`eq_arnoldiBasis_mul_phase`). Let `U` be unitary with first column
  `σ b/‖b‖`, `|σ| = 1`, and `Uᴴ A U` upper Hessenberg. Then `Uᴴ A U` is unreduced exactly when the
  grade of `b` is `n + 1`, and then `U = Q S` with `S` a phase matrix and `Uᴴ A U = Sᴴ H_{n+1} S`
  [TB, (33.6)–(33.7), p. 253, and Theorem 33.1, p. 255]. Route: DenseEigenvalueAlgorithms §6.1
  writes the Krylov matrix of `A` and `σ b/‖b‖` as `U` times an upper triangular matrix whose
  diagonal entries are products of subdiagonal entries of `Uᴴ A U`; it is nonsingular exactly at
  full grade; then the implicit Q theorem, DenseEigenvalueAlgorithms §6.2, compares `U` with `Q`.

**Checks.**
- The example of §1.2 has full grade `3`: `Q` is the permutation matrix with columns `e₀, e₂, e₁`,
  unitary with first column `b`, and `Qᴴ A Q = H_3` has subdiagonal `5, 4`, both nonzero. With
  `S = diag(1, −1, 1)`, `U = Q S` has first column `b`, and `Uᴴ A U = S H_3 S` is
  [[1, −3, 2], [−5, 0, −6], [0, −4, 1]], again unreduced Hessenberg.
- Negative control: `A = I` of order `2` and `U = I` give a Hessenberg `Uᴴ A U = I` that is not
  unreduced, and the grade of `e₀` is `1`, not `2`.

*Needs:* §§1.1–1.2; DenseEigenvalueAlgorithms §§6.1–6.2.

### 1.5 The smallest Ritz value

- **Kaniel–Paige–Saad** (`exists_eigenvalue_lanczosMatrix_le`). Let `A` be Hermitian with every
  eigenvalue equal to `λ` or in `[c, a]`, `λ < c`, and let `w > 0` be the squared norm of the
  component of `b` in the eigenspace of `λ`. For `k + 1` at most the grade of `b`, every Ritz
  value `θ` of `T_{k+1}` satisfies `θ ≥ λ`, and some Ritz value satisfies
  `θ ≤ λ + (a − λ) ((‖b‖² − w)/w) / T_k(1 + 2(c − λ)/(a − c))²`, where `T_k` is the Chebyshev
  polynomial [P, Theorem 12.4.1, p. 270; SaE, Theorem 6.4 and (6.42), p. 149, for the largest
  value; QSS, Property 5.12, p. 234]. Route: apply KrylovMethodsAndOrthogonalPolynomials §5.1 to
  `−A`; the Gram–Schmidt vectors of `(−A)ʲ b` are `(−1)ʲ q_j`, so the Lanczos matrix of `−A` is
  `−D T D` with `D = diag((−1)ʲ)`, its Ritz values are the negatives of those of `A`, the spectral
  measure is reflected, and its weight at `−λ` is `w`. The lower bound `θ ≥ λ` is the Rayleigh
  quotient bound.

**Checks.**
- `A = diag(1, 2, 3, 6)`, `b = (1, 1, 1, 1)`, `λ = 1`, `c = 2`, `a = 6`: the smallest Ritz values
  for `k = 0, 1, 2, 3` are `3, 1.6647, 1.1169, 1`, against bounds `16, 7.667, 2.2245, 1.1852`.
- A double `λ`: `A = diag(1, 1, 3, 5)`, `b = (1, 1, 1, 1)`, `λ = 1`, `w = 2`, `c = 3`, `a = 5`,
  grade `3`: the smallest Ritz values for `k = 0, 1, 2` are `2.5, 1.2011, 1`, against the bounds
  `5, 1.4444, 1.0138`.
- Negative control for `w > 0`: `A = diag(1, 3)`, `b = (0, 1)`, `λ = 1`, `c = a = 3`: `w = 0`, and
  the only Ritz value at `k = 0` is `3`; the right side `1 + 2 · (1/0)` is `1` in Lean, below `3`.

*Needs:* §1.1; KrylovMethodsAndOrthogonalPolynomials §§2.1, 5.1; Mathlib
`Matrix.IsHermitian.eigenvalues`, `Polynomial.Chebyshev.T`.

## Layer 2: Golub–Kahan bidiagonalization

### 2.1 Bidiagonalization

`IsUpperBidiagonal B` says that the nonzero entries of the rectangular matrix `B` lie on the
diagonal and the first superdiagonal.

- **Householder bidiagonalization** (`exists_householder_isUpperBidiagonal`). For `n ≤ m`, every
  `m × n` matrix `A` has `Pᴴ A Q` upper bidiagonal, where `P` is a product of `n` Householder
  reflectors, the `k`-th acting on the coordinates from `k` on, and `Q` a product of `n − 2`
  reflectors (none for `n ≤ 2`), the `k`-th acting on the coordinates after `k` [TB, Lecture 31,
  p. 236; SB, §6.7, pp. 436–437]. Route: alternate the reflector of
  MatrixFactorizationsAndSparseElimination §5.1 on column `k` below the diagonal with that on row
  `k` beyond the superdiagonal; subsequent reflectors do not disturb the zeros already made.
- **Spectral facts** (`IsUpperBidiagonal.spec`). If `Pᴴ A Q` is upper bidiagonal with `P`, `Q`
  unitary and `n ≤ m`, its top `n × n` block `J` has the singular values of `A`, and
  `Jᴴ J = Qᴴ Aᴴ A Q` is Hermitian tridiagonal [SB, pp. 436–437; TB, Lecture 31, p. 236]. Route:
  the rows of `Pᴴ A Q` below `n` vanish; singular values are invariant under unitary factors
  (Tau Ceti).

**Checks.**
- `A = [[1, 2, 3], [4, 5, 6], [7, 8, 10]]`: three left reflectors and one right reflector give
  `J` with diagonal `(−8.1240, −1.7705, −0.2086)` and superdiagonal `(15.3213, 0.2819)` (real
  reflectors with the sign choice of TB); the singular values of `J` and of `A` are
  `17.4125, 0.8752, 0.1969`, and `Jᵀ J` is tridiagonal with diagonal `(66, 237.8770, 0.1230)`.
- `A = [[1, 2], [3, 4], [5, 6]]`, `n = 2`: no right reflector;
  `J = [[−5.9161, −7.4374], [0, 0.8281]]` has the singular values `9.5255, 0.5143` of `A`, and
  `Jᵀ J = Aᵀ A = [[35, 44], [44, 56]]`.
- `(4, 1)`: one left reflector and no right reflector; for `a = (3, 0, 4, 0)ᵀ` the result is
  `(5σ, 0, 0, 0)ᵀ` with `|σ| = 1`. A reflector count `n − 2` read in `ℤ` would be `−1` here.
- `[[1, 2], [0, 3]]` is upper bidiagonal and `[[1, 0], [2, 3]]` is not.

*Needs:* MatrixFactorizationsAndSparseElimination §5.1; DenseEigenvalueAlgorithms §5.1; Tau Ceti
`LinearMap.singularValues_linearIsometry_comp` and
`LinearMap.singularValues_comp_linearIsometryEquiv`.

### 2.2 The Golub–Reinsch step

- **One bidiagonal step is a shifted QR step**
  (`exists_phase_conjTranspose_mul_self_eq_shiftedQRStep`). Let `J` be square upper bidiagonal of
  order `n + 1` with `M = Jᴴ J` unreduced, let `M − k I = Q₀ R₀` be a QR factorization for a real
  shift `k`, and let `S`, `T` be unitary with `T` having the first column of `Q₀` and `Sᴴ J T`
  upper bidiagonal. Then `(Sᴴ J T)ᴴ (Sᴴ J T) = Dᴴ (R₀ Q₀ + k I) D` for a phase matrix `D`
  [SB, pp. 437–440, with (6.7.2)–(6.7.4)]. Route: `(Sᴴ J T)ᴴ (Sᴴ J T) = Tᴴ M T` is tridiagonal; if
  `k` is not an eigenvalue of `M`, DenseEigenvalueAlgorithms §6.3 applies; if it is, the deflated
  step of DenseEigenvalueAlgorithms §5.2 has unreduced leading block, and §6.2 there, whose last
  subdiagonal entry may vanish, compares `T` with `Q₀`.

**Checks.**
- `J = [[1, 2, 0], [0, 3, 4], [0, 0, 5]]`, `M = Jᵀ J = [[1, 2, 0], [2, 13, 12], [0, 12, 41]]`,
  shift `k = 0.3`, and `T = Q₀`: the QR factorization `J Q₀ = S B` has `B` upper bidiagonal with
  diagonal `(3.5969, 5.5465, 0.7519)` and superdiagonal `(3.2066, −0.6716)`, and
  `Bᵀ B = R₀ Q₀ + k I` (subdiagonal `11.5338, −3.7251`) to `5·10⁻¹⁵`, with `D = I`.
- The deflation case, `k = 0.550056` the smallest eigenvalue of `M`: `B` has diagonal
  `(3.6440, 5.5503, 0.7417)` and superdiagonal `(3.2196, 0)`, and `R₀ Q₀ + k I` has last row
  `(0, 0, k)` with `0.7417² = k`.

*Needs:* §2.1; DenseEigenvalueAlgorithms §§5.2, 6.2–6.3.

## Layer 3: weak regular splittings

### 3.1 Weak regular splittings

A splitting `A = M − N` with `M` invertible is weak regular if `M⁻¹ ≥ 0` and `M⁻¹ N ≥ 0`
entrywise; regular splittings (`N ≥ 0`) are weak regular.

- **The criterion** (`spectralRadius_inv_mul_lt_one_iff_of_weakRegular`). For a weak regular
  splitting, `ρ(M⁻¹ N) < 1` if and only if `A` is invertible with `A⁻¹ ≥ 0` [V, Definition 3.28,
  p. 95, and Theorem 3.37 with its proof, p. 99; Ha, Definitions 7.9–7.10, p. 141]. Route: with
  `G = M⁻¹ N ≥ 0`, `A = M (I − G)`. If `ρ(G) < 1`, RegularSplittingsAndMMatrices §1.3 makes
  `I − G` invertible with `(I − G)⁻¹ ≥ 0`, and `A⁻¹ = (I − G)⁻¹ M⁻¹ ≥ 0`. Conversely,
  `(I + G + ⋯ + G^k) M⁻¹ = (I − G^{k+1}) A⁻¹ ≤ A⁻¹`, since `G^{k+1} A⁻¹ ≥ 0`. For a nonnegative
  left eigenvector `y ≠ 0` of `G` with eigenvalue `ρ(G)` (Perron–Frobenius for `Gᵀ`), `yᵀ M⁻¹` is
  nonnegative and nonzero, so `(1 + ρ + ⋯ + ρ^k) yᵀ M⁻¹ ≤ yᵀ A⁻¹` for every `k`, and `ρ(G) < 1`.
  The route for regular splittings in RegularSplittingsAndMMatrices §2.1 does not apply as it
  stands: it uses `A⁻¹ N ≥ 0`, which needs `N ≥ 0`.

**Checks.**
- `M = [[1, −1], [0, 1]]`, `G = [[0, 1/2], [1/2, 0]]`, `N = M G = [[−1/2, 1/2], [1/2, 0]]`: the
  splitting is weak regular but not regular, `ρ(G) = 1/2`, and `A = [[3/2, −3/2], [−1/2, 1]]` has
  `A⁻¹ = [[4/3, 2], [2/3, 2]] ≥ 0`.
- The same `M` with `G = [[0, 2], [1, 0]]`: `N = M G = [[−1, 2], [1, 0]]`, weak regular but not
  regular, `ρ(G) = √2`, and `A = [[2, −3], [−1, 1]]` has `A⁻¹ = [[−1, −3], [−1, −2]]`, not
  nonnegative: both sides fail.
- Negative control: `M = I`, `N = [[0, 2], [2, 0]]` gives `ρ = 2` and `A = [[1, −2], [−2, 1]]` with
  `A⁻¹ = −(1/3) [[1, 2], [2, 1]]`, not nonnegative.
- Negative control for `M⁻¹ N ≥ 0`: `M = I`, `N = [[−2]]` (order one) gives `A⁻¹ = [[1/3]] ≥ 0`
  while `ρ(M⁻¹ N) = 2`.

*Needs:* RegularSplittingsAndMMatrices §1.3; Tau Ceti `Matrix.exists_mulVec_eq_smul_of_nonneg`.

### 3.2 Deleting entries of an M-matrix

- **Block Jacobi and Gauss–Seidel** (`spectralRadius_inv_mul_lt_one_of_offDiag_zero`). Let `A` be
  an M-matrix and let `M` agree with `A` on the diagonal and, off the diagonal, either agree with
  `A` or vanish. Then `M` is invertible with `M⁻¹ ≥ 0`, `N = M − A ≥ 0`, so `A = M − N` is a
  regular splitting, and `ρ(M⁻¹ N) < 1` [V, Theorem 3.25, p. 91, and Theorem 3.29, p. 96; SaI,
  Theorem 1.33, p. 31]. The block Jacobi and block Gauss–Seidel splittings, and the pointwise
  Jacobi and Gauss–Seidel splittings, are of this form. Route: with `C = A⁻¹`,
  `a_ii c_ii = 1 − Σ_{k ≠ i} a_ik c_ki ≥ 1`, so the diagonal `D` of `A` is positive. Write
  `A = D − B` and `M = D − B'` with `0 ≤ B' ≤ B`. RegularSplittingsAndMMatrices §2.3 gives
  `ρ(D⁻¹ B) < 1`, §1.1 gives `ρ(D⁻¹ B') ≤ ρ(D⁻¹ B)`, and §1.3 makes `I − D⁻¹ B'` invertible with
  nonnegative inverse, so `M = D (I − D⁻¹ B')` is invertible with `M⁻¹ ≥ 0`. Then
  `N = B − B' ≥ 0`, and RegularSplittingsAndMMatrices §2.1 gives `ρ(M⁻¹ N) < 1`.

**Checks.**
- `A = [[3, −1, −1], [−1, 3, −1], [−1, −1, 3]]`, `A⁻¹ = (1/4) [[2, 1, 1], [1, 2, 1], [1, 1, 2]]`,
  with the entries `(0, 2)` and `(2, 0)` deleted: `M⁻¹ = (1/21) [[8, 3, 1], [3, 9, 3], [1, 3, 8]]`,
  `N = [[0, 0, 1], [0, 0, 0], [1, 0, 0]]` and `ρ(M⁻¹ N) = 3/7`, against `2/3` for Jacobi and
  `0.4523` for Gauss–Seidel.
- `A = [[2, −1], [−1, 2]]` with `M = diag(2, 2)` gives `ρ = 1/2`; with `M = A` (nothing
  deleted) `N = 0` and `ρ = 0`.
- Negative control: the hypothesis is on the off-diagonal entries only; changing a diagonal entry,
  `M = diag(1, 2)` for the same `A`, gives `N = [[−1, 1], [1, 0]]`, not nonnegative.

*Needs:* RegularSplittingsAndMMatrices §§1.1, 1.3, 2.1, 2.3.

## Layer 4: Young's theory of successive over-relaxation

### 4.1 Consistent ordering

With `D` the diagonal part of `A`, `L' = D⁻¹ L` and `U' = D⁻¹ U` for the strictly lower and upper
parts, `IsConsistentlyOrdered A` says that the characteristic polynomial of `z L' + z⁻¹ U'` does
not depend on `z ≠ 0`. Varga and Hackbusch phrase it through the eigenvalues; the characteristic
polynomial records their multiplicities, which Young's theory uses, and every criterion below
gives it. Over `ℝ` the condition for real `z` implies it for complex `z`, the coefficients being
Laurent polynomials in `z`.

- **A criterion** (`isConsistentlyOrdered_of_monotone`). If `b : ι → ℕ` is monotone and every
  nonzero off-diagonal entry of `A` joins indices whose levels `b` differ by one, `A` is
  consistently ordered [Ha, Criterion 4.24 with (4.25b)–(4.25c), p. 79; V, Definition 4.3,
  p. 115]. Tridiagonal matrices (`b = Fin.val`) and block tridiagonal matrices with diagonal
  diagonal blocks are covered. Route: conjugating by `diag(z^{b i})` multiplies the entries
  below the diagonal by `z` and those above by `z⁻¹`.

**Checks.**
- `A = [[4, 0, 1, 1], [0, 4, 1, 0], [1, 1, 4, 0], [1, 0, 0, 4]]` with levels `0, 0, 1, 1`: the
  characteristic polynomial of `z L' + z⁻¹ U'` is `X⁴ − (3/16) X² + 1/256` at `z = 1, 2, i, −3 + i`.
- Negative control: `[[4, 1, 1], [1, 4, 1], [1, 1, 4]]` is not consistently ordered; the
  characteristic polynomials at `z = 1` and `z = 2` differ, and no levelling joins all three
  indices pairwise by adjacent levels.

*Needs:* MatrixFactorizationsAndSparseElimination Layer 1; Mathlib `Matrix.charpoly`,
`Matrix.det_mul`.

### 4.2 The eigenvalue relation

- **Young's relation** (`mem_spectrum_sorMatrix_iff`). For a consistently ordered complex `A` with
  nonzero diagonal and real `ω ≠ 0`, the spectrum of the Jacobi matrix B_J is symmetric about
  `0`, and a nonzero `λ` is an eigenvalue of the SOR matrix `L_ω` exactly when
  `(λ + ω − 1)² = λ ω² μ²` for an eigenvalue `μ` of B_J [Ha, (4.29b), p. 82, in the proof of
  Theorem 4.27]. Route: `λ` is an eigenvalue of `L_ω` exactly when
  `det(λ D + ω λ L + ω U − (1 − ω) D) = 0`, and this determinant factorizes by consistent
  ordering with `z = √λ`.

**Checks.**
- The example of §4.1 with `ω = 1.3`: B_J has eigenvalues `±0.4045, ±0.1545` (`±cos(π/5)/2` and
  `±cos(2π/5)/2`), symmetric about `0`; `L_ω` has the eigenvalues `−0.1617 ± 0.2527i` and
  `−0.2798 ± 0.1082i`, and each satisfies the relation with some `μ` to `10⁻¹⁶`.
- Negative control: for `[[4, 1, 1], [1, 4, 1], [1, 1, 4]]`, `ρ(L₁) = 0.125`, while the relation
  at `ω = 1` would give `ρ(L₁) = β² = 0.25`.

*Needs:* §4.1; IterativeMethodsForLinearSystems §2.1 (`jacobiMatrix`, `sorMatrix`).

### 4.3 Young's formula

- **The spectral radius of SOR** (`spectralRadius_sorMatrix_eq`). Let `A` be a consistently
  ordered complex matrix of order at least one with nonzero diagonal, whose Jacobi matrix has
  real spectrum and spectral radius `β < 1`, and let `ω_opt = 2/(1 + √(1 − β²))`. For
  `0 < ω < 2`, `ρ(L_ω) = 1 − ω + ω²β²/2 + ωβ √(1 − ω + ω²β²/4)` if `ω ≤ ω_opt` and `ρ(L_ω) = ω − 1`
  otherwise, and `ρ(L_ω) < 1` [Ha, Theorem 4.27 and (4.28a)–(4.28b), p. 81; V, (4.30), p. 123,
  and Theorem 4.7, p. 125]. Route: solve the quadratic of §4.2 for each `μ ∈ [−β, β]`; for
  `ω ≤ ω_opt` and `μ = β` the roots are real and the larger is the formula, otherwise both roots
  have modulus `ω − 1`.

**Checks.**
- The `1`-D Laplacian of order `5`: `β = cos(π/6)`, `ω_opt = 4/3`, and the formula agrees with
  the computed spectral radius to ten digits at `ω = 0.3, 0.8, 1, 1.2, 4/3 ± 10⁻³, 1.5, 1.9`.
- `[[2, 1], [1, 2]]`: `β = 1/2`, `ω_opt = 8 − 4√3` and `ρ(L_{ω_opt}) = 7 − 4√3`, the value of
  IterativeMethodsForLinearSystems §2.3.
- `β = 0` (a diagonal `A`): `ω_opt = 1`, and the formula reads `|1 − ω|`.
- Negative control for real spectrum: `A = [[1, 1/2], [−1/2, 1]]` has B_J eigenvalues `±i/2`;
  the formula's `ω_opt − 1 = 0.0718`, but `ρ(L_{ω_opt}) = 0.418`, and the true minimum over `ω` is
  `9 − 4√5 = 0.0557`, at `ω = 4√5 − 8 = 0.9443`.

*Needs:* §4.2.

### 4.4 The optimal parameter

- **Optimal relaxation** (`spectralRadius_sorMatrix_omegaOpt`). Under the hypotheses of §4.3,
  `ρ(L_{ω_opt}) = ω_opt − 1`, every other real `ω` gives a strictly larger spectral radius, and
  Gauss–Seidel has `ρ(L₁) = β²` [V, Theorem 4.7 and (4.35), p. 125; Ha, Theorem 4.27(c), p. 81].
  Route: the formula of §4.3 decreases strictly on `(0, ω_opt]` and increases strictly on
  `[ω_opt, 2)`; for real `ω` outside `(0, 2)`, Kahan's bound (IterativeMethodsForLinearSystems
  §2.3) gives `ρ(L_ω) ≥ |ω − 1| ≥ 1`.

**Checks.**
- The Laplacian of §4.3: `ρ(L₁) = 0.75 = β²` and `ρ(L_{4/3}) = 1/3`.
- `[[2, 1], [1, 2]]`: `ρ(L₁) = 1/4 = β²`.
- The example of §4.1: `β = 0.4045`, `ρ(L₁) = 0.1636 = β²`, `ω_opt = 1.04464` and
  `ρ(L_{ω_opt}) = 0.04464 = ω_opt − 1`.

*Needs:* §4.3; IterativeMethodsForLinearSystems §2.3 (Kahan's bound).

## Layer 5: minimal residuals for general matrices

### 5.1 GMRES through the Arnoldi relation

- **Hessenberg least squares** (`isGMRESIterate_iff_arnoldiMatrix`). With `r₀ = b − A x₀` and
  `β = ‖r₀‖`, every point of `x₀ + K_k(A, r₀)` is `x₀ + Q_k y`, and `x₀ + Q_k y` is a `k`-th
  GMRES iterate exactly when `y` minimises `‖β e₀ − H̲_k y‖` over `y ∈ 𝕜^k`; no hypothesis on
  `A` or on the grade is needed [TB, (35.3)–(35.6), pp. 267–268]. Route:
  `b − A(x₀ + Q_k y) = Q_{k+1}(β e₀ − H̲_k y)` by §1.2, and `Q_{k+1}` is isometric
  on the vectors whose entries vanish past the grade, which both `e₀` and the range of `H̲_k` do.

**Checks.**
- `IsGMRESIterate.energyNorm_one_residual_succ_le`, a proved Check: residual norms do not
  increase [TB, (35.11), p. 270].
- `A = diag(1, 2, 3, 4)`, `b = (1, 1, 0, 0)`, `x₀ = 0`, `k = 3` (past the grade): `β = √2`, the
  third row of `H̲_3` and the columns of `Q` past index `1` are zero, and the iterate solves
  `A x = b`.

*Needs:* §1.2; IterativeMethodsForLinearSystems §5.1.

### 5.2 The bound for diagonalizable matrices

- **Condition number of an eigenvector matrix**
  (`IsGMRESIterate.energyNorm_one_residual_le_conditionNumber`). If a complex matrix `A` is
  `V diag(d) V⁻¹` with `V` invertible and `p` has degree at most `k`, `p(0) = 1` and
  `|p(d i)| ≤ M` for every `i`, every `k`-th GMRES iterate has residual at most `κ₂(V) M ‖r₀‖`
  [TB, Theorem 35.2 and (35.15)–(35.16), p. 271; SaI, Proposition 6.32, p. 216; G, (3.16),
  p. 54]. Route: IterativeMethodsForLinearSystems §5.1 and
  `‖p(A)‖₂ ≤ ‖V‖₂ ‖diag(p(d))‖₂ ‖V⁻¹‖₂`; this extends IterativeMethodsForLinearSystems §5.2,
  where `V` is unitary.

**Checks.**
- `A = diag(1, 2)`, `b = (1, 1)`, `x₀ = 0`, `p = 1 − 2z/3`: `κ₂ = 1`, `M = 1/3`, and the first
  residual `0.4472` is below the bound `0.4714`.
- A non-normal case: `V = [[1, 1], [0, 1]]`, `d = (1, 2)`, `A = [[1, 1], [0, 2]]`,
  `κ₂(V) = (3 + √5)/2 = 2.6180`, `p = 1 − 2z/3`, `M = 1/3`: for `b = (0, 1)` the first residual
  is `0.4472`, below `κ₂(V) M ‖b‖ = 0.8727`, and for `b = (1, −1)` it is `1`, below `1.2342`; the
  bound with `κ₂(V)` replaced by `1` would be `0.4714`, which the second case exceeds.

*Needs:* IterativeMethodsForLinearSystems §§5.1–5.2; Mathlib `Polynomial.aeval`.

### 5.3 The field-of-values bound

- **Elman's bound** (`IsGMRESIterate.energyNorm_one_residual_le_of_fieldOfValues`). If a
  complex matrix `A` has `|v* A v| ≥ ν > 0` for every unit vector `v`, then `A` is invertible,
  `ν ≤ ‖A‖₂` when the order is positive, and every `k`-th GMRES iterate has residual at most
  `(1 − ν²/‖A‖₂²)^{k/2} ‖r₀‖` [G, Theorem 2.2.2 and (2.9), p. 31, for the one-step iteration
  Orthomin(1), whose residuals bound those of GMRES; LS, (5.7.15), p. 296, with the sharper
  factor `(1 − ν(A) ν(A⁻¹))^{k/2}`, `ν` the distance from `0` to the field of values, and
  `ν(A⁻¹) ≥ ν(A)/‖A‖₂²`; SaI, Theorem 5.10, p. 145, for a real `A` with positive definite symmetric
  part]. Route: for every `r`,
  min_α ‖r − α A r‖² = ‖r‖² − |rᴴ A r|²/‖A r‖² ≤ (1 − ν²/‖A‖²) ‖r‖²; since `(1 − α z) p(z)` has
  value `1` at `0`, the polynomial optimality of IterativeMethodsForLinearSystems §5.1 bounds
  each residual by this one-step factor times the previous one.

**Checks.**
- `A = diag(1, i)`, `b = (1, 1)`: `ν = 1/√2`, `‖A‖₂ = 1`, and `r₁/r₀ = 1/√2` attains the bound.
- `A = [[2, 1], [0, 2]]`: the field of values is the disc of radius `1/2` about `2`, so `ν = 3/2`;
  `‖A‖₂ = 2.5616` and the factor is `(1 − ν²/‖A‖₂²)^{1/2} = 0.8106`. The ratios `r₁/r₀` are
  `0.4472`, `0.1961` and `0.3162` for `b = (0, 1)`, `(1, 1)` and `(1, −1)`.
- Negative control: `A = [[0, 1], [−1, 0]]` has `v* A v = 0` for `v = e₀`, so `ν = 0`; GMRES from
  `b = e₀` makes no progress at `k = 1`.

*Needs:* IterativeMethodsForLinearSystems §5.1; Mathlib `Matrix.toEuclideanLin`.

### 5.4 Any residual curve is possible

- **Greenbaum–Pták–Strakoš** (`exists_isGMRESIterate_residual_eq`). For
  `f₀ ≥ f₁ ≥ ⋯ ≥ f_{n−1} > 0` and nonzero `λ₀, …, λ_{n−1}` there are a complex matrix `A`
  with eigenvalues `λ₀, …, λ_{n−1}` (with multiplicity) and a vector `b` such that every `k`-th
  GMRES iterate from `x₀ = 0` has residual norm `f_k` for `k < n`, and every `n`-th iterate
  solves `A x = b`
  [LS, (5.7.22), p. 298, (5.7.23)–(5.7.24), p. 299, and Theorem 5.7.7, p. 300; G, p. 55].
  Route: take an orthonormal basis `w₀, …, w_{n−1}`, `b = Σ g_j w_j` with
  `g_j = √(f_j² − f_{j+1}²)` and `f_n = 0`, and define `A` by `A b = w₀`, `A w_j = w_{j+1}` for
  `j < n − 2` and the companion relation of `∏ (z − λ_j)` at the last step; then
  `A K_k(A, b) = span(w₀, …, w_{k−1})`, and the residual is the component of `b` on the rest.

**Checks.**
- The construction reproduces the residual curves `[1, 1, 1, 1]` (eigenvalues `1, 2, 3, 4`),
  `[3, 2, 2, 0.5, 0.1]` (eigenvalues `1, −1, i, −i, 2`), `[1, 0.5]` (a double eigenvalue `5`) and
  `[2]` with the prescribed spectra and r_n = 0.
- Nonzero eigenvalues are needed: for `n = 1` and the eigenvalue `0`, `A = 0` and every residual
  equals `b`, so `r₁ = 0` fails.

*Needs:* IterativeMethodsForLinearSystems §5.1; MatrixFactorizationsAndSparseElimination §1.2
(`IsEigenvalueEnumeration`); Mathlib `Matrix.charpoly`, `Orthonormal`.

## Layer 6: preconditioned conjugate gradients

### 6.1 Preconditioned iterates

`IsPCGIterate A M b x₀ k x` says that `x − x₀ ∈ K_k(M⁻¹ A, M⁻¹ r₀)` and that `x` minimises the
energy norm of the error `x − A⁻¹ b` there.

- **The preconditioned operator** (`inv_mul_isSelfAdjoint_inner`). For Hermitian `A` and positive
  definite `M`, `M⁻¹ A` is self-adjoint for `⟨x, y⟩_M = y* M x`, and positive when `A` is
  positive definite [SaI, §9.2.1, p. 277; Ha, (10.23), p. 242]. Route: `y* M M⁻¹ A x = y* A x`.
- **Transformed conjugate gradients** (`isPCGIterate_iff_isCGIterate`). If `M = C Cᴴ` with `C`
  invertible, `x` is a `k`-th preconditioned iterate exactly when `Cᴴ x` is a `k`-th conjugate
  gradient iterate for `(C⁻¹ A C⁻ᴴ) u = C⁻¹ b` from `Cᴴ x₀` [SaI, §9.2.1, p. 278]. Route:
  `Cᴴ (M⁻¹ A)ʲ M⁻¹ r₀ = (C⁻¹ A C⁻ᴴ)ʲ C⁻¹ r₀`, and `‖Cᴴ e‖` in the energy norm of `C⁻¹ A C⁻ᴴ` is
  `‖e‖_A`; both hold for singular `A` as well, where both inverses are `0`.

**Checks.**
- `isPCGIterate_one`, a proved Check: with `M = I` the preconditioned iterates are the conjugate
  gradient iterates of IterativeMethodsForLinearSystems §4.2.
- `A = I`, `M = diag(1, 2)`, `b = (1, 1)`, `x₀ = 0`: the first preconditioned iterate is
  `(1.2, 0.6)`, at error `0.4472`, while the unpreconditioned one is the solution `(1, 1)`. A
  convention taking `K_k(M⁻¹ A, r₀)` would return `(1, 1)` here.

*Needs:* IterativeMethodsForLinearSystems §§4.1–4.2.

### 6.2 The recurrence

`pcgIterate A M b x₀ k` is the `k`-th state `(x_k, r_k, p_k)` of the recurrence
`α = r* M⁻¹ r / p* A p`, `x' = x + α p`, `r' = r − α A p` and
`p' = M⁻¹ r' + (r'* M⁻¹ r' / r* M⁻¹ r) p`, started at `(x₀, r₀, M⁻¹ r₀)`;
`pcgStepSize` and `pcgStep` are its step size and step.

- **Change of variables** (`pcgIterate_eq_hsIterate`). If `M = C Cᴴ` with `C` invertible, the
  states map to those of the Hestenes–Stiefel recurrence for `C⁻¹ A C⁻ᴴ` and `C⁻¹ b` from
  `Cᴴ x₀` under `(x, r, p) ↦ (Cᴴ x, C⁻¹ r, Cᴴ p)` [SaI, Algorithms 9.1–9.2, pp. 277–278]. Route:
  induction on `k`, using `M⁻¹ = C⁻ᴴ C⁻¹`; the junk values at a zero denominator agree on both
  sides.
- **The recurrence computes the minimisers** (`pcgIterate_spec`). For positive definite `A` and
  `M` and every `k`, `x_k` is a `k`-th preconditioned iterate and r_k = b − A x_k [SaI,
  §9.2.1, pp. 276–278; Ha, (10.23), p. 242]. Route: the change of variables with `C` a Cholesky
  factor of `M`, KrylovMethodsAndOrthogonalPolynomials §3.2 for the positive definite matrix
  `C⁻¹ A C⁻ᴴ`, and §6.1.

**Checks.**
- `pcgStep_one`, a proved Check: with `M = I` the step is the Hestenes–Stiefel step of
  KrylovMethodsAndOrthogonalPolynomials §3.2.
- `A = [[2, 1], [1, 2]]`, `M = diag(2, 1)`, `b = (1, 0)`, `x₀ = 0`: the solution is
  `(2/3, −1/3)` at initial error `0.8165`; the recurrence gives `α₀ = 1`, `x₁ = (1/2, 0)` at
  error `0.4082`, then `α₁ = 2/3` and `x₂ = (2/3, −1/3)`, the solution; the state at `k = 3`
  repeats it through the junk value `α = 0`.
- The example of §6.1: `α = 1.2` and `x₁ = (1.2, 0.6)`.

*Needs:* §6.1; KrylovMethodsAndOrthogonalPolynomials §3.2 (`hsStep`, `hsIterate` and their
equality with the conjugate gradient iterates); Mathlib `Matrix.PosDef`.

### 6.3 The convergence bound

- **Spectral constants of the pencil** (`posSemidef_sub_smul_iff`). For Hermitian `A` and positive
  definite `M`, `γ M ≤ A` in the Loewner order exactly when `γ` is at most every eigenvalue of
  `M⁻¹ A`, and `A ≤ γ M` exactly when `γ` is at least every eigenvalue of `M⁻¹ A`. Route: with
  `M = C Cᴴ`, `A − γ M = C (C⁻¹ A C⁻ᴴ − γ I) Cᴴ`, and `M⁻¹ A` is similar to `C⁻¹ A C⁻ᴴ`.
- **The bound** (`IsPCGIterate.energyNorm_sub_le`). If `A` is Hermitian, `M` positive definite
  and `γ M ≤ A ≤ Γ M` with `0 < γ ≤ Γ`, every `k`-th preconditioned iterate satisfies
  `‖x − A⁻¹ b‖_A ≤ 2 ((√κ − 1)/(√κ + 1))^k ‖x₀ − A⁻¹ b‖_A` with `κ = Γ/γ` [Ha, Theorem 10.17 and
  (10.24), p. 242, with `W = M`, which gives the sharper `2 c^k/(1 + c^{2k})`]. Route: §6.1 and
  IterativeMethodsForLinearSystems §4.5 for `C⁻¹ A C⁻ᴴ`, whose eigenvalues lie in `[γ, Γ]` by the
  previous headline.

**Checks.**
- The example of §6.2: `M⁻¹ A` has the eigenvalues `γ = (3 − √3)/2 = 0.6340` and
  `Γ = (3 + √3)/2 = 2.3660`; `A − γ M` and `Γ M − A` are positive semidefinite and singular, and
  `A − (γ + 10⁻³) M` has the eigenvalue `−0.0017`.
- In the same example `κ = 3.7321`, `q = (√κ − 1)/(√κ + 1) = 0.3178`, and at `k = 1` the error
  `0.4082` is below the bound `2 q · 0.8165 = 0.5190`.
- `M = A`: `γ = Γ = 1`, and the first iterate is the solution, matching the bound `0` for `k ≥ 1`.

*Needs:* §6.1; IterativeMethodsForLinearSystems §4.5; Mathlib `Matrix.PosSemidef`, Loewner order.

## Downstream consumers

- Krylov methods for eigenvalue problems (implicitly restarted Arnoldi, Krylov–Schur) consume the
  Arnoldi relation (§1.2), the Ritz values at invariant spaces and their uniqueness (§§1.2, 1.4),
  and the smallest-Ritz-value bound (§1.5).
- Regularization of ill-posed problems and low-rank approximation consume Golub–Kahan
  bidiagonalization (§2.1) for LSQR and Lanczos bidiagonalization.
- Discretizations of elliptic problems consume Young's formula (§§4.3–4.4) for the model problem,
  the deletion splittings (§3.2) for block iterations, and the preconditioned conjugate gradient
  bound (§6.3) for spectrally equivalent preconditioners.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every statement of `Suggested.lean` and the prose
targets of the layers above. It owns the Arnoldi basis and Arnoldi relation for general matrices,
the Arnoldi polynomial, the uniqueness of Hessenberg reductions with a given first column, the
Kaniel–Paige–Saad bound for the smallest Ritz value, Golub–Kahan bidiagonalization and the
Golub–Reinsch step, weak regular splittings and splittings by deletion from an M-matrix, Young's
theory of consistently ordered matrices, GMRES through the Arnoldi relation with the
condition-number and field-of-values bounds and the Greenbaum–Pták–Strakoš theorem, and
preconditioned conjugate gradients.

Inputs, not restated:
- Mathlib: matrices, characteristic polynomials, `Matrix.IsUpperHessenberg`,
  `Matrix.IsUpperTriangular`, `Matrix.PosDef` and `Matrix.PosSemidef`, Hermitian eigenvalues and
  eigenvector bases, `LinearMap.singularValues`, Gram–Schmidt orthogonalization, Chebyshev
  polynomials, the spectral radius and the scoped matrix norms.
- Tau Ceti: `TauCeti.conditionNumber`, the invariance of singular values under unitary
  factors, and the Perron–Frobenius eigenvector of a nonnegative matrix.
- [IterativeMethodsForLinearSystems](../IterativeMethodsForLinearSystems/README.md): the energy
  norm (§3.4), Krylov spaces (§4.1), conjugate gradient iterates and their bound (§§4.2, 4.5),
  minimal residual iterates and their polynomial form (§5.1), the Jacobi and SOR iteration
  matrices (§2.1), and Kahan's bound (§2.3).
- [KrylovMethodsAndOrthogonalPolynomials](../KrylovMethodsAndOrthogonalPolynomials/README.md):
  the Lanczos vectors and matrix (§2.1), the Hestenes–Stiefel recurrence and its equality with
  the conjugate gradient iterates (§3.2), and the Kaniel–Paige–Saad bound for the largest Ritz
  value (§5.1).
- [RegularSplittingsAndMMatrices](../RegularSplittingsAndMMatrices/README.md): the comparison of
  spectral radii (§1.1), the Neumann series criterion (§1.3), the regular splitting criterion
  (§2.1) and the Jacobi criterion for M-matrices (§2.3).
- MatrixFactorizationsAndSparseElimination: the conventions, `IsEigenvalueEnumeration`
  (§1.2) and `householder` (§5.1).
- DenseEigenvalueAlgorithms: `IsTridiagonal` and `IsUnreducedHessenberg` (§§5.1–5.2),
  the shifted QR step and its deflation (§5.2), Krylov matrices of Hessenberg reductions (§6.1),
  the implicit Q theorem (§6.2) and the implicit shift (§6.3).

Left to other roadmaps:
- the Hermitian Lanczos process, its three-term relation, Ritz values, Gauss quadrature, the
  conjugate gradient recurrence and the Kaniel–Paige–Saad bound for the largest Ritz value
  (KrylovMethodsAndOrthogonalPolynomials §§2.1–5.2);
- regular splittings, M-matrices, the Stein–Rosenberg theorem and the comparison theorems
  (RegularSplittingsAndMMatrices);
- conjugate gradient and minimal residual iterates as minimisers, the bound for normal matrices,
  finite termination, Kahan's bound and the theorem of Ostrowski and Reich
  ([IterativeMethodsForLinearSystems](../IterativeMethodsForLinearSystems/README.md));
- Householder reduction to Hessenberg form, the QR algorithm and the singular value decomposition
  (DenseEigenvalueAlgorithms).

Every result that is not listed in a layer belongs to the
[boundary list](#beyond-this-roadmap).

## Exact supplier contracts

### From Mathlib

- `Matrix.IsUpperHessenberg`, `Matrix.IsUpperTriangular`, `Matrix.charpoly`, `unitary`.
- `Matrix.PosDef`, `Matrix.PosSemidef`, `Matrix.IsHermitian.eigenvalues`,
  `Matrix.IsHermitian.eigenvectorBasis`.
- `LinearMap.singularValues` of `Matrix.toEuclideanLin`.
- `InnerProductSpace.gramSchmidtNormed`, `Polynomial.Chebyshev.T`, `spectralRadius`.
- `Matrix.aeval_self_charpoly`, `Matrix.det_mul`, `Polynomial.aeval`, `Orthonormal`.
- The scoped norms `Matrix.Norms.L2Operator`.

### From Tau Ceti

- `TauCeti.conditionNumber` (`TauCeti/Analysis/Normed/Ring/StableSequence.lean`), the product
  `‖a‖ ‖a⁻¹‖` in a normed ring.
- `LinearMap.singularValues_linearIsometry_comp` and
  `LinearMap.singularValues_comp_linearIsometryEquiv`
  (`TauCeti/Analysis/InnerProductSpace/SingularValues.lean`), for §2.1.
- `Matrix.exists_mulVec_eq_smul_of_nonneg`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Nonnegative.lean`): a nonnegative square matrix
  of positive order has a nonnegative nonzero eigenvector for its spectral radius; for §3.1,
  applied to the transpose.

### From [IterativeMethodsForLinearSystems](../IterativeMethodsForLinearSystems/README.md)

- §2.1: `jacobiMatrix`, `strictLowerPart`, `strictUpperPart` and `sorMatrix`, copied verbatim.
- §2.3: Kahan's bound `ρ(L_ω) ≥ |ω − 1|` for nonzero diagonal and order at least one.
- §3.4: `energyNorm`, copied verbatim.
- §4.1: `krylov`, copied verbatim, with the invariance of Krylov spaces.
- §4.2: `IsCGIterate`, copied verbatim.
- §4.5: the bound `2 ((√κ − 1)/(√κ + 1))^k` for Hermitian `A` with eigenvalues in `[α, β]`,
  `0 < α ≤ β`.
- §5.1: `IsGMRESIterate`, copied verbatim, and the polynomial optimality of its iterates.

### From [KrylovMethodsAndOrthogonalPolynomials](../KrylovMethodsAndOrthogonalPolynomials/README.md)

- §2.1: `lanczosVec` and `lanczosMatrix`, copied verbatim, and for Hermitian `A` the identity of
  the characteristic polynomial of `lanczosMatrix A b k` with the monic orthogonal polynomial of
  the spectral measure, for `k` at most the grade.
- §3.2: `hsStepSize`, `hsStep` and `hsIterate`, copied verbatim, and for positive definite `A`
  the equality of the Hestenes–Stiefel iterates with the conjugate gradient iterates and of its
  residuals with `b − A x_k`.
- §5.1: the Kaniel–Paige–Saad bound for the largest zero of the orthogonal polynomial of degree
  `k + 1`, for eigenvalues equal to `λ` or in `[a, c]`, `c < λ`, positive weight at `λ`, and
  `k + 1` at most the grade.

### From [RegularSplittingsAndMMatrices](../RegularSplittingsAndMMatrices/README.md)

- §1.1: for complex `A` and real `B` with `‖A i j‖ ≤ B i j`, `ρ(A) ≤ ρ(B)`; for §3.2.
- §1.3: for `B ≥ 0`, `ρ(B) < 1` if and only if `I − B` is invertible with `(I − B)⁻¹ ≥ 0`; for
  §§3.1–3.2.
- §2.1: for `A = M − N` with `M` invertible, `M⁻¹ ≥ 0` and `N ≥ 0`, `ρ(M⁻¹ N) < 1` if and only if
  `A` is invertible with `A⁻¹ ≥ 0`; for §3.2.
- §2.3: for real `A` with nonpositive off-diagonal entries, invertible with `A⁻¹ ≥ 0`,
  `ρ(jacobiMatrix A) < 1`; for §3.2.

### From MatrixFactorizationsAndSparseElimination

- Conventions and Layer 1: the matrix conventions;
- §1.2: `IsEigenvalueEnumeration`, copied verbatim;
- §5.1: `householder`, copied verbatim, with its unitarity and the reflector that maps a vector to
  a multiple of a coordinate vector.

### From DenseEigenvalueAlgorithms

- §5.1: `IsTridiagonal`, copied verbatim;
- §5.2: `IsUnreducedHessenberg`, copied verbatim, the shifted QR step on an unreduced Hessenberg
  matrix and its deflation when the shift is an eigenvalue;
- §6.1: for unitary `Q` with Hessenberg `Qᴴ A Q`, the Krylov matrix of `A` and the first column of
  `Q` is `Q` times an upper triangular matrix whose diagonal entries are products of subdiagonal
  entries;
- §6.2: the implicit Q theorem, with the last subdiagonal entry allowed to vanish;
- §6.3: the implicitly shifted QR step for a shift that is not an eigenvalue.

## Beyond this roadmap

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **Restarted and truncated Krylov methods** (GMRES(m), implicitly restarted Arnoldi), whose
  convergence theory is not complete in the sources.
- **Biorthogonal methods** (BiCG, QMR, BiCGStab) and the nonsymmetric Lanczos process, with their
  breakdowns.
- **The Kaniel–Paige–Saad bounds for interior Ritz values** [SaE, Theorem 6.4, p. 149, states
  them for every index and proves the first].
- **Young's theory for p-cyclic matrices** [V, §4.4] and symmetric SOR.
- **Ideal GMRES and the worst-case GMRES polynomial**, and GMRES bounds on ellipses and through
  pseudospectra.
- **Rounding errors** of Arnoldi, Lanczos and Householder bidiagonalization.

## Prior formalization

[lean-NASC](https://github.com/bjbraams/lean-NASC) (Apache-2.0), by the author of this roadmap,
at commit 609a366, proves without `sorry` four statements close to targets of this roadmap: the
Arnoldi frame (NASC.exists_arnoldiFrame, `NASC/EigenvalueMethods.lean`), the existence form of
§§1.1–1.2 under the hypothesis `dim K_m(A, b) = m`; weak regular splittings
(NASC.inverse_nonneg_iff_spectralRadius_lt_one, `NASC/IterativeMethods.lean`), §3.1; and, in
`NASC/IterativeMethods/Krylov.lean`, the preconditioned conjugate gradient bound
(NASC.IsConjugateGradient.energyNorm_error_le), §6.3 in the sharper form `2 qᵏ/(1 + q²ᵏ)` for
iterates defined by the recurrence, and the field-of-values bound
(NASC.IsGMRESIterate.norm_residual_le_of_fieldOfValues), §5.3. It states with `sorry` the
Kaniel–Paige–Saad bound for the largest Ritz value (NASC.kaniel_paige_saad), Golub–Kahan
bidiagonalization (NASC.exists_unitary_conjTranspose_mul_bidiagonal) and the
Greenbaum–Pták–Strakoš theorem (NASC.exists_isGMRESIterate_norm_residual_eq). Its modules are a
cited source, not the specification.

## References

- [G] A. Greenbaum, *Iterative Methods for Solving Linear Systems*, SIAM, 1997, §§2.2, 3.2.
- [Ha] W. Hackbusch, *Iterative Solution of Large Sparse Systems of Equations*, 2nd ed., Springer,
  2016.
- [LS] J. Liesen, Z. Strakoš, *Krylov Subspace Methods: Principles and Analysis*, Oxford
  University Press, 2013.
- [P] B. N. Parlett, *The Symmetric Eigenvalue Problem*, SIAM Classics in Applied Mathematics,
  1998.
- [QSS] A. Quarteroni, R. Sacco, F. Saleri, *Numerical Mathematics*, 2nd ed., Springer, 2007.
- [SaE] Y. Saad, *Numerical Methods for Large Eigenvalue Problems*, revised ed., SIAM Classics in
  Applied Mathematics, 2011.
- [SaI] Y. Saad, *Iterative Methods for Sparse Linear Systems*, 2nd ed., SIAM, 2003; the
  author's web page carries this edition, whose numbering differs from that of his earlier
  manuscripts.
- [SB] J. Stoer, R. Bulirsch, *Introduction to Numerical Analysis*, 3rd ed., Springer, 2002.
- [TB] L. N. Trefethen, D. Bau, *Numerical Linear Algebra*, SIAM, 1997, Lectures 26, 31, 33–35.
- [V] R. S. Varga, *Matrix Iterative Analysis*, 2nd ed., Springer Series in Computational
  Mathematics 27, 2000.
