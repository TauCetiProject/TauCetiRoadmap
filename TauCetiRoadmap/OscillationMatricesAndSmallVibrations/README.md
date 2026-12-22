# Roadmap: oscillation matrices and small vibrations

**Summary.** A real square matrix is totally nonnegative when all its minors are nonnegative,
totally positive when all are positive, and oscillatory (Gantmacher and Krein) when it is totally
nonnegative and some positive power of it is totally positive. Oscillatory matrices are the matrix
form of the vibrating string: Green's matrices of strings with beads are oscillatory, and so are
their inverses after the sign change `D K D`, which are Jacobi matrices, and the spectral theory of
an oscillatory matrix is a discrete Sturm theory. This roadmap states that theory.

Headline theorems, for real `n × n` matrices:

- **The oscillation criterion.** A totally nonnegative matrix is oscillatory exactly when it is
  nonsingular and its entries just above and just below the diagonal are positive; then its
  power of exponent `n − 1` is totally positive.
- **Spectrum and sign changes.** An oscillatory matrix has `n` distinct positive eigenvalues
  `λ_0 > λ_1 > ⋯ > λ_{n−1}`. If `u_k` is an eigenvector for `λ_k`, every nonzero combination of
  `u_p, …, u_q` has at least `p` and at most `q` sign changes, counting zero entries in the least
  and in the most favourable way; so `u_k` has exactly `k` sign changes.
- **Interlacing.** For a totally positive matrix and any `k`, the `j`-th eigenvalue of the
  submatrix with row and column `k` deleted lies strictly between `λ_{j+1}` and `λ_{j−1}` (and
  below `λ_0` when `j = 0`).
- **The discrete Sturm theorem and the beaded string.** For a real tridiagonal matrix whose
  entries next to the diagonal are positive, the same sign-change bounds hold for its
  eigenvectors. For `n` beads of positive masses on a string under positive tension with fixed
  ends, the squared frequencies are `n` distinct positive numbers, and the mode of the
  `(k + 1)`-th lowest frequency has exactly `k` sign changes.

Layer 1 treats the oscillation criterion, the exponent bound and the sign-reversed inverse; Layer
2 the spectrum, the sign changes of eigenvectors and interlacing; Layer 3 Jacobi (tridiagonal)
matrices; Layer 4 single-pair matrices, which are the Green's matrices of strings, and the beaded
string. The roadmap rests on Mathlib's totally nonnegative matrices and sign variations of lists;
on TotalNonnegativityAndBidiagonalFactorization, whose factorization of invertible totally
nonnegative matrices into bidiagonal factors, positivity of leading principal minors and
variation-diminishing property it uses; and on Tau Ceti's Perron theorem for positive matrices,
exterior powers, determinant of a product and Jacobi's complementary-minor theorem. It is the
matrix counterpart of the continuous Sturm oscillation theory of SpecialFunctionsMathieu and
SpecialFunctionsBessel, and it complements the Jacobi matrices of orthogonal polynomials in
SpecialFunctionsOrthogonalPolynomialsGeneral.

## Conventions

- Matrices are `Matrix (Fin n) (Fin n) ℝ`; `Fin n` carries its usual order, so a minor is
  `det (A.submatrix rows cols)` for strictly increasing `rows cols : Fin k → Fin n`. Mathlib's
  `Matrix.IsTotallyNonneg` is total nonnegativity; `IsTotallyPos` is the strict version,
  including the empty minor, whose determinant is `1`. It is the definition of
  TotalNonnegativityAndBidiagonalFactorization 1.1, copied verbatim into `Suggested.lean`.
- `IsOscillatory A` (1.1): `A` is totally nonnegative and `A ^ m` is totally positive for some
  `m > 0`. The condition `m > 0` matters: the `1 × 1` zero matrix is totally nonnegative and its
  power `A ^ 0 = 1` is totally positive, but it is not oscillatory.
- Gantmacher's "totally non-negative / totally positive" agree with ours. Pinkus (1996, 1998)
  writes TP for our totally nonnegative and STP for our totally positive.
- Indices start at `0`. Eigenvalues are listed in decreasing order `e 0 > e 1 > ⋯`, so the
  sources' statements "`u_k` has `k − 1` sign changes" and "`q − 1 ≤ S⁻ ≤ S⁺ ≤ p − 1`" become
  "`u k` has `k` sign changes" and "`p ≤ S⁻ ≤ S⁺ ≤ q`" here; the letters are exchanged as well
  as shifted (Pinkus sums from `q` to `p`, 2.2 here from `p` to `q`).
- For `x : Fin n → ℝ`, `S⁻(x)` is `(List.ofFn x).signVariations` (Mathlib's
  `List.signVariations`): the sign changes after the zero entries are deleted; the zero vector has
  `0`. `S⁺(x)` is `maxSignVariations x`, the largest number of sign changes obtained by replacing
  every zero entry by `1` or by `−1` (`fillSigns`); both definitions are those of
  TotalNonnegativityAndBidiagonalFactorization 3.1, copied verbatim. Always `S⁻(x) ≤ S⁺(x)`, and
  for `n ≥ 2`, `S⁻(x) = S⁺(x)` exactly when the first and last entries are nonzero and every zero
  entry strictly inside has neighbours of opposite signs (Gantmacher, p. 105).
- A matrix `J` is tridiagonal when `J i j = 0` whenever `i + 1 < j` or `j + 1 < i`. "Adjacent
  entries positive" means `0 < J i j` and `0 < J j i` whenever `i + 1 = j`.
- `D = diagonal (fun i => (−1) ^ i)` is the sign matrix `diag(1, −1, 1, …)`.

## Layer 1: the oscillation criterion

### 1.1 The oscillation criterion

Define `IsOscillatory`. Target (`isOscillatory_iff`): for a totally nonnegative `A`,
`IsOscillatory A` holds exactly when `det A ≠ 0` and `0 < A i (i+1)`, `0 < A (i+1) i` for every
`i` (Gantmacher, Ch. XIII, §9, p. 105, stated with a reference to Gantmacher–Krein;
Fomin–Zelevinsky, Theorem 30, (a) ⇔ (b); Pinkus 1996, Proposition 5.1).

Route. Two facts are used throughout; both are proved inline.

- *Products.* If `X` and `Y` are totally nonnegative, so is `X Y`, and if moreover `X` is totally
  positive and `Y` is nonsingular, `X Y` and `Y X` are totally positive. By Tau Ceti
  `Matrix.det_mul_eq_sum_prod_mul_det_submatrix` applied to the rectangular product
  `X[I, ·] · Y[·, J]`, after grouping the injective `f` by their sorted image `K` (the
  non-injective ones give a determinant with two equal rows), this is the Cauchy–Binet formula
  `det (X Y)[I, J] = Σ_K det X[I, K] · det Y[K, J]` over increasing `K`. All terms are `≥ 0`; if
  `X` is totally positive, the terms are `det X[I, K] > 0` times `det Y[K, J] ≥ 0`, and some
  `det Y[K, J]` is nonzero because the columns `J` of the nonsingular `Y` are independent.
- *The factorization.* For `n ≥ 1`, TotalNonnegativityAndBidiagonalFactorization 2.4 writes a
  totally nonnegative `A` with `det A ≠ 0` as `A = L · diagonal d · U` (its `imaxProduct s d u`),
  with `d > 0`, `L` a product of factors `1 + t E_{i+1,i}` and `U` a product of factors
  `1 + t E_{i,i+1}`, all with `t ≥ 0`. Every minor of `1 + t E_{i+1,i}` is `0`, `1` or `t`, so by
  *Products* `L` and `U` are totally nonnegative; `L` is lower and `U` upper triangular, with unit
  diagonal and nonnegative entries.

*Necessity.* If `A ^ m` is totally positive with `m > 0`, then `(det A) ^ m = det (A ^ m) > 0`,
so `det A ≠ 0`. Every diagonal entry is positive: in `A = L · diagonal d · U` the entry `A i i` is
a sum of nonnegative terms, one of which is `L i i · d i · U i i = d i > 0`. Suppose
`A i (i+1) = 0`. For `l > i + 1` the minor on rows `i, i + 1` and columns `i + 1, l` is
`−A i l · A (i+1) (i+1) ≥ 0`, so `A i l = 0`; for `k < i` the minor on rows `k, i` and columns
`i, l` is `−A k l · A i i ≥ 0` whenever `A i l = 0`, so `A k l = 0`. Hence `A k l = 0` for all
`k ≤ i < l`: `A` is block lower triangular for the split `{0, …, i}`, `{i + 1, …, n − 1}`, so is
every power of `A`, and the entry `(A ^ m) i (i+1)` is `0`, a `1 × 1` minor that is not positive.
The case `A (i+1) i = 0` is the transpose (Mathlib `Matrix.IsTotallyNonneg.transpose`;
transposition commutes with powers and preserves total positivity).

*Sufficiency* (Gantmacher–Krein; this argument is written here for the factorization above). For
`n ≤ 1` take `m = 1`: `A` is the empty matrix or `[a]` with `a = det A > 0`. For `n ≥ 2`, take
`m = n − 1`. Let `A = L · diagonal d · U` as above.

1. `L (i+1) i > 0` and `U i (i+1) > 0` for every `i`. The entry `A (i+1) i > 0` is the sum of
   the terms `L (i+1) k · d k · U k i` with `k ≤ i`, so `L (i+1) k > 0` for some `k ≤ i`. If
   `k < i`, the minor of `L` on rows `i, i + 1` and columns `k, i` gives
   `L i k · L (i+1) i ≥ L (i+1) k · L i i = L (i+1) k > 0`. The upper case is the transpose.
2. *One step.* Let `γ, δ, η` be increasing `p`-tuples with `δ_k ∈ {γ_k − 1, γ_k}`,
   `γ_k < δ_(k+1)`, `η_k ∈ {δ_k, δ_k + 1}` and `η_k < δ_(k+1)`. Then `L[γ, δ]` is lower triangular
   with diagonal entries `1` or `L (j+1) j`, and `U[δ, η]` is upper triangular with diagonal
   entries `1` or `U j (j+1)`, so both determinants are positive by step 1, and by the
   Cauchy–Binet expansion of *Products*
   `det A[γ, η] ≥ det L[γ, δ] · ∏_(k) d (δ_k) · det U[δ, η] > 0`.
3. *The chain.* Given increasing `α, β : Fin p → Fin n`, run `n − 1` rounds from `γ = α`: in a
   round, first every index `k` with `γ_k > β_k` moves down by one, unless `k ≥ 1` and
   `γ_k = γ_(k−1) + 1`; then every index `k` with `γ_k < β_k` moves up by one, unless `k < p − 1`
   and `γ_(k+1) = γ_k + 1`. Each round is a step as in 2. An index is held up only by a
   neighbour that still moves in the same direction, so an index moving down reaches its target
   after at most `(n − p) + k` rounds and an index moving up after at most `(n − p) + (p − 1 − k)`
   rounds, both at most `n − 1`; after `n − 1` rounds `γ = β`.
4. By the Cauchy–Binet expansion of `A ^ (n − 1)` along the chain `α = γ_0, γ_1, …, γ_(n−1) = β`
   of 3, `det (A ^ (n − 1))[α, β] ≥ ∏_(r) det A[γ_r, γ_(r+1)] > 0`, all other terms being `≥ 0`.

*Needs:* TotalNonnegativityAndBidiagonalFactorization 2.4; Tau Ceti
`Matrix.det_mul_eq_sum_prod_mul_det_submatrix`; Mathlib `Matrix.IsTotallyNonneg.submatrix`,
`Matrix.IsTotallyNonneg.transpose`, `Matrix.det_pow`, `Matrix.transvection`.

**Checks.**
- `n = 1`: `[a]` with `a ≥ 0` is oscillatory exactly when `a > 0`; `[0]` shows why `m > 0` is
  part of the definition.
- `diag(1, 2)` is totally nonnegative and nonsingular, with zero adjacent entries: its powers are
  diagonal, never totally positive.
- `((1, 1), (1, 1))` is totally nonnegative with positive adjacent entries and determinant `0`:
  its powers `2^(m−1) · ((1, 1), (1, 1))` are singular.
- The separation conditions of step 2 are needed: `A = ((1, 1, 1), (1, 2, 2), (0, 1, 2))`, the
  product `(1 + E_{10})(1 + E_{21})(1 + E_{01})(1 + E_{12})`, is oscillatory, and its minor on rows
  `0, 1` and columns `1, 2`, where both indices move up at once, is `0`.

### 1.2 The exponent bound

Target (`isTotallyPos_pow_of_isOscillatory`): if `A` is oscillatory, `A ^ (n − 1)` is totally
positive (Fomin–Zelevinsky, Theorem 30, (a) ⇒ (c); Pinkus 1996, Proposition 5.1). For `n ≤ 1`
the power is `1`, which is totally positive.

Route. By the necessity part of 1.1, `A` is nonsingular with positive adjacent entries; for
`n ≥ 2` the sufficiency argument of 1.1 (steps 1–4) shows that `A ^ (n − 1)` is totally positive.

*Needs:* 1.1 and its route.

**Checks.**
- The matrix `M = (min(i, j) + 1)` of size `n` (the Green's matrix of 4.1 with `ψ_i = i + 1`,
  `χ = 1`) is oscillatory and `M ^ (n − 2)` is not totally positive for `n = 3, 4, 5`, so `n − 1`
  cannot be lowered in general.
- `n = 2`: an oscillatory `A` is itself totally positive, since its only `2 × 2` minor is
  `det A > 0` and its entries are positive (diagonal by 1.1's route, off-diagonal by 1.1).

### 1.3 The sign-reversed inverse

Target (`isOscillatory_diagonal_mul_inv_mul_diagonal`): if `A` is oscillatory, so is `D A⁻¹ D`.
(Proved here. PaperLib proves that `D A⁻¹ D` is totally nonnegative for a nonsingular totally
nonnegative `A` and totally positive for a totally positive `A`; Prior formalization.)

Route. Write `B = D A⁻¹ D`. By Jacobi's complementary-minor theorem (Tau Ceti
`Matrix.det_mul_det_submatrix_adjugate`) with `adj A = det A • A⁻¹`, for index sets `I`, `J` of
equal size `k` and `det A ≠ 0`,
`det A⁻¹[Jᶜ, Iᶜ] = (−1)^(∑ I + ∑ J) det A[I, J] / det A`. Conjugation by `D` multiplies the
minor of rows `Jᶜ` and columns `Iᶜ` by `(−1)^(∑ Jᶜ + ∑ Iᶜ) = (−1)^(∑ I + ∑ J)` (the two full
sums are equal), so every minor of `B` equals a complementary minor of `A` divided by
`det A > 0` (a minor of the totally nonnegative `A`, nonzero by 1.1), hence `B` is totally
nonnegative; the empty and full minors correspond to `det A / det A = 1` and `1 / det A`. Since
`B ^ m = D (A ^ m)⁻¹ D` (`D² = 1`), the same identity applied to `A ^ m` turns total positivity
of `A ^ m` into that of `B ^ m`.

*Needs:* 1.1; Tau Ceti `Matrix.det_mul_det_submatrix_adjugate`; Mathlib `Matrix.adjugate`,
`Matrix.inv_def`, `Matrix.det_pow`.

**Checks.**
- For `M = (min(i, j) + 1)` of size `3`, `D M⁻¹ D` is the tridiagonal matrix with diagonal
  `(2, 2, 1)` and adjacent entries `1`, oscillatory by 3.1 (leading minors `2, 3, 1`).
- Without `D` the inverse is not totally nonnegative: `M⁻¹` has the entry `−1` at `(0, 1)`.

### Examples

- Green's matrices of strings (Layer 4) are oscillatory; their stiffness matrices `K` are not
  (the entries next to the diagonal are negative), and `D K D` is, by 1.3.
- The powers `M ^ 1, M ^ 2, M ^ 3` of 1.2's Check for sizes `3, 4, 5`.

### Dependencies

TotalNonnegativityAndBidiagonalFactorization 2.4 (bidiagonal factorization); Mathlib totally
nonnegative matrices and determinants; Tau Ceti determinant of a product and Jacobi
complementary minors.

## Layer 2: spectra and sign changes of eigenvectors

### 2.1 The spectrum

Target (`exists_charpoly_eq_prod_of_isOscillatory`): an oscillatory `A` has
`charpoly A = ∏_k (X − e k)` with `e` strictly decreasing and positive (Gantmacher, Ch. XIII,
§9, Theorem 13, part 1, p. 105, proof pp. 105–106; Pinkus 1996, Theorem 5.2). This is proved in
PaperLib (Prior formalization).

Route (Gantmacher; Pinkus 1996). For `n = 0` both sides are `1`, and for `n = 1` the matrix is
`[a]` with `a > 0` (1.1). Let `n ≥ 2`. By 1.2, `P = A ^ m` is totally positive for `m = n − 1`,
and so is `A ^ n = P A` (the *Products* fact of 1.1's route, `A` being nonsingular).

- *Compound matrices.* For `1 ≤ p ≤ n` the `p`-th compound `P_[p]` is the matrix of the exterior
  power map `exteriorPower.map p` of `P` in the basis of `p`-subsets; by Tau Ceti
  `Module.Basis.toMatrix_exteriorPower_map` its entries are the `p × p` minors of `P`, so they are
  all positive. Compounds are multiplicative (Mathlib `exteriorPower.map_comp`).
- *Kronecker's theorem* (Pinkus 1996, Theorem 5.4, first proof). Over `ℂ`, `P = S T S⁻¹` with
  `T` upper triangular (induction on `n` from Mathlib `Module.End.exists_eigenvalue`). By
  multiplicativity `P_[p]` is similar to `T_[p]`, which is triangular for the lexicographic order
  of `p`-subsets with diagonal entries the products of `p` diagonal entries of `T`. So the
  eigenvalues of `P_[p]`, with algebraic multiplicity, are the products `λ_{i_1} ⋯ λ_{i_p}` over
  `i_1 < ⋯ < i_p` of the eigenvalues `λ_1, …, λ_n` of `P`.
- *Perron's theorem, strict form* (Pinkus 1996, Theorem 5.3, with proof). A matrix `B` with
  positive entries has an eigenvalue `r > 0` with a positive eigenvector (Tau Ceti
  `Matrix.exists_mulVec_eq_smul_of_pos`); `r` is a simple root of the characteristic polynomial
  (Tau Ceti `Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one`, `B` being irreducible by
  Mathlib `Matrix.IsPrimitive.isIrreducible`); every complex eigenvalue `μ` has `|μ| ≤ r` (Tau
  Ceti `Matrix.norm_le_of_mulVec_le_smul`); and `|μ| = r` forces `μ = r`: for an eigenvector `z`,
  `r |z| ≤ B |z|` entrywise, so `B |z| = r |z|` by Tau Ceti
  `Matrix.IsIrreducible.mulVec_eq_smul_of_smul_le_mulVec`, and equality in
  `|Σ_j B i j z j| ≤ Σ_j B i j |z j|` with all `B i j > 0` makes `z = c |z|` for a complex `c`
  of modulus one, whence `μ = r`.

Order the eigenvalues of `P` so that `|λ_1| ≥ ⋯ ≥ |λ_n|`. Applied to `P_[p]`, whose eigenvalue of
largest modulus is `λ_1 ⋯ λ_p` up to ties, the strict Perron theorem gives
`λ_1 ⋯ λ_p > |λ_1 ⋯ λ_{p−1} λ_{p+1}|` for every `p` (the two products are distinct entries of
the list of eigenvalues with multiplicity), hence `λ_1 > λ_2 > ⋯ > λ_n > 0`. The same holds for
`A ^ n`. If `μ_1, …, μ_n` are the eigenvalues of `A`, those of `A ^ m` and `A ^ n` are the
`μ_i ^ m` and `μ_i ^ n` (from the triangular form above: `T ^ m` is triangular with diagonal
entries `λ_i ^ m`), all real, positive and distinct, so each `μ_i = μ_i ^ n / μ_i ^ m` is
real and positive, and the `μ_i` are distinct (Pinkus 1996, proof of Theorem 5.2, first
paragraph).

*Needs:* 1.1 and its route, 1.2; ClassicalErgodicTheory 8.6, item 1 (or the argument in the
route); Tau Ceti `Module.Basis.toMatrix_exteriorPower_map`,
`Matrix.exists_mulVec_eq_smul_of_pos`, `Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one`,
`Matrix.norm_le_of_mulVec_le_smul`, `Matrix.IsIrreducible.mulVec_eq_smul_of_smul_le_mulVec`;
Mathlib `exteriorPower.map_comp`, `Module.End.exists_eigenvalue`,
`Matrix.IsPrimitive.isIrreducible`, `Matrix.charpoly`.

**Checks.**
- `((2, 1, 0), (1, 2, 1), (0, 1, 2))` (oscillatory by 3.1, leading minors `2, 3, 4`) has
  characteristic polynomial `(X − 2)(X² − 4X + 2)` and eigenvalues `2 + √2 > 2 > 2 − √2 > 0`.
- A totally nonnegative matrix need not have simple eigenvalues: `diag(1, 1)`.

### 2.2 Sign changes of eigenvectors

Target (`signChanges_sum_eigenvectors`): let `A` be oscillatory, `e` strictly decreasing with
`A u_k = e_k u_k` and `u_k ≠ 0` for every `k`. For `p, q` and real `c` vanishing outside
`[p, q]` and not identically zero, `x = Σ c_k u_k` satisfies `p ≤ S⁻(x)` and `S⁺(x) ≤ q`.
In particular (`p = q = k`) `S⁻(u_k) = S⁺(u_k) = k`, and the first and last entries of `u_k`
are nonzero (Gantmacher, Theorem 13, parts 2 and 3, pp. 105–110; Pinkus 1996, Theorem 5.2).
The case `p = q = k` and the upper bound for `p = 0` are proved in PaperLib (Prior
formalization).

The hypotheses fix `e` as the decreasing list of the eigenvalues of 2.1: `n` distinct
eigenvalues of an `n × n` matrix are all of them.

Route (Gantmacher, pp. 106–110). Normalize the eigenvector matrix `U = (u_0 | ⋯ | u_{n−1})` so
that every minor of its first `p` columns, `p = 1, …, n`, is positive: these minors form the
Perron vector of the compound `P_[p]` for the eigenvalue `λ_1 ⋯ λ_p` (2.1's route), positive up
to a common sign. The upper bound `S⁺(x) ≤ q`: if `x` had `q + 1` sign changes at entries
`j_0 < ⋯ < j_{q+1}`, the vanishing `(q + 2) × (q + 2)` determinant with first column `x` and the
columns `u_0, …, u_q` restricted to those rows, expanded along the first column, is a sum of
terms of one sign, not all zero (Gantmacher (139)–(141)). The lower bound comes from the same
upper bound for `A ᵀ` (oscillatory, Mathlib `Matrix.IsTotallyNonneg.transpose`) and the inverse
`V = (Uᵀ)⁻¹`: the minors of `V` satisfy the same positivity (Gantmacher (133)–(136), using the
compound of `Uᵀ V = 1`), and Jacobi's complementary-minor identity transfers it to the vectors
`D u_k` with the order of the columns reversed (Gantmacher (137)–(143)); the upper bound for
them gives `S⁺(D x) ≤ n − 1 − p`, and `S⁻(x) + S⁺(D x) = n − 1` by
TotalNonnegativityAndBidiagonalFactorization 3.1 (`S⁺(y) + S⁻(D y) = n − 1`) applied to
`y = D x`.

*Needs:* 2.1 and its route; TotalNonnegativityAndBidiagonalFactorization 3.1; Tau Ceti
`Matrix.exists_eq_smul_of_mulVec_eq_smul` (uniqueness of the Perron vector),
`Matrix.det_mul_det_submatrix_adjugate`; Mathlib `List.signVariations`,
`Matrix.IsTotallyNonneg.transpose`.

**Checks.**
- For the matrix of 2.1's Check: `u_0 = (1, √2, 1)`, `u_1 = (1, 0, −1)`, `u_2 = (1, −√2, 1)`,
  with `S⁻ = S⁺ = 0, 1, 2`; for `u_1`, both values of the zero entry give one change.
- `u_0 + u_2 = (2, 0, 2)`: `S⁻ = 0 = p` and `S⁺ = 2 = q`, both bounds attained.
- `u_1 + u_2 = (2, −√2, 0)`: `S⁻ = 1 = p`, `S⁺ = 2 = q`.
- The definitions differ: `S⁻(1, 0, 1) = 0` and `S⁺(1, 0, 1) = 2`.

### 2.3 Interlacing under deletion of a row and column

Target (`eigenvalues_submatrix_succAbove_mem`): let `A` be totally positive of size `m + 1` with
eigenvalues `λ_0 > ⋯ > λ_m` (2.1), and `μ_0 > ⋯ > μ_{m−1}` those of the principal submatrix
obtained by deleting row and column `k` (totally positive, so 2.1 applies). Then
`λ_{j+1} < μ_j` for all `j`, `μ_0 < λ_0`, and `μ_j < λ_{j−1}` for `j ≥ 1` (Pinkus 1998,
Theorem 1, with the convention `λ_0 = λ_1` of the source in 1-based indexing).

Route (Pinkus 1998, §2). For `μ_j > λ_{j+1}`: take the eigenvector `u` of `A` for `λ_{j+1}`
(`S⁻ = S⁺ = j + 1`, 2.2) and the eigenvector `v` of the submatrix for `μ_j` (`S⁻ = S⁺ = j`, 2.2
for the submatrix); insert a zero at position `k` to get `v′`, so that `A v′ = μ_j v″` where `v″`
differs from `v′` only at `k`. The variation-diminishing property of a totally positive matrix,
`S⁺(A x) ≤ S⁻(x)` for `x ≠ 0` (TotalNonnegativityAndBidiagonalFactorization 3.2; Pinkus 1998,
Theorem B), gives `S⁺(v″) = S⁻(v′) = j`; the cases `u_k = 0` and `v″_k = 0` are settled by 2.2
directly; and otherwise, with both `u_k` and `v″_k` normalized positive, the threshold
`c* = inf {c > 0 : S⁻(c v′ + u) ≤ j}` is positive and finite, and 3.2 of that roadmap applied to
`A (c* v′ + u) = c* μ_j v″ + λ_{j+1} u` gives `S⁺(c̃ v′ + u) ≤ j` for `c̃ = c* μ_j / λ_{j+1}`,
whence `c̃ > c*`, that is `μ_j > λ_{j+1}`. The bound `μ_j < λ_{j−1}` for `j ≥ 1` is the same
argument with the eigenvector of `λ_{j−1}` (Pinkus 1998, end of §2). For `μ_0 < λ_0` (stated in
Pinkus 1998, §1, as a consequence of Perron's theorem): let `w` be a positive eigenvector of `Aᵀ`
and `v ≥ 0` a nonzero eigenvector of the submatrix for `μ_0` (both from Tau Ceti
`Matrix.exists_mulVec_eq_smul_of_pos`; their eigenvalues are `λ_0` and `μ_0`, the largest
eigenvalues, by the strict Perron theorem of 2.1's route). With `v′` as above, `A v′ − μ_0 v′` is
`≥ 0` and its entry `k` is `(A v′)_k > 0`, so `λ_0 (w ⬝ v′) = w ⬝ (A v′) > μ_0 (w ⬝ v′)` with
`w ⬝ v′ > 0`.

*Needs:* 2.1 and its route, 2.2; TotalNonnegativityAndBidiagonalFactorization 3.2; Tau Ceti
`Matrix.exists_mulVec_eq_smul_of_pos`; Mathlib `Fin.succAbove`.

**Checks.**
- For the generalized Vandermonde matrices `(x_i ^ y_j)` of size `4` with integers
  `1 ≤ x_0 < ⋯ < x_3 ≤ 6` and `(y_j) = (0, 1, 2, 3)`, `(0, 1, 3, 4)` or `(0, 2, 3, 5)` (totally
  positive), the three inequalities hold for every deleted index.
- The statement does not claim `μ_j < λ_j` for a deleted middle index: strict interlacing
  `λ_j > μ_j > λ_{j+1}` is not true for every principal submatrix of a totally positive matrix
  (Pinkus 1998, §1, citing Karlin–Pinkus 1974).

### Examples

- The matrix `((2, 1, 0), (1, 2, 1), (0, 1, 2))` with its eigenvectors (2.1, 2.2 Checks).

### Dependencies

Layer 1; TotalNonnegativityAndBidiagonalFactorization 3.1 and 3.2 (sign changes, variation
diminishing); Tau Ceti Perron theorem for positive matrices, exterior powers and Jacobi
complementary minors; Mathlib exterior powers and sign variations of lists.

## Layer 3: Jacobi matrices

### 3.1 Oscillatory Jacobi matrices

Target (`isOscillatory_iff_of_tridiagonal`): a tridiagonal `J` is oscillatory exactly when its
adjacent entries are positive and every leading principal minor
`det (J.submatrix (Fin.castLE hk) (Fin.castLE hk))`, `k ≤ n`, is positive (Gantmacher,
Ch. XIII, §9, Example on pp. 103–104, with proof).

Route (Gantmacher, pp. 103–105). *Necessity:* by 1.1 the adjacent entries are positive and
`det J ≠ 0`, so the leading principal minors of the totally nonnegative `J` are positive by
TotalNonnegativityAndBidiagonalFactorization 1.2. *Sufficiency:*
every minor of a tridiagonal matrix is a product of principal minors and entries (Gantmacher
(114)–(115), p. 100), so `J` is totally nonnegative once its principal minors and entries are
nonnegative. The adjacent entries enter the principal minors only through the products
`J i (i+1) · J (i+1) i`, so the principal minors of `J` equal those of the symmetric
tridiagonal `J̃` with off-diagonal entries `√(J i (i+1) · J (i+1) i)`; positive leading minors
`Δ_1, …, Δ_n` make `J̃` positive definite (Gantmacher cites Sylvester's criterion; here it is
elimination without pivoting: `J̃ = L diag(Δ_k / Δ_{k−1}) Lᵀ` with `L` unit lower bidiagonal,
since every pivot is a ratio of positive leading minors), its principal submatrices are positive
definite with positive determinant, so all principal minors of `J` are positive, `J` is
totally nonnegative and nonsingular, and 1.1 applies.

*Needs:* 1.1; TotalNonnegativityAndBidiagonalFactorization 1.2; Mathlib `Matrix.PosDef`,
`Matrix.PosDef.det_pos`, `Matrix.det_succ_row`.

**Checks.**
- `n = 1`: `[a]` is oscillatory exactly when `a > 0`, the leading minor of order `1`.
- `((1, 1), (1, 1))`: adjacent entries positive, leading minors `1, 0`: not oscillatory.
- `((2, 1, 0), (1, 1, 1), (0, 1, 2))`: leading minors `2, 1, 0`; the matrix is totally
  nonnegative and singular, hence not oscillatory.
- Both sides agree on all tridiagonal matrices of sizes `1`–`3` with diagonal entries in
  `{−1, …, 3}` and entries next to the diagonal in `{−1, 0, 1, 2}`, symmetric or not.

### 3.2 The discrete Sturm oscillation theorem

Target (`signChanges_sum_eigenvectors_of_tridiagonal`): for a real tridiagonal `J` with positive
adjacent entries, `e` strictly decreasing, `J u_k = e_k u_k`, `u_k ≠ 0`, and `c` as in 2.2,
`x = Σ c_k u_k` satisfies `p ≤ S⁻(x)` and `S⁺(x) ≤ q`; in particular the eigenvector of the
`(k + 1)`-th largest eigenvalue has exactly `k` sign changes. (Proved here. The case
`p = q = k` for symmetric `J` is proved in lean_dft; Prior formalization.)

Route. The leading principal minors of `J + t·1` are monic polynomials in `t` of degrees
`1, …, n`, hence all positive for `t` large; `J + t·1` is tridiagonal with the same adjacent
entries, so it is oscillatory by 3.1. It has the eigenvectors `u_k` with eigenvalues `e_k + t`,
still strictly decreasing, and 2.2 applies to it.

*Needs:* 2.2, 3.1.

**Checks.**
- `J = ((0, 1), (1, 0))`: `u_0 = (1, 1)`, `u_1 = (1, −1)`, with `0` and `1` sign changes.
- With a negative adjacent entry the conclusion fails: `((0, −1), (−1, 0))` has the eigenvector
  `(1, −1)` for the larger eigenvalue `1`.

### Examples

- The stiffness matrix of the beaded string, conjugated by `D`: oscillatory by 1.3 applied to
  the Green's matrix of 4.2, since `K = G⁻¹`.

### Dependencies

Layers 1–2; TotalNonnegativityAndBidiagonalFactorization 1.2 (leading principal minors);
Mathlib positive definite matrices.

## Layer 4: single-pair matrices and the beaded string

### 4.1 Single-pair matrices

Define `singlePair ψ χ`, the matrix `ψ_{min(i,j)} χ_{max(i,j)}`. Target
(`isOscillatory_singlePair_iff`): for positive `ψ`, `χ`, `singlePair ψ χ` is oscillatory exactly
when `ψ / χ` is strictly increasing. (Proved here.)

Route. Put `r = ψ / χ`. Then `ψ_{min} χ_{max} = χ_i χ_j r_{min(i,j)}`, so
`singlePair ψ χ = Dχ · R · Dχ` with `Dχ = diag χ` and `R = (r_{min(i,j)})`. If `r` is strictly
increasing, `R = L Lᵀ` where `L = T · diag(√(r_k − r_{k−1}))` (`r_{−1} = 0`) and `T` is the lower
triangular matrix of ones: `(L Lᵀ)_{ij} = Σ_{k ≤ min(i,j)} (r_k − r_{k−1}) = r_{min(i,j)}`. The
matrix `T` is totally nonnegative: in a minor of `T` the row of index `a` is the indicator of an
initial segment of length `t_a` of the chosen columns, with `t` nondecreasing; subtracting each
row from the next gives indicators of disjoint intervals, and the determinant is `1` when every
interval has length one and `0` otherwise. Products of totally nonnegative matrices are totally
nonnegative (the *Products* fact of 1.1's route), so `singlePair ψ χ` is totally nonnegative; its
determinant is `(∏ χ_i)² r_0 ∏_{k ≥ 1} (r_k − r_{k−1}) > 0` and its adjacent entries `ψ_i χ_{i+1}`
are positive, so it is oscillatory by 1.1. Conversely, if `r_i > r_{i+1}` for some `i`, the
principal minor on rows and columns `i, i + 1` is `ψ_i χ_{i+1} (ψ_{i+1} χ_i − ψ_i χ_{i+1}) < 0`,
so the matrix is not totally nonnegative; if `r_i = r_{i+1}`, column `i + 1` is `χ_{i+1} / χ_i`
times column `i` (entries `ψ_j χ_i` and `ψ_j χ_{i+1}` for `j ≤ i`, `ψ_i χ_j` and `ψ_{i+1} χ_j` for
`j > i`, and `ψ_{i+1} / ψ_i = χ_{i+1} / χ_i`), so the determinant is `0`, while an oscillatory
matrix is nonsingular (1.1).

*Needs:* 1.1 and its route (the *Products* fact); Mathlib `Matrix.det_mul`,
`Matrix.det_diagonal`.

**Checks.**
- `ψ_i = i + 1`, `χ = 1`: the matrix `(min(i, j) + 1)` (1.2's Check), oscillatory.
- `ψ = χ = 1`: the all-ones matrix, totally nonnegative and singular; `r` is constant.
- Both sides agree for all `ψ, χ` with entries in `{1, 2, 3}` of sizes `1`–`3`.

### 4.2 Small vibrations of a beaded string

Define `stringStiffness T x`: beads at `x_1 < ⋯ < x_n` between fixed ends `x_0` and `x_{n+1}`,
string tension `T`, the stiffness matrix with diagonal entries
`T (1/(x_i − x_{i−1}) + 1/(x_{i+1} − x_i))`, entries `−T/(x_{i+1} − x_i)` between neighbouring
beads, and `0` elsewhere. With masses `m_i > 0` and `M = diag m`, harmonic vibrations
`y(t) = u sin(ωt + α)` of the beads satisfy `K u = ω² M u`. Target (`beadedString`): for
`T > 0`, strictly increasing `x` and positive `m`, the matrix `M⁻¹ K` has characteristic
polynomial `∏_k (X − ν_k)` with `0 < ν_0 < ν_1 < ⋯` (the squared frequencies); and for any such
strictly increasing list `ν` with nonzero `u_k`, `K u_k = ν_k M u_k`, the mode `u_k` has
`S⁻(u_k) = S⁺(u_k) = k` (Gantmacher, Ch. XIII, §9, item 3, pp. 110–111, for the setting and
the conclusion; proved here for the string).

Route. The Green's matrix `G = (x̄_{min(i,j)} (L − x̄_{max(i,j)}) / (T L))`, with
`x̄_i = x_i − x_0` and `L = x_{n+1} − x_0`, satisfies `K G = 1` (multiply out: in row `i` the
three nonzero entries of `K` act on the piecewise linear columns of `G`). It is `singlePair`
with `ψ = x̄ / (T L)` and `χ = L − x̄`, both positive, and `ψ / χ` strictly increasing; so `G` is
oscillatory by 4.1. Then `G M` is totally nonnegative (a positive diagonal factor multiplies
each minor by a positive number), nonsingular, with positive adjacent entries, hence oscillatory
by 1.1, and `K u = ν M u` is `G M u = ν⁻¹ u`. By 2.1 the eigenvalues of `G M` are distinct and
positive, so those of `M⁻¹ K = (G M)⁻¹` are their reciprocals, in reversed order; by 2.2 the
eigenvector of the `(k + 1)`-th largest eigenvalue of `G M`, which is the `(k + 1)`-th smallest
`ν`, has `S⁻ = S⁺ = k`.

*Needs:* 1.1, 2.1, 2.2, 4.1; Mathlib `Matrix.diagonal`, `Matrix.inv_def`.

**Checks.**
- Ends `0` and `2`, beads at `1/3, 1/2, 5/4`, `T = 3`: `K G = 1` exactly.
- One bead of mass `m` at the midpoint of a string of length `2` and tension `T`:
  `K = (2T)`, `ν_0 = 2T/m`, and the mode `(1)` has no sign change.
- Two equal masses `1` at `1, 2` on a string from `0` to `3`, `T = 1`: `K = ((2, −1), (−1, 2))`,
  `ν = 1, 3`, modes `(1, 1)` and `(1, −1)`.

### Examples

- The uniform string (equal spacings, equal masses), whose modes are sampled sines.

### Dependencies

Layers 1 and 2; Mathlib diagonal matrices.

## Scope and ownership

Owned here: oscillatory matrices, the criterion, exponent bound and sign-reversed inverse of
Layer 1, the spectral theory of oscillatory matrices (simple positive eigenvalues, sign changes
of eigenvectors and of their combinations, interlacing for totally positive matrices),
oscillatory Jacobi matrices and the discrete Sturm theorem, single-pair matrices, the stiffness
matrix of a beaded string, and the ten theorems above.

Stated by TotalNonnegativityAndBidiagonalFactorization and used, not restated: total positivity
`IsTotallyPos` and the count `S⁺ = maxSignVariations` (its 1.1 and 3.1, copied verbatim into
`Suggested.lean`), positivity of the leading principal minors of an invertible totally
nonnegative matrix (its 1.2), the Loewner–Whitney factorization (its 2.4), the identity
`S⁺(x) + S⁻(D x) = n − 1` (its 3.1) and the variation-diminishing property of totally positive
matrices (its 3.2). That roadmap leaves oscillatory matrices and their spectral theory out of its
scope; its sign-change theorems bound `S(A x)` by `S(x)`, while 2.2 and 3.2 here count the sign
changes of eigenvectors and of their combinations.

Already in the libraries and not targets: total nonnegativity and its closure under submatrices,
transposes, diagonals and scalars (Mathlib `Matrix.IsTotallyNonneg`); sign variations of lists
(Mathlib `List.signVariations`); Perron's theorem for positive matrices, existence and uniqueness
of the positive eigenvector, the bound on the other eigenvalues and the simplicity of the Perron
root (Tau Ceti `Matrix.exists_mulVec_eq_smul_of_pos`, `Matrix.exists_eq_smul_of_mulVec_eq_smul`,
`Matrix.norm_le_of_mulVec_le_smul`, `Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one`);
the minors as matrix of an exterior power map (Tau Ceti
`Module.Basis.toMatrix_exteriorPower_map`); the determinant of a product through a rectangular
middle factor (Tau Ceti `Matrix.det_mul_eq_sum_prod_mul_det_submatrix`); Jacobi's
complementary-minor theorem (Tau Ceti `Matrix.det_mul_det_submatrix_adjugate`). The strict part
of Perron's theorem (every other eigenvalue strictly smaller in modulus), Kronecker's theorem on
the eigenvalues of compound matrices and the closure of total nonnegativity under products are
not in the pinned libraries; the routes of 1.1 and 2.1 prove them.

Stated by other roadmaps on main and not restated: the finite Perron–Frobenius theorem for
primitive nonnegative matrices, with the spectral radius a simple eigenvalue strictly dominating
the others (ClassicalErgodicTheory 8.6, item 1; a matrix with positive entries is primitive, and
the short argument in the route of 2.1 is an alternative); the Jacobi matrix of a three-term
recurrence,
its characteristic polynomial and its symmetrization (SpecialFunctionsOrthogonalPolynomialsGeneral
1.3), the reality and simplicity of the zeros of orthogonal polynomials and their strict
interlacing (same roadmap, 5.1, 5.4, 7.1), which in matrix form is the interlacing of the
eigenvalues of a symmetric Jacobi matrix and its leading principal submatrix; the reality and
simplicity of the eigenvalues of Heun's tridiagonal matrices (SpecialFunctionsHeun 4.2); Cauchy
interlacing for Hermitian matrices (RandomMatrices, Layer 1); and the continuous Sturm oscillation
theorems (SpecialFunctionsMathieu 3.1, SpecialFunctionsBessel 10.1). Statement 3.2 is about sign
changes of eigenvectors, which none of these states.

Not treated here: Fekete's criterion and the other tests for total positivity, density of totally
positive matrices, determinantal inequalities and Pólya frequency sequences beyond what is cited
above; strict interlacing for deletion of the first or last row and column of an oscillatory
matrix (Pinkus 1998, Theorem A; proved in PaperLib and in RealRooted, Prior formalization); nodes of the piecewise linear modes and their alternation; oscillation kernels and
continuous strings; inverse spectral problems for Jacobi matrices and the Toda flow.

**Prior formalization.** PaperLib proves the spectral theorem 2.1 and the exact sign changes of
eigenvectors in 2.2; RealRooted and PaperLib prove strict interlacing for deletion of the first or
last row and column; lean_dft proves the sign changes of eigenvectors of symmetric Jacobi
matrices. New here: the oscillation criterion 1.1 in its entry form, the exponent bound 1.2, the
oscillatory case of 1.3, the lower bound `p ≤ S⁻(x)` and the full range `[p, q]` in 2.2 and 3.2,
interlacing under deletion of an interior row and column (2.3), the criterion 3.1, 3.2 for
tridiagonal matrices that are not symmetric, single-pair matrices and the beaded string (Layer 4).

- PaperLib (google-deepmind/formal-papers, Apache-2.0), directory
  `PaperLib/Analysis/TotalPositivity/`, defines `Matrix.IsOscillatory` as this roadmap does
  (totally nonnegative with a totally positive power of exponent at least `1`) and proves, without
  `sorry`, in `OscillatorySpectral.lean`: `exists_strictAnti_pos_charpoly` (namespace
  `Matrix.IsOscillatory`), which is 2.1, and `exists_oriented_spectral_decomposition`,
  eigenvectors `u_0, …, u_{n−1}` normalized so that all maximal minors of `[u_0, …, u_k]` are
  positive; in `OscillatorySignVariation.lean`: `eigenvector_signVar_and_endpoints` (same
  namespace), `S⁻(u_k) = S⁺(u_k) = k` with nonzero end entries for these eigenvectors, which is
  the case `p = q = k` of 2.2 (every eigenvector for `λ_k` is a nonzero multiple of `u_k`);
  `Matrix.signVarMax_le_of_pluckerVec_pos`, which gives `S⁺(x) ≤ q` for nonzero combinations of
  `u_0, …, u_q`; and `strict_interlacing_castSucc`, `strict_interlacing_succ` (same namespace),
  strict interlacing for deletion of the last and of the first row and column of an oscillatory
  matrix, which gives 2.3 for `k = m` and `k = 0` (a totally positive matrix is oscillatory). In
  `BidiagonalOscillatory.lean` it proves a criterion for a totally nonnegative matrix to be
  oscillatory by primitivity of its compound matrices, not the entry criterion of 1.1; in
  `JacobiInverse.lean`, `Matrix.IsTotallyNonneg.altSign_inv` and
  `Matrix.IsTotallyPositive.altSign_inv`, the totally nonnegative and totally positive cases of
  1.3; in `JacobiTridiagonal.lean`,
  `Matrix.IsTridiagonal.isTotallyNonneg_iff_hasNonnegContiguousPrincipalMinors`, total
  nonnegativity of a tridiagonal matrix by its contiguous principal minors, a step of the route
  of 3.1.
- [RealRooted](https://github.com/PerAlexandersson/RealRooted) (Apache-2.0):
  `RealRooted/OscillatoryInterlacing.lean`, `IsTotallyNonneg.leading_charpoly_strictInterlaces` and
  `trailing_charpoly_strictInterlaces`: for a totally nonnegative nonsingular matrix with positive
  entries next to the diagonal (the right side of 1.1), the eigenvalues are simple and positive and
  strictly interlace those of the submatrix with the last, respectively first, row and column
  deleted. The file and the files it imports contain no `sorry`.
- [lean_dft](https://github.com/hyllios/lean_dft) by M. A. L. Marques (Apache-2.0):
  `ForMathlib/LinearAlgebra/Matrix/Jacobi.lean`, `Matrix.IsJacobi.signVariations_eigenvector`: for
  a real symmetric tridiagonal matrix with negative entries next to the diagonal, an eigenvector of
  `μ` has as many sign changes (Mathlib's `List.signVariations`) as there are eigenvalues below `μ`,
  with nonzero end entries (`eigenvector_first_ne_zero`, `eigenvector_last_ne_zero`) and simple
  spectrum (`card_roots_charpoly`); no `sorry`. Applied to `−J`, this is the case `p = q = k` of
  3.2 for symmetric `J`.

Related definitions and results, which an implementer may reuse or adapt:

- [solved-conjectures](https://github.com/1337isnot1337/solved-conjectures) (MIT; read at commit
  f4dc8be): `lean/Conjectures/WangYangFussNarayanaMatrix.lean` defines `IsStrictlyTotallyPos`,
  which coincides with `IsTotallyPos` here, and proves, for real `Fin N` matrices and without
  `sorry`, a Cauchy–Binet formula (`det_mul_cauchyBinet`), the closure of total nonnegativity
  under products (`isTotallyNonneg_mul`, the *Products* fact of 1.1's route), and the total
  nonnegativity of the lower triangular matrix of ones (`lowerOnes_isTotallyNonneg`, the matrix
  `T` of 4.1's route) and of nonnegative lower bidiagonal matrices (`lowerBidiag_isTotallyNonneg`).
- [physlib](https://github.com/leanprover-community/physlib) (Apache-2.0; read at commit
  d7b2585): `QuantumInfo/ForMathlib/Majorization.lean` defines the compound matrix
  `compoundMatrix` of a complex matrix (entries the minors, indexed by subsets of a given size)
  and proves its multiplicativity (`compoundMatrix_mul`) and its value on diagonal matrices
  (`compoundMatrix_diagonal`), steps of Kronecker's theorem in 2.1's route.
  `Physlib/ClassicalMechanics/Vibrations/LinearTriatomic.lean` names the vibrations of a linear
  triatomic molecule as an open item, with no statement.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta, Apache-2.0; read at commit
  06acb9c30): `MathlibExt/LinearAlgebra/Matrix/PositiveMinors.lean` defines
  `Matrix.HasPositiveMinors` for real matrices with rows and columns in linear orders, the
  rectangular form of `IsTotallyPos`, with the positivity of entries;
  `NonnegativeMinors.lean` defines `Matrix.HasNonnegativeMinors` and relates it to Mathlib's
  `Matrix.IsTotallyNonneg`; `PlanarNetworkTotalPositivity.lean` proves that weight matrices of
  planar networks are totally nonnegative (totally positive for positive weights and total
  connectivity) through the weighted Lindström–Gessel–Viennot lemma.
- [lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0; read at commit 6b2b998c):
  `LeanPool/BollobasNikiforov/TN/Basic.lean` defines total nonnegativity of rectangular real
  matrices with basic submatrix lemmas.
- [lean-NASC](https://github.com/bjbraams/lean-NASC) by Bastiaan Braams (Apache-2.0; read at
  commit 609a366): `NASC/Quadrature/OrthogonalPolynomials.lean` proves strict interlacing of the
  zeros of consecutive orthogonal polynomials (`exists_monicOrthogonal_interlacing_roots`), and
  `NASC/FiniteDifferences.lean` the sine eigenvectors of tridiagonal Toeplitz matrices
  (`tridiagonalToeplitz_mulVec_sine`), the modes of the uniform beaded string.

The repositories `or4nge19/MCMC`, `or4nge19/SpinGlass`, `leanprover/cslib`,
`cslib-community/cslib-frontier`, `bjbraams/lean-CA`, `bjbraams/lean-CKMA`,
`google-deepmind/formal-conjectures`, `math-proof/lemma` and `Arthur742Ramos/Math-Formalization`
were also searched; none states a target here. Nothing in this roadmap is taken from any of
these developments; the definitions follow Mathlib's `Matrix.IsTotallyNonneg` and
TotalNonnegativityAndBidiagonalFactorization.

## Exact supplier contracts

### From Mathlib

- `Matrix.IsTotallyNonneg` (`Mathlib/LinearAlgebra/Matrix/Determinant/TotallyNonneg.lean`): for
  `M : Matrix ι ι R` with `[PartialOrder ι] [CommRing R] [PartialOrder R]`, every minor with
  strictly monotone `rows cols : Fin n → ι` has `0 ≤ det`. With
  `Matrix.IsTotallyNonneg.submatrix` (strictly monotone reindexing) and
  `Matrix.IsTotallyNonneg.transpose`.
- `List.signVariations` (`Mathlib/Data/List/SignVariations.lean`): for `[Zero α] [LinearOrder α]`,
  the number of sign changes of a list after its zero entries are removed.
- `exteriorPower.map_comp` (`Mathlib/LinearAlgebra/ExteriorPower/Basic.lean`):
  `exteriorPower.map n (g ∘ₗ f) = exteriorPower.map n g ∘ₗ exteriorPower.map n f`.
- `Module.End.exists_eigenvalue` (`Mathlib/LinearAlgebra/Eigenspace/Triangularizable.lean`): an
  endomorphism of a nonzero finite-dimensional space over an algebraically closed field has an
  eigenvalue.
- `Matrix.IsPrimitive.isIrreducible` (`Mathlib/LinearAlgebra/Matrix/Irreducible/Defs.lean`): a
  primitive matrix (nonnegative, some positive power entrywise positive) is irreducible.
- `Matrix.charpoly`, `Matrix.det_pow`, `Matrix.det_mul`, `Matrix.det_diagonal`,
  `Matrix.transvection`, `Matrix.adjugate`, `Matrix.inv_def`, `Matrix.det_succ_row`,
  `Matrix.PosDef`, `Matrix.PosDef.det_pos`, `Fin.castLE`, `Fin.succAbove`.

### From Tau Ceti

- `Matrix.exists_mulVec_eq_smul_of_pos`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Positive.lean`): for `A : Matrix n n ℝ`,
  `[Fintype n] [Nonempty n]`, `∀ i j, 0 < A i j` gives `r > 0` and `v` with positive entries and
  `A *ᵥ v = r • v`.
- `Matrix.exists_eq_smul_of_mulVec_eq_smul` (same file): for a positive matrix over a linearly
  ordered field, any eigenvector for the eigenvalue of a positive eigenvector is a multiple of it.
- `Matrix.norm_le_of_mulVec_le_smul` (same file): for `A ≥ 0` entrywise, `v > 0` and
  `A *ᵥ v ≤ r • v`, every complex eigenvalue `μ` of `A` has `‖μ‖ ≤ r`.
- `Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one` and
  `Matrix.IsIrreducible.mulVec_eq_smul_of_smul_le_mulVec`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`): for an irreducible real `A`
  with `A *ᵥ v = r • v`, `v > 0`: `r` is a simple root of `A.charpoly`, and `r • y ≤ A *ᵥ y`
  implies `A *ᵥ y = r • y`.
- `Module.Basis.toMatrix_exteriorPower_map` (`TauCeti/LinearAlgebra/ExteriorPower/Basis.lean`;
  `[CommRing R] [LinearOrder I] [Fintype I]`): the matrix of `exteriorPower.map n f` in the basis
  `b.exteriorPower n` has as entries the `n × n` minors of the matrix of `f`.
- `Matrix.det_mul_eq_sum_prod_mul_det_submatrix` (`TauCeti/LinearAlgebra/Matrix/Divisibility.lean`;
  `[Fintype ι] [DecidableEq ι] [Fintype m] [CommRing R]`):
  `(A * B).det = ∑ f : ι → m, (∏ i, A i (f i)) * (B.submatrix f id).det`.
- `Matrix.det_mul_det_submatrix_adjugate`
  (`TauCeti/LinearAlgebra/Matrix/Determinant/Jacobi.lean`): for `A : Matrix (Fin n) (Fin n) R`
  over a commutative ring and `#I = #J = k`,
  `det A · det (adj A)[Jᶜ, Iᶜ] = (−1)^(Σ I + Σ J) · (det A)^(n − k) · det A[I, J]`.

### From TauCetiRoadmap.TotalNonnegativityAndBidiagonalFactorization

- 1.1, the definition `IsTotallyPos` (copied verbatim).
- 1.2 (Cryer): for `A : Matrix (Fin n) (Fin n) ℝ` totally
  nonnegative with `A.det ≠ 0` and `m ≤ n`, the leading principal minor of order `m` is positive.
  Used in 3.1.
- 2.4 (Loewner–Whitney): for `A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ`
  totally nonnegative with `A.det ≠ 0`, there are `s ≥ 0`, `d > 0`, `u ≥ 0` with
  `A = imaxProduct s d u`, a product of lower elementary bidiagonal matrices (Mathlib
  transvections), `diagonal d` and upper ones. Used in 1.1 (and through it 1.2).
- 3.1, the definitions `fillSigns` and `maxSignVariations` (copied verbatim), and the identity
  `S⁺(x) + S⁻(x̄) = n` for
  `x : Fin (n + 1) → ℝ`, `x̄ i = (−1)^i x i`. Used in 2.2.
- 3.2 (Gantmacher–Krein): for `A : Matrix (Fin n) (Fin n) ℝ` with `IsTotallyPos A` and
  `x ≠ 0`, `maxSignVariations (A *ᵥ x) ≤ (List.ofFn x).signVariations`. Used in 2.3.

## References

- F. R. Gantmacher, *The Theory of Matrices*, Vol. 2, Chelsea, New York, 1959, Ch. XIII, §2
  (Theorem 1, p. 53), §8 (pp. 99–103) and §9 (pp. 103–112). Open copy:
  <https://archive.org/details/gantmacher-the-theory-of-matrices-vol-2-1959>.
- A. Pinkus, Spectral properties of totally positive kernels and matrices, in *Total Positivity
  and its Applications* (M. Gasca, C. A. Micchelli, eds.), Kluwer, 1996, §5 (Proposition 5.1,
  Theorems 5.2–5.4). Author's copy: <https://pinkus.net.technion.ac.il/files/2021/02/tp.pdf>.
- A. Pinkus, An interlacing property of eigenvalues of strictly totally positive matrices,
  *Linear Algebra Appl.* 279 (1998), 201–206 (Theorem 1, Theorems A and B). Author's copy:
  <https://pinkus.net.technion.ac.il/files/2021/02/interlace.pdf>.
- S. Fomin and A. Zelevinsky, Total positivity: tests and parametrizations, *Math.
  Intelligencer* 22 (2000), 23–33, arXiv:math/9912128 (Theorem 30).
