module

public import Mathlib

/-!
# Model structures from cylinders and anodyne extensions: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It suggests forms for
functorial cylinders, exact cylinders and classes of right anodyne extensions, and states the
existence theorem of README §2.2.1, admitted with `sorry`.
-/

public section

namespace TauCetiRoadmap.ModelCategoryTheory.CylinderModelStructures

open CategoryTheory Limits HomotopicalAlgebra MorphismProperty

universe w v u

variable {C : Type u} [Category.{v} C]

/-- A functorial cylinder: an endofunctor with two ends and a retraction of both. (README §1.1.1;
Nguyen, Def. 2.4.) -/
structure FunctorialCylinder (C : Type u) [Category.{v} C] where
  /-- The cylinder functor. -/
  I : C ⥤ C
  /-- The end at `0`. -/
  d₀ : 𝟭 C ⟶ I
  /-- The end at `1`. -/
  d₁ : 𝟭 C ⟶ I
  /-- The projection. -/
  σ : I ⟶ 𝟭 C
  d₀_σ : d₀ ≫ σ = 𝟙 _
  d₁_σ : d₁ ≫ σ = 𝟙 _

variable [HasPushouts C] [HasBinaryCoproducts C]

namespace FunctorialCylinder

variable (cyl : FunctorialCylinder C)

/-- The map `∂_ε ⊠ i` for the end `d`: from the pushout of `I K` and `L` over `K` to `I L`. (README,
Conventions; Nguyen, Notation 2.5.) -/
noncomputable def endLeibniz (d : 𝟭 C ⟶ cyl.I) {K L : C} (i : K ⟶ L) :
    pushout (d.app K) i ⟶ cyl.I.obj L :=
  pushout.desc (cyl.I.map i) (d.app L) (d.naturality i).symm

/-- The map `∂I ⊠ i`: from the pushout of `I K` and `L ⊔ L` over `K ⊔ K` to `I L`. (README,
Conventions; Nguyen, Notation 2.5.) -/
noncomputable def boundaryLeibniz {K L : C} (i : K ⟶ L) :
    pushout (coprod.desc (cyl.d₀.app K) (cyl.d₁.app K)) (coprod.map i i) ⟶ cyl.I.obj L :=
  pushout.desc (cyl.I.map i) (coprod.desc (cyl.d₀.app L) (cyl.d₁.app L)) (by
    ext
    · simpa using (cyl.d₀.naturality i).symm
    · simpa using (cyl.d₁.naturality i).symm)

/-- A cylinder is exact for a class `L` of cofibrations when it preserves colimits and the three
operations preserve `L`. (README §1.1.1; Nguyen, Def. 2.7.) -/
structure IsExact (L : MorphismProperty C) : Prop where
  preservesColimits : PreservesColimitsOfSize.{w, w} cyl.I
  boundary ⦃K M : C⦄ (i : K ⟶ M) (hi : L i) : L (cyl.boundaryLeibniz i)
  end₀ ⦃K M : C⦄ (i : K ⟶ M) (hi : L i) : L (cyl.endLeibniz cyl.d₀ i)
  end₁ ⦃K M : C⦄ (i : K ⟶ M) (hi : L i) : L (cyl.endLeibniz cyl.d₁ i)

/-- A class of right anodyne extensions for an exact cylinder. (README §1.2.1; Nguyen, Def. 2.9.) -/
structure IsRightAnodyneClass (L An : MorphismProperty C) : Prop where
  le : An ≤ L
  exists_isSmall : ∃ Λ : MorphismProperty C, Λ.IsSmall.{w} ∧ An = Λ.rlp.llp
  end₁ ⦃K M : C⦄ (i : K ⟶ M) (hi : L i) : An (cyl.endLeibniz cyl.d₁ i)
  boundary ⦃K M : C⦄ (i : K ⟶ M) (hi : An i) : An (cyl.boundaryLeibniz i)

/-- A right homotopical structure determines a model structure whose cofibrations are `L`, whose
fibrant objects are the objects with the right lifting property against right anodyne extensions,
and in which right anodyne extensions are weak equivalences. (README §2.2.1, §2.2.2; Nguyen,
Thm 2.17.) -/
theorem exists_modelCategory [IsLocallyPresentable.{w} C] [HasInitial C] [HasTerminal C]
    (L R I₀ An : MorphismProperty C) [I₀.IsSmall.{w}] (hL : L = I₀.rlp.llp) (hR : R = I₀.rlp)
    (hinit : ∀ X : C, L (initial.to X))
    (hcyl : ∀ X : C, L (coprod.desc (cyl.d₀.app X) (cyl.d₁.app X)))
    (hexact : IsExact.{w} cyl L) (hAn : IsRightAnodyneClass.{w} cyl L An) :
    ∃ M : ModelCategory C,
      @cofibrations _ _ M.categoryWithCofibrations = L ∧
        An ≤ @weakEquivalences _ _ M.categoryWithWeakEquivalences ∧
        ∀ X : C, @IsFibrant _ _ M.categoryWithFibrations _ X ↔ An.rlp (terminal.from X) := by
  sorry

end FunctorialCylinder

end TauCetiRoadmap.ModelCategoryTheory.CylinderModelStructures
