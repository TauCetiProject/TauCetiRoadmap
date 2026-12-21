module

public import Mathlib

/-!
# Finite trusses, labelled zigzags and strict normalization: target signatures

The roadmap is `README.md`; this file is not the roadmap. It suggests forms for the roadmap's
Layer 1 headline theorems against the pinned Mathlib, each with `sorry`, together with the few
definitions they need; every definition has a real body. It is not exhaustive, and discharging
these statements does not finish the roadmap.

A 1-truss is a finite nonempty type whose `PartialOrder` instance is the face order `⊴`, in which
an open interval (regular, dimension `1`) lies below the points (singular, dimension `0`) in its
closure, with a dimension map and a second, bundled linear order, the frame order. A bordism is a
relation `T → S → Prop`, downward closed in its source and upward closed in its target for the face
orders.

Not restated here: the categories `TBord` and `LBord C` of §§1.2–1.3, whose composition laws are
targets there, and everything stated through them — the bundle classification and `n`-trusses of
§§2.1–2.2, the zigzag comparison of §2.3 and the normal forms of Layer 3.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.Trusses

/-! ## Layer 1: 1-trusses and bordisms -/

/-- 1.1 A **1-truss** structure on a type whose `PartialOrder` instance is the face order: a frame
linear order and a dimension map such that strict faces go from dimension `1` to dimension `0`,
and two distinct elements are face-comparable exactly when they are adjacent in the frame order. -/
structure OneTruss (T : Type*) [PartialOrder T] where
  /-- The frame order, the left-to-right order of the subdivided interval. -/
  frame : LinearOrder T
  /-- The dimension: `0` for singular elements (points), `1` for regular ones (open intervals). -/
  dim : T → Fin 2
  dim_of_lt : ∀ a b : T, a < b → dim a = 1 ∧ dim b = 0
  lt_or_lt_iff : ∀ a b : T,
    (a < b ∨ b < a) ↔ (@CovBy T frame.toLT a b ∨ @CovBy T frame.toLT b a)

variable {T S : Type*} [PartialOrder T] [PartialOrder S]

/-- 1.1 The singular elements of a 1-truss. -/
def OneTruss.sing (t : OneTruss T) : Set T := {a | t.dim a = 0}

/-- 1.1 The face relation of the coordinate 1-truss `𝕋(n, d)` on `Fin n`: element `i` has
dimension `(d + i) mod 2`, and `i ◁ j` when `i` is regular and `j = i ± 1`. -/
def coordFaceLE (n d : ℕ) (i j : Fin n) : Prop :=
  i = j ∨ ((d + i) % 2 = 1 ∧ ((i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i))

/-- 1.1 Classification: every 1-truss is isomorphic to exactly one coordinate model, through a
unique frame-order isomorphism with `Fin (card T)`, which then carries dimension and face order to
those of `𝕋(card T, dim (end₋ T))`. -/
theorem OneTruss.existsUnique_orderIso_coord [Fintype T] [Nonempty T] (t : OneTruss T) :
    ∃! e : T ≃ Fin (Fintype.card T),
      (∀ a b, @LE.le T t.frame.toLE a b ↔ e a ≤ e b) ∧
      ∃ d : ℕ, d < 2 ∧ ∀ a b, (t.dim a : ℕ) = (d + e a) % 2 ∧
        (a ≤ b ↔ coordFaceLE (Fintype.card T) d (e a) (e b)) := by
  sorry

/-- 1.2 A **bordism** of 1-trusses: a nonempty relation, downward closed in the source and upward
closed in the target face order, that is a function on singular elements, the converse of a
function on regular elements, and bimonotone for the frame orders. -/
structure IsBordism (t : OneTruss T) (s : OneTruss S) (R : T → S → Prop) : Prop where
  nonempty : ∃ a b, R a b
  profunctor : ∀ a a' b b', a' ≤ a → R a b → b ≤ b' → R a' b'
  sing_fun : ∀ a ∈ t.sing, ∃! b, b ∈ s.sing ∧ R a b
  reg_cofun : ∀ b, s.dim b = 1 → ∃! a, t.dim a = 1 ∧ R a b
  bimono : ∀ a a' b b', @LT.lt T t.frame.toLT a a' → @LT.lt S s.frame.toLT b b' →
    ¬ (R a b' ∧ R a' b)

/-- 1.2 Singular determination: restriction to singular elements is a bijection from bordisms onto
the frame-monotone maps of singular elements that send every singular endpoint to the endpoint of
the target on the same side. -/
theorem nonempty_bordism_equiv_singMap [Fintype T] [Fintype S] [Nonempty T] [Nonempty S]
    (t : OneTruss T) (s : OneTruss S) :
    ∃ e : {R // IsBordism t s R} ≃
        {f : t.sing → s.sing //
          (∀ a b : t.sing, @LE.le T t.frame.toLE a.1 b.1 → @LE.le S s.frame.toLE (f a).1 (f b).1) ∧
          (∀ a : t.sing, (∀ a' : T, @LE.le T t.frame.toLE a.1 a') →
            ∀ b' : S, @LE.le S s.frame.toLE (f a).1 b') ∧
          (∀ a : t.sing, (∀ a' : T, @LE.le T t.frame.toLE a' a.1) →
            ∀ b' : S, @LE.le S s.frame.toLE b' (f a).1)},
      ∀ (R : {R // IsBordism t s R}) (a : t.sing), R.1 a.1 ((e R).1 a).1 := by
  sorry

/-- 1.2 Open 1-trusses: bordisms between open 1-trusses with `k` and `l` singular elements
correspond to monotone maps `Fin k → Fin l`, the morphisms of the augmented simplex category. -/
theorem nonempty_bordism_equiv_orderHom_of_open [Fintype T] [Fintype S] [Nonempty T]
    [Nonempty S] (t : OneTruss T) (s : OneTruss S) {k l : ℕ}
    (ht : ∀ a, t.dim a = 0 → ∃ a₁ a₂, t.dim a₁ = 1 ∧ t.dim a₂ = 1 ∧
      @LT.lt T t.frame.toLT a₁ a ∧ @LT.lt T t.frame.toLT a a₂)
    (hs : ∀ b, s.dim b = 0 → ∃ b₁ b₂, s.dim b₁ = 1 ∧ s.dim b₂ = 1 ∧
      @LT.lt S s.frame.toLT b₁ b ∧ @LT.lt S s.frame.toLT b b₂)
    (hk : Nat.card t.sing = k) (hl : Nat.card s.sing = l) :
    Nonempty ({R // IsBordism t s R} ≃ (Fin k →o Fin l)) := by
  sorry

end TauCetiRoadmap.Trusses
