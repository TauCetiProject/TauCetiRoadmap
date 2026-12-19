module

public import Mathlib.AlgebraicTopology.Quasicategory.Basic
public import Mathlib.AlgebraicTopology.SimplicialSet.Horn
public import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex
public import Mathlib.AlgebraicTopology.SimplicialSet.Op
public import Mathlib.AlgebraicTopology.SimplicialNerve
public import Mathlib.CategoryTheory.Bicategory.LocallyGroupoid
public import Mathlib.CategoryTheory.Bicategory.Grothendieck
public import Mathlib.CategoryTheory.FiberedCategory.Fibered
public import Mathlib.AlgebraicTopology.SimplexCategory.Rev
public import Mathlib.CategoryTheory.Limits.Shapes.BinaryProducts.ProdComparison
public import Mathlib.CategoryTheory.MorphismProperty.LiftingProperty
public import TauCeti.AlgebraicTopology.Quasicategory.CoCartesian.Basic
public import TauCeti.AlgebraicTopology.SimplicialSet.AnodyneExtensions.LeftRight.Basic

/-!
# Straightening and the classification of fibrations: suggested forms

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md` in this folder;
the declarations below are suggested forms for some of its main definitions and headline theorems, stated against
Mathlib and Tau Ceti. Labels such as §4.1.2 refer to the README. Every theorem that states a README target has
the proof `sorry`; the four helper theorems `twFun_val`, `twFun_monotone`, `twFun_id` and `twFun_comp`, which make
`twistedJoin` a functor, are proved; no definition has a `sorry` body.

Stated here:
* thin 2-simplices, as `IsThin`, ∞-bicategories (§1.1.1), and that ∞-categories and homotopy coherent nerves of
  categories enriched in ∞-categories are ∞-bicategories (§1.1.2, §2.1.4). Thin 2-simplices are a target of Part
  InfinityCategoryFoundations (its README §4.3.4), whose `Suggested.lean` does not prototype them; `IsThin` is a
  local copy of that definition, needed to state §1.1.1, as the other Parts copy the prototypes they need;
* the pith of a simplicial set (§1.3.1) and that the pith of an ∞-bicategory is an ∞-category (§1.3.4);
* Grothendieck's theorem on fibered categories in its cartesian form (§5.5.7): a functor `U : E ⥤ C` is a fibered
  category (Mathlib's `Functor.IsFibered`) if and only if it is isomorphic over `C` to the forgetful functor of
  `Pseudofunctor.CoGrothendieck F` for a pseudofunctor `F : LocallyDiscrete Cᵒᵖ ⥤ᵖ Cat`. The cartesian form is the
  one prototyped because it is the one with a Mathlib class, `Functor.IsFibered`. The cocartesian form of §5.5.7,
  with `Pseudofunctor.Grothendieck`, is equivalent to it by §5.1.1; the README states it by the existence of
  strongly cocartesian lifts (Mathlib's `Functor.IsStronglyCocartesian`), as in §5.1.9;
* twisted arrows `Tw` with their projections `λ₋`, `λ₊` (§7.1.2, §7.1.3), built by precomposition with
  `[n] ↦ [n]ᵒᵖ ⋆ [n] = [2n + 1]` on `SimplexCategory` (`twistedJoin`, with the order-preserving maps `twFun` and
  the inclusions `iotaMinus`, `iotaPlus` of `[n]ᵒᵖ` and `[n]`), and the statements §7.1.9, §7.1.10, §7.1.12,
  §7.1.15 about them.

The statements that are instances of `Prop`-valued classes are named theorems, from which the instances are
derived.

Not stated, because a carrier is absent from both Mathlib and Tau Ceti at the pins:
* the Duskin nerve of a bicategory (Part InfinityCategoryFoundations §4.3, where Duskin's theorem is its §4.3.6),
  which blocks §1.1.3;
* the homotopy coherent nerve in Kerodon's orientation and the conjugate of a simplicial category (Part
  InfinityCategoryFoundations §1.0), and with it `QC = N^hc(QCat)` (§3.1.1), `𝒮` (Part InfinityCategoryFoundations
  §1.1), the coslice `𝐐𝐂_{Δ[0]/}` and its pith `QC_Obj` with `V : QC_Obj → QC` (§3.2.1, §3.2.2): these
  block every statement of Layers 3 to 5 and of §7.2 and §7.3 that mentions `QC`, `𝒮`, `QC_Obj`, `∫_C F`,
  transport representations or `TW(E/C)`, among them the cocartesian fibration `V` (§3.2.2), the contractibility of the
  space of transport witnesses (§4.3.7), the universality theorem and the classification of cocartesian, left
  and cartesian fibrations (§4.3.11, §4.3.12, §7.3.3), and the opposition functor `σ` (§7.2.6 to §7.2.10);
* the slice and coslice simplicial categories `C_{/X}` and `C_{X/}` (§5.2.1, §5.2.2) and, as above, the
  homotopy coherent nerve in Kerodon's orientation, which block the coslice comparison theorem: the comparison
  `N^hc(C_{X/}) → N^hc(C)_{X/}` is an equivalence of ∞-categories under a fibrancy hypothesis (§5.2.9);
* the morphism `μ` of `Hom_C(X, Z)` that a 2-simplex of `SimplicialNerve C` determines (Part
  InfinityCategoryFoundations §1.0; Kerodon, Ex. 2.4.3.10, tag 00KX), which blocks §2.1.6;
* the simplicial set `𝒬` of small cocartesian fibrations (§6.2.1), whose simplices are cocartesian fibrations
  over `Δ[n]` with chosen small fibers, and the cocartesian model structure over a marked base as a term (Part
  CartesianFibrations §5.3), which block §6.2.2, §6.2.3, univalence (§6.6.2), directed univalence (§6.7.4),
  the Grothendieck construction on homotopy categories (§6.7.1 to §6.7.3) and the comparison `𝒬 ≃ QC` (§6.9.3).
-/

@[expose] public section

open CategoryTheory Simplicial Opposite

universe u v u' v'

namespace TauCetiRoadmap.InfinityCategoryTheory.Straightening

/-! ## Layer 1: ∞-bicategories, their slices and the pith -/

/-- A 2-simplex `σ` of `X` is thin (Part InfinityCategoryFoundations, README §4.3.4; Kerodon, Def. 2.3.2.3, tag
00AD): for `n ≥ 3` and `0 < i < n`, every map `Λ[n, i] ⟶ X` carrying the 2-simplex `{i - 1 < i < i + 1}` of the
horn to `σ` extends to `Δ[n]`. Here `n = m + 3` and `k = i - 1`. This is a local copy of that Part's definition,
which its `Suggested.lean` does not prototype; it is needed to state §1.1.1. -/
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
theorem isInfinityBicategory_of_quasicategory (C : SSet.{u}) [SSet.Quasicategory C] :
    IsInfinityBicategory C := by
  sorry

instance (C : SSet.{u}) [SSet.Quasicategory C] : IsInfinityBicategory C :=
  isInfinityBicategory_of_quasicategory C

/-- The pith (§1.3.1; Kerodon, Constr. 5.4.5.1, tag 01XB): the simplices all of whose 2-dimensional faces are
thin. The README defines it for an ∞-bicategory; the condition makes sense for every simplicial set. -/
def pith (C : SSet.{u}) : C.Subcomplex where
  obj n := {x | ∀ f : ⦋2⦌ ⟶ n.unop, IsThin (C.map f.op x)}
  map {n m} g x hx f := by
    have h := hx (f ≫ g.unop)
    rw [op_comp, Quiver.Hom.op_unop, Functor.map_comp] at h
    exact h

/-- §1.3.4 (Kerodon, Prop. 5.4.5.6, tag 01XG): the pith of an ∞-bicategory is an ∞-category. -/
theorem quasicategory_pith (C : SSet.{u}) [IsInfinityBicategory C] :
    SSet.Quasicategory (pith C : SSet.{u}) := by
  sorry

instance (C : SSet.{u}) [IsInfinityBicategory C] : SSet.Quasicategory (pith C : SSet.{u}) :=
  quasicategory_pith C

/-! ## Layer 2: Homotopy coherent nerves of categories enriched in ∞-categories -/

/-- §2.1.4 (Kerodon, Thm 5.4.8.1, tag 01YL): the homotopy coherent nerve of a simplicial category whose morphism
simplicial sets are ∞-categories is an ∞-bicategory. Mathlib's `SimplicialNerve C` is Kerodon's `N^hc(C^c)`, where
the conjugate `C^c` has morphism simplicial sets `Hom_C(X, Y)ᵒᵖ` (Part InfinityCategoryFoundations §1.0). A
simplicial set is an ∞-category exactly when its opposite is, so `C ↦ C^c` preserves the hypothesis, and this
statement for all such `C` is equivalent to Kerodon's theorem for all such `C`. -/
theorem isInfinityBicategory_simplicialNerve (C : Type u) [Category.{v} C] [SimplicialCategory C]
    [∀ a b : C, SSet.Quasicategory (a ⟶[SSet] b)] : IsInfinityBicategory (SimplicialNerve C) := by
  sorry

instance (C : Type u) [Category.{v} C] [SimplicialCategory C] [∀ a b : C, SSet.Quasicategory (a ⟶[SSet] b)] :
    IsInfinityBicategory (SimplicialNerve C) :=
  isInfinityBicategory_simplicialNerve C

/-! ## Layer 5: Coslice comparisons, Grothendieck's theorem, rectification and corepresentable functors -/

/-- Grothendieck's theorem on fibered categories, cartesian form (§5.5.7; Kerodon, Cor. 5.6.5.21, tag 01SU,
dualized by §5.1.1): a functor `U : E ⥤ C` is a fibered category if and only if there are a pseudofunctor
`F : LocallyDiscrete Cᵒᵖ ⥤ᵖ Cat` and an isomorphism of categories `G : ∫ᶜ F ⥤ E`, with inverse `H`, over `C`,
that is with `G ⋙ U` the forgetful functor of `∫ᶜ F`. The fibers of `U` are small for this choice of universes,
which is the smallness hypothesis of §5.5.7. Mathlib's `Functor.IsFibered` asks for cartesian lifts in Mathlib's
sense, closed under composition, which is the existence of strongly cartesian lifts, that is Kerodon's cartesian
fibrations of categories. Most of this is in Tau Ceti: for a cleavage `L` of a fibered `U`,
`Functor.Cleavage.fromCoGrothendieck L : ∫ᶜ L.pseudofunctor ⥤ E` is an equivalence of categories whose composite
with `U` is the forgetful functor (`Functor.Cleavage.fromCoGrothendieck_comp_eq_forget`), and Mathlib's instance
`IsFibered (Pseudofunctor.CoGrothendieck.forget F)` is the converse for `∫ᶜ F` itself. What this statement adds is
the isomorphism in place of the equivalence (`fromCoGrothendieck L` is bijective on objects, since an object of
`∫ᶜ L.pseudofunctor` is a pair `(S, X)` with `U.obj X = S`) and the invariance of `IsFibered` under an isomorphism
over `C`. -/
theorem isFibered_iff_exists_coGrothendieck {C : Type u} [Category.{v} C] {E : Type u'} [Category.{v'} E]
    (U : E ⥤ C) :
    U.IsFibered ↔ ∃ (F : Pseudofunctor (LocallyDiscrete Cᵒᵖ) Cat.{v', u'})
      (G : Pseudofunctor.CoGrothendieck F ⥤ E) (H : E ⥤ Pseudofunctor.CoGrothendieck F),
      G ⋙ H = 𝟭 _ ∧ H ⋙ G = 𝟭 _ ∧ G ⋙ U = Pseudofunctor.CoGrothendieck.forget F := by
  sorry

/-! ## Layer 7: Twisted arrows, the opposition functor and contravariant transport -/

/-- The map `[a]ᵒᵖ ⋆ [a] ⟶ [b]ᵒᵖ ⋆ [b]` induced by `f : [a] ⟶ [b]`, on `Fin (2a + 2)`. -/
def twFun {a b : ℕ} (f : Fin (a + 1) → Fin (b + 1)) (i : Fin (a + a + 2)) : Fin (b + b + 2) :=
  if h : (i : ℕ) < a + 1 then ⟨b - f ⟨a - i, by omega⟩, by omega⟩
  else ⟨b + 1 + f ⟨i - (a + 1), by omega⟩, by have := (f ⟨i - (a + 1), by omega⟩).isLt; omega⟩

/-- The value of `twFun f i`: `b - f (a - i)` on the first half `[a]ᵒᵖ`, and `b + 1 + f (i - (a + 1))` on the
second half `[a]`. -/
theorem twFun_val {a b : ℕ} (f : Fin (a + 1) → Fin (b + 1)) (i : Fin (a + a + 2)) :
    (twFun f i : ℕ) = if h : (i : ℕ) < a + 1 then b - f ⟨a - i, by omega⟩
      else b + 1 + f ⟨i - (a + 1), by omega⟩ := by
  unfold twFun; split_ifs <;> rfl

/-- `twFun f` is monotone when `f` is, so that it is a morphism of `SimplexCategory`. -/
theorem twFun_monotone {a b : ℕ} (f : Fin (a + 1) →o Fin (b + 1)) : Monotone (twFun f) := by
  intro i j hij
  have hij' : (i : ℕ) ≤ j := hij
  rw [Fin.le_iff_val_le_val, twFun_val, twFun_val]
  split_ifs with hi hj hj
  · have := f.monotone (show (⟨a - j, by omega⟩ : Fin (a + 1)) ≤ ⟨a - i, by omega⟩ from
      Fin.mk_le_mk.2 (by omega))
    rw [Fin.le_iff_val_le_val] at this
    have := (f ⟨a - i, by omega⟩).isLt; omega
  · have := (f ⟨a - i, by omega⟩).isLt; omega
  · omega
  · have := f.monotone (show (⟨i - (a + 1), by omega⟩ : Fin (a + 1)) ≤ ⟨j - (a + 1), by omega⟩ from
      Fin.mk_le_mk.2 (by omega))
    rw [Fin.le_iff_val_le_val] at this; omega

/-- `twFun` preserves identities. -/
theorem twFun_id {a : ℕ} (i : Fin (a + a + 2)) : twFun (id : Fin (a + 1) → Fin (a + 1)) i = i := by
  apply Fin.ext; rw [twFun_val]; split_ifs <;> simp <;> omega

/-- `twFun` preserves composition. -/
theorem twFun_comp {a b c : ℕ} (f : Fin (a + 1) → Fin (b + 1)) (g : Fin (b + 1) → Fin (c + 1))
    (i : Fin (a + a + 2)) : twFun (g ∘ f) i = twFun g (twFun f i) := by
  apply Fin.ext
  by_cases h : (i : ℕ) < a + 1
  · have hf := (f ⟨a - i, by omega⟩).isLt
    have h' : ((twFun f i : Fin (b + b + 2)) : ℕ) < b + 1 := by
      rw [twFun_val]; simp only [h, ↓reduceDIte]; omega
    rw [twFun_val, twFun_val]
    simp only [h, h', ↓reduceDIte, Function.comp_apply]
    congr 3; apply Fin.ext
    have := twFun_val f i; simp only [h, ↓reduceDIte] at this; simp only; omega
  · have h' : ¬ ((twFun f i : Fin (b + b + 2)) : ℕ) < b + 1 := by
      rw [twFun_val]; simp only [h, ↓reduceDIte]; omega
    rw [twFun_val, twFun_val]
    simp only [h, h', ↓reduceDIte, Function.comp_apply]
    congr 3; apply Fin.ext
    have := twFun_val f i; simp only [h, ↓reduceDIte] at this; simp only; omega

/-- The functor `[n] ↦ [n]ᵒᵖ ⋆ [n] = [2n + 1]` on the simplex category. -/
def twistedJoin : SimplexCategory ⥤ SimplexCategory where
  obj n := ⦋n.len + n.len + 1⦌
  map {m n} θ := SimplexCategory.Hom.mk ⟨twFun θ.toOrderHom, twFun_monotone θ.toOrderHom⟩
  map_id n := by
    ext i : 3
    exact twFun_id i
  map_comp {l m n} θ φ := by
    ext i : 3
    exact twFun_comp θ.toOrderHom φ.toOrderHom i

/-- `ι₋ : [n]ᵒᵖ ⟶ [n]ᵒᵖ ⋆ [n]`, the inclusion of the first half `[n]ᵒᵖ` (§7.1.3), natural as a transformation from
`SimplexCategory.rev`. -/
def iotaMinus : SimplexCategory.rev ⟶ twistedJoin where
  app n := SimplexCategory.Hom.mk ⟨fun i ↦ ⟨i, by
    have hi : (i : ℕ) < n.len + 1 := i.isLt
    change (i : ℕ) < n.len + n.len + 1 + 1; omega⟩,
    fun i j h ↦ Fin.mk_le_mk.2 (by have : (i : ℕ) ≤ j := h; omega)⟩
  naturality {m n} θ := by
    ext i : 3
    apply Fin.ext
    change ((θ.toOrderHom i.rev).rev : ℕ) = (twFun θ.toOrderHom ⟨i, _⟩ : ℕ)
    have hi : (i : ℕ) < m.len + 1 := i.isLt
    have e : θ.toOrderHom i.rev = θ.toOrderHom ⟨m.len - i, by omega⟩ :=
      congrArg _ (Fin.ext (by rw [Fin.val_rev]; change m.len + 1 - ((i : ℕ) + 1) = m.len - i; omega))
    rw [twFun_val]; simp only [hi, ↓reduceDIte]
    rw [Fin.val_rev, e]
    have := (θ.toOrderHom ⟨m.len - i, by omega⟩).isLt
    change n.len + 1 - (_ + 1) = _; omega

/-- `ι₊ : [n] ⟶ [n]ᵒᵖ ⋆ [n]`, the inclusion of the second half `[n]` (§7.1.3), natural. -/
def iotaPlus : 𝟭 SimplexCategory ⟶ twistedJoin where
  app n := SimplexCategory.Hom.mk ⟨fun i ↦ ⟨n.len + 1 + i, by
    have hi : (i : ℕ) < n.len + 1 := i.isLt
    change n.len + 1 + (i : ℕ) < n.len + n.len + 1 + 1; omega⟩,
    fun i j h ↦ Fin.mk_le_mk.2 (by have : (i : ℕ) ≤ j := h; omega)⟩
  naturality {m n} θ := by
    ext i : 3
    apply Fin.ext
    change n.len + 1 + (θ.toOrderHom i : ℕ) = (twFun θ.toOrderHom ⟨m.len + 1 + i, _⟩ : ℕ)
    rw [twFun_val]; simp only [show ¬ (m.len + 1 + (i : ℕ) < m.len + 1) by omega, ↓reduceDIte]
    congr 3; apply Fin.ext; change (i : ℕ) = m.len + 1 + i - (m.len + 1); omega

/-- The simplicial set of twisted arrows (§7.1.2; Kerodon, Constr. 8.1.1.1, tag 03JG): `n`-simplices of `Tw C` are
the `(2n+1)`-simplices of `C`, that is the maps `Δ[n]ᵒᵖ ⋆ Δ[n] ⟶ C`. -/
noncomputable def Tw : SSet.{u} ⥤ SSet.{u} := (Functor.whiskeringLeft _ _ _).obj twistedJoin.op

/-- §7.1.3: the projection `λ₋ : Tw(C) → Cᵒᵖ`, restriction to `Δ[n]ᵒᵖ`. -/
noncomputable def Tw.lamMinus (C : SSet.{u}) : Tw.obj C ⟶ C.op :=
  Functor.whiskerRight (NatTrans.op iotaMinus) C

/-- §7.1.3: the projection `λ₊ : Tw(C) → C`, restriction to `Δ[n]`. -/
noncomputable def Tw.lamPlus (C : SSet.{u}) : Tw.obj C ⟶ C :=
  Functor.whiskerRight (NatTrans.op iotaPlus) C ≫ (Functor.leftUnitor _).hom

/-- §7.1.9 (Kerodon, Prop. 8.1.1.11, tag 03JQ): for an ∞-category `C`, `(λ₋, λ₊) : Tw(C) → Cᵒᵖ × C` is a left
fibration. -/
theorem Tw.leftFibration_prodLift (C : SSet.{u}) [SSet.Quasicategory C] :
    SSet.LeftFibration (Limits.prod.lift (Tw.lamMinus C) (Tw.lamPlus C)) := by
  sorry

instance (C : SSet.{u}) [SSet.Quasicategory C] :
    SSet.LeftFibration (Limits.prod.lift (Tw.lamMinus C) (Tw.lamPlus C)) :=
  Tw.leftFibration_prodLift C

/-- §7.1.10 (Kerodon, Cor. 8.1.1.12, tag 03JR): for an ∞-category `C`, `Tw(C)` is an ∞-category. -/
theorem Tw.quasicategory (C : SSet.{u}) [SSet.Quasicategory C] : SSet.Quasicategory (Tw.obj C) := by
  sorry

instance (C : SSet.{u}) [SSet.Quasicategory C] : SSet.Quasicategory (Tw.obj C) :=
  Tw.quasicategory C

/-- §7.1.12 (Kerodon, Cor. 8.1.1.14, tag 03JS): for an ∞-category `C`, `λ₊ : Tw(C) → C` is a cocartesian
fibration. -/
theorem Tw.coCartesianFibration_lamPlus (C : SSet.{u}) [SSet.Quasicategory C] :
    SSet.CoCartesianFibration (Tw.lamPlus C) := by
  sorry

instance (C : SSet.{u}) [SSet.Quasicategory C] : SSet.CoCartesianFibration (Tw.lamPlus C) :=
  Tw.coCartesianFibration_lamPlus C

/-- §7.1.12 (Kerodon, Cor. 8.1.1.14, tag 03JS): for an ∞-category `C`, `λ₋ : Tw(C) → Cᵒᵖ` is a cocartesian
fibration. -/
theorem Tw.coCartesianFibration_lamMinus (C : SSet.{u}) [SSet.Quasicategory C] :
    SSet.CoCartesianFibration (Tw.lamMinus C) := by
  sorry

instance (C : SSet.{u}) [SSet.Quasicategory C] : SSet.CoCartesianFibration (Tw.lamMinus C) :=
  Tw.coCartesianFibration_lamMinus C

/-- §7.1.15 (Kerodon, Cor. 8.1.2.3, tag 048J): for a Kan complex, `λ₊` is a trivial Kan fibration. -/
theorem Tw.lamPlus_rlp_monomorphisms (C : SSet.{u}) [SSet.KanComplex C] :
    (MorphismProperty.monomorphisms SSet.{u}).rlp (Tw.lamPlus C) := by
  sorry

/-- §7.1.15 (Kerodon, Cor. 8.1.2.3, tag 048J): for a Kan complex, `λ₋` is a trivial Kan fibration. -/
theorem Tw.lamMinus_rlp_monomorphisms (C : SSet.{u}) [SSet.KanComplex C] :
    (MorphismProperty.monomorphisms SSet.{u}).rlp (Tw.lamMinus C) := by
  sorry

end TauCetiRoadmap.InfinityCategoryTheory.Straightening
