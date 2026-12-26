import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Groupoid
import TauCeti.Algebra.Group.CrossedModule.QuotientCategory
import TauCeti.Algebra.Category.CrossedModuleCat.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.Cat
import Mathlib.CategoryTheory.Monoidal.Grp

/-!
# Gr-categories and crossed modules: suggested signatures

These signatures are aids, not an exhaustive checklist. The README is definitive.
Sính's classification in §1.3 needs §1.1's actual cocycle model and lifted
cochain comparison. Brown–Spencer §2.2 is stated on the native bundled
crossed-module category and Mathlib's group objects in cartesian Cat.
The quotient-groupoid tensor signature fixes its unit, associator and
unitors as well as objects and arrows. The admitted signatures are
construction targets, not completed proofs.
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
    ∃ _ : MonoidalCategory M.QuotientCategory,
      IsGrCategory M.QuotientCategory ∧
        (objEquiv M).symm (𝟙_ M.QuotientCategory) = 1 ∧
        (∀ X Y : M.QuotientCategory, (objEquiv M).symm (X ⊗ Y) =
          (objEquiv M).symm X * (objEquiv M).symm Y) ∧
        (∀ {X X' Y Y' : M.QuotientCategory} (f : X ⟶ X') (g : Y ⟶ Y'),
          label (f ⊗ₘ g) = label f * M.act ((objEquiv M).symm X) (label g)) ∧
        (∀ X Y Z : M.QuotientCategory, label (α_ X Y Z).hom = (1 : T)) ∧
        (∀ X : M.QuotientCategory,
          label (λ_ X).hom = (1 : T) ∧ label (ρ_ X).hom = (1 : T)) := by
  sorry

/-- README 2.2: every internal group in Cat has an underlying groupoid. -/
theorem groupObject_isGroupoid (A : Grp Cat.{u, u}) : IsGroupoid A.X := by
  sorry

/-- README 2.2: the Brown–Spencer equivalence on native bundled categories. -/
theorem brownSpencer :
    Nonempty (TauCeti.CrossedModuleCat.{u} ≌ Grp Cat.{u, u}) := by
  sorry

end TauCetiRoadmap.GrCategoriesAndCrossedModules
