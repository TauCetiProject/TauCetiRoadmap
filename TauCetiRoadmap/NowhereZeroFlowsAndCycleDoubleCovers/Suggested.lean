import Mathlib
import TauCeti.Combinatorics.Graph.Bipartition
import TauCeti.Combinatorics.Graph.Connectivity.Component
import TauCeti.Combinatorics.Graph.Connectivity.Walk.Basic
import TauCeti.Combinatorics.Graph.Incidence.Basic
import TauCeti.Combinatorics.Graph.LineGraph
import TauCeti.Combinatorics.Graph.Orientation.Cochains
import TauCeti.Combinatorics.Graph.Regular
import TauCeti.Combinatorics.Graph.Serre.Cycle.Basic
import TauCeti.Combinatorics.Graph.Serre.OfGraph.Basic
import TauCeti.Combinatorics.Matroid.TuttePolynomial
import TauCeti.Combinatorics.SimpleGraph.Connectivity.Connected

/-!
# Nowhere-zero flows and cycle double covers: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems and the statements its layers rest on against the pinned Mathlib and Tau Ceti,
each with `sorry`, together with the definitions they need; every definition has a real body.
Every headline theorem of the README is statable at the pins and is stated here. The README's
remaining targets, API lists and Checks are not restated.

A multigraph is Mathlib's `Graph α β`, with vertex set `V(G)` and edge set `E(G)`. Flows are taken
relative to a Tau Ceti orientation `G.Orientation`, cycles are Tau Ceti's `Graph.Walk.IsCycle`,
and a multigraph is bridgeless when no edge satisfies Mathlib's `Graph.IsBridge`.
-/

noncomputable section

open Graph Polynomial
open scoped Finset

namespace TauCetiRoadmap.NowhereZeroFlowsAndCycleDoubleCovers

variable {α β : Type*} {G : Graph α β}

/-! ## Layer 1: flows on multigraphs -/

section Flows

variable {A : Type*} [AddCommGroup A]

open Classical in
/-- 1.1 The boundary of an edge function at a vertex `x`: one sum over all edges `e`, whose term is
`f e` if `x` is the tail of `e`, minus `f e` if `x` is its head. A loop contributes nothing. -/
def boundary (o : G.Orientation) (f : E(G) → A) (x : V(G)) : A :=
  ∑ᶠ e : E(G), ((if o.tail e = x then f e else 0) - if o.head e = x then f e else 0)

/-- 1.1 An `A`-flow: the boundary vanishes at every vertex. -/
def IsFlow (o : G.Orientation) (f : E(G) → A) : Prop :=
  ∀ x, boundary o f x = 0

variable (A) in
/-- 1.1 The additive group of `A`-flows of a multigraph with finitely many edges. -/
def flows [Finite E(G)] (o : G.Orientation) : AddSubgroup (E(G) → A) where
  carrier := {f | IsFlow o f}
  zero_mem' x := by simp [boundary]
  add_mem' {f g} hf hg x := by
    refine Eq.trans ?_ ((congrArg₂ (· + ·) (hf x) (hg x)).trans (add_zero 0))
    simp only [boundary]
    rw [← finsum_add_distrib (Set.toFinite _) (Set.toFinite _)]
    refine finsum_congr fun e ↦ ?_
    simp only [Pi.add_apply]
    split_ifs <;> abel
  neg_mem' {f} hf x := by
    refine Eq.trans ?_ ((congrArg Neg.neg (hf x)).trans neg_zero)
    simp only [boundary]
    rw [← finsum_neg_distrib]
    refine finsum_congr fun e ↦ ?_
    simp only [Pi.neg_apply]
    split_ifs <;> abel

/-- 1.1 The boundary is the transpose of Tau Ceti's edge differential, the potential at the tail
minus the potential at the head. -/
theorem finsum_smul_boundary {R : Type*} [Ring R] [Module R A] [Finite E(G)] (o : G.Orientation)
    (g : V(G) → R) (f : E(G) → A) :
    ∑ᶠ x, g x • boundary o f x = ∑ᶠ e, edgeDifferential o.tail o.head g e • f e := by
  sorry

/-- 1.2 Reversing some edges and negating the function on them does not change the boundary. -/
theorem boundary_reverseOn (o : G.Orientation) (p : E(G) → Prop) [DecidablePred p]
    (f : E(G) → A) :
    boundary (o.reverseOn p) (fun e ↦ if p e then -f e else f e) = boundary o f := by
  sorry

/-- 1.2 `G` has a nowhere-zero `A`-flow, for some orientation. -/
def HasNowhereZeroFlow (G : Graph α β) (A : Type*) [AddCommGroup A] : Prop :=
  ∃ (o : G.Orientation) (f : E(G) → A), IsFlow o f ∧ ∀ e, f e ≠ 0

/-- 1.2 The existence of a nowhere-zero flow does not depend on the orientation. -/
theorem hasNowhereZeroFlow_iff_forall :
    HasNowhereZeroFlow G A ↔
      ∀ o : G.Orientation, ∃ f : E(G) → A, IsFlow o f ∧ ∀ e, f e ≠ 0 := by
  sorry

/-- 1.3 A flow vanishes on every bridge. -/
theorem IsFlow.eq_zero_of_isBridge [Finite E(G)] {o : G.Orientation} {f : E(G) → A}
    (hf : IsFlow o f) {e : E(G)} (he : G.IsBridge e) : f e = 0 := by
  sorry

end Flows

/-- 1.6 An even edge set: every vertex meets an even number of its edges that are not loops. -/
def IsEvenEdgeSet (G : Graph α β) (F : Set β) : Prop :=
  F ⊆ E(G) ∧ ∀ x ∈ V(G), Even ((G.restrict F).nonloopIncidenceCount x)

/-- 1.6 The `ZMod 2`-flows are the functions whose support is an even edge set. -/
theorem isFlow_zmod_two_iff [Finite E(G)] (o : G.Orientation) (f : E(G) → ZMod 2) :
    IsFlow o f ↔ IsEvenEdgeSet G {e | ∃ h : e ∈ E(G), f ⟨e, h⟩ ≠ 0} := by
  sorry

/-- 1.7 The edge set of a cycle. A loop is a cycle, and so are two parallel edges. -/
def IsCycleEdgeSet (G : Graph α β) (C : Set β) : Prop :=
  ∃ (x : α) (p : G.Walk x x), p.IsCycle ∧ {e | e ∈ p.edges} = C

/-- 1.7 Veblen's theorem: a set of edges is even exactly when it is a union of finitely many
pairwise disjoint cycles. -/
theorem isEvenEdgeSet_iff_exists_cycles [Finite E(G)] {F : Set β} :
    IsEvenEdgeSet G F ↔ ∃ (n : ℕ) (C : Fin n → Set β), (∀ i, IsCycleEdgeSet G (C i)) ∧
      Pairwise (fun i j ↦ Disjoint (C i) (C j)) ∧ ⋃ i, C i = F := by
  sorry

/-! ### 1.8 Contraction -/

/-- 1.8 The contraction `G / F`: its vertices are the components of the spanning subgraph with edge
set `F`, and its edges are the edges of `G` outside `F`, each joining the components of its ends.
Contracting every edge that is not a bridge gives Tau Ceti's `Graph.bridgeForest`. -/
def contract (G : Graph α β) (F : Set β) : Graph (G.restrict F).ConnectedComponent β where
  vertexSet := Set.univ
  IsLink e C D := e ∉ F ∧ ∃ x ∈ V(C.val), ∃ y ∈ V(D.val), G.IsLink e x y
  isLink_symm _ _ := ⟨fun _ _ ⟨he, x, hx, y, hy, h⟩ ↦ ⟨he, y, hy, x, hx, h.symm⟩⟩
  eq_or_eq_of_isLink_of_isLink := by
    rintro e C D C' D' ⟨-, x, hx, y, _, h⟩ ⟨-, x', hx', y', hy', h'⟩
    obtain rfl | rfl := h.left_eq_or_eq h'
    · exact .inl (ConnectedComponent.eq_of_mem_of_mem hx hx')
    · exact .inr (ConnectedComponent.eq_of_mem_of_mem hx hy')
  left_mem_of_isLink _ _ _ _ := Set.mem_univ _

/-- 1.8 An edge of `G / F` is an edge of `G`. -/
theorem mem_edgeSet_of_mem_edgeSet_contract {F : Set β} {e : β} (he : e ∈ E(contract G F)) :
    e ∈ E(G) := by
  obtain ⟨_, _, -, _, -, _, -, h⟩ := exists_isLink_of_mem_edgeSet he
  exact h.edge_mem

/-- 1.8 The orientation of `G / F` that an orientation of `G` induces. -/
def contractOrientation (o : G.Orientation) (F : Set β) : (contract G F).Orientation where
  tail e := ⟨(G.restrict F).connectedComponentOf
    (o.tail ⟨e, mem_edgeSet_of_mem_edgeSet_contract e.property⟩) (Subtype.property _),
    Set.mem_univ _⟩
  head e := ⟨(G.restrict F).connectedComponentOf
    (o.head ⟨e, mem_edgeSet_of_mem_edgeSet_contract e.property⟩) (Subtype.property _),
    Set.mem_univ _⟩
  isLink e := by
    obtain ⟨_, _, he, -⟩ := exists_isLink_of_mem_edgeSet e.property
    exact ⟨he, _, mem_vertexSet_connectedComponentOf_self _, _, mem_vertexSet_connectedComponentOf_self _,
      o.isLink ⟨e, mem_edgeSet_of_mem_edgeSet_contract e.property⟩⟩

/-- 1.8 Contraction neither creates nor destroys bridges among the remaining edges. -/
theorem isBridge_contract_iff {F : Set β} {e : β} (he : e ∉ F) :
    (contract G F).IsBridge e ↔ G.IsBridge e := by
  sorry

/-- 1.8 The flows of `G / F` are exactly the restrictions of the flows of `G`. -/
theorem isFlow_contractOrientation_iff {A : Type*} [AddCommGroup A] [Finite E(G)]
    (o : G.Orientation) (F : Set β) (g : E(contract G F) → A) :
    IsFlow (contractOrientation o F) g ↔ ∃ f : E(G) → A, IsFlow o f ∧
      ∀ e : E(contract G F), f ⟨e, mem_edgeSet_of_mem_edgeSet_contract e.property⟩ = g e := by
  sorry

/-! ### 1.9 The cycle modules -/

/-- 1.9 The boundary with values in a ring `R`, for the default orientation of `G`, is the negative
of the incidence boundary of the positive darts of `G.toSerreGraph`. So the `R`-flows are the
elements of the kernel of the latter: Tau Ceti's cycle lattice for `R = ℤ` and its binary cycle
space for `R = ZMod 2`. -/
theorem boundary_ofEdgeEnds_eq_neg_incidenceBoundary {R : Type*} [Ring R] [Finite E(G)]
    (c : ({d : G.toSerreGraph.E | d.2 = true} : Set G.toSerreGraph.E) →₀ R) (x : V(G)) :
    boundary (Orientation.ofEdgeEnds G) (fun e ↦ c ⟨(e, true), rfl⟩) x =
      -G.toSerreGraph.incidenceBoundary {d | d.2 = true} R c x := by
  sorry

/-- 1.9 The number of flows: `|A| ^ (|E| - |V| + c)`, with `c` the number of components. -/
theorem natCard_flows_mul {A : Type*} [AddCommGroup A] [Finite A] [Finite V(G)] [Finite E(G)]
    (o : G.Orientation) :
    Nat.card (flows A o) * Nat.card A ^ Nat.card V(G) =
      Nat.card A ^ (Nat.card E(G) + G.componentCount) := by
  sorry

/-! ## Layer 2: nowhere-zero flows -/

/-- 2.1 The flow polynomial `∑_{S ⊆ E(G)} (-1)^(|E(G)| - |S|) X^(|S| - |V(G)| + c(S))`, where `c(S)`
is the number of components of the spanning subgraph with edge set `S`. -/
def flowPolynomial (G : Graph α β) [Finite E(G)] : ℤ[X] :=
  ∑ S ∈ (Set.toFinite E(G)).toFinset.powerset,
    (-1) ^ (Nat.card E(G) - #S) *
      X ^ (#S + (G.restrict (S : Set β)).componentCount - Nat.card V(G))

/-- 2.1 Tutte: the number of nowhere-zero `A`-flows is the value of the flow polynomial at the order
of the finite group `A`. -/
theorem natCard_nowhereZeroFlow [Finite V(G)] [Finite E(G)] {A : Type*} [AddCommGroup A]
    [Finite A] (o : G.Orientation) :
    (Nat.card {f : E(G) → A // IsFlow o f ∧ ∀ e, f e ≠ 0} : ℤ) =
      (flowPolynomial G).eval (Nat.card A : ℤ) := by
  sorry

/-- 2.2 Tutte: only the order of the group matters. -/
theorem hasNowhereZeroFlow_congr_of_card_eq [Finite V(G)] [Finite E(G)] {A B : Type*}
    [AddCommGroup A] [AddCommGroup B] [Finite A] [Finite B] (h : Nat.card A = Nat.card B) :
    HasNowhereZeroFlow G A ↔ HasNowhereZeroFlow G B := by
  sorry

/-- 2.3 Tutte: for `k ≥ 1`, nowhere-zero `ZMod k`-flows and integer flows with values between
`-(k - 1)` and `k - 1` that are nowhere `0` exist for the same multigraphs. -/
theorem hasNowhereZeroFlow_zmod_iff [Finite V(G)] [Finite E(G)] {k : ℕ} (hk : 0 < k) :
    HasNowhereZeroFlow G (ZMod k) ↔
      ∃ (o : G.Orientation) (f : E(G) → ℤ), IsFlow o f ∧ ∀ e, 0 < |f e| ∧ |f e| < k := by
  sorry

/-- 2.4 `G` has a nowhere-zero `(ℤ/2)^k`-flow exactly when its edge set is a union of `k` even
sets. -/
theorem hasNowhereZeroFlow_pi_zmod_two_iff [Finite E(G)] (k : ℕ) :
    HasNowhereZeroFlow G (Fin k → ZMod 2) ↔
      ∃ F : Fin k → Set β, (∀ i, IsEvenEdgeSet G (F i)) ∧ ⋃ i, F i = E(G) := by
  sorry

/-- 2.4 A cubic multigraph has a nowhere-zero `ℤ/3`-flow exactly when it is bipartite. -/
theorem hasNowhereZeroFlow_zmod_three_iff_of_cubic [Finite V(G)] [Finite E(G)] [G.Loopless]
    (h3 : G.IsRegularOfDegree 3) :
    HasNowhereZeroFlow G (ZMod 3) ↔ ∃ L R, G.IsBipartition L R := by
  sorry

/-- 2.4 A cubic multigraph has a nowhere-zero `(ℤ/2)²`-flow exactly when it has a proper edge
colouring with three colours. -/
theorem hasNowhereZeroFlow_pi_two_zmod_two_iff_of_cubic [Finite E(G)] [G.Loopless]
    (h3 : G.IsRegularOfDegree 3) :
    HasNowhereZeroFlow G (Fin 2 → ZMod 2) ↔ Nonempty (G.EdgeColoring (Fin 3)) := by
  sorry

/-- 2.5 The flow polynomial of a simple graph as a value of the Tutte polynomial of its cycle
matroid `M`: `(-1)^(|E| - |V| + c) T_M(0, 1 - X)`. -/
theorem flowPolynomial_ofSimpleGraph {V : Type*} [Finite V] (H : SimpleGraph V)
    (M : Matroid (Sym2 V)) [M.Finite] (hE : M.E = H.edgeSet)
    (hM : ∀ I, M.Indep I ↔ I ⊆ H.edgeSet ∧ (SimpleGraph.fromEdgeSet I).IsAcyclic) :
    flowPolynomial (Graph.ofSimpleGraph H) =
      (-1) ^ (Nat.card H.edgeSet + SimpleGraph.numComponents H.edgeSet - Nat.card V) *
        MvPolynomial.aeval ![0, 1 - X] M.tuttePolynomial := by
  sorry

/-! ## Layer 3: the 6-flow and 8-flow theorems -/

/-- 3.1 The inductive statement of DeVos and Nurse, for a second factor `B` with at least three
elements whose automorphisms permute the nonzero elements transitively: a connected bridgeless
multigraph has a nowhere-zero `ℤ/2 × B`-flow whose first coordinate vanishes at a given vertex. -/
theorem exists_isFlow_zmod_two_isFlow [Finite V(G)] [Finite E(G)] (hconn : G.Connected)
    (hG : ∀ e, ¬ G.IsBridge e) (o : G.Orientation) {u : α} (hu : u ∈ V(G))
    {B : Type*} [AddCommGroup B] (hB : 3 ≤ ENat.card B)
    (haut : ∀ b c : B, b ≠ 0 → c ≠ 0 → ∃ φ : B ≃+ B, φ b = c) :
    ∃ (f₂ : E(G) → ZMod 2) (f : E(G) → B), IsFlow o f₂ ∧ IsFlow o f ∧
      (∀ e, f₂ e ≠ 0 ∨ f e ≠ 0) ∧ ∀ e : E(G), G.Inc e u → f₂ e = 0 := by
  sorry

/-- 3.2 Seymour's 6-flow theorem. -/
theorem hasNowhereZeroFlow_zmod_six [Finite V(G)] [Finite E(G)] (hG : ∀ e, ¬ G.IsBridge e) :
    HasNowhereZeroFlow G (ZMod 6) := by
  sorry

/-- 3.3 Jaeger's 8-flow theorem. -/
theorem hasNowhereZeroFlow_pi_three_zmod_two [Finite V(G)] [Finite E(G)]
    (hG : ∀ e, ¬ G.IsBridge e) : HasNowhereZeroFlow G (Fin 3 → ZMod 2) := by
  sorry

/-! ## Layer 4: even covers and cycle double covers -/

/-- 4.1 A `k`-fold even cover: a family of even sets with every edge in exactly `k` members. -/
def IsEvenCover (G : Graph α β) (k : ℕ) {n : ℕ} (F : Fin n → Set β) : Prop :=
  (∀ i, IsEvenEdgeSet G (F i)) ∧ ∀ e ∈ E(G), Nat.card {i // e ∈ F i} = k

/-- 4.1 A cycle double cover: a family of cycles with every edge in exactly two members. -/
def IsCycleDoubleCover (G : Graph α β) {n : ℕ} (C : Fin n → Set β) : Prop :=
  (∀ i, IsCycleEdgeSet G (C i)) ∧ ∀ e ∈ E(G), Nat.card {i // e ∈ C i} = 2

/-- 4.2 `G` has a cycle double cover exactly when it has a 2-fold even cover. -/
theorem exists_isCycleDoubleCover_iff_exists_isEvenCover_two [Finite E(G)] :
    (∃ (n : ℕ) (C : Fin n → Set β), IsCycleDoubleCover G C) ↔
      ∃ (n : ℕ) (F : Fin n → Set β), IsEvenCover G 2 F := by
  sorry

/-- 4.3 A multigraph with a bridge has no cycle double cover. -/
theorem not_isCycleDoubleCover_of_isBridge {e : β} (he : G.IsBridge e) {n : ℕ}
    (C : Fin n → Set β) : ¬ IsCycleDoubleCover G C := by
  sorry

/-- 4.4 Bermond, Jackson and Jaeger: a bridgeless multigraph has seven even sets that cover every
edge exactly four times. -/
theorem exists_isEvenCover_four [Finite V(G)] [Finite E(G)] (hG : ∀ e, ¬ G.IsBridge e) :
    ∃ F : Fin 7 → Set β, IsEvenCover G 4 F := by
  sorry

/-- 4.6 The cubic expansion: a bridgeless multigraph `G` has a bridgeless cubic multigraph `H`, whose
vertices are the ends of the edges of `G` and whose edges are the edges of `G` and one more for each
end, such that every even set of `H` restricts to an even set of `G`. -/
theorem exists_cubic_expansion [Finite V(G)] [Finite E(G)] (hG : ∀ e, ¬ G.IsBridge e) :
    ∃ H : Graph (E(G) × Bool) (E(G) ⊕ E(G) × Bool), H.Loopless ∧ H.IsRegularOfDegree 3 ∧
      (∀ e, ¬ H.IsBridge e) ∧ E(H) = Set.univ ∧
      ∀ F, IsEvenEdgeSet H F → IsEvenEdgeSet G (Subtype.val '' (Sum.inl ⁻¹' F)) := by
  sorry

/-! ## Layer 5: the cycle double cover theorem -/

open Classical in
/-- 5.1 The local label of the edge `e` at the vertex `v`, for a choice of two of the edges at every
vertex: the value of `f` on the first chosen edge if `e` is the second one, and `0` otherwise. -/
def localLabel (f : E(G) → Fin 3 → ZMod 2) (a b : V(G) → E(G)) (v : V(G)) (e : E(G)) :
    Fin 3 → ZMod 2 :=
  if e = b v then f (a v) else 0

/-- 5.2 The consistency lemma. In a cubic multigraph with a nowhere-zero `(ℤ/2)³`-flow `f`, the sum
of the two local labels of every edge `e` is `t u + t v`, up to a multiple of `f e`, for a suitable
function `t` on the vertices; here `u` and `v` are the ends of `e`. -/
theorem exists_vertex_labels [Finite E(G)] [G.Loopless] (h3 : G.IsRegularOfDegree 3)
    (o : G.Orientation) {f : E(G) → Fin 3 → ZMod 2} (hf : IsFlow o f) (hf0 : ∀ e, f e ≠ 0)
    {a b : V(G) → E(G)} (ha : ∀ v, G.Inc (a v) v) (hb : ∀ v, G.Inc (b v) v)
    (hab : ∀ v, a v ≠ b v) :
    ∃ (t : V(G) → Fin 3 → ZMod 2) (ε : E(G) → ZMod 2), ∀ e,
      t (o.tail e) + t (o.head e) + ε e • f e =
        localLabel f a b (o.tail e) e + localLabel f a b (o.head e) e := by
  sorry

/-- 5.4 A bridgeless multigraph has a 2-fold even cover by eight even sets. -/
theorem exists_isEvenCover_two [Finite V(G)] [Finite E(G)] (hG : ∀ e, ¬ G.IsBridge e) :
    ∃ F : Fin 8 → Set β, IsEvenCover G 2 F := by
  sorry

/-- 5.4 The cycle double cover theorem: a finite multigraph has a cycle double cover exactly when it
has no bridge. -/
theorem exists_isCycleDoubleCover_iff [Finite V(G)] [Finite E(G)] :
    (∃ (n : ℕ) (C : Fin n → Set β), IsCycleDoubleCover G C) ↔ ∀ e, ¬ G.IsBridge e := by
  sorry

end TauCetiRoadmap.NowhereZeroFlowsAndCycleDoubleCovers
