import Mathlib

/-!
# Finite tensor and exact module categories: native target signatures

The definitions below retain finite length, finite-dimensional Homs, enough
projectives, and finitely many simple isomorphism classes. Exact module means
projective action, independently of exactness of the action functors. Theorems
with `sorry` are roadmap goals, not proofs. The right-module reconstruction of
3.2 requires the finite right algebra-object module carrier and the module
structure on an equivalence; these comparisons are not encoded by an unmarked
underlying category equivalence. The weaker right-exact action/reconstruction
interface of 3.3 is a separate construction in the README. OD elaboration evidence for these signatures is recorded separately
in the submission ledger.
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

end TauCetiRoadmap.FiniteTensorAndExactModuleCategories
