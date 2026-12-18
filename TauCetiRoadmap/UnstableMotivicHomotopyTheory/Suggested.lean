module

public import Mathlib
public import TauCeti.AlgebraicTopology.SimplicialSet.WeakEquivalence

/-!
# Unstable motivic homotopy theory: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It suggests forms
for the first definitions of Layer 0 and for the category `Sm/S`, and states, each admitted with
`sorry`, the existence of the projective model structure on simplicial presheaves (§0.1), the
reflectivity of radditive presheaves (§0.3) and the essential smallness of `Sm/S` (Conventions).

The remaining targets are specified in the README only: `Δ̄`-closed classes (§0.4) need simplicial
homotopy equivalences of simplicial objects, and the localized model structures (§§0.5, 1.1, 2.1),
Thom spaces, classifying spaces and motivic cohomology of motivic spaces (Layers 3 to 5) are stated
in terms of the mapping spaces and homotopy pushouts of §0.1, which have no declarations yet.

Model structures are terms of Mathlib's `HomotopicalAlgebra.ModelCategory`; an existence theorem
produces a term with prescribed classes.
-/

public section

namespace TauCetiRoadmap.UnstableMotivicHomotopyTheory

open CategoryTheory Limits HomotopicalAlgebra MorphismProperty
open scoped SSet.modelCategoryQuillen

universe u

/-! ## Layer 0: simplicial presheaves -/

section SimplicialPresheaves

variable (C : Type u) [SmallCategory C]

/-- The global weak equivalences of simplicial presheaves: the maps that are weak homotopy
equivalences of simplicial sets at every object. (README §0.1.) -/
def globalWeakEquivalences : MorphismProperty (Cᵒᵖ ⥤ SSet.{u}) :=
  (weakEquivalences SSet.{u}).functorCategory Cᵒᵖ

/-- The projective fibrations of simplicial presheaves: the maps that are Kan fibrations at every
object. (README §0.1.) -/
def projectiveFibrations : MorphismProperty (Cᵒᵖ ⥤ SSet.{u}) :=
  (fibrations SSet.{u}).functorCategory Cᵒᵖ

/-- The projective model structure on simplicial presheaves on a small category: objectwise weak
equivalences and fibrations. (README §0.1, target 1.) -/
theorem exists_projective_modelCategory :
    ∃ MC : ModelCategory (Cᵒᵖ ⥤ SSet.{u}),
      @weakEquivalences _ _ MC.categoryWithWeakEquivalences = globalWeakEquivalences C ∧
      @fibrations _ _ MC.categoryWithFibrations = projectiveFibrations C := by
  sorry

/-- The radditive presheaves on a category with finite coproducts: the presheaves of sets that
send finite coproducts to products. (README §0.3.) -/
abbrev radditive : ObjectProperty (Cᵒᵖ ⥤ Type u) :=
  fun F => PreservesFiniteProducts F

/-- The inclusion of radditive presheaves in presheaves has a left adjoint. (README §0.3,
target 2; Haesemeyer–Weibel, Proposition 12.17.) -/
theorem exists_radditive_reflection [HasFiniteCoproducts C] :
    ∃ L : (Cᵒᵖ ⥤ Type u) ⥤ (radditive C).FullSubcategory, Nonempty (L ⊣ (radditive C).ι) := by
  sorry

end SimplicialPresheaves

/-! ## Layer 1: smooth schemes -/

section Smooth

open AlgebraicGeometry

/-- The category `Sm/S` of smooth `S`-schemes of finite type, as a full subcategory of schemes
over `S`. (README, Conventions.) -/
abbrev Sm (S : Scheme.{u}) : Type (u + 1) :=
  MorphismProperty.Over (@Smooth ⊓ @QuasiCompact) ⊤ S

/-- `Sm/S` is essentially small, so simplicial presheaves on it are taken on a small model.
(README, Conventions.) -/
theorem essentiallySmall_sm (S : Scheme.{u}) : EssentiallySmall.{u} (Sm S) := by
  sorry

end Smooth

end TauCetiRoadmap.UnstableMotivicHomotopyTheory
