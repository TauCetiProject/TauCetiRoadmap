module

public import Mathlib.AlgebraicTopology.Quasicategory.Basic
public import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex
public import Mathlib.AlgebraicTopology.SimplicialSet.Op
public import Mathlib.AlgebraicTopology.SimplicialNerve
public import Mathlib.CategoryTheory.Bicategory.Functor.StrictlyUnitary
public import Mathlib.CategoryTheory.Bicategory.LocallyGroupoid
public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.HasPullback
public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.Defs
public import TauCeti.AlgebraicTopology.Quasicategory.Cartesian.Basic
public import TauCeti.AlgebraicTopology.Quasicategory.CatInfty
public import TauCeti.AlgebraicTopology.Quasicategory.CoCartesian.Basic
public import TauCeti.AlgebraicTopology.SimplicialSet.AnodyneExtensions.LeftRight.Basic

/-!
# Straightening and the classification of fibrations: suggested forms

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md` in this folder;
the declarations below are suggested forms for some of its main definitions and headline theorems, stated against
Mathlib and Tau Ceti. Labels such as §3.2.2 refer to the README. The file has not been compiled.

The definitions `QC`, `QCObj`, `QCObj.proj`, `duskinNerve`, `universalCoCartesian`, `Tw` and `opposition` are
stated with `sorry` bodies: their constructions are targets of the README (§2.3.1, §2.5.3, Part
InfinityCategoryFoundations §8.0, §4.3.1, §5.1.2, §5.2.6). `QC` is Kerodon's `N^hc(QCat)`, which is isomorphic to
Tau Ceti's `SSet.catInfty` by an isomorphism sending `C` to `Cᵒᵖ` (§2.0.1); it is not `SSet.catInfty` itself.

Not stated, because the notions needed do not exist at the pins:
* thin 2-simplices, ∞-bicategories, interior fibrations, the pith and all of Layer 1 beyond the Duskin nerve
  (they need the restriction of a horn `Λ[n, i] ⟶ X` to a 2-dimensional face, and cartesian edges of morphisms
  that are not inner fibrations);
* the homotopy coherent nerve in Kerodon's orientation and the conjugate of a simplicial category (Part
  InfinityCategoryFoundations §1.0), hence the definitions of `QC`, `𝐐𝐂`, `QC_Obj` as stated in the README;
* equivalences of cocartesian fibrations over a base and essential smallness of a fibration (Part
  CartesianFibrations §1.7, Part InfinityCategoryFoundations §15.8), hence the universality theorem (§3.9.7),
  covariant and contravariant transport representations (§3.5.1, §5.3.1) and the classification theorems (§3.9.8,
  §4.6.4, §5.3.3);
* the functor ∞-category `Fun(C, QC)` with its isomorphisms, hence `σ ∘ σ ≅ id` and `σ|_𝒮 ≅ id` (§5.2.8, §5.2.10);
* marked simplicial sets over a marked base with the cocartesian model structure as a term (Part
  CartesianFibrations Layer 4), hence the morphism classifiers, univalence and directed univalence (§4.4 to §4.7);
* the equivalence `𝒬 ≃ QC` (§4.9.3): Tau Ceti's categorical equivalences are stated for objects of `SSet.QCat` in
  a fixed universe and both sides are large.
-/

public section

open CategoryTheory Simplicial Opposite

universe u

namespace TauCetiRoadmap.InfinityCategoryTheory.Straightening

/-! ## Layer 1 -/

/-- The Duskin nerve of a bicategory (Kerodon, Constr. 2.3.1.1, tag 009U; Part InfinityCategoryFoundations
§8.0). Its `n`-simplices are the strictly unitary lax functors `LocallyDiscrete (Fin (n + 1)) ⥤ B`. -/
noncomputable def duskinNerve (B : Type u) [Bicategory.{u, u} B] : SSet.{u} := sorry

/-- Duskin's theorem (Kerodon, Thm 2.3.2.1, tag 00AC). -/
theorem duskinNerve_quasicategory_iff (B : Type u) [Bicategory.{u, u} B] :
    SSet.Quasicategory (duskinNerve B) ↔ Bicategory.IsLocallyGroupoid B := by
  sorry

/-! ## Layer 2 -/

/-- The ∞-category of ∞-categories `QC = N^hc(QCat)` in Kerodon's orientation (§2.3.1). -/
noncomputable def QC : SSet.{u + 1} := sorry

/-- §2.3.1 (Kerodon, Prop. 5.5.3.3, tag 020B). -/
instance : SSet.Quasicategory QC.{u} := sorry

/-- `QC_Obj`, the pith of the coslice of `𝐐𝐂` under `Δ[0]` (§2.5.3). -/
noncomputable def QCObj : SSet.{u + 1} := sorry

/-- The projection `V : QC_Obj → QC` (§2.5.4). -/
noncomputable def QCObj.proj : QCObj.{u} ⟶ QC.{u} := sorry

/-- §2.5.4 (Kerodon, Prop. 5.5.5.11, tag 0213). -/
instance : SSet.CoCartesianFibration QCObj.proj.{u} := sorry

/-! ## Layer 3 -/

/-- The simplicial set of elements `∫_C F = C ×_QC QC_Obj` (§3.2.1; Kerodon, Def. 5.6.2.1, tag 026J). -/
noncomputable def elements {C : SSet.{u + 1}} (F : C ⟶ QC.{u}) : SSet.{u + 1} :=
  Limits.pullback F QCObj.proj

/-- The projection `∫_C F → C`. -/
noncomputable def elements.proj {C : SSet.{u + 1}} (F : C ⟶ QC.{u}) : elements F ⟶ C :=
  Limits.pullback.fst F QCObj.proj

/-- §3.2.2 (Kerodon, Prop. 5.6.2.2, tag 026K). -/
instance elements.proj_coCartesianFibration {C : SSet.{u + 1}} (F : C ⟶ QC.{u}) :
    SSet.CoCartesianFibration (elements.proj F) := sorry

/-! ## Layer 4 -/

/-- A map has small fibers if the fibers over simplices are `u`-small (§4.1.1). -/
def HasSmallFibers {X A : SSet.{u + 1}} (p : X ⟶ A) : Prop :=
  ∀ (n : ℕ) (σ : A.obj (op (SimplexCategory.mk n))),
    Small.{u} {x : X.obj (op (SimplexCategory.mk n)) // p.app (op (SimplexCategory.mk n)) x = σ}

/-- The simplicial set `𝒬` of small cocartesian fibrations (§4.3.1; Cisinski–Nguyen, Def. 3.3). -/
noncomputable def universalCoCartesian : SSet.{u + 1} := sorry

/-- The total space `𝒬_•`. -/
noncomputable def universalCoCartesianTotal : SSet.{u + 1} := sorry

/-- The universal cocartesian fibration `q_univ : 𝒬_• → 𝒬`. -/
noncomputable def universalCoCartesian.proj :
    universalCoCartesianTotal.{u} ⟶ universalCoCartesian.{u} := sorry

/-- §4.3.2 (Cisinski–Nguyen, Prop. 3.5). -/
instance : SSet.CoCartesianFibration universalCoCartesian.proj.{u} := sorry

/-- §4.3.2. -/
theorem universalCoCartesian.proj_hasSmallFibers : HasSmallFibers universalCoCartesian.proj.{u} := by
  sorry

/-- §4.3.3 (Cisinski–Nguyen, Thm 3.8). -/
instance : SSet.Quasicategory universalCoCartesian.{u} := sorry

/-- §4.3.2: every cocartesian fibration with small fibers is a pullback of `q_univ`. -/
theorem exists_isPullback_universalCoCartesian {X A : SSet.{u + 1}} (p : X ⟶ A)
    [SSet.CoCartesianFibration p] (hp : HasSmallFibers p) :
    ∃ (F : A ⟶ universalCoCartesian.{u}) (t : X ⟶ universalCoCartesianTotal.{u}),
      IsPullback t p universalCoCartesian.proj F := by
  sorry

/-! ## Layer 5 -/

/-- The simplicial set of twisted arrows (§5.1.2; Kerodon, Constr. 8.1.1.1): `n`-simplices of `Tw C` are
`(2n+1)`-simplices of `C`. -/
noncomputable def Tw : SSet.{u} ⥤ SSet.{u} := sorry

/-- §5.1.3: the projection `λ₋ : Tw(C) → Cᵒᵖ`. -/
noncomputable def Tw.lamMinus (C : SSet.{u}) : Tw.obj C ⟶ C.op := sorry

/-- §5.1.3: the projection `λ₊ : Tw(C) → C`. -/
noncomputable def Tw.lamPlus (C : SSet.{u}) : Tw.obj C ⟶ C := sorry

/-- §5.1.10 (Kerodon, Cor. 8.1.1.12, tag 03JR). -/
instance (C : SSet.{u}) [SSet.Quasicategory C] : SSet.Quasicategory (Tw.obj C) := sorry

/-- §5.1.12 (Kerodon, Cor. 8.1.1.14, tag 03JS). -/
instance (C : SSet.{u}) [SSet.Quasicategory C] : SSet.CoCartesianFibration (Tw.lamPlus C) := sorry

/-- §5.1.12 (Kerodon, Cor. 8.1.1.14, tag 03JS). -/
instance (C : SSet.{u}) [SSet.Quasicategory C] : SSet.CoCartesianFibration (Tw.lamMinus C) := sorry

/-- §5.1.15 (Kerodon, Cor. 8.1.2.3, tag 048J), in the form: for a Kan complex, `λ₊` is a left fibration. The
statement of the README is that `λ₋` and `λ₊` are trivial Kan fibrations. -/
instance (C : SSet.{u}) [SSet.KanComplex C] : SSet.LeftFibration (Tw.lamPlus C) := sorry

/-- The opposition functor `σ : QC → QC` (§5.2.6; Kerodon, Constr. 8.6.7.6, tag 04FE). -/
noncomputable def opposition : QC.{u} ⟶ QC.{u} := sorry

end TauCetiRoadmap.InfinityCategoryTheory.Straightening
