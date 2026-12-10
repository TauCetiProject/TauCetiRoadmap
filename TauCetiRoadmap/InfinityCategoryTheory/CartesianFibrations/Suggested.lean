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
public import TauCeti.AlgebraicTopology.SimplicialSet.Marked.MappingSpace
public import TauCeti.AlgebraicTopology.SimplicialSet.WeaklyContractible

/-!
# Cartesian fibrations: suggested signatures

The roadmap is `README.md`; this file is not the roadmap. The README is definitive. The declarations below
are suggested forms for some of its main definitions and headline theorems, stated against Mathlib and Tau
Ceti with `sorry` proofs; they are not an exhaustive checklist, and every label of the README is a target
whether or not it appears here.

Stated here:
* locally cartesian and locally cocartesian edges and fibrations (README §1.3.1, §2.1.1), with a sanity
  check of the definition (cartesian edges are locally cartesian, §1.3.1);
* transitivity of cartesian edges (§1.2.6), detection of cartesian fibrations over simplices (§1.4.4), the
  characterization of right fibrations (§1.4.9), the composition theorem (§1.4.11), the criterion for a locally
  cartesian fibration to be cartesian (§2.1.4);
* the fiberwise equivalence theorem (§2.2.3), equivalences of inner fibrations over a base (§2.3.1), and the
  fiberwise criterion for equivalences (§2.3.10);
* exponentiation (§1.5.4) and existence of covariant transport (§3.1.6);
* the oriented fiber product `C ×⃗_D D` with its projection and diagonal, and its universal property (§7.4.9);
* minimal inner fibrations (§7.5.1), with a copy of the prototype of minimal ∞-categories of Part
  InfinityCategoryFoundations (its README §8.1.1, §8.1.2), and the existence of minimal models (§7.5.6);
* the natural marking (§5.1.7), a sanity check on the library's marked anodyne class (§5.2.2), and the
  reduction of cocartesian fibrations to ∞-categories (§6.3.2).

Not stated, because the notions they need are targets of Part InfinityCategoryFoundations or of this roadmap
and are not in Mathlib or Tau Ceti:
* the morphism-space criterion (§1.2.1) and everything involving homotopy pullback squares or the Kan
  complexes `Hom_C(X, Y, Z)`;
* the comparison of equivalences of inner fibrations with categorical equivalences (§2.3.2): it needs
  categorical equivalences of arbitrary simplicial sets (Part InfinityCategoryFoundations §7.6, tag 01E8);
* the classification of mapping cylinders (§3.3.3): it needs categorical pushout squares (Part
  InfinityCategoryFoundations §8.3);
* the homotopy transport representation (§3.4.2, §7.3.8): it needs `hQCat` and its `hKan`-enrichment;
* the classification of left covering maps (§7.2.2): it needs left covering maps (Part
  InfinityCategoryFoundations §5.7) and the transport representation `hTr` of §3.4.5;
* everything about the homotopy colimit and the weighted nerve of a diagram `C ⥤ SSet` (§4.2 to §4.5):
  the fibration theorem for weighted nerves (§4.3.4, §4.3.6), the taut scaffold (§4.4.4), levelwise
  equivalence and the classification of cocartesian fibrations over `nerve C` (§4.5.1, §4.5.4, §4.5.5), and
  scaffolds being the categorical equivalences (§4.5.2): the homotopy colimit (§4.2.1) and the weighted nerve
  (§4.3.1) are constructions in neither library, and §4.5.2 also needs categorical equivalences of
  simplicial sets (Part InfinityCategoryFoundations §7.6.3, tag 01E8);
* relative exponentials of cartesian fibrations are cartesian fibrations (§6.1.5): it needs the relative
  exponential `Fun(C/B, D)` (Part InfinityCategoryFoundations §8.5, tag 046N), a construction which is in
  neither library;
* the Quillen equivalences between diagrams of spaces and left fibrations (§4.5.8): they need the projective
  model structure on `C ⥤ SSet` and the covariant model structure over `nerve C` (Part
  InfinityCategoryFoundations Layer 9) as terms of `HomotopicalAlgebra.ModelCategory`;
* the marked left anodyne class, the cocartesian and cartesian model structures and all statements about
  their classes (§5.2 to §6.4, except §6.3.1 and §6.3.2): they need the generating set of §5.2.3, the
  functor `μ`, relative mapping objects, and terms of `HomotopicalAlgebra.ModelCategory (Over B)` with stated
  classes;
* the extension of cocartesian fibrations along categorical equivalences (§6.3.1) and the statements about
  isofibrations, exponentiability and categorical equivalences (§6.3.3 to §6.3.5): they need categorical
  equivalences of arbitrary simplicial sets (Part InfinityCategoryFoundations §7.6.3, tag 01E8); the pinned
  `SSet.QCat.IsCategoricalEquivalence` is for ∞-categories only.
-/

@[expose] public section

universe u

namespace TauCetiRoadmap.InfinityCategoryTheory.CartesianFibrations

open CategoryTheory Limits MonoidalCategory MonoidalClosed Simplicial SSet TauCeti

/-! ## Layer 1: Cartesian edges and cartesian fibrations -/

/-- README §1.3.1: an edge is locally `q`-cartesian when, in every pullback of `q` along the edge
`q(e) : Δ[1] ⟶ S`, the edges lying over `e` are cartesian. -/
def IsLocallyCartesian {X S : SSet.{u}} {x y : X _⦋0⦌} (e : Edge x y) (q : X ⟶ S) : Prop :=
  ∀ ⦃X' : SSet.{u}⦄ (t : X' ⟶ X) (q' : X' ⟶ Δ[1]),
    IsPullback t q' q (yonedaEquiv.symm (e.map q).edge) →
      ∀ ⦃x' y' : X' _⦋0⦌⦄ (e' : Edge x' y'), (e'.map t).edge = e.edge → e'.IsCartesian q'

/-- README §1.3.1, dual form. -/
def IsLocallyCoCartesian {X S : SSet.{u}} {x y : X _⦋0⦌} (e : Edge x y) (q : X ⟶ S) : Prop :=
  ∀ ⦃X' : SSet.{u}⦄ (t : X' ⟶ X) (q' : X' ⟶ Δ[1]),
    IsPullback t q' q (yonedaEquiv.symm (e.map q).edge) →
      ∀ ⦃x' y' : X' _⦋0⦌⦄ (e' : Edge x' y'), (e'.map t).edge = e.edge → e'.IsCoCartesian q'

/-- README §1.3.1, sanity check of the definition `IsLocallyCartesian`: cartesian edges are locally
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

/-- README §1.4.4: cartesian fibrations are detected over simplices (Kerodon, Prop. 5.1.4.8, tag 023J). -/
theorem cartesianFibration_iff_forall_simplex {X S : SSet.{u}} (q : X ⟶ S) :
    CartesianFibration q ↔
      ∀ (n : ℕ) (σ : Δ[n] ⟶ S) ⦃X' : SSet.{u}⦄ (t : X' ⟶ X) (q' : X' ⟶ Δ[n]),
        IsPullback t q' q σ → CartesianFibration q' := by
  sorry

/-- README §1.4.9: right fibrations are the cartesian fibrations with Kan fibers (Kerodon, Prop. 5.1.4.15,
tag 01UM). -/
theorem rightFibration_iff_cartesianFibration_and_kanComplex_fiber {X S : SSet.{u}} (q : X ⟶ S) :
    RightFibration q ↔ CartesianFibration q ∧ ∀ s : S _⦋0⦌, KanComplex (fiber q s : SSet) := by
  sorry

/-- README §1.4.11: cartesian edges of a composite of cartesian fibrations (Kerodon, Prop. 5.1.4.14,
tag 01UL). -/
theorem isCartesian_comp_iff_of_cartesianFibration {X Y Z : SSet.{u}} (p : X ⟶ Y) (q : Y ⟶ Z)
    [CartesianFibration p] [CartesianFibration q] {x y : X _⦋0⦌} (e : Edge x y) :
    e.IsCartesian (p ≫ q) ↔ e.IsCartesian p ∧ (e.map p).IsCartesian q := by
  sorry

/-- README §1.5.4: exponentiation (Kerodon, Thm 5.2.1.1, tag 01VG), cocartesian form. -/
theorem coCartesianFibration_ihom_map {X S : SSet.{u}} (p : X ⟶ S) [CoCartesianFibration p]
    (B : SSet.{u}) : CoCartesianFibration ((ihom B).map p) := by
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

/-- README §3.1.6: existence of covariant transport (Kerodon, Prop. 5.2.2.8, tag 01VS). -/
theorem nonempty_coCartesianTransport {X S : SSet.{u}} (p : X ⟶ S) [CoCartesianFibration p]
    {s t : S _⦋0⦌} (e : Edge s t) : Nonempty (CoCartesianTransport p e) := by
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

/-! ## Layer 6: Exponentiability, base change and extension -/

/-- README §6.3.2: every cocartesian fibration is a pullback of a cocartesian fibration of ∞-categories
along an inner anodyne map (Kerodon, Cor. 5.6.7.3, tag 029F). -/
theorem exists_isPullback_coCartesianFibration_of_quasicategory {E₀ C₀ : SSet.{u}} (U₀ : E₀ ⟶ C₀)
    [CoCartesianFibration U₀] :
    ∃ (E C : SSet.{u}) (U : E ⟶ C) (F : C₀ ⟶ C) (G : E₀ ⟶ E),
      Quasicategory C ∧ CoCartesianFibration U ∧ innerAnodyneExtensions F ∧ IsPullback G U₀ U F := by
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
change is not stated, for want of categorical equivalences of simplicial sets in the libraries. -/
theorem exists_isMinimalInnerFibration {E C : SSet.{u}} (U : E ⟶ C) [InnerFibration U] :
    ∃ E₀ : E.Subcomplex, IsMinimalInnerFibration (E₀.ι ≫ U) ∧
      IsEquivalenceOverBase (E₀.ι ≫ U) U E₀.ι rfl := by
  sorry

end TauCetiRoadmap.InfinityCategoryTheory.CartesianFibrations
