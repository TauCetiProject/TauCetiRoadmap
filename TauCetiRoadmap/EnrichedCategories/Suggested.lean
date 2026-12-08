module

public import Mathlib

/-!
# Enriched categories: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It suggests forms,
against Mathlib only, for the following.

* `CenterUnitGradedNatTrans`, the `V`-natural transformations of the README Conventions and §1.1.1,
  for `V` monoidal: Mathlib's `GradedNatTrans` at the unit of the Drinfeld center. Its identity
  `CenterUnitGradedNatTrans.id` and whiskerings `CenterUnitGradedNatTrans.whiskerLeft` and
  `CenterUnitGradedNatTrans.whiskerRight` (§1.1.1) are complete definitions. Its vertical composite
  is given by its components `CenterUnitGradedNatTrans.vcompApp` and the statement
  `CenterUnitGradedNatTrans.vcompApp_naturality` that they are `V`-natural.
* `CenterUnitGradedNatTrans.toEnrichedNatTrans`, the underlying natural transformation (§1.1.2), a
  complete definition, and the statements that it is injective (`toEnrichedNatTrans_injective`, a
  sanity check), and bijective when `𝟙_ V` is a separator (`toEnrichedNatTrans_bijective`).
* `IsEnrichedFullyFaithful` and the statement `IsEnrichedFullyFaithful.full_and_faithful_forget`
  that the underlying functor of a `V`-fully faithful `V`-functor is fully faithful (§1.3.1).
* `enrichedCatCategory`, the category of `V`-categories and `V`-functors on Mathlib's
  `EnrichedCat V`. It stands in for Tau Ceti's `CategoryTheory.EnrichedCat.category` (README,
  supplier contracts), which has the same morphisms, identities and composition.
* The fourth headline theorem: the category of small `V`-categories is cocomplete
  (`hasColimits_enrichedCat`, §7.2.1) and locally presentable (`isLocallyPresentable_enrichedCat`,
  §7.2.2).
* Private lemmas `naturality_precomp`, `naturality_postcomp`, `naturality_eId` and
  `naturality_unit`, the `V`-naturality square written with the unitors, used in the proofs of these
  definitions.

The first three headline theorems are not stated. The functor `V`-category and the Yoneda lemma
(§3.2, §3.3), the description of tensored and cotensored `V`-categories by closed actions (§4.2) and
the `V`-adjoints of restriction (§6.2) are statements about the functor `V`-category `[C, D]`
(§3.2.1) and the classes `HasTensors` and `HasCotensors` (§4.1.1), which are constructions of this
roadmap. The strict 2-category of §1.1.1 has no signature here: it is an instance of Mathlib's
`Bicategory.Strict` on a type synonym of `EnrichedCat V`, assembled from the declarations below, and
the `V`-adjunctions and `V`-equivalences of §1.3.1 are Mathlib's `Bicategory.Adjunction` and
`Bicategory.Equivalence` in it.
-/

public section

namespace TauCetiRoadmap.EnrichedCategories

open CategoryTheory MonoidalCategory Limits

universe w v u u' u'' u'''

section NatTrans

variable (V : Type v) [Category.{w} V] [MonoidalCategory V]
  {B : Type u''} [EnrichedCategory V B] {C : Type u} [EnrichedCategory V C]
  {D : Type u'} [EnrichedCategory V D] {E : Type u'''} [EnrichedCategory V E]

/-- `V`-natural transformations between `V`-functors, for `V` monoidal (README Conventions and
§1.1.1; Kelly, §1.2, (1.7)): families of maps `𝟙_ V ⟶ (F X ⟶[V] G X)` with the `V`-naturality
square. This is Mathlib's `GradedNatTrans` at the unit of the Drinfeld center, whose
half-braiding is `λ_ U ≪≫ (ρ_ U).symm`. Mathlib's `EnrichedNatTrans F G` is instead a natural
transformation of the underlying ordinary functors. -/
abbrev CenterUnitGradedNatTrans (F G : EnrichedFunctor V C D) :=
  GradedNatTrans (𝟙_ (Center V)) F G

/-- A `V`-functor is `V`-fully faithful when its action on hom objects is an isomorphism. (README
§1.3.1; Kelly, §1.2.) -/
def IsEnrichedFullyFaithful (F : EnrichedFunctor V C D) : Prop :=
  ∀ X Y : C, IsIso (F.map X Y)

variable {V}

/-- The `V`-naturality square of `GradedNatTrans` at `𝟙_ (Center V)`, written with the unitors and
precomposed with a morphism `p : U ⟶ (X ⟶[V] Y)`. -/
private theorem naturality_precomp (F G : EnrichedFunctor V C D) {X Y : C} {U : V}
    (p : U ⟶ (X ⟶[V] Y)) (aX : 𝟙_ V ⟶ F.obj X ⟶[V] G.obj X)
    (aY : 𝟙_ V ⟶ F.obj Y ⟶[V] G.obj Y)
    (h : ((λ_ (X ⟶[V] Y)).hom ≫ (ρ_ (X ⟶[V] Y)).inv) ≫
        (F.map X Y ⊗ₘ aY) ≫ eComp V (F.obj X) (F.obj Y) (G.obj Y) =
      (aX ⊗ₘ G.map X Y) ≫ eComp V (F.obj X) (G.obj X) (G.obj Y)) :
    ((λ_ U).hom ≫ (ρ_ U).inv) ≫
        ((p ≫ F.map X Y) ⊗ₘ aY) ≫ eComp V (F.obj X) (F.obj Y) (G.obj Y) =
      (aX ⊗ₘ (p ≫ G.map X Y)) ≫ eComp V (F.obj X) (G.obj X) (G.obj Y) := by
  rw [Category.assoc, ← Iso.eq_inv_comp, rightUnitor_inv_comp_tensorHom_assoc,
    leftUnitor_inv_comp_tensorHom_assoc] at h
  rw [Category.assoc, ← Iso.eq_inv_comp, rightUnitor_inv_comp_tensorHom_assoc,
    leftUnitor_inv_comp_tensorHom_assoc, Category.assoc, Category.assoc, h]

/-- The `V`-naturality square of §1.1.1 followed by a `V`-functor `H`. -/
private theorem naturality_postcomp (F G : EnrichedFunctor V C D) (H : EnrichedFunctor V D E)
    (X Y : C) (aX : 𝟙_ V ⟶ F.obj X ⟶[V] G.obj X) (aY : 𝟙_ V ⟶ F.obj Y ⟶[V] G.obj Y)
    (h : ((λ_ (X ⟶[V] Y)).hom ≫ (ρ_ (X ⟶[V] Y)).inv) ≫
        (F.map X Y ⊗ₘ aY) ≫ eComp V (F.obj X) (F.obj Y) (G.obj Y) =
      (aX ⊗ₘ G.map X Y) ≫ eComp V (F.obj X) (G.obj X) (G.obj Y)) :
    ((λ_ (X ⟶[V] Y)).hom ≫ (ρ_ (X ⟶[V] Y)).inv) ≫
        ((F.map X Y ≫ H.map (F.obj X) (F.obj Y)) ⊗ₘ (aY ≫ H.map (F.obj Y) (G.obj Y))) ≫
          eComp V (H.obj (F.obj X)) (H.obj (F.obj Y)) (H.obj (G.obj Y)) =
      ((aX ≫ H.map (F.obj X) (G.obj X)) ⊗ₘ (G.map X Y ≫ H.map (G.obj X) (G.obj Y))) ≫
        eComp V (H.obj (F.obj X)) (H.obj (G.obj X)) (H.obj (G.obj Y)) := by
  rw [← tensorHom_comp_tensorHom, ← tensorHom_comp_tensorHom]
  simp only [Category.assoc]
  rw [← H.map_comp, ← H.map_comp]
  simpa only [Category.assoc] using h =≫ H.map (F.obj X) (G.obj Y)

/-- The `V`-naturality square of §1.1.1 for the components `eId`. -/
private theorem naturality_eId (F : EnrichedFunctor V C D) (X Y : C) :
    ((λ_ (X ⟶[V] Y)).hom ≫ (ρ_ (X ⟶[V] Y)).inv) ≫
        (F.map X Y ⊗ₘ eId V (F.obj Y)) ≫ eComp V (F.obj X) (F.obj Y) (F.obj Y) =
      (eId V (F.obj X) ⊗ₘ F.map X Y) ≫ eComp V (F.obj X) (F.obj X) (F.obj Y) := by
  rw [Category.assoc, rightUnitor_inv_comp_tensorHom_assoc, e_comp_id, Category.comp_id,
    ← Iso.eq_inv_comp, leftUnitor_inv_comp_tensorHom_assoc, e_id_comp, Category.comp_id]

/-- The `V`-naturality square of §1.1.1 evaluated at a morphism `f : 𝟙_ V ⟶ (X ⟶[V] Y)` of the
underlying category: the naturality of the underlying transformation. -/
private theorem naturality_unit (F G : EnrichedFunctor V C D) (X Y : C)
    (aX : 𝟙_ V ⟶ F.obj X ⟶[V] G.obj X) (aY : 𝟙_ V ⟶ F.obj Y ⟶[V] G.obj Y)
    (h : ((λ_ (X ⟶[V] Y)).hom ≫ (ρ_ (X ⟶[V] Y)).inv) ≫
        (F.map X Y ⊗ₘ aY) ≫ eComp V (F.obj X) (F.obj Y) (G.obj Y) =
      (aX ⊗ₘ G.map X Y) ≫ eComp V (F.obj X) (G.obj X) (G.obj Y))
    (f : 𝟙_ V ⟶ X ⟶[V] Y) :
    (λ_ (𝟙_ V)).inv ≫ ((f ≫ F.map X Y) ⊗ₘ aY) ≫ eComp V (F.obj X) (F.obj Y) (G.obj Y) =
      (λ_ (𝟙_ V)).inv ≫ (aX ⊗ₘ (f ≫ G.map X Y)) ≫ eComp V (F.obj X) (G.obj X) (G.obj Y) := by
  rw [← naturality_precomp F G f aX aY h, Category.assoc, Iso.inv_hom_id_assoc,
    unitors_inv_equal]

/-- The identity `V`-natural transformation, with components `eId`. (README §1.1.1; Kelly, §1.2.) -/
noncomputable def CenterUnitGradedNatTrans.id (F : EnrichedFunctor V C D) :
    CenterUnitGradedNatTrans V F F where
  app X := eId V (F.obj X)
  naturality X Y := naturality_eId F X Y

/-- The components of the vertical composite of `V`-natural transformations, in Mathlib's
diagrammatic order. (README §1.1.1; Kelly, (1.8).) -/
noncomputable def CenterUnitGradedNatTrans.vcompApp {F G H : EnrichedFunctor V C D}
    (α : CenterUnitGradedNatTrans V F G) (β : CenterUnitGradedNatTrans V G H) (X : C) :
    𝟙_ V ⟶ F.obj X ⟶[V] H.obj X :=
  (λ_ (𝟙_ V)).inv ≫ (α.app X ⊗ₘ β.app X) ≫ eComp V (F.obj X) (G.obj X) (H.obj X)

/-- The components `vcompApp α β` satisfy the `V`-naturality square, the `naturality` field of
`GradedNatTrans` at `𝟙_ (Center V)`, whose half-braiding is `λ_ U ≪≫ (ρ_ U).symm`. So
`⟨vcompApp α β, vcompApp_naturality α β⟩` is the vertical composite. (README §1.1.1; Kelly,
(1.8).) -/
theorem CenterUnitGradedNatTrans.vcompApp_naturality {F G H : EnrichedFunctor V C D}
    (α : CenterUnitGradedNatTrans V F G) (β : CenterUnitGradedNatTrans V G H) (X Y : C) :
    ((λ_ (X ⟶[V] Y)).hom ≫ (ρ_ (X ⟶[V] Y)).inv) ≫
        (F.map X Y ⊗ₘ CenterUnitGradedNatTrans.vcompApp α β Y) ≫
          eComp V (F.obj X) (F.obj Y) (H.obj Y) =
      (CenterUnitGradedNatTrans.vcompApp α β X ⊗ₘ H.map X Y) ≫
        eComp V (F.obj X) (H.obj X) (H.obj Y) :=
  sorry

/-- Whiskering a `V`-natural transformation by a `V`-functor on the left: the component at `X` is
the component of `α` at `P.obj X`. (README §1.1.1; Kelly, §1.2.) -/
noncomputable def CenterUnitGradedNatTrans.whiskerLeft (P : EnrichedFunctor V B C)
    {F G : EnrichedFunctor V C D} (α : CenterUnitGradedNatTrans V F G) :
    CenterUnitGradedNatTrans V (P.comp V F) (P.comp V G) where
  app X := α.app (P.obj X)
  naturality X Y := naturality_precomp F G (P.map X Y) (α.app (P.obj X)) (α.app (P.obj Y))
    (α.naturality (P.obj X) (P.obj Y))

/-- Whiskering a `V`-natural transformation by a `V`-functor on the right: the component at `X` is
the component of `α` followed by `H.map`. (README §1.1.1; Kelly, (1.9).) -/
noncomputable def CenterUnitGradedNatTrans.whiskerRight {F G : EnrichedFunctor V C D}
    (α : CenterUnitGradedNatTrans V F G) (H : EnrichedFunctor V D E) :
    CenterUnitGradedNatTrans V (F.comp V H) (G.comp V H) where
  app X := α.app X ≫ H.map (F.obj X) (G.obj X)
  naturality X Y := naturality_postcomp F G H X Y (α.app X) (α.app Y) (α.naturality X Y)

/-- The underlying natural transformation of a `V`-natural transformation, with the same
components. (README §1.1.2; Kelly, §1.3.) -/
noncomputable def CenterUnitGradedNatTrans.toEnrichedNatTrans {F G : EnrichedFunctor V C D}
    (α : CenterUnitGradedNatTrans V F G) : EnrichedNatTrans F G where
  out :=
    { app X := α.app (ForgetEnrichment.to V X)
      naturality := by
        intro X Y f
        apply_fun ForgetEnrichment.homTo V
        · change
            ForgetEnrichment.homTo V
              (F.forget.map f ≫ ForgetEnrichment.homOf (C := D) V (α.app _)) =
            ForgetEnrichment.homTo V
              (ForgetEnrichment.homOf (C := D) V (α.app _) ≫ G.forget.map f)
          simp only [ForgetEnrichment.homTo_comp, EnrichedFunctor.forget_map]
          dsimp [ForgetEnrichment.homTo, ForgetEnrichment.homOf,
            ForgetEnrichment.to, ForgetEnrichment.of]
          simpa only [ForgetEnrichment.to, ForgetEnrichment.homTo, Category.assoc] using
            (naturality_unit F G (ForgetEnrichment.to V X) (ForgetEnrichment.to V Y)
              (α.app _) (α.app _) (α.naturality _ _) (ForgetEnrichment.homTo V f))
        · intro a b hab
          exact hab }

/-- A `V`-natural transformation is determined by its underlying natural transformation. A sanity
check: both have the same components, so this holds by extensionality. (README §1.1.2; Kelly,
§1.3.) -/
theorem CenterUnitGradedNatTrans.toEnrichedNatTrans_injective (F G : EnrichedFunctor V C D) :
    Function.Injective
      (CenterUnitGradedNatTrans.toEnrichedNatTrans :
        CenterUnitGradedNatTrans V F G → EnrichedNatTrans F G) :=
  sorry

/-- When `𝟙_ V` is a separator, every natural transformation of the underlying functors is
`V`-natural. (README §1.1.2; Kelly, §1.3.) -/
theorem CenterUnitGradedNatTrans.toEnrichedNatTrans_bijective (hV : IsSeparator (𝟙_ V))
    (F G : EnrichedFunctor V C D) :
    Function.Bijective
      (CenterUnitGradedNatTrans.toEnrichedNatTrans :
        CenterUnitGradedNatTrans V F G → EnrichedNatTrans F G) :=
  sorry

/-- The underlying functor of a `V`-fully faithful `V`-functor is fully faithful. (README §1.3.1;
Kelly, §1.3.) -/
theorem IsEnrichedFullyFaithful.full_and_faithful_forget {F : EnrichedFunctor V C D}
    (hF : IsEnrichedFullyFaithful V F) : F.forget.Full ∧ F.forget.Faithful :=
  sorry

end NatTrans

section EnrichedCat

variable (V : Type v) [Category.{w} V] [MonoidalCategory V]

/-- The category of `V`-categories and `V`-functors on Mathlib's `EnrichedCat V`, used from
README §7.1.1 on. It stands in for Tau Ceti's `CategoryTheory.EnrichedCat.category` (README,
supplier contracts), which has the same morphisms, identities and composition, until that instance
is available at the pinned revision. -/
instance enrichedCatCategory : Category (EnrichedCat.{w, v, u} V) where
  Hom C D := EnrichedFunctor V C D
  id C := EnrichedFunctor.id V C
  comp F G := EnrichedFunctor.comp V F G
  id_comp F := by
    change EnrichedFunctor.comp V (EnrichedFunctor.id V _) F = F
    cases F
    simp [EnrichedFunctor.comp, EnrichedFunctor.id]
  comp_id F := by
    change EnrichedFunctor.comp V F (EnrichedFunctor.id V _) = F
    cases F
    simp [EnrichedFunctor.comp, EnrichedFunctor.id]
  assoc F G H := by
    change EnrichedFunctor.comp V (EnrichedFunctor.comp V F G) H =
      EnrichedFunctor.comp V F (EnrichedFunctor.comp V G H)
    simp [EnrichedFunctor.comp]

end EnrichedCat

/-- For `V` cocomplete with `⊗` cocontinuous in each variable, the category of small
`V`-categories is cocomplete. (README §7.2.1.) -/
theorem hasColimits_enrichedCat (V : Type (u + 1)) [Category.{u} V] [MonoidalCategory V]
    [HasColimits V] [∀ X : V, PreservesColimits (tensorLeft X)]
    [∀ X : V, PreservesColimits (tensorRight X)] :
    HasColimits (EnrichedCat.{u, u + 1, u} V) :=
  sorry

/-- For `V` locally presentable with `⊗` cocontinuous in each variable, the category of small
`V`-categories is locally presentable. (README §7.2.2; Kelly–Lack, Thm 4.5.) -/
theorem isLocallyPresentable_enrichedCat (V : Type (u + 1)) [Category.{u} V]
    [MonoidalCategory V] [IsLocallyPresentable.{u} V]
    [∀ X : V, PreservesColimits (tensorLeft X)] [∀ X : V, PreservesColimits (tensorRight X)] :
    IsLocallyPresentable.{u} (EnrichedCat.{u, u + 1, u} V) :=
  sorry

end TauCetiRoadmap.EnrichedCategories
