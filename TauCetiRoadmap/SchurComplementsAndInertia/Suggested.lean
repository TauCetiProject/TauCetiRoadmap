import Mathlib

/-!
# Schur complements and inertia: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the two
definitions they need; every definition has a real body.

Block matrices are Mathlib's `Matrix.fromBlocks A B C D` on a sum type `m ⊕ n`. A generalized
inverse of a block `A` is any matrix `G` with `A * G * A = A`; the generalized Schur complement
is `D - C * G * B`. Where the pivot block is invertible, `schurCompl` uses Mathlib's inverse
`M.toBlocks₁₁⁻¹`, which is `0` for a singular block, so every statement about it assumes the
relevant determinants are units. The Loewner order on Hermitian matrices is Mathlib's, opened
with `open scoped MatrixOrder`: `X ≤ Y` means `(Y - X).PosSemidef`. Eigenvalues are Mathlib's
decreasing enumeration `Matrix.IsHermitian.eigenvalues₀`.
-/

noncomputable section

open Matrix
open scoped MatrixOrder ComplexOrder

namespace TauCetiRoadmap.SchurComplementsAndInertia

/-! ## Definitions (used in Layer 2) -/

section Definitions

variable {m n R : Type*} [Fintype m] [DecidableEq m] [CommRing R]

/-- 2.3 The Schur complement `D - C A⁻¹ B` of the leading block `A = M.toBlocks₁₁` of a block
matrix `M` on `m ⊕ n`. Mathlib's inverse of a matrix whose determinant is not a unit is `0`, and
then the value is the trailing block `D`. -/
def schurCompl (M : Matrix (m ⊕ n) (m ⊕ n) R) : Matrix n n R :=
  M.toBlocks₂₂ - M.toBlocks₂₁ * M.toBlocks₁₁⁻¹ * M.toBlocks₁₂

/-- 2.2 The matrix of bordered minors of `M` on `m ⊕ n`: its entry `(i, j)` is the determinant of
the square submatrix of `M` on the rows `m` and `i` and the columns `m` and `j`, that is the
leading block `M.toBlocks₁₁` bordered by column `j` and row `i` of the other blocks. -/
def borderedMinors (M : Matrix (m ⊕ n) (m ⊕ n) R) : Matrix n n R :=
  Matrix.of fun i j =>
    (M.submatrix (Sum.elim Sum.inl fun _ : Unit => Sum.inr i)
      (Sum.elim Sum.inl fun _ : Unit => Sum.inr j)).det

end Definitions

/-! ## Layer 1: rank, inertia and nullity -/

section Layer1

/-- 1.1 **Guttman's rank additivity for generalized Schur complements.** For a block matrix over a
field with possibly rectangular blocks and any `G` with `A G B = B` and `C G A = C`, the rank of
`[[A, B], [C, D]]` is `rank A + rank (D - C G B)`. -/
theorem rank_fromBlocks_eq_add_rank_sub {m n p q K : Type*} [Fintype m] [Fintype n]
    [Fintype p] [Fintype q] [Field K] {A : Matrix m p K} {B : Matrix m q K} {C : Matrix n p K}
    {D : Matrix n q K} {G : Matrix p m K} (hB : A * G * B = B) (hC : C * G * A = C) :
    (fromBlocks A B C D).rank = A.rank + (D - C * G * B).rank := by
  sorry

/-- 1.2 **Haynsworth's inertia additivity for generalized Schur complements.** Over a linearly
ordered field, let `A` be symmetric and `G` satisfy `A G B = B`. Then the positive and the
negative index of the quadratic form of `[[A, B], [Bᵀ, D]]` are the sums of those of `A` and of
the Schur complement `D - Bᵀ G B`. -/
theorem sigPos_sigNeg_fromBlocks {m n K : Type*} [Fintype m] [Fintype n] [DecidableEq m]
    [DecidableEq n] [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {A : Matrix m m K} {B : Matrix m n K} {D : Matrix n n K} {G : Matrix m m K}
    (hA : Aᵀ = A) (hB : A * G * B = B) :
    sigPos (fromBlocks A B Bᵀ D).toQuadraticForm' =
        sigPos A.toQuadraticForm' + sigPos (D - Bᵀ * G * B).toQuadraticForm' ∧
      sigNeg (fromBlocks A B Bᵀ D).toQuadraticForm' =
        sigNeg A.toQuadraticForm' + sigNeg (D - Bᵀ * G * B).toQuadraticForm' := by
  sorry

/-- 1.3 **The nullity theorem.** If `M` on `m ⊕ n` by `p ⊕ q` and `N` on `p ⊕ q` by `m ⊕ n` are
inverse to each other, the corner `M₁₂` (rows `m`, columns `q`) and the complementary corner
`N₁₂` (rows `p`, columns `n`) have the same nullity: `rank M₁₂ + |n| = rank N₁₂ + |q|`. -/
theorem rank_toBlocks₁₂_add_card {m n p q K : Type*} [Fintype m] [Fintype n] [Fintype p]
    [Fintype q] [DecidableEq m] [DecidableEq n] [DecidableEq p] [DecidableEq q] [Field K]
    {M : Matrix (m ⊕ n) (p ⊕ q) K} {N : Matrix (p ⊕ q) (m ⊕ n) K}
    (hMN : M * N = 1) (hNM : N * M = 1) :
    M.toBlocks₁₂.rank + Fintype.card n = N.toBlocks₁₂.rank + Fintype.card q := by
  sorry

end Layer1

/-! ## Layer 2: determinant identities and the quotient formula -/

section Layer2

variable {m n R : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n] [CommRing R]

/-- 2.1 **Schur's determinant of a block matrix with commuting blocks.** Over a commutative ring,
if the square blocks `A` and `C` commute, then `det [[A, B], [C, D]] = det (A D - C B)`; no block
need be invertible. -/
theorem det_fromBlocks_of_mul_comm {A B C D : Matrix n n R} (hAC : A * C = C * A) :
    (fromBlocks A B C D).det = (A * D - C * B).det := by
  sorry

/-- 2.2 **Sylvester's determinant identity.** Over a commutative ring, for a nonempty trailing
index type `n`, the determinant of the matrix of bordered minors is
`det (M₁₁) ^ (|n| - 1) * det M`; the leading block need not be invertible. -/
theorem det_borderedMinors [Nonempty n] (M : Matrix (m ⊕ n) (m ⊕ n) R) :
    (borderedMinors M).det = M.toBlocks₁₁.det ^ (Fintype.card n - 1) * M.det := by
  sorry

/-- 2.3 **The quotient formula** (Crabtree–Haynsworth). For `M` on `(l ⊕ m) ⊕ n` with leading
block `E` on `l ⊕ m` whose own leading block `K` on `l` is invertible, and with `E` invertible,
the Schur complement of `E` in `M` is the Schur complement of `E / K` in `M / K`. Here `M / K` is
taken after reassociating the index type to `l ⊕ (m ⊕ n)`, and its leading block is `E / K`. -/
theorem schurCompl_schurCompl {l : Type*} [Fintype l] [DecidableEq l]
    (M : Matrix ((l ⊕ m) ⊕ n) ((l ⊕ m) ⊕ n) R)
    (hK : IsUnit M.toBlocks₁₁.toBlocks₁₁.det) (hE : IsUnit M.toBlocks₁₁.det) :
    schurCompl (schurCompl (M.submatrix (Equiv.sumAssoc l m n).symm
      (Equiv.sumAssoc l m n).symm)) = schurCompl M := by
  sorry

end Layer2

/-! ## Layer 3: positive semidefinite block matrices -/

section Layer3

variable {m n 𝕜 : Type*} [Fintype m] [Fintype n] [RCLike 𝕜]

/-- 3.1 **Albert's criterion with a generalized inverse.** For any `G` with `A G A = A`, the
Hermitian block matrix `[[A, B], [Bᴴ, D]]` is positive semidefinite exactly when `A` is, `A G B = B`
and the generalized Schur complement `D - Bᴴ G B` is positive semidefinite. -/
theorem posSemidef_fromBlocks_iff {A G : Matrix m m 𝕜} {B : Matrix m n 𝕜} {D : Matrix n n 𝕜}
    (hG : A * G * A = A) :
    (fromBlocks A B Bᴴ D).PosSemidef ↔
      A.PosSemidef ∧ A * G * B = B ∧ (D - Bᴴ * G * B).PosSemidef := by
  sorry

/-- 3.2 **The shorted matrix** (Krein; Anderson–Trapp). If `[[A, B], [Bᴴ, D]]` is positive
semidefinite and `A G A = A`, then `D - Bᴴ G B` is the greatest matrix `X`, in the Loewner order,
such that `[[A, B], [Bᴴ, D]] - [[0, 0], [0, X]]` is positive semidefinite. -/
theorem isGreatest_shorted {A G : Matrix m m 𝕜} {B : Matrix m n 𝕜} {D : Matrix n n 𝕜}
    (hM : (fromBlocks A B Bᴴ D).PosSemidef) (hG : A * G * A = A) :
    IsGreatest {X : Matrix n n 𝕜 | (fromBlocks A B Bᴴ D - fromBlocks 0 0 0 X).PosSemidef}
      (D - Bᴴ * G * B) := by
  sorry

/-- 3.3 **Eigenvalues of a generalized Schur complement.** If `M = [[A, B], [Bᴴ, D]]` is positive
semidefinite and `A G A = A`, then, in decreasing order, the `i`-th eigenvalue of `S = D - Bᴴ G B`
lies between the `(i + rank A)`-th and the `i`-th eigenvalue of `M`. -/
theorem eigenvalues₀_schur_bounds [DecidableEq m] [DecidableEq n] {A G : Matrix m m 𝕜}
    {B : Matrix m n 𝕜} {D : Matrix n n 𝕜}
    (hM : (fromBlocks A B Bᴴ D).PosSemidef) (hG : A * G * A = A)
    (hS : (D - Bᴴ * G * B).IsHermitian) (i : Fin (Fintype.card n)) :
    (∀ j : Fin (Fintype.card (m ⊕ n)), (j : ℕ) = i →
        hS.eigenvalues₀ i ≤ hM.isHermitian.eigenvalues₀ j) ∧
      ∀ j : Fin (Fintype.card (m ⊕ n)), (j : ℕ) = i + A.rank →
        hM.isHermitian.eigenvalues₀ j ≤ hS.eigenvalues₀ i := by
  sorry

end Layer3

end TauCetiRoadmap.SchurComplementsAndInertia
