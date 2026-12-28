module

public import Mathlib

/-!
# Finite trusses, labelled zigzags and strict normalization: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib, each with `sorry`, together with the few
definitions they need; every definition has a real body: the classification of 1-trusses and the
singular determination of bordisms (§§1.1–1.2), and the strict normal form of one labelled 1-truss
bundle (§3.1).

A 1-truss is a finite nonempty type whose `PartialOrder` instance is the face order `⊴`, in which
an open interval (regular, dimension `1`) lies below the points (singular, dimension `0`) in its
closure, with a dimension map and a second, bundled linear order, the frame order. A bordism is a
relation `T → S → Prop`, downward closed in its source and upward closed in its target for the face
orders. A 1-truss bundle is a total poset over a base poset whose fibres are 1-trusses and whose
fibre transitions are bordisms.

Not statable at the pins:
* the equivalences of open 1-trusses with `AugmentedSimplexCategory` and of closed ones with its
  opposite (§1.2), the bundle classification and the iterated classification of `n`-trusses
  (§§2.1–2.2), and the comparison of open labelled 1-trusses with zigzags (§2.3): each is a
  statement about the categories `TBord` and `LBord C` of §§1.2–1.3, which Mathlib lacks and
  whose composition laws are themselves targets of the roadmap;
* the normal form of labelled `n`-trusses (§3.2): it needs `n`-trusses, towers of bundles whose
  total posets change from stage to stage, for which the pins have no carrier. Its route rests on
  the one-stage normal form stated here.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.Trusses

universe u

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
theorem exists_bordism_equiv_singMap [Fintype T] [Fintype S] [Nonempty T] [Nonempty S]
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

open CategoryTheory

/-! ## Layer 2: bundles, towers and zigzags -/

/-- 2.1 A **1-truss bundle** over a poset `B` with total poset `T`: a monotone projection, a 1-truss
structure on each fibre with the face order restricted from `T`, such that for every `x ≤ y` the
order of `T` between the fibres over `x` and over `y` is a bordism. -/
structure OneTrussBundle (B T : Type*) [PartialOrder B] [PartialOrder T] where
  /-- The projection to the base. -/
  proj : T →o B
  /-- The 1-truss structure of each fibre. -/
  fibre : ∀ x : B, OneTruss {a : T // proj a = x}
  /-- The fibre transitions are bordisms. -/
  bordism : ∀ x y : B, x ≤ y → IsBordism (fibre x) (fibre y) (fun a b => a.1 ≤ b.1)

/-! ## Layer 3: strict normalization -/

/-- 3.1 A **labelled coarsening** `q : (p, L) → (p', L')` of `C`-labelled 1-truss bundles over the
same base: a surjective monotone map of total posets over the base that sends regular elements to
regular ones and is monotone for the frame order of each fibre, with `L = q ⋙ L'` as functors (an
equality, not an isomorphism). -/
def IsLabelledCoarsening {B T T' C : Type*} [PartialOrder B] [PartialOrder T] [PartialOrder T']
    [Category C] (p : OneTrussBundle B T) (L : T ⥤ C) (p' : OneTrussBundle B T') (L' : T' ⥤ C)
    (q : T →o T') : Prop :=
  (∀ a, p'.proj (q a) = p.proj a) ∧ Function.Surjective q ∧
  (∀ (x : B) (a : {a : T // p.proj a = x}) (ha : p'.proj (q a.1) = x),
    (p.fibre x).dim a = 1 → (p'.fibre x).dim ⟨q a.1, ha⟩ = 1) ∧
  (∀ (x : B) (a b : {a : T // p.proj a = x}) (ha : p'.proj (q a.1) = x)
    (hb : p'.proj (q b.1) = x), @LE.le _ (p.fibre x).frame.toLE a b →
      @LE.le _ (p'.fibre x).frame.toLE ⟨q a.1, ha⟩ ⟨q b.1, hb⟩) ∧
  L = q.monotone.functor ⋙ L'

/-- 3.1 Strict normal form: every `C`-labelled 1-truss bundle over a finite poset has a terminal
labelled coarsening, one through which every labelled coarsening factors by a unique labelled
coarsening. -/
theorem exists_terminal_labelledCoarsening {B : Type*} {T : Type u} {C : Type*} [PartialOrder B]
    [Fintype B] [PartialOrder T] [Fintype T] [Category C] (p : OneTrussBundle B T) (L : T ⥤ C) :
    ∃ (N : Type u) (_ : PartialOrder N) (pN : OneTrussBundle B N) (LN : N ⥤ C) (q : T →o N),
      IsLabelledCoarsening p L pN LN q ∧
      ∀ (D : Type u) (_ : PartialOrder D) (pD : OneTrussBundle B D) (LD : D ⥤ C) (r : T →o D),
        IsLabelledCoarsening p L pD LD r →
          ∃! h : D →o N, IsLabelledCoarsening pD LD pN LN h ∧ h.comp r = q := by
  sorry

end TauCetiRoadmap.Trusses
