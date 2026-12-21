import Mathlib

/-!
# Finite tensor and exact module categories: native target signatures

The README is the roadmap. `IsFiniteLinear`, `IsFiniteLinearAction` and
`IsExactModule` encode respectively its finite-category, action-exactness,
and projective-action conditions. Theorems with `sorry` are target
statements, not proofs: projective/injective comparison (2.1), exact module
functors (2.2), internal-Hom representability (3.1), and exactness from an
action right exact in C (3.3).

The finite Deligne product (0.4) is not stated here because the pins have no
carrier with its right-exact bilinear universal property. The regular-object
and dimension constructions (0.5) need the projective-cover Grothendieck
module with real coefficients and its finite-tensor FP character; the
existing split fusion-ring character does not provide this general carrier.
Right-module reconstruction (3.2) needs finite right algebra-object modules
with the left C-action and the module structure on the equivalence. These
constructions remain targets in the README.
-/

open CategoryTheory CategoryTheory.Limits
open CategoryTheory.MonoidalCategory

universe u v u₁ v₁ u₂ v₂

namespace TauCetiRoadmap.FiniteTensorAndExactModuleCategories

/-- Finite linear abelian categories, with an explicit finite simple family. -/
structure IsFiniteLinear (k : Type*) [Field k] (C : Type u) [Category.{v} C]
    [Abelian C] [Linear k C] : Prop where
  finite_hom : ∀ X Y : C, FiniteDimensional k (X ⟶ Y)
  artinian : ∀ X : C, IsArtinianObject X
  noetherian : ∀ X : C, IsNoetherianObject X
  enough_projectives : EnoughProjectives C
  finite_simples : ∃ (ι : Type u) (_ : Fintype ι) (S : ι → C),
    (∀ i, Simple (S i)) ∧ ∀ X : C, Simple X → ∃ i, Nonempty (X ≅ S i)

/-- The finite module action is linear and exact in both variables. -/
def IsFiniteLinearAction (k : Type*) [Field k]
    (C : Type u) [Category.{v} C] [MonoidalCategory C] [Abelian C] [Linear k C]
    (M : Type u₁) [Category.{v₁} M] [Abelian M] [Linear k M]
    [MonoidalLeftAction C M] : Prop :=
  (∀ m : M, (MonoidalLeftAction.actionRight C m).Linear k) ∧
  (∀ X : C, (MonoidalLeftAction.actionLeft M X).Linear k) ∧
  (∀ m : M, PreservesFiniteLimits (MonoidalLeftAction.actionRight C m)) ∧
  (∀ m : M, PreservesFiniteColimits (MonoidalLeftAction.actionRight C m)) ∧
  (∀ X : C, PreservesFiniteLimits (MonoidalLeftAction.actionLeft M X)) ∧
  (∀ X : C, PreservesFiniteColimits (MonoidalLeftAction.actionLeft M X))

/-- Exactness is the projectivity condition of EGNO Definition 7.5.1. -/
def IsExactModule (C : Type u) [Category.{v} C] [MonoidalCategory C]
    (M : Type u₁) [Category.{v₁} M] [MonoidalLeftAction C M] : Prop :=
  ∀ (P : C) (m : M), Projective P →
    Projective (MonoidalLeftActionStruct.actionObj P m)

variable (k : Type*) [Field k] [IsAlgClosed k]
variable (C : Type u) [Category.{v} C] [MonoidalCategory C] [RigidCategory C]
  [Abelian C] [MonoidalPreadditive C] [Linear k C] [MonoidalLinear k C]
  [Simple (𝟙_ C)]
variable (M : Type u₁) [Category.{v₁} M] [Abelian M] [Linear k M]
  [MonoidalLeftAction C M]

/-- EGNO Corollary 7.6.4, retaining the finite/action hypotheses. -/
theorem projective_iff_injective (hC : IsFiniteLinear k C)
    (hM : IsFiniteLinear k M) (hact : IsFiniteLinearAction k C M)
    (hexact : IsExactModule C M) (m : M) : Projective m ↔ Injective m := by
  sorry

/-- EGNO Proposition 7.6.9: an additive module functor with exact source is exact. -/
theorem module_functor_exact
    (N : Type u₂) [Category.{v₂} N] [Abelian N] [Linear k N]
    [MonoidalLeftAction C N] (F : M ⥤ N) [F.Additive] [F.LeftLinear C]
    (hC : IsFiniteLinear k C) (hM : IsFiniteLinear k M) (hN : IsFiniteLinear k N)
    (hactM : IsFiniteLinearAction k C M) (hactN : IsFiniteLinearAction k C N)
    (hexact : IsExactModule C M) :
    PreservesFiniteLimits F ∧ PreservesFiniteColimits F := by
  sorry

/-- Section 3.1: the internal Hom represents X ↦ Hom(X ⋅ m, n). -/
theorem internalHom_representable (hC : IsFiniteLinear k C) (hM : IsFiniteLinear k M)
    (hlin : ∀ m : M, (MonoidalLeftAction.actionRight C m).Linear k)
    (hrex : ∀ m : M, PreservesFiniteColimits (MonoidalLeftAction.actionRight C m))
    (m n : M) :
    ((MonoidalLeftAction.actionRight C m).op ⋙ yoneda.obj n).IsRepresentable := by
  sorry

/-- Section 3.3, DSPS Corollary 2.26: the weaker action is exact in both variables. -/
theorem action_exact_of_rightExact (hC : IsFiniteLinear k C) (hM : IsFiniteLinear k M)
    (hlin : ∀ m : M, (MonoidalLeftAction.actionRight C m).Linear k)
    (hlin' : ∀ X : C, (MonoidalLeftAction.actionLeft M X).Linear k)
    (hrex : ∀ m : M, PreservesFiniteColimits (MonoidalLeftAction.actionRight C m)) :
    IsFiniteLinearAction k C M := by
  sorry

end TauCetiRoadmap.FiniteTensorAndExactModuleCategories
