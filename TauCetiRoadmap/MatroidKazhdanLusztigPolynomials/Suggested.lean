import Mathlib.Combinatorics.Matroid.Minor.Contract
import Mathlib.Combinatorics.Matroid.Loop
import Mathlib.Combinatorics.Matroid.Rank.ENat
import Mathlib.Algebra.Polynomial.Reverse

/-!
# Acceptance interfaces for matroid Kazhdan–Lusztig polynomials

`charPoly` is the finite Whitney characteristic-polynomial interface from
TuttePolynomialAndArrangements §2.1, not a competing characteristic theory.
`IsKL` fixes the integer polynomial recursion at every loopless matroid on
one finite ambient type. Existence and uniqueness below are unproved targets;
uniqueness is restricted to loopless matroids, since other values are free.
The Whitney-to-flat comparison and ranked minor/simplification interfaces are
owned mathematical targets in README §0.1. The inverse family additionally
requires that flat subtype's locally finite order/incidence algebra, and the
braid family requires the graphic matroid of K_n and its partition lattice.
-/

namespace TauCeti.MatroidKazhdanLusztig

open Polynomial Matroid

variable {α : Type*}

/-- Finite Whitney characteristic polynomial, with the actual ground set. -/
noncomputable def charPoly [Finite α] (M : Matroid α) : ℤ[X] :=
  ∑ A ∈ M.ground_finite.toFinset.powerset,
    (-1 : ℤ[X]) ^ A.card *
      X ^ ((M.eRk M.E).toNat - (M.eRk (A : Set α)).toNat)

/-- Rank-zero, strict half-degree and reflection recursion on loopless matroids. -/
def IsKL [Finite α] (P : Matroid α → ℤ[X]) : Prop :=
  ∀ M : Matroid α, M.Loopless →
    (M.eRank = 0 → P M = 1) ∧
    (0 < M.eRank → 2 * (P M).natDegree < M.eRank.toNat) ∧
    (P M).reflect M.eRank.toNat =
      ∑ F ∈ (Set.toFinite {F | M.IsFlat F}).toFinset,
        charPoly (M ↾ F) * P (M ／ F)

/-- Existence of the integer K–L family for finite loopless matroids. -/
theorem exists_isKL [Finite α] : ∃ P : Matroid α → ℤ[X], IsKL P := by
  sorry

/-- Only the values at loopless matroids are uniquely characterized. -/
theorem isKL_unique [Finite α] {P P' : Matroid α → ℤ[X]}
    (h : IsKL P) (h' : IsKL P') (M : Matroid α) (hM : M.Loopless) :
    P M = P' M := by
  sorry

end TauCeti.MatroidKazhdanLusztig
