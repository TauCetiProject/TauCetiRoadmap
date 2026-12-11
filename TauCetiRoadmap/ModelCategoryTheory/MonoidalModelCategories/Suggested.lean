module

public import Mathlib
public import TauCeti.CategoryTheory.Monoidal.Mod.Tensor

/-!
# Monoidal and enriched model categories: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It imports Mathlib
and Tau Ceti's balanced tensor product of modules over a commutative monoid.

It suggests forms for the central definitions: left Quillen bifunctors (README Conventions and
§1.1.1, the notion of Part ModelCategories §2.4.1, whose `Suggested.lean` has no form for it),
monoidal model categories in Hovey's sense (§2.1.1), model categories over a monoidal model category
for a left action (§3.1.1), combinatorial model categories (Part ModelCategories §4.1.1), and the
monoid axiom (§4.1.1) with the class of maps it is about. Closedness of the tensor product and of
the action is carried by separate instances `Functor.IsLeftAdjoint`.

It states, each admitted with `sorry`:
* that the partial functors of a left Quillen bifunctor at a cofibrant object preserve
  cofibrations (Part ModelCategories §2.4.1, used throughout);
* for §2.1.2 and §2.3.1: the cofibrant objects are closed under the tensor product, the tensor
  product has a left derived bifunctor, and the homotopy category carries a closed monoidal
  structure whose tensor product is a given left derived bifunctor and whose unit is the image of
  the unit;
* for §3.2.1: the action of a `V`-model category has a left derived bifunctor, and the homotopy
  category of the `V`-model category is a closed module over that of `V`, with action a given left
  derived bifunctor of the action;
* for §4.2.1 and §4.3.1: the right-induced model structures on left modules over a monoid and on
  monoids, combinatorial, in each of the cases of the README; and, for a commutative monoid that is
  cofibrant or under the monoid axiom with a cofibrant unit, that modules form a monoidal model
  category for the balanced tensor product of Tau Ceti's `Mod.monoidalCategory`;
* for §5.1.1: a model structure on simplicial sets with the monomorphisms as cofibrations and the
  Kan fibrations as fibrations makes simplicial sets a monoidal model category for the product, in
  which every object is cofibrant, the weak equivalences are stable under filtered colimits and the
  monoid axiom holds.

Headline statements not stated here, with what is missing at the pins:
* the coherence of the monoidal structure of §2.3.1 and of the module structure of §3.2.1 with the
  constraints of `V` and of the action, the symmetry of §2.3.1, and the enrichment of §3.2.1: they
  need the derived natural transformations of composites of derived bifunctors, which neither
  Mathlib nor Tau Ceti has;
* commutative monoids (§4.5.3): being freely powered refers to the projective model structure on
  objects with an action of a symmetric group (Part ModelCategories §6.1.2), not at the pins;
* the realization of simplicial objects (§5.2.2): the Reedy model structure on simplicial objects
  is not at the pins (Part ReedyCategories §4.1.3);
* homotopy colimits as functor tensor products with a Reedy cofibrant weight (§5.2.4): the
  projective and injective Reedy model structures of a dualizable Reedy category are not at the
  pins (Part ReedyCategories §6.1.3), nor is the functor tensor product of diagrams for a monoidal
  action.
-/

public section

namespace TauCetiRoadmap.ModelCategoryTheory.MonoidalModelCategories

open CategoryTheory Limits HomotopicalAlgebra MonoidalCategory

universe w v v₁ v₂ v₃ v' v'' u u₁ u₂ u₃ u' u''

/-! ## Layer 1: left Quillen bifunctors -/

section Bifunctor

variable {C₁ : Type u₁} [Category.{v₁} C₁] [ModelCategory C₁] {C₂ : Type u₂} [Category.{v₂} C₂]
  [ModelCategory C₂] {C₃ : Type u₃} [Category.{v₃} C₃] [ModelCategory C₃]

/-- A bifunctor between model categories is a left Quillen bifunctor when it preserves initial
objects in each variable and the pushout-product of two cofibrations is a cofibration, and a weak
equivalence as soon as one of the two is. The condition on initial objects holds for the left
adjoint of an adjunction of two variables, and does not follow from the others: a bifunctor
constant in its first variable has every pushout-product an isomorphism. (README Conventions,
§1.1.1; Part ModelCategories §2.4.1; Hovey, Def. 4.2.1; HTT, Def. A.3.1.1.) -/
structure IsLeftQuillenBifunctor (F : C₁ ⥤ C₂ ⥤ C₃) : Prop where
  isInitial_left ⦃A : C₁⦄ (hA : IsInitial A) (Y : C₂) : Nonempty (IsInitial ((F.obj A).obj Y))
  isInitial_right (X : C₁) ⦃B : C₂⦄ (hB : IsInitial B) : Nonempty (IsInitial ((F.obj X).obj B))
  cofibration ⦃A B : C₁⦄ ⦃X Y : C₂⦄ (i : A ⟶ B) (j : X ⟶ Y) (sq : F.PushoutObjObj i j)
    [Cofibration i] [Cofibration j] : Cofibration sq.ι
  weakEquivalence_left ⦃A B : C₁⦄ ⦃X Y : C₂⦄ (i : A ⟶ B) (j : X ⟶ Y)
    (sq : F.PushoutObjObj i j) [Cofibration i] [Cofibration j] [WeakEquivalence i] :
    WeakEquivalence sq.ι
  weakEquivalence_right ⦃A B : C₁⦄ ⦃X Y : C₂⦄ (i : A ⟶ B) (j : X ⟶ Y)
    (sq : F.PushoutObjObj i j) [Cofibration i] [Cofibration j] [WeakEquivalence j] :
    WeakEquivalence sq.ι

/-- For a left Quillen bifunctor and a cofibrant object `A`, the partial functor `F(A, −)` preserves
cofibrations: the pushout-product of `∅ ⟶ A` with `j` is `F(A, j)`, because `F(∅, −)` takes initial
values. (Part ModelCategories §2.4.1; Hovey, Rem. 4.2.3.) -/
theorem IsLeftQuillenBifunctor.cofibration_map {F : C₁ ⥤ C₂ ⥤ C₃} (hF : IsLeftQuillenBifunctor F)
    (A : C₁) [IsCofibrant A] ⦃X Y : C₂⦄ (j : X ⟶ Y) [Cofibration j] :
    Cofibration ((F.obj A).map j) := by
  sorry

end Bifunctor

/-! ## Layer 2: monoidal model categories -/

section Monoidal

variable (V : Type u) [Category.{v} V] [ModelCategory V] [MonoidalCategory V]

/-- Hovey's monoidal model category: the tensor product is a left Quillen bifunctor and the unit
axiom holds, stated here for every weak equivalence `q : Q ⟶ 𝟙_ V` out of a cofibrant object, which
by README §2.1.1 is equivalent to asking it for one cofibrant replacement of the unit. Closedness is
carried separately by the instances `(tensorLeft X).IsLeftAdjoint` and
`(tensorRight X).IsLeftAdjoint`.
(README Conventions, §2.1.1; Hovey, Def. 4.2.6.) -/
class IsMonoidalModelCategory : Prop where
  isLeftQuillenBifunctor : IsLeftQuillenBifunctor (curriedTensor V)
  weakEquivalence_whiskerRight ⦃Q : V⦄ (q : Q ⟶ 𝟙_ V) [IsCofibrant Q] [WeakEquivalence q] (X : V)
    [IsCofibrant X] : WeakEquivalence (q ▷ X)
  weakEquivalence_whiskerLeft ⦃Q : V⦄ (q : Q ⟶ 𝟙_ V) [IsCofibrant Q] [WeakEquivalence q] (X : V)
    [IsCofibrant X] : WeakEquivalence (X ◁ q)

/-- The cofibrant objects are closed under the tensor product. (README §2.1.2; Higher Algebra,
Ex. 4.1.7.6.) -/
theorem isCofibrant_tensor (h : IsLeftQuillenBifunctor (curriedTensor V)) (X Y : V)
    [IsCofibrant X] [IsCofibrant Y] : IsCofibrant (X ⊗ Y) := by
  sorry

/-- The tensor product of a monoidal model category, composed with a localization, has a left
derived bifunctor. (README §2.3.1; Part ModelCategories §1.3.1; Hovey, Prop. 4.3.1.) -/
theorem hasLeftDerivedFunctor₂_tensor (h : IsLeftQuillenBifunctor (curriedTensor V))
    {D : Type u'} [Category.{v'} D] (L : V ⥤ D) [L.IsLocalization (weakEquivalences V)] :
    (curriedTensor V ⋙ (Functor.whiskeringRight V V D).obj L).HasLeftDerivedFunctor₂
      (weakEquivalences V) (weakEquivalences V) := by
  sorry

/-- The homotopy category of a closed monoidal model category is closed monoidal, with tensor
product the left derived bifunctor of the tensor product and unit the image of the unit. (README
§2.3.1; Hovey, Thm 4.3.2.) -/
theorem exists_monoidalCategory_localization [IsMonoidalModelCategory V]
    [∀ X : V, (tensorLeft X).IsLeftAdjoint] [∀ X : V, (tensorRight X).IsLeftAdjoint]
    {D : Type u'} [Category.{v'} D] (L : V ⥤ D) [L.IsLocalization (weakEquivalences V)]
    (T : D ⥤ D ⥤ D)
    (α : (((Functor.whiskeringLeft₂ D).obj L).obj L).obj T ⟶
      curriedTensor V ⋙ (Functor.whiskeringRight V V D).obj L)
    (hT : T.IsLeftDerivedFunctor₂ α (weakEquivalences V) (weakEquivalences V)) :
    ∃ (_ : MonoidalCategory D), Nonempty (curriedTensor D ≅ T) ∧
      Nonempty (𝟙_ D ≅ L.obj (𝟙_ V)) ∧ (∀ X : D, (tensorLeft X).IsLeftAdjoint) ∧
        ∀ X : D, (tensorRight X).IsLeftAdjoint := by
  sorry

end Monoidal

/-! ## Layer 3: model categories over a monoidal model category -/

section ModelCategoryOver

variable (V : Type u₁) [Category.{v₁} V] [ModelCategory V] [MonoidalCategory V]
  (M : Type u₂) [Category.{v₂} M] [ModelCategory M] [MonoidalLeftAction V M]

/-- Hovey's `V`-model category, for a left action of `V` on `M`: the action is a left Quillen
bifunctor and `Q ⊙ X ⟶ 𝟙_ V ⊙ X` is a weak equivalence for every weak equivalence `Q ⟶ 𝟙_ V` out of
a cofibrant object and every cofibrant `X`. Closedness of the action is carried separately by the
instances `(MonoidalLeftAction.actionLeft M K).IsLeftAdjoint` and
`(MonoidalLeftAction.actionRight V X).IsLeftAdjoint`. (README Conventions, §3.1.1; Hovey,
Def. 4.2.18.) -/
class IsModelCategoryOver : Prop where
  isLeftQuillenBifunctor : IsLeftQuillenBifunctor (MonoidalLeftAction.curriedAction V M)
  weakEquivalence_actionHomLeft ⦃Q : V⦄ (q : Q ⟶ 𝟙_ V) [IsCofibrant Q] [WeakEquivalence q] (X : M)
    [IsCofibrant X] : WeakEquivalence (((MonoidalLeftAction.curriedAction V M).map q).app X)

/-- The action of a `V`-model category, composed with a localization of `M`, has a left derived
bifunctor. (README §3.2.1; Hovey, Thm 4.3.4 (1).) -/
theorem hasLeftDerivedFunctor₂_action [IsModelCategoryOver V M] {D : Type u'} [Category.{v'} D]
    (L : M ⥤ D) [L.IsLocalization (weakEquivalences M)] :
    (MonoidalLeftAction.curriedAction V M ⋙
      (Functor.whiskeringRight M M D).obj L).HasLeftDerivedFunctor₂
        (weakEquivalences V) (weakEquivalences M) := by
  sorry

/-- The homotopy category of a `V`-model category with a closed action is a closed module over the
homotopy category of a closed monoidal model category `V`: for left derived bifunctors `T` of the
tensor product and `A` of the action, the localization of `V` has a monoidal structure with tensor
product `T`, and the localization of `M` a left action of it with action bifunctor `A` whose partial
functors are left adjoints. (README §3.2.1; Hovey, Thm 4.3.4 (1).) -/
theorem exists_monoidalLeftAction_localization [IsMonoidalModelCategory V]
    [IsModelCategoryOver V M] [∀ X : V, (tensorLeft X).IsLeftAdjoint]
    [∀ X : V, (tensorRight X).IsLeftAdjoint]
    [∀ K : V, (MonoidalLeftAction.actionLeft M K).IsLeftAdjoint]
    [∀ X : M, (MonoidalLeftAction.actionRight V X).IsLeftAdjoint]
    {DV : Type u'} [Category.{v'} DV] (LV : V ⥤ DV) [LV.IsLocalization (weakEquivalences V)]
    {DM : Type u''} [Category.{v''} DM] (LM : M ⥤ DM) [LM.IsLocalization (weakEquivalences M)]
    (T : DV ⥤ DV ⥤ DV)
    (β : (((Functor.whiskeringLeft₂ DV).obj LV).obj LV).obj T ⟶
      curriedTensor V ⋙ (Functor.whiskeringRight V V DV).obj LV)
    (hT : T.IsLeftDerivedFunctor₂ β (weakEquivalences V) (weakEquivalences V))
    (A : DV ⥤ DM ⥤ DM)
    (α : (((Functor.whiskeringLeft₂ DM).obj LV).obj LM).obj A ⟶
      MonoidalLeftAction.curriedAction V M ⋙ (Functor.whiskeringRight M M DM).obj LM)
    (hA : A.IsLeftDerivedFunctor₂ α (weakEquivalences V) (weakEquivalences M)) :
    ∃ (_ : MonoidalCategory DV) (_ : MonoidalLeftAction DV DM),
      Nonempty (curriedTensor DV ≅ T) ∧ Nonempty (MonoidalLeftAction.curriedAction DV DM ≅ A) ∧
        (∀ K : DV, (MonoidalLeftAction.actionLeft DM K).IsLeftAdjoint) ∧
        ∀ X : DM, (MonoidalLeftAction.actionRight DV X).IsLeftAdjoint := by
  sorry

end ModelCategoryOver

/-! ## Layer 4: the monoid axiom, monoids and modules -/

section Algebras

/-- A model category is combinatorial when it is locally presentable and its cofibrations and
trivial cofibrations are `I.rlp.llp` and `J.rlp.llp` for small sets of maps `I`, `J`. (Part
ModelCategories §4.1.1; HTT, Def. A.2.6.1.) -/
class IsCombinatorialModel (C : Type u) [Category.{v} C] [ModelCategory C] : Prop where
  isLocallyPresentable : IsLocallyPresentable.{w} C
  exists_generators : ∃ I J : MorphismProperty C, I.IsSmall.{w} ∧ J.IsSmall.{w} ∧
    cofibrations C = I.rlp.llp ∧ trivialCofibrations C = J.rlp.llp

variable (V : Type u) [Category.{v} V] [ModelCategory V] [MonoidalCategory V]

/-- The maps `X ◁ f` and `f ▷ X` for a trivial cofibration `f` and an arbitrary object `X`. (README
§4.1.1.) -/
inductive tensorTrivialCofibrations : MorphismProperty V
  | whiskerLeft (X : V) {A B : V} (f : A ⟶ B) (hf : trivialCofibrations V f) :
      tensorTrivialCofibrations (X ◁ f)
  | whiskerRight {A B : V} (f : A ⟶ B) (hf : trivialCofibrations V f) (X : V) :
      tensorTrivialCofibrations (f ▷ X)

/-- The monoid axiom: the class generated by `tensorTrivialCofibrations` under pushouts, transfinite
compositions indexed in the universe `w` and retracts consists of weak equivalences. It is stated by
asking for one class with these closure properties that contains the generators and consists of weak
equivalences; the smallest such class is then one. (README §4.1.1; Schwede–Shipley, Def. 3.3;
Higher Algebra, Def. 4.1.8.1.) -/
def MonoidAxiom : Prop :=
  ∃ W : MorphismProperty V, tensorTrivialCofibrations V ≤ W ∧ W.IsStableUnderCobaseChange ∧
    W.IsStableUnderTransfiniteComposition.{w} ∧ W.IsStableUnderRetracts ∧ W ≤ weakEquivalences V

/-- Left modules over a monoid that is cofibrant, or under the monoid axiom, carry the combinatorial
model structure right-induced along the forgetful functor. (README §4.2.1; Hovey 1998, Thm 2.1,
Cor. 2.2; Schwede–Shipley, Thm 4.1 (1).) -/
theorem exists_modelCategory_mod [IsCombinatorialModel.{w} V] [IsMonoidalModelCategory V]
    [∀ X : V, (tensorLeft X).IsLeftAdjoint] [∀ X : V, (tensorRight X).IsLeftAdjoint]
    (A : V) [MonObj A] (hA : IsCofibrant A ∨ MonoidAxiom.{w} V) :
    ∃ MA : ModelCategory (Mod V A), @IsCombinatorialModel.{w} (Mod V A) _ MA ∧
      @weakEquivalences _ _ MA.categoryWithWeakEquivalences =
        (weakEquivalences V).inverseImage (Mod.forget (D := V) A) ∧
      @fibrations _ _ MA.categoryWithFibrations =
        (fibrations V).inverseImage (Mod.forget (D := V) A) := by
  sorry

/-- For a commutative monoid `A` that is cofibrant, or under the monoid axiom with a cofibrant unit,
the right-induced model structure on `A`-modules makes them a monoidal model category for the
balanced tensor product `⊗_A` (Tau Ceti's `Mod.monoidalCategory`, symmetric by
`Mod.symmetricCategory`). (README §4.2.1; Hovey 1998, Prop. 2.8.) -/
theorem exists_isMonoidalModelCategory_mod [IsCombinatorialModel.{w} V]
    [IsMonoidalModelCategory V] [SymmetricCategory V] [∀ X : V, (tensorLeft X).IsLeftAdjoint]
    [∀ X : V, (tensorRight X).IsLeftAdjoint] (A : V) [MonObj A] [IsCommMonObj A]
    (hA : IsCofibrant A ∨ (IsCofibrant (𝟙_ V) ∧ MonoidAxiom.{w} V)) :
    ∃ MA : ModelCategory (Mod V A), @IsCombinatorialModel.{w} (Mod V A) _ MA ∧
      @weakEquivalences _ _ MA.categoryWithWeakEquivalences =
        (weakEquivalences V).inverseImage (Mod.forget (D := V) A) ∧
      @fibrations _ _ MA.categoryWithFibrations =
        (fibrations V).inverseImage (Mod.forget (D := V) A) ∧
      @IsMonoidalModelCategory (Mod V A) _ MA _ := by
  sorry

/-- When every object is cofibrant, monoids carry the combinatorial model structure right-induced
along the forgetful functor. (README §4.3.1; Higher Algebra, Prop. 4.1.8.3 (1), (2).) -/
theorem exists_modelCategory_mon_of_isCofibrant [IsCombinatorialModel.{w} V]
    [IsMonoidalModelCategory V] [∀ X : V, (tensorLeft X).IsLeftAdjoint]
    [∀ X : V, (tensorRight X).IsLeftAdjoint] [∀ X : V, IsCofibrant X] :
    ∃ MM : ModelCategory (Mon V), @IsCombinatorialModel.{w} (Mon V) _ MM ∧
      @weakEquivalences _ _ MM.categoryWithWeakEquivalences =
        (weakEquivalences V).inverseImage (Mon.forget V) ∧
      @fibrations _ _ MM.categoryWithFibrations = (fibrations V).inverseImage (Mon.forget V) := by
  sorry

/-- In a symmetric monoidal model category satisfying the monoid axiom, monoids carry the
combinatorial model structure right-induced along the forgetful functor. (README §4.3.1;
Schwede–Shipley, Thm 4.1 (3); Hovey 1998, Thm 3.1.) -/
theorem exists_modelCategory_mon_of_monoidAxiom [IsCombinatorialModel.{w} V]
    [IsMonoidalModelCategory V] [SymmetricCategory V] [MonoidalClosed V] (h : MonoidAxiom.{w} V) :
    ∃ MM : ModelCategory (Mon V), @IsCombinatorialModel.{w} (Mon V) _ MM ∧
      @weakEquivalences _ _ MM.categoryWithWeakEquivalences =
        (weakEquivalences V).inverseImage (Mon.forget V) ∧
      @fibrations _ _ MM.categoryWithFibrations = (fibrations V).inverseImage (Mon.forget V) := by
  sorry

end Algebras

/-! ## Layer 5: simplicial sets -/

/-- A model structure on simplicial sets whose cofibrations are the monomorphisms and whose
fibrations are the Kan fibrations (the maps with the right lifting property against the horn
inclusions `SSet.modelCategoryQuillen.J`), that is the Kan–Quillen structure of Part KanQuillen
§1.2.1, makes simplicial sets a monoidal model category for the product. (README §5.1.1; HTT,
Ex. A.3.1.4; Hovey, Prop. 4.2.8.) -/
theorem isMonoidalModelCategory_sSet (M : ModelCategory SSet.{u})
    (hcof : @cofibrations _ _ M.categoryWithCofibrations = MorphismProperty.monomorphisms SSet.{u})
    (hfib : @fibrations _ _ M.categoryWithFibrations = SSet.modelCategoryQuillen.J.rlp) :
    @IsMonoidalModelCategory SSet.{u} _ M _ := by
  sorry

/-- In the monoidal model category of `isMonoidalModelCategory_sSet`, every object is cofibrant, the
weak equivalences are stable under filtered colimits and the monoid axiom holds. (README §5.1.1;
HTT, Ex. A.3.1.4.) -/
theorem isCofibrant_and_monoidAxiom_sSet (M : ModelCategory SSet.{u})
    (hcof : @cofibrations _ _ M.categoryWithCofibrations = MorphismProperty.monomorphisms SSet.{u})
    (hfib : @fibrations _ _ M.categoryWithFibrations = SSet.modelCategoryQuillen.J.rlp) :
    (∀ X : SSet.{u}, @IsCofibrant SSet.{u} _ M.categoryWithCofibrations _ X) ∧
      MorphismProperty.IsStableUnderFilteredColimits.{u, u}
        (@weakEquivalences SSet.{u} _ M.categoryWithWeakEquivalences) ∧
        @MonoidAxiom.{u} SSet.{u} _ M _ := by
  sorry

end TauCetiRoadmap.ModelCategoryTheory.MonoidalModelCategories
