/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib
public import TauCeti.AlgebraicTopology.Quasicategory.Cartesian.Basic
public import TauCeti.AlgebraicTopology.Quasicategory.CoCartesian.Basic
public import TauCeti.AlgebraicTopology.Quasicategory.CoCartesian.Functors
public import TauCeti.AlgebraicTopology.Quasicategory.CategoricalEquivalence
public import TauCeti.AlgebraicTopology.Quasicategory.CategoricalFibration
public import TauCeti.AlgebraicTopology.Quasicategory.Core
public import TauCeti.AlgebraicTopology.SimplicialSet.AnodyneExtensions.LeftRight.Basic
public import TauCeti.AlgebraicTopology.SimplicialSet.Fiber
public import TauCeti.AlgebraicTopology.SimplicialSet.InternalHom.Basic
public import TauCeti.AlgebraicTopology.SimplicialSet.Marked.Anodyne
public import TauCeti.AlgebraicTopology.SimplicialSet.Marked.MappingSpace.Basic
public import TauCeti.AlgebraicTopology.SimplicialSet.WeaklyContractible

/-!
# Cartesian fibrations: suggested signatures

The roadmap is `README.md`; this file is not the roadmap. The README is definitive. The declarations below
are suggested forms for some of its main definitions and headline theorems, stated against Mathlib and Tau
Ceti with `sorry` proofs; they are not an exhaustive checklist, and every label of the README is a target
whether or not it appears here.

Stated here:
* locally cartesian and locally cocartesian edges and fibrations (README §1.2.7, §2.1.1), with a sanity
  check of the definition (cartesian edges are locally cartesian, §1.2.7);
* transitivity of cartesian edges (§1.2.6), detection of cartesian fibrations over simplices (§1.3.4), the
  characterization of right fibrations (§1.3.9), the composition theorem (§1.3.11), the criterion for a locally
  cartesian fibration to be cartesian (§2.1.4);
* the fiberwise equivalence theorem (§2.2.3), equivalences of inner fibrations over a base (§2.3.1), their
  comparison with categorical equivalences (§2.3.2), and the fiberwise criterion for equivalences (§2.3.10);
* exponentiation (§1.4.4), with the description (2′) of the cocartesian edges, and existence and uniqueness of
  covariant transport (§3.1.6 (1), (2));
* the classification of mapping cylinders over `Δ[1]` (§3.2.14), with its categorical pushout square read as the
  comparison map from the pushout being a categorical equivalence, which is equivalent because one leg of the square
  is a monomorphism (Kerodon, Prop. 4.5.5.11, tag 01FF), and the first statement of §3.2.15: a cocartesian
  fibration over `Δ[1]` receives a categorical equivalence from the mapping cylinder of its transport functor;
* the oriented fiber product `C ×⃗_D D` with its projection and diagonal, and its universal property (§7.4.9);
* minimal inner fibrations (§7.5.1), with a copy of the prototype of minimal ∞-categories of Part
  InfinityCategoryFoundations (its README §8.1.1, §8.1.2), and the existence of minimal models (§7.5.6);
* the natural marking (§5.1.7), a sanity check on the library's marked anodyne class (§5.2.2), the existence
  of the cocartesian and cartesian model structures over `S^♯` with their cofibrations and fibrant objects
  (§5.3.1 (a), §5.3.2), the cartesian one also with its fibrant objects as the right lifting class of
  `MarkedSSet.markedAnodyneExtensions` (§5.2.7 (b)), and the cartesian model structure over an arbitrary
  marked base `B⁺` with its cofibrations and that description of its fibrant objects (§5.3.1 (a), (b), dual
  form, with §5.2.7 (b));
* categorical equivalences and isofibrations of simplicial sets, copied from the prototype of Part
  InfinityCategoryFoundations (its README §7.3.3, §7.3.5) as `IsIsoRel` and `IsMinimal` are; the extension of
  cocartesian fibrations along monic categorical equivalences (§6.3.1), with its smallness clause, `κ`-small
  being Mathlib's `HasCardinalLT` on nondegenerate simplices (Part InfinityCategoryFoundations, its README
  §14.1.1); the reduction of cocartesian fibrations to ∞-categories with its left-fibration clause (§6.3.2),
  cocartesian fibrations are isofibrations (§6.3.3) and exponentiable (§6.3.4), the first two clauses of §6.3.5,
  the smallness criterion (§6.3.6), with essentially `κ`-small simplicial sets copied from the prototype of Part
  InfinityCategoryFoundations (its README §14.2.1) as `IsEssentiallyCardinalSmall`, the extension of morphisms
  preserving cocartesian edges (§6.3.7, second clause), and the existence of the localized model structure over
  `S^♯` with its cofibrations and fibrant objects (§6.4.2).

Not stated, for the reason given in each item:
* the morphism-space criterion (§1.2.1) and everything involving homotopy pullback squares or the Kan
  complexes `Hom_C(X, Y, Z)`: these are targets of Part InfinityCategoryFoundations (its §2.1, §10.4), in
  neither library;
* the clauses of §3.2.15 that compare `M` with the relative join `C ⋆_D D`: the relative join (§3.2.1) is a
  construction of this roadmap, in neither library;
* the homotopy transport representation (§3.3.2, §7.3.8): §3.3.2 needs `hQCat` (Part
  InfinityCategoryFoundations §7.9); §7.3.8 also needs the `hKan`-enriched `hQCat` of §7.3.7, a construction of
  this roadmap; neither is in either library;
* the classification of left covering maps (§7.2.2): it needs left covering maps (Part
  InfinityCategoryFoundations §5.3) and the transport representation `hTr` of §3.3.5, in neither library;
* everything about the homotopy colimit and the weighted nerve of a diagram `C ⥤ SSet` (§4.2, §4.3 and §6.1.1
  to §6.1.3): the fibration theorem for weighted nerves (§4.2.14, §4.2.16), the taut scaffold (§4.3.4),
  levelwise equivalence and the classification of cocartesian fibrations over `nerve C` (§4.3.8, §4.3.11,
  §4.3.12), scaffolds being the categorical equivalences (§4.3.9) and their base change (§6.1.1 to §6.1.3): the
  homotopy colimit (§4.2.1) and the weighted nerve (§4.2.11) are constructions of this roadmap in neither
  library;
* relative exponentials (§6.1.5 to §6.1.8): they need the relative exponential `Fun(C/B, D)` (Part
  InfinityCategoryFoundations §8.3, tag 046N), a construction in neither library; the exponentiability of
  cocartesian fibrations of ∞-categories (§6.1.4) is the special case of
  `categoricalEquivalences_of_isPullback_coCartesianFibration` (§6.3.4) and is not stated separately;
* the Quillen adjunctions and Quillen equivalences (§4.3.15, §5.5.2 (a), (b), §6.2.1, §6.2.7 (a), §6.2.8,
  §6.2.9, §6.4.1, §6.4.3): neither Mathlib nor Tau Ceti has Quillen adjunctions or Quillen equivalences; they
  are targets of ModelCategoryTheory, Part ModelCategories §2.1.1, §2.2.1. §4.3.15 also needs the projective
  model structure on `C ⥤ SSet` (ModelCategoryTheory, Part ModelCategories §6.1.2) and the covariant model
  structure (Part InfinityCategoryFoundations §9.1.5) as terms of `HomotopicalAlgebra.ModelCategory`, and
  §5.5.2 and §6.4.1 the Joyal model structure (Part InfinityCategoryFoundations §7.6.1);
* the cocartesian model structure over a general marked base `B⁺`, the marked left anodyne extensions and the
  statements resting on them (§5.2.1 to §5.2.6, §5.2.7 (a), (c), (d), §5.2.8, §5.3.4, §5.4, §5.5.2 (c),
  §5.5.3, §6.2.2 to §6.2.6, §6.2.7 (b), the first clause of §6.3.7): Tau Ceti's
  `MarkedSSet.markedAnodyneExtensions` is the right-handed class, and
  the left-handed class over `B⁺`, its generating set (§5.2.3), the functor `μ` and the relative mapping
  objects `Map^♭_S`, `Map^♯_S` (§5.4.1) are constructions of this roadmap in neither library;
* the statements comparing two model structures or naming their weak equivalences (§5.3.3, §5.5.1,
  §5.5.2 (d), the last clause of §6.3.5, §6.4.2 (a) to (c)): the file states each model structure as an
  existence statement `∃ M`, which gives no term to compare and no class of weak equivalences to name.
-/

@[expose] public section

universe w u

namespace TauCetiRoadmap.InfinityCategoryTheory.CartesianFibrations

open CategoryTheory Limits MonoidalCategory MonoidalClosed Simplicial SSet TauCeti

/-! ## Layer 1: Cartesian edges and cartesian fibrations -/

/-- README §1.2.7: an edge is locally `q`-cartesian when, in every pullback of `q` along the edge
`q(e) : Δ[1] ⟶ S`, the edges lying over `e` are cartesian. -/
def IsLocallyCartesian {X S : SSet.{u}} {x y : X _⦋0⦌} (e : Edge x y) (q : X ⟶ S) : Prop :=
  ∀ ⦃X' : SSet.{u}⦄ (t : X' ⟶ X) (q' : X' ⟶ Δ[1]),
    IsPullback t q' q (yonedaEquiv.symm (e.map q).edge) →
      ∀ ⦃x' y' : X' _⦋0⦌⦄ (e' : Edge x' y'), (e'.map t).edge = e.edge → e'.IsCartesian q'

/-- README §1.2.7, dual form. -/
def IsLocallyCoCartesian {X S : SSet.{u}} {x y : X _⦋0⦌} (e : Edge x y) (q : X ⟶ S) : Prop :=
  ∀ ⦃X' : SSet.{u}⦄ (t : X' ⟶ X) (q' : X' ⟶ Δ[1]),
    IsPullback t q' q (yonedaEquiv.symm (e.map q).edge) →
      ∀ ⦃x' y' : X' _⦋0⦌⦄ (e' : Edge x' y'), (e'.map t).edge = e.edge → e'.IsCoCartesian q'

/-- README §1.2.7, sanity check of the definition `IsLocallyCartesian`: cartesian edges are locally
cartesian (Kerodon, Rem. 5.1.3.3, tag 01U0). It follows from the library's base change for cartesian edges. -/
theorem isLocallyCartesian_of_isCartesian {X S : SSet.{u}} {x y : X _⦋0⦌} (e : Edge x y) (q : X ⟶ S)
    (h : e.IsCartesian q) : IsLocallyCartesian e q := by
  intro X' t q' sq x' y' e' he
  exact Edge.IsCartesian.of_isPullback sq (h.of_edge_eq he.symm)

/-- README §1.2.6: transitivity (Kerodon, Cor. 5.1.2.6, tag 01TU). -/
theorem isCartesian_comp_iff {C D E : SSet.{u}} (p : C ⟶ D) (q : D ⟶ E) [InnerFibration p]
    [InnerFibration q] {y z : C _⦋0⦌} (e : Edge y z) (h : (e.map p).IsCartesian q) :
    e.IsCartesian p ↔ e.IsCartesian (p ≫ q) := by
  sorry

/-- README §1.3.4: cartesian fibrations are detected over simplices (Kerodon, Prop. 5.1.4.8, tag 023J). -/
theorem cartesianFibration_iff_forall_simplex {X S : SSet.{u}} (q : X ⟶ S) :
    CartesianFibration q ↔
      ∀ (n : ℕ) (σ : Δ[n] ⟶ S) ⦃X' : SSet.{u}⦄ (t : X' ⟶ X) (q' : X' ⟶ Δ[n]),
        IsPullback t q' q σ → CartesianFibration q' := by
  sorry

/-- README §1.3.9: right fibrations are the cartesian fibrations with Kan fibers (Kerodon, Prop. 5.1.4.15,
tag 01UM). -/
theorem rightFibration_iff_cartesianFibration_and_kanComplex_fiber {X S : SSet.{u}} (q : X ⟶ S) :
    RightFibration q ↔ CartesianFibration q ∧ ∀ s : S _⦋0⦌, KanComplex (fiber q s : SSet) := by
  sorry

/-- README §1.3.11: cartesian edges of a composite of cartesian fibrations (Kerodon, Prop. 5.1.4.14,
tag 01UL). -/
theorem isCartesian_comp_iff_of_cartesianFibration {X Y Z : SSet.{u}} (p : X ⟶ Y) (q : Y ⟶ Z)
    [CartesianFibration p] [CartesianFibration q] {x y : X _⦋0⦌} (e : Edge x y) :
    e.IsCartesian (p ≫ q) ↔ e.IsCartesian p ∧ (e.map p).IsCartesian q := by
  sorry

/-- README §1.4.4: exponentiation (Kerodon, Thm 5.2.1.1, tag 01VG), cocartesian form, clause (1′). -/
theorem coCartesianFibration_ihom_map {X S : SSet.{u}} (p : X ⟶ S) [CoCartesianFibration p]
    (B : SSet.{u}) : CoCartesianFibration ((ihom B).map p) := by
  sorry

/-- README §1.4.4, clause (2′) (Kerodon, Thm 5.2.1.1, tag 01VG): for a cocartesian fibration `p`, an edge of
`Fun(B, X)` is cocartesian for postcomposition with `p` if and only if its value at every vertex `b` of `B`,
its image under evaluation `SSet.evalAt b X`, is `p`-cocartesian. -/
theorem isCoCartesian_ihom_map_iff {X S : SSet.{u}} (p : X ⟶ S) [CoCartesianFibration p]
    (B : SSet.{u}) {x y : ((ihom B).obj X) _⦋0⦌} (e : Edge x y) :
    e.IsCoCartesian ((ihom B).map p) ↔ ∀ b : B _⦋0⦌, (e.map (SSet.evalAt b X)).IsCoCartesian p := by
  sorry

/-! ## Layer 2: Locally cartesian fibrations and equivalences over a base -/

/-- README §2.1.1 (Kerodon, Def. 5.1.5.1, tag 01UX). -/
class LocallyCartesianFibration {X S : SSet.{u}} (q : X ⟶ S) : Prop extends InnerFibration q where
  exists_isLocallyCartesian_lift {y : X _⦋0⦌} {s : S _⦋0⦌} (e : Edge s (q.app _ y)) :
    ∃ (x : X _⦋0⦌) (f : Edge x y), IsLocallyCartesian f q ∧ (f.map q).edge = e.edge

/-- README §2.1.1, dual form. -/
class LocallyCoCartesianFibration {X S : SSet.{u}} (q : X ⟶ S) : Prop extends InnerFibration q where
  exists_isLocallyCoCartesian_lift {x : X _⦋0⦌} {t : S _⦋0⦌} (e : Edge (q.app _ x) t) :
    ∃ (y : X _⦋0⦌) (f : Edge x y), IsLocallyCoCartesian f q ∧ (f.map q).edge = e.edge

/-- README §2.1.4: a locally cartesian fibration is cartesian when its locally cartesian edges are
cartesian (Kerodon, Cor. 5.1.5.10, tag 01V6). -/
theorem cartesianFibration_iff_of_locallyCartesianFibration {X S : SSet.{u}} (q : X ⟶ S)
    [LocallyCartesianFibration q] :
    CartesianFibration q ↔
      ∀ ⦃x y : X _⦋0⦌⦄ (e : Edge x y), IsLocallyCartesian e q → e.IsCartesian q := by
  sorry

/-- The map of fibers `C_d ⟶ C′_{F̄(d)}` induced by a commutative square `F ≫ U′ = U ≫ F̄`, with `Fbar`
standing for `F̄`. -/
def fiberMapOfSquare {C C' D D' : SSet.{u}} (U : C ⟶ D) (U' : C' ⟶ D') (F : C ⟶ C') (Fbar : D ⟶ D')
    (w : F ≫ U' = U ≫ Fbar) (d : D _⦋0⦌) :
    (fiber U d : SSet) ⟶ (fiber U' (Fbar.app _ d) : SSet) :=
  fiber.lift ((fiber U d).ι ≫ F) U' (Fbar.app _ d)
    (by rw [Category.assoc, w, ← Category.assoc, fiber.ι_comp, const_comp])

/-- README §2.2.3: the fiberwise equivalence theorem (Kerodon, Thm 5.1.6.1, tag 023M). For a commutative
square of ∞-categories with `U` a cartesian fibration, `U′` an isofibration and `F̄` (`Fbar`) an equivalence,
`F` is an equivalence if and only if it is an equivalence on fibers and preserves cartesian edges. -/
theorem isCategoricalEquivalence_iff_fiberwise {C C' D D' : SSet.{u}} [Quasicategory C]
    [Quasicategory C'] [Quasicategory D] [Quasicategory D'] (U : C ⟶ D) (U' : C' ⟶ D')
    [CartesianFibration U] [CategoricalFibration U'] (F : C ⟶ C') (Fbar : D ⟶ D')
    (w : F ≫ U' = U ≫ Fbar)
    (hFbar : QCat.IsCategoricalEquivalence (X := ⟨D, inferInstance⟩) (Y := ⟨D', inferInstance⟩)
      (ObjectProperty.homMk Fbar)) :
    QCat.IsCategoricalEquivalence (X := ⟨C, inferInstance⟩) (Y := ⟨C', inferInstance⟩)
        (ObjectProperty.homMk F) ↔
      (∀ d : D _⦋0⦌, QCat.IsCategoricalEquivalence (X := ⟨(fiber U d : SSet), inferInstance⟩)
        (Y := ⟨(fiber U' (Fbar.app _ d) : SSet), inferInstance⟩)
        (ObjectProperty.homMk (fiberMapOfSquare U U' F Fbar w d))) ∧
      ∀ ⦃x y : C _⦋0⦌⦄ (e : Edge x y), e.IsCartesian U → (e.map F).IsCartesian U' := by
  sorry

/-- README §2.3.1 (Kerodon, Def. 5.1.7.1, tag 0281): a morphism `F` over `E` from `U` to `V` is an equivalence
of inner fibrations over `E` when it has a homotopy inverse `G` over `E`: the composites `F ≫ G` and `G ≫ F`
are isomorphic to the identities as vertices of `Fun_{/E}(C, C)` and `Fun_{/E}(D, D)` (`SSet.ihomOver`). -/
def IsEquivalenceOverBase {C D E : SSet.{u}} (U : C ⟶ E) (V : D ⟶ E) (F : C ⟶ D) (hF : F ≫ V = U) :
    Prop :=
  ∃ (G : D ⟶ C) (hG : G ≫ U = V),
    (∃ e : Edge ((ihomOver.obj₀Equiv (p := U) (f := U)).symm ⟨F ≫ G, by rw [Category.assoc, hG, hF]⟩)
        ((ihomOver.obj₀Equiv (p := U) (f := U)).symm ⟨𝟙 C, Category.id_comp U⟩), e.IsEquivalence) ∧
    ∃ e : Edge ((ihomOver.obj₀Equiv (p := V) (f := V)).symm ⟨G ≫ F, by rw [Category.assoc, hF, hG]⟩)
        ((ihomOver.obj₀Equiv (p := V) (f := V)).symm ⟨𝟙 D, Category.id_comp V⟩), e.IsEquivalence

/-- Part InfinityCategoryFoundations, README §7.3.3 (Kerodon, Def. 4.5.4.1, tag 01E8), copied from that Part's
prototype: a morphism `f : A ⟶ B` of simplicial sets is a categorical equivalence when precomposition with `f`
induces a bijection on isomorphism classes of functors `B ⟶ C`, `A ⟶ C`, for every ∞-category `C`. -/
def categoricalEquivalences : MorphismProperty SSet.{u} := fun _ _ f ↦
  ∀ (C : SSet.{u}) [Quasicategory C],
    Function.Bijective (SSet.mapπ₀ (SSet.core.map ((MonoidalClosed.pre f).app C)))

/-- Part InfinityCategoryFoundations, README §7.3.5 (Kerodon, Def. 4.5.6.5, tag 01FV), copied from that Part's
prototype: isofibrations of simplicial sets, the maps with the right lifting property against every
monomorphism which is a categorical equivalence. -/
def isofibrations : MorphismProperty SSet.{u} :=
  (MorphismProperty.monomorphisms SSet.{u} ⊓ categoricalEquivalences.{u}).rlp

/-- README §2.3.2 (1) (Kerodon, Prop. 5.1.7.5, tag 0285): an equivalence of inner fibrations over `E` is a
categorical equivalence. -/
theorem categoricalEquivalences_of_isEquivalenceOverBase {C D E : SSet.{u}} (U : C ⟶ E) (V : D ⟶ E)
    [InnerFibration U] [InnerFibration V] (F : C ⟶ D) (hF : F ≫ V = U)
    (h : IsEquivalenceOverBase U V F hF) : categoricalEquivalences F := by
  sorry

/-- README §2.3.2 (2) (Kerodon, Prop. 5.1.7.5, tag 0285): between isofibrations of simplicial sets, a
categorical equivalence over `E` is an equivalence of inner fibrations over `E`. -/
theorem isEquivalenceOverBase_of_categoricalEquivalences {C D E : SSet.{u}} (U : C ⟶ E) (V : D ⟶ E)
    (hU : isofibrations U) (hV : isofibrations V)
    (F : C ⟶ D) (hF : F ≫ V = U) (h : categoricalEquivalences F) : IsEquivalenceOverBase U V F hF := by
  sorry

/-- README §2.3.10: the fiberwise criterion for equivalences of locally cartesian fibrations (Kerodon,
Prop. 5.1.7.15, tag 028B; HTT, Cor. 2.4.4.4). -/
theorem isEquivalenceOverBase_iff {C D E : SSet.{u}} (U : C ⟶ E) (V : D ⟶ E) [LocallyCartesianFibration U]
    [LocallyCartesianFibration V] (F : C ⟶ D) (hF : F ≫ V = U) :
    IsEquivalenceOverBase U V F hF ↔
      (∀ s : E _⦋0⦌, QCat.IsCategoricalEquivalence (X := ⟨(fiber U s : SSet), inferInstance⟩)
        (Y := ⟨(fiber V s : SSet), inferInstance⟩) (ObjectProperty.homMk (fiber.map F hF s))) ∧
      ∀ ⦃x y : C _⦋0⦌⦄ (e : Edge x y), IsLocallyCartesian e U → IsLocallyCartesian (e.map F) V := by
  sorry

/-! ## Layer 3: Covariant transport and fibrations over `Δ[1]` -/

/-- README §3.1.6 (1): existence of covariant transport (Kerodon, Prop. 5.2.2.8, tag 01VS). -/
theorem nonempty_coCartesianTransport {X S : SSet.{u}} (p : X ⟶ S) [CoCartesianFibration p]
    {s t : S _⦋0⦌} (e : Edge s t) : Nonempty (CoCartesianTransport p e) := by
  sorry

/-- README §3.1.6 (2): uniqueness of covariant transport (Kerodon, Prop. 5.2.2.8, tag 01VS). Given a
covariant transport `T` along `e`, a functor `F'` of fibers is the functor of a covariant transport along `e`
if and only if it is isomorphic to `T.functor` as a vertex of `Fun(X_s, X_t)`. The implication from left to
right is Tau Ceti's `SSet.CoCartesianTransport.exists_isEquivalence`. -/
theorem exists_coCartesianTransport_functor_eq_iff {X S : SSet.{u}} (p : X ⟶ S) [CoCartesianFibration p]
    {s t : S _⦋0⦌} {e : Edge s t} (T : CoCartesianTransport p e)
    (F' : (fiber p s : SSet) ⟶ (fiber p t : SSet)) :
    (∃ T' : CoCartesianTransport p e, T'.functor = F') ↔
      ∃ α : Edge ((SSet.ihomObj₀Equiv _ _).symm T.functor) ((SSet.ihomObj₀Equiv _ _).symm F'),
        α.IsEquivalence := by
  sorry

/-- README §3.2.14: the classification of mapping cylinders over `Δ[1]` (Kerodon, Thm 5.2.4.1, tag 024N). Let
`U : M ⟶ Δ[1]` be a functor of ∞-categories with fibers `M₀`, `M₁` over the vertices `0`, `1`, let `F : C ⟶ D` and
`g : D ⟶ M₁`, and let `h : C × Δ[1] ⟶ M` lie over the projection to `Δ[1]` with `h|_{C × {1}} = g ∘ F`. Since
`ι₁ : C ⟶ C × Δ[1]` is a monomorphism, the square of the README is a categorical pushout square exactly when the map
`(C × Δ[1]) ⊔_{C × {1}} D ⟶ M` induced by `h` and `g` is a categorical equivalence (Kerodon, Prop. 4.5.5.11,
tag 01FF). This holds if and only if `h|_{C × {0}} : C ⟶ M₀` and `g` are categorical equivalences and every edge
`h|_{{c} × Δ[1]}` is `U`-cocartesian; and then `U` is a cocartesian fibration. -/
theorem categoricalEquivalences_pushoutDesc_iff {M C D : SSet.{u}} [Quasicategory M] (U : M ⟶ Δ[1])
    (F : C ⟶ D) (g : D ⟶ (fiber U ((stdSimplex.obj₀Equiv (n := 1)).symm 1) : SSet))
    (h : C ⊗ Δ[1] ⟶ M) (hU : h ≫ U = CartesianMonoidalCategory.snd C Δ[1])
    (w : ι₁ ≫ h = F ≫ g ≫ (fiber U ((stdSimplex.obj₀Equiv (n := 1)).symm 1)).ι) :
    (categoricalEquivalences
        (pushout.desc (f := ι₁) (g := F) h (g ≫ (fiber U ((stdSimplex.obj₀Equiv (n := 1)).symm 1)).ι) w) ↔
      categoricalEquivalences (fiber.lift (ι₀ ≫ h) U ((stdSimplex.obj₀Equiv (n := 1)).symm 0)
          (by rw [Category.assoc, hU, ι₀_snd])) ∧
        categoricalEquivalences g ∧
        ∀ c : C _⦋0⦌,
          (Edge.mk' (yonedaEquiv (CartesianMonoidalCategory.lift (const c) (𝟙 Δ[1]) ≫ h))).IsCoCartesian U) ∧
    (categoricalEquivalences
        (pushout.desc (f := ι₁) (g := F) h (g ≫ (fiber U ((stdSimplex.obj₀Equiv (n := 1)).symm 1)).ι) w) →
      CoCartesianFibration U) := by
  sorry

/-- README §3.2.15, first statement: a cocartesian fibration over `Δ[1]` is the mapping cylinder of its transport
functor (Kerodon, Cor. 5.2.4.2, tag 024P). Let `U : M ⟶ Δ[1]` be a cocartesian fibration of ∞-categories with fibers
`C = M₀` and `D = M₁`, and `T` a covariant transport along the edge `e` of `Δ[1]` from `0` to `1`, which is the
nondegenerate edge, with functor `F = T.functor` and homotopy `h = T.homotopy`. Then the map
`(C × Δ[1]) ⊔_{C × {1}} D ⟶ M` induced by `h` and the inclusion of `D` is a categorical equivalence. -/
theorem categoricalEquivalences_pushoutDesc_coCartesianTransport {M : SSet.{u}} [Quasicategory M]
    (U : M ⟶ Δ[1]) [CoCartesianFibration U]
    {e : Edge ((stdSimplex.obj₀Equiv (n := 1)).symm 0) ((stdSimplex.obj₀Equiv (n := 1)).symm 1)}
    (T : CoCartesianTransport U e) :
    categoricalEquivalences
      (pushout.desc (f := ι₁) (g := T.functor) T.homotopy
        (fiber U ((stdSimplex.obj₀Equiv (n := 1)).symm 1)).ι T.ι₁_homotopy) := by
  sorry

/-! ## Layer 5: Marked simplicial sets and the cocartesian and cartesian model structures -/

/-- README §5.1.7: the natural marking of a morphism of simplicial sets, with the cocartesian edges
marked. -/
def naturalMarking {X S : SSet.{u}} (p : X ⟶ S) : MarkedSSet.{u} :=
  MarkedSSet.ofEdges X {e | (Edge.mk' e).IsCoCartesian p}

/-- README §5.2.2, sanity check: the generator `lastEdgeHornι 0` lies in the saturated class, which holds
because generators do. The handedness is in the generator itself: its underlying map is `Λ[1, 1].ι`
(`MarkedSSet.lastEdgeHornι_hom`), and `Λ[1, 1]` is the vertex `1` of `Δ[1]` (`SSet.horn.isIso_ι_one`). -/
theorem markedAnodyneExtensions_lastEdgeHornι_zero :
    MarkedSSet.markedAnodyneExtensions (MarkedSSet.lastEdgeHornι.{u} 0) := by
  sorry

open HomotopicalAlgebra in
/-- README §5.3.1 (a) and §5.3.2 (Nguyen, Thm 4.29; HTT, Prop. 3.1.3.7): for a simplicial set `S` there is a
model structure on marked simplicial sets over `S^♯` whose cofibrations are the morphisms with monomorphic
underlying map and whose fibrant objects are the `X^♮ ⟶ S^♯` for `X ⟶ S` a cocartesian fibration, that is the
objects whose underlying map is a cocartesian fibration and whose marked edges are exactly its cocartesian
edges. -/
theorem exists_coCartesianModelCategory (S : SSet.{u}) :
    ∃ M : ModelCategory (Over (MarkedSSet.sharp.obj S)),
      @cofibrations _ _ M.categoryWithCofibrations =
        (fun _ _ f ↦ Mono (MarkedSSet.forget.map f.left)) ∧
      ∀ X : Over (MarkedSSet.sharp.obj S), @IsFibrant _ _ M.categoryWithFibrations _ X ↔
        CoCartesianFibration (MarkedSSet.forget.map X.hom) ∧
          ∀ e : X.left.toSSet _⦋1⦌, e ∈ X.left.marked ↔
            (Edge.mk' e).IsCoCartesian (MarkedSSet.forget.map X.hom) := by
  sorry

open HomotopicalAlgebra in
/-- README §5.3.1 (a), §5.3.2 and §5.2.7 (b), cartesian form (HTT, Prop. 3.1.3.7, Prop. 3.1.1.6): the cartesian
model structure over `S^♯` has the morphisms with monomorphic underlying map as cofibrations, and its fibrant
objects are the `X^♮ ⟶ S^♯` for `X ⟶ S` a cartesian fibration, with the cartesian edges marked; equivalently
the objects whose structure map has the right lifting property against Tau Ceti's
`MarkedSSet.markedAnodyneExtensions`, which are the marked right anodyne extensions. -/
theorem exists_cartesianModelCategory (S : SSet.{u}) :
    ∃ M : ModelCategory (Over (MarkedSSet.sharp.obj S)),
      @cofibrations _ _ M.categoryWithCofibrations =
        (fun _ _ f ↦ Mono (MarkedSSet.forget.map f.left)) ∧
      ∀ X : Over (MarkedSSet.sharp.obj S),
        (@IsFibrant _ _ M.categoryWithFibrations _ X ↔
          CartesianFibration (MarkedSSet.forget.map X.hom) ∧
            ∀ e : X.left.toSSet _⦋1⦌, e ∈ X.left.marked ↔
              (Edge.mk' e).IsCartesian (MarkedSSet.forget.map X.hom)) ∧
        (@IsFibrant _ _ M.categoryWithFibrations _ X ↔
          (MarkedSSet.markedAnodyneExtensions).rlp X.hom) := by
  sorry

open HomotopicalAlgebra in
/-- README §5.3.1 (a), (b), cartesian form, with §5.2.7 (b) (Nguyen, Thm 4.29; HTT, Prop. 3.1.1.6): for
every marked simplicial set `B⁺` the cartesian model structure on marked simplicial sets over `B⁺` has the
morphisms with monomorphic underlying map as cofibrations, and its fibrant objects are the marked right
fibrations `X⁺ ⟶ B⁺`, that is the objects whose structure map has the right lifting property against Tau
Ceti's `MarkedSSet.markedAnodyneExtensions`. -/
theorem exists_cartesianModelCategory_of_marked (B : MarkedSSet.{u}) :
    ∃ M : ModelCategory (Over B),
      @cofibrations _ _ M.categoryWithCofibrations =
        (fun _ _ f ↦ Mono (MarkedSSet.forget.map f.left)) ∧
      ∀ X : Over B, @IsFibrant _ _ M.categoryWithFibrations _ X ↔
        (MarkedSSet.markedAnodyneExtensions).rlp X.hom := by
  sorry

/-! ## Layer 6: Exponentiability, base change and extension -/

/-- README §6.3.1 (Kerodon, Prop. 5.6.7.2, tag 029E; Cisinski–Nguyen, Cor. 2.5): a cocartesian fibration over
`K` extends along a monomorphism `i : K ⟶ L` which is a categorical equivalence: it is the pullback along `i` of
a cocartesian fibration over `L`. The smallness clause is
`exists_isPullback_coCartesianFibration_of_categoricalEquivalence_of_hasCardinalLT`. -/
theorem exists_isPullback_coCartesianFibration_of_categoricalEquivalence {K L X : SSet.{u}} (i : K ⟶ L)
    [Mono i] (hi : categoricalEquivalences i) (p : X ⟶ K) [CoCartesianFibration p] :
    ∃ (Y : SSet.{u}) (q : Y ⟶ L) (j : X ⟶ Y), CoCartesianFibration q ∧ IsPullback j p q i := by
  sorry

/-- README §6.3.1, smallness clause (Cisinski–Nguyen, Cor. 2.5 with Rem. 3.6): for an uncountable regular cardinal `κ`,
if the pullbacks of `p` to simplices are `κ`-small, the extension `q` can be chosen with the same property.
`κ`-small means `HasCardinalLT` on nondegenerate simplices (Part InfinityCategoryFoundations, README §14.1.1). -/
theorem exists_isPullback_coCartesianFibration_of_categoricalEquivalence_of_hasCardinalLT
    {K L X : SSet.{u}} (i : K ⟶ L) [Mono i] (hi : categoricalEquivalences i) (p : X ⟶ K)
    [CoCartesianFibration p] (κ : Cardinal.{w}) (hκ : Cardinal.aleph0 < κ) (hκr : κ.IsRegular)
    (hp : ∀ (n : ℕ) (σ : Δ[n] ⟶ K) ⦃X' : SSet.{u}⦄ (t : X' ⟶ X) (p' : X' ⟶ Δ[n]),
      IsPullback t p' p σ → HasCardinalLT X'.N κ) :
    ∃ (Y : SSet.{u}) (q : Y ⟶ L) (j : X ⟶ Y), CoCartesianFibration q ∧ IsPullback j p q i ∧
      ∀ (n : ℕ) (σ : Δ[n] ⟶ L) ⦃Y' : SSet.{u}⦄ (t : Y' ⟶ Y) (q' : Y' ⟶ Δ[n]),
        IsPullback t q' q σ → HasCardinalLT Y'.N κ := by
  sorry

/-- README §6.3.2: every cocartesian fibration is a pullback of a cocartesian fibration of ∞-categories
along an inner anodyne map, which is a left fibration if the given one is (Kerodon, Cor. 5.6.7.3, tag 029F;
Rem. 5.6.7.4, tag 02LR). -/
theorem exists_isPullback_coCartesianFibration_of_quasicategory {E₀ C₀ : SSet.{u}} (U₀ : E₀ ⟶ C₀)
    [CoCartesianFibration U₀] :
    ∃ (E C : SSet.{u}) (U : E ⟶ C) (F : C₀ ⟶ C) (G : E₀ ⟶ E),
      Quasicategory C ∧ CoCartesianFibration U ∧ innerAnodyneExtensions F ∧ IsPullback G U₀ U F ∧
        (LeftFibration U₀ → LeftFibration U) := by
  sorry

/-- README §6.3.3 (Kerodon, Cor. 5.6.7.5, tag 029G; HTT, Prop. 3.3.1.7): a cocartesian fibration of
simplicial sets is an isofibration of simplicial sets. -/
theorem isofibrations_of_coCartesianFibration {E C : SSet.{u}} (U : E ⟶ C) [CoCartesianFibration U] :
    isofibrations U := by
  sorry

/-- README §6.3.4 (Kerodon, Cor. 5.6.7.6, tag 029H): a cocartesian fibration `U : E ⟶ C` of simplicial sets is
exponentiable. For maps `g : C′ ⟶ C` and a categorical equivalence `f : C″ ⟶ C′`, the map induced by `f` from
the pullback of `U` along `f ≫ g` to its pullback along `g` is a categorical equivalence. -/
theorem categoricalEquivalences_of_isPullback_coCartesianFibration {E C C' C'' E' E'' : SSet.{u}}
    (U : E ⟶ C) [CoCartesianFibration U] (g : C' ⟶ C) (f : C'' ⟶ C') (hf : categoricalEquivalences f)
    {t' : E' ⟶ E} {U' : E' ⟶ C'} (h' : IsPullback t' U' U g) {t'' : E'' ⟶ E'} {U'' : E'' ⟶ C''}
    (h'' : IsPullback t'' U'' U' f) : categoricalEquivalences t'' := by
  sorry

/-- README §6.3.5 (Kerodon, Cor. 5.6.7.8, tag 029K), first clause: a morphism over `C` between cocartesian
fibrations of simplicial sets is an equivalence of inner fibrations over `C` if and only if it is a categorical
equivalence. The second clause is `isCoCartesian_map_of_categoricalEquivalences`; the last, on cocartesian
equivalences over `C^♯`, is not stated. -/
theorem isEquivalenceOverBase_iff_categoricalEquivalences {C D E : SSet.{u}} (V : D ⟶ C) (U : E ⟶ C)
    [CoCartesianFibration V] [CoCartesianFibration U] (F : D ⟶ E) (hF : F ≫ U = V) :
    IsEquivalenceOverBase V U F hF ↔ categoricalEquivalences F := by
  sorry

/-- README §6.3.5 (Kerodon, Cor. 5.6.7.8, tag 029K), second clause: a categorical equivalence `F` over
`C` between cocartesian fibrations of simplicial sets carries `V`-cocartesian edges to `U`-cocartesian edges
and is a categorical equivalence on every fiber. -/
theorem isCoCartesian_map_of_categoricalEquivalences {C D E : SSet.{u}} (V : D ⟶ C) (U : E ⟶ C)
    [CoCartesianFibration V] [CoCartesianFibration U] (F : D ⟶ E) (hF : F ≫ U = V)
    (h : categoricalEquivalences F) :
    (∀ ⦃x y : D _⦋0⦌⦄ (e : Edge x y), e.IsCoCartesian V → (e.map F).IsCoCartesian U) ∧
      ∀ c : C _⦋0⦌, categoricalEquivalences (fiber.map F hF c) := by
  sorry

/-- Part InfinityCategoryFoundations, README §14.2.1 (Kerodon, Def. 4.9.5.1, tag 03SJ), copied from that Part's
prototype: essentially `κ`-small simplicial sets, for an uncountable cardinal `κ`. -/
def IsEssentiallyCardinalSmall (C : SSet.{u}) (κ : Cardinal.{w}) : Prop :=
  Cardinal.aleph0 < κ ∧ ∃ (D : SSet.{u}) (_ : SSet.Quasicategory D) (f : C ⟶ D),
    categoricalEquivalences f ∧ HasCardinalLT D.N κ

/-- README §6.3.6 (Kerodon, Cor. 5.6.7.7, tag 03TX): for an uncountable regular cardinal `κ` and a cocartesian
fibration `U : E ⟶ C` of simplicial sets with `C` essentially `κ`-small, `E` is essentially `κ`-small if and
only if every fiber of `U` is. -/
theorem isEssentiallyCardinalSmall_iff_forall_fiber {E C : SSet.{u}} (U : E ⟶ C) [CoCartesianFibration U]
    (κ : Cardinal.{w}) (hκ : Cardinal.aleph0 < κ) (hκr : κ.IsRegular)
    (hC : IsEssentiallyCardinalSmall C κ) :
    IsEssentiallyCardinalSmall E κ ↔ ∀ c : C _⦋0⦌, IsEssentiallyCardinalSmall (fiber U c : SSet) κ := by
  sorry

/-- README §6.3.7, second clause (Cisinski–Nguyen, Prop. 2.7): let `i : K ⟶ L` be a monomorphism which is a
categorical equivalence and `p : X ⟶ L`, `q : Y ⟶ L` cocartesian fibrations, with pullbacks `p₀ : X₀ ⟶ K` and
`q₀ : Y₀ ⟶ K` along `i`. Every morphism `f₀ : X₀ ⟶ Y₀` over `K` which carries `p₀`-cocartesian edges to
`q₀`-cocartesian edges extends to a morphism `f : X ⟶ Y` over `L` which carries `p`-cocartesian edges to
`q`-cocartesian edges. The first clause, on marked left anodyne maps, is not stated. -/
theorem exists_extension_of_categoricalEquivalence {K L X Y X₀ Y₀ : SSet.{u}} (i : K ⟶ L) [Mono i]
    (hi : categoricalEquivalences i) (p : X ⟶ L) (q : Y ⟶ L) [CoCartesianFibration p]
    [CoCartesianFibration q] {jX : X₀ ⟶ X} {p₀ : X₀ ⟶ K} (hX : IsPullback jX p₀ p i) {jY : Y₀ ⟶ Y}
    {q₀ : Y₀ ⟶ K} (hY : IsPullback jY q₀ q i) (f₀ : X₀ ⟶ Y₀) (hf₀ : f₀ ≫ q₀ = p₀)
    (hcc : ∀ ⦃x y : X₀ _⦋0⦌⦄ (e : Edge x y), e.IsCoCartesian p₀ → (e.map f₀).IsCoCartesian q₀) :
    ∃ f : X ⟶ Y, f ≫ q = p ∧ jX ≫ f = f₀ ≫ jY ∧
      ∀ ⦃x y : X _⦋0⦌⦄ (e : Edge x y), e.IsCoCartesian p → (e.map f).IsCoCartesian q := by
  sorry

open HomotopicalAlgebra in
/-- README §6.4.2, existence clause (HTT, Prop. 3.1.5.2, in dual form): for a simplicial set `S` there is a
model structure on marked simplicial sets over `S^♯` whose cofibrations are the morphisms with monomorphic
underlying map and whose fibrant objects are the `X^♯ ⟶ S^♯` for `X ⟶ S` a left fibration, that is the objects
whose underlying map is a left fibration and all of whose edges are marked. -/
theorem exists_localizedCoCartesianModelCategory (S : SSet.{u}) :
    ∃ M : ModelCategory (Over (MarkedSSet.sharp.obj S)),
      @cofibrations _ _ M.categoryWithCofibrations =
        (fun _ _ f ↦ Mono (MarkedSSet.forget.map f.left)) ∧
      ∀ X : Over (MarkedSSet.sharp.obj S), @IsFibrant _ _ M.categoryWithFibrations _ X ↔
        LeftFibration (MarkedSSet.forget.map X.hom) ∧ ∀ e : X.left.toSSet _⦋1⦌, e ∈ X.left.marked := by
  sorry

/-! ## Layer 7: Discrete fibrations, parametrized transport, path fibrations and minimal fibrations -/

/-- README §7.4: the oriented fiber product `C ×⃗_D D = C ×_D Fun(Δ[1], D)` of `F : C ⟶ D` with `𝟙 D`, the
pullback of `F` along evaluation at the vertex `0`. -/
noncomputable def orientedFiberProduct {C D : SSet.{u}} (F : C ⟶ D) : SSet.{u} :=
  Limits.pullback F (SSet.evalAt ((stdSimplex.obj₀Equiv (n := 1)).symm 0) D)

/-- README §7.4.9: the projection `π : C ×⃗_D D ⟶ D` to the second factor, evaluation at the vertex `1`. -/
noncomputable def orientedFiberProduct.π {C D : SSet.{u}} (F : C ⟶ D) : orientedFiberProduct F ⟶ D :=
  Limits.pullback.snd F (SSet.evalAt ((stdSimplex.obj₀Equiv (n := 1)).symm 0) D) ≫
    SSet.evalAt ((stdSimplex.obj₀Equiv (n := 1)).symm 1) D

/-- README §7.4.9: the diagonal `δ : C ⟶ C ×⃗_D D`, sending `X` to `(X, id_{F(X)})`. -/
noncomputable def orientedFiberProduct.δ {C D : SSet.{u}} (F : C ⟶ D) : C ⟶ orientedFiberProduct F :=
  Limits.pullback.lift (𝟙 C) (F ≫ SSet.constMaps Δ[1] D)
    (by rw [Category.id_comp, Category.assoc, SSet.constMaps_evalAt, Category.comp_id])

/-- README §7.4.9: the universal property of the oriented fiber product (Kerodon, Thm 5.3.7.8, tag 037Z). For a
functor `F : C ⟶ D` of ∞-categories and a cocartesian fibration `U : E ⟶ D`, precomposition with `δ` is a
trivial Kan fibration `Fun^{CCart}_{/D}(C ×⃗_D D, E) ⟶ Fun_{/D}(C, E)`; the target is `ihomOver U (δ ≫ π)`, and
`δ ≫ π = F`. -/
theorem rlp_monomorphisms_coCartesianFunctors_orientedFiberProduct {C D E : SSet.{u}} [Quasicategory C]
    [Quasicategory D] (F : C ⟶ D) (U : E ⟶ D) [CoCartesianFibration U] :
    (MorphismProperty.monomorphisms SSet.{u}).rlp
      ((coCartesianFunctors (orientedFiberProduct.π F) U).ι ≫
        ihomOver.pre (p := U) (orientedFiberProduct.δ F)) := by
  sorry

/-- Part InfinityCategoryFoundations, README §8.1.1 (Kerodon, Def. 4.5.2.1, tag 0575), copied from that Part's
prototype: `f₀` and `f₁` are isomorphic relative to `A`, that is there is an isomorphism `f₀ ⟶ f₁` of
`Fun(B, C)` whose image in `Fun(A, C)` is a degenerate edge. -/
def IsIsoRel {B C : SSet.{u}} (A : B.Subcomplex) (f₀ f₁ : B ⟶ C) : Prop :=
  ∃ e : SSet.Edge ((SSet.ihomObj₀Equiv B C).symm f₀) ((SSet.ihomObj₀Equiv B C).symm f₁),
    e.IsEquivalence ∧
      (e.map ((MonoidalClosed.pre A.ι).app C)).edge ∈ Set.range (((ihom (A : SSet.{u})).obj C).σ 0)

/-- Part InfinityCategoryFoundations, README §8.1.2 (Kerodon, Def. 4.5.2.4, tag 03T2), copied from that Part's
prototype: minimal ∞-categories. -/
def IsMinimal (C : SSet.{u}) : Prop :=
  ∀ (n : ℕ) (σ₀ σ₁ : Δ[n] ⟶ C), IsIsoRel ∂Δ[n] σ₀ σ₁ → σ₀ = σ₁

/-- README §7.5.1 (Kerodon, Def. 5.3.8.1, tag 05PN; HTT, Def. 2.3.3.1): an inner fibration `U : E ⟶ C` is
minimal when its pullback along every simplex `Δ[n] ⟶ C` is a minimal ∞-category. -/
def IsMinimalInnerFibration {E C : SSet.{u}} (U : E ⟶ C) : Prop :=
  InnerFibration U ∧
    ∀ (n : ℕ) (σ : Δ[n] ⟶ C) ⦃E' : SSet.{u}⦄ (t : E' ⟶ E) (U' : E' ⟶ Δ[n]),
      IsPullback t U' U σ → IsMinimal E'

/-- README §7.5.6: existence of minimal models (Kerodon, Prop. 5.3.8.11, tag 05PY; HTT, Prop. 2.3.3.8). Every
inner fibration `U : E ⟶ C` restricts to a minimal inner fibration on a simplicial subset `E₀ ⊆ E` whose
inclusion is an equivalence of inner fibrations over `C`. The consequence for categorical equivalences after base
change is not stated here; it reads with `categoricalEquivalences` above. -/
theorem exists_isMinimalInnerFibration {E C : SSet.{u}} (U : E ⟶ C) [InnerFibration U] :
    ∃ E₀ : E.Subcomplex, IsMinimalInnerFibration (E₀.ι ≫ U) ∧
      IsEquivalenceOverBase (E₀.ι ≫ U) U E₀.ι rfl := by
  sorry

end TauCetiRoadmap.InfinityCategoryTheory.CartesianFibrations
