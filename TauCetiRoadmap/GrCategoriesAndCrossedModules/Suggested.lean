import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Groupoid
import TauCeti.Algebra.Group.CrossedModule.QuotientCategory

/-!
# Gr-categories and crossed modules: suggested signatures

These signatures are aids, not an exhaustive checklist. The README is definitive.
Sính's classification in §1.3 needs §1.1's actual cocycle model and lifted
cochain comparison; Brown–Spencer §2.2 needs the group-object subcategory
of Cat specified in the README. Missing carriers are not bare propositions.

Prepared aided by Muse Spark and Codex.
-/

open CategoryTheory MonoidalCategory
universe u v u' v' w w'
namespace TauCetiRoadmap.GrCategoriesAndCrossedModules

/-- A monoidal groupoid with two-sided tensor inverses. -/
class IsGrCategory (C : Type u) [Groupoid.{v} C] [MonoidalCategory C] : Prop where
  exists_inv (X : C) :
    ∃ Y : C, Nonempty (X ⊗ Y ≅ 𝟙_ C) ∧ Nonempty (Y ⊗ X ≅ 𝟙_ C)

variable {C : Type u} {D : Type u'} [Groupoid.{v} C] [Groupoid.{v'} D]
  [MonoidalCategory C] [MonoidalCategory D]

/-- §1.2: bijections on components and unit automorphisms imply equivalence. -/
theorem isEquivalence_of_bijective [IsGrCategory C] [IsGrCategory D]
    (F : C ⥤ D) [F.Monoidal]
    (h₀ : Function.Bijective (Skeleton.monoidHom F))
    (h₁ : Function.Bijective (fun a : 𝟙_ C ⟶ 𝟙_ C => F.map a)) :
    F.IsEquivalence := by
  sorry

variable {T : Type w} {H : Type w'} [Group T] [Group H]
open TauCeti.CrossedModule.QuotientCategory

/-- §2.1: the native quotient groupoid admits the specified tensor. -/
theorem exists_monoidal (M : TauCeti.CrossedModule T H) :
    ∃ m : MonoidalCategory M.QuotientCategory,
      letI := m
      IsGrCategory M.QuotientCategory ∧
        (∀ X Y, (objEquiv M).symm (X ⊗ Y) =
          (objEquiv M).symm X * (objEquiv M).symm Y) ∧
        (∀ {X X' Y Y'} (f : X ⟶ X') (g : Y ⟶ Y'),
          label (f ⊗ₘ g) = label f * M.act ((objEquiv M).symm X) (label g)) := by
  sorry

end TauCetiRoadmap.GrCategoriesAndCrossedModules
