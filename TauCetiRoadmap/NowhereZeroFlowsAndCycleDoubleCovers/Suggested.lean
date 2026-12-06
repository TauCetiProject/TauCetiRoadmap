import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Algebra.Order.Group.Int
import Mathlib.Combinatorics.Graph.Connected.EdgeCut
import Mathlib.Data.ZMod.Basic
import TauCeti.Combinatorics.Graph.Connectivity.Walk.Basic
import TauCeti.Combinatorics.Graph.Orientation.Basic

/-!
# Nowhere-zero flows and cycle double covers: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states suggested forms of the
roadmap's key definitions and headline theorems against the pinned Mathlib and Tau Ceti, each
theorem with `sorry`. It is not an exhaustive checklist: the README is definitive.

The statements use Mathlib's `Graph`, `Graph.IsBridge`, `Graph.IsLoopAt`, `Graph.incidenceSet`,
`Graph.loopSet` and `ZMod`, and Tau Ceti's multigraph orientations (`Graph.Orientation`) and walks
and cycles (`Graph.Walk`, `Graph.Walk.IsCycle`), all as they are at the Tau Ceti pin of this
repository. The README's *Exact supplier contracts* says how these forms translate to the Tau
Ceti declarations added since the pin.
-/

namespace Graph

variable {α β : Type*} {G : Graph α β}

/-! ## Layer 1: flows -/

namespace Orientation

open Classical in
/-- The boundary of an edge function at a vertex: the sum over the edges with tail `x` minus the
sum over the edges with head `x`. A loop contributes nothing. -/
noncomputable def boundary {A : Type*} [AddCommGroup A] (o : G.Orientation)
    (f : G.edgeSet → A) (x : G.vertexSet) : A :=
  (∑ᶠ (e : G.edgeSet), if o.tail e = x then f e else 0) -
    (∑ᶠ (e : G.edgeSet), if o.head e = x then f e else 0)

/-- An `A`-flow: the boundary vanishes at every vertex. -/
def IsFlow {A : Type*} [AddCommGroup A] (o : G.Orientation) (f : G.edgeSet → A) : Prop :=
  ∀ x, o.boundary f x = 0

/-- The boundary is the transpose of the potential difference along the edges. -/
theorem sum_mul_boundary {R : Type*} [CommRing R] [Finite G.vertexSet] [Finite G.edgeSet]
    (o : G.Orientation) (g : G.vertexSet → R) (f : G.edgeSet → R) :
    ∑ᶠ x, g x * o.boundary f x = ∑ᶠ e, (g (o.tail e) - g (o.head e)) * f e := by
  sorry

open Classical in
/-- Passing to another orientation and negating `f` on the edges whose direction changed maps
flows to flows. -/
theorem isFlow_reorient_iff {A : Type*} [AddCommGroup A] (o o' : G.Orientation)
    (f : G.edgeSet → A) :
    o'.IsFlow (fun e ↦ if o'.tail e = o.tail e then f e else -f e) ↔ o.IsFlow f := by
  sorry

/-- A flow vanishes on every bridge. -/
theorem IsFlow.eq_zero_of_isBridge {A : Type*} [AddCommGroup A] [Finite G.vertexSet]
    [Finite G.edgeSet] {o : G.Orientation} {f : G.edgeSet → A} (hf : o.IsFlow f)
    {e : G.edgeSet} (he : G.IsBridge e) : f e = 0 := by
  sorry

end Orientation

/-- `G` has a nowhere-zero `A`-flow for some orientation. -/
def HasNowhereZeroFlow (G : Graph α β) (A : Type*) [AddCommGroup A] : Prop :=
  ∃ (o : G.Orientation) (f : G.edgeSet → A), o.IsFlow f ∧ ∀ e, f e ≠ 0

/-- An even edge set: every vertex meets an even number of its non-loop edges. -/
def IsEvenEdgeSet (G : Graph α β) (F : Set β) : Prop :=
  F ⊆ G.edgeSet ∧ ∀ x ∈ G.vertexSet, Even ((G.incidenceSet x \ G.loopSet x) ∩ F).ncard

/-- The edge set of a cycle. -/
def IsCycleEdgeSet (G : Graph α β) (C : Set β) : Prop :=
  ∃ (x : α) (p : G.Walk x x), p.IsCycle ∧ {e | e ∈ p.edges} = C

/-- The existence of a nowhere-zero flow does not depend on the orientation. -/
theorem hasNowhereZeroFlow_iff_forall [Finite G.edgeSet] {A : Type*} [AddCommGroup A] :
    G.HasNowhereZeroFlow A ↔
      ∀ o : G.Orientation, ∃ f : G.edgeSet → A, o.IsFlow f ∧ ∀ e, f e ≠ 0 := by
  sorry

/-- The `ZMod 2`-flows are the indicator functions of the even edge sets. -/
theorem Orientation.isFlow_zmod_two_iff [Finite G.edgeSet] (o : G.Orientation)
    (f : G.edgeSet → ZMod 2) :
    o.IsFlow f ↔ G.IsEvenEdgeSet {e | ∃ h : e ∈ G.edgeSet, f ⟨e, h⟩ ≠ 0} := by
  sorry

/-- Veblen's theorem: an even set is a union of pairwise disjoint cycles. -/
theorem IsEvenEdgeSet.exists_cycles [Finite G.edgeSet] {F : Set β}
    (hF : G.IsEvenEdgeSet F) :
    ∃ (n : ℕ) (C : Fin n → Set β), (∀ i, G.IsCycleEdgeSet (C i)) ∧
      Pairwise (fun i j ↦ Disjoint (C i) (C j)) ∧ ⋃ i, C i = F := by
  sorry

/-! ## Layer 2: nowhere-zero flows -/

/-- Tutte: only the order of the group matters. -/
theorem hasNowhereZeroFlow_congr_of_card_eq [Finite G.vertexSet] [Finite G.edgeSet]
    {A B : Type*} [AddCommGroup A] [AddCommGroup B] [Finite A] [Finite B]
    (h : Nat.card A = Nat.card B) :
    G.HasNowhereZeroFlow A ↔ G.HasNowhereZeroFlow B := by
  sorry

/-- Tutte: nowhere-zero `ZMod k`-flows and integer `k`-flows. -/
theorem hasNowhereZeroFlow_zmod_iff [Finite G.vertexSet] [Finite G.edgeSet] {k : ℕ}
    (hk : 0 < k) :
    G.HasNowhereZeroFlow (ZMod k) ↔
      ∃ (o : G.Orientation) (f : G.edgeSet → ℤ), o.IsFlow f ∧ ∀ e, 0 < |f e| ∧ |f e| < k := by
  sorry

/-- Nowhere-zero `(ℤ/2)^k`-flows are covers by `k` even sets. -/
theorem hasNowhereZeroFlow_pi_zmod_two_iff [Finite G.edgeSet] (k : ℕ) :
    G.HasNowhereZeroFlow (Fin k → ZMod 2) ↔
      ∃ F : Fin k → Set β, (∀ i, G.IsEvenEdgeSet (F i)) ∧ ⋃ i, F i = G.edgeSet := by
  sorry

/-- A loopless multigraph in which every vertex meets three edges has a nowhere-zero
`(ℤ/2)²`-flow exactly when it has a proper edge colouring with three colours. -/
theorem hasNowhereZeroFlow_pi_two_zmod_two_iff_of_cubic [Finite G.edgeSet]
    (hloop : ∀ e x, ¬ G.IsLoopAt e x) (h3 : ∀ x ∈ G.vertexSet, (G.incidenceSet x).encard = 3) :
    G.HasNowhereZeroFlow (Fin 2 → ZMod 2) ↔
      ∃ c : G.edgeSet → Fin 3, ∀ (e e' : G.edgeSet) (x : α),
        e ≠ e' → G.Inc e.1 x → G.Inc e'.1 x → c e ≠ c e' := by
  sorry

/-! ## Layer 3: the 6-flow and 8-flow theorems -/

/-- Seymour's 6-flow theorem. -/
theorem hasNowhereZeroFlow_zmod_six [Finite G.vertexSet] [Finite G.edgeSet]
    (hG : ∀ e, ¬ G.IsBridge e) : G.HasNowhereZeroFlow (ZMod 6) := by
  sorry

/-- Jaeger's 8-flow theorem. -/
theorem hasNowhereZeroFlow_pi_three_zmod_two [Finite G.vertexSet] [Finite G.edgeSet]
    (hG : ∀ e, ¬ G.IsBridge e) : G.HasNowhereZeroFlow (Fin 3 → ZMod 2) := by
  sorry

/-! ## Layer 4: even covers and cycle double covers -/

/-- A `k`-fold even cover: every edge lies in exactly `k` members. -/
def IsEvenCover (G : Graph α β) (k : ℕ) {n : ℕ} (F : Fin n → Set β) : Prop :=
  (∀ i, G.IsEvenEdgeSet (F i)) ∧ ∀ e ∈ G.edgeSet, Nat.card {i // e ∈ F i} = k

/-- A cycle double cover: a family of cycles, every edge in exactly two members. -/
def IsCycleDoubleCover (G : Graph α β) {n : ℕ} (C : Fin n → Set β) : Prop :=
  (∀ i, G.IsCycleEdgeSet (C i)) ∧ ∀ e ∈ G.edgeSet, Nat.card {i // e ∈ C i} = 2

/-- A 2-fold even cover yields a cycle double cover. -/
theorem IsEvenCover.exists_isCycleDoubleCover [Finite G.edgeSet] {n : ℕ} {F : Fin n → Set β}
    (hF : G.IsEvenCover 2 F) : ∃ (m : ℕ) (C : Fin m → Set β), G.IsCycleDoubleCover C := by
  sorry

/-- Bermond–Jackson–Jaeger: seven even sets cover every edge exactly four times. -/
theorem exists_isEvenCover_four [Finite G.vertexSet] [Finite G.edgeSet]
    (hG : ∀ e, ¬ G.IsBridge e) : ∃ F : Fin 7 → Set β, G.IsEvenCover 4 F := by
  sorry

/-- A multigraph with a bridge has no cycle double cover. -/
theorem not_isCycleDoubleCover_of_isBridge {e : β} (he : G.IsBridge e) {n : ℕ}
    (C : Fin n → Set β) : ¬ G.IsCycleDoubleCover C := by
  sorry

/-! ## Layer 5: the cycle double cover theorem -/

/-- The cubic case: no loops, and every vertex meets exactly three edges. -/
theorem exists_isCycleDoubleCover_of_cubic [Finite G.vertexSet] [Finite G.edgeSet]
    (hG : ∀ e, ¬ G.IsBridge e) (hloop : ∀ e x, ¬ G.IsLoopAt e x)
    (h3 : ∀ x ∈ G.vertexSet, (G.incidenceSet x).encard = 3) :
    ∃ (n : ℕ) (C : Fin n → Set β), G.IsCycleDoubleCover C := by
  sorry

/-- The cycle double cover theorem. -/
theorem exists_isCycleDoubleCover_iff [Finite G.vertexSet] [Finite G.edgeSet] :
    (∃ (n : ℕ) (C : Fin n → Set β), G.IsCycleDoubleCover C) ↔ ∀ e, ¬ G.IsBridge e := by
  sorry

end Graph
