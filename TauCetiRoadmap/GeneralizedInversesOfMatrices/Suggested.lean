import Mathlib

/-!
# Generalized inverses of matrices: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the two
definitions they need; every definition has a real body.

The headlines are Bjerhammar's rank test for reflexive generalized inverses, Penrose's solution
of `A X B = C`, the existence and uniqueness of the Moore–Penrose inverse over a star-ordered
field, Greville's reverse-order law, the least-squares and minimum-norm characterizations of the
Penrose classes, the group and Drazin inverses, and the rank criterion for continuity of the
Moore–Penrose inverse.

Matrices are Mathlib's rectangular `Matrix m n R` on finite index types; nothing requires an
index type to be nonempty. A generalized inverse of `A` (a `{1}`-inverse) is written out as the
equation `A * X * A = A`, and the other Penrose classes as the equations they satisfy;
`IsMoorePenroseInverse A X` collects all four. Norms of vectors are Euclidean norms of
`EuclideanSpace`, reached through `Matrix.toEuclideanLin`; the operator norm of a matrix is the
`L²` operator norm of the scope `Matrix.Norms.L2Operator`. Over `ℝ` and `ℂ` (any `RCLike` field)
the order is the one of the scope `ComplexOrder`, which makes the field star-ordered.
-/

noncomputable section

open Matrix Filter Topology

namespace TauCetiRoadmap.GeneralizedInversesOfMatrices

/-! ## Definitions -/

section Definitions

variable {m n R : Type*} [Fintype m] [Fintype n] [Semiring R] [StarRing R]

/-- 2.1 `X` is a Moore–Penrose inverse of `A`: the four Penrose equations `A X A = A`,
`X A X = X`, `(A X)ᴴ = A X` and `(X A)ᴴ = X A` hold. -/
structure IsMoorePenroseInverse (A : Matrix m n R) (X : Matrix n m R) : Prop where
  /-- 2.1 First Penrose equation: `X` is a generalized inverse of `A`. -/
  mul_mul_self : A * X * A = A
  /-- 2.1 Second Penrose equation: `A` is a generalized inverse of `X`. -/
  mul_mul_self' : X * A * X = X
  /-- 2.1 Third Penrose equation: `A X` is Hermitian. -/
  isHermitian_mul : (A * X).IsHermitian
  /-- 2.1 Fourth Penrose equation: `X A` is Hermitian. -/
  isHermitian_mul' : (X * A).IsHermitian

/-- 4.3 The index of a square matrix over a field: the least `k ≥ 0` with
`rank (A ^ k) = rank (A ^ (k + 1))`. It is `0` exactly for invertible matrices. -/
def index {K : Type*} [Field K] [DecidableEq n] (A : Matrix n n K) : ℕ :=
  sInf {k : ℕ | (A ^ k).rank = (A ^ (k + 1)).rank}

end Definitions

/-! ## Layer 1: generalized inverses over a field or a ring -/

section Layer1

variable {m n K : Type*} [Fintype m] [Fintype n] [Field K]

/-- 1.1 **Reflexive generalized inverses and Bjerhammar's rank test.** Every matrix over a field
has a `{1, 2}`-inverse, and a generalized inverse `X` of `A` satisfies `X A X = X` exactly when
`rank X = rank A`. -/
theorem exists_reflexive_and_rank_test (A : Matrix m n K) :
    (∃ X : Matrix n m K, A * X * A = A ∧ X * A * X = X) ∧
      ∀ X : Matrix n m K, A * X * A = A → (X * A * X = X ↔ X.rank = A.rank) := by
  sorry

/-- 1.2 **Penrose's theorem on `A X B = C`.** Over any ring, let `G` and `H` be generalized
inverses of `A` and `B`. The equation `A X B = C` is solvable exactly when `A G C H B = C`, and
then its solutions are the matrices `G C H + Y - G A Y B H` with `Y` arbitrary. -/
theorem solvable_iff_and_general_solution {R : Type*} [Ring R] {p q : Type*} [Fintype p]
    [Fintype q] {A : Matrix m n R} {B : Matrix p q R} {C : Matrix m q R} {G : Matrix n m R}
    {H : Matrix q p R} (hG : A * G * A = A) (hH : B * H * B = B) :
    ((∃ X : Matrix n p R, A * X * B = C) ↔ A * G * C * H * B = C) ∧
      ∀ X : Matrix n p R, A * X * B = C ↔
        A * G * C * H * B = C ∧ ∃ Y : Matrix n p R, X = G * C * H + Y - G * A * Y * B * H := by
  sorry

end Layer1

/-! ## Layer 2: the Moore–Penrose inverse over a star-ordered field -/

section Layer2

variable {m n K : Type*} [Fintype m] [Fintype n]
  [Field K] [StarRing K] [PartialOrder K] [StarOrderedRing K]

/-- 2.1 **Penrose's theorem.** Over a star-ordered field, every rectangular matrix has exactly
one Moore–Penrose inverse. -/
theorem existsUnique_isMoorePenroseInverse (A : Matrix m n K) :
    ∃! X : Matrix n m K, IsMoorePenroseInverse A X := by
  sorry

/-- 2.2 **MacDuffee's formula.** If `A = F G` with `F` of full column rank and `G` of full row
rank `card k`, then `Gᴴ (G Gᴴ)⁻¹ (Fᴴ F)⁻¹ Fᴴ` is the Moore–Penrose inverse of `A`. -/
theorem isMoorePenroseInverse_of_eq_mul {k : Type*} [Fintype k] [DecidableEq k]
    {A : Matrix m n K} {F : Matrix m k K} {G : Matrix k n K} (hA : A = F * G)
    (hF : F.rank = Fintype.card k) (hG : G.rank = Fintype.card k) :
    IsMoorePenroseInverse A (Gᴴ * (G * Gᴴ)⁻¹ * (Fᴴ * F)⁻¹ * Fᴴ) := by
  sorry

/-- 2.3 **Greville's reverse-order law.** With `X`, `Y`, `Z` the Moore–Penrose inverses of `A`,
`B` and `A B`, the equality `Z = Y X` holds exactly when `X A (B Bᴴ Aᴴ) = B Bᴴ Aᴴ` and
`B Y (Aᴴ A B) = Aᴴ A B`. -/
theorem eq_mul_iff_of_isMoorePenroseInverse {p : Type*} [Fintype p] {A : Matrix m n K}
    {B : Matrix n p K} {X : Matrix n m K} {Y : Matrix p n K} {Z : Matrix p m K}
    (hX : IsMoorePenroseInverse A X) (hY : IsMoorePenroseInverse B Y)
    (hZ : IsMoorePenroseInverse (A * B) Z) :
    Z = Y * X ↔ X * A * (B * Bᴴ * Aᴴ) = B * Bᴴ * Aᴴ ∧ B * Y * (Aᴴ * A * B) = Aᴴ * A * B := by
  sorry

end Layer2

/-! ## Layer 3: least squares and minimum norm -/

section Layer3

variable {m n 𝕜 : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n] [RCLike 𝕜]

/-- 3.1 **`{1, 3}`-inverses are the least-squares inverses.** `X b` minimizes `‖A x - b‖` for
every `b` exactly when `A X A = A` and `A X` is Hermitian. -/
theorem forall_norm_sub_le_iff (A : Matrix m n 𝕜) (X : Matrix n m 𝕜) :
    (∀ (b : EuclideanSpace 𝕜 m) (x : EuclideanSpace 𝕜 n),
        ‖toEuclideanLin A (toEuclideanLin X b) - b‖ ≤ ‖toEuclideanLin A x - b‖) ↔
      A * X * A = A ∧ (A * X).IsHermitian := by
  sorry

/-- 3.2 **`{1, 4}`-inverses are the minimum-norm inverses.** For every consistent right-hand side
`b = A x`, `X b` is a solution of `A y = b` of least norm, exactly when `A X A = A` and `X A` is
Hermitian. -/
theorem forall_norm_le_of_apply_eq_iff (A : Matrix m n 𝕜) (X : Matrix n m 𝕜) :
    (∀ x : EuclideanSpace 𝕜 n,
        toEuclideanLin A (toEuclideanLin X (toEuclideanLin A x)) = toEuclideanLin A x ∧
          ∀ y : EuclideanSpace 𝕜 n, toEuclideanLin A y = toEuclideanLin A x →
            ‖toEuclideanLin X (toEuclideanLin A x)‖ ≤ ‖y‖) ↔
      A * X * A = A ∧ (X * A).IsHermitian := by
  sorry

/-- 3.3 **The minimum-norm least-squares solution** (Penrose). `X` is the Moore–Penrose inverse
of `A` exactly when, for every `b`, `X b` is a least-squares solution of `A x = b` and has the
least norm among all least-squares solutions. -/
theorem isMoorePenroseInverse_iff_forall (A : Matrix m n 𝕜) (X : Matrix n m 𝕜) :
    IsMoorePenroseInverse A X ↔ ∀ b : EuclideanSpace 𝕜 m,
      (∀ x : EuclideanSpace 𝕜 n,
          ‖toEuclideanLin A (toEuclideanLin X b) - b‖ ≤ ‖toEuclideanLin A x - b‖) ∧
        ∀ x : EuclideanSpace 𝕜 n,
          ‖toEuclideanLin A x - b‖ ≤ ‖toEuclideanLin A (toEuclideanLin X b) - b‖ →
            ‖toEuclideanLin X b‖ ≤ ‖x‖ := by
  sorry

end Layer3

/-! ## Layer 4: group and Drazin inverses -/

section Layer4

variable {n K : Type*} [Fintype n] [DecidableEq n] [Field K]

/-- 4.1 **The group inverse.** A square matrix `A` has a `{1, 2, 5}`-inverse, a matrix `X` with
`A X A = A`, `X A X = X` and `A X = X A`, exactly when `rank (A ^ 2) = rank A`; there is at most
one such `X`. -/
theorem exists_groupInverse_iff_and_unique (A : Matrix n n K) :
    ((∃ X : Matrix n n K, A * X * A = A ∧ X * A * X = X ∧ A * X = X * A) ↔
        (A ^ 2).rank = A.rank) ∧
      ∀ X Y : Matrix n n K, (A * X * A = A ∧ X * A * X = X ∧ A * X = X * A) →
        (A * Y * A = A ∧ Y * A * Y = Y ∧ A * Y = Y * A) → X = Y := by
  sorry

/-- 4.2 **Cline's formula.** If `A = F G` with `F` of full column rank and `G` of full row rank
`card k`, then `A` has a group inverse exactly when `G F` is invertible, and then
`F (G F)⁻² G` is the group inverse. -/
theorem exists_groupInverse_iff_isUnit_and_eq {k : Type*} [Fintype k] [DecidableEq k]
    {A : Matrix n n K} {F : Matrix n k K} {G : Matrix k n K} (hA : A = F * G)
    (hF : F.rank = Fintype.card k) (hG : G.rank = Fintype.card k) :
    ((∃ X : Matrix n n K, A * X * A = A ∧ X * A * X = X ∧ A * X = X * A) ↔ IsUnit (G * F)) ∧
      (IsUnit (G * F) →
        A * (F * (G * F)⁻¹ ^ 2 * G) * A = A ∧
          F * (G * F)⁻¹ ^ 2 * G * A * (F * (G * F)⁻¹ ^ 2 * G) = F * (G * F)⁻¹ ^ 2 * G ∧
            A * (F * (G * F)⁻¹ ^ 2 * G) = F * (G * F)⁻¹ ^ 2 * G * A) := by
  sorry

/-- 4.3 **The Drazin inverse.** Every square matrix `A` over a field has a matrix `X`, a
polynomial in `A`, such that for every `l` the solutions `Y` of `A ^ (l + 1) Y = A ^ l`,
`Y A Y = Y`, `A Y = Y A` are: `Y = X` when `index A ≤ l`, and none when `l < index A`. -/
theorem exists_drazinInverse (A : Matrix n n K) :
    ∃ X : Matrix n n K, (∃ p : Polynomial K, X = Polynomial.aeval A p) ∧
      ∀ (l : ℕ) (Y : Matrix n n K),
        (A ^ (l + 1) * Y = A ^ l ∧ Y * A * Y = Y ∧ A * Y = Y * A) ↔ index A ≤ l ∧ Y = X := by
  sorry

end Layer4

/-! ## Layer 5: limits -/

section Layer5

variable {m n 𝕜 : Type*} [Fintype m] [Fintype n] [RCLike 𝕜]

/-- 5.1 **Continuity of the Moore–Penrose inverse.** Along any filter, if `A i → A₀` and `X i`,
`X₀` are the Moore–Penrose inverses of `A i`, `A₀`, then `X i → X₀` exactly when eventually
`rank (A i) = rank A₀`. -/
theorem tendsto_iff_eventually_rank_eq {ι : Type*} {l : Filter ι} {A : ι → Matrix m n 𝕜}
    {A₀ : Matrix m n 𝕜} {X : ι → Matrix n m 𝕜} {X₀ : Matrix n m 𝕜}
    (hA : Tendsto A l (𝓝 A₀)) (hX : ∀ i, IsMoorePenroseInverse (A i) (X i))
    (hX₀ : IsMoorePenroseInverse A₀ X₀) :
    Tendsto X l (𝓝 X₀) ↔ ∀ᶠ i in l, (A i).rank = A₀.rank := by
  sorry

open scoped Matrix.Norms.L2Operator in
/-- 5.2 **Tikhonov regularization** (den Broeder–Charnes; Boyarintsev). If `X` is the
Moore–Penrose inverse of `A`, then `(Aᴴ A + t I)⁻¹ Aᴴ → X` as `t → 0` in `𝕜` with `t ≠ 0`, and
for real `t > 0` the error in the operator norm is at most `t ‖X‖³`. -/
theorem tendsto_inv_add_smul_mul_and_norm_sub_le [DecidableEq m] [DecidableEq n]
    {A : Matrix m n 𝕜} {X : Matrix n m 𝕜} (hX : IsMoorePenroseInverse A X) :
    Tendsto (fun t : 𝕜 ↦ (Aᴴ * A + t • (1 : Matrix n n 𝕜))⁻¹ * Aᴴ) (𝓝[≠] 0) (𝓝 X) ∧
      ∀ t : ℝ, 0 < t →
        ‖X - (Aᴴ * A + (t : 𝕜) • (1 : Matrix n n 𝕜))⁻¹ * Aᴴ‖ ≤ t * ‖X‖ ^ 3 := by
  sorry

end Layer5

end TauCetiRoadmap.GeneralizedInversesOfMatrices
