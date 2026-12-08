module

public import Mathlib

/-!
# Enriched categories: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It suggests forms,
against Mathlib only, for the following.

* `CenterUnitGradedNatTrans`, the `V`-natural transformations of the README Conventions and §1.1.1,
  for `V` monoidal: Mathlib's `GradedNatTrans` at the unit of the Drinfeld center. Its identity,
  vertical composite and whiskerings (§1.1.1) are given with their components and `sorry` for
  naturality.
* `CenterUnitGradedNatTrans.toEnrichedNatTrans`, the underlying natural transformation, and the
  statements that it is injective, and bijective when `𝟙_ V` is a separator (§1.1.2).
* `IsEnrichedFullyFaithful` and the statement that the underlying functor of a `V`-fully faithful
  `V`-functor is fully faithful (§1.3.1).
* `enrichedCatCategory`, the category of `V`-categories and `V`-functors on Mathlib's
  `EnrichedCat V`. It stands in for Tau Ceti's `CategoryTheory.EnrichedCat.category`, which is at
  Tau Ceti `main` after the pinned revision and has the same morphisms, identities and composition.
* The fourth headline theorem: the category of small `V`-categories is cocomplete
  (`hasColimits_enrichedCat`, §7.2.1) and locally presentable (`isLocallyPresentable_enrichedCat`,
  §7.2.2).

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

/-- The identity `V`-natural transformation, with components `eId`. (README §1.1.1; Kelly, §1.2.) -/
noncomputable def CenterUnitGradedNatTrans.id (F : EnrichedFunctor V C D) :
    CenterUnitGradedNatTrans V F F where
  app X := eId V (F.obj X)
  naturality := sorry

/-- The vertical composite of `V`-natural transformations, in Mathlib's diagrammatic order.
(README §1.1.1; Kelly, (1.8).) -/
noncomputable def CenterUnitGradedNatTrans.vcomp {F G H : EnrichedFunctor V C D}
    (α : CenterUnitGradedNatTrans V F G) (β : CenterUnitGradedNatTrans V G H) :
    CenterUnitGradedNatTrans V F H where
  app X := (λ_ (𝟙_ V)).inv ≫ (α.app X ⊗ₘ β.app X) ≫ eComp V (F.obj X) (G.obj X) (H.obj X)
  naturality := sorry

/-- Whiskering a `V`-natural transformation by a `V`-functor on the left: the component at `X` is
the component of `α` at `P.obj X`. (README §1.1.1; Kelly, §1.2.) -/
noncomputable def CenterUnitGradedNatTrans.whiskerLeft (P : EnrichedFunctor V B C)
    {F G : EnrichedFunctor V C D} (α : CenterUnitGradedNatTrans V F G) :
    CenterUnitGradedNatTrans V (P.comp V F) (P.comp V G) where
  app X := α.app (P.obj X)
  naturality := sorry

/-- Whiskering a `V`-natural transformation by a `V`-functor on the right: the component at `X` is
the component of `α` followed by `H.map`. (README §1.1.1; Kelly, (1.9).) -/
noncomputable def CenterUnitGradedNatTrans.whiskerRight {F G : EnrichedFunctor V C D}
    (α : CenterUnitGradedNatTrans V F G) (H : EnrichedFunctor V D E) :
    CenterUnitGradedNatTrans V (F.comp V H) (G.comp V H) where
  app X := α.app X ≫ H.map (F.obj X) (G.obj X)
  naturality := sorry

/-- The underlying natural transformation of a `V`-natural transformation, with the same
components. (README §1.1.2; Kelly, §1.3.) -/
noncomputable def CenterUnitGradedNatTrans.toEnrichedNatTrans {F G : EnrichedFunctor V C D}
    (α : CenterUnitGradedNatTrans V F G) : EnrichedNatTrans F G where
  out :=
    { app X := α.app (ForgetEnrichment.to V X)
      naturality := sorry }

/-- A `V`-natural transformation is determined by its underlying natural transformation. (README
§1.1.2; Kelly, §1.3.) -/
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
README §7.1.1 on. It stands in for Tau Ceti's `CategoryTheory.EnrichedCat.category`, at Tau Ceti
`main` after the pinned revision, which has the same morphisms, identities and composition. -/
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
