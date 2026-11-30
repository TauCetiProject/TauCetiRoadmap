# Roadmap: total nonnegativity and bidiagonal factorization

**Summary.** A real square matrix is totally nonnegative if every minor (rows and columns taken
in increasing order) is nonnegative, and totally positive if every minor is positive. Mathlib
defines the first notion and proves that it passes to submatrices, transposes, nonnegative
multiples and nonnegative diagonal matrices. This roadmap states the classical structure theory
built on it: short tests for the two properties, the factorization into elementary bidiagonal
matrices, the density of totally positive matrices, the variation-diminishing property, and the
alternation of partial Laplace expansions.

The headline theorems are these.

- A square matrix is totally positive exactly when its initial minors are positive: the minors
  on consecutive rows and consecutive columns whose first row or first column is the first one,
  `n²` minors in all (Gasca–Peña). Every minor of order at most `k` is positive exactly when every
  solid minor of order at most `k` is positive (Fekete–Schoenberg).
- Every invertible totally nonnegative matrix is a product of `n(n−1)/2` lower elementary
  bidiagonal matrices `1 + t E_{i+1,i}` with `t ≥ 0`, a diagonal matrix with positive diagonal,
  and `n(n−1)/2` upper ones `1 + t E_{i,i+1}` with `t ≥ 0`, along a fixed word (Loewner–Whitney).
  With all `n²` parameters positive, these products are exactly the totally positive matrices,
  and the parameters are unique.
- Every totally nonnegative matrix is a limit of totally positive matrices (Whitney).
- A totally nonnegative matrix never increases the number of sign changes of a vector; a totally
  positive one maps a nonzero `x` to a vector whose number of sign changes, counted with its zero
  entries signed so as to give the most changes, is at most that of `x` (Schoenberg,
  Gantmacher–Krein).
- For a totally nonnegative matrix, the partial sums of the Laplace expansion of the determinant
  along any row alternate about their final value (Gantmacher–Krein for the first row,
  Fallat–Vishwakarma for every row).

Everything is stated for real square matrices indexed by `Fin n`, the setting of Mathlib's
definition. Layer 1 holds Fekete's criterion and Cryer's lemma on leading principal minors;
Layer 2 the parametrization of totally positive matrices, Whitney density, the Loewner–Whitney
factorization and the two Gasca–Peña tests; Layer 3 sign changes; Layer 4 the Laplace
inequalities. Layer 3 uses the density theorem of Layer 2.

## Conventions

- `Matrix.IsTotallyNonneg A` (Mathlib): `0 ≤ det (A.submatrix rows cols)` for all `k` and strictly
  increasing `rows cols : Fin k → Fin n`. `IsTotallyPos A` is the same with `0 <`; the empty minor
  (`k = 0`) has determinant `1`, so both conditions only concern `k ≥ 1`.
- `intervalIndex i₀ h : Fin m → Fin n` is `r ↦ i₀ + r`, defined when `h : i₀ + m ≤ n`. A solid
  minor has consecutive rows and consecutive columns; an initial minor is a solid minor with
  `i₀ = 0` or `j₀ = 0`. `Fin.castLE hm : Fin m → Fin n` lists the first `m` indices, so the
  leading principal minor of order `m` is `det (A.submatrix (Fin.castLE hm) (Fin.castLE hm))`.
- Elementary bidiagonal matrices are Mathlib's transvections: for `i : Fin n`, the lower one is
  `transvection i.succ i.castSucc t = 1 + t E_{i+1,i}` and the upper one is
  `transvection i.castSucc i.succ t = 1 + t E_{i,i+1}`, both `(n + 1) × (n + 1)`.
- `imaxWord n : List (Fin n)` is the word of the blocks `[n−1]`, `[n−2, n−1]`, …, `[0, …, n−1]`,
  in this order; its length is `n(n+1)/2`, and for `n = 3` it is `[2, 1, 2, 0, 1, 2]`.
  `imaxProduct s d u` is the product of the lower matrices along `imaxWord n` with parameters
  `s`, then `diagonal d`, then the upper matrices along `imaxWord n` with parameters `u`.
- `S⁻(x)` is `(List.ofFn x).signVariations` (Mathlib): the number of sign changes after deleting
  the zero entries. `S⁺(x) = maxSignVariations x` is the largest `S⁻` of a vector obtained from
  `x` by replacing each zero entry by `1` or `−1`. With this definition `S⁺(0) = n − 1` for
  `0 ∈ ℝⁿ`, `n ≥ 1` (Choudhury sets `S⁺(0) = n` instead).

## Layer 1: Fekete's criterion and Cryer's lemma

### 1.1 Fekete–Schoenberg

For `A : Matrix (Fin n) (Fin n) ℝ` and every `k`, the following are equivalent: every minor of
order at most `k` is positive; every solid minor of order at most `k` is positive
(`fekete_schoenberg`). With `k = n` this is Fekete's criterion for total positivity.

**Checks.**
- Among the `4⁹ = 262144` matrices of order `3` with entries in `{1, 2, 3, 4}`, exactly `909` have
  all minors of order at most `2` positive and exactly `597` are totally positive; for each matrix
  and each `k ∈ {1, 2, 3}` the two conditions agree.

*Needs:* the Desnanot–Jacobi identity (displayed in the proof of Fomin–Zelevinsky, Lemma 15),
proved by the implementer from Mathlib's Laplace expansions `Matrix.det_succ_row`,
`Matrix.det_succ_column`.

Source: Choudhury, Theorem 2.3 (Fekete 1912, Schoenberg 1955), stated there for rectangular
matrices. Route: (⇒) is immediate, solid minors being minors. (⇐) by induction on the order
`m ≤ k`, assuming every minor of order `< m` positive; minors of order `1` are entries, which are
solid. The tool is a three-term identity: for an `(m + 1) × m` matrix `N` with `m ≥ 2` and row
positions `a < b < c`, write `N_X` for the `m × m` minor without the rows `X` and `N'_X` for the
`(m − 1) × (m − 1)` minor without the rows `X` and the last column; then
`N_b · N'_{ac} = N_a · N'_{bc} + N_c · N'_{ab}`. It is the Desnanot–Jacobi identity for the
`(m + 1) × (m + 1)` matrix obtained by appending to `N` the unit column at row `b`, with deleted
rows `a, c` and deleted columns the last two.

Step 1: every minor `A[α|β]` of order `m` with consecutive columns `β` is positive, by induction
on the spread `α_m − α_1`. If `α` is not consecutive, pick `p ∉ α` with `α_1 < p < α_m`, let
`N = A[α ∪ {p} | β]`, `a, c` the positions of `α_1, α_m` and `b` that of `p`. Then
`A[α|β] = N_b = (N_a N'_{bc} + N_c N'_{ab}) / N'_{ac}`: `N_a` and `N_c` have order `m`,
consecutive columns and smaller spread, and the `N'` have order `m − 1`, so all are positive.
Step 2: every minor of order `m` is positive, by the same induction on the spread of the columns,
applied to the transpose: the two minors of order `m` that occur have consecutive or arbitrary
rows and smaller column spread, covered by Step 1 and the induction.

### 1.2 Cryer: leading principal minors

If `A` is totally nonnegative and `det A ≠ 0`, every leading principal minor of `A` is positive
(`leadingMinor_pos_of_isTotallyNonneg`).

**Checks.**
- The hypothesis `det A ≠ 0` is needed: `[[0, 0], [0, 1]]` is totally nonnegative with leading
  minor `0` of order `1`.
- All `5945` invertible totally nonnegative matrices of order `3` with entries in `{0, 1, 2, 3}`
  have positive leading principal minors.

*Needs:* the Desnanot–Jacobi identity (as in 1.1); Mathlib `Matrix.IsTotallyNonneg.submatrix`,
`Matrix.det_succ_column`, `Matrix.det_succ_row`.

Source: Fomin–Zelevinsky, Lemma 15 (Cryer 1973), with its proof. Route: by induction on `n` (the
leading `(n−1) × (n−1)` block is again totally nonnegative, and invertible once its determinant is
shown positive), it suffices that `Δ^{n,n} > 0`, where `Δ^{i,j}` is the minor without row `i` and
column `j`; all these minors are `≥ 0` and `det A > 0`. Expanding `det A ≠ 0` along the last
column and along the last row gives `i, j < n` with `Δ^{i,n} > 0` and `Δ^{n,j} > 0`. If
`Δ^{n,n} = 0`, the Desnanot–Jacobi identity
`Δ^{n,n} Δ^{i,j} − Δ^{n,j} Δ^{i,n} = det A · Δ^{in,jn}` has left side `< 0` and right side `≥ 0`.

### Examples

- The `2 × 2` matrices with positive entries and positive determinant are exactly the totally
  positive ones; by 1.1 with `k = 2`, a matrix of order `3` has all minors of order at most `2`
  positive once its nine entries and its four `2 × 2` solid minors are positive.

### Dependencies

1.1 and 1.2 use only Mathlib: `Matrix.IsTotallyNonneg` and its submatrix lemmas,
`Matrix.det_succ_row`, `Matrix.det_succ_column`.

## Layer 2: bidiagonal factorization, initial-minor tests and density

### 2.1 Total positivity from positive parameters

`A : Matrix (Fin (n+1)) (Fin (n+1)) ℝ` is totally positive if and only if
`A = imaxProduct s d u` for some `s, d, u` with every coordinate positive
(`isTotallyPos_iff_exists_imaxProduct`).

**Checks.**
- For `n = 1`, `imaxProduct (s) (d₀, d₁) (u) = [[d₀, d₀ u], [s d₀, s d₀ u + d₁]]`, whose minors are
  `d₀, d₀ u, s d₀, s d₀ u + d₁` and `d₀ d₁`.
- The Vandermonde matrix `[[1, 1, 1], [1, 2, 4], [1, 3, 9]]` is `imaxProduct` with
  `s = (1, 1, 1)`, `d = (1, 1, 2)`, `u = (2, 1, 1)`.
- With all nine parameters equal to `1`, `imaxProduct` is the symmetric Pascal matrix
  `[[1, 1, 1], [1, 2, 3], [1, 3, 6]]`; its `19` minors take the values `1, 2, 3, 5, 6`, all
  positive.

*Needs:* Lindström's lemma and Lemmas 6 and 7 of Fomin–Zelevinsky, whose proofs are recalled in
the route; Mathlib `Matrix.transvection`, `Matrix.diagonal`.

Source: Fomin–Zelevinsky, Theorem 13 (a reformulation of their Theorem 5). Route: (⇐) the product
is the weight matrix of their planar network `Γ₀` with positive weights (discussion before
Theorem 13); by Lindström's lemma each minor is a sum, over the families of vertex-disjoint paths
joining the chosen sources to the chosen sinks, of products of positive weights, and `Γ₀` is
totally connected, so every such sum is nonempty (Corollaries 3 and 4). (⇒) The initial minors
of `imaxProduct s d u` are monomials in the parameters, and the map from the `n²` parameters to
the `n²` initial minors is an invertible monomial transformation (Lemma 6: each initial minor is
the weight of the unique family of disjoint paths it counts). For totally positive `A` its
initial minors are positive, so there are positive `s, d, u` with the same initial minors as `A`.
A matrix whose initial minors are all nonzero is determined by them (Lemma 7: the initial minor
whose last row and column are `i` and `j` equals `a_{ij}` times a smaller initial minor plus a
polynomial in the entries `a_{i'j'}` with `i' ≤ i`, `j' ≤ j`, `(i', j') ≠ (i, j)`; induct on
`i + j`). Hence `A = imaxProduct s d u`.

### 2.2 Uniqueness of the parameters

If `imaxProduct s d u = imaxProduct s' d' u'` with all coordinates of `s, d, u, s', d', u'`
positive, then `s = s'`, `d = d'` and `u = u'` (`imaxProduct_injective`).

**Checks.**
- For `n = 1` the parameters are read off the entries: `d₀ = a₁₁`, `u = a₁₂/a₁₁`, `s = a₂₁/a₁₁`,
  `d₁ = det A / a₁₁`.

*Needs:* Lemma 6 of Fomin–Zelevinsky, as in 2.1.

Source: Fomin–Zelevinsky, Theorem 13 (the map is a bijection). Route: equal products have equal
initial minors, and the initial minors determine positive parameters through the invertible
monomial transformation of Lemma 6.

### 2.3 Whitney density

Every totally nonnegative `A : Matrix (Fin n) (Fin n) ℝ` lies in the closure of the set of totally
positive matrices (`mem_closure_isTotallyPos`).

**Checks.**
- `[[1, 1], [1, 1]] = lim [[1, 1], [1, 1 + ε]]` and `[[0, 1], [0, 0]] = lim [[ε, 1], [ε², 2ε]]` as
  `ε → 0⁺`; for `ε > 0` the minors are `1, 1, 1, 1 + ε, ε` and `ε, 1, ε², 2ε, ε²`.

*Needs:* 2.1 (the direction ⇐); Tau Ceti `Matrix.det_mul_eq_sum_prod_mul_det_submatrix`
(Cauchy–Binet).

Source: Choudhury, Theorem 5.3 (Whitney 1952), stated there for `m × n` matrices;
Fomin–Zelevinsky, Theorem 11 with its proof, for invertible ones. Route: for `n = 0` the set of
totally positive matrices contains the unique matrix; let `n ≥ 1`. The products
`G_δ = imaxProduct s d u` with `s = u = (δ, …, δ)` and `d = (1, …, 1)` are totally positive by
2.1 and tend to the identity as `δ → 0`. Three facts: (i) if `B` is totally nonnegative of rank
`r`, every minor of `G_δ B G_δ` of order `k ≤ r` is positive: by Cauchy–Binet it is a sum of
products `det G_δ[α|γ] · det B[γ|η] · det G_δ[η|β]` with every factor `≥ 0`, and some
`det B[γ|η]` of order `k` is nonzero, hence positive; (ii) if `B` is totally nonnegative, so is
`B + δ E_{nn}` for `δ ≥ 0`, since a minor containing the entry `(n, n)` grows by `δ` times the
complementary minor, a minor of `B`, and the other minors do not change; (iii) if `B` has rank
`r < n` and every minor of `B` of order at most `r` is positive, then `B + δ E_{nn}` with `δ > 0`
has rank `> r`: its minor on the rows and columns `1, …, r, n` equals
`det B[1..r, n|1..r, n] + δ · det B[1..r|1..r] = 0 + δ · det B[1..r|1..r] > 0`. Put `B₀ = G_δ A G_δ` and `B_{j+1} = G_δ (B_j + δ E_{nn}) G_δ`.
Each `B_j` is totally nonnegative, multiplication by the invertible `G_δ` keeps the rank, and by
(i) and (iii) the rank grows at each step until it is `n`; so `B_n` is totally nonnegative of
rank `n` and by (i) totally positive. As `δ → 0`, `B_n → A` by continuity.

### 2.4 Loewner–Whitney

If `A : Matrix (Fin (n+1)) (Fin (n+1)) ℝ` is totally nonnegative and `det A ≠ 0`, there are
`s, u ≥ 0` and `d > 0` (coordinatewise) with `A = imaxProduct s d u`
(`exists_imaxProduct_of_isTotallyNonneg`).

**Checks.**
- `det A ≠ 0` is needed: `[[1, 1], [1, 1]]` is totally nonnegative, and every `imaxProduct s d u`
  with `d > 0` has determinant `d₀ d₁ > 0`.
- `[[2, 0], [1, 3]]` is `imaxProduct` with `s = (1/2)`, `d = (2, 3)`, `u = (0)`: zero parameters
  occur.
- All `5945` invertible totally nonnegative matrices of order `3` with entries in `{0, 1, 2, 3}`
  are `imaxProduct s d u` with `s, u ≥ 0`, `d > 0`: with `A = L D U` its `LDU` factorization,
  `s = (L₃₁/L₂₁, L₂₁, L₃₂ − L₃₁/L₂₁)` (and `s = (0, 0, L₃₂)` when `L₂₁ = 0`, where `L₃₁ = 0`), and
  symmetrically for `u`.
- The parameter-sum formula of the route, at the Vandermonde matrix of 2.1's Check:
  `(1 + 1/1 + 2/1) + (1 + 1)/1 + (2 + 3)/1 = 11`, the sum of its parameters `3 + 4 + 4`.

*Needs:* 1.2, 2.1, 2.3; Mathlib `Matrix.det_mul`.

Source: Fomin–Zelevinsky, Theorem 14 (Loewner 1955, Whitney 1952), with its proof; the remark
after it gives `d > 0`. Route: by the invertible case of 2.3, `A` is a limit of totally positive
`A_N`, and by 2.1 `A_N = imaxProduct s_N d_N u_N` with positive parameters. The sum of all
parameters of `A_N` is a Laurent polynomial in minors of `A_N` whose denominators are leading
principal minors (the explicit formula in the proof of Theorem 14, obtained from Lindström's
lemma); by 1.2 these denominators are positive at `A`, so the parameter sums converge and the
parameters stay bounded. A convergent subsequence has a limit `(s, d, u)` with nonnegative
coordinates, and `A = imaxProduct s d u` by continuity. Finally each bidiagonal factor has
determinant `1`, so `det A = ∏ dᵢ ≠ 0`, and `d ≥ 0` gives `d > 0`.

### 2.5 Gasca–Peña: initial minors

A square matrix is totally positive if and only if all its initial minors are positive
(`isTotallyPos_iff_initialMinors_pos`).

**Checks.**
- The `597` totally positive matrices of 1.1's Check are exactly those of the `262144` with all
  nine initial minors positive.
- The leading principal minors alone do not suffice: `[[1, −1], [0, 1]]` has leading principal
  minors `1, 1` but the initial minor `a₁₂ = −1`.
- The Vandermonde matrix of 2.1's Check has initial minors `1` (the five entries of the first row
  and column), `1, 2, 1` (order `2`) and `2` (order `3`).

*Needs:* 2.1 and Lemmas 6 and 7 of Fomin–Zelevinsky, as recalled in 2.1's route.

Source: Fomin–Zelevinsky, Theorem 9 (Gasca–Peña 1992, Theorem 4.1). Route: (⇒) is immediate. For
`n = 0` both sides hold. (⇐) for `A` of order `n + 1` with positive initial minors, Lemma 6 gives
positive `s, d, u` with the same initial minors, Lemma 7 gives `A = imaxProduct s d u`, and 2.1
gives total positivity.

### 2.6 Gasca–Peña: a test for total nonnegativity

If every minor on the first `m` rows and any `m` columns is `≥ 0`, every minor on any `m` rows and
the first `m` columns is `≥ 0` (for all `m ≤ n`), and every leading principal minor is `> 0`, then
the matrix is totally nonnegative (`isTotallyNonneg_of_initialRowsCols`). Together with 1.2 this
characterizes the invertible totally nonnegative matrices; the hypotheses force `det A > 0`.

**Checks.**
- Strict leading minors are needed: `[[0, 0, 1], [0, 0, 0], [1, 0, 0]]` satisfies the first two
  conditions and has leading minors `0, 0, 0`, but its minor on rows `{1, 3}` and columns `{1, 3}`
  is `−1`.
- Among the matrices of order `3` with entries in `{−1, 0, 1, 2}` (resp. `{1, 2, 3, 4}`), exactly
  `488` (resp. `2562`) satisfy the three hypotheses, and all of them are totally nonnegative.

*Needs:* 2.1 (the direction ⇐); Tau Ceti `Matrix.det_mul_eq_sum_prod_mul_det_submatrix`
(Cauchy–Binet); the triangular test and the closedness of total nonnegativity under limits, both
proved in solved-conjectures (Scope), to be ported or reproved.

Source: Fomin–Zelevinsky, Theorem 29 (from Cryer 1976, as given by Gasca–Peña 1993); the proof
below is not taken from there. Route: the leading principal minors are positive, so Gaussian
elimination without row exchanges gives `A = L U` with `L` unit lower triangular and `U` upper
triangular with positive diagonal; since `A[α|1..k] = L[α|1..k] · U[1..k|1..k]`, the minors of
`L` on rows `α` and the first `k` columns are `det A[α|1..k] / det A[1..k|1..k] ≥ 0`, and
likewise the minors of `U` on the first `k` rows equal those of `A`, so are `≥ 0`. It remains to
show that a lower triangular `L` with positive diagonal and nonnegative minors on initial columns
is totally nonnegative (then `U` is, by transposition, and `A = L U` is by Cauchy–Binet). Let
`P_ε` be the lower factor `lowerBidiagProd` of 2.1 along `imaxWord` with all parameters `ε > 0`.
It is totally nonnegative (a product of nonnegative elementary bidiagonal matrices), and its
minors on consecutive rows and the first `k` columns are positive: they equal the corresponding
minors of `P_ε · diagonal 1 · U_ε`, with `U_ε` the unit upper triangular factor, which is totally
positive by 2.1. By Cauchy–Binet, `det (P_ε L)[α|1..k]` is a sum of terms
`det P_ε[α|γ] · det L[γ|1..k] ≥ 0`, and the term `γ = 1..k` is positive; so `P_ε L` is lower
triangular with positive minors on consecutive rows and initial columns, hence totally
nonnegative (the triangular test proved in solved-conjectures, see Scope). Letting `ε → 0`,
`P_ε L → L`, and total nonnegativity passes to the limit.

### Examples

- `imaxWord 1 = [0]`, `imaxWord 2 = [1, 0, 1]`, `imaxWord 3 = [2, 1, 2, 0, 1, 2]`; the lengths are
  `1, 3, 6`, and `n² = 2 · n(n−1)/2 + n` parameters describe an `n × n` matrix.
- Every principal minor of an invertible totally nonnegative `A` is positive, not only the
  leading ones of 1.2: write `A = L D U` by 2.4; by Cauchy–Binet `det A[α|α]` is a sum of
  nonnegative terms, one of which is `det L[α|α] · det D[α|α] · det U[α|α] = ∏_{i ∈ α} dᵢ > 0`.

### Dependencies

2.1 and 2.2 use Lemmas 6 and 7 of Fomin–Zelevinsky, recalled in the routes; 2.3 uses 2.1; 2.4 uses
1.2, 2.1 and 2.3; 2.5 uses 2.1; 2.6 uses 2.1 and Cauchy–Binet. Mathlib: `Matrix.transvection`,
`Matrix.diagonal`, `Matrix.det_mul`. Tau Ceti: `Matrix.det_mul_eq_sum_prod_mul_det_submatrix`.

## Layer 3: sign changes

### 3.1 The duality of `S⁺` and `S⁻`

For `x : Fin (n+1) → ℝ` and `x̄ᵢ = (−1)ⁱ xᵢ`, `S⁺(x) + S⁻(x̄) = n`
(`maxSignVariations_add_signVariations_alternate`).

**Checks.**
- `x = (1, 0, 1)`: `S⁺(x) = 2` (fill `−1`), `x̄ = (1, 0, 1)`, `S⁻(x̄) = 0`. The plausible variant
  that counts `S⁺` with zeros deleted would give `0 + 0 ≠ 2`.
- `x = 0 ∈ ℝ³`: `S⁺(0) = 2`, `S⁻(0) = 0`; with Choudhury's convention `S⁺(0) = 3` the identity holds
  only for `x ≠ 0`.
- All vectors with `1` to `6` entries in `{−2, …, 2}` satisfy the identity.

*Needs:* Mathlib `List.signVariations` and its lemmas `List.signVariations_cons_cons_of_ne_zero`,
`List.signVariations_zero_cons`, `List.signVariations_cons_zero_cons`.

Source: Choudhury, Lemma 5.4 (from Pinkus), for `x ≠ 0`. (Proved here, for all `x`.) Route: if
`x = 0`, alternating signs give `S⁺(x) = n` and `S⁻(x̄) = 0`. Otherwise let `p₁ < ⋯ < p_r` be the
positions of the nonzero entries. The `n` adjacent pairs split into the `p₁` pairs before `p₁`,
the `n − p_r` pairs after `p_r`, and the `p_{t+1} − p_t` pairs between consecutive `p_t, p_{t+1}`;
the zeros of different blocks are filled independently, so `S⁺(x)` is the sum of the block
maxima. In an end block every pair can be made a sign change, contributing `p₁` and `n − p_r`,
while `x̄` has no sign change there. In the block between `p = p_t` and `q = p_{t+1}`, a filling
has a number of changes of the parity fixed by whether `sign x_p = sign x_q`, at most `q − p`;
the maximum is `q − p` if `sign x_p · sign x_q = (−1)^(q−p)` and `q − p − 1` otherwise, and the
second case is exactly a sign change of `x̄` between `p` and `q`, since
`sign x̄_p · sign x̄_q = (−1)^(q−p) sign x_p · sign x_q`. So every block contributes its number of
pairs to `S⁺(x) + S⁻(x̄)`, and the total is `n`.

### 3.2 Gantmacher–Krein: total positivity and `S⁺`

If `A` is totally positive and `x ≠ 0`, `S⁺(A x) ≤ S⁻(x)` (`maxSignVariations_mulVec_le`).

**Checks.**
- `x ≠ 0` is needed: `S⁺(A 0) = S⁺(0) = n − 1 > 0 = S⁻(0)` for `n ≥ 2`.
- Total nonnegativity does not suffice: `A = 1`, `x = (1, 0, 1)`: `S⁺(x) = 2 > 0 = S⁻(x)`.
- For the Vandermonde matrix of 2.1's Check and all `124` nonzero `x` with entries in
  `{−2, …, 2}`, the inequality holds.

*Needs:* the definition of `IsTotallyPos`; Mathlib `Matrix.det_succ_column` (Laplace expansion)
and the multilinearity of the determinant.

Source: Choudhury, Theorem 4.1 (Pinkus, Theorem 3.3; Gantmacher–Krein 1950). Route: `A` is
invertible (its determinant is a minor), so `A x ≠ 0`. Suppose `S⁺(A x) ≥ r + 1` with
`r = S⁻(x)`. Split the positions of the nonzero entries of `x` into `r + 1` consecutive blocks
`B₀, …, B_r` on which `x` has constant sign, alternating from block to block, and write
`A x = Σⱼ yⱼ` with `yⱼ = Σ_{c ∈ Bⱼ} x_c A_{·c}`. Fill the zeros of `A x` to realize `S⁺(A x)`;
the filled vector has at least `r + 2` maximal runs of constant sign. Choose rows
`i₀ < ⋯ < i_{r+1}` in `r + 2` consecutive runs, taking a row where `A x` is nonzero whenever the
run has one; since `A x ≠ 0`, the runs can be chosen so that at least one chosen entry is nonzero.
The `(r + 2) × (r + 2)` matrix with columns `A x, y₀, …, y_r` restricted to these rows has
determinant `0`, its first column being the sum of the others. Expanding along the first column
gives `Σ_t (−1)^t (A x)_{i_t} D_t`, where `D_t` is the determinant of the `yⱼ` on the other rows.
By multilinearity `D_t = Σ_c x_{c₀} ⋯ x_{c_r} det A[rows without i_t | c₀ < ⋯ < c_r]` over
`cⱼ ∈ Bⱼ`; every product `x_{c₀} ⋯ x_{c_r}` has the same sign `ε` and every minor is positive, so
every `D_t` has sign `ε`. The numbers `(−1)^t (A x)_{i_t}` are all `≥ 0` or all `≤ 0`, and one is
nonzero, so the expansion is nonzero: a contradiction.

### 3.3 Schoenberg: total nonnegativity diminishes variation

If `A` is totally nonnegative, `S⁻(A x) ≤ S⁻(x)` for every `x` (`signVariations_mulVec_le`).

**Checks.**
- `A = [[1, 0], [0, −1]]` (not totally nonnegative), `x = (1, 1)`: `S⁻(A x) = 1 > 0 = S⁻(x)`.
- For `A = [[1, 1, 0], [1, 2, 1], [0, 1, 2]]` (the matrix of 4.1's Check) and for the singular
  `3 × 3` matrix of ones, and all `x` with entries in `{−2, …, 2}`, the inequality holds.

*Needs:* 2.3, 3.2.

Source: Choudhury, Theorem 4.2 (Pinkus, Theorem 3.4; Schoenberg 1930). Route: by 2.3 take totally
positive `Aₖ → A`. By 3.2, `S⁻(Aₖ x) ≤ S⁺(Aₖ x) ≤ S⁻(x)` for `x ≠ 0`; since `Aₖ x → A x`, every
nonzero entry of `A x` eventually has the sign of the corresponding entry of `Aₖ x`, so
`S⁻(A x) ≤ S⁻(Aₖ x)` for large `k`. For `x = 0` both sides are `0`.

### Examples

- `S⁻((1, 0, 1, −1)) = 1` and `S⁺((1, 0, 1, −1)) = 3`, by the filling `(1, −1, 1, −1)`.

### Dependencies

3.1 is proved here; 3.2 uses the positivity of minors; 3.3 uses 2.3 and 3.2. Mathlib:
`List.signVariations`, `Matrix.mulVec`, `Matrix.det_succ_column`.

## Layer 4: partial Laplace expansions

### 4.1 Alternation of partial Laplace sums

If `A : Matrix (Fin n) (Fin n) ℝ` is totally nonnegative, then for every row `i` and every `l`,
`(−1)^(i+1+l) (Σ_{k<l} a_{ik} (adj A)_{ki} − [i < l] det A) ≥ 0`
(`partialLaplace_alternating`; indices from `0`, `adj A` is Mathlib's `Matrix.adjugate`, so
`(adj A)_{ki} = (−1)^(i+k)` times the minor without row `i` and column `k`). For `i = 0` this is
the Gantmacher–Krein inequality: the partial sums of the first-row expansion are `≥ det A` for an
odd number of terms and `≤ det A` for an even number.

**Checks.**
- `A = [[1, 1, 0], [1, 2, 1], [0, 1, 2]]` is totally nonnegative with `det A = 1`. Row `0`: partial
  sums `3, 1, 1` for `l = 1, 2, 3`, so the values are `2, 0, 0`. Row `1`: partial sums `−2, 2, 1`,
  values `2, 1, 0`. Row `2`: partial sums `0, −1, 1`, values `0, 1, 0`.
- The variant with sign `(−1)^l` (independent of `i`) fails for this `A` at row `0`, `l = 1`
  (value `−2`).
- Total nonnegativity is needed: `[[1, 2, 0], [0, 1, 2], [3, 0, 1]]` (determinant `13`) gives
  `−12` at row `0`, `l = 1`.
- All `2210` totally nonnegative `3 × 3` matrices with entries in `{0, 1, 2}` satisfy the
  inequality for every row and every `l ≤ 4`; for `l ≥ n` the bracket is `0`.

*Needs:* the Desnanot–Jacobi identity (as in 1.1); Mathlib `Matrix.adjugate`,
`Matrix.mul_adjugate`, `Matrix.det_succ_row`.

Source: Fallat–Vishwakarma, Theorem A (1), which contains the Gantmacher–Krein inequality quoted
in their §2, with the proof in their section on additive inequalities. Route: for `l ≥ n` the
bracket is `Σ_k a_{ik} (adj A)_{ki} − det A = 0` by `Matrix.mul_adjugate`, and for `l = 0` it is
`0`. Reversing the order of rows and columns preserves total nonnegativity and, since the full
row sum vanishes, exchanges the cases `l ≤ i` and `l > i`; so it suffices to treat `1 ≤ l ≤ i`
(indices from `0`), where the bracket is the partial sum itself. That partial sum is
`det B`, where `B` is `A` with the entries of row `i` in columns `≥ l` replaced by `0` (Laplace
expansion of `det B` along row `i`). One shows `(−1)^(i+1+l) det B ≥ 0` for `1 ≤ l ≤ i` by
induction on `n`: if all minors `Δ^{i,k}`, `k < l`, vanish there is nothing to prove. Otherwise
pick `k₁ < l` with `Δ^{i,k₁} > 0`, let `k₀ = n − 1` (the last column, `≥ l`), and expand
`Δ^{i,k₁}` along column `k₀` to find a row `i₀ ≠ i` whose minor `Δ^{i i₀, k₁ k₀}` of `A` is
positive. The Desnanot–Jacobi identity for `B` with rows `i, i₀` and columns `k₁ < k₀` gives
`det B · Δ^{i i₀, k₁ k₀} = ε (Δ^{i,k₁} · det B^{i₀,k₀} − Δ^{i,k₀} · det B^{i₀,k₁})` with
`ε = 1` if `i < i₀` and `ε = −1` if `i₀ < i`; the minors of `B` without row `i` are those of
`A`, and `B^{i₀,k}` (row `i₀` and column `k` deleted) is a matrix of the same kind of order
`n − 1`, whose truncated row has `l` (for `k = k₀`) or `l − 1` (for `k = k₁`) kept entries and
index `i` or `i − 1`. Applying the statement in order `n − 1` to these two matrices (when the kept
count exceeds the row index by one, the sign there is `+` and the bracket gives
`det ≥ det A' ≥ 0`), both terms of the right side, multiplied by `(−1)^(i+1+l) ε`, are `≥ 0`.

### Examples

- For `n = 2`, row `0`, `l = 1`: the bracket is `a₁₁ a₂₂ − det A = a₁₂ a₂₁` and the sign is
  `(−1)² = 1`, so the inequality says `a₁₂ a₂₁ ≥ 0`.

### Dependencies

4.1 uses no earlier target. Mathlib: `Matrix.adjugate`, `Matrix.mul_adjugate`.

## Scope and ownership

This roadmap owns Fekete's criterion and Cryer's lemma (1.1–1.2), the parametrization of totally
positive matrices along `imaxWord` and its uniqueness (2.1–2.2), Whitney density (2.3), the
Loewner–Whitney factorization (2.4), the Gasca–Peña tests (2.5–2.6), the sign-change
inequalities (3.1–3.3) and the partial Laplace inequalities (4.1), all for real square matrices
indexed by `Fin n`.

Already in the libraries, and therefore not targets: the definition of total nonnegativity, its
passage to submatrices with strictly increasing indices, transposes, conjugate transposes,
nonnegative multiples, nonnegative diagonal matrices, the zero and identity matrices (Mathlib
`Mathlib/LinearAlgebra/Matrix/Determinant/TotallyNonneg.lean`); the sign-variation count of a list
(Mathlib `Mathlib/Data/List/SignVariations.lean`); the expansion of the determinant of a product
through a rectangular middle factor, from which Cauchy–Binet follows (Tau Ceti
`TauCeti/LinearAlgebra/Matrix/Divisibility.lean`).

Statements of other roadmaps that border this one: ClusterAlgebras treats total positivity in
reductive groups through double Bruhat cells and their factorization charts; this roadmap stays
with matrices and states no cluster structure. EigenvalueAndSingularValueInequalities treats the
Hadamard, Fischer and Koteljanskii inequalities for positive semidefinite matrices. StochasticOrders
lists variation diminishing and totally positive kernels among the topics outside its scope;
Layer 3 is the matrix form.

Outside the scope: rectangular matrices; the Fischer, Hadamard and Koteljanskii inequalities for
totally nonnegative matrices; Pólya frequency sequences and the Aissen–Schoenberg–Whitney–Edrei
theorem; oscillatory matrices and the Gantmacher–Krein spectral theory (simple positive
eigenvalues, sign changes of eigenvectors); totally positive kernels; the converse
characterizations of total positivity and nonnegativity by the variation-diminishing property
with sign conditions; total positivity in other Lie groups.

**Prior formalization.** Several public Lean developments prove statements near this roadmap; an
implementer may reuse or adapt them. None states with a proof 1.1 in its two-sided form, 1.2, the
parametrization 2.1–2.2 for bidiagonal products, the density 2.3, the factorization 2.4, the tests
2.5–2.6, Layer 3 or Layer 4.

- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta Platforms; Apache-2.0, with a
  notice in `LICENSE` restricting use for training machine-learning models; read at commit
  7bd5b95). `MathlibExt/LinearAlgebra/Matrix/NonnegativeMinors.lean` defines
  `Matrix.HasNonnegativeMinors` for real rectangular matrices on linearly ordered index types and
  proves it equal to Mathlib's notion on square ones; `PositiveMinors.lean` defines
  `Matrix.HasPositiveMinors`. `PlanarNetworkTotalPositivity.lean` proves, from a weighted
  Lindström–Gessel–Viennot lemma, that the weight matrix of a network with nonnegative weights and
  the noncrossing property is totally nonnegative (`planarNetwork_isTotallyNonneg`) and, with
  positive weights and total connectivity, has positive minors
  (`planarNetwork_hasPositiveMinors`): these are the network form of the easy direction of 2.1,
  which still needs the network of the word `imaxWord` built, its weight matrix identified with
  `imaxProduct` and its total connectivity checked.
  `WantedExt/LinearAlgebra/TotallyPositiveInitialMinorsWanted.lean` states 2.5 without proof.
  `BellRiordanTotalPositivity.lean` proves that Riordan arrays have nonnegative minors under
  conditions on their generating series.
  `MathlibExt/LinearAlgebra/Matrix/LUDecomposition.lean` proves the existence and uniqueness of
  the `LU` factorization when the leading principal minors are nonzero, usable in 2.6.
- [solved-conjectures](https://github.com/1337isnot1337/solved-conjectures) (MIT; read at commit
  f4dc8be). `lean/Conjectures/WangYangFussNarayanaMatrix.lean` defines `IsStrictlyTotallyPos`,
  which is Mathlib's `Matrix.IsTotallyNonneg` with `<` and so coincides with `IsTotallyPos` here,
  and proves, for real `Fin N` matrices, Cauchy–Binet, the closure of total nonnegativity under
  products (`isTotallyNonneg_mul`), the total nonnegativity of nonnegative lower bidiagonal
  matrices (`lowerBidiag_isTotallyNonneg`) and its closedness under limits
  (`isTotallyNonneg_of_tendsto`); these give the converse of 2.4 and the converse of 2.3, and the
  last two are steps of the routes of 2.3 and 2.6. `WangYangFussNarayanaCriteria.lean` proves, for matrices indexed by `ℕ`, that
  positive minors on consecutive columns and arbitrary rows give strict total positivity
  (`isStrictlyTotallyPos_of_consecutive_cols`), a one-sided variant of 1.1, and that a lower
  triangular matrix with positive minors on initial columns and consecutive rows is totally
  nonnegative (`isTotallyNonneg_of_lowerTriangular_flag_pos`, the triangular test used in the
  route of 2.6). The `VishnyakovaTotalPositivity*`
  files prove that a sequence with totally nonnegative Toeplitz matrix and rational generating
  function has positive poles, the hard direction of the Aissen–Schoenberg–Whitney–Edrei theorem
  in the rational case.
- [lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0; read at commit 6b2b998).
  `LeanPool/BollobasNikiforov/TN/` defines total nonnegativity for rectangular real matrices and
  proves Cauchy–Binet through a middle dimension `3` and the total nonnegativity of
  `X Yᵀ` for three-column totally nonnegative `X, Y`.
- [btp-pbf-verification](https://github.com/ManuelManas/btp-pbf-verification) (M. Mañas; read at
  commit 8a8cfc9), the Lean companion of arXiv:2610.08568, proves existence and stability results
  for positive bidiagonal factorizations of banded semi-infinite matrices (indexed by `ℕ`); it
  states none of the finite-matrix targets here.

The repositories `or4nge19/MCMC`, `or4nge19/SpinGlass`, `or4nge19/NeuralNetworks`,
`leanprover-community/physlib`, `leanprover/cslib`, `bjbraams/lean-CA`, `bjbraams/lean-CKMA`, `bjbraams/lean-NASC`,
`cslib-community/cslib-frontier`, `google-deepmind/formal-conjectures`, `math-proof/lemma` and
`Arthur742Ramos/Math-Formalization` were also read; `lean-NASC` has the Golub–Kahan unitary
bidiagonalization and `cslib-frontier` has totally regular matrices, neither about total
nonnegativity. Nothing in this roadmap is taken from any of them; the definitions here follow
Mathlib's `Matrix.IsTotallyNonneg`.

## Exact supplier contracts

### From Mathlib

- `Matrix.IsTotallyNonneg` (`Mathlib/LinearAlgebra/Matrix/Determinant/TotallyNonneg.lean`;
  `[PartialOrder ι] [CommRing R] [PartialOrder R]`), with `Matrix.IsTotallyNonneg.submatrix`
  (strictly monotone `f g`).
- `Matrix.transvection` (`Mathlib/LinearAlgebra/Matrix/Transvection.lean`;
  `[DecidableEq n] [CommRing R]`): `transvection i j c = 1 + single i j c`.
- `List.signVariations` (`Mathlib/Data/List/SignVariations.lean`; `[Zero α] [LinearOrder α]`) with
  `List.signVariations_cons_cons_of_ne_zero`, `List.signVariations_zero_cons`,
  `List.signVariations_cons_zero_cons`.
- `Matrix.diagonal`, `Matrix.mulVec` (the matrix-vector product `A *ᵥ x`).
- `Matrix.adjugate` and `Matrix.mul_adjugate : A * adjugate A = det A • 1`
  (`Mathlib/LinearAlgebra/Matrix/Adjugate.lean`; `[Fintype n] [DecidableEq n] [CommRing α]`).
- `Matrix.det_succ_column`, `Matrix.det_succ_row`
  (`Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`): Laplace expansion along a column or
  a row of a `Fin (n + 1)` matrix.
- `Matrix.det_mul` (`Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`).

### From Tau Ceti

- `Matrix.det_mul_eq_sum_prod_mul_det_submatrix` (`TauCeti/LinearAlgebra/Matrix/Divisibility.lean`;
  `[Fintype ι] [DecidableEq ι] [Fintype m] [CommRing R]`):
  `(A * B).det = ∑ f : ι → m, (∏ i, A i (f i)) * (B.submatrix f id).det`.

## References

- **FZ.** S. Fomin and A. Zelevinsky, *Total positivity: tests and parametrizations*, Math.
  Intelligencer 22 (2000), no. 1, 23–33; [arXiv:math/9912128](https://arxiv.org/abs/math/9912128).
  Theorems 5, 9, 11, 13, 14, 29, Proposition 10, Corollaries 3, 4 and Lemmas 6, 7, 15 (numbering
  of the arXiv version).
- **C.** P. N. Choudhury, *Characterizing total positivity: single vector tests via linear
  complementarity, sign non-reversal, and variation diminution*, Bull. London Math. Soc. 54
  (2022); [arXiv:2103.05624](https://arxiv.org/abs/2103.05624). Theorems 2.3, 4.1, 4.2, 5.3 and
  Lemma 5.4, which quote Fekete, Schoenberg, Gantmacher–Krein, Whitney and Pinkus.
- **FV.** S. M. Fallat and P. K. Vishwakarma, *Inequalities for totally nonnegative matrices:
  Gantmacher–Krein, Karlin, and Laplace*, [arXiv:2305.16485](https://arxiv.org/abs/2305.16485).
  Theorem A and Theorem 3.1.
- A. Pinkus, *Totally Positive Matrices*, Cambridge Tracts in Mathematics 181, Cambridge
  University Press, 2010: Theorems 3.3 and 3.4, cited through Choudhury.
