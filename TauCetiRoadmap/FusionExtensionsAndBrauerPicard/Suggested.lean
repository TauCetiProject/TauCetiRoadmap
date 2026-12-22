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
condition used in 1.4. Its four admitted basic API signatures are sanity checks
of this definition using Mathlib's monoidal natural-transformation instances.
The finite BrPic(C) ≅ Aut_br(Z(C)) comparison (1.3) and
Pic(C) ≅ Aut_br(Z(C); C₊) comparison (1.4) need invertible module and bimodule
categories and their balanced products. The crossed-module comparison and the
factorizable Pic(C) ≅ Aut_br(C) theorem (1.5) additionally need the group Aut_br.
These carriers must first be built; no headline signature is given here.
-/

namespace TauCetiRoadmap.FusionExtensionsAndBrauerPicard

open CategoryTheory

universe u v u' v'

variable {B : Type u} [Category.{v} B] [MonoidalCategory B]
  {D : Type u'} [Category.{v'} D] [MonoidalCategory D]

/-- DN Definition 2.1, used in roadmap 1.4: a tensor natural
isomorphism on the embedded category, including unit and tensor compatibility.
The trivialization is existential, not additional marking data. -/
def TrivializableOn (i : B ⥤ D) (F : D ⥤ D) [i.Monoidal] [F.Monoidal] : Prop :=
  ∃ e : i ⋙ F ≅ i, NatTrans.IsMonoidal e.hom

/-- Identity sanity check of the definition, using the monoidal right unitor. -/
theorem trivializableOn_id (i : B ⥤ D) [i.Monoidal] :
    TrivializableOn i (𝟭 D) := by
  sorry

/-- Product sanity check using monoidal whiskering and composition. -/
theorem TrivializableOn.comp (i : B ⥤ D) (F G : D ⥤ D)
    [i.Monoidal] [F.Monoidal] [G.Monoidal]
    (hF : TrivializableOn i F) (hG : TrivializableOn i G) :
    TrivializableOn i (F ⋙ G) := by
  sorry

/-- Inverse sanity check: equivalence compatibility makes unit and counit monoidal. -/
theorem TrivializableOn.inverse (i : B ⥤ D) [i.Monoidal]
    (e : D ≌ D) [e.functor.Monoidal] [e.inverse.Monoidal] [e.IsMonoidal]
    (h : TrivializableOn i e.functor) :
    TrivializableOn i e.inverse := by
  sorry

/-- Representative-invariance sanity check under a tensor natural isomorphism. -/
theorem trivializableOn_iso_iff (i : B ⥤ D) (F G : D ⥤ D)
    [i.Monoidal] [F.Monoidal] [G.Monoidal]
    (e : F ≅ G) [NatTrans.IsMonoidal e.hom] :
    TrivializableOn i F ↔ TrivializableOn i G := by
  sorry

end TauCetiRoadmap.FusionExtensionsAndBrauerPicard
