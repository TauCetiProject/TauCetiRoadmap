module

public import Mathlib

/-!
# Model categories, derived functors and existence theorems: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It suggests forms for
the central definitions of the roadmap (Quillen functors, homotopy colimit cocones, properness, the
solution-set condition) and states some of its theorems, each admitted with `sorry`. Model structures
are terms of Mathlib's `HomotopicalAlgebra.ModelCategory`; an existence theorem produces a term with
prescribed classes.
-/

public section

namespace TauCetiRoadmap.ModelCategoryTheory.ModelCategories

open CategoryTheory Limits HomotopicalAlgebra MorphismProperty

universe w v v' v'' u u' u''

/-! ## Layer 1: deriving functors -/

section Brown

variable {C : Type u} [Category.{v} C] [ModelCategory C] {D : Type u'} [Category.{v'} D]

/-- K. Brown's lemma: a functor sending trivial cofibrations between cofibrant objects into a class
with two out of three sends weak equivalences between cofibrant objects into it. (README §1.1.1.) -/
theorem map_mem_of_weakEquivalence_of_isCofibrant (F : C ⥤ D) (W : MorphismProperty D)
    [W.HasTwoOutOfThreeProperty] [W.ContainsIdentities]
    (hF : ∀ ⦃X Y : C⦄ (f : X ⟶ Y), IsCofibrant X → IsCofibrant Y → Cofibration f →
      WeakEquivalence f → W (F.map f))
    ⦃X Y : C⦄ (f : X ⟶ Y) [IsCofibrant X] [IsCofibrant Y] [WeakEquivalence f] : W (F.map f) := by
  sorry

end Brown

/-! ## Layer 2: Quillen functors -/

section Quillen

variable {C : Type u} [Category.{v} C] [ModelCategory C] {D : Type u'} [Category.{v'} D]
  [ModelCategory D]

/-- A left Quillen functor preserves cofibrations and trivial cofibrations. (README §2.1.1.) -/
class IsLeftQuillen (F : C ⥤ D) : Prop where
  cofibrations_le : cofibrations C ≤ (cofibrations D).inverseImage F
  trivialCofibrations_le : trivialCofibrations C ≤ (trivialCofibrations D).inverseImage F

/-- A right Quillen functor preserves fibrations and trivial fibrations. (README §2.1.1.) -/
class IsRightQuillen (G : D ⥤ C) : Prop where
  fibrations_le : fibrations D ≤ (fibrations C).inverseImage G
  trivialFibrations_le : trivialFibrations D ≤ (trivialFibrations C).inverseImage G

/-- In an adjunction the left adjoint is left Quillen exactly when the right adjoint is right
Quillen. (README §2.1.1; Hovey, Lemma 1.3.4.) -/
theorem isLeftQuillen_iff_isRightQuillen {F : C ⥤ D} {G : D ⥤ C} (adj : F ⊣ G) :
    IsLeftQuillen F ↔ IsRightQuillen G := by
  sorry

/-- A left Quillen functor composed with a localization of the target has a left derived functor.
(README §1.1.2, §2.1.3.) -/
theorem hasLeftDerivedFunctor_of_isLeftQuillen (F : C ⥤ D) [IsLeftQuillen F] {H : Type u''}
    [Category.{v''} H] (L : D ⥤ H) [L.IsLocalization (weakEquivalences D)] :
    (F ⋙ L).HasLeftDerivedFunctor (weakEquivalences C) := by
  sorry

end Quillen

/-! ## Layer 3: homotopy colimit cocones and properness -/

section HomotopyColimit

variable {C : Type u} [Category.{v} C] (W : MorphismProperty C) {J : Type u'} [Category.{v'} J]

/-- The localizer morphism given by the constant-diagram functor, for the levelwise class on
diagrams. -/
def constLocalizerMorphism : LocalizerMorphism W (W.functorCategory J) where
  functor := Functor.const J
  map := fun _ _ _ hf _ ↦ hf

/-- A cocone `c` over `F` exhibits its point as a homotopy colimit of `F` when its image is a
universal arrow from `F` to the functor induced by constant diagrams between the localizations at
`W` and at the levelwise class. (README §3.1.1; Cisinski, Def. 2.3.20.) -/
def IsHomotopyColimit {F : J ⥤ C} (c : Cocone F) : Prop :=
  ∀ Y : W.Localization, Function.Bijective
    (fun g : W.Q.obj c.pt ⟶ Y ↦
      (W.functorCategory J).Q.map c.ι ≫
        (CatCommSq.iso (constLocalizerMorphism W (J := J)).functor W.Q (W.functorCategory J).Q
          ((constLocalizerMorphism W (J := J)).localizedFunctor W.Q
            (W.functorCategory J).Q)).hom.app c.pt ≫
        ((constLocalizerMorphism W (J := J)).localizedFunctor W.Q
          (W.functorCategory J).Q).map g)

end HomotopyColimit

section Proper

variable (C : Type u) [Category.{v} C] [ModelCategory C]

/-- A model category is left proper when the pushout of a weak equivalence along a cofibration is a
weak equivalence. (README §3.3.1; HTT, Def. A.2.4.1.) -/
class IsLeftProper : Prop where
  weakEquivalence_of_isPushout ⦃A B X Y : C⦄ {f : A ⟶ X} {i : A ⟶ B} {j : X ⟶ Y} {g : B ⟶ Y}
    (sq : IsPushout f i j g) [Cofibration i] [WeakEquivalence f] : WeakEquivalence g

/-- A model category is right proper when the pullback of a weak equivalence along a fibration is a
weak equivalence. (README §3.3.1.) -/
class IsRightProper : Prop where
  weakEquivalence_of_isPullback ⦃A B X Y : C⦄ {f : A ⟶ X} {i : A ⟶ B} {j : X ⟶ Y} {g : B ⟶ Y}
    (sq : IsPullback f i j g) [Fibration j] [WeakEquivalence g] : WeakEquivalence f

/-- A model category in which every object is cofibrant is left proper. (README §3.3.2; HTT,
Prop. A.2.4.2.) -/
theorem isLeftProper_of_isCofibrant [∀ X : C, IsCofibrant X] : IsLeftProper C := by
  sorry

end Proper

/-! ## Layer 4: Smith's recognition theorem -/

section Smith

variable {C : Type u} [Category.{v} C]

/-- The solution-set condition for a class `W` at a class `I`: every square from a map of `I` to a
map of `W` factors through a map in a small subset of `W` depending only on the map of `I`.
(README §4.2.1; Beke, Def. 1.5.) -/
def SolutionSetCondition (W I : MorphismProperty C) : Prop :=
  ∀ ⦃A B : C⦄ (i : A ⟶ B), I i → ∃ W₀ : MorphismProperty C, W₀.IsSmall.{w} ∧ W₀ ≤ W ∧
    ∀ ⦃X Y : C⦄ (f : X ⟶ Y), W f →
      ∀ sq : CategoryTheory.Arrow.mk i ⟶ CategoryTheory.Arrow.mk f,
        ∃ (X' Y' : C) (f' : X' ⟶ Y') (_ : W₀ f')
          (a : CategoryTheory.Arrow.mk i ⟶ CategoryTheory.Arrow.mk f')
          (b : CategoryTheory.Arrow.mk f' ⟶ CategoryTheory.Arrow.mk f), a ≫ b = sq

/-- Smith's recognition theorem. (README §4.2.2; Beke, Thm 1.7; HTT, Prop. A.2.6.10.) -/
theorem exists_modelCategory_of_smith [IsLocallyPresentable.{w} C] (W I : MorphismProperty C)
    [I.IsSmall.{w}] [W.HasTwoOutOfThreeProperty] [W.IsStableUnderRetracts] (hI : I.rlp ≤ W)
    [(I.rlp.llp ⊓ W).IsStableUnderCobaseChange]
    [(I.rlp.llp ⊓ W).IsStableUnderTransfiniteComposition.{w}]
    (hW : SolutionSetCondition.{w} W I) :
    ∃ M : ModelCategory C,
      @weakEquivalences _ _ M.categoryWithWeakEquivalences = W ∧
        @cofibrations _ _ M.categoryWithCofibrations = I.rlp.llp := by
  sorry

end Smith

end TauCetiRoadmap.ModelCategoryTheory.ModelCategories
