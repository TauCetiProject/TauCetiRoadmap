module

public import Mathlib

/-!
# Reedy categories and Reedy model structures: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It suggests a form for
Reedy categories whose objects may have automorphisms, in the shape of Mathlib's strict
`HomotopicalAlgebra.ReedyStructure`, and for the two halves of dualizability.
-/

public section

namespace TauCetiRoadmap.ModelCategoryTheory.ReedyCategories

open CategoryTheory MorphismProperty

universe v u

variable {C : Type u} [Category.{v} C]

/-- A Reedy structure in the sense of the roadmap: `W₁` is the class of degree-decreasing maps and
`W₂` the class of degree-increasing maps; isomorphisms are allowed, and factorizations are unique up
to an isomorphism of the middle object. (README §1.1.1; Riehl, Def. 4.1.) -/
structure ReedyData (W₁ W₂ : MorphismProperty C) [W₁.IsMultiplicative] [W₂.IsMultiplicative]
    (α : Type*) [LinearOrder α] [WellFoundedLT α] where
  /-- The degree of an object. -/
  deg : C → α
  deg_eq_of_iso {X Y : C} (e : X ≅ Y) : deg X = deg Y
  lt₁ {X Y : C} (f : X ⟶ Y) (hf : W₁ f) (hf' : ¬ IsIso f) : deg Y < deg X
  lt₂ {X Y : C} (f : X ⟶ Y) (hf : W₂ f) (hf' : ¬ IsIso f) : deg X < deg Y
  inf_eq : W₁ ⊓ W₂ = isomorphisms C
  exists_fac {X Y : C} (f : X ⟶ Y) : Nonempty (W₁.MapFactorizationData W₂ f)
  exists_iso {X Y : C} (f : X ⟶ Y) (h h' : W₁.MapFactorizationData W₂ f) :
    ∃ e : h.Z ≅ h'.Z, h.i ≫ e.hom = h'.i ∧ e.hom ≫ h'.p = h.p

/-- Automorphisms act freely on degree-decreasing maps: the first half of dualizability. (README
§1.1.5; Riehl, Def. 8.2 (i).) -/
def ActsFreelyOnDecreasing (W₁ : MorphismProperty C) : Prop :=
  ∀ ⦃X Y : C⦄ (f : X ⟶ Y) (θ : Y ≅ Y), W₁ f → f ≫ θ.hom = f → θ = Iso.refl Y

/-- Automorphisms act freely on degree-increasing maps: the second half of dualizability. (README
§1.1.5; Riehl, Def. 8.2 (ii).) -/
def ActsFreelyOnIncreasing (W₂ : MorphismProperty C) : Prop :=
  ∀ ⦃X Y : C⦄ (f : X ⟶ Y) (θ : X ≅ X), W₂ f → θ.hom ≫ f = f → θ = Iso.refl X

end TauCetiRoadmap.ModelCategoryTheory.ReedyCategories
