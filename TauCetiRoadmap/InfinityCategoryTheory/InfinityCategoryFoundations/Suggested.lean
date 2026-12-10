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
public import Mathlib.AlgebraicTopology.SingularSet
public import Mathlib.CategoryTheory.Groupoid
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
public import TauCeti.AlgebraicTopology.Singular.Subdivision.Small.Chains
public import TauCeti.AlgebraicTopology.SimplicialSet.AnodyneExtensions.LeftRight.Basic
public import TauCeti.AlgebraicTopology.SimplicialSet.Fiber
public import TauCeti.AlgebraicTopology.SimplicialSet.Nerve.FunctorCategory
public import TauCeti.AlgebraicTopology.SimplicialSet.InternalHom.Basic
public import TauCeti.AlgebraicTopology.SimplicialSet.KanComplex.HomotopyGroup
public import TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence
public import TauCeti.AlgebraicTopology.SimplicialSet.WeaklyContractible

/-!
# Foundations of ∞-category theory: target signatures

The roadmap is `README.md`; it is definitive. This file gives suggested Lean forms for some of its main
definitions and headline theorems, with `sorry` bodies and proofs. It is not an exhaustive checklist, and
the names and signatures are suggestions.

Conventions of the file: a Kan fibration is a map in `SSet.modelCategoryQuillen.J.rlp`; a trivial Kan
fibration is a map in `(MorphismProperty.monomorphisms SSet).rlp`; `Fun(K, C)` is `(ihom K).obj C`; an
isomorphism of an ∞-category is an edge with `SSet.Edge.IsEquivalence`; the Joyal, contravariant and
covariant model structures are stated as existence statements (`exists_joyalModelCategory`,
`exists_contravariantModelCategory`, `exists_covariantModelCategory`) of a term of
`HomotopicalAlgebra.ModelCategory` with the stated classes, read off with explicit instance arguments; no
model structure is given as data. The README's code names `SSet.categoricalEquivalences` and
`SSet.isofibrations` are the declarations of the same short name in the namespace of this file.

Contents, by layer of the README:
- Layer 1: that the comparison map from the nerve of a functor category to the internal hom of nerves is an
  isomorphism (§1.0.10), the fiberwise criterion for weak homotopy equivalences between Kan fibrations (§1.3.13) and the
  extension of Kan fibrations along anodyne morphisms (§1.3.16).
- Layer 6: small-simplices excision (§6.3.6) and excision in pushout form (§6.3.7), stated against Tau
  Ceti's `TopCat.smallSingularSubcomplex` and Mathlib's `TopCat.toSSet`, and Milnor's theorem for Kerodon's
  weak homotopy equivalences (§6.2.3), stated against Mathlib's `sSetTopAdj`.
- Layer 7: Joyal's characterization of Kan complexes (§7.1.8, clauses (b) ⇔ (e) and (b) ⇔ (c));
  exponentiation for isofibrations (§7.2.19), in the form of `Functor.PullbackObjObj` as Mathlib's
  `SSet.innerFibration_pullbackObjObjπ`, and its consequence for cores (§7.2.20); the definitions of
  categorical equivalences (§7.3.3) and isofibrations (§7.3.5) and the comparison §7.3.4; the generating set
  `categoricalAnodyneGenerators` of §7.4.4, against which Joyal's theorem (§7.5.1) is stated, its right
  lifting class being that of its saturation; the Joyal model structure (§7.6.1, §7.6.3 (a)), its fibrations
  between ∞-categories (§7.6.4 (b)) and its left properness in elementary form
  (`categoricalEquivalences_of_isPushout`); the pushout-product property (§7.7.2), in the form of
  `Functor.PushoutObjObj`.
- Layer 8: relative isomorphism and minimal ∞-categories (§8.1.1, §8.1.2), rigidity (§8.1.4) and minimal
  models (§8.1.5).
- Layer 9: the contravariant and covariant model structures by their cofibrations and fibrant objects
  (§9.1.4, §9.1.5), and left fibrations as isofibrations (§9.5.6).
- Layer 12: essentially surjective functors (§12.1.1), the implication (2) ⇒ (1) of the recognition theorem
  (§12.3.1), and prototypes of `n`-full functors (`IsNFull`, §12.2.2) and `n`-faithful functors
  (`IsNFaithful`, §12.2.11, through the characterization of its first API clause). The implication
  (1) ⇒ (2) of §12.3.1 is Tau Ceti's `SSet.QCat.IsCategoricalEquivalence.isFullyFaithful` and
  `SSet.QCat.IsCategoricalEquivalence.exists_isEquivalence`, and is not restated.
- Layer 13: categorically `n`-connective functors (`IsCategoricallyConnective`, §13.2.1) and the canonical
  factorization (§13.3.2).
- Layer 14: essentially `κ`-small simplicial sets (§14.2.1), §14.2.4 and the recognition theorem
  (§14.3.2, (1) ⇔ (2)).

Not stated here, because the objects they mention are themselves targets of the roadmap or of the
ModelCategoryTheory family and have no declaration in the libraries: `Path[S]` and the homotopy coherent
nerve in Kerodon's orientation with the adjunction `Path ⊣ N^hc` (README §1.0), `hKan` with its cartesian
monoidal structure (§1.1.10), homotopy pullback and pushout squares (Layer 2), connective morphisms and
Postnikov towers (Layer 3), the simplicial category of topological spaces (the other statements of Layer 6),
the Duskin nerve (§4.3), the statements "combinatorial", "Quillen adjunction", "Quillen equivalence" and
"monoidal model category" (MonoidalModelCategories) for the Joyal, covariant and contravariant structures
(Layers 7, 9, 12), categorical pullback and pushout squares (Layer 8), blunt joins, oriented fiber products
and the `hKan`-enriched homotopy category (Layer 10), truncated objects and morphisms and local truncations
(Layer 11), which rest on the truncated Kan complexes of Layer 3, `n`-categories and homotopy `n`-categories
(Layer 13), the classes of contravariant equivalences and of final maps (Layer 9, whose definitions go
through the cylinder calculus of ModelCategoryTheory), and with them the weak equivalences and left
properness of the covariant and contravariant structures (§9.1.4, §9.1.5). README §1.3.15 is not stated:
its implication (3) ⇒ (1) is ModelCategoryTheory, Part KanQuillen §2.3.2.
-/

@[expose] public section

universe w v u

open CategoryTheory MonoidalCategory MonoidalClosed HomotopicalAlgebra Simplicial Opposite

namespace TauCetiRoadmap.InfinityCategoryTheory.InfinityCategoryFoundations

/-! ## Layer 1: Kan complexes -/

/-- README §1.0.10 (Kerodon, Prop. 1.5.3.3, tag 0062): the comparison map `N(C ⥤ D) ⟶ Fun(N C, N D)` from the
nerve of the functor category to the internal hom of nerves is an isomorphism of simplicial sets. -/
theorem isIso_nerveFunctorCategoryToIhom (C D : Type u) [Category.{u} C] [Category.{u} D] :
    IsIso (TauCeti.nerveFunctorCategoryToIhom C D) := by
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

/-! ## Layer 6: Comparison with topological spaces -/

/-- README §6.3.6 (Kerodon, Thm 3.4.6.6, tag 012H): small-simplices excision. For a family `U` of subsets
of a topological space whose interiors cover it, the inclusion of the singular subcomplex of `U`-small
simplices is a weak homotopy equivalence. -/
theorem isWeakHomotopyEquivalence_smallSingularSubcomplex_ι (X : TopCat.{u}) {ι : Type u}
    (U : ι → Set X) (h : ⋃ i, interior (U i) = Set.univ) :
    SSet.IsWeakHomotopyEquivalence (X.smallSingularSubcomplex U).ι := by
  sorry

/-- README §6.3.7, pushout form (Kerodon, Thm 3.4.6.1, tag 012C; Rem. 3.4.6.2, tag 012D): excision. For
subsets `U` and `V` of a topological space whose interiors cover it, the map `φ` from a pushout of
`Sing(U) ⟵ Sing(U ∩ V) ⟶ Sing(V)` to `Sing(X)` induced by the inclusions is a weak homotopy equivalence. -/
theorem isWeakHomotopyEquivalence_of_isPushout_toSSet_inter (X : TopCat.{u}) (U V : Set X)
    (h : interior U ∪ interior V = Set.univ) {P : SSet.{u}}
    {a : TopCat.toSSet.obj (TopCat.of U) ⟶ P} {b : TopCat.toSSet.obj (TopCat.of V) ⟶ P}
    (hP : IsPushout
      (TopCat.toSSet.map (TopCat.ofHom (ContinuousMap.inclusion (Set.inter_subset_left (t := V)))))
      (TopCat.toSSet.map (TopCat.ofHom (ContinuousMap.inclusion (Set.inter_subset_right (s := U)))))
      a b)
    (φ : P ⟶ TopCat.toSSet.obj X)
    (ha : a ≫ φ = TopCat.toSSet.map (TopCat.ofHom (ContinuousMap.subtypeVal U)))
    (hb : b ≫ φ = TopCat.toSSet.map (TopCat.ofHom (ContinuousMap.subtypeVal V))) :
    SSet.IsWeakHomotopyEquivalence φ := by
  sorry

/-- README §6.2.3: Milnor's theorem, the unit `X ⟶ Sing |X|` is a weak homotopy equivalence. -/
theorem isWeakHomotopyEquivalence_unit (X : SSet.{u}) :
    SSet.IsWeakHomotopyEquivalence (sSetTopAdj.unit.app X) := by
  sorry

/-! ## Layer 7: Isofibrations, equivalences and the Joyal model structure -/

/-- README §7.1.8, (b) ⇔ (e) (Kerodon, Prop. 4.4.2.1, tag 019D; HTT, Prop. 1.2.5.1): Joyal's
characterization of Kan complexes. A simplicial set `X` is a Kan complex if and only if `X ⟶ Δ[0]` is a left
fibration. -/
theorem kanComplex_iff_leftFibration (X : SSet.{u}) (p : X ⟶ Δ[0]) :
    SSet.KanComplex X ↔ SSet.LeftFibration p := by
  sorry

/-- README §7.1.8, (b) ⇔ (c): a simplicial set is a Kan complex if and only if it is a quasicategory whose
homotopy category is a groupoid. -/
theorem kanComplex_iff_isGroupoid (X : SSet.{u}) :
    SSet.KanComplex X ↔ SSet.Quasicategory X ∧ IsGroupoid X.HomotopyCategory := by
  sorry

/-- README §7.2.19 (Kerodon, Prop. 4.4.5.1, tag 01F1): for an isofibration `p` of ∞-categories and a
monomorphism `i : A ⟶ B`, the map `Fun(B, C) ⟶ Fun(A, C) ×_{Fun(A, D)} Fun(B, D)` is an isofibration. -/
theorem categoricalFibration_pullbackObjObjπ {A B C D : SSet.{u}} {i : A ⟶ B} {p : C ⟶ D} [Mono i]
    [SSet.Quasicategory D] [SSet.CategoricalFibration p]
    (sq : MonoidalClosed.internalHom.PullbackObjObj i p) : SSet.CategoricalFibration sq.π := by
  sorry

/-- README §7.2.20 (Kerodon, Cor. 4.4.5.4, tag 01F4): in the situation of README §7.2.19 the map of cores
induced by `Fun(B, C) ⟶ Fun(A, C) ×_{Fun(A, D)} Fun(B, D)` is a Kan fibration. By README §7.2.9 (2) the
core of this fiber product is the fiber product of the cores, which is the form of the README. -/
theorem rlp_core_map_pullbackObjObjπ {A B C D : SSet.{u}} {i : A ⟶ B} {p : C ⟶ D} [Mono i]
    [SSet.Quasicategory D] [SSet.CategoricalFibration p]
    (sq : MonoidalClosed.internalHom.PullbackObjObj i p) :
    SSet.modelCategoryQuillen.J.rlp (SSet.core.map sq.π) := by
  sorry

/-- README §7.3.3 (Kerodon, Def. 4.5.4.1, tag 01E8): categorical equivalences of simplicial sets. -/
def categoricalEquivalences : MorphismProperty SSet.{u} := fun _ _ f ↦
  ∀ (C : SSet.{u}) [SSet.Quasicategory C],
    Function.Bijective (SSet.mapπ₀ (SSet.core.map ((pre f).app C)))

/-- README §7.3.5 (Kerodon, Def. 4.5.6.5, tag 01FV): isofibrations of simplicial sets. -/
def isofibrations : MorphismProperty SSet.{u} :=
  (MorphismProperty.monomorphisms SSet.{u} ⊓ categoricalEquivalences.{u}).rlp

/-- README §7.6.1 and §7.6.3 (a): the Joyal model structure exists, with the monomorphisms as cofibrations,
the categorical equivalences as weak equivalences and the isofibrations as fibrations. Uniqueness is
ModelCategoryTheory, Part ModelCategories §2.3.2. -/
theorem exists_joyalModelCategory :
    ∃ M : ModelCategory SSet.{u},
      @cofibrations SSet.{u} _ M.categoryWithCofibrations = MorphismProperty.monomorphisms SSet.{u} ∧
      @weakEquivalences SSet.{u} _ M.categoryWithWeakEquivalences = categoricalEquivalences ∧
      @fibrations SSet.{u} _ M.categoryWithFibrations = isofibrations := by
  sorry

/-- README §7.4.4 (Cisinski, Rem. 3.3.4): the generating set of the categorical anodyne extensions, the
inner horn inclusions together with the maps `({ε} → J) □ (∂Δ[n] → Δ[n])`, `J = SSet.coherentIso`,
`ε = 0, 1`. -/
def categoricalAnodyneGenerators : MorphismProperty SSet.{u} :=
  SSet.innerHornInclusions ⊔ fun _ _ f ↦
    ∃ (n : ℕ) (ε : SSet.coherentIso.{u} _⦋0⦌) (_ : ε = SSet.coherentIso.x₀ ∨ ε = SSet.coherentIso.x₁)
      (sq : (curriedTensor SSet.{u}).PushoutObjObj (SSet.yonedaEquiv.symm ε) ∂Δ[n].ι),
      Nonempty (Arrow.mk f ≅ Arrow.mk sq.ι)

/-- README §7.5.1, (a) ⇔ (c), Joyal's theorem (Cisinski, Thm 3.5.11, Cor. 3.5.13 and the proof of
Thm 3.6.1, with Rem. 3.3.17): a map to an ∞-category has the
right lifting property against the categorical anodyne extensions if and only if it is an isofibration.
The right lifting class of `categoricalAnodyneGenerators` is that of its saturation (README §7.4.4). -/
theorem rlp_categoricalAnodyneGenerators_iff {X Y : SSet.{u}} [SSet.Quasicategory Y] (p : X ⟶ Y) :
    categoricalAnodyneGenerators.rlp p ↔ SSet.CategoricalFibration p := by
  sorry

/-- README §7.6.4 (b) (Kerodon, Prop. 4.5.6.1, tag 01FR; HTT, Cor. 2.4.6.5). -/
theorem isofibrations_iff_categoricalFibration {X Y : SSet.{u}} [SSet.Quasicategory Y] (p : X ⟶ Y) :
    isofibrations p ↔ SSet.CategoricalFibration p := by
  sorry

/-- README §7.7.2 (Cisinski, Cor. 3.6.4; Kerodon, Cor. 4.5.5.15, tag 01FL): the pushout-product of two
monomorphisms, one of which is a categorical equivalence, is a categorical equivalence. -/
theorem categoricalEquivalences_pushoutObjObjι {X₁ X₂ Y₁ Y₂ : SSet.{u}} {i : X₁ ⟶ Y₁} {j : X₂ ⟶ Y₂}
    (sq₁₂ : (curriedTensor SSet.{u}).PushoutObjObj i j) [Mono i] [Mono j]
    (h : categoricalEquivalences i ∨ categoricalEquivalences j) :
    categoricalEquivalences sq₁₂.ι := by
  sorry

/-- README §7.3.4 (Kerodon, Ex. 4.5.4.3, tag 01EA). -/
theorem categoricalEquivalences_iff_of_quasicategory {X Y : SSet.QCat.{u}} (f : X ⟶ Y) :
    categoricalEquivalences f.hom ↔ SSet.QCat.IsCategoricalEquivalence f := by
  sorry

/-- README §7.6.1, left properness, stated without the notion of a left proper model category. -/
theorem categoricalEquivalences_of_isPushout {A B A' B' : SSet.{u}} {i : A ⟶ B} {f : A ⟶ A'}
    {g : B ⟶ B'} {i' : A' ⟶ B'} (sq : IsPushout i f g i') [Mono i]
    (hf : categoricalEquivalences f) : categoricalEquivalences g := by
  sorry

/-! ## Layer 8: Minimal ∞-categories, categorical squares and exponentiable morphisms -/

/-- README §8.1.1 (Kerodon, Def. 4.5.2.1, tag 0575): `f₀` and `f₁` are isomorphic relative to `A`,
that is there is an isomorphism `f₀ ⟶ f₁` of `Fun(B, C)` whose image in `Fun(A, C)` is a degenerate
edge. -/
def IsIsoRel {B C : SSet.{u}} (A : B.Subcomplex) (f₀ f₁ : B ⟶ C) : Prop :=
  ∃ e : SSet.Edge ((SSet.ihomObj₀Equiv B C).symm f₀) ((SSet.ihomObj₀Equiv B C).symm f₁),
    e.IsEquivalence ∧
      (e.map ((pre A.ι).app C)).edge ∈ Set.range (((ihom (A : SSet.{u})).obj C).σ 0)

/-- README §8.1.2 (Kerodon, Def. 4.5.2.4, tag 03T2): minimal ∞-categories. -/
def IsMinimal (C : SSet.{u}) : Prop :=
  ∀ (n : ℕ) (σ₀ σ₁ : Δ[n] ⟶ C), IsIsoRel ∂Δ[n] σ₀ σ₁ → σ₀ = σ₁

/-- README §8.1.4 (Kerodon, Prop. 4.5.2.13, tag 03TC): an equivalence of ∞-categories between minimal
∞-categories is an isomorphism. -/
theorem isIso_of_isMinimal {X Y : SSet.QCat.{u}} (f : X ⟶ Y) (hX : IsMinimal X.obj)
    (hY : IsMinimal Y.obj) (hf : SSet.QCat.IsCategoricalEquivalence f) : IsIso f.hom := by
  sorry

/-- README §8.1.5 (Kerodon, Prop. 4.5.2.15, tag 03TF): every ∞-category has a minimal model. -/
theorem exists_isMinimal (X : SSet.QCat.{u}) :
    ∃ (M : SSet.QCat.{u}) (f : M ⟶ X), IsMinimal M.obj ∧ SSet.QCat.IsCategoricalEquivalence f := by
  sorry

/-! ## Layer 9: The covariant and contravariant model structures -/

/-- README §9.1.4: the contravariant model structure over `A` exists: its cofibrations are the maps whose
underlying map is a monomorphism and its fibrant objects are the right fibrations. -/
theorem exists_contravariantModelCategory (A : SSet.{u}) :
    ∃ M : ModelCategory (Over A),
      @cofibrations (Over A) _ M.categoryWithCofibrations = (fun _ _ f ↦ Mono f.left) ∧
      ∀ X : Over A, @IsFibrant (Over A) _ M.categoryWithFibrations _ X ↔ SSet.RightFibration X.hom := by
  sorry

/-- README §9.1.5: the covariant model structure over `A` exists: its cofibrations are the maps whose
underlying map is a monomorphism and its fibrant objects are the left fibrations. -/
theorem exists_covariantModelCategory (A : SSet.{u}) :
    ∃ M : ModelCategory (Over A),
      @cofibrations (Over A) _ M.categoryWithCofibrations = (fun _ _ f ↦ Mono f.left) ∧
      ∀ X : Over A, @IsFibrant (Over A) _ M.categoryWithFibrations _ X ↔ SSet.LeftFibration X.hom := by
  sorry

/-- README §9.5.6, the case of left fibrations (Cisinski, Cor. 5.3.3). -/
theorem isofibrations_of_leftFibration {X Y : SSet.{u}} (p : X ⟶ Y) [SSet.LeftFibration p] :
    isofibrations p := by
  sorry

/-! ## Layer 12: Fully faithful and essentially surjective functors -/

/-- README §12.1.1 (Kerodon, Def. 4.8.1.1, tag 01JQ): essentially surjective functors. -/
def IsEssentiallySurjective {C D : SSet.{u}} (F : C ⟶ D) : Prop :=
  ∀ d : D _⦋0⦌, ∃ (c : C _⦋0⦌) (e : SSet.Edge (F.app _ c) d), e.IsEquivalence

/-- README §12.3.1, (2) ⇒ (1) (Kerodon, Thm 4.8.4.1, tag 01JX). The converse is Tau Ceti's
`SSet.QCat.IsCategoricalEquivalence.isFullyFaithful` and
`SSet.QCat.IsCategoricalEquivalence.exists_isEquivalence`. -/
theorem isCategoricalEquivalence_of_isFullyFaithful_of_isEssentiallySurjective {X Y : SSet.QCat.{u}}
    (f : X ⟶ Y) [SSet.IsFullyFaithful f.hom] (hf : IsEssentiallySurjective f.hom) :
    SSet.QCat.IsCategoricalEquivalence f := by
  sorry

/-- README §12.2.2 (Kerodon, Def. 4.8.2.7, tag 05A5): `n`-full functors. `F` is `0`-full if it is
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

/-- README §12.2.11 (Kerodon, Def. 4.8.3.12, tag 05AX; Variant 4.8.3.15, tag 06SD): `n`-faithful functors,
in the form of the first API clause of README §12.2.11 (Kerodon, Rem. 4.8.3.16, tag 06SE): `F` is `m`-full
for every natural number `m > n`. -/
def IsNFaithful (n : ℤ) {C D : SSet.{u}} (F : C ⟶ D) : Prop :=
  ∀ m : ℕ, n < m → IsNFull m F

/-! ## Layer 13: Homotopy `n`-categories and the canonical factorization -/

/-- README §13.2.1 (Kerodon, Def. 4.8.5.1, tag 05BZ): categorically `n`-connective functors, those that
are `m`-full for every `0 ≤ m ≤ n`. -/
def IsCategoricallyConnective (n : ℤ) {C D : SSet.{u}} (F : C ⟶ D) : Prop :=
  ∀ m : ℕ, (m : ℤ) ≤ n → IsNFull m F

/-- README §13.3.2 (Kerodon, Thm 4.8.7.3, tag 05CS): every functor of ∞-categories factors as a
categorically `n`-connective functor followed by an `n`-faithful functor. -/
theorem exists_isCategoricallyConnective_isNFaithful (n : ℤ) {C D : SSet.{u}} [SSet.Quasicategory C]
    [SSet.Quasicategory D] (F : C ⟶ D) :
    ∃ (D' : SSet.{u}) (_ : SSet.Quasicategory D') (G : C ⟶ D') (H : D' ⟶ D),
      G ≫ H = F ∧ IsCategoricallyConnective n G ∧ IsNFaithful n H := by
  sorry

/-! ## Layer 14: Smallness, essential smallness and the recognition theorem -/

/-- README §14.2.1 (Kerodon, Def. 4.9.5.1, tag 03SJ): essentially `κ`-small simplicial sets, for an
uncountable cardinal `κ` (for `κ ≤ ℵ₀` the notion is not the intended one, Kerodon, Warning 4.9.5.8). -/
def IsEssentiallyCardinalSmall (C : SSet.{u}) (κ : Cardinal.{w}) : Prop :=
  Cardinal.aleph0 < κ ∧ ∃ (D : SSet.{u}) (_ : SSet.Quasicategory D) (f : C ⟶ D),
    categoricalEquivalences f ∧ HasCardinalLT D.N κ

/-- README §14.2.4 (Kerodon, Prop. 4.9.5.7, tag 03SN). -/
theorem isEssentiallyCardinalSmall_of_hasCardinalLT (C : SSet.{u}) (κ : Cardinal.{w})
    (hκ : Cardinal.aleph0 < κ) (hC : HasCardinalLT C.N κ) : IsEssentiallyCardinalSmall C κ := by
  sorry

/-- README §14.3.2, (1) ⇔ (2) (Kerodon, Prop. 4.9.7.7, tag 03TW; HTT, Prop. 5.4.1.2): for an
uncountable regular `κ`, an ∞-category is essentially `κ`-small if and only if it is locally `κ`-small
(README §14.3.1) and has a `κ`-small set of isomorphism classes of objects. -/
theorem isEssentiallyCardinalSmall_iff (C : SSet.{u}) [SSet.Quasicategory C] (κ : Cardinal.{w})
    (hκ : Cardinal.aleph0 < κ) (hκ' : κ.IsRegular) :
    IsEssentiallyCardinalSmall C κ ↔
      (∀ x y : C _⦋0⦌, IsEssentiallyCardinalSmall (SSet.mappingSpace C x y : SSet.{u}) κ) ∧
        HasCardinalLT (SSet.π₀ (SSet.core C : SSet.{u})) κ := by
  sorry

end TauCetiRoadmap.InfinityCategoryTheory.InfinityCategoryFoundations
