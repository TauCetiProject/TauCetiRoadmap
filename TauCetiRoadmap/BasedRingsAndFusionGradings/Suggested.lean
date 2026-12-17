import TauCeti.LinearAlgebra.Matrix.PerronFrobenius.Character
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Squarefree
import TauCeti.CategoryTheory.Semisimple.FrobeniusPerron
import Mathlib.LinearAlgebra.Trace
import Mathlib.RingTheory.Adjoin.Basic

/-!
# Based rings and fusion gradings: target signatures

The README is the specification. These signatures use a finite integral
basis; every data field and axiom has its mathematical meaning spelled out.
They state fusion-ring arithmetic and gradings, universal grading, positive
module bounds and complex semisimplicity for general finite based rings,
and categorical cyclotomic characters on the native `TauCeti.SplitK0`.
The categorical character/centre-induction and spherical-pivotalization
comparisons of 0.2 and 4.2 are proof targets, not missing statement carriers.
Central-series comparisons, regular eigenvectors and formal-codegree
definitions remain README targets without signatures in this file.
-/

namespace TauCetiRoadmap.BasedRingsAndFusionGradings

open scoped TensorProduct
universe u v w w'

/-- README 0.1 and 2.3: positive ring data without a duality or trace law. -/
structure PositiveRingData (ι : Type v) (A : Type u) [Fintype ι] [DecidableEq ι]
    [Ring A] where
  basis : Module.Basis ι ℤ A
  units : Finset ι
  unit_eq : (∑ i ∈ units, basis i) = 1
  coeff_nonneg : ∀ i j l, 0 ≤ basis.repr (basis i * basis j) l

/-- README 0.3: a single unit and a basis-permuting anti-automorphism.
No involutivity or Kronecker unit-coefficient identity is assumed. -/
structure DualPositiveRingData (ι : Type v) (A : Type u) [Fintype ι] [DecidableEq ι]
    [Ring A] where
  basis : Module.Basis ι ℤ A
  unitIndex : ι
  unit_eq : basis unitIndex = 1
  coeff_nonneg : ∀ i j l, 0 ≤ basis.repr (basis i * basis j) l
  dual : ι ≃ ι
  antiEquiv : A ≃+* Aᵐᵒᵖ
  antiEquiv_basis : ∀ i, antiEquiv (basis i) = MulOpposite.op (basis (dual i))
  right_dual_unit_pos : ∀ i, 0 < basis.repr (basis i * basis (dual i)) unitIndex
  left_dual_unit_pos : ∀ i, 0 < basis.repr (basis (dual i) * basis i) unitIndex

section PositiveRingTargets

variable {ι : Type v} {A : Type u} [Fintype ι] [DecidableEq ι] [Ring A]

/-- README 0.3: the right-transitivity convention of the native character API. -/
theorem dualPositive_right_transitive (D : DualPositiveRingData ι A) :
    ∀ j l, 0 < ∑ i, D.basis.repr (D.basis j * D.basis i) l := by
  sorry

/-- README 0.3: the separate left-transitivity identity. -/
theorem dualPositive_left_transitive (D : DualPositiveRingData ι A) :
    ∀ j l, 0 < ∑ i, D.basis.repr (D.basis i * D.basis j) l := by
  sorry

/-- README 0.3: uniqueness of the positive character gives dual invariance. -/
theorem dualPositive_character_dual (D : DualPositiveRingData ι A)
    (χ : A →+* ℝ) (hχ : ∀ i, 0 ≤ χ (D.basis i)) :
    ∀ i, χ (D.basis (D.dual i)) = χ (D.basis i) := by
  sorry

/-- README 2.3: the unital positive matrix action, with no dual-transpose law. -/
structure PositiveRingModule (B : PositiveRingData ι A) (n : ℕ) where
  action : ι → Matrix (Fin n) (Fin n) ℤ
  nonneg : ∀ i x y, 0 ≤ action i x y
  unit_action : (∑ i ∈ B.units, action i) = 1
  mul_action : ∀ i j, action i * action j =
    ∑ l, B.basis.repr (B.basis i * B.basis j) l • action l

/-- README 2.3: no nonempty proper coordinate span is invariant. -/
def PositiveRingModule.IsIrreducible {B : PositiveRingData ι A} {n : ℕ}
    (M : PositiveRingModule B n) : Prop :=
  ∀ s : Finset (Fin n), s.Nonempty → s ≠ Finset.univ →
    ∃ i x y, x ∈ s ∧ y ∉ s ∧ 0 < M.action i y x

/-- README 2.3: largest coefficient of the square of the basis sum. -/
noncomputable def PositiveRingData.moduleBound (B : PositiveRingData ι A) : ℕ :=
  Finset.univ.sup fun l =>
    Int.toNat (B.basis.repr ((∑ i, B.basis i) * (∑ i, B.basis i)) l)

/-- README 2.3: explicit rank and entry bounds for every irreducible positive action.
This is a derived generalization of the based-ring bound, not a quoted EGNO statement. -/
theorem positive_ring_module_explicit_bound (B : PositiveRingData ι A)
    (n : ℕ) (hn : 0 < n) (M : PositiveRingModule B n) (hirr : M.IsIrreducible) :
    n ≤ B.moduleBound ∧ ∀ i x y, M.action i x y ≤ (B.moduleBound : ℤ) ^ 2 := by
  sorry

end PositiveRingTargets

/-- README 0.1: finite based-ring data, allowing a multifusion unit. -/
structure BasedRingData (ι : Type v) (A : Type u) [Fintype ι] [DecidableEq ι]
    [Ring A] where
  basis : Module.Basis ι ℤ A
  units : Finset ι
  unit_eq : (∑ i ∈ units, basis i) = 1
  dual : ι → ι
  dual_involutive : Function.Involutive dual
  coeff_nonneg : ∀ i j l, 0 ≤ basis.repr (basis i * basis j) l
  unit_coeff : ∀ i j, (∑ u ∈ units, basis.repr (basis i * basis j) u) =
    if j = dual i then 1 else 0
  dual_coeff : ∀ i j l, basis.repr (basis (dual j) * basis (dual i)) (dual l) =
    basis.repr (basis i * basis j) l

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

/-- README 1.2; EGNO Corollary 3.3.10: dimension one means a basis inverse. -/
theorem dimension_one_iff_basis_inverse (hχ : ∀ i, 0 ≤ χ (R.basis i)) (i : ι) :
    χ (R.basis i) = 1 ↔
      R.basis i * R.basis (R.dual i) = 1 ∧
      R.basis (R.dual i) * R.basis i = 1 := by
  sorry

/-- README 1.2; EGNO Corollary 3.3.16, using Proposition 3.3.15 and Lemma 3.3.14. -/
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

/-- README 3.2: universal grading with uniqueness of the degree-preserving group map. -/
theorem exists_universal_grading :
    ∃ (U : Type v) (_ : Group U) (u : FaithfulGrading R U),
      ∀ (G : Type v) [Group G] (d : FaithfulGrading R G),
        ∃! π : U →* G, ∀ i, d.degree i = π (u.degree i) := by
  sorry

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

/-- Unital matrix action; the categorical transpose law is not assumed. -/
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

/-- The fusion-ring case of README 2.2. -/
theorem positive_module_bound :
    ∃ B : ℕ, ∀ n : ℕ, 0 < n → ∀ M : PositiveModule R n,
      M.IsIrreducible → n ≤ B ∧ ∀ i x y, M.action i x y ≤ B := by
  sorry

include R in
/-- The fusion-ring case of README 4.1. -/
theorem complexification_isSemisimpleRing :
    IsSemisimpleRing (ℂ ⊗[ℤ] A) := by
  sorry

/-- README 2.2: a positive module over a general finite based ring. -/
structure PositiveBasedModule (B : BasedRingData ι A) (n : ℕ) where
  action : ι → Matrix (Fin n) (Fin n) ℤ
  nonneg : ∀ i x y, 0 ≤ action i x y
  unit_action : (∑ i ∈ B.units, action i) = 1
  mul_action : ∀ i j, action i * action j =
    ∑ l, B.basis.repr (B.basis i * B.basis j) l • action l

/-- No nonempty proper coordinate span is invariant. -/
def PositiveBasedModule.IsIrreducible {B : BasedRingData ι A} {n : ℕ}
    (M : PositiveBasedModule B n) : Prop :=
  ∀ s : Finset (Fin n), s.Nonempty → s ≠ Finset.univ →
    ∃ i x y, x ∈ s ∧ y ∉ s ∧ 0 < M.action i y x

/-- README 2.2; EGNO Proposition 3.4.6, including multifusion based rings. -/
theorem positive_based_module_bound (B : BasedRingData ι A) :
    ∃ bound : ℕ, ∀ n : ℕ, 0 < n → ∀ M : PositiveBasedModule B n,
      M.IsIrreducible → n ≤ bound ∧ ∀ i x y, M.action i x y ≤ bound := by
  sorry

/-- README 4.1: complexification of a finite based ring, including multifusion rings. -/
theorem basedRing_complexification_isSemisimpleRing (B : BasedRingData ι A) :
    IsSemisimpleRing (ℂ ⊗[ℤ] A) := by
  sorry

section CategoricalCharacters

open TauCeti CategoryTheory CategoryTheory.Limits MonoidalCategory

variable (k : Type w') [Field k] [IsAlgClosed k] [CharZero k]
  (C : Type u) [Category.{v} C] [Abelian C] [MonoidalCategory C]
  [MonoidalPreadditive C] [RigidCategory C] [Linear k C] [MonoidalLinear k C]
  [IsFiniteSemisimpleCategory C] [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]
  [Simple (𝟙_ C)] [EssentiallySmall.{w} C] [Finite (SimpleClasses C)]
  (E : Type*) [AddCommGroup E] [Module k E] [FiniteDimensional k E] [Nontrivial E]

/-- README 4.2; EGNO Theorem 9.3.11: one root of unity contains all character values. -/
theorem cyclotomic_character_values
    (ρ : TauCeti.SplitK0 C →+* Module.End k E)
    (hirr : ∀ S : Submodule k E,
      (∀ a x, x ∈ S → ρ a x ∈ S) → S = ⊥ ∨ S = ⊤) :
    ∃ (ξ : k) (n : ℕ), 0 < n ∧ ξ ^ n = 1 ∧
      ∀ S : SimpleClasses C,
        LinearMap.trace k E (ρ (TauCeti.SplitK0.simpleBasis C S)) ∈
          Algebra.adjoin ℤ ({ξ} : Set k) := by
  sorry

end CategoricalCharacters

end TauCetiRoadmap.BasedRingsAndFusionGradings
