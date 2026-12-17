import Mathlib
import TauCeti.CategoryTheory.Semisimple.Basic
import TauCeti.CategoryTheory.Semisimple.Rigid
import TauCeti.Algebra.BrauerGroup.Group

/-!
# Fusion categories over arbitrary fields: target signatures

This file is a prototype, not the roadmap. The definitive specification is `README.md`.
It gives names and signatures to the algebraic bottom layers which can already be stated against
the pinned libraries. `sorry` is permitted because these are targets rather than implementations.

The scalar-extension category, the categories `D_Q^+` and `D_Q^-`, and their marked equivalence
classification are absent carriers at the pin, so their theorems are specified in the README and
are not replaced here by weaker statements about rings or natural numbers.
-/

namespace TauCetiRoadmap.FusionCategoriesOverArbitraryFields

open Module CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory
open scoped BigOperators Classical

universe w v u

/-! ## Layer 0: positive bases and weak based rings -/

/-- A positive integral basis on an existing ring: products and the unit have nonnegative
coordinates. The ring structure is not bundled a second time. -/
structure PositiveBasis (ι : Type u) (A : Type v) [Ring A] where
  basis : Basis ι ℤ A
  mul_nonneg : ∀ i j k, 0 ≤ basis.repr (basis i * basis j) k
  one_nonneg : ∀ i, 0 ≤ basis.repr 1 i

namespace PositiveBasis

variable {ι : Type u} {A : Type v} [Ring A] (B : PositiveBasis ι A)

/-- The coefficient of `b_k` in `b_i b_j`. -/
noncomputable def coeff (i j k : ι) : ℤ := B.basis.repr (B.basis i * B.basis j) k

/-- The functional which sums the coordinates supported by the unit. -/
noncomputable def tau : A →ₗ[ℤ] ℤ :=
  by
    classical
    exact B.basis.constr ℤ fun i ↦ if B.basis.repr 1 i = 0 then 0 else 1

/-- A unital positive basis has the ring unit as one of its basis vectors. -/
def IsUnital : Prop := ∃ i, B.basis i = 1

end PositiveBasis

/-- Positive-basis data with an involutive basis duality induced by a ring anti-isomorphism. -/
structure BasedDuality (ι : Type u) (A : Type v) [Ring A] extends PositiveBasis ι A where
  dual : Equiv.Perm ι
  dual_involutive : Function.Involutive dual
  anti : A ≃+* Aᵐᵒᵖ
  anti_basis : ∀ i, (anti (basis i)).unop = basis (dual i)

/-- A weak based ring has a positive diagonal weight, rather than requiring every diagonal
coefficient to be one. -/
structure WeakBasedRingData (ι : Type u) (A : Type v) [Ring A] extends BasedDuality ι A where
  weight : ι → ℕ+
  tau_mul : ∀ i j, toPositiveBasis.tau (basis i * basis j) =
    if i = dual j then (weight i : ℤ) else 0

/-- Ordinary based rings are the weight-one specialization. -/
structure BasedRingData (ι : Type u) (A : Type v) [Ring A] extends BasedDuality ι A where
  tau_mul : ∀ i j, toPositiveBasis.tau (basis i * basis j) =
    if i = dual j then 1 else 0

/-- Every ordinary based ring canonically becomes a weak based ring. -/
def BasedRingData.toWeak {ι : Type u} {A : Type v} [Ring A]
    (B : BasedRingData ι A) : WeakBasedRingData ι A where
  toBasedDuality := B.toBasedDuality
  weight := fun _ ↦ 1
  tau_mul := B.tau_mul

/-- Dual basis indices have equal weak weights. -/
theorem WeakBasedRingData.weight_dual {ι : Type u} {A : Type v} [Ring A]
    (B : WeakBasedRingData ι A) (i : ι) : B.weight (B.dual i) = B.weight i := sorry

/-! ## Layer 1: split objects and nonsplit weights -/

section Semisimple

variable (k : Type w) [Field k] {C : Type u} [Category.{v} C]
  [Preadditive C] [Linear k C]

/-- An object is split when every endomorphism is a scalar, with uniqueness. -/
def IsSplitObject (X : C) : Prop := Function.Bijective (algebraMap k (End X))

/-- The weak weight of a simple object is the full vector-space dimension of its endomorphism
division algebra. -/
noncomputable def simpleEndWeight (X : C) [FiniteDimensional k (X ⟶ X)] : ℕ :=
  finrank k (X ⟶ X)

/-- For a simple object, splitness is equivalent to weak weight one. -/
theorem isSplitObject_iff_simpleEndWeight_eq_one (X : C) [Simple X]
    [FiniteDimensional k (X ⟶ X)] :
    IsSplitObject k X ↔ simpleEndWeight k X = 1 := sorry

variable [MonoidalCategory C] [RigidCategory C] [MonoidalPreadditive C] [MonoidalLinear k C]

/-- Dual simple objects have equal endomorphism weights. -/
theorem simpleEndWeight_rightDual (X : C) [Simple X]
    [FiniteDimensional k (X ⟶ X)] [FiniteDimensional k ((Xᘁ : C) ⟶ (Xᘁ : C))] :
    simpleEndWeight k (Xᘁ : C) = simpleEndWeight k X := sorry

end Semisimple

end TauCetiRoadmap.FusionCategoriesOverArbitraryFields
