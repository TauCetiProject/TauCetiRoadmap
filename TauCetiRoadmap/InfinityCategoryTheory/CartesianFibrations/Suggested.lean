/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib
public import TauCeti.AlgebraicTopology.Quasicategory.Cartesian.Basic
public import TauCeti.AlgebraicTopology.Quasicategory.CoCartesian.Basic
public import TauCeti.AlgebraicTopology.Quasicategory.CategoricalEquivalence
public import TauCeti.AlgebraicTopology.Quasicategory.CategoricalFibration
public import TauCeti.AlgebraicTopology.Quasicategory.Core
public import TauCeti.AlgebraicTopology.SimplicialSet.AnodyneExtensions.LeftRight.Basic
public import TauCeti.AlgebraicTopology.SimplicialSet.Fiber
public import TauCeti.AlgebraicTopology.SimplicialSet.InternalHom.Basic
public import TauCeti.AlgebraicTopology.SimplicialSet.Marked.Anodyne
public import TauCeti.AlgebraicTopology.SimplicialSet.Marked.MappingSpace

/-!
# Cartesian fibrations: suggested signatures

The roadmap is `README.md`; this file is not the roadmap. The README is definitive. The declarations below
are suggested forms for some of its main definitions and headline theorems, stated against Mathlib and Tau
Ceti with `sorry` proofs; they are not an exhaustive checklist, and every label of the README is a target
whether or not it appears here.

Stated here:
* locally cartesian and locally cocartesian edges and fibrations (README §1.3.1, §1.5.1);
* transitivity of cartesian edges (§1.2.6), detection of cartesian fibrations over simplices (§1.4.4), the
  characterization of right fibrations (§1.4.9), the composition theorem (§1.4.11), the criterion for a locally
  cartesian fibration to be cartesian (§1.5.4);
* the fiberwise equivalence theorem (§1.6.3), equivalences of inner fibrations over a base (§1.7.1) and the
  fiberwise criterion for them (§1.7.10);
* exponentiation (§2.1.4) and existence of covariant transport (§2.2.6);
* the homotopy colimit, the weighted nerve and the taut scaffold as data (§3.2.1, §3.3.1, §3.4.4), and the
  fibration theorem for weighted nerves (§3.3.4, §3.3.6);
* the natural marking (§4.1.7), a sanity check on the library's marked anodyne class (§4.2.2), and the
  reduction of cocartesian fibrations to ∞-categories (§4.7.2).

Not stated, because the notions they need are targets of Part InfinityCategoryFoundations or of this roadmap
and are not in Mathlib or Tau Ceti:
* the morphism-space criterion (§1.2.1) and everything involving homotopy pullback squares or the Kan
  complexes `Hom_C(X, Y, Z)`;
* the comparison of equivalences of inner fibrations with categorical equivalences (§1.7.2): it needs
  categorical equivalences of arbitrary simplicial sets (Part InfinityCategoryFoundations §9.1, tag 01E8);
* the classification of mapping cylinders (§2.4.3): it needs categorical pushout squares (Part
  InfinityCategoryFoundations §10.5);
* the homotopy transport representation (§2.5.2, §2.8.8): it needs `hQCat` and its `hKan`-enrichment;
* the classification of left covering maps (§2.7.2): it needs left covering maps (Part
  InfinityCategoryFoundations §6.3) and the transport representation `hTr` of §2.5.5;
* scaffolds and the classification theorem (§3.5.2, §3.5.5), relative exponentials (§3.6), oriented fiber
  products (§3.7), minimal fibrations (§3.8);
* the Quillen equivalences between diagrams of spaces and left fibrations (§3.5.8): they need the projective
  model structure on `C ⥤ SSet` and the covariant model structure over `nerve C` (Part
  InfinityCategoryFoundations Layer 11) as terms of `HomotopicalAlgebra.ModelCategory`;
* the marked left anodyne class, the cocartesian and cartesian model structures and all statements about
  their classes (§4.2 to §4.8): they need the generating set of §4.2.3, the functor `μ`, relative mapping
  objects, and terms of `HomotopicalAlgebra.ModelCategory (Over B)` with stated classes;
* the statements of Kerodon §5.6.7 about isofibrations, exponentiability and categorical equivalences (§4.7.3
  to §4.7.5).
-/

@[expose] public section

universe u

namespace TauCetiRoadmap.InfinityCategoryTheory.CartesianFibrations

open CategoryTheory Limits MonoidalCategory MonoidalClosed Simplicial SSet TauCeti

/-! ## Layer 1 -/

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

/-- README §1.5.1 (Kerodon, Def. 5.1.5.1, tag 01UX). -/
class LocallyCartesianFibration {X S : SSet.{u}} (q : X ⟶ S) : Prop extends InnerFibration q where
  exists_isLocallyCartesian_lift {y : X _⦋0⦌} {s : S _⦋0⦌} (e : Edge s (q.app _ y)) :
    ∃ (x : X _⦋0⦌) (f : Edge x y), IsLocallyCartesian f q ∧ (f.map q).edge = e.edge

/-- README §1.5.1, dual form. -/
class LocallyCoCartesianFibration {X S : SSet.{u}} (q : X ⟶ S) : Prop extends InnerFibration q where
  exists_isLocallyCoCartesian_lift {x : X _⦋0⦌} {t : S _⦋0⦌} (e : Edge (q.app _ x) t) :
    ∃ (y : X _⦋0⦌) (f : Edge x y), IsLocallyCoCartesian f q ∧ (f.map q).edge = e.edge

/-- README §1.3.1: cartesian edges are locally cartesian (Kerodon, Rem. 5.1.3.3, tag 01U0). -/
theorem isLocallyCartesian_of_isCartesian {X S : SSet.{u}} {x y : X _⦋0⦌} (e : Edge x y) (q : X ⟶ S)
    (h : e.IsCartesian q) : IsLocallyCartesian e q := by
  sorry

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

/-- README §1.5.4: a locally cartesian fibration is cartesian when its locally cartesian edges are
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
  Subcomplex.lift ((fiber U d).ι ≫ F) (by sorry)

/-- README §1.6.3: the fiberwise equivalence theorem (Kerodon, Thm 5.1.6.1, tag 023M). For a commutative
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

/-- README §1.7.1 (Kerodon, Def. 5.1.7.1, tag 0281): a morphism `F` over `E` from `U` to `V` is an equivalence
of inner fibrations over `E` when it has a homotopy inverse `G` over `E`: the composites `F ≫ G` and `G ≫ F`
are isomorphic to the identities as vertices of `Fun_{/E}(C, C)` and `Fun_{/E}(D, D)` (`SSet.ihomOver`). -/
def IsEquivalenceOverBase {C D E : SSet.{u}} (U : C ⟶ E) (V : D ⟶ E) (F : C ⟶ D) (hF : F ≫ V = U) :
    Prop :=
  ∃ (G : D ⟶ C) (hG : G ≫ U = V),
    (∃ e : Edge ((ihomOver.obj₀Equiv (p := U) (f := U)).symm ⟨F ≫ G, by rw [Category.assoc, hG, hF]⟩)
        ((ihomOver.obj₀Equiv (p := U) (f := U)).symm ⟨𝟙 C, Category.id_comp U⟩), e.IsEquivalence) ∧
    ∃ e : Edge ((ihomOver.obj₀Equiv (p := V) (f := V)).symm ⟨G ≫ F, by rw [Category.assoc, hF, hG]⟩)
        ((ihomOver.obj₀Equiv (p := V) (f := V)).symm ⟨𝟙 D, Category.id_comp V⟩), e.IsEquivalence

/-- README §1.7.10: the fiberwise criterion for equivalences of locally cartesian fibrations (Kerodon,
Prop. 5.1.7.15, tag 028B; HTT, Cor. 2.4.4.4). -/
theorem isEquivalenceOverBase_iff {C D E : SSet.{u}} (U : C ⟶ E) (V : D ⟶ E) [LocallyCartesianFibration U]
    [LocallyCartesianFibration V] (F : C ⟶ D) (hF : F ≫ V = U) :
    IsEquivalenceOverBase U V F hF ↔
      (∀ s : E _⦋0⦌, QCat.IsCategoricalEquivalence (X := ⟨(fiber U s : SSet), inferInstance⟩)
        (Y := ⟨(fiber V s : SSet), inferInstance⟩) (ObjectProperty.homMk (fiber.map F hF s))) ∧
      ∀ ⦃x y : C _⦋0⦌⦄ (e : Edge x y), IsLocallyCartesian e U → IsLocallyCartesian (e.map F) V := by
  sorry

/-! ## Layer 2 -/

/-- README §2.1.4: exponentiation (Kerodon, Thm 5.2.1.1, tag 01VG), cocartesian form. -/
theorem coCartesianFibration_ihom_map {X S : SSet.{u}} (p : X ⟶ S) [CoCartesianFibration p]
    (B : SSet.{u}) : CoCartesianFibration ((ihom B).map p) := by
  sorry

/-- README §2.2.6: existence of covariant transport (Kerodon, Prop. 5.2.2.8, tag 01VS). -/
theorem nonempty_coCartesianTransport {X S : SSet.{u}} (p : X ⟶ S) [CoCartesianFibration p]
    {s t : S _⦋0⦌} (e : Edge s t) : Nonempty (CoCartesianTransport p e) := by
  sorry

/-! ## Layer 3 -/

section Nerve

variable {C : Type u} [SmallCategory C]

/-- README §3.2.1: the homotopy colimit of a diagram of simplicial sets (Kerodon, Constr. 5.3.2.1,
tag 035V). -/
def holim (F : C ⥤ SSet.{u}) : SSet.{u} :=
  sorry

/-- README §3.2.1: the projection of the homotopy colimit. -/
def holim.π (F : C ⥤ SSet.{u}) : holim F ⟶ nerve C :=
  sorry

/-- README §3.3.1: the weighted nerve (Kerodon, Def. 5.3.3.1, tag 025X). -/
def weightedNerve (F : C ⥤ SSet.{u}) : SSet.{u} :=
  sorry

/-- README §3.3.1: the projection of the weighted nerve. -/
def weightedNerve.π (F : C ⥤ SSet.{u}) : weightedNerve F ⟶ nerve C :=
  sorry

/-- README §3.4.4: the taut scaffold (Kerodon, Constr. 5.3.4.11, tag 0373). -/
def tautScaffold (F : C ⥤ SSet.{u}) : holim F ⟶ weightedNerve F :=
  sorry

/-- README §3.4.4: the taut scaffold commutes with the projections (Kerodon, Rem. 5.3.4.12, tag 0374). -/
theorem tautScaffold_π (F : C ⥤ SSet.{u}) : tautScaffold F ≫ weightedNerve.π F = holim.π F := by
  sorry

/-- README §3.3.6: the weighted nerve of a diagram of ∞-categories is a cocartesian fibration (Kerodon,
Cor. 5.3.3.16, tag 046Y). -/
theorem coCartesianFibration_weightedNerve_π (F : C ⥤ SSet.{u}) (hF : ∀ c, Quasicategory (F.obj c)) :
    CoCartesianFibration (weightedNerve.π F) := by
  sorry

/-- README §3.3.4: the weighted nerve of a diagram of Kan complexes is a left fibration (Kerodon,
Cor. 5.3.3.19, tag 036N). -/
theorem leftFibration_weightedNerve_π (F : C ⥤ SSet.{u}) (hF : ∀ c, KanComplex (F.obj c)) :
    LeftFibration (weightedNerve.π F) := by
  sorry

end Nerve

/-! ## Layer 4 -/

/-- README §4.1.7: the natural marking of a morphism of simplicial sets, with the cocartesian edges
marked. -/
def naturalMarking {X S : SSet.{u}} (p : X ⟶ S) : MarkedSSet.{u} :=
  MarkedSSet.ofEdges X {e | (Edge.mk' e).IsCoCartesian p}

/-- README §4.2.2, sanity check: the generator `lastEdgeHornι 0` lies in the saturated class, which holds
because generators do. The handedness is in the generator itself: its underlying map is `Λ[1, 1].ι`
(`MarkedSSet.lastEdgeHornι_hom`), and `Λ[1, 1]` is the vertex `1` of `Δ[1]` (`SSet.horn.isIso_ι_one`). -/
theorem markedAnodyneExtensions_lastEdgeHornι_zero :
    MarkedSSet.markedAnodyneExtensions (MarkedSSet.lastEdgeHornι.{u} 0) := by
  sorry

/-- README §4.7.2: every cocartesian fibration is a pullback of a cocartesian fibration of ∞-categories
along an inner anodyne map (Kerodon, Cor. 5.6.7.3, tag 029F). -/
theorem exists_isPullback_coCartesianFibration_of_quasicategory {E₀ C₀ : SSet.{u}} (U₀ : E₀ ⟶ C₀)
    [CoCartesianFibration U₀] :
    ∃ (E C : SSet.{u}) (U : E ⟶ C) (F : C₀ ⟶ C) (G : E₀ ⟶ E),
      Quasicategory C ∧ CoCartesianFibration U ∧ innerAnodyneExtensions F ∧ IsPullback G U₀ U F := by
  sorry

end TauCetiRoadmap.InfinityCategoryTheory.CartesianFibrations
