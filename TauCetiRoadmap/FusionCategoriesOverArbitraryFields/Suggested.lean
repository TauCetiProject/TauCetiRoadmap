import Mathlib
import TauCeti.CategoryTheory.Semisimple.Basic
import TauCeti.CategoryTheory.Semisimple.Rigid
import TauCeti.Algebra.BrauerGroup.Group

/-!
# Fusion categories over arbitrary fields: target signatures

The definitive specification is `README.md`. These are unproved roadmap targets, using `sorry`.
The categorical necessity headlines `rank_two_fourth_power`, `rank_two_number_field` and
`rank_two_real` use actual category, simple-object, endomorphism and biproduct carriers.
They do not assume the dimension restrictions they are meant to establish.

The scalar-extension category and its perfect-field Deligne product (Layer 2), the constructed
`D_Q^+` and `D_Q^-` (3.2), their equivalence classification (3.3), and the generic quaternion
existence witness (4.2) still need carriers. Their full specifications remain in the README.
The finite weight-one comparison uses BasedRingsAndFusionGradings 0.1, an open supplier absent
from this head; no second ordinary BasedRingData carrier is declared here.
-/

namespace TauCetiRoadmap.FusionCategoriesOverArbitraryFields

open Module CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory
open scoped BigOperators Classical

universe w v u

/-! ## Layer 0: positive bases and weak based rings -/

/-- A positive integral basis on an existing ring, allowing an infinite index set. -/
structure PositiveBasis (ι : Type u) (A : Type v) [Ring A] where
  basis : Basis ι ℤ A
  mul_nonneg : ∀ i j k, 0 ≤ basis.repr (basis i * basis j) k
  one_nonneg : ∀ i, 0 ≤ basis.repr 1 i

namespace PositiveBasis

variable {ι : Type u} {A : Type v} [Ring A] (B : PositiveBasis ι A)

/-- The coefficient of `b_k` in `b_i b_j`. -/
noncomputable def coeff (i j k : ι) : ℤ := B.basis.repr (B.basis i * B.basis j) k

/-- The functional summing coordinates supported by the unit. -/
noncomputable def tau : A →ₗ[ℤ] ℤ :=
  by
    classical
    exact B.basis.constr ℤ fun i ↦ if B.basis.repr 1 i = 0 then 0 else 1

/-- Unitality is separate from finiteness. -/
def IsUnital : Prop := ∃ i, B.basis i = 1

end PositiveBasis

/-- Involutive basis duality induced by a ring anti-isomorphism. -/
structure BasedDuality (ι : Type u) (A : Type v) [Ring A] extends PositiveBasis ι A where
  dual : Equiv.Perm ι
  dual_involutive : Function.Involutive dual
  anti : A ≃+* Aᵐᵒᵖ
  anti_basis : ∀ i, (anti (basis i)).unop = basis (dual i)

/-- Weak diagonal weights; symmetry is not an axiom for arbitrary index sets. -/
structure WeakBasedRingData (ι : Type u) (A : Type v) [Ring A] extends BasedDuality ι A where
  weight : ι → ℕ+
  tau_mul : ∀ i j, toPositiveBasis.tau (basis i * basis j) =
    if i = dual j then (weight i : ℤ) else 0

/-- The finite weight-one case is compared with the supplier's ordinary based-ring carrier. -/
def WeakBasedRingData.HasUnitWeights {ι : Type u} {A : Type v} [Ring A]
    (B : WeakBasedRingData ι A) : Prop := ∀ i, B.weight i = 1

/-- Finite weak fusion rings have symmetric weights. Infinite weak unital rings need not;
the finite non-basis-unit case is not asserted. -/
theorem WeakBasedRingData.weight_dual {ι : Type u} [Finite ι] {A : Type v} [Ring A]
    (B : WeakBasedRingData ι A) (hunit : B.toPositiveBasis.IsUnital) (i : ι) :
    B.weight (B.dual i) = B.weight i := sorry

/-! ## Layer 1: split objects and nonsplit weights -/

section Semisimple

variable (k : Type w) [Field k] {C : Type u} [Category.{v} C]
  [Preadditive C] [Linear k C]

/-- Splitness means that every endomorphism is a unique scalar. -/
def IsSplitObject (X : C) : Prop := Function.Bijective (algebraMap k (End X))

/-- Full endomorphism dimension; it equals the unit multiplicity only with split simple unit. -/
noncomputable def simpleEndWeight (X : C) [FiniteDimensional k (X ⟶ X)] : ℕ :=
  finrank k (X ⟶ X)

/-- For a simple object, splitness is equivalent to endomorphism dimension one. -/
theorem isSplitObject_iff_simpleEndWeight_eq_one (X : C) [Simple X]
    [FiniteDimensional k (X ⟶ X)] :
    IsSplitObject k X ↔ simpleEndWeight k X = 1 := sorry

variable [MonoidalCategory C] [RigidCategory C] [MonoidalPreadditive C] [MonoidalLinear k C]

/-- Every object and its right dual have the same endomorphism dimension. -/
theorem simpleEndWeight_rightDual (X : C)
    [FiniteDimensional k (X ⟶ X)] [FiniteDimensional k ((Xᘁ : C) ⟶ (Xᘁ : C))] :
    simpleEndWeight k (Xᘁ : C) = simpleEndWeight k X := sorry

end Semisimple

/-! ## Layers 3–4: categorical necessity headlines

[EG] Theorem 4.3 assumes a perfect field of characteristic different from two.
`NeZero (2 : k)` retains that source hypothesis. Centrality of End(X) is established by
the scalar-extension argument in README 3.1, not added as a premise to these headlines.
-/

section RankTwo

variable (k : Type w) [Field k] {C : Type u} [Category.{v} C] [Abelian C]
  [Linear k C] [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear k C]
  [RigidCategory C] [HasFiniteBiproducts C] [TauCeti.IsFiniteSemisimpleCategory C]
  [∀ X Y : C, FiniteDimensional k (X ⟶ Y)] [Simple (𝟙_ C)]

/-- [EG] Theorem 4.3(iii), (i): full fourth-power necessity and actual endomorphism dimension. -/
theorem rank_two_fourth_power [PerfectField k] [NeZero (2 : k)]
    (h1 : IsSplitObject k (𝟙_ C)) (X : C) [Simple X]
    (hX : IsEmpty (X ≅ 𝟙_ C))
    (hrank : ∀ S : C, Simple S → Nonempty (S ≅ 𝟙_ C) ∨ Nonempty (S ≅ X))
    (n : ℕ) (e : X ⊗ X ≅ ⨁ fun _ : Fin n => 𝟙_ C) :
    (∃ m : ℕ, n = 4 ^ m) ∧ finrank k (X ⟶ X) = n := sorry

/-- Necessity in [EG] Theorem 4.3(v) over every number field. The converse uses actual
quaternion division algebras from BorelRegulators 3.2. -/
theorem rank_two_number_field [NumberField k]
    (h1 : IsSplitObject k (𝟙_ C)) (X : C) [Simple X]
    (hX : IsEmpty (X ≅ 𝟙_ C))
    (hrank : ∀ S : C, Simple S → Nonempty (S ≅ 𝟙_ C) ∨ Nonempty (S ≅ X))
    (n : ℕ) (e : X ⊗ X ≅ ⨁ fun _ : Fin n => 𝟙_ C) :
    (n = 1 ∨ n = 4) ∧ finrank k (X ⟶ X) = n := sorry

end RankTwo

/-- Necessity in [EG] Theorem 4.3(v) over the real field, including the full
endomorphism dimension rather than the division-algebra degree. -/
theorem rank_two_real {C : Type u} [Category.{v} C] [Abelian C]
    [Linear ℝ C] [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear ℝ C]
    [RigidCategory C] [HasFiniteBiproducts C] [TauCeti.IsFiniteSemisimpleCategory C]
    [∀ X Y : C, FiniteDimensional ℝ (X ⟶ Y)] [Simple (𝟙_ C)]
    (h1 : IsSplitObject ℝ (𝟙_ C)) (X : C) [Simple X]
    (hX : IsEmpty (X ≅ 𝟙_ C))
    (hrank : ∀ S : C, Simple S → Nonempty (S ≅ 𝟙_ C) ∨ Nonempty (S ≅ X))
    (n : ℕ) (e : X ⊗ X ≅ ⨁ fun _ : Fin n => 𝟙_ C) :
    (n = 1 ∨ n = 4) ∧ finrank ℝ (X ⟶ X) = n := sorry

end TauCetiRoadmap.FusionCategoriesOverArbitraryFields
