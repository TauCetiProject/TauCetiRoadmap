module

public import Mathlib

/-!
# Model structures from cylinders and anodyne extensions: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It suggests forms
for functorial cylinders, exact cylinders and classes of right anodyne extensions, for homotopy over
a base object, for weak equivalences (absolute and over a base) and for final maps. It states the
two headline theorems, admitted with `sorry`: the existence theorem of README §2.2.1 together with
§2.2.2, except the description of the fibrations and the uniqueness clause (`exists_modelCategory`),
and the characterization of final maps of README §3.2.3 (`isFinal_iff`).

The structure `FunctorialCylinder` omits the condition of the README's functorial cylinder that
`X ⊔ X ⟶ I X` is a cofibration, since it refers to the class `L`; the theorems carry it as the
hypothesis `hcyl`.
-/

public section

namespace TauCetiRoadmap.ModelCategoryTheory.CylinderModelStructures

open CategoryTheory Limits HomotopicalAlgebra MorphismProperty

universe w v u

variable {C : Type u} [Category.{v} C]

/-- A functorial cylinder: an endofunctor with two ends and a retraction of both. The condition that
`X ⊔ X ⟶ I X` is a cofibration is not a field: it refers to the class of cofibrations and is a
separate hypothesis (`hcyl`) where it is used. (README §1.1.1; Nguyen, Def. 2.4.) -/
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

namespace FunctorialCylinder

variable (cyl : FunctorialCylinder C)

/-- An `I`-homotopy over `A` from `f` to `g`, for maps `X ⟶ W` over `x : X ⟶ A` and `w : W ⟶ A`: a
homotopy `h : I X ⟶ W` from `f` to `g` with `h ≫ w = σ ≫ x`, that is, a homotopy in `Over A` for the
cylinder of README §1.1.5. Its equivalence closure gives the homotopy classes of maps over `A`.
(README §1.3.1, §1.1.5; Nguyen, Def. 2.14, Construction 2.) -/
def HomotopicOver {A X W : C} (x : X ⟶ A) (w : W ⟶ A) (f g : X ⟶ W) : Prop :=
  ∃ h : cyl.I.obj X ⟶ W, cyl.d₀.app X ≫ h = f ∧ cyl.d₁.app X ≫ h = g ∧ h ≫ w = cyl.σ.app X ≫ x

/-- `f : X ⟶ Y`, regarded as a map over `A` through `p : Y ⟶ A`, is a weak equivalence of the model
structure on `Over A` of README §3.1.1: for every right fibration `w : W ⟶ A` (a fibrant object of
`Over A`), precomposition with `f` is a bijection from homotopy classes over `A` of maps `Y ⟶ W` over `p`
to homotopy classes over `A` of maps `X ⟶ W` over `f ≫ p`. The two conjuncts are surjectivity and
injectivity. (README §2.1.1 for the structure of README §1.1.5, §1.2.4.) -/
def IsWeakEquivalenceOver (An : MorphismProperty C) {A X Y : C} (p : Y ⟶ A) (f : X ⟶ Y) : Prop :=
  ∀ ⦃W : C⦄ (w : W ⟶ A), An.rlp w →
    (∀ g : X ⟶ W, g ≫ w = f ≫ p →
      ∃ g' : Y ⟶ W, g' ≫ w = p ∧ Relation.EqvGen (cyl.HomotopicOver (f ≫ p) w) (f ≫ g') g) ∧
    (∀ g₁ g₂ : Y ⟶ W, g₁ ≫ w = p → g₂ ≫ w = p →
      Relation.EqvGen (cyl.HomotopicOver (f ≫ p) w) (f ≫ g₁) (f ≫ g₂) →
      Relation.EqvGen (cyl.HomotopicOver p w) g₁ g₂)

/-- A weak equivalence of a right homotopical structure: `[Y, W] ⟶ [X, W]` is bijective for every
right fibrant `W`. Over the terminal object the conditions of lying over the base hold automatically,
so this is README §2.1.1. (Nguyen, Thm 2.17 (2).) -/
def IsWeakEquivalence [HasTerminal C] (An : MorphismProperty C) {X Y : C} (f : X ⟶ Y) : Prop :=
  cyl.IsWeakEquivalenceOver An (terminal.from Y) f

/-- A final map: for every `p : Y ⟶ A`, `f` is a weak equivalence of the structure on `Over A`.
(README §3.2.1; Nguyen, Def. 3.5.) -/
def IsFinal (An : MorphismProperty C) {X Y : C} (f : X ⟶ Y) : Prop :=
  ∀ ⦃A : C⦄ (p : Y ⟶ A), cyl.IsWeakEquivalenceOver An p f

end FunctorialCylinder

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

/-- A right homotopical structure determines a combinatorial, left proper model structure whose
cofibrations are `L`, whose weak equivalences are those of README §2.1.1, and whose fibrant objects
are the right fibrant objects. The conclusion also records that the trivial fibrations are `R`, that
the trivial cofibrations are generated by a small set (with `C` locally presentable and `L = I₀.rlp.llp`
this makes the structure combinatorial), that a pushout of a weak equivalence along a cofibration is a
weak equivalence (left properness), and that right anodyne extensions are weak equivalences.
(README §2.2.1, §2.2.2; Nguyen, Thm 2.17.) -/
theorem exists_modelCategory [IsLocallyPresentable.{w} C] [HasInitial C] [HasTerminal C]
    (L R I₀ An : MorphismProperty C) [I₀.IsSmall.{w}] (hL : L = I₀.rlp.llp) (hR : R = I₀.rlp)
    (hinit : ∀ X : C, L (initial.to X))
    (hcyl : ∀ X : C, L (coprod.desc (cyl.d₀.app X) (cyl.d₁.app X)))
    (hexact : IsExact.{w} cyl L) (hAn : IsRightAnodyneClass.{w} cyl L An) :
    ∃ M : ModelCategory C,
      @cofibrations _ _ M.categoryWithCofibrations = L ∧
        @weakEquivalences _ _ M.categoryWithWeakEquivalences =
          (fun _ _ f => cyl.IsWeakEquivalence An f : MorphismProperty C) ∧
        @trivialFibrations _ _ M.categoryWithFibrations M.categoryWithWeakEquivalences = R ∧
        (∃ J : MorphismProperty C, J.IsSmall.{w} ∧
          @trivialCofibrations _ _ M.categoryWithCofibrations M.categoryWithWeakEquivalences =
            J.rlp.llp) ∧
        (∀ ⦃P₀ B X P : C⦄ (f : P₀ ⟶ B) (i : P₀ ⟶ X) (j : B ⟶ P) (g : X ⟶ P),
          IsPushout f i j g → L i → cyl.IsWeakEquivalence An f → cyl.IsWeakEquivalence An g) ∧
        An ≤ @weakEquivalences _ _ M.categoryWithWeakEquivalences ∧
        ∀ X : C, @IsFibrant _ _ M.categoryWithFibrations _ X ↔ An.rlp (terminal.from X) := by
  sorry

/-- A map is final exactly when it is a right anodyne extension followed by a trivial fibration.
(README §3.2.3; Nguyen, Prop. 3.11; Cisinski, Prop. 2.5.4.) -/
theorem isFinal_iff [IsLocallyPresentable.{w} C] [HasInitial C]
    (L R I₀ An : MorphismProperty C) [I₀.IsSmall.{w}] (hL : L = I₀.rlp.llp) (hR : R = I₀.rlp)
    (hinit : ∀ X : C, L (initial.to X))
    (hcyl : ∀ X : C, L (coprod.desc (cyl.d₀.app X) (cyl.d₁.app X)))
    (hexact : IsExact.{w} cyl L) (hAn : IsRightAnodyneClass.{w} cyl L An) {X Y : C} (f : X ⟶ Y) :
    cyl.IsFinal An f ↔ ∃ (Z : C) (i : X ⟶ Z) (q : Z ⟶ Y), An i ∧ R q ∧ i ≫ q = f := by
  sorry

end FunctorialCylinder

end TauCetiRoadmap.ModelCategoryTheory.CylinderModelStructures
