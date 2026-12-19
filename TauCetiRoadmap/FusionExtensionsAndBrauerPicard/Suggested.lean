import Mathlib

/-!
# FusionExtensionsAndBrauerPicard: target signatures

The BrPic-centre isomorphism (1.1) needs invertible bimodule categories, their balanced
category products, coherent 2-group transport and marked braided autoequivalences. The
O3/O4 headlines (2.2/3.1/3.2) additionally need the product/associator-system carriers
constructed here. General group cohomology alone does not supply these data, and no
placeholder Prop fields stand in for their pentagon laws. The crossed classification
(4.1) needs Pic(B) and the braided G-crossed carrier from
TensorGroupActionsAndEquivariantization. None of these complete categorical carriers is
in the pinned libraries. TY construction is consumed from ConcreteFusionCategories 3.1
without a reverse dependency.

This file contains suggested forms, never an exhaustive checklist; README.md
is definitive. The prototype below states the actual monoidal-trivialization
condition used in 1.4. Its admitted goals are basic API obligations, not proofs
of Picard or centre comparison theorems whose carriers must first be built.
-/

namespace TauCetiRoadmap.FusionExtensionsAndBrauerPicard

open CategoryTheory

universe u v u' v'

variable {B : Type u} [Category.{v} B] [MonoidalCategory B]
  {D : Type u'} [Category.{v'} D] [MonoidalCategory D]

/-- DN's `trivializable def`, used in roadmap 1.4: a tensor natural
isomorphism on the embedded category, including unit and tensor compatibility.
The trivialization is existential, not additional marking data. -/
def TrivializableOn (i : B ⥤ D) (F : D ⥤ D) [i.Monoidal] [F.Monoidal] : Prop :=
  ∃ e : i ⋙ F ≅ i, NatTrans.IsMonoidal e.hom

/-- Basic API required by the subgroup construction in 1.4. -/
theorem trivializableOn_id (i : B ⥤ D) [i.Monoidal] :
    TrivializableOn i (𝟭 D) := by
  sorry

/-- Closure uses monoidal whiskering and composition of the trivializations. -/
theorem TrivializableOn.comp (i : B ⥤ D) (F G : D ⥤ D)
    [i.Monoidal] [F.Monoidal] [G.Monoidal]
    (hF : TrivializableOn i F) (hG : TrivializableOn i G) :
    TrivializableOn i (F ⋙ G) := by
  sorry

/-- Equivalence compatibility is essential: the unit and counit are monoidal. -/
theorem TrivializableOn.inverse (i : B ⥤ D) [i.Monoidal]
    (e : D ≌ D) [e.functor.Monoidal] [e.inverse.Monoidal] [e.IsMonoidal]
    (h : TrivializableOn i e.functor) :
    TrivializableOn i e.inverse := by
  sorry

/-- The condition descends to classes modulo tensor natural isomorphism. -/
theorem trivializableOn_iso_iff (i : B ⥤ D) (F G : D ⥤ D)
    [i.Monoidal] [F.Monoidal] [G.Monoidal]
    (e : F ≅ G) [NatTrans.IsMonoidal e.hom] :
    TrivializableOn i F ↔ TrivializableOn i G := by
  sorry

end TauCetiRoadmap.FusionExtensionsAndBrauerPicard
