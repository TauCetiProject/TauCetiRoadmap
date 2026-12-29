module

public import Mathlib

/-!
# Model categories, derived functors and existence theorems: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It suggests forms
for the central definitions of the roadmap (Quillen functors, homotopy colimit cocones, properness,
accessible model categories, the solution-set condition), with two auxiliary definitions (the
localizer morphism of constant diagrams and the weak equivalences as a property of arrows), and
states, each admitted with `sorry`, Brown's lemma and the saturation of the weak equivalences
(§1.1.1, §1.1.4) and every headline theorem of the README: left derived functors of left Quillen
functors exist, are characterized on cofibrant objects and are absolute (§1.1.2), and a Quillen
adjunction induces an adjunction of derived functors (§2.1.3); pushouts of weak equivalences between
cofibrant objects along cofibrations, homotopy cocartesian pushout squares, and left properness when
every object is cofibrant (§3.3.2); the accessibility of the weak equivalences of a combinatorial
model category (§4.1.3); Smith's
theorem, with a small set generating the trivial cofibrations (§4.2.2); the acyclicity theorem for
right- and left-induced structures (§5.1.2); and the projective and injective model structures
(§6.1.2). It also states the equivalence of left and right Quillen functors in an adjunction
(§2.1.1), and two clauses of §6.2.2: the homotopy colimit functor exists as a left derived functor
of `colim`, and every diagram receives a levelwise weak equivalence from one whose colimit cocone
exhibits a homotopy colimit; and the existence of the homotopy limit functor as a right derived
functor of `lim`. The adjunctions with `Ho(const)` are not stated: they are instances of Mathlib's
`Adjunction.derived` once the derived functors are known to be absolute, as §3.1.4 gives.

Model structures are terms of Mathlib's `HomotopicalAlgebra.ModelCategory`; an existence theorem
produces a term with prescribed classes.
-/

public section

namespace TauCetiRoadmap.ModelCategoryTheory.ModelCategories

open CategoryTheory Limits HomotopicalAlgebra MorphismProperty

universe w v v' v'' v''' v₄ u u' u'' u''' u₄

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

/-- The weak equivalences of a model category are exactly the maps inverted by a localization at
them. (README §1.1.4; Cisinski, Cor. 2.2.19; Hovey, Thm 1.2.10 (iv).) -/
theorem weakEquivalence_iff_isIso_map {H : Type u''} [Category.{v''} H] (L : C ⥤ H)
    [L.IsLocalization (weakEquivalences C)] {X Y : C} (f : X ⟶ Y) :
    WeakEquivalence f ↔ IsIso (L.map f) := by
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

/-- A pair `(LF, α)` is a left derived functor of a left Quillen functor composed with a
localization exactly when `α` is invertible on cofibrant objects. (README §1.1.2; Cisinski,
Prop. 2.3.3.) -/
theorem isLeftDerivedFunctor_iff_isIso_app_of_isCofibrant (F : C ⥤ D) [IsLeftQuillen F]
    {HC : Type u''} [Category.{v''} HC] {HD : Type u'''} [Category.{v'''} HD] (LC : C ⥤ HC)
    [LC.IsLocalization (weakEquivalences C)] (LD : D ⥤ HD) [LD.IsLocalization (weakEquivalences D)]
    (LF : HC ⥤ HD) (α : LC ⋙ LF ⟶ F ⋙ LD) :
    LF.IsLeftDerivedFunctor α (weakEquivalences C) ↔ ∀ X : C, IsCofibrant X → IsIso (α.app X) := by
  sorry

/-- The left derived functor of a left Quillen functor is absolute: composed with any functor it is
a left derived functor of the composite. (README §1.1.2; Cisinski, Cor. 2.3.4.) -/
theorem isLeftDerivedFunctor_comp_of_isLeftQuillen (F : C ⥤ D) [IsLeftQuillen F]
    {HC : Type u''} [Category.{v''} HC] {HD : Type u'''} [Category.{v'''} HD] (LC : C ⥤ HC)
    [LC.IsLocalization (weakEquivalences C)] (LD : D ⥤ HD) [LD.IsLocalization (weakEquivalences D)]
    (LF : HC ⥤ HD) (α : LC ⋙ LF ⟶ F ⋙ LD) [LF.IsLeftDerivedFunctor α (weakEquivalences C)]
    {E : Type u₄} [Category.{v₄} E] (G : HD ⥤ E) :
    (LF ⋙ G).IsLeftDerivedFunctor
      ((Functor.associator LC LF G).inv ≫ Functor.whiskerRight α G) (weakEquivalences C) := by
  sorry

/-- A Quillen adjunction has a total left derived functor of its left adjoint and a total right
derived functor of its right adjoint, and they are adjoint by an adjunction whose unit and counit
are compatible with those of `adj`, as for Mathlib's `Adjunction.derived'`. (README §2.1.3;
Cisinski, Thm 2.3.9; Hovey, Lemma 1.3.10.) -/
theorem exists_derived_adjunction {F : C ⥤ D} {G : D ⥤ C} (adj : F ⊣ G) [IsLeftQuillen F]
    {HC : Type u''} [Category.{v''} HC] {HD : Type u'''} [Category.{v'''} HD] (LC : C ⥤ HC)
    [LC.IsLocalization (weakEquivalences C)] (LD : D ⥤ HD)
    [LD.IsLocalization (weakEquivalences D)] :
    ∃ (LF : HC ⥤ HD) (RG : HD ⥤ HC) (α : LC ⋙ LF ⟶ F ⋙ LD) (β : G ⋙ LC ⟶ LD ⋙ RG),
      LF.IsLeftDerivedFunctor α (weakEquivalences C) ∧
        RG.IsRightDerivedFunctor β (weakEquivalences D) ∧
        ∃ adj' : LF ⊣ RG,
          (∀ X : C, adj'.unit.app (LC.obj X) ≫ RG.map (α.app X) =
            LC.map (adj.unit.app X) ≫ β.app (F.obj X)) ∧
          ∀ Y : D, LF.map (β.app Y) ≫ adj'.counit.app (LD.obj Y) =
            α.app (G.obj Y) ≫ LD.map (adj.counit.app Y) := by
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

section HomotopyPushout

variable {C : Type u} [Category.{v} C] [ModelCategory C]

/-- In any model category the pushout of a weak equivalence between cofibrant objects along a
cofibration is a weak equivalence. (README §3.3.2; Cisinski, Prop. 2.3.27.) -/
theorem weakEquivalence_of_isPushout_of_isCofibrant {A B X Y : C} {f : A ⟶ X} {i : A ⟶ B}
    {j : X ⟶ Y} {g : B ⟶ Y} (sq : IsPushout f i j g) [IsCofibrant A] [IsCofibrant X]
    [Cofibration i] [WeakEquivalence f] : WeakEquivalence g := by
  sorry

/-- A pushout square of a map between cofibrant objects along a cofibration is homotopy
cocartesian: its cocone exhibits its terminal corner as a homotopy colimit of the span. (README
§3.2.2, §3.3.2; Cisinski, Cor. 2.3.28.) -/
theorem isHomotopyColimit_of_isPushout {A B X Y : C} {f : A ⟶ X} {i : A ⟶ B} {j : X ⟶ Y}
    {g : B ⟶ Y} (sq : IsPushout f i j g) [IsCofibrant A] [IsCofibrant X] [Cofibration i] :
    IsHomotopyColimit (weakEquivalences C) sq.cocone := by
  sorry

end HomotopyPushout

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

/-! ## Layer 4: accessible model categories and Smith's recognition theorem -/

section Accessible

/-- A model category is accessible when it is locally presentable and both of its weak
factorization systems are accessible in the sense of Part WeakFactorizationSystems §3.2.1: each has
a functorial factorization whose middle-object functor is accessible. (README §4.1.1; HKRS,
Def. 3.1.6.) -/
class IsAccessibleModel (C : Type u) [Category.{v} C] [ModelCategory C] : Prop where
  isLocallyPresentable : IsLocallyPresentable.{w} C
  exists_cofibrations :
    ∃ fd : (cofibrations C).FunctorialFactorizationData (trivialFibrations C), fd.Z.IsAccessible.{w}
  exists_trivialCofibrations :
    ∃ fd : (trivialCofibrations C).FunctorialFactorizationData (fibrations C), fd.Z.IsAccessible.{w}

variable (C : Type u) [Category.{v} C] [ModelCategory C]

/-- The weak equivalences of `C`, as a property of the objects of the arrow category. -/
def weakEquivalencesArrow : ObjectProperty (CategoryTheory.Arrow C) := fun f ↦
  weakEquivalences C f.hom

/-- In a combinatorial model category, with generating sets `I` and `J`, the weak equivalences form
an accessible full subcategory of the arrow category. (README §4.1.3; HTT, Cor. A.2.6.8.) -/
theorem isAccessibleCategory_weakEquivalencesArrow [IsLocallyPresentable.{w} C]
    (I J : MorphismProperty C) [I.IsSmall.{w}] [J.IsSmall.{w}] (hI : cofibrations C = I.rlp.llp)
    (hJ : trivialCofibrations C = J.rlp.llp) :
    IsAccessibleCategory.{w} (weakEquivalencesArrow C).FullSubcategory := by
  sorry

/-- In a combinatorial model category, with generating sets `I` and `J`, the weak equivalences form
an accessibly embedded full subcategory of the arrow category. (README §4.1.3; HTT,
Cor. A.2.6.8.) -/
theorem exists_isClosedUnderCardinalFilteredColimits_weakEquivalencesArrow
    [IsLocallyPresentable.{w} C] (I J : MorphismProperty C) [I.IsSmall.{w}] [J.IsSmall.{w}]
    (hI : cofibrations C = I.rlp.llp) (hJ : trivialCofibrations C = J.rlp.llp) :
    ∃ (κ : Cardinal.{w}) (_ : Fact κ.IsRegular),
      (weakEquivalencesArrow C).IsClosedUnderCardinalFilteredColimits κ := by
  sorry

end Accessible

section Smith

variable {C : Type u} [Category.{v} C]

/-- The solution-set condition for a class `W` at a class `I`: every square from a map of `I` to a
map of `W` factors through a map in a small subset of `W` depending only on the map of `I`. It is a
condition on a class of maps, distinct from Mathlib's `CategoryTheory.SolutionSetCondition` on a
functor. (README §4.2.1; Beke, Def. 1.5.) -/
def SolutionSetConditionAt (W I : MorphismProperty C) : Prop :=
  ∀ ⦃A B : C⦄ (i : A ⟶ B), I i → ∃ W₀ : MorphismProperty C, W₀.IsSmall.{w} ∧ W₀ ≤ W ∧
    ∀ ⦃X Y : C⦄ (f : X ⟶ Y), W f →
      ∀ sq : CategoryTheory.Arrow.mk i ⟶ CategoryTheory.Arrow.mk f,
        ∃ (X' Y' : C) (f' : X' ⟶ Y') (_ : W₀ f')
          (a : CategoryTheory.Arrow.mk i ⟶ CategoryTheory.Arrow.mk f')
          (b : CategoryTheory.Arrow.mk f' ⟶ CategoryTheory.Arrow.mk f), a ≫ b = sq

/-- Smith's recognition theorem: a model structure with weak equivalences `W` and cofibrations
`I.rlp.llp` whose trivial cofibrations are generated by a small set `J`, so that it is
combinatorial. (README §4.2.2; Beke, Thm 1.7; HTT, Prop. A.2.6.10.) -/
theorem exists_modelCategory_of_smith [IsLocallyPresentable.{w} C] (W I : MorphismProperty C)
    [I.IsSmall.{w}] [W.HasTwoOutOfThreeProperty] [W.IsStableUnderRetracts] (hI : I.rlp ≤ W)
    [(I.rlp.llp ⊓ W).IsStableUnderCobaseChange]
    [(I.rlp.llp ⊓ W).IsStableUnderTransfiniteComposition.{w}]
    (hW : SolutionSetConditionAt.{w} W I) :
    ∃ M : ModelCategory C,
      @weakEquivalences _ _ M.categoryWithWeakEquivalences = W ∧
        @cofibrations _ _ M.categoryWithCofibrations = I.rlp.llp ∧
        ∃ J : MorphismProperty C, J.IsSmall.{w} ∧ J.rlp.llp = I.rlp.llp ⊓ W := by
  sorry

end Smith

/-! ## Layer 5: induced model structures -/

section Induced

variable {M : Type u} [Category.{v} M] [ModelCategory M]

/-- The acyclicity theorem, right-induced form: along a right adjoint `U` from a locally presentable
category to an accessible model category, a model structure whose weak equivalences and fibrations
are created by `U` exists exactly when every map with the left lifting property against the maps
that `U` sends to fibrations is sent by `U` to a weak equivalence, and it is then accessible.
(README §5.1.2; GKR, Cor. 2.7; HKRS, Cor. 3.3.4.) -/
theorem exists_rightInduced_iff [IsAccessibleModel.{w} M] {C : Type u'} [Category.{v'} C]
    [IsLocallyPresentable.{w} C] (U : C ⥤ M) [U.IsRightAdjoint] :
    (∃ MC : ModelCategory C, @IsAccessibleModel.{w} C _ MC ∧
      @weakEquivalences _ _ MC.categoryWithWeakEquivalences =
        (weakEquivalences M).inverseImage U ∧
      @fibrations _ _ MC.categoryWithFibrations = (fibrations M).inverseImage U) ↔
      ((fibrations M).inverseImage U).llp ≤ (weakEquivalences M).inverseImage U := by
  sorry

/-- The acyclicity theorem, left-induced form: along a left adjoint `V` from a locally presentable
category to an accessible model category, a model structure whose weak equivalences and
cofibrations are created by `V` exists exactly when every map with the right lifting property
against the maps that `V` sends to cofibrations is sent by `V` to a weak equivalence, and it is then
accessible. (README §5.1.2; GKR, Cor. 2.7; HKRS, Cor. 3.3.4.) -/
theorem exists_leftInduced_iff [IsAccessibleModel.{w} M] {K : Type u'} [Category.{v'} K]
    [IsLocallyPresentable.{w} K] (V : K ⥤ M) [V.IsLeftAdjoint] :
    (∃ MK : ModelCategory K, @IsAccessibleModel.{w} K _ MK ∧
      @weakEquivalences _ _ MK.categoryWithWeakEquivalences =
        (weakEquivalences M).inverseImage V ∧
      @cofibrations _ _ MK.categoryWithCofibrations = (cofibrations M).inverseImage V) ↔
      ((cofibrations M).inverseImage V).rlp ≤ (weakEquivalences M).inverseImage V := by
  sorry

end Induced

/-! ## Layer 6: diagram categories -/

section Diagrams

variable {M : Type u} [Category.{v} M] [ModelCategory M]

/-- The projective model structure on diagrams in an accessible model category: levelwise weak
equivalences and fibrations; it is accessible. (README §6.1.2; HKRS, Thm 3.4.1.) -/
theorem exists_projective [IsAccessibleModel.{w} M] (J : Type w) [SmallCategory J] :
    ∃ MJ : ModelCategory (J ⥤ M), @IsAccessibleModel.{w} (J ⥤ M) _ MJ ∧
      @weakEquivalences _ _ MJ.categoryWithWeakEquivalences =
        (weakEquivalences M).functorCategory J ∧
      @fibrations _ _ MJ.categoryWithFibrations = (fibrations M).functorCategory J := by
  sorry

/-- The injective model structure on diagrams in an accessible model category: levelwise weak
equivalences and cofibrations; it is accessible. (README §6.1.2; HKRS, Thm 3.4.1.) -/
theorem exists_injective [IsAccessibleModel.{w} M] (J : Type w) [SmallCategory J] :
    ∃ MJ : ModelCategory (J ⥤ M), @IsAccessibleModel.{w} (J ⥤ M) _ MJ ∧
      @weakEquivalences _ _ MJ.categoryWithWeakEquivalences =
        (weakEquivalences M).functorCategory J ∧
      @cofibrations _ _ MJ.categoryWithCofibrations = (cofibrations M).functorCategory J := by
  sorry

/-- For an accessible model category and a small category `J`, the colimit functor composed with a
localization has a left derived functor for the levelwise weak equivalences: the homotopy colimit
functor. Colimits of shape `J` exist by local presentability; the instance is assumed to form
`colim`. (README §6.2.2; Cisinski, 2.3.14.) -/
theorem hasLeftDerivedFunctor_colim [IsAccessibleModel.{w} M] (J : Type w) [SmallCategory J]
    [HasColimitsOfShape J M] {H : Type u''} [Category.{v''} H] (L : M ⥤ H)
    [L.IsLocalization (weakEquivalences M)] :
    ((colim : (J ⥤ M) ⥤ M) ⋙ L).HasLeftDerivedFunctor
      ((weakEquivalences M).functorCategory J) := by
  sorry

/-- For an accessible model category, every diagram `F` receives a levelwise weak equivalence from a
diagram whose colimit cocone exhibits a homotopy colimit, for instance a projectively cofibrant
replacement; a cocone on `F` itself need not exhibit one. (README §6.2.2; Cisinski, Ex. 2.3.21.) -/
theorem exists_isHomotopyColimit_colimitCocone [IsAccessibleModel.{w} M] {J : Type w}
    [SmallCategory J] [HasColimitsOfShape J M] (F : J ⥤ M) :
    ∃ (F' : J ⥤ M) (φ : F' ⟶ F), (weakEquivalences M).functorCategory J φ ∧
      IsHomotopyColimit (weakEquivalences M) (colimit.cocone F') := by
  sorry

/-- For an accessible model category, `lim` composed with a localization has a right derived
functor for the levelwise weak equivalences: the homotopy limit functor. (README §6.2.2; HTT,
Rem. A.2.8.8.) -/
theorem hasRightDerivedFunctor_lim [IsAccessibleModel.{w} M] (J : Type w) [SmallCategory J]
    [HasLimitsOfShape J M] {H : Type u''} [Category.{v''} H] (L : M ⥤ H)
    [L.IsLocalization (weakEquivalences M)] :
    ((lim : (J ⥤ M) ⥤ M) ⋙ L).HasRightDerivedFunctor
      ((weakEquivalences M).functorCategory J) := by
  sorry

end Diagrams

end TauCetiRoadmap.ModelCategoryTheory.ModelCategories
