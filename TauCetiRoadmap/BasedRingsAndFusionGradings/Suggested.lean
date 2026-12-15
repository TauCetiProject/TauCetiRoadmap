import TauCeti.LinearAlgebra.Matrix.PerronFrobenius.Character
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Squarefree

/-!
# Based rings and fusion gradings: representative signatures

The README is the specification. These signatures use a finite integral
basis; every data field and axiom has its mathematical meaning spelled out.
They cover fusion-ring arithmetic, module bounds, gradings and complex
semisimplicity. Multifusion-unit and categorical cyclotomic comparisons need
the finite fusion realization and irreducible-character/centre-induction
comparison of README 0.2 and 4.2, including spherical-pivotalization descent.
SplitK0 itself is native; those comparison interfaces are not supplied by
this representative signature file and are not replaced by an arbitrary Prop.
-/

namespace TauCetiRoadmap.BasedRingsAndFusionGradings

open scoped TensorProduct
universe u v

/-- Fusion-ring data of README 0.1 on an ordinary ring carrier. -/
structure FusionRingData (ι : Type v) (A : Type u) [Fintype ι] [DecidableEq ι]
    [Ring A] where
  basis : Module.Basis ι ℤ A
  unitIndex : ι
  unit_eq : basis unitIndex = 1
  dual : ι → ι
  dual_involutive : Function.Involutive dual
  coeff_nonneg : ∀ i j l, 0 ≤ basis.repr (basis i * basis j) l
  unit_coeff : ∀ i j, basis.repr (basis i * basis j) unitIndex =
    if j = dual i then 1 else 0
  dual_coeff : ∀ i j l, basis.repr (basis (dual j) * basis (dual i)) (dual l) =
    basis.repr (basis i * basis j) l
  right_transitive : ∀ j l, 0 < ∑ i, basis.repr (basis j * basis i) l

variable {ι : Type v} {A : Type u} [Fintype ι] [DecidableEq ι] [Ring A]
  (R : FusionRingData ι A) (χ : A →+* ℝ)

/-- README 1.2: dimension one means a basis inverse, not merely a ring unit. -/
theorem dimension_one_iff_basis_inverse (hχ : ∀ i, 0 ≤ χ (R.basis i)) (i : ι) :
    χ (R.basis i) = 1 ↔
      R.basis i * R.basis (R.dual i) = 1 ∧
      R.basis (R.dual i) * R.basis i = 1 := by
  sorry

/-- README 1.2; EGNO Corollary 3.3.10. -/
theorem dimension_lt_two (hχ : ∀ i, 0 ≤ χ (R.basis i)) (i : ι)
    (hi : χ (R.basis i) < 2) :
    ∃ n : ℕ, 3 ≤ n ∧ χ (R.basis i) = 2 * Real.cos (Real.pi / n) := by
  sorry

/-- Total FP dimension used in README 1.2 and 3.1–3.3. -/
noncomputable def fpDimension : ℝ := ∑ i, χ (R.basis i) ^ 2

/-- A faithful grading respects all nonzero product coefficients. -/
structure FaithfulGrading (G : Type*) [Group G] where
  degree : ι → G
  surjective : Function.Surjective degree
  unit_degree : degree R.unitIndex = 1
  mul_degree : ∀ i j l, R.basis.repr (R.basis i * R.basis j) l ≠ 0 →
    degree l = degree i * degree j

/-- README 3.1: total dimension is the group order times the neutral dimension. -/
theorem graded_dimension (hχ : ∀ i, 0 ≤ χ (R.basis i))
    (G : Type*) [Group G] [Fintype G] [DecidableEq G]
    (d : FaithfulGrading R G) :
    fpDimension R χ = (Fintype.card G : ℝ) *
      ∑ i, if d.degree i = 1 then χ (R.basis i) ^ 2 else 0 := by
  sorry

/-- README 3.3: elementary abelian square-class grading with explicit arithmetic. -/
theorem square_class_grading (hχ : ∀ i, 0 ≤ χ (R.basis i))
    (hweak : ∃ N : ℕ, fpDimension R χ = N) :
    ∃ n : ℕ, ∃ degree : ι → (Fin n → ZMod 2),
      Function.Surjective degree ∧ degree R.unitIndex = 0 ∧
      (∀ i j l, R.basis.repr (R.basis i * R.basis j) l ≠ 0 →
        degree l = degree i + degree j) ∧
      ∃ squareClass : (Fin n → ZMod 2) → ℕ,
        Function.Injective squareClass ∧ squareClass 0 = 1 ∧
        (∀ g, 0 < squareClass g ∧ Squarefree (squareClass g)) ∧
        ∀ i, ∃ m : ℕ,
          χ (R.basis i) = m * Real.sqrt (squareClass (degree i)) := by
  sorry

/-- README 3.3: odd total dimension forces integral basis dimensions. -/
theorem integral_of_odd_total_dimension (hχ : ∀ i, 0 ≤ χ (R.basis i))
    (N : ℕ) (hN : fpDimension R χ = N) (hodd : Odd N) :
    ∀ i, ∃ m : ℕ, χ (R.basis i) = m := by
  sorry

/-- Actual unital matrix action; the categorical transpose law is not assumed. -/
structure PositiveModule (n : ℕ) where
  action : ι → Matrix (Fin n) (Fin n) ℤ
  nonneg : ∀ i x y, 0 ≤ action i x y
  unit_action : action R.unitIndex = 1
  mul_action : ∀ i j, action i * action j =
    ∑ l, R.basis.repr (R.basis i * R.basis j) l • action l

/-- No nonempty proper coordinate span is invariant. -/
def PositiveModule.IsIrreducible {n : ℕ} (M : PositiveModule R n) : Prop :=
  ∀ s : Finset (Fin n), s.Nonempty → s ≠ Finset.univ →
    ∃ i x y, x ∈ s ∧ y ∉ s ∧ 0 < M.action i y x

/-- README 2.2: bounded ranks and entries imply finiteness up to basis permutations. -/
theorem positive_module_bound :
    ∃ B : ℕ, ∀ n : ℕ, 0 < n → ∀ M : PositiveModule R n,
      M.IsIrreducible → n ≤ B ∧ ∀ i x y, M.action i x y ≤ B := by
  sorry

include R in
/-- README 4.1: complexification of a finite based ring is semisimple. -/
theorem complexification_isSemisimpleRing :
    IsSemisimpleRing (ℂ ⊗[ℤ] A) := by
  sorry

end TauCetiRoadmap.BasedRingsAndFusionGradings
