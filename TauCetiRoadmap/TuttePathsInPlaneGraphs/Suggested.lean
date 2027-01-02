module

public import Mathlib.Combinatorics.SimpleGraph.Hamiltonian
public import TauCeti.Combinatorics.SimpleGraph.Connectivity.Vertex.Connectivity
public import TauCeti.GroupTheory.Perm.OrbitCount.Basic

/-!
# Tutte paths in plane graphs: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body.

Graphs are Mathlib's `SimpleGraph V` on a finite type. A plane graph is a graph with a rotation
system of genus `0`, a permutation of `SimpleGraph.Dart`; rotation systems, the reversal of darts
and twice the genus are the definitions of EdgeSeparatorsOfMinorSparseGraphs §3.1, restated here
because a roadmap file imports no other. Faces are the cycles of `σ * dartReversal G`, and every
theorem is stated for an arbitrary face, which plays the role of the outer face of the sources. The
Tutte conditions are stated on vertex sets, through the components of `G − S` and their attachments;
the README compares them with the bridges of a subgraph.

The headline theorems stated here are Ozeki's theorem (4.1, statements (I), (II-a) and (II-b)),
Thomassen's theorem (4.2), the Hamiltonian-connectedness of 4-connected planar graphs (5.1),
Tutte's theorem (5.2), the Hamilton cycles through two edges of a face (5.3), the theorems of Thomas
and Yu on two edges of an arc and three edges of a face, with the Hamilton cycles through three
edges of a face with at least four edges (6.1, 6.2), and Sanders' theorem (6.3). All are statable at
the pins.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.TuttePathsInPlaneGraphs

open SimpleGraph

variable {V : Type*}

/-! ## Layer 1: bridges and Tutte subgraphs -/

/-- 1.1 The attachments on a vertex set `S` of a vertex set `K`: the vertices of `S` with a
neighbour in `K`. For a component `K` of `G − S` these are the attachments of its bridge. -/
def attachments (G : SimpleGraph V) (S K : Set V) : Set V :=
  {s | s ∈ S ∧ ∃ k ∈ K, G.Adj k s}

/-- 1.2 `S` is a Tutte set: every component of `G − S` has at most three attachments on `S`. -/
def IsTutteSet (G : SimpleGraph V) (S : Set V) : Prop :=
  ∀ c : (G.induce Sᶜ).ConnectedComponent, (attachments G S (Subtype.val '' c.supp)).ncard ≤ 3

/-- 1.2 `S` is a `W`-Tutte set: it is a Tutte set, and every component of `G − S` containing an end
of an edge of `W` has at most two attachments on `S`. -/
def IsRelTutteSet (G : SimpleGraph V) (W : G.Subgraph) (S : Set V) : Prop :=
  IsTutteSet G S ∧ ∀ c : (G.induce Sᶜ).ConnectedComponent,
    (∃ e ∈ W.edgeSet, ∃ k ∈ Subtype.val '' c.supp, k ∈ e) →
      (attachments G S (Subtype.val '' c.supp)).ncard ≤ 2

/-! ## Layer 2: plane graphs -/

/-- The reversal of darts as a permutation (EdgeSeparatorsOfMinorSparseGraphs §3.1). -/
def dartReversal (G : SimpleGraph V) : Equiv.Perm G.Dart :=
  Function.Involutive.toPerm SimpleGraph.Dart.symm SimpleGraph.Dart.symm_involutive

/-- A rotation system: a permutation of the darts that keeps the vertex at which each dart starts,
under which any two darts starting at a common vertex lie in one cycle
(EdgeSeparatorsOfMinorSparseGraphs §3.1). -/
def IsRotationSystem (G : SimpleGraph V) (σ : Equiv.Perm G.Dart) : Prop :=
  (∀ d, (σ d).fst = d.fst) ∧ ∀ d d' : G.Dart, d.fst = d'.fst → σ.SameCycle d d'

/-- Twice the genus of a rotation system, `2c − n + e − F`, where `c` counts the components and `F`
the cycles of the face permutation together with the isolated vertices
(EdgeSeparatorsOfMinorSparseGraphs §3.1). -/
def twiceRotationGenus (G : SimpleGraph V) (σ : Equiv.Perm G.Dart) : ℤ :=
  2 * (Nat.card G.ConnectedComponent : ℤ) - Nat.card V + G.edgeSet.ncard -
    (TauCeti.orbitCount (σ * dartReversal G) + {v : V | ∀ w, ¬ G.Adj v w}.ncard)

/-- 2.1 A plane rotation: a rotation system of genus `0`. -/
def IsPlaneRotation (G : SimpleGraph V) (σ : Equiv.Perm G.Dart) : Prop :=
  IsRotationSystem G σ ∧ twiceRotationGenus G σ = 0

/-- 2.1 The face permutation `σ * dartReversal G`: the face successor of the dart from `u` to `v`
is the image under `σ` of the dart from `v` to `u`. -/
def facePerm (G : SimpleGraph V) (σ : Equiv.Perm G.Dart) : Equiv.Perm G.Dart :=
  σ * dartReversal G

/-- 2.1 The face subgraph of a dart: the vertices and edges of the darts of its face. -/
def faceSubgraph {G : SimpleGraph V} (σ : Equiv.Perm G.Dart) (d : G.Dart) : G.Subgraph :=
  ⨆ (d' : G.Dart) (_ : (facePerm G σ).SameCycle d d'), G.subgraphOfAdj d'.adj

/-- 2.1 An arc of the face of `d`: a walk that starts at the first vertex of a dart `d₀` of that
face and whose darts are `d₀` and its successors under the face permutation. -/
def IsFacialSegment {G : SimpleGraph V} (σ : Equiv.Perm G.Dart) (d : G.Dart) {u v : V}
    (q : G.Walk u v) : Prop :=
  ∃ d₀ : G.Dart, (facePerm G σ).SameCycle d d₀ ∧ d₀.fst = u ∧
    q.darts = List.ofFn fun i : Fin q.length => (facePerm G σ ^ (i : ℕ)) d₀

/-! ## Layer 4: Tutte paths through an edge of a face -/

/-- 4.1 (I), Ozeki's form of Thomassen's theorem (Ozeki 2014, Theorem 1.2 (I)). In a connected
plane graph, let `x` be a vertex and `e` an edge of the face `C` of `d`, and `y ≠ x` any vertex. If
some `x`–`y` path passes through `e`, some `C`-Tutte `x`–`y` path passes through `e`. -/
theorem exists_relTutte_path_of_face [Fintype V] {G : SimpleGraph V} (hG : G.Connected)
    {σ : Equiv.Perm G.Dart} (hσ : IsPlaneRotation G σ) (d : G.Dart) {x y : V}
    (hx : x ∈ (faceSubgraph σ d).verts) (hxy : x ≠ y) {e : Sym2 V}
    (he : e ∈ (faceSubgraph σ d).edgeSet) (hp : ∃ p : G.Walk x y, p.IsPath ∧ e ∈ p.edges) :
    ∃ p : G.Walk x y, p.IsPath ∧ e ∈ p.edges ∧
      IsRelTutteSet G (faceSubgraph σ d) {v | v ∈ p.support} := by
  sorry

/-- 4.1 (II-a) (Ozeki 2014, Theorem 1.2 (II-a)). If `q` is a subpath of the face of `d`, in either
direction, from `z` to `y` through a vertex `x ∉ {y, z}`, some `x`–`y` path avoids `z` and together
with `z` forms a `q`-Tutte set. -/
theorem exists_relTutte_path_avoiding_one [Fintype V] {G : SimpleGraph V} (hG : G.Connected)
    {σ : Equiv.Perm G.Dart} (hσ : IsPlaneRotation G σ) (d : G.Dart) {x y z : V}
    (q : G.Walk z y) (hq : q.IsPath)
    (hqC : IsFacialSegment σ d q ∨ IsFacialSegment σ d q.reverse) (hx : x ∈ q.support)
    (hxy : x ≠ y) (hzx : z ≠ x) :
    ∃ p : G.Walk x y, p.IsPath ∧ z ∉ p.support ∧
      IsRelTutteSet G q.toSubgraph (insert z {v | v ∈ p.support}) := by
  sorry

/-- 4.1 (II-b), the statement (2.4) of Thomas and Yu (Ozeki 2014, Theorem 1.2 (II-b)). If
`z₁ ≠ z₂` are vertices of the face of `d` and `q` is a subpath of that face, in either direction,
from `x` to `y ≠ x` avoiding both, some `x`–`y` path avoids `z₁` and `z₂` and together with them
forms a `q`-Tutte set. -/
theorem exists_relTutte_path_avoiding_two [Fintype V] {G : SimpleGraph V} (hG : G.Connected)
    {σ : Equiv.Perm G.Dart} (hσ : IsPlaneRotation G σ) (d : G.Dart) {x y z₁ z₂ : V}
    (q : G.Walk x y) (hq : q.IsPath)
    (hqC : IsFacialSegment σ d q ∨ IsFacialSegment σ d q.reverse) (hxy : x ≠ y)
    (hz₁ : z₁ ∈ (faceSubgraph σ d).verts) (hz₂ : z₂ ∈ (faceSubgraph σ d).verts)
    (hz : z₁ ≠ z₂) (hz₁q : z₁ ∉ q.support) (hz₂q : z₂ ∉ q.support) :
    ∃ p : G.Walk x y, p.IsPath ∧ z₁ ∉ p.support ∧ z₂ ∉ p.support ∧
      IsRelTutteSet G q.toSubgraph ({v | v ∈ p.support} ∪ {z₁, z₂}) := by
  sorry

/-- 4.2 Thomassen's theorem (Thomassen 1983; Ozeki 2014, Theorem 1.1). In a 2-connected plane
graph, for a vertex `x` and an edge `e` of the face `C` of `d` and any vertex `y ≠ x`, some
`C`-Tutte `x`–`y` path passes through `e`. -/
theorem exists_relTutte_path_of_isVertexConnected_two [Fintype V] {G : SimpleGraph V}
    (hG : G.IsVertexConnected 2) {σ : Equiv.Perm G.Dart} (hσ : IsPlaneRotation G σ)
    (d : G.Dart) {x y : V} (hx : x ∈ (faceSubgraph σ d).verts) (hxy : x ≠ y) {e : Sym2 V}
    (he : e ∈ (faceSubgraph σ d).edgeSet) :
    ∃ p : G.Walk x y, p.IsPath ∧ e ∈ p.edges ∧
      IsRelTutteSet G (faceSubgraph σ d) {v | v ∈ p.support} := by
  sorry

/-! ## Layer 5: Hamiltonian cycles and paths -/

/-- 5.1 Every 4-connected planar graph is Hamiltonian-connected (Thomassen 1983): any two distinct
vertices are the ends of a Hamiltonian path. -/
theorem exists_isHamiltonian_walk_of_isVertexConnected_four [Fintype V] [DecidableEq V]
    {G : SimpleGraph V} (hG : G.IsVertexConnected 4)
    (hP : ∃ σ : Equiv.Perm G.Dart, IsPlaneRotation G σ) {x y : V} (hxy : x ≠ y) :
    ∃ p : G.Walk x y, p.IsHamiltonian := by
  sorry

/-- 5.2 Tutte's theorem: every 4-connected planar graph is Hamiltonian (Tutte 1956, Theorem II). -/
theorem isHamiltonian_of_isVertexConnected_four [Fintype V] [DecidableEq V] {G : SimpleGraph V}
    (hG : G.IsVertexConnected 4) (hP : ∃ σ : Equiv.Perm G.Dart, IsPlaneRotation G σ) :
    G.IsHamiltonian := by
  sorry

/-- 5.3 In a 4-connected plane graph any two edges of one face lie on a common Hamilton cycle
(Tutte 1956, Theorem II). -/
theorem exists_isHamiltonianCycle_of_mem_faceSubgraph [Fintype V] [DecidableEq V]
    {G : SimpleGraph V} (hG : G.IsVertexConnected 4) {σ : Equiv.Perm G.Dart}
    (hσ : IsPlaneRotation G σ) (d : G.Dart) {e e' : Sym2 V}
    (he : e ∈ (faceSubgraph σ d).edgeSet) (he' : e' ∈ (faceSubgraph σ d).edgeSet) :
    ∃ (v : V) (c : G.Walk v v), c.IsHamiltonianCycle ∧ e ∈ c.edges ∧ e' ∈ c.edges := by
  sorry

/-! ## Layer 6: Tutte paths and cycles through prescribed edges -/

/-- 6.1 Thomas and Yu (Thomas–Yu 1994, (2.6)): in a 2-connected plane graph, if `q` is an arc of
the face of `d` that is a path from `u` to `v`, any two edges of `q` lie on a `q`-Tutte `u`–`v`
path. -/
theorem exists_relTutte_path_two_edges [Fintype V] {G : SimpleGraph V}
    (hG : G.IsVertexConnected 2) {σ : Equiv.Perm G.Dart} (hσ : IsPlaneRotation G σ)
    (d : G.Dart) {u v : V} (q : G.Walk u v) (hq : q.IsPath) (hqC : IsFacialSegment σ d q)
    {e f : Sym2 V} (he : e ∈ q.edges) (hf : f ∈ q.edges) :
    ∃ p : G.Walk u v, p.IsPath ∧ e ∈ p.edges ∧ f ∈ p.edges ∧
      IsRelTutteSet G q.toSubgraph {w | w ∈ p.support} := by
  sorry

/-- 6.2 Thomas and Yu, Sanders (Thomas–Yu 1994, (2.7)): in a 2-connected plane graph, any three
edges of the face `C` of `d` lie on a `C`-Tutte cycle. -/
theorem exists_relTutte_cycle_three_edges [Fintype V] {G : SimpleGraph V}
    (hG : G.IsVertexConnected 2) {σ : Equiv.Perm G.Dart} (hσ : IsPlaneRotation G σ)
    (d : G.Dart) {e₁ e₂ e₃ : Sym2 V} (h₁ : e₁ ∈ (faceSubgraph σ d).edgeSet)
    (h₂ : e₂ ∈ (faceSubgraph σ d).edgeSet) (h₃ : e₃ ∈ (faceSubgraph σ d).edgeSet) :
    ∃ (v : V) (c : G.Walk v v), c.IsCycle ∧ e₁ ∈ c.edges ∧ e₂ ∈ c.edges ∧ e₃ ∈ c.edges ∧
      IsRelTutteSet G (faceSubgraph σ d) {w | w ∈ c.support} := by
  sorry

/-- 6.2 Thomas and Yu (Thomas–Yu 1994, (2.8)): in a 4-connected plane graph, any three edges of a
face with at least four edges lie on a common Hamilton cycle. -/
theorem exists_isHamiltonianCycle_three_edges_of_face [Fintype V] [DecidableEq V]
    {G : SimpleGraph V} (hG : G.IsVertexConnected 4) {σ : Equiv.Perm G.Dart}
    (hσ : IsPlaneRotation G σ) (d : G.Dart) (hd : 4 ≤ (faceSubgraph σ d).edgeSet.ncard)
    {e₁ e₂ e₃ : Sym2 V} (h₁ : e₁ ∈ (faceSubgraph σ d).edgeSet)
    (h₂ : e₂ ∈ (faceSubgraph σ d).edgeSet) (h₃ : e₃ ∈ (faceSubgraph σ d).edgeSet) :
    ∃ (v : V) (c : G.Walk v v), c.IsHamiltonianCycle ∧ e₁ ∈ c.edges ∧ e₂ ∈ c.edges ∧
      e₃ ∈ c.edges := by
  sorry

/-- 6.3 Sanders' theorem (Sanders 1997): in a 2-connected plane graph, for an edge `e` of the face
`C` of `d` and any distinct vertices `x` and `y`, some `C`-Tutte `x`–`y` path passes through `e`. -/
theorem exists_relTutte_path_sanders [Fintype V] {G : SimpleGraph V}
    (hG : G.IsVertexConnected 2) {σ : Equiv.Perm G.Dart} (hσ : IsPlaneRotation G σ)
    (d : G.Dart) {x y : V} (hxy : x ≠ y) {e : Sym2 V} (he : e ∈ (faceSubgraph σ d).edgeSet) :
    ∃ p : G.Walk x y, p.IsPath ∧ e ∈ p.edges ∧
      IsRelTutteSet G (faceSubgraph σ d) {v | v ∈ p.support} := by
  sorry

end TauCetiRoadmap.TuttePathsInPlaneGraphs

end
