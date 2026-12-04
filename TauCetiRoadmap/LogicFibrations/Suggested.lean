/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# Logic fibrations: target signatures

The roadmap is README.md; this file is not the roadmap. These are suggested
forms, not an exhaustive checklist. The markdown specifies all required results.

This prototype fixes the shape of the main interfaces of Layers 0–4 and 6
against Mathlib's `Functor.IsFibered` and `HasFibers`, and proves the set-level
identities behind the powerset fibration of Layer 5.2. It does not implement
the roadmap.

* `reindex`, `reindexId` and `reindexComp` are admitted data: Layer 0.1 builds
  them from `HasFibers.mkPullback`, `HasFibers.pullbackMap` and
  `HasFibers.inducedMap`. Every subsequent signature that mentions them is a
  statement about the Layer 0.1 construction, not about an arbitrary functor.
* `CoproductAlong.bcMap`, `ProductAlong.bcMap` and
  `CoproductAlong.frobeniusMap` are admitted: Layers 2.2 and 2.4 define them
  as mates of the reindexing comparison isomorphisms.
* The classes of regular, coherent and first-order fibrations (Layer 4.1), the
  interpretation of formulas and the soundness theorems (Layers 6.3–6.5) are
  not prototyped: they need the constructions above with their proved laws.
  They are not replaced by `Prop`-valued fields or opaque carriers.
-/

universe v₁ u₁ v₂ u₂ w

namespace TauCetiRoadmap.LogicFibrations

open CategoryTheory Functor Limits

section Fibration

variable {𝒮 : Type u₁} {𝒳 : Type u₂} [Category.{v₁} 𝒮] [Category.{v₂} 𝒳]
variable (p : 𝒳 ⥤ 𝒮) [p.IsFibered] [HasFibers p]

/-- Layer 0.1: reindexing along `u : I ⟶ J`, from the fibre over `J` to the fibre over `I`. -/
noncomputable def reindex {I J : 𝒮} (u : I ⟶ J) : HasFibers.Fib p J ⥤ HasFibers.Fib p I :=
  sorry

/-- Layer 0.2: reindexing along an identity. -/
noncomputable def reindexId (I : 𝒮) : reindex p (𝟙 I) ≅ 𝟭 (HasFibers.Fib p I) :=
  sorry

/-- Layer 0.2: reindexing along a composite, contravariantly. -/
noncomputable def reindexComp {I J K : 𝒮} (u : I ⟶ J) (v : J ⟶ K) :
    reindex p (u ≫ v) ≅ reindex p v ⋙ reindex p u :=
  sorry

/-- Layer 0.3: a preorder fibration has thin fibres. -/
class IsPreorderFibration : Prop where
  thin (I : 𝒮) : Quiver.IsThin (HasFibers.Fib p I)

/-- Layer 0.3: for a fibration, thin fibres are the same as faithfulness. -/
theorem isPreorderFibration_iff_faithful : IsPreorderFibration p ↔ p.Faithful :=
  sorry

/-- Layer 1.1: fibred finite products. -/
class HasFibredFiniteProducts : Prop where
  hasFiniteProducts (I : 𝒮) : HasFiniteProducts (HasFibers.Fib p I)
  preserves {I J : 𝒮} (u : I ⟶ J) : PreservesFiniteProducts (reindex p u)

/-- Layer 1.2: fibred finite coproducts. -/
class HasFibredFiniteCoproducts : Prop where
  hasFiniteCoproducts (I : 𝒮) : HasFiniteCoproducts (HasFibers.Fib p I)
  preserves {I J : 𝒮} (u : I ⟶ J) : PreservesFiniteCoproducts (reindex p u)

/-- Layer 2.1: a coproduct along `u` is a left adjoint to reindexing along `u`. -/
structure CoproductAlong {I J : 𝒮} (u : I ⟶ J) where
  /-- The functor `∐_u`. -/
  functor : HasFibers.Fib p I ⥤ HasFibers.Fib p J
  /-- The adjunction `∐_u ⊣ u^*`. -/
  adj : functor ⊣ reindex p u

/-- Layer 2.1: a product along `u` is a right adjoint to reindexing along `u`. -/
structure ProductAlong {I J : 𝒮} (u : I ⟶ J) where
  /-- The functor `∏_u`. -/
  functor : HasFibers.Fib p I ⥤ HasFibers.Fib p J
  /-- The adjunction `u^* ⊣ ∏_u`. -/
  adj : reindex p u ⊣ functor

variable {p}

/-- Layer 2.2: the Beck–Chevalley comparison `∐_r v^* ⟶ u^* ∐_s` of a commuting square
`r ≫ u = v ≫ s`. -/
noncomputable def CoproductAlong.bcMap {K I L J : 𝒮} {r : K ⟶ I} {v : K ⟶ L} {u : I ⟶ J}
    {s : L ⟶ J} (w : r ≫ u = v ≫ s) (cr : CoproductAlong p r) (cs : CoproductAlong p s) :
    reindex p v ⋙ cr.functor ⟶ cs.functor ⋙ reindex p u :=
  sorry

/-- Layer 2.2: the Beck–Chevalley comparison `s^* ∏_u ⟶ ∏_v r^*` of the same square. -/
noncomputable def ProductAlong.bcMap {K I L J : 𝒮} {r : K ⟶ I} {v : K ⟶ L} {u : I ⟶ J}
    {s : L ⟶ J} (w : r ≫ u = v ≫ s) (pu : ProductAlong p u) (pv : ProductAlong p v) :
    pu.functor ⋙ reindex p s ⟶ reindex p r ⋙ pv.functor :=
  sorry

/-- Layer 2.3: for one square, Beck–Chevalley for coproducts along `r` and `s` is equivalent
to Beck–Chevalley for products along `u` and `v`. -/
theorem isIso_coproduct_bcMap_iff_isIso_product_bcMap {K I L J : 𝒮} {r : K ⟶ I} {v : K ⟶ L}
    {u : I ⟶ J} {s : L ⟶ J} (w : r ≫ u = v ≫ s) (cr : CoproductAlong p r)
    (cs : CoproductAlong p s) (pu : ProductAlong p u) (pv : ProductAlong p v) :
    IsIso (CoproductAlong.bcMap w cr cs) ↔ IsIso (ProductAlong.bcMap w pu pv) :=
  sorry

/-- Layer 2.4: the Frobenius comparison `∐_u (u^* Y ⨯ X) ⟶ Y ⨯ ∐_u X`. -/
noncomputable def CoproductAlong.frobeniusMap [∀ I : 𝒮, HasBinaryProducts (HasFibers.Fib p I)]
    {I J : 𝒮} {u : I ⟶ J} (c : CoproductAlong p u) (X : HasFibers.Fib p I)
    (Y : HasFibers.Fib p J) :
    c.functor.obj ((reindex p u).obj Y ⨯ X) ⟶ Y ⨯ c.functor.obj X :=
  sorry

end Fibration

section Powerset

/-! ### Layer 5.2: the set-level identities of the powerset fibration over `Type` -/

variable {α β : Type w}

/-- Existential quantification along `f` is direct image. -/
example (f : α → β) : GaloisConnection (Set.image f) (Set.preimage f) :=
  Set.image_preimage

/-- Universal quantification along `f` is `Set.kernImage f`. -/
example (f : α → β) : GaloisConnection (Set.preimage f) (Set.kernImage f) :=
  Set.preimage_kernImage

/-- Frobenius reciprocity for direct images. -/
theorem image_preimage_inter_eq (f : α → β) (A : Set α) (B : Set β) :
    f '' (f ⁻¹' B ∩ A) = B ∩ f '' A := by
  rw [Set.inter_comm, Set.image_inter_preimage, Set.inter_comm]

/-- Beck–Chevalley for direct images along a pullback square of types. -/
theorem image_preimage_eq_preimage_image {K I L J : Type w} (r : K → I) (v : K → L)
    (u : I → J) (s : L → J) (w : u ∘ r = s ∘ v)
    (hpb : ∀ i l, u i = s l → ∃ k, r k = i ∧ v k = l) (X : Set L) :
    r '' (v ⁻¹' X) = u ⁻¹' (s '' X) := by
  ext i
  constructor
  · rintro ⟨k, hk, rfl⟩
    exact ⟨v k, hk, (congrFun w k).symm⟩
  · rintro ⟨l, hl, h⟩
    obtain ⟨k, rfl, rfl⟩ := hpb i l h.symm
    exact ⟨k, hl, rfl⟩

/-- Beck–Chevalley for universal quantification, for the same pullback square: `∀` is taken
along the horizontal maps `u` and `v`. -/
theorem preimage_kernImage_eq_kernImage_preimage {K I L J : Type w} (r : K → I) (v : K → L)
    (u : I → J) (s : L → J) (w : u ∘ r = s ∘ v)
    (hpb : ∀ i l, u i = s l → ∃ k, r k = i ∧ v k = l) (Y : Set I) :
    s ⁻¹' (Set.kernImage u Y) = Set.kernImage v (r ⁻¹' Y) := by
  ext l
  constructor
  · intro h k hk
    exact h (by rw [← hk]; exact congrFun w k)
  · intro h i hi
    obtain ⟨k, rfl, rfl⟩ := hpb i l hi
    exact h rfl

/-- Over an empty index type, universal quantification of the empty predicate is true while
existential quantification is false. -/
example : Set.kernImage (fun _ : Empty => ()) ∅ = Set.univ ∧
    (fun _ : Empty => ()) '' (∅ : Set Empty) = ∅ := by
  refine ⟨?_, Set.image_empty _⟩
  ext x
  simp [Set.kernImage]

/-- Direct image does not preserve intersections, so the Frobenius law needs the reindexed
factor. -/
example : (fun _ : Bool => ()) '' ({true} ∩ {false}) ≠
    (fun _ : Bool => ()) '' {true} ∩ (fun _ : Bool => ()) '' {false} := by
  simp

end Powerset

section Syntax

/-! ### Layer 6.1: many-sorted signatures, terms and formulas -/

/-- A many-sorted first-order signature. -/
structure Signature where
  /-- The sorts. -/
  Srt : Type w
  /-- Function symbols with their input sorts and output sort. -/
  Fn : List Srt → Srt → Type w
  /-- Relation symbols with their input sorts. -/
  Rel : List Srt → Type w

variable (σ : Signature.{w})

/-- Terms of a given sort in a context, which is a list of sorts. -/
inductive Term : List σ.Srt → σ.Srt → Type w
  | var {Γ : List σ.Srt} (i : Fin Γ.length) : Term Γ (Γ.get i)
  | app {Γ dom : List σ.Srt} {cod : σ.Srt} (f : σ.Fn dom cod)
      (args : ∀ i : Fin dom.length, Term Γ (dom.get i)) : Term Γ cod

/-- First-order formulas in a context. A quantifier binds a new variable at the head. -/
inductive Formula : List σ.Srt → Type w
  | rel {Γ dom : List σ.Srt} (R : σ.Rel dom)
      (args : ∀ i : Fin dom.length, Term σ Γ (dom.get i)) : Formula Γ
  | eq {Γ : List σ.Srt} {s : σ.Srt} (t t' : Term σ Γ s) : Formula Γ
  | top {Γ : List σ.Srt} : Formula Γ
  | and {Γ : List σ.Srt} (φ ψ : Formula Γ) : Formula Γ
  | ex {Γ : List σ.Srt} {s : σ.Srt} (φ : Formula (s :: Γ)) : Formula Γ
  | bot {Γ : List σ.Srt} : Formula Γ
  | or {Γ : List σ.Srt} (φ ψ : Formula Γ) : Formula Γ
  | imp {Γ : List σ.Srt} (φ ψ : Formula Γ) : Formula Γ
  | all {Γ : List σ.Srt} {s : σ.Srt} (φ : Formula (s :: Γ)) : Formula Γ

variable {σ}

/-- The regular fragment: atomic formulas, equality, truth, conjunction and `∃`. -/
def Formula.IsRegular : {Γ : List σ.Srt} → Formula σ Γ → Prop
  | _, .rel _ _ | _, .eq _ _ | _, .top => True
  | _, .and φ ψ => φ.IsRegular ∧ ψ.IsRegular
  | _, .ex φ => φ.IsRegular
  | _, .bot | _, .or _ _ | _, .imp _ _ | _, .all _ => False

/-- The coherent fragment: the regular fragment with falsity and disjunction. -/
def Formula.IsCoherent : {Γ : List σ.Srt} → Formula σ Γ → Prop
  | _, .rel _ _ | _, .eq _ _ | _, .top | _, .bot => True
  | _, .and φ ψ | _, .or φ ψ => φ.IsCoherent ∧ ψ.IsCoherent
  | _, .ex φ => φ.IsCoherent
  | _, .imp _ _ | _, .all _ => False

theorem Formula.IsRegular.isCoherent {Γ : List σ.Srt} {φ : Formula σ Γ} (h : φ.IsRegular) :
    φ.IsCoherent := by
  induction φ with
  | rel _ _ | eq _ _ | top => trivial
  | and φ ψ ihφ ihψ => exact ⟨ihφ h.1, ihψ h.2⟩
  | ex φ ih => exact ih h
  | bot | or _ _ | imp _ _ | all _ => exact h.elim

end Syntax

end TauCetiRoadmap.LogicFibrations
