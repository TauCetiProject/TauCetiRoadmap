/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.AlgebraicTopology.ModelCategory.Basic
public import Mathlib.AlgebraicTopology.ModelCategory.IsCofibrant
public import Mathlib.AlgebraicTopology.Quasicategory.InnerFibration
public import Mathlib.AlgebraicTopology.Quasicategory.StrictBicategory
public import Mathlib.AlgebraicTopology.SimplicialSet.AnodyneExtensions.Basic
public import Mathlib.AlgebraicTopology.SimplicialSet.AnodyneExtensions.Inner.PushoutProduct
public import Mathlib.AlgebraicTopology.SimplicialSet.CoherentIso
public import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplices
public import Mathlib.CategoryTheory.Limits.Comma
public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.Defs
public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.PullbackObjObj
public import Mathlib.SetTheory.Cardinal.HasCardinalLT
public import Mathlib.SetTheory.Cardinal.Regular
public import TauCeti.AlgebraicTopology.Quasicategory.CategoricalEquivalence
public import TauCeti.AlgebraicTopology.Quasicategory.CategoricalFibration
public import TauCeti.AlgebraicTopology.Quasicategory.Core
public import TauCeti.AlgebraicTopology.Quasicategory.FullyFaithful
public import TauCeti.AlgebraicTopology.Quasicategory.MappingSpace.Basic
public import TauCeti.AlgebraicTopology.Quasicategory.TerminalVertex
public import TauCeti.AlgebraicTopology.SimplicialSet.AnodyneExtensions.LeftRight.Basic
public import TauCeti.AlgebraicTopology.SimplicialSet.Fiber
public import TauCeti.AlgebraicTopology.SimplicialSet.InternalHom.Basic
public import TauCeti.AlgebraicTopology.SimplicialSet.KanComplex.HomotopyGroup
public import TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence
public import TauCeti.AlgebraicTopology.SimplicialSet.WeaklyContractible

/-!
# InfinityCategoryFoundations: suggested forms

The roadmap is `README.md`; it is definitive. This file gives suggested Lean forms for some of its main
definitions and headline theorems, with `sorry` bodies and proofs. It is not an exhaustive checklist, and
the names and signatures are suggestions.

Conventions of the file: a trivial Kan fibration is a map in `(MorphismProperty.monomorphisms SSet).rlp`;
`Fun(K, C)` is `(ihom K).obj C`; an isomorphism of an ∞-category is an edge with
`SSet.Edge.IsEquivalence`; model structures are terms of `HomotopicalAlgebra.ModelCategory`, never
instances, and their classes are read off with explicit instance arguments. The README's code names
`SSet.categoricalEquivalences`, `SSet.isofibrations`, `SSet.joyalModelCategory`,
`SSet.contravariantModelCategory`, `SSet.covariantModelCategory` and `SSet.IsConservative` are the
declarations of the same short name in the namespace of this file.

Left properness of the Joyal structure is stated in elementary form
(`categoricalEquivalences_of_isPushout`), and the pushout-product property in the form of
`Functor.PushoutObjObj`. Joyal's theorem (README §9.3.1) is stated against the explicit generating set
`categoricalAnodyneGenerators` of README §9.2.4, whose right lifting class is that of its saturation.
Exponentiation for isofibrations (README §8.5.3) is stated in the form of `Functor.PullbackObjObj`, as
Mathlib's `SSet.innerFibration_pullbackObjObjπ`. For the canonical factorization (README §14.7.2) the
file prototypes `n`-full functors (`IsNFull`, README §14.2.2), `n`-faithful functors (`IsNFaithful`,
README §14.3.6, through the characterization of its first API clause) and categorically `n`-connective
functors (`IsCategoricallyConnective`, README §14.5.1). The implication (1) ⇒ (2) of README §14.4.2 is
Tau Ceti's `SSet.QCat.IsCategoricalEquivalence.isFullyFaithful` and
`SSet.QCat.IsCategoricalEquivalence.exists_isEquivalence`, and is not restated. Not stated here, because
the objects they mention are themselves targets of the roadmap or of the ModelCategoryTheory family and
have no declaration in the libraries: `Path[S]` and the homotopy coherent nerve in Kerodon's orientation
with the adjunction `Path ⊣ N^hc` (README §1.0), `hKan` with its cartesian monoidal structure (§1.1.11),
homotopy pullback and pushout squares (Layer 2), connective morphisms and Postnikov towers (Layer 3), the
simplicial category of topological spaces (Layer 4), the Duskin nerve (§8.0), the statements
"combinatorial", "Quillen adjunction", "Quillen equivalence" and "monoidal model category"
(MonoidalModelCategories) for the Joyal, covariant and contravariant structures (Layers 9, 11, 14),
categorical pullback and pushout squares (Layer 10), blunt joins, oriented fiber products and the
`hKan`-enriched homotopy category (Layer 12), `n`-categories and homotopy `n`-categories (Layer 13), the
classes of contravariant equivalences and of final maps (Layer 11, whose definitions go through the
cylinder calculus of ModelCategoryTheory), and with them the weak equivalences, left properness and
uniqueness clauses of §11.1.4 and §11.1.5.
-/

@[expose] public section

universe w v u

open CategoryTheory MonoidalCategory MonoidalClosed HomotopicalAlgebra Simplicial Opposite

namespace TauCetiRoadmap.InfinityCategoryTheory.InfinityCategoryFoundations

/-! ## Layer 1 -/

/-- README §1.1.6 (Kerodon, Def. 3.1.4.1, tag 021A): covering maps of simplicial sets, unique lifting
against all horn inclusions `Λ[n, i] ⊆ Δ[n]`, `n > 0`. -/
def coveringMaps : MorphismProperty SSet.{u} := fun _ _ f ↦
  ∀ ⦃A B : SSet.{u}⦄ (i : A ⟶ B), SSet.modelCategoryQuillen.J i →
    ∀ ⦃t : A ⟶ _⦄ ⦃b : B ⟶ _⦄ (sq : CommSq t i f b), Nonempty (Unique sq.LiftStruct)

/-- README §1.1.20 (Kerodon, Def. 3.1.7.1, tag 00U2), in the form valid for Kan complexes. -/
def IsHomotopyEquivalence {X Y : SSet.{u}} (f : X ⟶ Y) : Prop :=
  ∃ g : Y ⟶ X, Nonempty (SSet.Homotopy (f ≫ g) (𝟙 X)) ∧ Nonempty (SSet.Homotopy (g ≫ f) (𝟙 Y))

/-- README §1.3.15, (3) ⇒ (1) (Kerodon, Prop. 3.3.7.6, tag 00ZP). -/
theorem rlp_monomorphisms_of_fibration_of_isWeakHomotopyEquivalence {X S : SSet.{u}} (f : X ⟶ S)
    (hf : SSet.modelCategoryQuillen.J.rlp f) [SSet.IsWeakHomotopyEquivalence f] :
    (MorphismProperty.monomorphisms SSet.{u}).rlp f := by
  sorry

/-- README §1.3.13 (Kerodon, Prop. 3.3.7.1, tag 00ZN; Cor. 3.3.7.5, tag 0105): for a square of Kan
fibrations whose base map `v` is a weak homotopy equivalence, `u` is a weak homotopy equivalence if and
only if every map of fibers is one. The map of fibers `g` is the unique map with `g ≫ ι = ι ≫ u`; fibers
of Kan fibrations are Kan complexes, so a weak homotopy equivalence between them is a homotopy
equivalence. -/
theorem isWeakHomotopyEquivalence_iff_fiber {X X' S S' : SSet.{u}} {u : X ⟶ X'} {v : S ⟶ S'}
    {f : X ⟶ S} {f' : X' ⟶ S'} (hf : SSet.modelCategoryQuillen.J.rlp f)
    (hf' : SSet.modelCategoryQuillen.J.rlp f') (w : u ≫ f' = f ≫ v) [SSet.IsWeakHomotopyEquivalence v] :
    SSet.IsWeakHomotopyEquivalence u ↔
      ∀ (s : S _⦋0⦌) (g : (SSet.fiber f s : SSet.{u}) ⟶ (SSet.fiber f' (v.app _ s) : SSet.{u})),
        g ≫ (SSet.fiber f' (v.app _ s)).ι = (SSet.fiber f s).ι ≫ u →
          SSet.IsWeakHomotopyEquivalence g := by
  sorry

/-- README §1.3.16 (Kerodon, Thm 3.3.8.1, tag 00ZS): a Kan fibration over `S` is the base change of a Kan
fibration over `S'` along an anodyne morphism `g : S ⟶ S'`. -/
theorem exists_isPullback_of_anodyneExtensions {X S S' : SSet.{u}} (f : X ⟶ S) (g : S ⟶ S')
    (hf : SSet.modelCategoryQuillen.J.rlp f) (hg : SSet.anodyneExtensions g) :
    ∃ (X' : SSet.{u}) (f' : X' ⟶ S') (g' : X ⟶ X'),
      SSet.modelCategoryQuillen.J.rlp f' ∧ IsPullback g' f f' g := by
  sorry

/-! ## Layers 8–9 -/

/-- README §8.5.3 (Kerodon, Prop. 4.4.5.1, tag 01F1): for an isofibration `p` of ∞-categories and a
monomorphism `i : A ⟶ B`, the map `Fun(B, C) ⟶ Fun(A, C) ×_{Fun(A, D)} Fun(B, D)` is an isofibration. -/
theorem categoricalFibration_pullbackObjObjπ {A B C D : SSet.{u}} {i : A ⟶ B} {p : C ⟶ D} [Mono i]
    [SSet.Quasicategory D] [SSet.CategoricalFibration p]
    (sq : MonoidalClosed.internalHom.PullbackObjObj i p) : SSet.CategoricalFibration sq.π := by
  sorry

/-- README §8.2.4 (Kerodon, Def. 4.4.2.7, tag 019G): conservative maps. -/
def IsConservative {X Y : SSet.{u}} (F : X ⟶ Y) : Prop :=
  ∀ ⦃x₀ x₁ : X _⦋0⦌⦄ (e : SSet.Edge x₀ x₁), (e.map F).IsEquivalence → e.IsEquivalence

/-- README §9.1.3 (Kerodon, Def. 4.5.4.1, tag 01E8): categorical equivalences of simplicial sets. -/
def categoricalEquivalences : MorphismProperty SSet.{u} := fun _ _ f ↦
  ∀ (C : SSet.{u}) [SSet.Quasicategory C],
    Function.Bijective (SSet.mapπ₀ (SSet.core.map ((pre f).app C)))

/-- README §9.1.5 (Kerodon, Def. 4.5.6.5, tag 01FV): isofibrations of simplicial sets. -/
def isofibrations : MorphismProperty SSet.{u} :=
  (MorphismProperty.monomorphisms SSet.{u} ⊓ categoricalEquivalences.{u}).rlp

/-- README §9.4.1: the Joyal model structure, a term. -/
@[instance_reducible] noncomputable def joyalModelCategory : ModelCategory SSet.{u} := sorry

/-- README §9.4.1 (C). -/
theorem joyalModelCategory_cofibrations :
    @cofibrations SSet.{u} _ joyalModelCategory.categoryWithCofibrations =
      MorphismProperty.monomorphisms SSet.{u} := by
  sorry

/-- README §9.4.1 (W). -/
theorem joyalModelCategory_weakEquivalences :
    @weakEquivalences SSet.{u} _ joyalModelCategory.categoryWithWeakEquivalences =
      categoricalEquivalences := by
  sorry

/-- README §9.4.3 (a). -/
theorem joyalModelCategory_fibrations :
    @fibrations SSet.{u} _ joyalModelCategory.categoryWithFibrations = isofibrations := by
  sorry

/-- README §9.2.4 (Cisinski, Rem. 3.3.4): the generating set of the categorical anodyne extensions, the
inner horn inclusions together with the maps `({ε} → J) □ (∂Δ[n] → Δ[n])`, `J = SSet.coherentIso`,
`ε = 0, 1`. -/
def categoricalAnodyneGenerators : MorphismProperty SSet.{u} :=
  SSet.innerHornInclusions ⊔ fun _ _ f ↦
    ∃ (n : ℕ) (ε : SSet.coherentIso.{u} _⦋0⦌) (_ : ε = SSet.coherentIso.x₀ ∨ ε = SSet.coherentIso.x₁)
      (sq : (curriedTensor SSet.{u}).PushoutObjObj (SSet.yonedaEquiv.symm ε) ∂Δ[n].ι),
      Nonempty (Arrow.mk f ≅ Arrow.mk sq.ι)

/-- README §9.3.1, (a) ⇔ (c), Joyal's theorem (Cisinski, Thm 3.5.11): a map to an ∞-category has the
right lifting property against the categorical anodyne extensions if and only if it is an isofibration.
The right lifting class of `categoricalAnodyneGenerators` is that of its saturation (README §9.2.4). -/
theorem rlp_categoricalAnodyneGenerators_iff {X Y : SSet.{u}} [SSet.Quasicategory Y] (p : X ⟶ Y) :
    categoricalAnodyneGenerators.rlp p ↔ SSet.CategoricalFibration p := by
  sorry

/-- README §9.4.4 (b) (Kerodon, Prop. 4.5.6.1, tag 01FR; HTT, Cor. 2.4.6.5). -/
theorem isofibrations_iff_categoricalFibration {X Y : SSet.{u}} [SSet.Quasicategory Y] (p : X ⟶ Y) :
    isofibrations p ↔ SSet.CategoricalFibration p := by
  sorry

/-- README §9.5.2 (Cisinski, Cor. 3.6.4; Kerodon, Cor. 4.5.5.15, tag 01FL): the pushout-product of two
monomorphisms, one of which is a categorical equivalence, is a categorical equivalence. -/
theorem categoricalEquivalences_pushoutObjObjι {X₁ X₂ Y₁ Y₂ : SSet.{u}} {i : X₁ ⟶ Y₁} {j : X₂ ⟶ Y₂}
    (sq₁₂ : (curriedTensor SSet.{u}).PushoutObjObj i j) [Mono i] [Mono j]
    (h : categoricalEquivalences i ∨ categoricalEquivalences j) :
    categoricalEquivalences sq₁₂.ι := by
  sorry

/-- README §9.1.4 (Kerodon, Ex. 4.5.4.3, tag 01EA). -/
theorem categoricalEquivalences_iff_of_quasicategory {X Y : SSet.QCat.{u}} (f : X ⟶ Y) :
    categoricalEquivalences f.hom ↔ SSet.QCat.IsCategoricalEquivalence f := by
  sorry

/-- README §9.4.1, left properness, stated without the notion of a left proper model category. -/
theorem categoricalEquivalences_of_isPushout {A B A' B' : SSet.{u}} {i : A ⟶ B} {f : A ⟶ A'}
    {g : B ⟶ B'} {i' : A' ⟶ B'} (sq : IsPushout i f g i') [Mono i]
    (hf : categoricalEquivalences f) : categoricalEquivalences g := by
  sorry

/-! ## Layer 10 -/

/-- README §10.2.1 (Kerodon, Def. 4.5.2.1, tag 0575): `f₀` and `f₁` are isomorphic relative to `A`,
that is there is an isomorphism `f₀ ⟶ f₁` of `Fun(B, C)` whose image in `Fun(A, C)` is a degenerate
edge. -/
def IsIsoRel {B C : SSet.{u}} (A : B.Subcomplex) (f₀ f₁ : B ⟶ C) : Prop :=
  ∃ e : SSet.Edge ((SSet.ihomObj₀Equiv B C).symm f₀) ((SSet.ihomObj₀Equiv B C).symm f₁),
    e.IsEquivalence ∧
      (e.map ((pre A.ι).app C)).edge ∈ Set.range (((ihom (A : SSet.{u})).obj C).σ 0)

/-- README §10.2.2 (Kerodon, Def. 4.5.2.4, tag 03T2): minimal ∞-categories. -/
def IsMinimal (C : SSet.{u}) : Prop :=
  ∀ (n : ℕ) (σ₀ σ₁ : Δ[n] ⟶ C), IsIsoRel ∂Δ[n] σ₀ σ₁ → σ₀ = σ₁

/-- README §10.2.4 (Kerodon, Prop. 4.5.2.13, tag 03TC): an equivalence of ∞-categories between minimal
∞-categories is an isomorphism. -/
theorem isIso_of_isMinimal {X Y : SSet.QCat.{u}} (f : X ⟶ Y) (hX : IsMinimal X.obj)
    (hY : IsMinimal Y.obj) (hf : SSet.QCat.IsCategoricalEquivalence f) : IsIso f.hom := by
  sorry

/-- README §10.2.5 (Kerodon, Prop. 4.5.2.15, tag 03TF): every ∞-category has a minimal model. -/
theorem exists_isMinimal (X : SSet.QCat.{u}) :
    ∃ (M : SSet.QCat.{u}) (f : M ⟶ X), IsMinimal M.obj ∧ SSet.QCat.IsCategoricalEquivalence f := by
  sorry

/-! ## Layer 11 -/

/-- README §11.1.4: the contravariant model structure over `A`, a term. -/
@[instance_reducible]
noncomputable def contravariantModelCategory (A : SSet.{u}) : ModelCategory (Over A) := sorry

/-- README §11.1.4: the cofibrations of the contravariant model structure are the maps whose underlying
map is a monomorphism. -/
theorem contravariantModelCategory_cofibrations (A : SSet.{u}) :
    @cofibrations (Over A) _ (contravariantModelCategory A).categoryWithCofibrations =
      fun _ _ f ↦ Mono f.left := by
  sorry

/-- README §11.1.4: the fibrant objects of the contravariant model structure are the right fibrations. -/
theorem contravariantModelCategory_isFibrant_iff {A : SSet.{u}} (X : Over A) :
    @IsFibrant (Over A) _ (contravariantModelCategory A).categoryWithFibrations _ X ↔
      SSet.RightFibration X.hom := by
  sorry

/-- README §11.1.5: the covariant model structure over `A`, a term. -/
@[instance_reducible]
noncomputable def covariantModelCategory (A : SSet.{u}) : ModelCategory (Over A) := sorry

/-- README §11.1.5: the cofibrations of the covariant model structure are the maps whose underlying map
is a monomorphism. -/
theorem covariantModelCategory_cofibrations (A : SSet.{u}) :
    @cofibrations (Over A) _ (covariantModelCategory A).categoryWithCofibrations =
      fun _ _ f ↦ Mono f.left := by
  sorry

/-- README §11.1.5: the fibrant objects of the covariant model structure are the left fibrations. -/
theorem covariantModelCategory_isFibrant_iff {A : SSet.{u}} (X : Over A) :
    @IsFibrant (Over A) _ (covariantModelCategory A).categoryWithFibrations _ X ↔
      SSet.LeftFibration X.hom := by
  sorry

/-- README §11.5.6 (the dual of Cisinski, Cor. 5.3.3, which treats right fibrations). -/
theorem isofibrations_of_leftFibration {X Y : SSet.{u}} (p : X ⟶ Y) [SSet.LeftFibration p] :
    isofibrations p := by
  sorry

/-! ## Layers 14–15 -/

/-- README §14.1.1 (Kerodon, Def. 4.8.1.1, tag 01JQ): essentially surjective functors. -/
def IsEssentiallySurjective {C D : SSet.{u}} (F : C ⟶ D) : Prop :=
  ∀ d : D _⦋0⦌, ∃ (c : C _⦋0⦌) (e : SSet.Edge (F.app _ c) d), e.IsEquivalence

/-- README §14.4.2, (2) ⇒ (1) (Kerodon, Thm 4.8.4.1, tag 01JX). The converse is Tau Ceti's
`SSet.QCat.IsCategoricalEquivalence.isFullyFaithful` and
`SSet.QCat.IsCategoricalEquivalence.exists_isEquivalence`. -/
theorem isCategoricalEquivalence_of_isFullyFaithful_of_isEssentiallySurjective {X Y : SSet.QCat.{u}}
    (f : X ⟶ Y) [SSet.IsFullyFaithful f.hom] (hf : IsEssentiallySurjective f.hom) :
    SSet.QCat.IsCategoricalEquivalence f := by
  sorry

/-- README §14.2.2 (Kerodon, Def. 4.8.2.7, tag 05A5): `n`-full functors. `F` is `0`-full if it is
essentially surjective, `1`-full if every map of morphism spaces is surjective on `π₀`, and
`(m + 2)`-full if every map of morphism spaces `F_{a,b}` is injective on `π_m` and surjective on
`π_(m + 1)` at every base point `u`. -/
def IsNFull (n : ℕ) {C D : SSet.{u}} (F : C ⟶ D) : Prop :=
  match n with
  | 0 => IsEssentiallySurjective F
  | 1 => ∀ a b : C _⦋0⦌, Function.Surjective (SSet.mapπ₀ (SSet.mappingSpace.map a b F))
  | m + 2 => ∀ (a b : C _⦋0⦌) (u : (C.mappingSpace a b : SSet.{u}) _⦋0⦌),
      Function.Injective
          (SSet.KanComplex.π.map (n := m) (x := u) (SSet.mappingSpace.map a b F) rfl) ∧
        Function.Surjective
          (SSet.KanComplex.π.map (n := m + 1) (x := u) (SSet.mappingSpace.map a b F) rfl)

/-- README §14.3.6 (Kerodon, Def. 4.8.3.12, tag 05AX; Variant 4.8.3.15, tag 06SD): `n`-faithful functors,
in the form of the first API clause of README §14.3.6 (Kerodon, Rem. 4.8.3.16, tag 06SE): `F` is `m`-full
for every natural number `m > n`. -/
def IsNFaithful (n : ℤ) {C D : SSet.{u}} (F : C ⟶ D) : Prop :=
  ∀ m : ℕ, n < m → IsNFull m F

/-- README §14.5.1 (Kerodon, Def. 4.8.5.1, tag 05BZ): categorically `n`-connective functors, those that
are `m`-full for every `0 ≤ m ≤ n`. -/
def IsCategoricallyConnective (n : ℤ) {C D : SSet.{u}} (F : C ⟶ D) : Prop :=
  ∀ m : ℕ, (m : ℤ) ≤ n → IsNFull m F

/-- README §14.7.2 (Kerodon, Thm 4.8.7.3, tag 05CS): every functor of ∞-categories factors as a
categorically `n`-connective functor followed by an `n`-faithful functor. -/
theorem exists_isCategoricallyConnective_isNFaithful (n : ℤ) {C D : SSet.{u}} [SSet.Quasicategory C]
    [SSet.Quasicategory D] (F : C ⟶ D) :
    ∃ (D' : SSet.{u}) (_ : SSet.Quasicategory D') (G : C ⟶ D') (H : D' ⟶ D),
      G ≫ H = F ∧ IsCategoricallyConnective n G ∧ IsNFaithful n H := by
  sorry

/-- README §15.5.1 (Kerodon, Def. 4.9.5.1, tag 03SJ): essentially `κ`-small simplicial sets, for an
uncountable cardinal `κ` (for `κ ≤ ℵ₀` the notion is not the intended one, Kerodon, Warning 4.9.5.8). -/
def IsEssentiallyCardinalSmall (C : SSet.{u}) (κ : Cardinal.{w}) : Prop :=
  Cardinal.aleph0 < κ ∧ ∃ (D : SSet.{u}) (_ : SSet.Quasicategory D) (f : C ⟶ D),
    categoricalEquivalences f ∧ HasCardinalLT D.N κ

/-- README §15.5.4 (Kerodon, Prop. 4.9.5.7, tag 03SN). -/
theorem isEssentiallyCardinalSmall_of_hasCardinalLT (C : SSet.{u}) (κ : Cardinal.{w})
    (hκ : Cardinal.aleph0 < κ) (hC : HasCardinalLT C.N κ) : IsEssentiallyCardinalSmall C κ := by
  sorry

/-- README §15.7.2, (1) ⇔ (2) (Kerodon, Prop. 4.9.7.7, tag 03TW; HTT, Prop. 5.4.1.2): for an
uncountable regular `κ`, an ∞-category is essentially `κ`-small if and only if it is locally `κ`-small
(README §15.7.1) and has a `κ`-small set of isomorphism classes of objects. -/
theorem isEssentiallyCardinalSmall_iff (C : SSet.{u}) [SSet.Quasicategory C] (κ : Cardinal.{w})
    (hκ : Cardinal.aleph0 < κ) (hκ' : κ.IsRegular) :
    IsEssentiallyCardinalSmall C κ ↔
      (∀ x y : C _⦋0⦌, IsEssentiallyCardinalSmall (SSet.mappingSpace C x y : SSet.{u}) κ) ∧
        HasCardinalLT (SSet.π₀ (SSet.core C : SSet.{u})) κ := by
  sorry

end TauCetiRoadmap.InfinityCategoryTheory.InfinityCategoryFoundations
