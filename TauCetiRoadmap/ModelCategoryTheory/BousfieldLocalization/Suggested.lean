module

public import Mathlib
public import TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence

/-!
# Left Bousfield localization and presentations: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It imports Mathlib
and Tau Ceti's weak homotopy equivalences, and restates in the same form three classes of the other
Parts, so that it imports no roadmap's module: left Quillen bifunctors `IsLeftQuillenBifunctor`
(Part ModelCategories §2.4.1), `V`-model categories `IsModelCategoryOver` (Part
MonoidalModelCategories §3.1.1) and combinatorial model categories `IsCombinatorialModel` (Part
ModelCategories §4.1.1). A simplicial model category is
a model category `A` with a left action of simplicial sets (`MonoidalLeftAction SSet A`) satisfying
`IsModelCategoryOver`, tensored and cotensored: each `− ⊙ X` and each `K ⊙ −` is a left adjoint.
The simplicial sets carry a model structure given as a term, pinned to the Kan–Quillen structure by
its cofibrations (the monomorphisms) and fibrations (`SSet.modelCategoryQuillen.J.rlp`), as in
Part MonoidalModelCategories.

It defines the mapping spaces `mapSpace X`, the right adjoint of `− ⊙ X`, and `mapSpaceMap i`, the
map `Map(Y, −) ⟶ Map(X, −)` conjugate to `− ⊙ i`; the fibrant local objects `IsFibrantLocal`; left
properness of a model structure given as a term, `IsLeftProperModel`; Quillen equivalences
`IsQuillenEquivalence` (Part ModelCategories §2.1.1, §2.2.1, in the form "for cofibrant `X` and
fibrant `Y`, a map `F X ⟶ Y` is a weak equivalence exactly when its adjunct is"); and, on
simplicial presheaves, `projectiveCofibrations` and `levelwiseWeakEquivalences` (README §3.2.1).

It states, each admitted with `sorry`:
* README §2.1.1, `exists_leftBousfieldLocalization`, for a small set `T` of cofibrations between
  cofibrant objects (no loss of generality by README §1.1.1). The model structure is determined by
  its cofibrations and fibrant objects (Part ModelCategories §2.3.2); its weak equivalences are
  stated between cofibrant objects, where the derived mapping spaces are the mapping spaces;
* README §2.1.2, `exists_localizedModelCategory`, for simplicial sets, with the internal hom, the
  fibrant local objects `IsFibrantLocalObject` and the local equivalences `localEquivalences`;
* Dugger's theorem, README §3.3.3, `exists_isQuillenEquivalence_localization`: every combinatorial
  model category is Quillen equivalent to a combinatorial localization of the projective model
  structure on simplicial presheaves on a small category. A combinatorial localization of a left
  proper combinatorial simplicial model category is `T⁻¹A` for a small set `T` (README §2.2.2), so
  this is the form `T⁻¹(U C)` of the README;
* README §3.3.4: `exists_isQuillenEquivalence_simplicial`, every combinatorial model category is
  Quillen equivalent to a left proper combinatorial simplicial model category; and
  `exists_isQuillenEquivalence_leftLinear`, for a simplicial combinatorial model category the left
  adjoint may be taken left linear for the actions of simplicial sets (Mathlib's
  `Functor.LeftLinear`), which for an adjunction between tensored and cotensored categories makes
  it simplicial (EnrichedCategories §4.2.2).

Weak homotopy equivalences are Tau Ceti's `SSet.IsWeakHomotopyEquivalence` (file
`TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean`).

Every headline theorem of the README is stated.
-/

public section

namespace TauCetiRoadmap.ModelCategoryTheory.BousfieldLocalization

open CategoryTheory Limits MonoidalCategory HomotopicalAlgebra

universe u u'

/-! ## Layers 1 and 2: local objects and the localized model structure, for simplicial sets -/

/-- A simplicial set Z is a fibrant S-local object when it is a Kan complex and restriction along
each member `i : A ⟶ B` of S induces a weak homotopy equivalence `Map(B, Z) → Map(A, Z)`. These are
the fibrant objects among the S-local objects of README §1.1.1. (README §1.1.1, §2.1.2; HTT, §A.3.7,
the definitions before Lemma A.3.7.1, for simplicial sets.) -/
def IsFibrantLocalObject (S : MorphismProperty SSet.{u}) (Z : SSet.{u}) : Prop :=
  SSet.KanComplex Z ∧ ∀ ⦃A B : SSet.{u}⦄ (i : A ⟶ B), S i →
    SSet.IsWeakHomotopyEquivalence ((MonoidalClosed.pre i).app Z)

/-- The S-equivalences: maps `f` such that `Map(f, Z)` is a weak homotopy equivalence for every
fibrant S-local Z. Testing against fibrant local objects suffices, local objects being closed under
weak equivalence. (README §1.1.1, §2.1.2; HTT, §A.3.7, for simplicial sets.) -/
def localEquivalences (S : MorphismProperty SSet.{u}) : MorphismProperty SSet.{u} :=
  fun _ _ f ↦ ∀ Z, IsFibrantLocalObject S Z →
    SSet.IsWeakHomotopyEquivalence ((MonoidalClosed.pre f).app Z)

/-- Left Bousfield localization of simplicial sets at a small set S of monomorphisms: there is a
model structure whose cofibrations are the monomorphisms, whose weak equivalences are the
S-equivalences and whose fibrant objects are the S-local Kan complexes; it is left proper (a pushout
of an S-equivalence along a monomorphism is an S-equivalence), simplicial (the pushout-product of
two monomorphisms is an S-equivalence when the first is a weak homotopy equivalence or the second
an S-equivalence) and combinatorial (its trivial cofibrations are generated by a small set; the
monomorphisms are generated by the boundary inclusions and simplicial sets are locally presentable
independently of S). (README §2.1.2; HTT, Prop. A.3.7.3, for simplicial sets.) -/
theorem exists_localizedModelCategory (S : MorphismProperty SSet.{u}) [S.IsSmall.{u}]
    (hS : S ≤ MorphismProperty.monomorphisms _) :
    ∃ M : ModelCategory SSet.{u},
      @weakEquivalences _ _ M.categoryWithWeakEquivalences = localEquivalences S ∧
        @cofibrations _ _ M.categoryWithCofibrations = MorphismProperty.monomorphisms _ ∧
        (∀ Z : SSet.{u}, @IsFibrant _ _ M.categoryWithFibrations _ Z ↔ IsFibrantLocalObject S Z) ∧
        (∀ ⦃A B X P : SSet.{u}⦄ (f : A ⟶ X) (i : A ⟶ B) (j : X ⟶ P) (g : B ⟶ P),
          IsPushout f i j g → Mono i → localEquivalences S f → localEquivalences S g) ∧
        (∀ ⦃K L X Y : SSet.{u}⦄ (i : K ⟶ L) (j : X ⟶ Y), Mono i → Mono j →
          (SSet.IsWeakHomotopyEquivalence i ∨ localEquivalences S j) →
            localEquivalences S
              ((MonoidalCategory.Arrow.pushoutProduct.obj (Arrow.mk i)).obj (Arrow.mk j)).hom) ∧
        ∃ J : MorphismProperty SSet.{u}, J.IsSmall.{u} ∧
          J.rlp.llp = MorphismProperty.monomorphisms _ ⊓ localEquivalences S := by
  sorry

/-! ## Layers 1 and 2: local objects and the localized model structure, in general -/

/-- Left properness of a model structure `N` given as a term: the pushout of a weak equivalence
along a cofibration is a weak equivalence. (Part ModelCategories §3.3.1.) -/
def IsLeftProperModel {B : Type*} [Category B] (N : ModelCategory B) : Prop :=
  ∀ ⦃W X Y Z : B⦄ (f : W ⟶ Y) (i : W ⟶ X) (j : Y ⟶ Z) (g : X ⟶ Z), IsPushout f i j g →
    (@cofibrations B _ N.categoryWithCofibrations) i →
      (@weakEquivalences B _ N.categoryWithWeakEquivalences) f →
        (@weakEquivalences B _ N.categoryWithWeakEquivalences) g

/-- A bifunctor between model categories is a left Quillen bifunctor when it preserves initial
objects in each variable and the pushout-product of two cofibrations is a cofibration, and a weak
equivalence as soon as one of the two is. (Part ModelCategories §2.4.1, in the form of Part
MonoidalModelCategories; Hovey, Def. 4.2.1.) -/
structure IsLeftQuillenBifunctor {C₁ : Type*} [Category C₁] [ModelCategory C₁] {C₂ : Type*}
    [Category C₂] [ModelCategory C₂] {C₃ : Type*} [Category C₃] [ModelCategory C₃]
    (F : C₁ ⥤ C₂ ⥤ C₃) : Prop where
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

/-- Hovey's `V`-model category, for a left action of `V` on `M`: the action is a left Quillen
bifunctor and `Q ⊙ X ⟶ 𝟙_ V ⊙ X` is a weak equivalence for every weak equivalence `Q ⟶ 𝟙_ V` out of
a cofibrant object and every cofibrant `X`; closedness is carried separately. (Part
MonoidalModelCategories §3.1.1; Hovey, Def. 4.2.18.) -/
class IsModelCategoryOver (V : Type*) [Category V] [ModelCategory V] [MonoidalCategory V]
    (M : Type*) [Category M] [ModelCategory M] [MonoidalLeftAction V M] : Prop where
  isLeftQuillenBifunctor : IsLeftQuillenBifunctor (MonoidalLeftAction.curriedAction V M)
  weakEquivalence_actionHomLeft ⦃Q : V⦄ (q : Q ⟶ 𝟙_ V) [IsCofibrant Q] [WeakEquivalence q] (X : M)
    [IsCofibrant X] : WeakEquivalence (((MonoidalLeftAction.curriedAction V M).map q).app X)

/-- A model category is combinatorial when it is locally presentable and its cofibrations and
trivial cofibrations are `I.rlp.llp` and `J.rlp.llp` for small sets of maps `I`, `J`. (Part
ModelCategories §4.1.1, in the form of Part MonoidalModelCategories; HTT, Def. A.2.6.1.) -/
class IsCombinatorialModel.{w, v₀, u₀} (C : Type u₀) [Category.{v₀} C] [ModelCategory C] :
    Prop where
  isLocallyPresentable : IsLocallyPresentable.{w} C
  exists_generators : ∃ I J : MorphismProperty C, I.IsSmall.{w} ∧ J.IsSmall.{w} ∧
    cofibrations C = I.rlp.llp ∧ trivialCofibrations C = J.rlp.llp

section General

variable {A : Type u'} [Category.{u} A] [MonoidalLeftAction SSet.{u} A]
  [∀ X : A, (MonoidalLeftAction.actionRight SSet.{u} X).IsLeftAdjoint]

/-- The mapping space functor `Map(X, −)`, right adjoint to `K ↦ K ⊙ X`. (README Conventions;
Part MonoidalModelCategories §3.1.1.) -/
noncomputable def mapSpace (X : A) : A ⥤ SSet.{u} :=
  (MonoidalLeftAction.actionRight SSet.{u} X).rightAdjoint

/-- For `i : X ⟶ Y`, the restriction `Map(Y, −) ⟶ Map(X, −)`, conjugate to `− ⊙ i`. (README
Conventions.) -/
noncomputable def mapSpaceMap {X Y : A} (i : X ⟶ Y) : mapSpace Y ⟶ mapSpace X :=
  conjugateEquiv (Adjunction.ofIsLeftAdjoint (MonoidalLeftAction.actionRight SSet.{u} Y))
    (Adjunction.ofIsLeftAdjoint (MonoidalLeftAction.actionRight SSet.{u} X))
    ((MonoidalLeftAction.curriedAction SSet.{u} A).flip.map i)

/-- For a model structure `MA` on `A` and a set `T` of maps between cofibrant objects, `Z` is a
fibrant `T`-local object when it is fibrant and `Map(t, Z)` is a weak homotopy equivalence for every
`t` in `T`; for cofibrant sources and targets and fibrant `Z` the mapping spaces are the derived
mapping spaces of README §1.1.1. (README §1.1.1; HTT, §A.3.7, the definitions before
Lemma A.3.7.1.) -/
def IsFibrantLocal (MA : ModelCategory A) (T : MorphismProperty A) (Z : A) : Prop :=
  @IsFibrant A _ MA.categoryWithFibrations _ Z ∧
    ∀ ⦃X Y : A⦄ (t : X ⟶ Y), T t →
      SSet.IsWeakHomotopyEquivalence ((mapSpaceMap t).app Z)

/-- Left Bousfield localization of a left proper combinatorial simplicial model category `A` at a
small set `T` of cofibrations between cofibrant objects: there is a model structure on `A` with the
same cofibrations whose fibrant objects are the fibrant `T`-local objects, in which a map between
cofibrant objects is a weak equivalence exactly when it is a `T`-local equivalence; it is
combinatorial, simplicial and left proper. (README §2.1.1; HTT, Prop. A.3.7.3.) -/
theorem exists_leftBousfieldLocalization (MS : ModelCategory SSet.{u})
    (hcof : @cofibrations _ _ MS.categoryWithCofibrations = MorphismProperty.monomorphisms SSet.{u})
    (hfib : @fibrations _ _ MS.categoryWithFibrations = SSet.modelCategoryQuillen.J.rlp)
    [MA : ModelCategory A]
    (hsimp : @IsModelCategoryOver SSet.{u} _ MS _ A _ MA _)
    (hcot : ∀ K : SSet.{u}, (MonoidalLeftAction.actionLeft A K).IsLeftAdjoint)
    (hcomb : @IsCombinatorialModel.{u} A _ MA)
    (hlp : IsLeftProperModel MA)
    (T : MorphismProperty A) [T.IsSmall.{u}]
    (hT : ∀ ⦃X Y : A⦄ (t : X ⟶ Y), T t →
      (@cofibrations A _ MA.categoryWithCofibrations) t ∧
        @IsCofibrant A _ MA.categoryWithCofibrations _ X) :
    ∃ N : ModelCategory A,
      @cofibrations A _ N.categoryWithCofibrations = @cofibrations A _ MA.categoryWithCofibrations ∧
        (∀ Z : A, @IsFibrant A _ N.categoryWithFibrations _ Z ↔ IsFibrantLocal MA T Z) ∧
        (∀ ⦃X Y : A⦄ (f : X ⟶ Y), @IsCofibrant A _ MA.categoryWithCofibrations _ X →
          @IsCofibrant A _ MA.categoryWithCofibrations _ Y →
            ((@weakEquivalences A _ N.categoryWithWeakEquivalences) f ↔
              ∀ Z : A, IsFibrantLocal MA T Z →
                SSet.IsWeakHomotopyEquivalence ((mapSpaceMap f).app Z))) ∧
        @IsCombinatorialModel.{u} A _ N ∧
        @IsModelCategoryOver SSet.{u} _ MS _ A _ N _ ∧
        IsLeftProperModel N := by
  sorry

end General

/-! ## Layer 3: Dugger's theorem -/

/-- An adjunction `F ⊣ G` from a category with a model structure `N`, given as a term, to a model
category `B` is a Quillen equivalence: `F` preserves cofibrations and trivial cofibrations, and for
cofibrant `X` and fibrant `Y` a map `F X ⟶ Y` is a weak equivalence exactly when its adjunct
`X ⟶ G Y` is. (Part ModelCategories §2.1.1, §2.2.1.) -/
structure IsQuillenEquivalence {A : Type*} [Category A] [HasInitial A] {B : Type*} [Category B]
    [ModelCategory B] (N : ModelCategory A) {F : A ⥤ B} {G : B ⥤ A} (adj : F ⊣ G) : Prop where
  cofibrations_le :
    @cofibrations A _ N.categoryWithCofibrations ≤ (cofibrations B).inverseImage F
  trivialCofibrations_le :
    @cofibrations A _ N.categoryWithCofibrations ⊓
        @weakEquivalences A _ N.categoryWithWeakEquivalences ≤
      (trivialCofibrations B).inverseImage F
  weakEquivalence_iff (X : A) (Y : B) (hX : @IsCofibrant A _ N.categoryWithCofibrations _ X)
      (hY : IsFibrant Y) (f : F.obj X ⟶ Y) :
    weakEquivalences B f ↔
      (@weakEquivalences A _ N.categoryWithWeakEquivalences) (adj.homEquiv X Y f)

/-- The projective cofibrations of simplicial presheaves on `C`: the maps with the left lifting
property against the levelwise trivial Kan fibrations, which are the levelwise maps with the right
lifting property against all monomorphisms. (README §3.2.1; Part ModelCategories §6.1.2.) -/
def projectiveCofibrations (C : Type u) [SmallCategory C] : MorphismProperty (Cᵒᵖ ⥤ SSet.{u}) :=
  ((MorphismProperty.monomorphisms SSet.{u}).rlp.functorCategory Cᵒᵖ).llp

/-- The levelwise weak homotopy equivalences of simplicial presheaves on `C`, the weak equivalences
of the projective model structure. (README §3.2.1.) -/
def levelwiseWeakEquivalences (C : Type u) [SmallCategory C] : MorphismProperty (Cᵒᵖ ⥤ SSet.{u}) :=
  MorphismProperty.functorCategory (fun _ _ f ↦ SSet.IsWeakHomotopyEquivalence f) Cᵒᵖ

/-- Dugger's theorem: every combinatorial model category `M` is Quillen equivalent to a
combinatorial localization of the projective model structure on simplicial presheaves on a small
category `C`, that is, a combinatorial model structure with the projective cofibrations whose weak
equivalences contain the levelwise weak homotopy equivalences. (README §3.3.3; Dugger,
*Combinatorial model categories have presentations*, Thm 1.1.) -/
theorem exists_isQuillenEquivalence_localization (M : Type u') [Category.{u} M] [ModelCategory M]
    [IsCombinatorialModel.{u} M] :
    ∃ (C : Type u) (_ : SmallCategory C) (N : ModelCategory (Cᵒᵖ ⥤ SSet.{u}))
      (L : (Cᵒᵖ ⥤ SSet.{u}) ⥤ M) (R : M ⥤ (Cᵒᵖ ⥤ SSet.{u})) (adj : L ⊣ R),
      @IsCombinatorialModel.{u} _ _ N ∧
        @cofibrations _ _ N.categoryWithCofibrations = projectiveCofibrations C ∧
        levelwiseWeakEquivalences C ≤ @weakEquivalences _ _ N.categoryWithWeakEquivalences ∧
        IsQuillenEquivalence N adj := by
  sorry

/-- Every combinatorial model category `M` is Quillen equivalent to a left proper combinatorial
simplicial model category. (README §3.3.4, first clause; Dugger, *Combinatorial model categories
have presentations*, Cor. 1.2.) -/
theorem exists_isQuillenEquivalence_simplicial (MS : ModelCategory SSet.{u})
    (hcof : @cofibrations _ _ MS.categoryWithCofibrations = MorphismProperty.monomorphisms SSet.{u})
    (hfib : @fibrations _ _ MS.categoryWithFibrations = SSet.modelCategoryQuillen.J.rlp)
    (M : Type u') [Category.{u} M] [ModelCategory M]
    [IsCombinatorialModel.{u} M] :
    ∃ (B : Type (u + 1)) (_ : Category.{u} B) (_ : MonoidalLeftAction SSet.{u} B)
      (N : ModelCategory B) (L : B ⥤ M) (R : M ⥤ B) (adj : L ⊣ R),
      @IsModelCategoryOver SSet.{u} _ MS _ B _ N _ ∧
        (∀ X : B, (MonoidalLeftAction.actionRight SSet.{u} X).IsLeftAdjoint) ∧
        (∀ K : SSet.{u}, (MonoidalLeftAction.actionLeft B K).IsLeftAdjoint) ∧
        @IsCombinatorialModel.{u} B _ N ∧ IsLeftProperModel N ∧
        IsQuillenEquivalence N adj := by
  sorry

/-- For a simplicial combinatorial model category `M`, the Quillen equivalence of
`exists_isQuillenEquivalence_simplicial` may be taken with a left adjoint that is left linear for
the actions of simplicial sets, that is, simplicial. (README §3.3.4, second clause; Dugger,
*Combinatorial model categories have presentations*, §5; HTT, proof of Prop. A.3.7.6.) -/
theorem exists_isQuillenEquivalence_leftLinear (MS : ModelCategory SSet.{u})
    (hcof : @cofibrations _ _ MS.categoryWithCofibrations = MorphismProperty.monomorphisms SSet.{u})
    (hfib : @fibrations _ _ MS.categoryWithFibrations = SSet.modelCategoryQuillen.J.rlp)
    (M : Type u') [Category.{u} M] [MM : ModelCategory M]
    [IsCombinatorialModel.{u} M] [MonoidalLeftAction SSet.{u} M]
    (hM : @IsModelCategoryOver SSet.{u} _ MS _ M _ MM _)
    (htens : ∀ X : M, (MonoidalLeftAction.actionRight SSet.{u} X).IsLeftAdjoint)
    (hcot : ∀ K : SSet.{u}, (MonoidalLeftAction.actionLeft M K).IsLeftAdjoint) :
    ∃ (B : Type (u + 1)) (_ : Category.{u} B) (_ : MonoidalLeftAction SSet.{u} B)
      (N : ModelCategory B) (L : B ⥤ M) (R : M ⥤ B) (adj : L ⊣ R) (_ : L.LeftLinear SSet.{u}),
      @IsModelCategoryOver SSet.{u} _ MS _ B _ N _ ∧
        (∀ X : B, (MonoidalLeftAction.actionRight SSet.{u} X).IsLeftAdjoint) ∧
        (∀ K : SSet.{u}, (MonoidalLeftAction.actionLeft B K).IsLeftAdjoint) ∧
        @IsCombinatorialModel.{u} B _ N ∧ IsLeftProperModel N ∧
        IsQuillenEquivalence N adj := by
  sorry

end TauCetiRoadmap.ModelCategoryTheory.BousfieldLocalization
