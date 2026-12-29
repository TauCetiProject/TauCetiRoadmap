# Roadmap: generalized inverses of matrices

**Summary.** A generalized inverse of a rectangular matrix `A` is a matrix `X` satisfying some of
Penrose's four equations

```
(1) A X A = A    (2) X A X = X    (3) (A X)ᴴ = A X    (4) (X A)ᴴ = X A
```

and, for square `A`, `(5) A X = X A`. A `{1, 2}`-inverse solves (1) and (2), and so on; the
Moore–Penrose inverse solves all four. This roadmap states the classical theory of these
inverses for matrices, with proof routes written out in full, over any field or ring for (1),
(2) and (5), over a star-ordered field (such as `ℚ`, `ℝ`, `ℂ`) for the Moore–Penrose inverse,
and over `ℝ` or `ℂ` where norms enter.

Layer 1 works over a field. Every matrix has a `{1, 2}`-inverse, and a `{1}`-inverse is a
`{1, 2}`-inverse exactly when it has the rank of `A` (Bjerhammar). Over any ring, Penrose's
theorem decides when `A X B = C` is solvable and describes all its solutions through
`{1}`-inverses of `A` and `B`.

Layer 2 is the Moore–Penrose inverse over a star-ordered field: it exists and is unique
(Penrose), it is given by MacDuffee's formula `Gᴴ (G Gᴴ)⁻¹ (Fᴴ F)⁻¹ Fᴴ` from any full-rank
factorization `A = F G`, and Greville's two range conditions decide when `(A B)⁺ = B⁺ A⁺`.

Layer 3 gives the classes their meaning for Euclidean norms: `{1, 3}`-inverses are exactly the
matrices giving least-squares solutions of `A x = b` for every `b`, `{1, 4}`-inverses those
giving the least-norm solution of every consistent system, and the Moore–Penrose inverse gives
the least-squares solution of least norm.

Layer 4 returns to square matrices over a field. A group inverse (equations (1), (2), (5))
exists exactly when `rank A² = rank A` and is then unique; for a full-rank factorization
`A = F G` it exists exactly when `G F` is invertible, and equals `F (G F)⁻² G` (Cline). Every
square matrix has a Drazin inverse: a polynomial in `A` solving `A^(l+1) X = A^l`, (2) and (5),
which is the only solution of these equations for every `l` at least the index of `A`, while for
smaller `l` they have no solution.

Layer 5 is about limits. Along any filter, if `A_i → A`, then the
Moore–Penrose inverses converge to that of `A` exactly when eventually `rank A_i = rank A`. The
Tikhonov approximants `(Aᴴ A + t I)⁻¹ Aᴴ` converge to `A⁺` as `t → 0` in the punctured scalar
field, and for real `t > 0` their error in the spectral norm is at most `t ‖A⁺‖³`.

Tau Ceti has the Moore–Penrose inverse of a linear map between finite-dimensional inner product
spaces over `ℝ` or `ℂ`, with a bridge from the four matrix equations; this roadmap works with
matrices over the more general fields the algebra allows. It also restates, for Tau Ceti,
results that the PaperLib library of Google DeepMind's formal-papers project has proved in Lean
(Scope and ownership).

Two roadmaps on main have a use for these statements. The route of
LowRankRandomizedAndTensorApproximation 2.3 takes `Γ† = Γᵀ (Γ Γᵀ)⁻¹` for a Gaussian matrix `Γ` of
full row rank, and its route of 2.4 applies its bound 2.1 with `R = Ω₁† V₁ᵀ`, which needs
`Ω₁ Ω₁† = 1` for `Ω₁` of full row rank; both facts are 2.2 with `F = 1`, read through the
Conventions.
SchurComplementsAndInertia Layer 3 states its theorems for a given `G` with `A G A = A`; 1.1
provides such a `G` for every matrix over a field.

## Conventions

- Matrices are Mathlib's `Matrix m n R` with finite index types `m`, `n`; nothing requires an
  index type to be nonempty, and a matrix with an empty index type is the unique such matrix.
  `Aᴴ` is the conjugate transpose and `rank` is `Matrix.rank`.
- The Penrose classes are written as the equations they satisfy; only the Moore–Penrose class
  has a name, `IsMoorePenroseInverse A X`, a structure with the four fields `A * X * A = A`,
  `X * A * X = X`, `(A * X).IsHermitian` and `(X * A).IsHermitian`, stated over any semiring
  with a star. No pseudo-inverse function is defined: statements quantify over a matrix that
  satisfies the equations, and 2.1 says that it exists and is unique.
- A star-ordered field is `[Field K] [StarRing K] [PartialOrder K] [StarOrderedRing K]`. The
  instances are `ℚ` and `ℝ` with their orders, and every `RCLike` field with the order of the
  scope `ComplexOrder` (Mathlib `RCLike.toStarOrderedRing`). Over a star-ordered field,
  `rank (Aᴴ A) = rank A` (Mathlib `Matrix.rank_conjTranspose_mul_self`), and `Mᴴ M = 0` forces
  `M = 0`.
- Over an `RCLike` field `𝕜`, vectors are elements of `EuclideanSpace 𝕜 m` and a matrix acts
  through `Matrix.toEuclideanLin` (which needs `DecidableEq` on the column index). By Tau Ceti
  `Matrix.isMoorePenroseInverse_toEuclideanLin_of_penrose` and
  `LinearMap.IsMoorePenroseInverse.unique`, if `IsMoorePenroseInverse A X` then
  `toEuclideanLin X` is Tau Ceti's `(toEuclideanLin A).moorePenroseInverse`; for indices
  `Fin k`, `Fin l` it is the matrix `pinv A` of the roadmap LowRankRandomizedAndTensorApproximation
  2.3.
- The operator norm of a matrix is the `L²` operator norm of the scope
  `Matrix.Norms.L2Operator` (the spectral norm), used in 5.2; in 5.1 the topology on matrices
  is the product topology, which every norm induces.
- The index of a square matrix `A` over a field is the least `k ≥ 0` with
  `rank A^k = rank A^(k+1)` (`index`, Layer 4). It is `0` exactly for invertible `A` (and for
  the empty matrix). Ben-Israel and Greville take the least positive such `k`; the two agree
  except at invertible matrices, where theirs is `1`.

## Layer 1: generalized inverses over a field or a ring

### 1.1 Reflexive generalized inverses and Bjerhammar's rank test

- **Existence and the rank test** (`exists_reflexive_and_rank_test`): every `A : Matrix m n K`
  over a field has a `{1, 2}`-inverse; and if `A X A = A`, then `X A X = X` exactly when
  `rank X = rank A`.

Ben-Israel–Greville, Ch. 1 §4, Lemma 3 and Theorem 2 (Bjerhammar), p. 45; the existence of a
`{1}`-inverse is their Theorem 1, p. 41, through the Hermite normal form. Proved here, by the
route below.

*Proof route.* Let `r = rank A`. Tau Ceti `Matrix.exists_eq_mul_fin_rank` gives
`A = L R` with `L : Matrix m (Fin r) K` and `R : Matrix (Fin r) n K`; since
`r ≤ min (rank L) (rank R)` (Mathlib `Matrix.rank_mul_le`) and both ranks are at most `r`, both
are `r`. By Tau Ceti `Matrix.rank_eq_card_iff_mulVec_injective`, `L.mulVec` is injective, and so is
`Rᵀ.mulVec` (`Matrix.rank_transpose`); Mathlib `LinearMap.exists_leftInverse_of_injective` gives
matrices `L'` with `L' L = 1` and `R'` with `R R' = 1`. Then `X = R' L'` satisfies
`A X A = L R R' L' L R = L R = A` and `X A X = R' L' L R R' L' = X`. (If `r = 0` then `A = 0` and
`X = 0`.)
For the rank test: if `X A X = X` then `rank X ≤ rank A` and `rank A ≤ rank X` by
`Matrix.rank_mul_le` applied to `X = X A X` and `A = A X A`. Conversely, `rank (X A) = rank A`
from `A = A X A`, so the column space of `X A`, contained in that of `X`, has the dimension of
the column space of `X` when `rank X = rank A`, and the two are equal. Hence `X = X A Y` for some
`Y` (column by column). Multiplying by `A` on the left, `A X = A X A Y = A Y`, and therefore
`X A X = X A Y = X`.

*Needs:* Tau Ceti `Matrix.exists_eq_mul_fin_rank`, `Matrix.rank_eq_card_iff_mulVec_injective`;
Mathlib `Matrix.rank_mul_le`, `Matrix.rank_transpose`,
`LinearMap.exists_leftInverse_of_injective`, `Submodule.eq_of_le_of_finrank_eq`.

**Checks.**

- `A = 0`: every `X` satisfies (1), the only one of rank `0` is `X = 0`, and `X A X = 0`, so
  (2) holds exactly for `X = 0`.
- `A = [1 0]` and `X = [1; c]` satisfy (1) for every `c`, with `rank X = 1 = rank A` and
  `X A X = X`; `A = [1 0; 0 0]`, `X = [1 0; 0 1]` satisfies (1) but not (2), and has rank `2`.
- For any `{1}`-inverses `Y`, `Z` of `A`, the product `Y A Z` is a `{1, 2}`-inverse
  (Ben-Israel–Greville, Ch. 1, Lemma 3).

### 1.2 Penrose's theorem on `A X B = C`

- **Solvability and the general solution** (`solvable_iff_and_general_solution`): over any ring
  `R`, let `A G A = A` and `B H B = B`. Then `A X B = C` has a solution exactly when
  `A G C H B = C`, and its solutions are then exactly the matrices
  `G C H + Y − G A Y B H` with `Y` arbitrary.

Penrose 1955, Theorem 2, p. 409 (stated there with the Moore–Penrose inverses; the proof uses only
equation (1)); Ben-Israel–Greville, Ch. 2 §1, Theorem 1, p. 52, with `{1}`-inverses.

*Proof route.* If `A X B = C`, then `C = A X B = A G A X B H B = A G C H B`. Conversely, if
`A G C H B = C`, every matrix `X = G C H + Y − G A Y B H` solves the equation, since
`A X B = A G C H B + A Y B − A G A Y B H B = C + A Y B − A Y B`. Every solution `X` has this form
with `Y = X`: `G C H + X − G A X B H = G C H + X − G C H = X`. Only associativity and
distributivity are used, so any ring works.

*Needs:* nothing beyond `Matrix` arithmetic.

**Checks.**

- `B = 1`, `H = 1`: `A X = C` is solvable exactly when `A G C = C`, with solutions
  `G C + (1 − G A) Y`.
- `A = 0`: the equation is solvable exactly when `C = 0`, and then every `X` solves it; the
  formula gives `G C H + Y − 0 = Y`.
- Over `ℚ`, `A = [1 1]`, `B = 1`, `C = [2]`, `G = [1; 0]`: `A G C = C`, and the solutions are
  `[2 − y; y]`, the formula giving `[2; 0] + Y − [y₁ + y₂; 0]`.

### Examples

- Integer matrices of sizes up to `3 × 3` and ranks `0` to `3`, with `{1}`-inverses
  `G + Z − G A Z A G` built from random `Z`: the rank test and the solvability criterion agree
  with exact linear algebra over `ℚ`, and every solution of `A X B = C` is reproduced by the
  formula with `Y = X`.

### Dependencies

Tau Ceti `Matrix.exists_eq_mul_fin_rank`, `Matrix.rank_eq_card_iff_mulVec_injective`; Mathlib
rank theory (`Matrix.rank`, `Matrix.rank_mul_le`).

## Layer 2: the Moore–Penrose inverse over a star-ordered field

### 2.1 Existence and uniqueness

- **Penrose's theorem** (`existsUnique_isMoorePenroseInverse`): over a star-ordered field, every
  `A : Matrix m n K` has exactly one Moore–Penrose inverse.

Penrose 1955, Theorem 1, pp. 406–407 (over `ℂ`; the proof uses only that `Aᴴ A = 0` forces
`A = 0` and that powers of `Aᴴ A` are linearly dependent); Ben-Israel–Greville, Ch. 1 §5,
Theorems 3 and 4 (Urquhart), pp. 47–48, and Ch. 1 §6, Theorem 5 (MacDuffee), p. 48. Proved here
through 2.2.

*Proof route.* Existence: let `r = rank A` and `A = L R` through `Fin r` as in 1.1, so that
`rank L = rank R = r`. Then 2.2 applies and gives the Moore–Penrose inverse
`Rᴴ (R Rᴴ)⁻¹ (Lᴴ L)⁻¹ Lᴴ`. Uniqueness uses the four equations only: if `X` and `Y` are
Moore–Penrose inverses of `A`, then
`X = X A X = X (A X)ᴴ = X Xᴴ Aᴴ = X Xᴴ (A Y A)ᴴ = X (A X)ᴴ (A Y)ᴴ = X A X A Y = X A Y`, and
symmetrically `Y = Y A Y = (Y A)ᴴ Y = (A X A)ᴴ Yᴴ Y = (X A)ᴴ (Y A)ᴴ Y = X A Y A Y = X A Y`.

*Needs:* 1.1 (the factorization), 2.2.

**Checks.**

- `A = 0`: the Moore–Penrose inverse is `0`; `A` invertible: it is `A⁻¹`.
- `A = [1 0]`: it is `[1; 0]`; `A = [1 1]`: it is `[1/2; 1/2]`.
- Over `ℂ`, `A = [1 i]`: it is `[1/2; −i/2]`, and `A X = [1]`, `X A = [1/2 i/2; −i/2 1/2]`.
- Empty index types: the unique Moore–Penrose inverse of a `0 × n` matrix is the `n × 0` matrix.

### 2.2 MacDuffee's formula

- **MacDuffee** (`isMoorePenroseInverse_of_eq_mul`): if `A = F G` with `F : Matrix m k K` and
  `G : Matrix k n K` both of rank `card k`, then `Gᴴ (G Gᴴ)⁻¹ (Fᴴ F)⁻¹ Fᴴ` is the Moore–Penrose
  inverse of `A`.

Ben-Israel–Greville, Ch. 1 §6, Theorem 5, p. 48 (over `ℂ`, for `r > 0`). Proved here.

*Proof route.* By Mathlib `Matrix.rank_conjTranspose_mul_self`, `rank (Fᴴ F) = rank F = card k`,
and applied to `Gᴴ` (with Tau Ceti `Matrix.rank_conjTranspose_of_field`),
`rank (G Gᴴ) = card k`; so both `k × k` matrices are invertible (Tau Ceti
`Matrix.rank_eq_card_iff_mulVec_injective`, Mathlib `Matrix.mulVec_injective_iff_isUnit`), and their
inverses are Hermitian. Write `P = (Fᴴ F)⁻¹`, `Q = (G Gᴴ)⁻¹` and `X = Gᴴ Q P Fᴴ`. Then
`A X = F G Gᴴ Q P Fᴴ = F P Fᴴ` and `X A = Gᴴ Q P Fᴴ F G = Gᴴ Q G`, both Hermitian;
`A X A = F P Fᴴ F G = F G = A`; and `X A X = Gᴴ Q G Gᴴ Q P Fᴴ = X`. If `k` is empty, then `A = 0`
and `X = 0`.

*Needs:* Mathlib `Matrix.rank_conjTranspose_mul_self`, `Matrix.mulVec_injective_iff_isUnit`; Tau
Ceti `Matrix.rank_conjTranspose_of_field`, `Matrix.rank_eq_card_iff_mulVec_injective`.

**Checks.**

- `A = [1 1; 1 1] = [1; 1] [1 1]`: the formula gives `[1 1; 1 1] / 4`, which satisfies (1)–(4).
- `F = 1`, `G` of full row rank: the formula is `Gᴴ (G Gᴴ)⁻¹`, the right inverse of least norm.
- The rank hypotheses are needed: over `ℚ`, `F = [1; 1]`, `G = [0 0]` gives `A = 0` with
  `G Gᴴ = 0`, whose inverse is `0` in Mathlib; the formula then gives `0`, which happens to be
  correct, while `F = [1 0]`, `G = [1; 0]` (rank `1 < 2 = card k`) gives `A = [1]` and
  `Fᴴ F = [1 0; 0 0]`, whose Mathlib inverse is `0`, so the formula gives `0 ≠ [1]`.

### 2.3 Greville's reverse-order law

- **Greville** (`eq_mul_iff_of_isMoorePenroseInverse`): with `X`, `Y`, `Z` the Moore–Penrose
  inverses of `A`, `B` and `A B`, the equality `Z = Y X` holds exactly when
  `X A (B Bᴴ Aᴴ) = B Bᴴ Aᴴ` and `B Y (Aᴴ A B) = Aᴴ A B`.

The two conditions say that the column space of `B Bᴴ Aᴴ` lies in that of `Aᴴ` and the column
space of `Aᴴ A B` in that of `B`. Ben-Israel–Greville, Ch. 4, Ex. 22, pp. 160–161, with its
proof. Proved here over a star-ordered field.

*Proof route.* "If": write `(33)` for `B Y Aᴴ A B = Aᴴ A B` and `(34)` for
`X A B Bᴴ Aᴴ = B Bᴴ Aᴴ`. The conjugate transpose of (33) is `Bᴴ Aᴴ A B Y = Bᴴ Aᴴ A`;
multiplying on the right by `X` and on the left by `Zᴴ`, and using `Zᴴ (A B)ᴴ = (A B Z)ᴴ = A B Z`
and `Aᴴ A X = Aᴴ`, gives `A B Y X = A B Z`. Multiplying (34) on the left by `Y` and on the right
by `Zᴴ` gives, in the same way, `Y X A B = Z A B`. So `A B (Y X)` and `(Y X) A B` are Hermitian
and `A B (Y X) A B = A B Z A B = A B`. The identities `Bᴴ Aᴴ = Bᴴ B Y X A Aᴴ` and
`Y X = Y Yᴴ Bᴴ Aᴴ Xᴴ X` (which follow from (1)–(4) for `X` and `Y` and from the two identities
just proved) give `rank (Y X) = rank (Bᴴ Aᴴ) = rank (A B)`, so `Y X` satisfies (2) for `A B` by
1.1, and `Z = Y X` by uniqueness (2.1).
"Only if": from `Z = Y X`, `Bᴴ Aᴴ = Z A B Bᴴ Aᴴ = Y X A B Bᴴ Aᴴ`; multiplying on the left by
`A B Bᴴ B` gives `M (1 − X A) Mᴴ = 0` with `M = A B Bᴴ`. Since `1 − X A` is Hermitian and
idempotent, `N = (1 − X A) Mᴴ` satisfies `Nᴴ N = 0`, so `N = 0`, which is (34). The same
argument with the roles of `A` and `B` exchanged through conjugate transposes gives (33).

*Needs:* 1.1, 2.1; Mathlib `Matrix.conjTranspose_mul_self_eq_zero`, `Matrix.rank_mul_le`; Tau
Ceti `Matrix.rank_conjTranspose_of_field`.

**Checks.**

- `A = [1 0]`, `B = [1; 1]`: `(A B)⁺ = [1]` while `B⁺ A⁺ = [1/2]`; the first condition fails,
  since `X A (B Bᴴ Aᴴ) = [1; 0] ≠ [1; 1] = B Bᴴ Aᴴ`.
- `A = 1` or `B = 1`: both conditions hold, and `Z = Y X` holds.
- `A = 0`: both sides are `0` and both conditions hold.

### Examples

- Over `ℚ` and `ℚ(i)`, matrices of sizes up to `3 × 3` built as products of random integer
  (Gaussian integer) factors: MacDuffee's formula satisfies (1)–(4) at every factorization of full
  rank, and Greville's conditions hold exactly when `(A B)⁺ = B⁺ A⁺`, in exact arithmetic.

### Dependencies

1.1; Mathlib `Matrix.rank_conjTranspose_mul_self`, `Matrix.conjTranspose_mul_self_eq_zero`,
`Matrix.mulVec_injective_iff_isUnit`; Tau Ceti `Matrix.rank_conjTranspose_of_field`,
`Matrix.rank_eq_card_iff_mulVec_injective`.

## Layer 3: least squares and minimum norm

Throughout, `𝕜` is `RCLike`, `A : Matrix m n 𝕜` and `X : Matrix n m 𝕜`, and `A'`, `X'` stand
for `toEuclideanLin A`, `toEuclideanLin X`. A Hermitian idempotent matrix `P` gives an
orthogonal decomposition `v = P v + (1 − P) v`, so `‖v‖² = ‖P v‖² + ‖(1 − P) v‖²` (Mathlib
`norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero` with
`Matrix.toEuclideanLin_conjTranspose_eq_adjoint`). Under (1), `A X` and `X A` are idempotent.

### 3.1 Least-squares inverses

- **`{1, 3}` is least squares** (`forall_norm_sub_le_iff`): `‖A'(X' b) − b‖ ≤ ‖A' x − b‖` for
  all `b` and `x` exactly when `A X A = A` and `A X` is Hermitian.

Ben-Israel–Greville, Ch. 3 §1, Theorem 1, p. 104. Proved here, by the route below.

*Proof route.* "If": `P = A X` is Hermitian and idempotent with `P A = A`, so `(1 − P) b` is
orthogonal to the range of `A'`. Since `A' x − b = A'(x − X' b) − (1 − P) b`,
`‖A' x − b‖² = ‖A'(x − X' b)‖² + ‖(1 − P) b‖² ≥ ‖A'(X' b) − b‖²`. "Only if": let `Y` be the
Moore–Penrose inverse of `A` (2.1, with the order of `ComplexOrder`). By "if" for `Y`,
`‖A' x − b‖² = ‖A'(x − Y' b)‖² + ‖A'(Y' b) − b‖²` for every `x`; at `x = X' b` the hypothesis
gives `‖A'(X' b) − b‖ ≤ ‖A'(Y' b) − b‖`, so `A'(X' b − Y' b) = 0`. Hence `A X = A Y` (because
`toEuclideanLin` is injective), which gives `A X A = A Y A = A` and `A X = A Y` Hermitian.

*Needs:* 2.1; Mathlib `Matrix.toEuclideanLin_conjTranspose_eq_adjoint`,
`norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero`.

**Checks.**

- `A = 0`: the left side holds for every `X` (both norms are `‖b‖`), and so does the right side.
- `A = [1; 0]` (`2 × 1`): `X = [1 c]` satisfies (1) for every `c`, but `A X = [1 c; 0 0]` is
  Hermitian only for `c = 0`; for `c = 1` and `b = (0, 1)`, `‖A'(X' b) − b‖ = √2 > 1 = ‖A' 0 − b‖`.
- `A` invertible: both sides say `X = A⁻¹`.

### 3.2 Minimum-norm inverses

- **`{1, 4}` is minimum norm** (`forall_norm_le_of_apply_eq_iff`): for every consistent right
  side `b = A' x`, `X' b` solves `A' y = b` and has the least norm among its solutions, exactly
  when `A X A = A` and `X A` is Hermitian.

Ben-Israel–Greville, Ch. 3 §2, Lemma 1, Corollary 2 and Theorem 2, pp. 108–109. Proved here.

*Proof route.* "If": `Q = X A` is Hermitian and idempotent. If `A' y = A' x`, then
`X'(A' x) = Q y`, and `‖y‖² = ‖Q y‖² + ‖(1 − Q) y‖² ≥ ‖X'(A' x)‖²`; and
`A'(X'(A' x)) = A' x` by (1). "Only if": the first clause for all `x` gives `A X A = A`. Let `Y`
be the Moore–Penrose inverse (2.1). For every solution `y` of `A' y = A' x`, "if" for `Y` gives
`‖y‖² = ‖Y'(A' x)‖² + ‖y − Y'(A' x)‖²`, so a solution of norm at most `‖Y'(A' x)‖` equals
`Y'(A' x)`. The hypothesis, at `y = Y'(A' x)`, makes `X'(A' x)` such a solution, so
`X A = Y A`, which is Hermitian.

*Needs:* 2.1; the same Mathlib facts as 3.1.

**Checks.**

- `A = [1 0]` (`1 × 2`): `X = [1; c]` satisfies (1); `X A = [1 0; c 0]` is Hermitian only for
  `c = 0`, and for `c = 1`, `x = (1, 0)`, the solution `X'(A' x) = (1, 1)` has norm `√2 > 1`.
- `A = 0`: both sides hold for every `X` (the only consistent right side is `0`, and
  `X' 0 = 0`).

### 3.3 The minimum-norm least-squares solution

- **Penrose's characterization** (`isMoorePenroseInverse_iff_forall`): `X` is the Moore–Penrose
  inverse of `A` exactly when, for every `b`, `X' b` is a least-squares solution of `A' x = b`
  and has the least norm among all least-squares solutions.

Penrose 1956 (as cited by Ben-Israel–Greville); Ben-Israel–Greville, Ch. 3 §2, Corollary 3,
p. 109, with its proof through Ch. 1, Theorem 4 (Urquhart). Proved here.

*Proof route.* "Only if": `X' b` is least squares by 3.1. If `x` is another least-squares
solution, the decomposition in the proof of 3.1 gives `A' x = A'(X' b)`; then
`‖x‖² = ‖(X A)' x‖² + ‖x − (X A)' x‖²` with `(X A)' x = X'(A'(X' b)) = X' b`, so
`‖X' b‖ ≤ ‖x‖`. "If": by the first clause and 3.1, `A X A = A`. Let `Y` be the Moore–Penrose
inverse; by "only if" and the same decomposition, a least-squares solution of norm at most
`‖Y' b‖` equals `Y' b`. Applying the hypothesis at `x = Y' b` shows that `X' b` is one, so
`X' b = Y' b` for every `b`, and `X = Y`.

*Needs:* 2.1, 3.1.

**Checks.**

- `A = 0`: the least-squares solutions are all `x`, the least norm is `0`, and the Moore–Penrose
  inverse is `0`.
- `A = [1 1]`, `b = (2)`: the least-squares solutions are `(2 − y, y)`, the shortest is `(1, 1)`,
  and `X = [1/2; 1/2]`.

### Examples

- Real and complex matrices of sizes up to `4 × 4` and every rank: a `{1, 3}`-inverse
  `A⁺ + (1 − A⁺ A) Z` beats every trial `x` in `‖A x − b‖`, and a `{1, 4}`-inverse
  `A⁺ + Y (1 − A A⁺)` gives a solution no longer than any `x + (1 − A⁺ A) w`, in floating point.

### Dependencies

2.1; Mathlib `Matrix.toEuclideanLin`, `Matrix.toEuclideanLin_conjTranspose_eq_adjoint`,
`norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero`, `RCLike.toStarOrderedRing`.

## Layer 4: group and Drazin inverses

`A` is a square matrix over a field `K`. The facts on ranks of powers used below: `rank A^k` is
non-increasing in `k`, and if `rank A^k = rank A^(k+1)` then the column spaces of `A^k` and
`A^(k+1)` coincide, so those of `A^(k+1) = A A^k` and `A^(k+2)` coincide, and the ranks stay
equal from `k` on. Hence `index A ≤ l` exactly when `rank A^l = rank A^(l+1)`, and the column
spaces of all `A^l` with `l ≥ index A` coincide. The set in the definition of `index` is
nonempty, because a non-increasing sequence of natural numbers is eventually constant.

Two rank facts on group inverses and full-rank factorizations are used in 4.1 and 4.2. First, if
`A X A = A` and `A X = X A`, then `A = A X A = X A A`, so `rank A ≤ rank A² ≤ rank A` (Mathlib
`Matrix.rank_mul_le`) and `rank A² = rank A`. Second, let `F : Matrix n k K` and
`G : Matrix k n K` both have rank `card k`. As in the route of 1.1 (Tau Ceti
`Matrix.rank_eq_card_iff_mulVec_injective`, Mathlib `Matrix.rank_transpose` and
`LinearMap.exists_leftInverse_of_injective`), there are `F'` with `F' F = 1` and `G'` with
`G G' = 1`. Then `rank (F M G) = rank M` for every `M : Matrix k k K`, because
`M = F' (F M G) G'` and `Matrix.rank_mul_le` bounds each rank by the other. With `A = F G`, this
gives `rank A = rank 1 = card k` and `rank A² = rank (F (G F) G) = rank (G F)`.

### 4.1 The group inverse

- **Existence and uniqueness** (`exists_groupInverse_iff_and_unique`): `A` has a matrix `X` with
  `A X A = A`, `X A X = X` and `A X = X A` exactly when `rank A² = rank A`, and there is at most
  one such `X`.

Ben-Israel–Greville, Ch. 4 §4, Theorem 2, p. 156 (its proof refers to Ch. 2 §6, outside this
roadmap); proved here through Cline's theorem 4.2, with the uniqueness argument of
Ben-Israel–Greville, Ch. 4 §6, proof of Theorem 7, p. 164.

*Proof route.* If such `X` exists, `rank A² = rank A` by the first rank fact at the head of the
layer. Conversely let `A = L R` through `Fin r` with `r = rank A` (1.1), so that `L` and `R` both
have rank `r`. By the second rank fact at the head of the layer, `rank A² = rank (R L)`, so
`rank A² = rank A` makes the `r × r` matrix `R L` invertible, and 4.2 provides `X`. Uniqueness:
for two solutions `X`, `Y`, the matrices `E = A X = X A` and `F = A Y = Y A` satisfy
`E = A X = A Y A X = F E` and `F = Y A = Y A X A = F E`, so `E = F`; then
`X = X A X = E X = F X = Y A X = Y E = Y F = Y A Y = Y`.

*Needs:* 1.1, 4.2, the rank facts at the head of the layer.

**Checks.**

- `A = [0 1; 0 0]`: `rank A² = 0 < 1`, and no group inverse exists.
- `A = [1 1; 0 0]`: `rank A² = 1 = rank A`; the group inverse is `A` itself (`A² = A`).
- `A = 0` and `A` invertible: the group inverse is `0`, respectively `A⁻¹`.

### 4.2 Cline's formula

- **Cline** (`exists_groupInverse_iff_isUnit_and_eq`): if `A = F G` with `F : Matrix n k K` and
  `G : Matrix k n K` of rank `card k`, then `A` has a group inverse exactly when `G F` is
  invertible, and then `F (G F)⁻² G` satisfies `A X A = A`, `X A X = X` and `A X = X A`.

Ben-Israel–Greville, Ch. 4 §4, Theorem 3 (Cline), p. 157, with its proof. Proved here.

*Proof route.* By the second rank fact at the head of the layer, `rank A = card k` and
`rank A² = rank (G F)`. If a group inverse exists, `rank A² = rank A` by the first rank fact
there, so the `k × k` matrix `G F` has rank `card k` and is invertible. If `G F` is
invertible, put `X = F (G F)⁻² G`: then `A X = F G F (G F)⁻² G = F (G F)⁻¹ G`,
`X A = F (G F)⁻² G F G = F (G F)⁻¹ G`, `A X A = F (G F)⁻¹ G F G = F G = A` and
`X A X = F (G F)⁻¹ G F (G F)⁻² G = X`.

*Needs:* the rank facts at the head of the layer; Mathlib `Matrix.isUnit_iff_isUnit_det`.

**Checks.**

- `A = [1 1; 0 0] = [1; 0] [1 1]`: `G F = [1]`, and `F (G F)⁻² G = A`.
- `A = [0 1; 0 0] = [1; 0] [0 1]`: `G F = [0]`, not invertible, and no group inverse exists.
- `k` empty: `A = 0`, `G F` is the invertible empty matrix and the formula gives `0`.

### 4.3 The Drazin inverse

- **Drazin** (`exists_drazinInverse`): there is a matrix `X`, a polynomial in `A`, such that for
  every `l ≥ 0` the matrices `Y` with `A^(l+1) Y = A^l`, `Y A Y = Y` and `A Y = Y A` are exactly
  `Y = X` when `index A ≤ l`, and none when `l < index A`.

Ben-Israel–Greville, Ch. 4 §2, Definition 1, Lemma 1 and Theorem 1, pp. 153–155 (the device
`m(λ) = c λ^ℓ (1 − λ q(λ))` of their (13)–(14), credited there to Hestenes), and Ch. 4 §6,
Lemma 5 and Theorem 7, p. 164. The minimal polynomial there is replaced by the
characteristic polynomial, as Penrose 1955, p. 408, allows for the polynomial in `Aᴴ A` of his
existence proof. Proved here.

*Proof route.* Write the characteristic polynomial as `X^ℓ p` with `p(0) ≠ 0` (Mathlib
`Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd` at `0`; it is monic, hence nonzero),
and `p = c (1 − X q)` with `c = p(0)`. Cayley–Hamilton (Mathlib `Matrix.aeval_self_charpoly`)
gives `A^ℓ p(A) = 0`, that is `A^(ℓ+1) q(A) = A^ℓ`. Put `b = q(A)`, which commutes with `A`, and
`X = b (A b)^ℓ = A^ℓ q(A)^(ℓ+1)`, a polynomial in `A`. Tau Ceti
`Commute.mul_mul_mul_pow_of_pow_succ_mul_eq`, `Commute.mul_mul_pow_mul_of_pow_succ_mul_eq` and
`Commute.isIdempotentElem_mul_pow_of_pow_succ_mul_eq` give `A X = X A = (A b)^ℓ`, an idempotent;
hence `X A X = b (A b)^(2ℓ) = X` and `A^(ℓ+1) X = A^ℓ (A b)^ℓ = A^ℓ`
(Tau Ceti `TauCeti.pow_mul_mul_pow_of_pow_succ_mul_eq`).
In particular `rank A^ℓ = rank A^(ℓ+1)`, so `index A ≤ ℓ`.
For a given `l`: any solution `Y` gives `A^l = A^(l+1) Y`, so `rank A^l = rank A^(l+1)` and
`index A ≤ l`; this settles `l < index A`. If `index A ≤ l`, `X` is a solution: `E = A X` is
idempotent, commutes with `A` and fixes `A^ℓ` (`E A^ℓ = A^(ℓ+1) X = A^ℓ`); the column space of
`A^l` is that of `A^max(l, ℓ)`, contained in that of `A^ℓ`, so `A^l = A^ℓ Z` for some `Z` and
`A^(l+1) X = A^l E = E A^l = A^l`. Uniqueness: a solution for `l` is one for every larger
exponent, so `X` and `Y` both solve the equations for `L = max(l, ℓ, 1)` (`L ≥ 1` makes
`E^L = E`). With `E = A X`,
`F = A Y`, and using `(A X)^L = A^L X^L`: `E = A^L X^L = A^(L+1) Y X^L = F E` and
`F = Y^L A^L = Y^L A^(L+1) X = F E`, so `E = F`, and `X = Y` as in 4.1.

*Needs:* the rank facts at the head of the layer; Tau Ceti
`Commute.mul_mul_mul_pow_of_pow_succ_mul_eq`, `Commute.mul_mul_pow_mul_of_pow_succ_mul_eq`,
`Commute.isIdempotentElem_mul_pow_of_pow_succ_mul_eq`, `Commute.mul_pow_add_of_pow_succ_mul_eq`,
`TauCeti.pow_mul_mul_pow_of_pow_succ_mul_eq`; Mathlib `Matrix.aeval_self_charpoly`,
`Matrix.charpoly_monic`, `Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd`,
`Polynomial.X_dvd_iff`.

**Checks.**

- `A` invertible: `index A = 0`, `X = A⁻¹`, and for `l = 0` the equations say `A Y = 1`.
- `A = J₃` (the nilpotent Jordan block of size 3): `index A = 3`, `X = 0`, and for `l < 3`
  there is no solution, since `rank J₃^l = 3 − l` decreases.
- `A = [1 1; 0 0]`: `index A = 1` and `X = A`, the group inverse of 4.1; for `l = 0` there is
  no solution.
- `A = 0` (`n ≥ 1`): `index A = 1`, `X = 0`; the empty matrix has index `0`.

### Examples

- Over `ℚ`, the matrices `0`, `1`, `[0 1; 0 0]`, `[1 1; 0 0]`, `J₃`, `[2 1 0; 0 0 1; 0 0 0]` and
  random products and strictly triangular perturbations up to `4 × 4`: the polynomial
  `X = A^ℓ q(A)^(ℓ+1)` satisfies the Drazin equations exactly for the exponents `l ≥ index A`;
  for `l < index A` the ranks of `A^l` and `A^(l+1)` differ; a group inverse exists exactly when
  `rank A² = rank A`; Cline's formula agrees with it at every full-rank factorization.

### Dependencies

1.1; Tau Ceti `TauCeti/Algebra/Ring/SpectralIdempotent.lean`,
`Matrix.rank_eq_card_iff_mulVec_injective`; Mathlib `Matrix.rank_mul_le`, `Matrix.rank_transpose`,
`LinearMap.exists_leftInverse_of_injective`, `Matrix.isUnit_iff_isUnit_det`,
`Matrix.aeval_self_charpoly`, `Matrix.charpoly_monic`,
`Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd`.

## Layer 5: limits

`𝕜` is `RCLike`; matrices carry the topology of `Matrix` (the product topology), and in 5.2
the `L²` operator norm.

### 5.1 Continuity of the Moore–Penrose inverse

- **Rank criterion** (`tendsto_iff_eventually_rank_eq`): along any filter `l`, if `A i → A₀` and
  `X i`, `X₀` are the Moore–Penrose inverses of `A i`, `A₀`, then `X i → X₀` exactly when
  eventually `rank (A i) = rank A₀`.

Ben-Israel–Greville, Ch. 6 §6, pp. 238–240, state the criterion for `A + E_k` with `E_k → 0`;
Penrose 1955, p. 408, remarks that `rank A = trace (A A⁺)` makes the rank continuous where the
inverse is. The proof below is written out here.

*Proof route.* "Only if": `A i X i → A₀ X₀`. Each `A X` is idempotent with `rank (A X) = rank A`
(by (1) and `Matrix.rank_mul_le`), and the trace of an idempotent is its rank (Tau Ceti
`LinearMap.trace_eq_finrank_range_of_isIdempotentElem`, with `LinearMap.trace_eq_matrix_trace`).
So `(rank (A i) : 𝕜) → rank A₀` along `l` by continuity of the trace, and since distinct
natural numbers lie at distance at least `1` in `𝕜`, eventually `rank (A i) = rank A₀`.
"If": let `r = rank A₀`; if `r = 0`, then eventually `A i = 0 = A₀` and `X i = 0 = X₀`.
Otherwise put `H = A₀ᴴ A₀` and `H_i = (A i)ᴴ A i`, positive semidefinite with `H_i → H` and
`rank H_i = rank (A i)` (Mathlib `Matrix.rank_conjTranspose_mul_self`). Ordered decreasingly, the
eigenvalues of `H` are positive in the first `r` places and `0` after (Mathlib
`Matrix.IsHermitian.rank_eq_card_non_zero_eigs`, `Matrix.PosSemidef.eigenvalues_nonneg`); let
`δ` be half the `r`-th one. By Weyl's inequality (Tau Ceti
`Matrix.IsHermitian.abs_eigenvalues₀_sub_le_norm`), eventually the `r`-th eigenvalue of `H_i`
exceeds `δ`, and when also `rank (A i) = r`, the nonzero eigenvalues of `H_i` are its first `r`,
all at least `δ`. For such `i` and every `y`, `z = X i y = (X i A i) z` lies in the column space
of `X i A i = (X i A i)ᴴ`, which is that of `(A i)ᴴ`, hence that of `H_i`, so
`δ ‖z‖² ≤ ⟪H_i z, z⟫ = ‖A i z‖² = ‖(A i X i) y‖² ≤ ‖y‖²`, the last step because `A i X i` is an
orthogonal projection. So eventually `X i` lies in a compact set (entries bounded by
`δ^(−1/2)`). Every cluster point `X'` of `X` along `l` satisfies the four equations for `A₀`,
because they are closed conditions on the pair `(A, X)` and `A i → A₀`; so `X' = X₀` by 2.1,
and `X i → X₀` (Mathlib `IsCompact.tendsto_nhds_of_unique_mapClusterPt`).

*Needs:* 2.1; Tau Ceti `Matrix.IsHermitian.abs_eigenvalues₀_sub_le_norm`,
`LinearMap.trace_eq_finrank_range_of_isIdempotentElem`; Mathlib
`Matrix.rank_conjTranspose_mul_self`, `Matrix.IsHermitian.rank_eq_card_non_zero_eigs`,
`Matrix.PosSemidef.eigenvalues_nonneg`, `Matrix.IsHermitian.eigenvalues₀_antitone`,
`Continuous.matrix_mul`, `Continuous.matrix_trace`,
`IsCompact.tendsto_nhds_of_unique_mapClusterPt`.

**Checks.**

- `A₀ = [1 0; 0 0]`, `A_k = [1 0; 0 1/k]`: `A_k → A₀` with rank `2 ≠ 1`, and
  `A_k⁺ = [1 0; 0 k]` diverges (Ben-Israel–Greville, Ch. 6 §6).
- `A_k = [1 1/k; 0 0]`: rank `1` throughout, and
  `A_k⁺ = [1 0; 1/k 0] / (1 + 1/k²) → A₀⁺ = [1 0; 0 0]` (at `k = 10`, `[100/101 0; 10/101 0]`);
  the entries of `A_k⁺ − A₀⁺` are `−1/(k² + 1)`, `k/(k² + 1)`, `0`, `0`, at most `1/k` in modulus.
- `l = ⊥`: both sides hold. Constant `A i = A₀`: both sides hold.

### 5.2 Tikhonov regularization

- **Limit and rate** (`tendsto_inv_add_smul_mul_and_norm_sub_le`): if `X` is the Moore–Penrose
  inverse of `A`, then `(Aᴴ A + t I)⁻¹ Aᴴ → X` as `t → 0` in `𝕜` with `t ≠ 0`; and for real
  `t > 0`, `‖X − (Aᴴ A + t I)⁻¹ Aᴴ‖ ≤ t ‖X‖³` in the `L²` operator norm.

Ben-Israel–Greville, Ch. 3, Ex. 25 (den Broeder–Charnes) and Ex. 27 (Boyarintsev), pp. 115–116,
with their proofs. Proved here, by the route below.

*Proof route.* Put `H = Aᴴ A`, Hermitian and positive semidefinite. By (1)–(4),
`Aᴴ = (A X A)ᴴ = Aᴴ (A X)ᴴ = Aᴴ A X`, that is `Aᴴ = H X`, and then
`X = X A X = (X A)ᴴ X = Aᴴ Xᴴ X = H X Xᴴ X`.
Whenever `H + t I` is invertible,
`X − (H + t I)⁻¹ Aᴴ = (H + t I)⁻¹ ((H + t I) X − H X) = t (H + t I)⁻¹ X
= t ((H + t I)⁻¹ H) X Xᴴ X`. By the spectral theorem (Mathlib
`Matrix.IsHermitian.spectral_theorem`), `(H + t I)⁻¹ H` is unitarily similar to the diagonal
matrix of `λ_j / (λ_j + t)` over the eigenvalues `λ_j ≥ 0` of `H`. For real `t > 0` each entry
lies in `[0, 1)`, so its operator norm is at most `1`, and Mathlib `Matrix.l2_opNorm_mul` and
`Matrix.l2_opNorm_conjTranspose` give `‖X − (H + t I)⁻¹ Aᴴ‖ ≤ t ‖X‖³`. If `A = 0`, both sides of
the limit are `0`. Otherwise let `σ > 0` be the least positive eigenvalue of `H`; for
`0 < |t| ≤ σ/2`, `H + t I` is invertible and each entry has modulus at most `2`
(`|λ + t| ≥ λ/2` when `λ ≥ σ`; the entry is `0` when `λ = 0`), so the error is at most
`2 |t| ‖X‖³`, which tends to `0`.

*Needs:* Mathlib `Matrix.IsHermitian.spectral_theorem`, `Matrix.PosSemidef.eigenvalues_nonneg`,
`Matrix.posSemidef_conjTranspose_mul_self`, `Matrix.l2_opNorm_mul`,
`Matrix.l2_opNorm_conjTranspose`, `Matrix.l2_opNorm_diagonal`.

**Checks.**

- `A = [1]`: the error is `1 − 1/(1 + t) = t/(1 + t) ≤ t = t ‖X‖³`.
- `A = [s]` with `s > 0`: the error is `t / (s (s² + t))`, at most `t / s³ = t ‖X‖³`, and the
  ratio tends to `1` as `t → 0`, so the constant cannot be lowered.
- `A = 0`: the approximants are `0 = X` for every `t ≠ 0`.
- Real `t < 0` near `0` and complex `t` are allowed in the limit: for `A = [1]`, `1/(1 + t) → 1`.

### Examples

- Real and complex random matrices of sizes up to `4 × 4` and every rank, `t` in
  `{10⁻³, 10⁻¹, 1, 10}`: the error is at most `t ‖A⁺‖³` in the spectral norm; at `t = ±10⁻⁶`,
  `10⁻⁶ i` and `(1 + i) 10⁻⁶` the approximants are within `10⁻³` of `A⁺`, in floating point.
  The identities `A⁺ = Aᴴ A A⁺ (A⁺)ᴴ A⁺` and `Aᴴ A A⁺ = Aᴴ` hold.

### Dependencies

2.1; Tau Ceti `Matrix.IsHermitian.abs_eigenvalues₀_sub_le_norm`,
`LinearMap.trace_eq_finrank_range_of_isIdempotentElem`; Mathlib spectral theory of Hermitian
matrices and the `L²` operator norm.

## Scope and ownership

Tau Ceti owns the Moore–Penrose inverse of a linear map between finite-dimensional inner product
spaces over an `RCLike` field: the predicate `LinearMap.IsMoorePenroseInverse`, its uniqueness,
the construction `LinearMap.moorePenroseInverse` from a singular system, the facts
`(T⁺)⁺ = T` and `(T*)⁺ = (T⁺)*`, and the bridge
`Matrix.isMoorePenroseInverse_toEuclideanLin_of_penrose` from the four matrix equations. This
roadmap does not restate those: its matrix statements hold over every star-ordered field, and
over `RCLike` fields they connect to Tau Ceti's operator through that bridge (Conventions); there
the uniqueness half of 2.1 also follows from `LinearMap.IsMoorePenroseInverse.unique`, so the
content of 2.1 is the matrix existence statement and the star-ordered generality. Tau
Ceti also has the covariance pseudo-inverse of a real positive semidefinite matrix,
`Matrix.covariancePseudoInverse`, with the limit `(C² + ε I)⁻¹ C → C⁺`
(`Matrix.tendsto_inv_sq_add_smul_mul`); 5.2 is the rectangular, complex form of that limit with
a rate. Tau Ceti's `LinearMap.exists_comp_comp_eq_self` gives a `{1}`-inverse of every linear map
of vector spaces; 1.1 adds the `{1, 2}`-inverse and the rank test for matrices. Tau Ceti's
`Commute.mul_mul_mul_pow_of_pow_succ_mul_eq` and its companions (`SpectralIdempotent.lean`) carry
the ring computation behind Drazin's inverse, and 4.3 uses them. The rank factorization and
Weyl's eigenvalue inequality are Tau Ceti's and are used, not restated. Pinned Tau Ceti has no
least-squares statement for matrices or operators; Layer 3 gives the matrix classes `{1, 3}` and
`{1, 4}` their least-squares meaning.

Among roadmaps, LowRankRandomizedAndTensorApproximation 2.3 defines `pinv` on `Fin` indices from
Tau Ceti's operator, which by the Conventions is the matrix of 2.1; GaussianLinearModels 1.1
states least squares for operators over `ℝ`; SchurComplementsAndInertia uses matrices `G` with
`A G A = A` inline; RegularizationOfLinearIllPosedProblems Layer 2 treats the generalized inverse
of an operator between Hilbert spaces (with its minimal-norm property, the operator form of the
"only if" half of 3.3), and its Layer 4 states Tikhonov convergence for every bounded operator
(`isRegularizationScheme_tikhonov`) and the source-condition rate `norm_tikhonov_sub_le_rpow`,
whose finite-dimensional case with exponent `1` gives an `O(t)` error for real `t > 0` at each
right side in the range of `A`; 5.2 states the matrix form, for complex `t` as well, with the
uniform constant `‖X‖³` in operator norm;
OperatorTheory/PolarDecomposition characterizes `T⁺` by Penrose's conditions for
operators. LinearSystemsAndControl has no generalized inverses.
MatrixFactorizationsAndSparseElimination Layer 6 states least squares for matrices over `ℝ` and
`ℂ` (the normal equations, existence, the common fitted value, the QR solution) and leaves out the
Moore–Penrose inverse and minimum-norm solutions; Layer 3 here is about the inverses `X` whose
products `X' b` are least-squares or minimum-norm solutions for every `b`, which that layer does
not state. None of these states the results of this roadmap for matrices.

**Prior formalization.** This roadmap restates for Tau Ceti results that PaperLib, the library
of Google DeepMind's formal-papers project (Apache-2.0, commit `91adefe`), has proved in Lean;
the statements here are written in this roadmap's own shape, except where Relation to PaperLib
says otherwise. In
`PaperLib/LinearAlgebra/Matrix/GeneralizedInverse.lean`: the Penrose classes `IsInnerInverse`,
`IsOuterInverse`, `IsReflexiveInverse`, `IsLeastSquaresInverse`, `IsMinNormInverse`,
`IsMoorePenroseInverse`; Bjerhammar's test as `IsInnerInverse.rank_eq_iff_isReflexiveInverse`
(1.1); the vector case `IsInnerInverse.exists_mulVec_eq_iff` of 1.2; MacDuffee's formula as
`Matrix.isMoorePenroseInverse_of_full_rank_mul` (2.2);
`existsUnique_isMoorePenroseInverse` and `pinv` (2.1). In
`PaperLib/LinearAlgebra/Matrix/ReverseOrderPinv.lean`: Greville's law as
`pinv_mul_eq_pinv_mul_pinv_iff` and `pinv_mul_eq_pinv_mul_pinv_iff_greville` (2.3). In
`PaperLib/Analysis/Matrix/BlockSVD.lean`: the "if" halves of 3.1 and 3.2 as
`IsLeastSquaresInverse.norm_toEuclideanLin_sub_le` and `IsMinNormInverse.norm_toEuclideanLin_le`.
In `PaperLib/NumericalAnalysis/LinearAlgebra/LeastSquares.lean`: the "only if" half of 3.3 as
`existsUnique_isLeastSquaresSol_norm_eq`, the real-`t` limit of 5.2 as
`tendsto_tikhonovMatrix_nhdsWithin_zero` and its rate `t ‖A⁺‖³` as
`l2_opNorm_tikhonovMatrix_sub_pinv_le`. In `PaperLib/Analysis/Matrix/PinvPerturbation.lean`:
`tendsto_pinv_iff_eventually_rank_eq` (5.1), with the "if" half also in
`PaperLib/Analysis/Matrix/MoorePenroseContinuity.lean` as `tendsto_pinv_of_rank_eq`. In
`PaperLib/LinearAlgebra/Matrix/GroupInverse.lean`: `isGroupInvertible_iff_rank_eq_rank_sq`
(4.1). In `PaperLib/LinearAlgebra/Matrix/Drazin.lean` and
`PaperLib/RingTheory/GeneralizedInverse/Drazin.lean`: Cline's criterion as
`isGroupInvertible_mul_iff_isUnit_of_full_rank` (4.2),
`isDrazinInvertible_of_field`, `isGroupInvertible_iff_drazinIndex_le_one_of_field`,
`drazinIndex_eq_zero_iff_isUnit_of_field`, `drazinIndex_eq_minpoly_rootMultiplicity_zero` (4.1,
4.3). In `PaperLib/Analysis/InnerProductSpace/TikhonovConvergence.lean`: pointwise Tikhonov
convergence for operators, `tendsto_tikhonovOp_apply` (5.2, pointwise and for real `t > 0`).
Three further Lean developments cover parts of this material over `ℝ`, `ℂ` or `RCLike`:
bridgekat/numlib-auto (Apache-2.0, commit `87ffbfa`), in `NumlibSurface/BenIsraelGreville/`, with
`Chapter01/Section01` `existsUnique_penrose`, `Chapter01/Section04` `theorem_2` (Bjerhammar),
`Chapter01/Section06` `theorem_5` (MacDuffee), `Chapter02/Section01` `theorem_1` (`A X B = C`),
`Chapter03/Section01` `theorem_1`, `Chapter03/Section02` `theorem_2` and `corollary_3`,
`Chapter03/Section03` `exercise_3_25_complex` and `exercise_3_27` (both halves of 5.2 over `ℂ`),
`Chapter04/Section04` `theorem_4_2`, `theorem_4_3` and `exercise_4_22` (Greville),
`Chapter04/Section06` `theorem_4_7`, and `Chapter06/Section06`
`pinv_converges_iff_eventually_rank_eq`; NLA-lib/NLAlib (Apache-2.0, commit `99fe439`), in
`NLAlib/Matrix/Pseudoinverse/`, with `IsPinv`, `IsPinv.unique`, `exists_isPinv`, `pinv`,
`tendsto_tikhonovInverse_one_zero`, and in `LeastSquares.lean` the minimum-norm least-squares
solution `norm_pinv_mulVec_le`, `eq_pinv_mulVec_of_norm_le`; and thomascamminady/leandlra (commit
`86d2f4a`), `LeanDLRA/LinearAlgebra/Factorization/Defs.lean`,
`Matrix.existsUnique_isMoorePenrose` for real matrices.

**Relation to PaperLib.** The differences of convention are these. PaperLib's
`Matrix.IsMoorePenroseInverse` is a conjunction of the four equations; here it is a structure
with named fields, following Tau Ceti's `LinearMap.IsMoorePenroseInverse`, and only the
Moore–Penrose class is named. PaperLib defines `Matrix.pinv` by choice; this roadmap defines no
pseudo-inverse function and states every result for a matrix satisfying the equations, so that
it applies equally to Tau Ceti's operator inverse and to the `pinv` of
LowRankRandomizedAndTensorApproximation. Two statements agree with PaperLib's up to the names
of variables, because they are the standard forms of the theorems and PaperLib states them over
the same class of fields: 2.1 (Penrose's theorem, with PaperLib's declaration name in another
namespace) and 2.2 (MacDuffee's formula as Ben-Israel–Greville state it). PaperLib's
`drazinIndex` is the least exponent at which a Drazin inverse exists (in any monoid); `index`
here is defined by ranks, and 4.3 implies that the two agree for matrices over a field, with the
same convention `index = 0` for invertible matrices.
PaperLib's Greville law is stated for `pinv` and also in a commutation form; 2.3 states the
range form of Ben-Israel–Greville for given Moore–Penrose inverses. The criterion 5.1 is stated
in PaperLib for `pinv` along a filter; here for Moore–Penrose inverses given as hypotheses.
Penrose's `A X B = C` for matrices (1.2), the "only if" halves of 3.1 and 3.2, the "if" half of
3.3, and the limit of 5.2 through complex `t` are not among the PaperLib declarations above.

The roadmap leaves out: Cecioni's common solution of `A X = C`, `X B = D`; Frobenius's rank
inequality; the formula `A⁺ = V Σ⁺ Uᴴ` from a singular value decomposition (Tau Ceti's operator
construction); the corollaries `(A⁺)⁺ = A`, `(Aᴴ)⁺ = (A⁺)ᴴ`, `A⁺ = (Aᴴ A)⁺ Aᴴ`, which follow
from 2.1 in a few lines; Greville's column-by-column recursion; principal idempotents
(Penrose 1955, Theorems 3 and 4); weighted generalized inverses; the core–nilpotent and Jordan
forms of the Drazin inverse; and the theory for operators between infinite-dimensional spaces.

## Exact supplier contracts

### From Mathlib

- `Mathlib/LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank`, `Matrix.rank_mul_le`
  (`(A * B).rank ≤ min A.rank B.rank`, commutative semiring with the strong rank condition),
  `Matrix.rank_transpose` (field), `Matrix.rank_conjTranspose_mul_self`
  (`(Aᴴ * A).rank = A.rank` over `[Field R] [PartialOrder R] [StarRing R] [StarOrderedRing R]`).
- `Matrix.mulVec_injective_iff_isUnit`, `Matrix.isUnit_iff_isUnit_det`,
  `LinearMap.exists_leftInverse_of_injective`, `Submodule.eq_of_le_of_finrank_eq`.
- `Matrix.conjTranspose_mul_self_eq_zero`, `Matrix.posSemidef_conjTranspose_mul_self`,
  `Matrix.PosSemidef.eigenvalues_nonneg`, `Matrix.IsHermitian.spectral_theorem`,
  `Matrix.IsHermitian.rank_eq_card_non_zero_eigs`, `Matrix.IsHermitian.eigenvalues₀_antitone`.
- `Matrix.toEuclideanLin`, `Matrix.toEuclideanLin_conjTranspose_eq_adjoint`,
  `norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero`, `RCLike.toStarOrderedRing` (scope
  `ComplexOrder`).
- Scope `Matrix.Norms.L2Operator`: `Matrix.l2_opNorm_mul`, `Matrix.l2_opNorm_conjTranspose`,
  `Matrix.l2_opNorm_diagonal`.
- `Matrix.aeval_self_charpoly`, `Matrix.charpoly_monic`,
  `Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd`, `Polynomial.X_dvd_iff`.
- `Continuous.matrix_mul`, `Continuous.matrix_trace`, `LinearMap.trace_eq_matrix_trace`,
  `IsCompact.tendsto_nhds_of_unique_mapClusterPt`.

### From Tau Ceti

- `TauCeti/LinearAlgebra/Matrix/Rank.lean`: `Matrix.exists_eq_mul_fin_rank` (over a field,
  `A = L * R` with `L : Matrix m (Fin A.rank) K`, `R : Matrix (Fin A.rank) n K`),
  `Matrix.rank_eq_card_iff_mulVec_injective` (`B.rank = card n ↔ Injective B.mulVec`, over a
  nontrivial commutative semiring with the Orzech property) and
  `Matrix.rank_conjTranspose_of_field` (`Aᴴ.rank = A.rank` over a field with a star).
- `TauCeti/Analysis/Matrix/Eigenvalues/Basic.lean`:
  `Matrix.IsHermitian.abs_eigenvalues₀_sub_le_norm`
  (`|hA.eigenvalues₀ i − hB.eigenvalues₀ i| ≤ ‖A − B‖` for Hermitian `A`, `B` over `RCLike`).
- `TauCeti/LinearAlgebra/Trace/Idempotent.lean`:
  `LinearMap.trace_eq_finrank_range_of_isIdempotentElem` (over a local ring, the trace of an
  idempotent endomorphism of a finite free module is the rank of its range).
- `TauCeti/Analysis/InnerProductSpace/MoorePenrose.lean`:
  `Matrix.isMoorePenroseInverse_toEuclideanLin_of_penrose`, `LinearMap.IsMoorePenroseInverse`,
  `LinearMap.IsMoorePenroseInverse.unique`, `LinearMap.moorePenroseInverse` (for the
  Conventions; no target needs them).
- `TauCeti/Analysis/Matrix/CovariancePseudoInverse.lean`: `Matrix.covariancePseudoInverse`,
  `Matrix.tendsto_inv_sq_add_smul_mul` (Scope and ownership).
- `TauCeti/Algebra/Ring/SpectralIdempotent.lean` (in a monoid, for commuting `C`, `b` with
  `C ^ (h + 1) * b = C ^ h`): `TauCeti.pow_mul_mul_pow_of_pow_succ_mul_eq`
  (`C ^ h * (C * b) ^ n = C ^ h`), `Commute.mul_pow_add_of_pow_succ_mul_eq`,
  `Commute.isIdempotentElem_mul_pow_of_pow_succ_mul_eq`,
  `Commute.mul_mul_mul_pow_of_pow_succ_mul_eq` and `Commute.mul_mul_pow_mul_of_pow_succ_mul_eq`
  (`C * (b * (C * b) ^ h) = b * (C * b) ^ h * C = (C * b) ^ h`) (4.3).
- `TauCeti/LinearAlgebra/LinearMap/PseudoInverse.lean`: `LinearMap.exists_comp_comp_eq_self`
  (Scope and ownership).

## References

- A. Ben-Israel and T. N. E. Greville, *Generalized Inverses: Theory and Applications*, 2nd ed.,
  CMS Books in Mathematics, Springer, New York, 2003: Ch. 1, Theorem 1 p. 41, Lemma 3 and
  Theorem 2 p. 45, Theorems 3 and 4 pp. 47–48, Theorem 5 p. 48; Ch. 2, Theorem 1 p. 52; Ch. 3,
  Theorem 1 p. 104, Lemma 1, Corollaries 2 and 3 and Theorem 2 pp. 108–109, Ex. 25 and Ex. 27
  pp. 115–116; Ch. 4, Definition 1, Lemma 1 and Theorem 1 pp. 153–155, Theorems 2 and 3
  pp. 156–157, Ex. 22 pp. 160–161, Lemma 5 and Theorem 7 p. 164; Ch. 6 §6, pp. 238–240.
- R. Penrose, *A generalized inverse for matrices*, Proc. Cambridge Philos. Soc. 51 (1955),
  406–413: Theorem 1 pp. 406–407, the remarks on p. 408, Theorem 2 p. 409.
- R. Penrose, *On best approximate solutions of linear matrix equations*, Proc. Cambridge
  Philos. Soc. 52 (1956), 17–19 (cited here through Ben-Israel–Greville, Ch. 3, Corollary 3).
- PaperLib, google-deepmind/formal-papers, commit `91adefe6461210c45db016e24d90cbff62062886`.
- bridgekat/numlib-auto, commit `87ffbfaf869f1f8c965770fdf1728966da445cf2`.
- NLA-lib/NLAlib, commit `99fe439f938618f762ae83a73625494ecfeeabf0`.
- thomascamminady/leandlra, commit `86d2f4a09bd4408d34fb4be57ded1038bb336674`.
