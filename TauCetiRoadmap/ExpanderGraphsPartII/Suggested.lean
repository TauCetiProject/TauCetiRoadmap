import Mathlib
import TauCeti.Combinatorics.Enumerative.PerfectMatching

/-!
# ExpanderGraphsPartII: target signatures

**This file is not the roadmap.**

This file provides compile-checked Lean interfaces for the mathematical
targets specified in `README.md`. The README is the authoritative roadmap.
This file is a companion to it, not a replacement or a complete inventory
of the required API.

## Conventions

* Definitions have complete implementations.
* Headline theorem statements are included with `sorry` as placeholders.
* Supporting lemmas and intermediate API declarations are left to
  contributors unless explicitly specified in the README.
* Existing Mathlib and Tau Ceti definitions and results should be reused
  wherever appropriate.
* The interfaces in this file are checked against the Lean toolchain
  and dependency revisions pinned by this repository.

See `README.md` for the mathematical scope, dependencies, references,
and remaining implementation requirements.
-/

namespace TauCetiRoadmap.ExpanderGraphsPartII

open Multiset List Finset Vector Matrix


/-! ## Layer 1: Finite multidigraphs -/

/-! # 1.1 Multidigraphs, degree, and regularity -/

/-- A MultiDiGraph is a set of vertices, a set of edges,
and a map of edges to an ordered pair of vertices -/
structure MultiDiGraph (V E : Type*) where
  /-- graph vertices -/
  vertices : Finset V
  /-- graph edges -/
  edges : Finset E
  /-- map from each edge to the vertices it connects -/
  edgeMap : E → V × V
  edgesValid : ∀ e ∈ edges, edgeMap e ∈ vertices ×ˢ vertices

variable {V E : Type*}

/-- Incident outedges of a vertex are edges whose first endpoint is that vertex -/
def MultiDiGraph.incidentOutEdges [DecidableEq V]
    (G : MultiDiGraph V E) (v : V) : Finset E :=
  {e ∈ G.edges | (G.edgeMap e).fst = v}

/-- The out degree of a vertex is the cardinality of the set of incident outedges -/
def MultiDiGraph.OutDegree [DecidableEq V]
    (G : MultiDiGraph V E) (v : V) : ℕ := #(G.incidentOutEdges v)

/-- Incident inedges of a vertex are edges whose second endpoint is that vertex -/
def MultiDiGraph.incidentInEdges [DecidableEq V]
    (G : MultiDiGraph V E) (v : V) : Finset E :=
  {e ∈ G.edges | (G.edgeMap e).snd = v}

/-- The in degree of a vertex is the cardinality of the set of incident inedges -/
def MultiDiGraph.InDegree [DecidableEq V]
    (G : MultiDiGraph V E) (v : V) : ℕ := #(G.incidentInEdges v)

/-- A regular multidigraph is such that each vertex has the same in and out degree -/
def MultiDiGraph.isRegularOfDegree [DecidableEq V] (G : MultiDiGraph V E) (r : ℕ) :
    Prop := ∀ v ∈ G.vertices, (G.OutDegree v = r) ∧ (G.InDegree v = r)

/-- A graph is regular if it is regular of some degree -/
def MultiDiGraph.regular [DecidableEq V]
    (G : MultiDiGraph V E) : Prop :=
  ∃ r : ℕ, G.isRegularOfDegree r

/-! # 1.2 Neighbourhoods and cuts -/

/-- Neighbourhood: for the purposes of the present project defined as the set of
vertices connected by an out edge (nonstandard in some of the literature) -/
def MultiDiGraph.neighbourhood [DecidableEq V]
    (G : MultiDiGraph V E) (v : V) : Finset V :=
  (G.incidentOutEdges v).image fun e ↦ (G.edgeMap e).snd

/-- Neighbourhood of a set of vertices -/
def MultiDiGraph.neighbourhoodOfSet [DecidableEq V]
    (G : MultiDiGraph V E) (vs : Finset V) : Finset V := vs.biUnion G.neighbourhood

/-- A cut is the set of edges from a set of vertices to its complement -/
def MultiDiGraph.cut [DecidableEq V]
    (G : MultiDiGraph V E) (S : Finset V) : Finset E :=
  G.edges.filter (fun e =>
    let (u, v) := G.edgeMap e
    u ∈ S ∧ v ∈ G.vertices \ S)

/-- The set of edges from `S`, a subset of vertices to `T` another subset of vertices -/
def MultiDiGraph.eST [DecidableEq V]
    (G : MultiDiGraph V E) (S : Finset V) (T : Finset V) : ℕ :=
  #(G.edges.filter (fun e =>
    let (u, v) := G.edgeMap e
    u ∈ S ∧ v ∈ T))

/-- Contains the incident vertices as a multiset, so duplications are included
with the corresponding multiplicity -/
def MultiDiGraph.neighbourhood_as_multiset [DecidableEq V]
    (G : MultiDiGraph V E) (v : V) : Multiset V :=
  (G.incidentOutEdges v).val.map fun e ↦ (G.edgeMap e).snd

/-- Neighbourhood of a set of vertices taken as a multiset -/
def MultiDiGraph.neighbourhoodOfSet_as_multiset [DecidableEq V]
    (G : MultiDiGraph V E) (vs : Finset V) : Multiset V := vs.val.bind G.neighbourhood_as_multiset

/-! # 1.3 Adjacency matrices and random walk matrices -/

/-- The adjacency matrix of a multidigraph -/
def MultiDiGraph.adjacencyMatrix [DecidableEq V]
    (G : MultiDiGraph V E) : Matrix V V ℕ :=
  Matrix.of (fun u v => #{e ∈ G.edges | (G.edgeMap e).fst = u ∧ (G.edgeMap e).snd = v})

/-- The random walk matrix of an adjacency matrix is obtained by normalising the rows
by convention we place a one on the leading diagonal for all-zero rows, such that the
result is a stochastic matrix -/
noncomputable def MultiDiGraph.randomWalkMatrix [Fintype V]
    [DecidableEq V] (G : MultiDiGraph V E) : Matrix V V ℝ :=
  Matrix.of fun u v => if (∑ v, G.adjacencyMatrix u v : ℝ) = 0 then (if u = v then (1: ℝ) else
    (0: ℝ)) else (G.adjacencyMatrix u v : ℝ) / (∑ v, G.adjacencyMatrix u v : ℝ)

/-! # 1.4 Multidigraphs and simple graphs -/

/-- A simple graph as a symmetric multidigraph: one arc per dart. -/
def SimpleGraphtoMultiDiGraph {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : MultiDiGraph V G.Dart where
  vertices := Finset.univ
  edges := Finset.univ
  edgeMap := fun d => (d.fst, d.snd)
  edgesValid := by
    intro e _
    simp

/-- Adjacency matrix of the simple graph as a multidigraph -/
theorem SimpleGraphtoMultiDiGraph_adjacencyMatrix {V : Type*} [Fintype V]
    [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] :
    (SimpleGraphtoMultiDiGraph G).adjacencyMatrix = G.adjMatrix ℕ := by
  sorry

/-- IsRegularOfDegree property for the simple graph as a multidigraph -/
theorem SimpleGraphtoMultiDiGraph_isRegularOfDegree {V : Type*} [Fintype V]
    [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (d : ℕ)
    (h : G.IsRegularOfDegree d) :
    (SimpleGraphtoMultiDiGraph G).isRegularOfDegree d := by
  sorry

/-! ## Layer 2: Vertex Expansion Theory -/

/-- Definition of vertex expansion. That `V` is Fintype not needed in the definition,
    but in practice `V` will be a Fintype for envisaged applications -/
def vertexExpander [DecidableEq V] (K : ℝ) (A : ℝ) (G : MultiDiGraph V E ) : Prop :=
  ∀ s : Finset V, s ⊆  G.vertices →
       (A * #s ≤ #(MultiDiGraph.neighbourhoodOfSet G s)) ∨ K < #s

/-- Prop for when a graph is bipartite with specified left part -/
def isBipartite_vleft {V E : Type*} (G : MultiDiGraph V E) (vleft : Finset V) : Prop :=
  vleft ⊆ G.vertices -- basic requirement
  ∧ (∀ u ∈ vleft, ∀ v ∈ vleft,
  ¬ (∃ e ∈ G.edges, (G.edgeMap e).fst = u ∧ (G.edgeMap e).snd = v ))
  -- no edges between vertices in the left part
  ∧ (∀ u ∉ vleft, ∀ v ∉ vleft,
  ¬ (∃ e ∈ G.edges, (G.edgeMap e).fst = u ∧ (G.edgeMap e).snd = v ))
  -- no edges between vertices in the right part

/-- Prop for when a graph is in `Bip n r` with left part specified
for convenience -/
def isBipartite_n_r_vleft {V E : Type*}  [DecidableEq V] (G : MultiDiGraph V E)
    (n : ℕ) (r : ℕ) (vleft : Finset V) : Prop :=
  #vleft = n -- size of the left part
  ∧ #G.vertices = 2 * n -- equal sized parts
  ∧ isBipartite_vleft G vleft
  ∧ ∀ u ∈ vleft, G.OutDegree u = r -- left out regular

/-- Prop for when a graph is a bipartite vertex expander-/
def isBipartiteVertexExpander {V E : Type*} [DecidableEq V]
    (G : MultiDiGraph V E) (K : ℝ) (A : ℝ)
    (vleft : Finset V)
    : Prop :=
  ∃ n : ℕ, ∃ r : ℕ, (isBipartite_n_r_vleft G n r vleft) ∧
      ∀ s ⊆ vleft, (A * #s ≤ #(MultiDiGraph.neighbourhoodOfSet G s)) ∨ K < #s

/-- Map from an array of random numbers to the corresponding left out-regular
bipartite graph -/
def Ω (n r : ℕ) (M : Fin r → Fin n → Fin n) :
    MultiDiGraph (Fin (n + n)) (Fin r × Fin n) :=
  let edges : Finset (Fin r × Fin n) := Finset.univ
  let edgeMap : (Fin r × Fin n) → (Fin (n + n) × Fin (n + n)) :=
    fun (i, j) ↦ (Fin.castAdd n j, Fin.natAdd n (M i j))
  {
    vertices := Finset.univ,
    edges := edges,
    edgeMap := edgeMap,
    edgesValid := by
      intros e he
      aesop
  }


/-- All functions from Fin r to Fin n to Fin n -/
def allM (n r : ℕ) : Finset (Fin r → Fin n → Fin n) :=
  Finset.univ.image id

open Classical

/-- All graphs for all possible M, as defined in `def allM` -/
noncomputable def allGraphs (n r : ℕ) :
  Finset (MultiDiGraph (Fin (n + n)) (Fin r × Fin n)) :=
  (allM n r).image (Ω n r)

/-- The set of all graphs that satisfy the expansion condition -/
noncomputable def allGraphsH  (n r : ℕ) :
  Finset (MultiDiGraph (Fin (n + n)) (Fin r × Fin n)) :=
  {G ∈ allGraphs n r | isBipartiteVertexExpander G (n / ((Real.exp 1)^3 * r^4))
  (r-2) {i : Fin (n + n) | i < n} }

/-! ## Layer 3: Random regular graphs are good expanders -/

/-! # 3.1 Random regular bipartite graphs are good expanders -/

/-- At least two thirds of graphs constructed by `Ω` are
    (Θ(n), θ(r))- bipartite vertex expanders -/
theorem bipartite_vertex_expanders_exist (n r : ℕ) (hn : 1 ≤ n) (hr : 2 ≤ r):
    (2 / 3 : ℝ) ≤ (#(allGraphsH n r) : ℝ) / (#(allGraphs n r) : ℝ) := by
  sorry


/-! # 3.2 Random regular graphs are good expanders -/

/-! ## Model: the pairing (configuration) model

Each of the `N` vertices carries `D` half-edges, so the half-edges are `Fin N × Fin D`.
A *perfect matching* of the half-edges is a fixed-point-free involution `σ`.
The graph has one arc `p → σ p` for each half-edge `p`, from the vertex of `p` to the
vertex of `σ p`. So every undirected edge `{p, σ p}` appears as two opposite arcs
(symmetric digraph). A self-loop uses two half-edges at one vertex and contributes
two arcs `v → v`, so loops count twice towards the degree and every vertex has
in- and out-degree exactly `D`. Parallel edges and loops are allowed.

The sample space is the finite set of perfect matchings of the `N * D` half-edges,
with the uniform distribution. NOTE: this induces a non-uniform distribution on the
resulting multigraphs (weighted by loops and edge multiplicities); it is not "uniform over
D-regular multigraphs".
-/


/-- The symmetric multidigraph of a matching `σ` of the half-edges `Fin N × Fin D`;
the edge type is the set of half-edges themselves. -/
def pairingGraph (N D : ℕ) (σ : Equiv.Perm (Fin N × Fin D)) :
    MultiDiGraph (Fin N) (Fin N × Fin D) where
  vertices := Finset.univ
  edges := Finset.univ
  edgeMap := fun p => (p.1, (σ p).1)
  edgesValid := by
    intro e _
    simp

open Classical in
/-- The finite sample space: all perfect matchings of the `N * D` half-edges.
Empty unless `N * D` is even. -/
noncomputable def allPairings (N D : ℕ) : Finset (Equiv.Perm (Fin N × Fin D)) :=
  Finset.univ.filter (fun σ => TauCeti.IsPerfectMatching σ)

open Classical in
/-- The matchings whose graph is an `(α N, A)` vertex expander. -/
noncomputable def goodPairings (N D : ℕ) (α A : ℝ) :
    Finset (Equiv.Perm (Fin N × Fin D)) :=
  (allPairings N D).filter
    (fun σ => vertexExpander (α * (N : ℝ)) A (pairingGraph N D σ))

/-! ### Sanity lemmas (modelling API; contributors may restructure) -/

/-- Every pairing graph is `D`-regular (needs only that `σ` is a bijection). -/
theorem pairingGraph_isRegularOfDegree (N D : ℕ) (σ : Equiv.Perm (Fin N × Fin D)) :
    (pairingGraph N D σ).isRegularOfDegree D := by
  sorry

theorem pairingGraph_adjacencyMatrix_apply (N D : ℕ)
    (σ : Equiv.Perm (Fin N × Fin D)) (u v : Fin N) :
    (pairingGraph N D σ).adjacencyMatrix u v
      = #{p : Fin N × Fin D | p.1 = u ∧ (σ p).1 = v} := by
  sorry

theorem pairingGraph_inDegree (N D : ℕ) (σ : Equiv.Perm (Fin N × Fin D)) (v : Fin N) :
    (pairingGraph N D σ).InDegree v = D := by
  sorry

/-- A matching gives a symmetric adjacency matrix, i.e. an undirected multigraph. -/
theorem pairingGraph_adjacencyMatrix_isSymm (N D : ℕ)
    (σ : Equiv.Perm (Fin N × Fin D)) (hσ : TauCeti.IsPerfectMatching σ) :
    (pairingGraph N D σ).adjacencyMatrix.IsSymm := by
  sorry


/-! ### Headline target -/

/-- Random regular graphs are good expanders (cf. Ref [2, Theorem 4.2]). Proof route in the README
For every `D ≥ 3` there is `α > 0` such that for all sufficiently large `N` with `N * D`
even, a uniformly random pairing gives a `(α N, D - 1.01)` vertex expander with
probability at least `1/2`.
 -/
theorem random_regular_graphs_expand (D : ℕ) (hD : 3 ≤ D) :
    ∃ α : ℝ, 0 < α ∧ ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N → Even (N * D) →
      (1 / 2 : ℝ) ≤
        ((#(goodPairings N D α ((D : ℝ) - 101 / 100)) : ℝ) / (#(allPairings N D) : ℝ)) := by
  sorry

end TauCetiRoadmap.ExpanderGraphsPartII

/-- 2.1 The distinct out-neighbours `N(S) = E(S × [r])` of a set `S` of left vertices in the
left-regular bipartite multigraph `E : [n] × [r] → [m]`. -/
def TauCetiRoadmap.ExpanderGraphsPartII.leftNeighbours {n r m : ℕ} (E : Fin n × Fin r → Fin m)
    (S : Finset (Fin n)) : Finset (Fin m) :=
  (S ×ˢ (Finset.univ : Finset (Fin r))).image E

/-- 2.1 Expansion `A` up to size `K`: every set `S` of at most `K` left vertices has at least
`A·|S|` distinct out-neighbours. -/
def TauCetiRoadmap.ExpanderGraphsPartII.IsLeftExpander {n r m : ℕ} (E : Fin n × Fin r → Fin m)
    (K : ℕ) (A : ℝ) : Prop :=
  ∀ S : Finset (Fin n), S.card ≤ K →
    A * S.card ≤ (TauCetiRoadmap.ExpanderGraphsPartII.leftNeighbours E S).card

/-- 2.1 The set `S′` of the vertices of `S` none of whose edges ends at a unique neighbour of
`S`: every edge `(i, ℓ)` shares its right end with another edge of `S × [r]`. -/
def TauCetiRoadmap.ExpanderGraphsPartII.nonuniqueCore {n r m : ℕ} (E : Fin n × Fin r → Fin m)
    (S : Finset (Fin n)) : Finset (Fin n) :=
  S.filter fun i => ∀ ℓ : Fin r,
    1 < ((S ×ˢ (Finset.univ : Finset (Fin r))).filter fun p => E p = E (i, ℓ)).card

/-- 2.1 (1) Under expansion `A` up to size `K`, a set `S` with `|S| ≤ K` has
`A·|S′| ≤ (r − A)·|S|`. -/
theorem TauCetiRoadmap.ExpanderGraphsPartII.card_nonuniqueCore_le {n r m : ℕ}
    (E : Fin n × Fin r → Fin m) {K : ℕ} {A : ℝ}
    (hE : TauCetiRoadmap.ExpanderGraphsPartII.IsLeftExpander E K A) (S : Finset (Fin n))
    (hS : S.card ≤ K) :
    A * (TauCetiRoadmap.ExpanderGraphsPartII.nonuniqueCore E S).card ≤ ((r : ℝ) - A) * S.card := by
  sorry

/-- 2.1 (2) Peeling terminates: under expansion `A ≥ 2r/3` (and `A > 0`) up to size `K`, a set
`S` with `|S| ≤ K` is emptied by `⌊log₂ |S|⌋ + 1` rounds of `S ↦ S′`. -/
theorem TauCetiRoadmap.ExpanderGraphsPartII.iterate_nonuniqueCore_eq_empty {n r m : ℕ}
    (E : Fin n × Fin r → Fin m) {K : ℕ} {A : ℝ} (hA : 0 < A) (hAr : 2 * (r : ℝ) ≤ 3 * A)
    (hE : TauCetiRoadmap.ExpanderGraphsPartII.IsLeftExpander E K A) (S : Finset (Fin n))
    (hS : S.card ≤ K) :
    (TauCetiRoadmap.ExpanderGraphsPartII.nonuniqueCore E)^[Nat.log 2 S.card + 1] S = ∅ := by
  sorry

/-- 2.1 (2) The edges chosen by peeling form a matching: if the rounds `S_j` of `S ↦ S′` reach
`∅`, and `pick i` is, for every `i ∈ S_j ∖ S_(j+1)`, an edge of `i` ending at a unique neighbour
of `S_j`, then `i ↦ E(i, pick i)` is injective on `S`. -/
theorem TauCetiRoadmap.ExpanderGraphsPartII.injOn_of_peel {n r m : ℕ}
    (E : Fin n × Fin r → Fin m) (S : Finset (Fin n)) (pick : Fin n → Fin r) {J : ℕ}
    (hJ : (TauCetiRoadmap.ExpanderGraphsPartII.nonuniqueCore E)^[J] S = ∅)
    (hpick : ∀ j : ℕ, ∀ i ∈ (TauCetiRoadmap.ExpanderGraphsPartII.nonuniqueCore E)^[j] S \
        (TauCetiRoadmap.ExpanderGraphsPartII.nonuniqueCore E)^[j + 1] S,
      ((((TauCetiRoadmap.ExpanderGraphsPartII.nonuniqueCore E)^[j] S) ×ˢ
          (Finset.univ : Finset (Fin r))).filter fun p => E p = E (i, pick i)).card = 1) :
    Set.InjOn (fun i => E (i, pick i)) (S : Set (Fin n)) := by
  sorry

/-- 3.3 Unbalanced random bipartite expanders. Let `n, m, K ≥ 1` and `r ≥ 2` with `K ≤ n`, and
`1 ≤ A < r − 1` real with `e^(1+A)·A^(r−A)·n·K^(r−A−1) ≤ m^(r−A)/3`. Among the tuples
`M : [r] → ([n] → [m])`, at least half give a left-regular bipartite multigraph
`(i, ℓ) ↦ M ℓ i` in which every set `S` of at most `K` left vertices has at least `A·|S|`
distinct out-neighbours. -/
theorem TauCetiRoadmap.ExpanderGraphsPartII.unbalanced_bipartite_expanders_exist
    (n m K r : ℕ) (A : ℝ) (hK : 1 ≤ K) (hKn : K ≤ n) (hm : 1 ≤ m) (hr : 2 ≤ r)
    (hA : 1 ≤ A) (hAr : A < (r : ℝ) - 1)
    (h : Real.exp (1 + A) * A ^ ((r : ℝ) - A) * n * (K : ℝ) ^ ((r : ℝ) - A - 1) ≤
      (m : ℝ) ^ ((r : ℝ) - A) / 3) :
    (1 / 2 : ℝ) ≤
      (Nat.card {M : Fin r → Fin n → Fin m // ∀ S : Finset (Fin n), S.card ≤ K →
          A * S.card ≤ ((S ×ˢ (Finset.univ : Finset (Fin r))).image
            fun p : Fin n × Fin r => M p.2 p.1).card} : ℝ) /
        (Nat.card (Fin r → Fin n → Fin m) : ℝ) := by
  sorry
