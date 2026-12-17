import Mathlib.CategoryTheory.Monoidal.Functor
import TauCeti.CategoryTheory.Monoidal.Envelope.Quotient.Basic

/-!
# Functoriality of tensor-category semisimplification: native acceptance carriers

The definitive specification is `README.md`. The pinned Tau Ceti already has
tensor ideals and their monoidal quotients. This file records the native
factorization shape required of a functor that descends to semisimplifications,
and the section shape of a splitting of the quotient functor.

The trace pairing, categorical radical, finite-group equivariantization,
Tannakian reconstruction and dimension-scaling right-adjoint criterion are
roadmap targets. They are not replaced here by arbitrary predicates claiming
those theorems.
-/

namespace TauCetiRoadmap.TensorCategorySemisimplificationFunctoriality

open CategoryTheory
open TauCeti

universe u₁ v₁ u₂ v₂

variable {C : Type u₁} [Category.{v₁} C] [Preadditive C]
  [MonoidalCategory C] [MonoidalPreadditive C]
variable {D : Type u₂} [Category.{v₂} D] [Preadditive D]
  [MonoidalCategory D] [MonoidalPreadditive D]

/-- A functor preserves two chosen tensor ideals when it maps every morphism
in the source ideal into the target ideal. For negligible ideals, this is the
precise descent obligation in Etingof--Ostrik §§3.2--3.3. -/
def PreservesMonoidalIdeal (F : C ⥤ D) (I : MonoidalIdeal C)
    (J : MonoidalIdeal D) : Prop :=
  ∀ (X Y : C) (f : X ⟶ Y), f ∈ I.hom X Y → F.map f ∈ J.hom (F.obj X) (F.obj Y)

theorem preservesMonoidalIdeal_id (I : MonoidalIdeal C) :
    PreservesMonoidalIdeal (𝟭 C) I I := by
  intro X Y f hf
  simpa using hf

theorem PreservesMonoidalIdeal.comp {E : Type*} [Category E] [Preadditive E]
    [MonoidalCategory E] [MonoidalPreadditive E]
    {F : C ⥤ D} {G : D ⥤ E} {I : MonoidalIdeal C} {J : MonoidalIdeal D}
    {K : MonoidalIdeal E} (hF : PreservesMonoidalIdeal F I J)
    (hG : PreservesMonoidalIdeal G J K) :
    PreservesMonoidalIdeal (F ⋙ G) I K := by
  intro X Y f hf
  exact hG _ _ _ (hF _ _ _ hf)

/-- The native factorization shape of a monoidal functor through two monoidal
quotients. The mathematical criteria producing this datum are roadmap targets. -/
structure MonoidalQuotientDescent (F : C ⥤ D) [F.Monoidal]
    (I : MonoidalIdeal C) (J : MonoidalIdeal D) where
  descended : MonoidalQuotient I ⥤ MonoidalQuotient J
  descendedMonoidal : Nonempty descended.Monoidal
  commutes : Nonempty
    (toMonoidalQuotient I ⋙ descended ≅ F ⋙ toMonoidalQuotient J)

/-- A monoidal section of a functor. Applied to the semisimplification
quotient, this is the André--Kahn splitting interface. -/
structure MonoidalSplitting (S : C ⥤ D) [S.Monoidal] where
  section_ : D ⥤ C
  sectionMonoidal : Nonempty section_.Monoidal
  rightInverse : Nonempty (section_ ⋙ S ≅ 𝟭 D)

end TauCetiRoadmap.TensorCategorySemisimplificationFunctoriality
