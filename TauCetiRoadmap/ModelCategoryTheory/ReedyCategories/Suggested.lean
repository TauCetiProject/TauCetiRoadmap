module

public import Mathlib

/-!
# Reedy categories and Reedy model structures: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It suggests forms
for Reedy categories whose objects may have automorphisms (`ReedyData`, in the shape of Mathlib's
strict `HomotopicalAlgebra.ReedyStructure`) and their comparison with Mathlib's structure in the
strict case, for the two halves of dualizability, for the latching and matching maps of a diagram at
an object, written as a colimit and a limit over the non-invertible degree-increasing maps into,
respectively the non-invertible degree-decreasing maps out of, that object (README §3.1.3, §3.2.1),
and for the classes of maps whose relative latching maps are cofibrations, respectively whose
relative matching maps are fibrations. The hypothesis that a model category is accessible (Part
ModelCategories §4.1.1) is written out: the category is locally presentable, and each of its two
weak factorization systems has a functorial factorization whose middle-object functor is accessible.

It states two of the roadmap's four headline theorems, each admitted with `sorry`: the Reedy model
structure for a strict Reedy category (README §4.1.3) and the projective and injective Reedy model
structures (README §6.1.3). Two are not stated. The cell presentation of a map of diagrams (README
§3.3.1) needs the weighted colimit by set-valued weights as a bifunctor of weight and diagram, with
its Leibniz tensors over the groupoids `G(n)` (README §2.1.1, §2.3.1), which neither Mathlib nor Tau
Ceti has: Tau Ceti's `CategoryTheory.Functor.Elements.colimitWithWeight` is a functor of the weight
alone, and its `mapWeightedColimit` supplies the maps along a map of weights and a map of diagrams
from which README §2.1.1 assembles the bifunctor. The Reedy Quillen bifunctor theorem (README
§6.2.2) needs the functor tensor product of a bifunctor as a bifunctor on diagram categories (README
§2.1.1) and left Quillen bifunctors (Part ModelCategories §2.4.1), which neither library has.
-/

public section

namespace TauCetiRoadmap.ModelCategoryTheory.ReedyCategories

open CategoryTheory Limits MorphismProperty HomotopicalAlgebra

universe w v u v' u'

section Structure

variable {C : Type u} [Category.{v} C]

/-- A Reedy structure in the sense of the roadmap: `W₁` is the class of degree-decreasing maps and
`W₂` the class of degree-increasing maps; isomorphisms are allowed, and factorizations are unique up
to an isomorphism of the middle object. The order instances on `α` are those of Mathlib's
`ReedyStructure`. (README §1.1.1; Riehl, Def. 4.1.) -/
structure ReedyData (W₁ W₂ : MorphismProperty C) [W₁.IsMultiplicative] [W₂.IsMultiplicative]
    (α : Type*) [LinearOrder α] [OrderBot α] [SuccOrder α] [WellFoundedLT α] where
  /-- The degree of an object. -/
  deg : C → α
  deg_eq_of_iso {X Y : C} (e : X ≅ Y) : deg X = deg Y
  lt₁ {X Y : C} (f : X ⟶ Y) (hf : W₁ f) (hf' : ¬ IsIso f) : deg Y < deg X
  lt₂ {X Y : C} (f : X ⟶ Y) (hf : W₂ f) (hf' : ¬ IsIso f) : deg X < deg Y
  inf_eq : W₁ ⊓ W₂ = isomorphisms C
  exists_fac {X Y : C} (f : X ⟶ Y) : Nonempty (W₁.MapFactorizationData W₂ f)
  exists_iso {X Y : C} (f : X ⟶ Y) (h h' : W₁.MapFactorizationData W₂ f) :
    ∃ e : h.Z ≅ h'.Z, h.i ≫ e.hom = h'.i ∧ e.hom ≫ h'.p = h.p

variable {W₁ W₂ : MorphismProperty C} [W₁.IsMultiplicative] [W₂.IsMultiplicative]
  {α : Type*} [LinearOrder α] [OrderBot α] [SuccOrder α] [WellFoundedLT α]

/-- A Reedy structure on a category whose isomorphisms are identities gives a Mathlib
`ReedyStructure` with the same degree function. (README §1.1.4.) -/
theorem ReedyData.exists_reedyStructure (R : ReedyData W₁ W₂ α)
    (h : ∀ ⦃X Y : C⦄ (f : X ⟶ Y), IsIso f → identities C f) :
    ∃ r : ReedyStructure W₁ W₂ α, r.deg = R.deg := by
  sorry

/-- A Mathlib `ReedyStructure` gives a Reedy structure in the sense of the roadmap, with the same
degree function. (README §1.1.4.) -/
theorem ReedyData.exists_of_reedyStructure (r : ReedyStructure W₁ W₂ α) :
    ∃ R : ReedyData W₁ W₂ α, R.deg = r.deg := by
  sorry

end Structure

section Dualizable

variable {C : Type u} [Category.{v} C]

/-- Automorphisms act freely on degree-decreasing maps: the first half of dualizability, `(D←)`.
(README §1.1.5; Riehl, Def. 8.2 (i).) -/
def ActsFreelyOnDecreasing (W₁ : MorphismProperty C) : Prop :=
  ∀ ⦃X Y : C⦄ (f : X ⟶ Y) (θ : Y ≅ Y), W₁ f → f ≫ θ.hom = f → θ = Iso.refl Y

/-- Automorphisms act freely on degree-increasing maps: the second half of dualizability, `(D→)`.
(README §1.1.5; Riehl, Def. 8.2 (ii).) -/
def ActsFreelyOnIncreasing (W₂ : MorphismProperty C) : Prop :=
  ∀ ⦃X Y : C⦄ (f : X ⟶ Y) (θ : X ≅ X), W₂ f → θ.hom ≫ f = f → θ = Iso.refl X

end Dualizable

section LatchingMatching

variable {J : Type w} [SmallCategory J] {A : Type u'} [Category.{v'} A]
  [HasLimitsOfSize.{w, w} A] [HasColimitsOfSize.{w, w} A]

/-- The non-invertible degree-increasing maps with target `j`, as a full subcategory of `Over j`:
the indexing category of the latching object at `j`. (README §3.1.3.) -/
def latchingIndex (W₂ : MorphismProperty J) (j : J) : ObjectProperty (Over j) :=
  fun f ↦ W₂ f.hom ∧ ¬ IsIso f.hom

/-- The non-invertible degree-decreasing maps with source `j`, as a full subcategory of `Under j`:
the indexing category of the matching object at `j`. (README §3.1.3.) -/
def matchingIndex (W₁ : MorphismProperty J) (j : J) : ObjectProperty (Under j) :=
  fun f ↦ W₁ f.hom ∧ ¬ IsIso f.hom

/-- The latching map `L_j X ⟶ X(j)`, with the latching object written as a colimit over the
non-invertible degree-increasing maps into `j`. (README §3.1.3, §3.2.1.) -/
noncomputable def latchingMap (W₂ : MorphismProperty J) (X : J ⥤ A) (j : J) :
    colimit (((latchingIndex W₂ j).ι ⋙ Over.forget j) ⋙ X) ⟶ X.obj j :=
  colimit.desc _ (X.mapCocone ((Over.forgetCocone j).whisker (latchingIndex W₂ j).ι))

/-- The matching map `X(j) ⟶ M_j X`, with the matching object written as a limit over the
non-invertible degree-decreasing maps out of `j`. (README §3.1.3, §3.2.1.) -/
noncomputable def matchingMap (W₁ : MorphismProperty J) (X : J ⥤ A) (j : J) :
    X.obj j ⟶ limit (((matchingIndex W₁ j).ι ⋙ Under.forget j) ⋙ X) :=
  limit.lift _ (X.mapCone ((Under.forgetCone j).whisker (matchingIndex W₁ j).ι))

/-- The maps of diagrams whose relative latching maps, from the pushout of `X(j)` and `L_j Y` over
`L_j X` to `Y(j)`, are cofibrations: the Reedy cofibrations for a strict Reedy category, the
injective Reedy cofibrations in general. (README §4.1.1, §6.1.1.) -/
def reedyCofibrations [ModelCategory A] (W₂ : MorphismProperty J) : MorphismProperty (J ⥤ A) :=
  fun X Y f ↦ ∀ (j : J)
    (g : pushout (latchingMap W₂ X j) (colimMap (Functor.whiskerLeft _ f)) ⟶ Y.obj j),
    pushout.inl _ _ ≫ g = f.app j → pushout.inr _ _ ≫ g = latchingMap W₂ Y j → cofibrations A g

/-- The maps of diagrams whose relative matching maps, from `X(j)` to the pullback of `Y(j)` and
`M_j X` over `M_j Y`, are fibrations: the Reedy fibrations for a strict Reedy category, the
projective Reedy fibrations in general. (README §4.1.1, §6.1.1.) -/
def reedyFibrations [ModelCategory A] (W₁ : MorphismProperty J) : MorphismProperty (J ⥤ A) :=
  fun X Y f ↦ ∀ (j : J)
    (g : X.obj j ⟶ pullback (matchingMap W₁ Y j) (limMap (Functor.whiskerLeft _ f))),
    g ≫ pullback.fst _ _ = f.app j → g ≫ pullback.snd _ _ = matchingMap W₁ X j → fibrations A g

end LatchingMatching

section ModelStructures

variable {J : Type w} [SmallCategory J] {A : Type u'} [Category.{v'} A]
  [HasLimitsOfSize.{w, w} A] [HasColimitsOfSize.{w, w} A]

/-- The Reedy model structure for a strict Reedy category: cofibrations the maps whose relative
latching maps are cofibrations, fibrations the maps whose relative matching maps are fibrations,
weak equivalences levelwise. (README §4.1.3; Riehl, Thm 5.8; HTT, Prop. A.2.9.19.) -/
theorem exists_reedy_modelCategory [ModelCategory A] {W₁ W₂ : MorphismProperty J}
    [W₁.IsMultiplicative] [W₂.IsMultiplicative]
    {α : Type*} [LinearOrder α] [OrderBot α] [SuccOrder α] [WellFoundedLT α]
    (r : ReedyStructure W₁ W₂ α) :
    ∃ m : ModelCategory (J ⥤ A),
      @cofibrations _ _ m.categoryWithCofibrations = reedyCofibrations W₂ ∧
      @fibrations _ _ m.categoryWithFibrations = reedyFibrations W₁ ∧
      @weakEquivalences _ _ m.categoryWithWeakEquivalences =
        (weakEquivalences A).functorCategory J := by
  sorry

/-- The projective Reedy model structure: for an accessible model category and a Reedy category in
which automorphisms act freely on degree-decreasing maps, the maps whose relative matching maps are
fibrations and the levelwise weak equivalences are the fibrations and weak equivalences of a model
structure. (README §6.1.3; Riehl, Cor. 8.6; Berger–Moerdijk, Thm 1.6.) -/
theorem exists_projectiveReedy_modelCategory [ModelCategory A] [IsLocallyPresentable.{w} A]
    (hcof : ∃ fd : (cofibrations A).FunctorialFactorizationData (trivialFibrations A),
      fd.Z.IsAccessible.{w})
    (htcof : ∃ fd : (trivialCofibrations A).FunctorialFactorizationData (fibrations A),
      fd.Z.IsAccessible.{w})
    {W₁ W₂ : MorphismProperty J} [W₁.IsMultiplicative] [W₂.IsMultiplicative]
    {α : Type*} [LinearOrder α] [OrderBot α] [SuccOrder α] [WellFoundedLT α]
    (R : ReedyData W₁ W₂ α) (hD : ActsFreelyOnDecreasing W₁) :
    ∃ m : ModelCategory (J ⥤ A),
      @fibrations _ _ m.categoryWithFibrations = reedyFibrations W₁ ∧
      @weakEquivalences _ _ m.categoryWithWeakEquivalences =
        (weakEquivalences A).functorCategory J := by
  sorry

/-- The injective Reedy model structure: for an accessible model category and a Reedy category in
which automorphisms act freely on degree-increasing maps, the maps whose relative latching maps are
cofibrations and the levelwise weak equivalences are the cofibrations and weak equivalences of a
model structure. (README §6.1.3; Riehl, Cor. 8.6.) -/
theorem exists_injectiveReedy_modelCategory [ModelCategory A] [IsLocallyPresentable.{w} A]
    (hcof : ∃ fd : (cofibrations A).FunctorialFactorizationData (trivialFibrations A),
      fd.Z.IsAccessible.{w})
    (htcof : ∃ fd : (trivialCofibrations A).FunctorialFactorizationData (fibrations A),
      fd.Z.IsAccessible.{w})
    {W₁ W₂ : MorphismProperty J} [W₁.IsMultiplicative] [W₂.IsMultiplicative]
    {α : Type*} [LinearOrder α] [OrderBot α] [SuccOrder α] [WellFoundedLT α]
    (R : ReedyData W₁ W₂ α) (hD : ActsFreelyOnIncreasing W₂) :
    ∃ m : ModelCategory (J ⥤ A),
      @cofibrations _ _ m.categoryWithCofibrations = reedyCofibrations W₂ ∧
      @weakEquivalences _ _ m.categoryWithWeakEquivalences =
        (weakEquivalences A).functorCategory J := by
  sorry

end ModelStructures

end TauCetiRoadmap.ModelCategoryTheory.ReedyCategories
