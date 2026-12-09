module

public import Mathlib.AlgebraicTopology.Quasicategory.Basic
public import Mathlib.AlgebraicTopology.SimplicialSet.Horn
public import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex
public import Mathlib.AlgebraicTopology.SimplicialSet.Op
public import Mathlib.AlgebraicTopology.SimplicialNerve
public import Mathlib.CategoryTheory.Bicategory.LocallyGroupoid
public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.HasPullback
public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.Defs
public import Mathlib.CategoryTheory.MorphismProperty.LiftingProperty
public import TauCeti.AlgebraicTopology.Quasicategory.Cartesian.Basic
public import TauCeti.AlgebraicTopology.Quasicategory.CoCartesian.Basic
public import TauCeti.AlgebraicTopology.Quasicategory.Core
public import TauCeti.AlgebraicTopology.SimplicialSet.AnodyneExtensions.LeftRight.Basic
public import TauCeti.AlgebraicTopology.SimplicialSet.InternalHom.Basic

/-!
# Straightening and the classification of fibrations: suggested forms

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md` in this folder;
the declarations below are suggested forms for some of its main definitions and headline theorems, stated against
Mathlib and Tau Ceti. Labels such as §3.2.2 refer to the README. Every proof is `sorry`.

The definitions `QC` (§2.3.1), `spaces` (Part InfinityCategoryFoundations §1.1), `spaces.ι` (§2.3.4), `QCObj`
(§2.5.3), `QCObj.proj` (§2.5.4), `duskinNerve` (Part InfinityCategoryFoundations §8.0), `universalCoCartesian`,
`universalCoCartesianTotal` and `universalCoCartesian.proj` (§4.3.1), `transportWitnesses` (§3.8.1), `Tw` (§5.1.2),
`Tw.lamMinus` and `Tw.lamPlus` (§5.1.3) and `opposition` (§5.2.6) are stated with `sorry` bodies: their
constructions are targets of the README or of its suppliers. `QC` is Kerodon's `N^hc(QCat)`, which is isomorphic to
Tau Ceti's `SSet.catInfty` by an isomorphism sending `C` to `Cᵒᵖ` (§2.0.1); it is not `SSet.catInfty` itself.
Likewise `spaces` is Kerodon's `𝒮`, not Tau Ceti's `SSet.spaces`.

Thin 2-simplices (Part InfinityCategoryFoundations §8.0), ∞-bicategories (§1.1.1) and the pith (§1.5.1) are
prototyped here, with the Layer 1 headlines §1.5.4 and §1.8.4. Equivalences of inner fibrations over a base (Part
CartesianFibrations §1.7.1) are the same declaration as in the suggested file of Part CartesianFibrations; with them
the file states covariant and contravariant transport representations (§3.5.1, §5.3.1), the contractibility of the
space of transport witnesses (§3.9.3), the universality theorem and the classification of left and of cartesian
fibrations (§3.9.7, §3.9.8, §5.3.3), the last three as existence and uniqueness up to isomorphism of transport
representations, and the comparison `𝒬 ≃ QC` compatible with the universal fibrations (§4.9.3). In these statements
small fibers (§4.1.1) replace essential smallness, and the base lies in `SSet.{u + 1}`.

Not stated, because a carrier is absent from both Mathlib and Tau Ceti at the pins:
* the homotopy coherent nerve in Kerodon's orientation and the conjugate of a simplicial category (Part
  InfinityCategoryFoundations §1.0), which is why `QC`, `spaces` and `QCObj` have `sorry` bodies; this blocks the
  coslice comparison (§2.1.9), the fibers of `V` and its enriched homotopy transport (§2.5.4, §2.5.7),
  rectification, Grothendieck's theorem and corepresentable functors (§3.9.10, §3.9.12, §3.9.14), and the
  properties of `σ` (§5.2.7, §5.2.8, §5.2.10), all of which refer to the ∞-category that a vertex of `QC` is;
* the morphism `μ` of `Hom_C(X, Z)` that a 2-simplex of `SimplicialNerve C` determines (Part
  InfinityCategoryFoundations §1.0; Kerodon, Ex. 2.4.3.10, tag 00KX), which blocks the characterization of thin
  2-simplices of a homotopy coherent nerve (§1.8.6);
* the cocartesian model structure over a marked base as a term (Part CartesianFibrations Layer 4), on which the
  morphism classifiers of §4.4 rest, which blocks univalence (§4.6.2), directed univalence (§4.7.4) and the
  Grothendieck construction on homotopy categories (§4.7.1 to §4.7.3).
-/

@[expose] public section

open CategoryTheory Simplicial Opposite

universe u v

namespace TauCetiRoadmap.InfinityCategoryTheory.Straightening

/-! ## Layer 1 -/

/-- The Duskin nerve of a bicategory (Kerodon, Constr. 2.3.1.1, tag 009U; Part InfinityCategoryFoundations
§8.0). Its `n`-simplices are the strictly unitary lax functors `LocallyDiscrete (Fin (n + 1)) ⥤ B`. -/
noncomputable def duskinNerve (B : Type u) [Bicategory.{u, u} B] : SSet.{u} := sorry

/-- Duskin's theorem (Kerodon, Thm 2.3.2.1, tag 00AC), a target of Part InfinityCategoryFoundations §8.0 that
Layer 1 uses; it is stated here as the form of the supplier contract. -/
theorem duskinNerve_quasicategory_iff (B : Type u) [Bicategory.{u, u} B] :
    SSet.Quasicategory (duskinNerve B) ↔ Bicategory.IsLocallyGroupoid B := by
  sorry

/-- A 2-simplex `σ` of `X` is thin (Part InfinityCategoryFoundations §8.0; Kerodon, Def. 2.3.2.3, tag 00AD): for
`n ≥ 3` and `0 < i < n`, every map `Λ[n, i] ⟶ X` carrying the 2-simplex `{i - 1 < i < i + 1}` of the horn to `σ`
extends to `Δ[n]`. Here `n = m + 3` and `k = i - 1`. -/
def IsThin {X : SSet.{u}} (σ : X _⦋2⦌) : Prop :=
  ∀ ⦃m : ℕ⦄ ⦃i : Fin (m + 4)⦄ (h₀ : 0 < i) (hₙ : i < Fin.last (m + 3)) (k : ℕ) (_hk : k + 1 = (i : ℕ))
    (h : k < m + 2) (σ₀ : (Λ[m + 3, i] : SSet.{u}) ⟶ X),
    σ₀.app _ (SSet.horn.primitiveTriangle i h₀ hₙ k h) = σ →
      ∃ τ : Δ[m + 3] ⟶ X, σ₀ = Λ[m + 3, i].ι ≫ τ

/-- ∞-bicategories (§1.1.1; Kerodon, Def. 5.4.1.1, tag 01W9). A 2-simplex is left-degenerate if it is
`X.σ 0 e` and right-degenerate if it is `X.σ 1 e` for an edge `e`. In (3) and (4), `n = m + 3`, and `τ` is the
2-simplex `{0 < 1 < n}`, respectively `{0 < n - 1 < n}`, of the horn. -/
class IsInfinityBicategory (C : SSet.{u}) : Prop where
  /-- (1) Every map `Λ[2, 1] ⟶ C` extends to a thin 2-simplex. -/
  exists_thin_filler (σ₀ : (Λ[2, 1] : SSet.{u}) ⟶ C) :
    ∃ σ : Δ[2] ⟶ C, σ₀ = Λ[2, 1].ι ≫ σ ∧ IsThin (SSet.yonedaEquiv σ)
  /-- (2) Every degenerate 2-simplex is thin. -/
  isThin_σ (j : Fin 2) (e : C _⦋1⦌) : IsThin (C.σ j e)
  /-- (3) Outer horns `Λ[n, 0]` with left-degenerate face `{0 < 1 < n}` can be filled. -/
  fill_left ⦃m : ℕ⦄ (σ₀ : (Λ[m + 3, 0] : SSet.{u}) ⟶ C) (h₁ : (0 : Fin (m + 4)) ≤ 1)
    (h₂ : (1 : Fin (m + 4)) ≤ Fin.last (m + 3)) (τ : (Λ[m + 3, 0] : SSet.{u}) _⦋2⦌)
    (_hτ : τ.1 = SSet.stdSimplex.triangle 0 1 (Fin.last (m + 3)) h₁ h₂) (e : C _⦋1⦌)
    (_he : C.σ 0 e = σ₀.app _ τ) :
    ∃ σ : Δ[m + 3] ⟶ C, σ₀ = Λ[m + 3, 0].ι ≫ σ
  /-- (4) Outer horns `Λ[n, n]` with right-degenerate face `{0 < n - 1 < n}` can be filled. -/
  fill_right ⦃m : ℕ⦄ (σ₀ : (Λ[m + 3, Fin.last (m + 3)] : SSet.{u}) ⟶ C)
    (h₁ : (0 : Fin (m + 4)) ≤ (Fin.last (m + 2)).castSucc)
    (h₂ : (Fin.last (m + 2)).castSucc ≤ Fin.last (m + 3))
    (τ : (Λ[m + 3, Fin.last (m + 3)] : SSet.{u}) _⦋2⦌)
    (_hτ : τ.1 = SSet.stdSimplex.triangle 0 (Fin.last (m + 2)).castSucc (Fin.last (m + 3)) h₁ h₂)
    (e : C _⦋1⦌) (_he : C.σ 1 e = σ₀.app _ τ) :
    ∃ σ : Δ[m + 3] ⟶ C, σ₀ = Λ[m + 3, Fin.last (m + 3)].ι ≫ σ

/-- §1.1.2 (Kerodon, Prop. 5.4.1.2, tag 01WA): every ∞-category is an ∞-bicategory. -/
instance (C : SSet.{u}) [SSet.Quasicategory C] : IsInfinityBicategory C := sorry

/-- §1.1.3 (Kerodon, Prop. 5.4.1.5, tag 01WD): the Duskin nerve of a bicategory is an ∞-bicategory. -/
instance (B : Type u) [Bicategory.{u, u} B] : IsInfinityBicategory (duskinNerve B) := sorry

/-- The pith (§1.5.1; Kerodon, Constr. 5.4.5.1, tag 01XB): the simplices all of whose 2-dimensional faces are
thin. The README defines it for an ∞-bicategory; the condition makes sense for every simplicial set. -/
def pith (C : SSet.{u}) : C.Subcomplex where
  obj n := {x | ∀ f : ⦋2⦌ ⟶ n.unop, IsThin (C.map f.op x)}
  map _ := sorry

/-- §1.5.4 (Kerodon, Prop. 5.4.5.6, tag 01XG): the pith of an ∞-bicategory is an ∞-category. -/
instance (C : SSet.{u}) [IsInfinityBicategory C] : SSet.Quasicategory (pith C : SSet.{u}) := sorry

/-- §1.8.4 (Kerodon, Thm 5.4.8.1, tag 01YL): the homotopy coherent nerve of a simplicial category whose morphism
simplicial sets are ∞-categories is an ∞-bicategory. Mathlib's `SimplicialNerve C` is Kerodon's `N^hc(C^c)`, where
the conjugate `C^c` has morphism simplicial sets `Hom_C(X, Y)ᵒᵖ` (Part InfinityCategoryFoundations §1.0). A
simplicial set is an ∞-category exactly when its opposite is, so `C ↦ C^c` preserves the hypothesis, and this
instance for all such `C` is equivalent to Kerodon's theorem for all such `C`. -/
instance (C : Type u) [Category.{v} C] [SimplicialCategory C] [∀ a b : C, SSet.Quasicategory (a ⟶[SSet] b)] :
    IsInfinityBicategory (SimplicialNerve C) := sorry

/-! ## Layer 2 -/

/-- The ∞-category of ∞-categories `QC = N^hc(QCat)` in Kerodon's orientation (§2.3.1). -/
noncomputable def QC : SSet.{u + 1} := sorry

/-- §2.3.1 (Kerodon, Prop. 5.5.3.3, tag 020B). -/
instance : SSet.Quasicategory QC.{u} := sorry

/-- The ∞-category of spaces `𝒮 = N^hc(Kan)` in Kerodon's orientation (Part InfinityCategoryFoundations §1.1;
Kerodon, Constr. 3.1.6.1, tag 00TZ). It is isomorphic to Tau Ceti's `SSet.spaces` by an isomorphism sending `X` to
`Xᵒᵖ` (§2.0.1); it is not `SSet.spaces` itself. -/
noncomputable def spaces : SSet.{u + 1} := sorry

/-- The inclusion `𝒮 ⊆ QC` of the full subcategory spanned by the Kan complexes (§2.3.4). -/
noncomputable def spaces.ι : spaces.{u} ⟶ QC.{u} := sorry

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

/-- Equivalences of inner fibrations over a base (Part CartesianFibrations §1.7.1; Kerodon, Def. 5.1.7.1, tag
0281), the same declaration as the suggested `IsEquivalenceOverBase` of Part CartesianFibrations: a morphism `F`
over `E` from `U` to `V` is an equivalence over `E` when it has a homotopy inverse `G` over `E`: the composites
`F ≫ G` and `G ≫ F` are isomorphic to the identities as vertices of `Fun_{/E}(C, C)` and `Fun_{/E}(D, D)`
(`SSet.ihomOver`). For cocartesian fibrations `U` and `V` these are the equivalences of cocartesian fibrations over
`E` of §3.5.1. -/
def IsEquivalenceOverBase {C D E : SSet.{u}} (U : C ⟶ E) (V : D ⟶ E) (F : C ⟶ D) (hF : F ≫ V = U) :
    Prop :=
  ∃ (G : D ⟶ C) (hG : G ≫ U = V),
    (∃ e : SSet.Edge ((SSet.ihomOver.obj₀Equiv (p := U) (f := U)).symm ⟨F ≫ G, by rw [Category.assoc, hG, hF]⟩)
        ((SSet.ihomOver.obj₀Equiv (p := U) (f := U)).symm ⟨𝟙 C, Category.id_comp U⟩), e.IsEquivalence) ∧
    ∃ e : SSet.Edge ((SSet.ihomOver.obj₀Equiv (p := V) (f := V)).symm ⟨G ≫ F, by rw [Category.assoc, hF, hG]⟩)
        ((SSet.ihomOver.obj₀Equiv (p := V) (f := V)).symm ⟨𝟙 D, Category.id_comp V⟩), e.IsEquivalence

/-- Covariant transport representations (§3.5.1; Kerodon, Def. 5.6.5.1, tag 028V): `F : C ⟶ QC` is a covariant
transport representation of `U : E ⟶ C` when some `F̃ : E ⟶ QC_Obj` (`Ftilde`) with `F̃ ≫ V = U ≫ F` makes the
induced map `E ⟶ ∫_C F` an equivalence over `C`. Kerodon defines this for a cocartesian fibration `U`; the
condition makes sense for every map. -/
def IsCovariantTransportRepresentation {E C : SSet.{u + 1}} (U : E ⟶ C) (F : C ⟶ QC.{u}) : Prop :=
  ∃ (Ftilde : E ⟶ QCObj.{u}) (w : U ≫ F = Ftilde ≫ QCObj.proj),
    IsEquivalenceOverBase U (elements.proj F) (Limits.pullback.lift U Ftilde w)
      (Limits.pullback.lift_fst U Ftilde w)

/-- A map has small fibers if the fibers over simplices are `u`-small (§4.1.1). In the statements of §3.9 and §5.3
below it replaces Kerodon's essential smallness (Part InfinityCategoryFoundations §15.8, tag 047C), which it
implies; by §4.9.1 every essentially small cocartesian fibration is equivalent over its base to one with small
fibers. -/
def HasSmallFibers {X A : SSet.{u + 1}} (p : X ⟶ A) : Prop :=
  ∀ (n : ℕ) (σ : A.obj (op (SimplexCategory.mk n))),
    Small.{u} {x : X.obj (op (SimplexCategory.mk n)) // p.app (op (SimplexCategory.mk n)) x = σ}

/-- The simplicial set of transport witnesses `TW(E/C)` (§3.8.1; Kerodon, Notation 5.6.8.1, tag 02SA): its
`n`-simplices are the pairs `(F, F̃)` witnessing `F : Δ[n] × C → QC` as a covariant transport representation of
`id × U : Δ[n] × E → Δ[n] × C`. -/
noncomputable def transportWitnesses {E C : SSet.{u + 1}} (U : E ⟶ C) : SSet.{u + 1} := sorry

/-- §3.9.3 (Kerodon, Thm 5.6.8.3, tag 02SC): for a cocartesian fibration with small fibers, `TW(E/C)` is a
contractible Kan complex, in the equivalent form that `TW(E/C) → Δ[0]` is a trivial Kan fibration. -/
theorem transportWitnesses_rlp_monomorphisms {E C : SSet.{u + 1}} (U : E ⟶ C) [SSet.CoCartesianFibration U]
    (hU : HasSmallFibers U) :
    (MorphismProperty.monomorphisms SSet.{u + 1}).rlp (Limits.terminal.from (transportWitnesses U)) := by
  sorry

/-- §3.9.7, existence (Kerodon, Thm 5.6.0.2, tag 028K; Rem. 5.6.0.4, tag 028M): every cocartesian fibration with
small fibers has a covariant transport representation. -/
theorem exists_isCovariantTransportRepresentation {E C : SSet.{u + 1}} (U : E ⟶ C)
    [SSet.CoCartesianFibration U] (hU : HasSmallFibers U) :
    ∃ F : C ⟶ QC.{u}, IsCovariantTransportRepresentation U F := by
  sorry

/-- §3.9.7, uniqueness (Kerodon, Thm 5.6.0.2, tag 028K; Cor. 5.6.5.15, tag 0296): two covariant transport
representations of a cocartesian fibration are isomorphic objects of `Fun(C, QC)`, that is, joined by an
equivalence of `(ihom C).obj QC`. With the existence statement, this is the universality theorem in the form of
Kerodon, Rem. 5.6.0.4, tag 028M: `V : QC_Obj → QC` is universal among cocartesian fibrations with small fibers. -/
theorem IsCovariantTransportRepresentation.exists_isEquivalence {E C : SSet.{u + 1}} (U : E ⟶ C)
    [SSet.CoCartesianFibration U] {F₀ F₁ : C ⟶ QC.{u}} (h₀ : IsCovariantTransportRepresentation U F₀)
    (h₁ : IsCovariantTransportRepresentation U F₁) :
    ∃ e : SSet.Edge ((SSet.ihomObj₀Equiv C QC.{u}).symm F₀) ((SSet.ihomObj₀Equiv C QC.{u}).symm F₁),
      e.IsEquivalence := by
  sorry

/-- §3.9.8, existence (Kerodon, Cor. 5.6.0.6, tag 028T): every left fibration with small fibers has a covariant
transport representation with values in `𝒮`. -/
theorem exists_isCovariantTransportRepresentation_spaces {E C : SSet.{u + 1}} (U : E ⟶ C)
    [SSet.LeftFibration U] (hU : HasSmallFibers U) :
    ∃ F : C ⟶ spaces.{u}, IsCovariantTransportRepresentation U (F ≫ spaces.ι) := by
  sorry

/-- §3.9.8, uniqueness (Kerodon, Cor. 5.6.0.6, tag 028T): two covariant transport representations of a left
fibration with values in `𝒮` are isomorphic objects of `Fun(C, 𝒮)`. -/
theorem IsCovariantTransportRepresentation.exists_isEquivalence_spaces {E C : SSet.{u + 1}} (U : E ⟶ C)
    [SSet.LeftFibration U] {F₀ F₁ : C ⟶ spaces.{u}}
    (h₀ : IsCovariantTransportRepresentation U (F₀ ≫ spaces.ι))
    (h₁ : IsCovariantTransportRepresentation U (F₁ ≫ spaces.ι)) :
    ∃ e : SSet.Edge ((SSet.ihomObj₀Equiv C spaces.{u}).symm F₀) ((SSet.ihomObj₀Equiv C spaces.{u}).symm F₁),
      e.IsEquivalence := by
  sorry

/-! ## Layer 4 -/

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

/-- §4.9.3: there are mutually inverse equivalences of ∞-categories `Ψ : 𝒬 → QC` and `Φ : QC → 𝒬` (Cisinski–Nguyen,
Rem. 8.14, for `𝒬 ≃ QC`), that is, `Φ ≫ Ψ` and `Ψ ≫ Φ` are isomorphic to the identities in `Fun(QC, QC)` and
`Fun(𝒬, 𝒬)`, under which the universal cocartesian fibrations correspond: `Ψ^*QC_Obj` is equivalent to `𝒬_•` over
`𝒬` (`Ψ` is a covariant transport representation of `q_univ`), and `Φ^*𝒬_• ≅ QC_Obj` over `QC`. -/
theorem exists_equivalence_universalCoCartesian_QC :
    ∃ (Ψ : universalCoCartesian.{u} ⟶ QC.{u}) (Φ : QC.{u} ⟶ universalCoCartesian.{u})
      (t : QCObj.{u} ⟶ universalCoCartesianTotal.{u}),
      IsCovariantTransportRepresentation universalCoCartesian.proj Ψ ∧
      IsPullback t QCObj.proj universalCoCartesian.proj Φ ∧
      (∃ e : SSet.Edge ((SSet.ihomObj₀Equiv QC.{u} QC.{u}).symm (Φ ≫ Ψ))
          ((SSet.ihomObj₀Equiv QC.{u} QC.{u}).symm (𝟙 QC.{u})), e.IsEquivalence) ∧
      ∃ e : SSet.Edge ((SSet.ihomObj₀Equiv universalCoCartesian.{u} universalCoCartesian.{u}).symm (Ψ ≫ Φ))
          ((SSet.ihomObj₀Equiv universalCoCartesian.{u} universalCoCartesian.{u}).symm
            (𝟙 universalCoCartesian.{u})), e.IsEquivalence := by
  sorry

/-! ## Layer 5 -/

/-- The simplicial set of twisted arrows (§5.1.2; Kerodon, Constr. 8.1.1.1, tag 03JG): `n`-simplices of `Tw C` are
`(2n+1)`-simplices of `C`. -/
noncomputable def Tw : SSet.{u} ⥤ SSet.{u} := sorry

/-- §5.1.3: the projection `λ₋ : Tw(C) → Cᵒᵖ`. -/
noncomputable def Tw.lamMinus (C : SSet.{u}) : Tw.obj C ⟶ C.op := sorry

/-- §5.1.3: the projection `λ₊ : Tw(C) → C`. -/
noncomputable def Tw.lamPlus (C : SSet.{u}) : Tw.obj C ⟶ C := sorry

/-- §5.1.9 (Kerodon, Prop. 8.1.1.11, tag 03JQ): `(λ₋, λ₊) : Tw(C) → Cᵒᵖ × C` is a left fibration. -/
instance (C : SSet.{u}) [SSet.Quasicategory C] :
    SSet.LeftFibration (Limits.prod.lift (Tw.lamMinus C) (Tw.lamPlus C)) := sorry

/-- §5.1.10 (Kerodon, Cor. 8.1.1.12, tag 03JR). -/
instance (C : SSet.{u}) [SSet.Quasicategory C] : SSet.Quasicategory (Tw.obj C) := sorry

/-- §5.1.12 (Kerodon, Cor. 8.1.1.14, tag 03JS). -/
instance (C : SSet.{u}) [SSet.Quasicategory C] : SSet.CoCartesianFibration (Tw.lamPlus C) := sorry

/-- §5.1.12 (Kerodon, Cor. 8.1.1.14, tag 03JS). -/
instance (C : SSet.{u}) [SSet.Quasicategory C] : SSet.CoCartesianFibration (Tw.lamMinus C) := sorry

/-- §5.1.15 (Kerodon, Cor. 8.1.2.3, tag 048J): for a Kan complex, `λ₊` is a trivial Kan fibration. -/
theorem Tw.lamPlus_rlp_monomorphisms (C : SSet.{u}) [SSet.KanComplex C] :
    (MorphismProperty.monomorphisms SSet.{u}).rlp (Tw.lamPlus C) := by
  sorry

/-- §5.1.15 (Kerodon, Cor. 8.1.2.3, tag 048J): for a Kan complex, `λ₋` is a trivial Kan fibration. -/
theorem Tw.lamMinus_rlp_monomorphisms (C : SSet.{u}) [SSet.KanComplex C] :
    (MorphismProperty.monomorphisms SSet.{u}).rlp (Tw.lamMinus C) := by
  sorry

/-- The opposition functor `σ : QC → QC` (§5.2.6; Kerodon, Constr. 8.6.7.6, tag 04FE). -/
noncomputable def opposition : QC.{u} ⟶ QC.{u} := sorry

/-- Contravariant transport representations (§5.3.1; Kerodon, Def. 8.6.8.1, tag 019V; Rem. 8.6.8.7, tag 05WK):
`F : Cᵒᵖ ⟶ QC` is a contravariant transport representation of `U : E ⟶ C` when `F ≫ σ` is a covariant
transport representation of `Uᵒᵖ : Eᵒᵖ ⟶ Cᵒᵖ`. -/
def IsContravariantTransportRepresentation {E C : SSet.{u + 1}} (U : E ⟶ C) (F : C.op ⟶ QC.{u}) : Prop :=
  IsCovariantTransportRepresentation (SSet.opFunctor.map U) (F ≫ opposition)

/-- §5.3.3, existence (Kerodon, Prop. 8.6.8.3, tag 05WF): every cartesian fibration with small fibers has a
contravariant transport representation. -/
theorem exists_isContravariantTransportRepresentation {E C : SSet.{u + 1}} (U : E ⟶ C)
    [SSet.CartesianFibration U] (hU : HasSmallFibers U) :
    ∃ F : C.op ⟶ QC.{u}, IsContravariantTransportRepresentation U F := by
  sorry

/-- §5.3.3, uniqueness (Kerodon, Prop. 8.6.8.3, tag 05WF): two contravariant transport representations of a
cartesian fibration are isomorphic objects of `Fun(Cᵒᵖ, QC)`. -/
theorem IsContravariantTransportRepresentation.exists_isEquivalence {E C : SSet.{u + 1}} (U : E ⟶ C)
    [SSet.CartesianFibration U] {F₀ F₁ : C.op ⟶ QC.{u}} (h₀ : IsContravariantTransportRepresentation U F₀)
    (h₁ : IsContravariantTransportRepresentation U F₁) :
    ∃ e : SSet.Edge ((SSet.ihomObj₀Equiv C.op QC.{u}).symm F₀) ((SSet.ihomObj₀Equiv C.op QC.{u}).symm F₁),
      e.IsEquivalence := by
  sorry

end TauCetiRoadmap.InfinityCategoryTheory.Straightening
