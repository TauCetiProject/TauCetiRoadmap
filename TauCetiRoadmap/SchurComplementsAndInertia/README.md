# Roadmap: Schur complements, inertia and determinant identities

**Summary.** For a block matrix `M = [[A, B], [C, D]]` the Schur complement of `A` is
`D − C A⁻¹ B`, and when `A` is singular a generalized Schur complement `D − C G B` is formed with
a generalized inverse `G`, any matrix with `A G A = A`. The library has the determinant and
inverse formulas for an invertible pivot block, the positive-semidefinite Schur criteria and the
signature of a symmetric matrix with its additivity along a block diagonal. This roadmap adds the
classical theory that rests on them, for singular pivot blocks wherever the theory allows.

The headline theorems are these.

- **Guttman and Haynsworth.** Over a field, if `A G B = B` and `C G A = C`, the rank of `M` is
  `rank A + rank (D − C G B)`; the blocks may be rectangular. Over a linearly ordered field, if
  `A` is symmetric and `A G B = B`, the positive and negative indices of the quadratic form of
  `[[A, B], [Bᵀ, D]]` are the sums of those of `A` and of `D − Bᵀ G B`.
- **The nullity theorem.** If two block matrices are inverse to each other, complementary
  corners have the same nullity.
- **Determinant identities.** Over every commutative ring, with no block invertible:
  `det M = det (A D − C B)` when `A` and `C` commute (Schur), and Sylvester's identity that the
  matrix of bordered minors of `A` in `M` has determinant `(det A)^(k−1) det M` for a trailing
  block of size `k ≥ 1`. With invertible pivots, the quotient formula
  `M/E = (M/K)/(E/K)` holds for nested leading blocks `K ⊂ E`.
- **Positive semidefinite matrices.** For any generalized inverse `G` of `A`, the Hermitian
  matrix `[[A, B], [Bᴴ, D]]` is positive semidefinite exactly when `A` is, `A G B = B` and
  `D − Bᴴ G B` is (Albert); then `D − Bᴴ G B` is the largest `X` in the Loewner order with
  `M − [[0, 0], [0, X]]` positive semidefinite (the shorted matrix), and its `i`-th largest
  eigenvalue lies between the `(i + rank A)`-th and the `i`-th largest eigenvalues of `M`.

Layer 1 is linear algebra over a field (ranks, quadratic forms, nullities); Layer 2 is
determinant algebra over commutative rings; Layer 3 is the positive semidefinite theory over `ℝ`
or `ℂ`. The layers use one another only where a route says so: 3.3 uses 1.1, 3.1 and 3.2. The
roadmap rests on Mathlib's block matrices, Schur determinant formula and Loewner order and on Tau
Ceti's signature theory, its positive semidefinite block lemmas and its eigenvalue perturbation
bounds. Roadmaps on main that use Schur complements in routes (KalmanFiltering,
HankelFormsAndRealMomentProblems, PositiveDefiniteSequencesAndToeplitzForms,
OperatorMonotoneFunctionsAndMatrixMeans, CharacteristicPolynomialsAndStarComplements) can cite
these statements for singular pivots.

## Conventions

- **Blocks.** `fromBlocks A B C D` is Mathlib's block matrix on sum types; `M.toBlocks₁₁`,
  `M.toBlocks₁₂`, `M.toBlocks₂₁`, `M.toBlocks₂₂` are its blocks. `[[A, B], [C, D]]` in the text is
  `fromBlocks A B C D`. Index types are finite; nothing requires them to be nonempty unless a
  statement says so.
- **Generalized inverses.** A generalized inverse of `A` is any `G` with `A G A = A`. Layer 1
  does not ask even that: 1.1 and 1.2 assume only the identities `A G B = B` (and `C G A = C`)
  that make the block elimination work. The generalized Schur complement is written out as
  `D − C G B` (or `D − Bᵀ G B`, `D − Bᴴ G B`).
- **The Schur complement** `schurCompl M` (2.3) is `D − C A⁻¹ B` with Mathlib's inverse, which is
  `0` when `det A` is not a unit; statements about it assume the needed determinants are units.
- **Bordered minors** `borderedMinors M` (2.2) is the matrix on the trailing index type `n`
  whose `(i, j)` entry is the determinant of `M` restricted to the rows `m ∪ {i}` and the columns
  `m ∪ {j}`.
- **Inertia.** For a square matrix `X` over a linearly ordered field, its positive and negative
  indices are Mathlib's `sigPos` and `sigNeg` of the quadratic form `x ↦ x ⬝ᵥ X *ᵥ x`
  (`Matrix.toQuadraticForm'`). Only the symmetric part of `X` is seen by this form.
- **Positivity and order.** `PosSemidef` is Mathlib's, over `RCLike 𝕜` with the order of the
  scope `ComplexOrder`. With `open scoped MatrixOrder`, `X ≤ Y` is the Loewner order,
  `(Y − X).PosSemidef` (Mathlib's `Matrix.le_iff`).
- **Eigenvalues** of a Hermitian matrix are Mathlib's `Matrix.IsHermitian.eigenvalues₀`, indexed
  by `Fin (card n)` in decreasing order, with multiplicity.

## Layer 1: rank, inertia and nullity

### 1.1 Guttman's rank formula for generalized Schur complements

**Theorem** (`rank_fromBlocks_eq_add_rank_sub`). Let `K` be a field, `A : m × p`, `B : m × q`,
`C : n × p`, `D : n × q` and `G : p × m` with `A G B = B` and `C G A = C`. Then

`rank [[A, B], [C, D]] = rank A + rank (D − C G B)`.

Source: [St, (1.4)–(1.5), p. 39] for invertible `A` (Guttman's formula), and [St, (1.43)–(1.46),
pp. 44–45] for a generalized inverse `G` with the two conditions. Here `G` need not satisfy
`A G A = A`; the route below uses only the two stated identities.

*Route* (proved here). Put `P = [[1, 0], [−C G, 1]]` on `m ⊕ n` and `Q = [[1, −G B], [0, 1]]` on
`p ⊕ q`; both have determinant `1` (`Matrix.det_fromBlocks_zero₁₂`,
`Matrix.det_fromBlocks_zero₂₁`). Block multiplication (`Matrix.fromBlocks_multiply`) gives
`P M Q = [[A, B − A G B], [C − C G A, D − 2 C G B + C G A G B]]`, and `C G A G B = C G B` by
`A G B = B`, so `P M Q = [[A, 0], [0, D − C G B]]`. Multiplying by matrices with unit determinant
keeps the rank (`Matrix.rank_mul_eq_left_of_isUnit_det`, `Matrix.rank_mul_eq_right_of_isUnit_det`).
Finally `rank [[X, 0], [0, Y]] = rank X + rank Y`: the matrix sends `(u, v)` to `(X u, Y v)`, so the
range of its `mulVecLin` is the product of the two ranges and its dimension is the sum.

*Needs:* Mathlib `Matrix.fromBlocks_multiply`, `Matrix.det_fromBlocks_zero₁₂`,
`Matrix.det_fromBlocks_zero₂₁`, `Matrix.rank_mul_eq_left_of_isUnit_det`,
`Matrix.rank_mul_eq_right_of_isUnit_det`.

**Checks.**
- `A = [[1, 1], [1, 1]]`, `G = [[1, 0], [0, 0]]` (so `A G A = A`), `B = (1, 1)ᵀ`, `C = (2, 2)`,
  `D = (5)`: `A G B = B`, `C G A = C`, `D − C G B = (3)`, and the `3 × 3` matrix
  `[[1, 1, 1], [1, 1, 1], [2, 2, 5]]` has rank `2 = 1 + 1`.
- Negative control (`C G A = C` fails): `A = [[1, 0], [0, 0]]`, `G = 1`, `B = 0`, `C = (0, 1)`,
  `D = (0)`. Then `rank M = 2` but `rank A + rank (D − C G B) = 1`.

### 1.2 Haynsworth's inertia formula for generalized Schur complements

**Theorem** (`sigPos_sigNeg_fromBlocks`). Let `K` be a linearly ordered field, `A : m × m` with
`Aᵀ = A`, `B : m × n`, `D : n × n` and `G : m × m` with `A G B = B`. Then

`sigPos [[A, B], [Bᵀ, D]] = sigPos A + sigPos (D − Bᵀ G B)`, and the same for `sigNeg`,

where `sigPos X` and `sigNeg X` are the indices of the quadratic form of `X`.

Source: [St, (1.12)–(1.14), pp. 40–41] (Haynsworth's formula, real symmetric `M`, invertible
`A`) and [St, (1.50)–(1.52), p. 46] (a generalized inverse with `A A⁻ B = B`). The statement here
is over every linearly ordered field, does not ask `A G A = A`, and lets `D` be any square matrix:
the forms of `M` and of `D − Bᵀ G B` see only the symmetric part of `D`.

*Route* (proved here). Put `P = [[1, 0], [−Bᵀ Gᵀ, 1]]`, of determinant `1`. Since `Aᵀ = A`,
`Bᵀ − Bᵀ Gᵀ A = (B − A G B)ᵀ = 0`, and block multiplication gives
`P M Pᵀ = [[A, 0], [0, D − Bᵀ Gᵀ B]]`. Moreover `Bᵀ G B = (A G B)ᵀ G B = Bᵀ Gᵀ (A G B) = Bᵀ Gᵀ B`,
so the corner is `D − Bᵀ G B`. Tau Ceti's `Matrix.isometryEquivCongr` makes the forms of `M` and
`P M Pᵀ` isometric, and `Matrix.isometryEquivFromBlocks` makes the form of a block-diagonal matrix
isometric to the product of the forms of its blocks. Isometric forms have the same indices
(Mathlib `QuadraticMap.Equivalent.sigPos_eq`, `QuadraticMap.Equivalent.sigNeg_eq`), and the
indices of a product are the sums (Tau Ceti `QuadraticForm.sigPos_prod`,
`QuadraticForm.sigNeg_prod`).

*Needs:* Mathlib `Matrix.fromBlocks_multiply`, `Matrix.det_fromBlocks_zero₂₁`,
`QuadraticMap.Equivalent.sigPos_eq`, `QuadraticMap.Equivalent.sigNeg_eq`; Tau Ceti
`Matrix.isometryEquivCongr`, `Matrix.isometryEquivFromBlocks`, `QuadraticForm.sigPos_prod`,
`QuadraticForm.sigNeg_prod`.

**Checks.**
- Singular `A` with a non-symmetric `G`: `A = [[1, 1], [1, 1]]`, `G = [[0, 1], [0, 0]]`
  (`A G A = A`), `B = (1, 1)ᵀ` (`A G B = B`), `D = (0)`. Then `D − Bᵀ G B = (−1)`, the indices
  of `A` are `(1, 0)` and those of `(−1)` are `(0, 1)`. The matrix
  `M = [[1, 1, 1], [1, 1, 1], [1, 1, 0]]` has characteristic polynomial `t (t² − 2t − 2)` and
  eigenvalues `0, 1 ± √3`, so its indices are `(1, 1)`.
- Negative control (`A G B = B` fails): `A = (0)`, `G = (1)`, `B = (1)`, `D = (0)`. `M` has indices
  `(1, 1)`, while `A` has `(0, 0)` and `D − Bᵀ G B = (−1)` has `(0, 1)`.

### 1.3 The nullity theorem

**Theorem** (`rank_toBlocks₁₂_add_card`). Let `K` be a field, `M : (m ⊕ n) × (p ⊕ q)` and
`N : (p ⊕ q) × (m ⊕ n)` with `M N = 1` and `N M = 1`. The corner `M₁₂` (rows `m`, columns `q`)
and the complementary corner `N₁₂` (rows `p`, columns `n`) have the same nullity:

`rank M₁₂ + |n| = rank N₁₂ + |q|`.

Source: [Ku, Theorem 1.1, p. 98] ("complementary submatrices of a square matrix and its inverse
have the same nullity", for an index set and its complement); the corner form here, with row and
column partitions chosen independently, is that statement after reordering rows and columns.
[SN] is the account [Ku] refers to.

*Route* (proved here). Nullity is the number of columns minus the rank
(`LinearMap.finrank_range_add_finrank_ker`), so the claim is `dim ker M₁₂ = dim ker N₁₂`. For
`x` in `ker M₁₂ ⊆ K^q` put `v = (0, x) ∈ K^(p ⊕ q)`. Then `M v = (M₁₂ x, M₂₂ x) = (0, M₂₂ x)` and
`v = N M v = (N₁₂ M₂₂ x, N₂₂ M₂₂ x)`. So `M₂₂ x ∈ ker N₁₂ ⊆ K^n`, and `x = N₂₂ M₂₂ x` shows that
`x ↦ M₂₂ x` is injective on `ker M₁₂`. Hence `dim ker M₁₂ ≤ dim ker N₁₂`. The hypotheses are
symmetric in `M` and `N`, and the complementary corner of `N₁₂` in `M` is `M₁₂`, so the same
argument with `M` and `N` exchanged gives the reverse inequality.

*Needs:* Mathlib `LinearMap.finrank_range_add_finrank_ker`.

**Checks.**
- `M = N = 1` on `Fin 3`, `m = {0, 1}`, `n = {2}`, `p = {0}`, `q = {1, 2}`: `M₁₂ = [[0, 0], [1, 0]]`
  has rank `1`, `N₁₂ = (0)` has rank `0`, and `1 + 1 = 0 + 2`.
- `M = [[2, 1], [1, 1]]`, `N = [[1, −1], [−1, 2]]` with one row and column in each part:
  `M₁₂ = (1)`, `N₁₂ = (−1)`, `1 + 1 = 1 + 1`.
- Empty corners: if `m` and `p` are empty, `M₁₂` has no rows and `N₁₂` no rows, both have rank
  `0`, and the identity is `|n| = |q|`, the size of the square matrix `M`.

### Examples

- With `A = [[1, 1], [1, 1]]` and `G = [[0, 1], [0, 0]]` as in 1.2, every `B = A Y` satisfies
  `A G B = B`, and 1.1 and 1.2 apply to `[[A, B], [Bᵀ, D]]` for every `D`: the rank is
  `1 + rank (D − Bᵀ G B)` and the indices are `(1, 0)` plus those of `D − Bᵀ G B`.
- `M = [[1, 1], [0, 1]]` has inverse `N = [[1, −1], [0, 1]]`. With one index in each part,
  `M₁₂ = (1)` and `N₁₂ = (−1)` both have nullity `0`; the corners `M₂₁ = (0)` and `N₂₁ = (0)`
  both have nullity `1`, which is 1.3 for the transposes `Mᵀ` and `Nᵀ`.

### Dependencies

Mathlib's block matrices, ranks, rank–nullity and quadratic-form indices; Tau Ceti's congruence
and block-diagonal isometries of quadratic forms and the additivity of `sigPos` and `sigNeg` on
products. No earlier target.

## Layer 2: determinant identities and the quotient formula

### 2.1 Schur's determinant formula for commuting blocks

**Theorem** (`det_fromBlocks_of_mul_comm`). Let `R` be a commutative ring and `A, B, C, D` square
matrices of the same size with `A C = C A`. Then `det [[A, B], [C, D]] = det (A D − C B)`.

Source: [St, (1.6), pp. 39–40] (Schur, `E G = G E`, all blocks square), stated there without an
invertibility hypothesis.

*Route* (proved here). First, without hypotheses on invertibility, the identity
`[[1, 0], [−C, A]] [[A, B], [C, D]] = [[A, B], [A C − C A, A D − C B]] = [[A, B], [0, A D − C B]]`
holds by block multiplication and `A C = C A`, and taking determinants of block triangular
matrices gives `det A · det M = det A · det (A D − C B)`. To cancel `det A`, work over `R[X]` with
`A' = X • 1 + A` (the characteristic matrix of `−A`), which still commutes with `C`; its
determinant is the characteristic polynomial of `−A`, monic, hence not a zero divisor
(`Matrix.charpoly_monic`). Cancelling gives the identity over `R[X]` for `A'`, and evaluating at
`X = 0` (a ring homomorphism, which commutes with `det` by `RingHom.map_det`) gives it for `A`.

*Needs:* Mathlib `Matrix.fromBlocks_multiply`, `Matrix.det_fromBlocks_zero₁₂`,
`Matrix.det_fromBlocks_zero₂₁`, `Matrix.charpoly_monic`, `RingHom.map_det`.

**Checks.**
- `A` singular: `A = [[1, 0], [0, 0]]`, `C = [[3, 0], [0, 2]]` (diagonal, so `A C = C A`),
  `B = [[1, 2], [0, 1]]`, `D = [[0, 1], [1, 1]]`: `det M = 6 = det (A D − C B)`.
- The order of the product matters: `A = [[1, −1], [1, 0]]`, `C = 1 − A = [[0, 1], [−1, 1]]`
  (so `A C = C A`), `B = [[−1, 0], [−1, −1]]`, `D = [[−1, 1], [1, −1]]`. Then `det M = 1 =
  det (A D − C B)`, but `det (A D − B C) = 0`.
- Negative control (`A C ≠ C A`): `A = [[−1, 1], [−1, 0]]`, `B = [[1, 0], [−1, −1]]`,
  `C = [[−1, 0], [0, 0]]`, `D = [[0, −1], [0, 0]]` give `det M = 0` and `det (A D − C B) = 1`.

### 2.2 Sylvester's determinant identity

**Definition** (`borderedMinors`). For `M` on `m ⊕ n`, `borderedMinors M` is the `n × n` matrix
whose `(i, j)` entry is the determinant of the submatrix of `M` on the rows `m ∪ {i}` and the
columns `m ∪ {j}`, written with `Matrix.submatrix` and `Sum.elim Sum.inl (fun _ : Unit => …)`.

**Theorem** (`det_borderedMinors`). Over a commutative ring `R`, for `n` nonempty,

`det (borderedMinors M) = (det M₁₁)^(|n| − 1) · det M`.

Source: [BS, (7)–(8), p. 772], over a field with `M₁₁` invertible. The statement here is over
every commutative ring and needs no invertibility.

*Route* (proved here). Step 1, over a field with `det M₁₁ ≠ 0`. The bordered submatrix for
`(i, j)` is a block matrix with leading block `M₁₁` and a `1 × 1` corner, so Mathlib's
`Matrix.det_fromBlocks₁₁` gives entry `det M₁₁ · (D_ij − C_i M₁₁⁻¹ B_j)` [BS, (5)]: the matrix of
bordered minors is `det M₁₁ • schurCompl M`. Hence its determinant is
`(det M₁₁)^|n| det (schurCompl M)`, and `det M = det M₁₁ · det (schurCompl M)` by
`Matrix.det_fromBlocks₁₁` again; since `|n| ≥ 1` this is `(det M₁₁)^(|n| − 1) det M`. Step 2,
generic case. Let `S = MvPolynomial ((m ⊕ n) × (m ⊕ n)) ℤ` and `X` the generic matrix
(`Matrix.mvPolynomialX`). Its leading block is the generic matrix on `m` after renaming
variables, so its determinant is nonzero (`Matrix.det_mvPolynomialX_ne_zero`). `S` is a domain;
apply Step 1 in its fraction field and use injectivity of `S → Frac S` to get the identity for
`X` over `S`. For any `M` over `R`, the evaluation `S → R` at the entries of `M` is a ring
homomorphism sending `X` to `M`; both sides commute with it (`RingHom.map_det`, entrywise for the
bordered minors), which gives the identity for `M`.

*Needs:* 2.3 (the definition `schurCompl`, in Step 1 only); Mathlib `Matrix.det_fromBlocks₁₁`,
`Matrix.mvPolynomialX`, `Matrix.det_mvPolynomialX_ne_zero`, `RingHom.map_det`.

**Checks.**
- `M = [[1, 2, 3], [4, 5, 6], [7, 8, 10]]`, `m = {0}`: the bordered minors are
  `[[−3, −6], [−6, −11]]` with determinant `−3`, and `det M = −3 = 1^1 · (−3)`.
- Singular leading block: `M = [[0, 1, 0], [1, 0, 0], [0, 0, 1]]`, `m = {0}`: the bordered minors
  are `[[−1, 0], [0, 0]]`, determinant `0 = 0^1 · det M`.
- Negative control (`n` empty): for `M = (2)` on `m = {0}` the left side is the empty
  determinant `1`, the right side `2^0 · 2 = 2`; the hypothesis `Nonempty n` is needed.

### 2.3 The quotient formula

**Definition** (`schurCompl`). For `M` on `m ⊕ n` over a commutative ring,
`schurCompl M = M₂₂ − M₂₁ M₁₁⁻¹ M₁₂`, with Mathlib's matrix inverse.

**Theorem** (`schurCompl_schurCompl`). Let `M` be a matrix on `(l ⊕ m) ⊕ n` over a commutative
ring, `E = M₁₁` its block on `l ⊕ m` and `K = E₁₁` the block of `E` on `l`, with `det K` and
`det E` units. Let `M'` be `M` with its index type reassociated to `l ⊕ (m ⊕ n)`
(`Matrix.submatrix` along `(Equiv.sumAssoc l m n).symm`). Then

`schurCompl (schurCompl M') = schurCompl M`,

that is `(M/K)/(E/K) = M/E`; the leading block of `M'/K` on `m` is `E/K`.

Source: [BS, (19), p. 776], over a field (the Crabtree–Haynsworth quotient property);
[FGK, Proposition 5.3] for nonnegative operators.

*Route* (proved here). Write `E = [[K, F₁], [G₁, N]]`, `M = [[E, F], [G, H]]` with
`F = [F_l; F_m]`, `G = [G_l, G_m]`. Mathlib's `Matrix.det_fromBlocks₁₁` gives
`det E = det K · det (E/K)`, so `E/K = N − G₁ K⁻¹ F₁` is invertible. Then `M'/K` is
`[[E/K, F_m − G₁ K⁻¹ F_l], [G_m − G_l K⁻¹ F₁, H − G_l K⁻¹ F_l]]`, and its Schur complement is
`H − G_l K⁻¹ F_l − (G_m − G_l K⁻¹ F₁)(E/K)⁻¹(F_m − G₁ K⁻¹ F_l)`. Expanding `H − G E⁻¹ F` with the
block inverse of `E` (Mathlib `Matrix.invOf_fromBlocks₁₁_eq`, for invertible `K` and `E/K`) gives
the same expression term by term. Mathlib's `⁻¹` agrees with `⅟` for unit determinants.

*Needs:* Mathlib `Matrix.det_fromBlocks₁₁`, `Matrix.invOf_fromBlocks₁₁_eq`,
`Matrix.fromBlocks_multiply`.

**Checks.**
- `M = [[2, 1, 1], [1, 2, 1], [1, 1, 2]]` with `l`, `m`, `n` of one index each:
  `M/K = [[3/2, 1/2], [1/2, 3/2]]` and `(M/K)/(E/K) = (4/3) = M/E`.
- Negative control (`det E = 0`): `M = [[1, 1, 1], [1, 1, 2], [1, 3, 5]]` with `K = (1)`;
  `(M/K)/(E/K) = (4)` but `M/E = (5)` (Mathlib's inverse of the singular `E` is `0`).
- Negative control (`det K = 0`): `M = [[0, 1, 1], [1, 0, 2], [3, 1, 5]]` with `K = (0)`;
  `(M/K)/(E/K) = (5)` but `M/E = (−2)`.

### Examples

- With `|m| = 1` and `|n| = 2`, Sylvester's identity is the Desnanot–Jacobi form
  `a₁₁ det M = det [[b₁₁, b₁₂], [b₂₁, b₂₂]]` with `b_ij` the `2 × 2` minors through `a₁₁`.
- With `|n| = 1`, 2.2 says that the single bordered minor is `det M`, and with `m` empty that
  `borderedMinors M = M`.
- Schur's formula with `C = 0` is the block triangular determinant `det A · det D`.

### Dependencies

Mathlib's block determinant and block inverse formulas, characteristic polynomials and generic
matrices. 2.2 uses the definition of 2.3. Nothing from Layer 1.

## Layer 3: positive semidefinite block matrices

Here `𝕜` is `ℝ` or `ℂ` (`RCLike`), `A : m × m`, `B : m × n`, `D : n × n`, and `G : m × m` is a
generalized inverse of `A` (`A G A = A`).

### 3.1 Albert's criterion with a generalized inverse

**Theorem** (`posSemidef_fromBlocks_iff`). `[[A, B], [Bᴴ, D]]` is positive semidefinite if and
only if `A` is positive semidefinite, `A G B = B` and `D − Bᴴ G B` is positive semidefinite.

Source: [Ga, Theorem 4.3, p. 12] (real symmetric, Moore–Penrose inverse, with
`(I − A A⁺) B = 0`); [FGK, Theorem 6.1] for operators. Here `G` is any generalized inverse and
`𝕜` is `ℝ` or `ℂ`.

*Route* (proved here). Suppose `M` positive semidefinite. Then `A` is (Tau Ceti
`Matrix.PosSemidef.toBlocks₁₁`), and the range of `B` lies in the range of `A` (Tau Ceti
`Matrix.PosSemidef.range_toEuclideanLin_toBlocks₁₂_le`), so `B = A Y` for some `Y` and
`A G B = A G A Y = A Y = B`. In both directions, then, `A` is Hermitian and `A G B = B`, and with
`P = [[1, 0], [−Bᴴ Gᴴ, 1]]` block multiplication gives `P M Pᴴ = [[A, 0], [0, D − Bᴴ Gᴴ B]]`
(using `Bᴴ − Bᴴ Gᴴ A = (B − A G B)ᴴ = 0`), and `Bᴴ G B = (A G B)ᴴ G B = Bᴴ Gᴴ B`. Forward:
`P M Pᴴ` is positive semidefinite (`Matrix.PosSemidef.mul_mul_conjTranspose_same`), and so is
its block `D − Bᴴ G B`. Backward: the block-diagonal matrix with positive semidefinite blocks
`A` and `D − Bᴴ G B` is positive semidefinite (its form at `(u, v)` is the sum of the two forms),
and `M = P⁻¹ [[A, 0], [0, D − Bᴴ G B]] (P⁻¹)ᴴ` with `P⁻¹ = [[1, 0], [Bᴴ Gᴴ, 1]]`.

*Needs:* Mathlib `Matrix.fromBlocks_multiply`, `Matrix.PosSemidef.mul_mul_conjTranspose_same`,
`Matrix.PosSemidef.submatrix`; Tau Ceti `Matrix.PosSemidef.toBlocks₁₁`,
`Matrix.PosSemidef.range_toEuclideanLin_toBlocks₁₂_le`.

**Checks.**
- `A = [[1, 1], [1, 1]]`, `G = [[0, 1], [0, 0]]`, `B = (1, 1)ᵀ`, `D = (2)`: `A G B = B`,
  `D − Bᴴ G B = (1)`, and `M = [[1, 1, 1], [1, 1, 1], [1, 1, 2]] = v vᵀ + diag(0, 0, 1)` with
  `v = (1, 1, 1)` is positive semidefinite.
- Negative control (the range condition is needed): `A = (0)`, `G = (0)`, `B = (1)`, `D = (1)`:
  `A` and `D − Bᴴ G B = (1)` are positive semidefinite but `M = [[0, 1], [1, 1]]` is not, and
  `A G B = 0 ≠ B`.
- With `m` empty the criterion says that `D` is positive semidefinite exactly when `D` is.

### 3.2 The shorted matrix

**Theorem** (`isGreatest_shorted`). If `M = [[A, B], [Bᴴ, D]]` is positive semidefinite, then
`D − Bᴴ G B` is the greatest element, in the Loewner order, of the set of `X : n × n` with
`M − [[0, 0], [0, X]]` positive semidefinite.

Source: [FGK, Corollary 6.3] (for nonnegative operators, over the nonnegative `X` with
`[[0, 0], [0, X]] ≤ M`; the shorted operator goes back to Krein and to Anderson and Trapp, as
[FGK, §1 and §4] recounts). The set here has no sign condition on `X`; its greatest element is
the same.

*Route* (proved here). Membership: `M − [[0, 0], [0, D − Bᴴ G B]] = [[A, B], [Bᴴ, Bᴴ G B]]`. By
3.1 applied to `M`, `A` is positive semidefinite and `A G B = B`; the Schur complement of the new
matrix is `Bᴴ G B − Bᴴ G B = 0`, so 3.1 (backward) makes it positive semidefinite. Upper bound: if
`M − [[0, 0], [0, X]] = [[A, B], [Bᴴ, D − X]]` is positive semidefinite, 3.1 (forward) makes
`D − X − Bᴴ G B` positive semidefinite, which is `X ≤ D − Bᴴ G B` (`Matrix.le_iff`).

*Needs:* 3.1; Mathlib `Matrix.le_iff`.

**Checks.**
- In the example of 3.1, `D − Bᴴ G B = (1)`: `M − diag(0, 0, 1) = v vᵀ` is positive
  semidefinite, and `M − diag(0, 0, x)` has the `2 × 2` minor on rows `{1, 2}` equal to
  `1 · (2 − x) − 1 = 1 − x`, negative for `x > 1`.
- With `m` empty the set is `{X | D − X ⪰ 0}` and its greatest element is `D`.

### 3.3 Eigenvalues of a generalized Schur complement

**Theorem** (`eigenvalues₀_schur_bounds`). If `M = [[A, B], [Bᴴ, D]]` is positive semidefinite,
`S = D − Bᴴ G B` and `λ₀ ≥ λ₁ ≥ …` denote eigenvalues in decreasing order, then for every
`i < |n|`

`λ_(i + rank A)(M) ≤ λ_i(S) ≤ λ_i(M)`,

the left inequality whenever `i + rank A < |m| + |n|`.

Source: interlacing of the eigenvalues of a Schur complement with those of the matrix goes back
to [Sm]. The form here, with `rank A` in place of the size of `A` and a generalized inverse, is
proved here.

*Route* (proved here). Let `Z = [[0, 0], [0, S]]`. By 3.2, `Z ≤ M` in the Loewner order, and by
3.1, `S` is positive semidefinite. Upper bound: Loewner monotonicity of sorted eigenvalues (Tau
Ceti `LinearMap.IsSymmetric.eigenvalue_mono`, transported to `eigenvalues₀` through
`Matrix.toEuclideanLin`, whose quadratic form is `x ↦ re ⟪x, X x⟫`) gives `λ_i(Z) ≤ λ_i(M)`.
Lower bound: `M − Z = [[A, B], [Bᴴ, Bᴴ G B]]`. Write `B = A Y` (3.1); then `Bᴴ G A = Yᴴ A G A =
Yᴴ A = Bᴴ`, so 1.1 applies with `C = Bᴴ` and gives `rank (M − Z) = rank A + rank 0 = rank A`. Tau
Ceti's rank interlacing `Matrix.IsHermitian.eigenvalues₀_le_of_rank_sub_le` then gives
`λ_(i + rank A)(M) ≤ λ_i(Z)`. Finally `λ_i(Z) = λ_i(S)` for `i < |n|`: the characteristic
polynomial of `Z` is `X^|m|` times that of `S` (Mathlib `Matrix.charpoly_fromBlocks_zero₁₂`), the
eigenvalues are its roots (Mathlib `Matrix.IsHermitian.roots_charpoly_eq_eigenvalues₀`), and since
the eigenvalues of `S` are nonnegative, the decreasing list for `Z` is that of `S` followed by
`|m|` zeros.

*Needs:* 1.1, 3.1, 3.2; Tau Ceti `LinearMap.IsSymmetric.eigenvalue_mono`,
`Matrix.IsHermitian.eigenvalues₀_le_of_rank_sub_le`; Mathlib `Matrix.charpoly_fromBlocks_zero₁₂`,
`Matrix.IsHermitian.roots_charpoly_eq_eigenvalues₀`, `Matrix.isSymmetric_toEuclideanLin_iff`.

**Checks.**
- In the example of 3.1, `M` has characteristic polynomial `t (t² − 4t + 2)`, eigenvalues
  `2 + √2 > 2 − √2 > 0`, `S = (1)` and `rank A = 1`: `λ₁(M) = 2 − √2 ≤ 1 ≤ 2 + √2 = λ₀(M)`.
- With `rank A` replaced by `0` the lower bound fails for `M = [[1, 1], [1, 1]]`, `A = (1)`,
  `G = (1)`, `S = (0)`: `λ₀(M) = 2 > 0`.

### Examples

- For `M = [[A, A Y], [Yᴴ A, Yᴴ A Y + S]]` with `A, S ⪰ 0`, any generalized inverse `G` of `A`
  gives `D − Bᴴ G B = S`: by 3.1 and 3.2 the shorted matrix of `M` is `S`, whatever `G`.
- With `A` positive definite, `G = A⁻¹` and 3.3 is the interlacing
  `λ_(i + |m|)(M) ≤ λ_i(M/A) ≤ λ_i(M)`.

### Dependencies

3.1 uses Mathlib's positive semidefinite matrices and Tau Ceti's positive semidefinite block
lemmas; 3.2 uses 3.1; 3.3 uses 1.1, 3.1, 3.2 and Tau Ceti's eigenvalue perturbation bounds.

## Scope and ownership

Already in the libraries, and therefore not targets:

- Schur's determinant formulas `det M = det A · det (D − C A⁻¹ B)` and the block inverse formulas
  for an invertible pivot block, the matrix determinant lemma and Sherman–Morrison–Woodbury
  (Mathlib `LinearAlgebra/Matrix/SchurComplement.lean`); with an invertible block, the rank
  formula of 1.1 and the inertia formula of 1.2 are short consequences of them and of the
  libraries' rank and signature lemmas, which is why the targets are the generalized forms.
- The Schur criteria for positive semidefiniteness with a positive definite pivot
  (`Matrix.PosDef.fromBlocks₁₁`, `Matrix.PosDef.fromBlocks₂₂`), Sylvester's law of inertia and the
  indices `sigPos`, `sigNeg` (Mathlib).
- Tau Ceti's signature of a matrix and of a Hermitian matrix, their congruence invariance and
  their additivity along a block diagonal (`Matrix.signature_fromBlocks_zero`). That additivity is
  the case `B = 0` of 1.2; 1.2 needs the elimination congruence of its route and gives the two
  indices separately.
- Tau Ceti's generalized Schur complements of positive semidefinite matrices
  (`Matrix.PosSemidef.schur_complement₁₁`, `…₂₂`, with a Hermitian `P` such that `P A P = P`, and
  their forms with the covariance pseudo-inverse), its range and kernel inclusions for positive
  semidefinite blocks, and its Moore–Penrose inverse of linear maps. With `P = Gᴴ A G`, which is
  Hermitian and satisfies `P A P = P` when `A` is Hermitian and `A G A = A`, and with
  `Bᴴ P B = Bᴴ G B` once `A G B = B`, `Matrix.PosSemidef.schur_complement₁₁` gives the positivity
  of `D − Bᴴ G B` in the forward direction of 3.1; 3.1 adds the range condition `A G B = B` and
  the converse.
- Jacobi's complementary-minor theorem (Tau Ceti `Matrix.det_mul_det_submatrix_adjugate`,
  `Matrix.det_submatrix_inr_eq_sign_mul_det_mul_det_submatrix_inl`).
- Mathlib's `Matrix.det_one_add_mul_comm`, `det (1 + A B) = det (1 + B A)` (Weinstein–Aronszajn),
  which is also called Sylvester's determinant identity; 2.2 is a different identity, about
  bordered minors.

The Desnanot–Jacobi identity as stated in TotalNonnegativityAndBidiagonalFactorization (rows
`i < i′`, columns `j < j′` of a square matrix `A` over a commutative ring,
`det A · Δ^{ii′,jj′} = Δ^{i,j} Δ^{i′,j′} − Δ^{i,j′} Δ^{i′,j}`) is contained in 2.2: apply 2.2
with a trailing block of size `2` to `A` with its rows listed as the rows other than `i, i′` in
increasing order followed by `i, i′`, and its columns likewise with `j, j′`. The leading block is
then the minor `Δ^{ii′,jj′}`, the determinant of the reordered matrix and each of the four
bordered minors (the minors `Δ^{i′,j′}`, `Δ^{i′,j}`, `Δ^{i,j′}`, `Δ^{i,j}`) acquire signs, and
both sides of 2.2 come out multiplied by the same unit `(−1)^(i + i′ + j + j′)`.

Not treated here: the rule computing the signature of a symmetric matrix from the signs of its
leading principal minors (Jacobi), Sylvester's criterion for positive definiteness
(PositiveDefiniteSequencesAndToeplitzForms 1.1), Schur complements in Euclidean Jordan algebras
and of operators on infinite-dimensional spaces, and Gaussian elimination as an algorithm.

**Prior formalization.** Several public Lean developments prove special cases of statements
here, all without `sorry` in the declarations named below as far as read; none of them proves a
target of this roadmap at its generality.

- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Apache-2.0; read at commit
  d0ca6d1). `MathlibExt/LinearAlgebra/Matrix/RankManifold.lean` proves that the rank of a
  block-diagonal matrix with rectangular blocks over a field is the sum of the ranks
  (`Matrix.rank_fromBlocks_zero₁₂_zero₂₁`, the last step of the route of 1.1) and Guttman's rank
  formula with an invertible pivot, `rank [[A, B], [C, D]] = |m| + rank (D − C A⁻¹ B)`
  (`Matrix.rank_fromBlocks_of_isUnit_det`), the case `G = A⁻¹` of 1.1.
  `MathlibExt/LinearAlgebra/Matrix/CarrollIdentity.lean` proves the Desnanot–Jacobi identity over a
  commutative ring for the principal pair of rows and columns `i ≠ j` (`carroll_identity`), a case
  of 2.2 with a trailing block of size `2`. `Domains/Biology/Dynamics/RepressilatorSixVar.lean`
  proves `det [[A, B], [C, D]] = det (A D − B C)` for `3 × 3` blocks over a domain when
  `C D = D C` and `det D ≠ 0` (`det_fromBlocks_of_commute`), the mirror image of the invertible
  case of 2.1. `MathlibExt/LinearAlgebra/Matrix/SchurStrictPositivity.lean` proves positive
  definiteness of the Schur complement of a positive definite real block matrix,
  `SylvesterInertia.lean` Sylvester's law of inertia and `SylvesterCriterion.lean` Sylvester's
  criterion; none of these treats a singular pivot.
- [math-proof/lemma](https://github.com/math-proof/lemma) (read at commit eb705e1).
  `Lemma/Matrix/DesnanotJacobi.lean` proves the Desnanot–Jacobi identity for two rows `p < q` and
  two columns `u < v` of a square matrix over a commutative ring (`desnanot_jacobi_general`, from
  Jacobi's theorem for `2 × 2` minors of the adjugate), the case of 2.2 with a trailing block of
  size `2` up to reordering; the file has `sorry` in unrelated declarations.
  `Lemma/Matrix/CarrollIdentity.lean` and `Lemma/Matrix/SylvesterInertia.lean` are copies of the
  atlas-lean files.
- [cslib-frontier](https://github.com/cslib-community/cslib-frontier) (Apache-2.0; read at commit
  c63925a). `CslibFrontier/Foundations/LinearAlgebra/Matrix/Bareiss.lean` proves, over a field
  with an invertible `k × k` leading block on `Fin k`, the Schur expansion of a matrix bordered by
  one row and column (`Matrix.det_border`) and the case of a `2 × 2` trailing block of
  Sylvester's identity (`Matrix.det_mul_det_fromBlocks_fin2`).
- [lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0; read at commit 9f6270b).
  `LeanPool/BollobasNikiforov/M/Elim.lean` proves, for real matrices, that an entry of a Schur
  complement is a bordered minor divided by the determinant of the pivot block
  (`schurComplementEntry_eq_minor_div_det`), which is Step 1 of the route of 2.2 entrywise.

2.2 is Sylvester's identity for every trailing size over every commutative ring without
invertibility. An implementer may reuse the block-diagonal rank argument of `RankManifold.lean`
and the elimination arguments of `Bareiss.lean`; nothing is taken from these files.

## Exact supplier contracts

### From Mathlib

- `Matrix.fromBlocks_multiply` (`Data/Matrix/Block.lean`): the product of two block matrices.
- `Matrix.det_fromBlocks_zero₁₂`, `Matrix.det_fromBlocks_zero₂₁`
  (`LinearAlgebra/Matrix/Determinant/Basic.lean`): the determinant of a block triangular matrix is
  the product of the diagonal determinants.
- `Matrix.det_fromBlocks₁₁`, `Matrix.invOf_fromBlocks₁₁_eq`
  (`LinearAlgebra/Matrix/SchurComplement.lean`): `det M = det A · det (D − C ⅟A B)` for
  `[Invertible A]`, and the block inverse for `[Invertible A]`, `[Invertible (D − C ⅟A B)]`.
- `Matrix.rank_mul_eq_left_of_isUnit_det`, `Matrix.rank_mul_eq_right_of_isUnit_det`
  (`LinearAlgebra/Matrix/Rank.lean`): multiplying by a matrix with unit determinant keeps the
  rank.
- `LinearMap.finrank_range_add_finrank_ker` (`LinearAlgebra/FiniteDimensional/Lemmas.lean`):
  rank–nullity.
- `QuadraticMap.Equivalent.sigPos_eq`, `QuadraticMap.Equivalent.sigNeg_eq`
  (`LinearAlgebra/QuadraticForm/Signature.lean`): isometric forms have the same indices.
- `Matrix.charpoly_monic` (`LinearAlgebra/Matrix/Charpoly/Coeff.lean`): the characteristic
  polynomial is monic. `RingHom.map_det` (`LinearAlgebra/Matrix/Determinant/Basic.lean`): ring
  homomorphisms commute with `det`.
- `Matrix.mvPolynomialX`, `Matrix.det_mvPolynomialX_ne_zero`
  (`LinearAlgebra/Matrix/MvPolynomial.lean`): the generic matrix over `MvPolynomial (m × m) R`
  has nonzero determinant for nontrivial `R`.
- `Matrix.PosSemidef.mul_mul_conjTranspose_same`, `Matrix.PosSemidef.submatrix`
  (`LinearAlgebra/Matrix/PosDef.lean`): congruence and principal submatrices keep positive
  semidefiniteness.
- `Matrix.le_iff` (`Analysis/Matrix/Order.lean`): `A ≤ B ↔ (B − A).PosSemidef` under
  `MatrixOrder`.
- `Matrix.charpoly_fromBlocks_zero₁₂` (`LinearAlgebra/Matrix/Charpoly/Basic.lean`): the
  characteristic polynomial of a block triangular matrix is the product.
  `Matrix.IsHermitian.roots_charpoly_eq_eigenvalues₀` (`Analysis/Matrix/Spectrum.lean`): the roots
  of the characteristic polynomial are the sorted eigenvalues.
  `Matrix.isSymmetric_toEuclideanLin_iff` (`Analysis/Matrix/Hermitian.lean`): a matrix is
  Hermitian exactly when its Euclidean operator is symmetric.

### From Tau Ceti

- `Matrix.isometryEquivCongr` (`TauCeti/LinearAlgebra/Matrix/ToQuadraticForm.lean`): for
  `IsUnit P.det`, the forms of `P * A * Pᵀ` and `A` are isometric.
- `Matrix.isometryEquivFromBlocks` (same file): the form of `fromBlocks A 0 0 B` is isometric to
  the product of the forms of `A` and `B`.
- `QuadraticForm.sigPos_prod`, `QuadraticForm.sigNeg_prod`
  (`TauCeti/LinearAlgebra/QuadraticForm/Signature.lean`): over a linearly ordered field, the
  indices of a product of finite-dimensional forms are the sums.
- `Matrix.PosSemidef.toBlocks₁₁` (`TauCeti/LinearAlgebra/Matrix/PosSemidef.lean`): the leading
  block of a positive semidefinite matrix is positive semidefinite.
- `Matrix.PosSemidef.range_toEuclideanLin_toBlocks₁₂_le`
  (`TauCeti/Analysis/Matrix/PosSemidef/Block.lean`): in a positive semidefinite block matrix over
  `RCLike`, the range of the upper right block lies in the range of the upper left block.
- `Matrix.IsHermitian.eigenvalues₀_le_of_rank_sub_le`
  (`TauCeti/Analysis/Matrix/Eigenvalues/Basic.lean`): for Hermitian `A`, `B` with
  `rank (A − B) ≤ r` and `i + r ≤ k`, `λ_k(A) ≤ λ_i(B)`.
- `LinearMap.IsSymmetric.eigenvalue_mono`
  (`TauCeti/Analysis/InnerProductSpace/CourantFischer/Basic.lean`): if the form of `T` is dominated by
  that of `S`, every sorted eigenvalue of `T` is at most that of `S`.

## References

- [BS] R. A. Brualdi, H. Schneider, Determinantal identities: Gauss, Schur, Cauchy, Sylvester,
  Kronecker, Jacobi, Binet, Laplace, Muir, and Cayley, Linear Algebra Appl. 52/53 (1983),
  769–791.
- [FGK] J. Friedrich, M. Günther, L. Klotz, A generalized Schur complement for non-negative
  operators on linear spaces, arXiv:1708.01545v1 (2017).
- [Ga] J. Gallier, The Schur complement and symmetric positive semidefinite (and definite)
  matrices, notes, University of Pennsylvania (2019),
  https://www.cis.upenn.edu/~jean/schur-comp.pdf.
- [Ku] S. H. Kulkarni, The null space theorem, Linear Algebra Appl. 472 (2015), 97–105.
- [SN] G. Strang, T. Nguyen, The interplay of ranks of submatrices, SIAM Rev. 46 (2004),
  637–646.
- [Sm] R. L. Smith, Some interlacing properties of the Schur complement of a Hermitian matrix,
  Linear Algebra Appl. 177 (1992), 137–144.
- [St] G. P. H. Styan, Schur complements and linear statistical models, in Proceedings of the
  First International Tampere Seminar on Linear Statistical Models and their Applications
  (1983), Department of Mathematical Sciences, University of Tampere (1985), 37–75.
