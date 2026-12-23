import Mathlib.Basic.Finite.Sum
import Mathlib.Combinatorics.Matroid.Minor.Contract
import Mathlib.Combinatorics.Matroid.Sum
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
The Whitney-to-flat theorem is supplied by TuttePolynomialAndArrangements
§2.1 and applied on README §0.1’s actual lattice/minor dictionary.
`IsInvKL` states the rank-zero/half-degree/reciprocity characterization;
only its incidence-inverse construction additionally needs that flat subtype’s
locally finite order. The braid family consumes the cycle-matroid supplier
TuttePolynomialAndArrangements §4.1 and README §3.3’s partition-flat and
characteristic-product targets. Direct-sum multiplicativity has a family
on each of the two ambient types and their sum. Every theorem below is an
unproved acceptance specification.
-/

namespace TauCetiRoadmap.MatroidKazhdanLusztigPolynomials

open Polynomial Matroid

variable {α : Type*}

/-- Finite Whitney characteristic polynomial, with the actual ground set. -/
noncomputable def charPoly [Finite α] (M : Matroid α) : ℤ[X] :=
  ∑ A ∈ M.ground_finite.toFinset.powerset,
    (-1 : ℤ[X]) ^ A.card *
      X ^ ((M.eRk M.E).toNat - (M.eRk (A : Set α)).toNat)

/-- Whitney multiplicativity on the actual sum ground set, including loops and rank zero.
The rank/subset decomposition is owned by README §§0.1 and 2.1. -/
theorem charPoly_sum {β : Type*} [Finite α] [Finite β]
    (M : Matroid α) (N : Matroid β) :
    charPoly (M.sum N) = charPoly M * charPoly N := by
  sorry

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

/-- Rank-zero, strict half-degree and reciprocity on loopless matroids. -/
def IsInvKL [Finite α] (Q : Matroid α → ℤ[X]) : Prop :=
  ∀ M : Matroid α, M.Loopless →
    (M.eRank = 0 → Q M = 1) ∧
    (0 < M.eRank → 2 * (Q M).natDegree < M.eRank.toNat) ∧
    (-1 : ℤ[X]) ^ M.eRank.toNat * (Q M).reflect M.eRank.toNat =
      ∑ F ∈ (Set.toFinite {F | M.IsFlat F}).toFinset,
        (-1 : ℤ[X]) ^ (M.eRk F).toNat * Q (M ↾ F) *
          (charPoly (M ／ F)).reflect (M.eRank.toNat - (M.eRk F).toNat)

/-- Existence of the three-condition inverse family. -/
theorem exists_isInvKL [Finite α] : ∃ Q : Matroid α → ℤ[X], IsInvKL Q := by
  sorry

/-- Uniqueness of inverse-family values only at loopless matroids. -/
theorem isInvKL_unique [Finite α] {Q Q' : Matroid α → ℤ[X]}
    (h : IsInvKL Q) (h' : IsInvKL Q') (M : Matroid α) (hM : M.Loopless) :
    Q M = Q' M := by
  sorry

/-- Product comparison needs the families on all three ambient types. -/
theorem isKL_sum {β : Type*} [Finite α] [Finite β]
    {Pα : Matroid α → ℤ[X]} {Pβ : Matroid β → ℤ[X]}
    {Psum : Matroid (α ⊕ β) → ℤ[X]}
    (hα : IsKL Pα) (hβ : IsKL Pβ) (hsum : IsKL Psum)
    (M : Matroid α) (N : Matroid β) (hM : M.Loopless) (hN : N.Loopless) :
    Psum (M.sum N) = Pα M * Pβ N := by
  sorry

end TauCetiRoadmap.MatroidKazhdanLusztigPolynomials
