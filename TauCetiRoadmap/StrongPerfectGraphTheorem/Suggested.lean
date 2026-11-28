import Mathlib

/-!
# The strong perfect graph theorem: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib, each with `sorry`, together with the definitions they
need; every definition has a real body. It is read as suggested forms, never as an exhaustive
checklist: the README's remaining targets, API lists and Checks are not restated.

Graphs are Mathlib's `SimpleGraph V`. Induced containment is `SimpleGraph.IsIndContained`, written
`H ⊴ G`. A set `X` of vertices is connected when `(G.induce X).Preconnected` and anticonnected when
`(Gᶜ.induce X).Preconnected`, so the empty set is both. Two disjoint sets are complete to each
other when `G.IsCompleteBetween X Y` and anticomplete when `Gᶜ.IsCompleteBetween X Y`.

`IsPerfect` is owned by the roadmap PerfectAndChordalGraphs (its §2.1). It is restated here with
the body given there, for the statements of this file only, so that the file depends on Mathlib
alone. Every other declaration of this file is a target of this roadmap.

Stated here: Berge graphs and their two closure properties (Layer 1); minimal and minimum imperfect
graphs (Layer 1); Chvátal's star cutset lemma (Layer 2); the basic classes and their perfection
(Layer 2); the three decompositions and the theorems that a minimal or minimum imperfect graph
admits none of them (Layer 3); the Roussel–Rubio lemma (Layer 4); prototypes of subdivisions,
appearances, strip systems, knots, strips, steps and staircases (Layers 5 to 7); the decomposition
theorem and the strong perfect graph theorem (Layer 10).

Not stated: the structural theorems of Layers 5 to 9. Each is a README target with its
hypotheses.
-/

namespace TauCetiRoadmap.StrongPerfectGraphTheorem

open SimpleGraph

variable {V : Type*}

/-! ## Owned by PerfectAndChordalGraphs -/

/-- PerfectAndChordalGraphs 2.1 (restated, not a target here). A graph is perfect when every
subgraph induced on a finite set of vertices has chromatic number equal to its clique number. -/
def IsPerfect (G : SimpleGraph V) : Prop :=
  ∀ s : Finset V, (G.induce (s : Set V)).chromaticNumber = (G.induce (s : Set V)).cliqueNum

/-! ## Layer 1: induced paths, Berge graphs, minimal and minimum imperfect graphs -/

/-- 1.1 An induced path: a walk that is a path and whose subgraph is induced. A walk of length `0`
is an induced path. -/
def IsInducedPath {G : SimpleGraph V} {u v : V} (p : G.Walk u v) : Prop :=
  p.IsPath ∧ p.toSubgraph.IsInduced

/-- 1.1 The interior of a walk from `u` to `v` lies in `A`. -/
def InteriorSubset {G : SimpleGraph V} {u v : V} (p : G.Walk u v) (A : Set V) : Prop :=
  ∀ x ∈ p.support, x ≠ u → x ≠ v → x ∈ A

/-- 1.2 A graph is Berge when neither it nor its complement has an induced odd cycle of length at
least five. -/
def IsBerge (G : SimpleGraph V) : Prop :=
  ∀ n, 5 ≤ n → Odd n → ¬(cycleGraph n ⊴ G) ∧ ¬(cycleGraph n ⊴ Gᶜ)

/-- 1.2 The complement of a Berge graph is Berge. -/
theorem isBerge_compl {G : SimpleGraph V} : IsBerge Gᶜ ↔ IsBerge G := by
  sorry

/-- 1.2 A graph with an induced copy in a Berge graph is Berge. -/
theorem IsBerge.of_isIndContained {W : Type*} {G : SimpleGraph V} {H : SimpleGraph W}
    (hG : IsBerge G) (h : H ⊴ G) : IsBerge H := by
  sorry

/-- 1.2 A graph is Berge exactly when every induced cycle of length at least four, in the graph
and in its complement, has even length. -/
theorem isBerge_iff_forall_isCycle {G : SimpleGraph V} :
    IsBerge G ↔
      (∀ (v : V) (c : G.Walk v v), c.IsCycle → c.toSubgraph.IsInduced → 4 ≤ c.length →
        Even c.length) ∧
      (∀ (v : V) (c : Gᶜ.Walk v v), c.IsCycle → c.toSubgraph.IsInduced → 4 ≤ c.length →
        Even c.length) := by
  sorry

/-- 1.3 Every perfect graph is Berge. -/
theorem IsPerfect.isBerge {G : SimpleGraph V} (hG : IsPerfect G) : IsBerge G := by
  sorry

/-- 1.4 A minimal imperfect graph: an imperfect graph all of whose proper induced subgraphs are
perfect. -/
def IsMinimalImperfect (G : SimpleGraph V) : Prop :=
  ¬IsPerfect G ∧ ∀ s : Set V, s ≠ Set.univ → IsPerfect (G.induce s)

/-- 1.4 A minimum imperfect graph: a finite Berge graph that is not perfect, such that every Berge
graph with fewer vertices is perfect. -/
def IsMinimumImperfect (G : SimpleGraph V) : Prop :=
  Finite V ∧ IsBerge G ∧ ¬IsPerfect G ∧
    ∀ n, n < Nat.card V → ∀ H : SimpleGraph (Fin n), IsBerge H → IsPerfect H

/-- 1.4 A minimum imperfect graph is minimal imperfect. -/
theorem IsMinimumImperfect.isMinimalImperfect {G : SimpleGraph V} (hG : IsMinimumImperfect G) :
    IsMinimalImperfect G := by
  sorry

/-- 1.4 The complement of a minimum imperfect graph is minimum imperfect. -/
theorem IsMinimumImperfect.compl {G : SimpleGraph V} (hG : IsMinimumImperfect G) :
    IsMinimumImperfect Gᶜ := by
  sorry

/-! ## Layer 2: star cutsets and the basic classes -/

/-- 2.3 A star cutset: a nonempty set `S` of vertices whose deletion leaves a disconnected graph
and which has a vertex adjacent to all its other vertices. -/
def IsStarCutset (G : SimpleGraph V) (S : Set V) : Prop :=
  (∃ s ∈ S, ∀ x ∈ S, x ≠ s → G.Adj s x) ∧ ¬(G.induce Sᶜ).Preconnected

/-- 2.3 Chvátal's star cutset lemma: no minimal imperfect graph has a star cutset. -/
theorem IsMinimalImperfect.not_isStarCutset [Finite V] {G : SimpleGraph V}
    (hG : IsMinimalImperfect G) (S : Set V) : ¬IsStarCutset G S := by
  sorry

/-- 2.4 Every bipartite graph is perfect. -/
theorem isPerfect_of_isBipartite {G : SimpleGraph V} (hG : G.IsBipartite) : IsPerfect G := by
  sorry

/-- 2.5 The line graph of a bipartite graph is perfect. -/
theorem isPerfect_lineGraph {W : Type*} {B : SimpleGraph W} (hB : B.IsBipartite) :
    IsPerfect B.lineGraph := by
  sorry

/-- 2.5 A graph isomorphic to the line graph of a finite bipartite graph. -/
def IsLineGraphOfBipartite (G : SimpleGraph V) : Prop :=
  ∃ (n : ℕ) (B : SimpleGraph (Fin n)), B.IsBipartite ∧ Nonempty (G ≃g B.lineGraph)

/-- 2.6 The double split graph of `ε : Fin m → Fin n → Bool`. The vertices `inl (i, false)` and
`inl (i, true)` are `aᵢ` and `bᵢ`, the vertices `inr (j, false)` and `inr (j, true)` are `cⱼ` and
`dⱼ`. The pair `aᵢ bᵢ` is an edge and there is no other edge among the `a`s and `b`s; the pair
`cⱼ dⱼ` is a nonedge and there is no other nonedge among the `c`s and `d`s; `aᵢ` is adjacent to
`cⱼ` and `bᵢ` to `dⱼ` when `ε i j = false`, and `aᵢ` to `dⱼ` and `bᵢ` to `cⱼ` when
`ε i j = true`. -/
def doubleSplitGraph {m n : ℕ} (ε : Fin m → Fin n → Bool) :
    SimpleGraph ((Fin m × Bool) ⊕ (Fin n × Bool)) :=
  SimpleGraph.fromRel fun x y =>
    match x, y with
    | .inl (i, s), .inl (i', s') => i = i' ∧ s ≠ s'
    | .inr (j, _), .inr (j', _) => j ≠ j'
    | .inl (i, s), .inr (j, t) => xor s t = ε i j
    | .inr _, .inl _ => False

/-- 2.6 A double split graph: a graph isomorphic to `doubleSplitGraph ε` with `m, n ≥ 2`. -/
def IsDoubleSplit (G : SimpleGraph V) : Prop :=
  ∃ (m n : ℕ) (ε : Fin m → Fin n → Bool), 2 ≤ m ∧ 2 ≤ n ∧ Nonempty (G ≃g doubleSplitGraph ε)

/-- 2.6 Every double split graph is perfect; the bounds on `m` and `n` are not needed. -/
theorem isPerfect_doubleSplitGraph {m n : ℕ} (ε : Fin m → Fin n → Bool) :
    IsPerfect (doubleSplitGraph ε) := by
  sorry

/-- 2.7 A basic graph: it or its complement is bipartite or the line graph of a bipartite graph,
or it is a double split graph. -/
def IsBasic (G : SimpleGraph V) : Prop :=
  G.IsBipartite ∨ Gᶜ.IsBipartite ∨ IsLineGraphOfBipartite G ∨ IsLineGraphOfBipartite Gᶜ ∨
    IsDoubleSplit G

/-- 2.7 Every basic graph is perfect. -/
theorem IsBasic.isPerfect {G : SimpleGraph V} (hG : IsBasic G) : IsPerfect G := by
  sorry

/-! ## Layer 3: decompositions -/

/-- 3.1 The conditions on one side `X` of a proper 2-join with attachment sets `A` and `B`: every
component of `G[X]` meets both `A` and `B`, and if `A = {a}`, `B = {b}` and `G[X]` is an induced
path from `a` to `b`, then that path has odd length at least three. -/
def IsProperTwoJoinSide (G : SimpleGraph V) (X A B : Set V) : Prop :=
  (∀ x : X, (∃ a : X, a.1 ∈ A ∧ (G.induce X).Reachable x a) ∧
      ∃ b : X, b.1 ∈ B ∧ (G.induce X).Reachable x b) ∧
    ∀ a b : V, A = {a} → B = {b} → ∀ p : G.Walk a b, IsInducedPath p →
      {x | x ∈ p.support} = X → Odd p.length ∧ 3 ≤ p.length

/-- 3.1 A proper 2-join `(X₁, X₂)`: a partition of the vertices with disjoint nonempty
`Aᵢ, Bᵢ ⊆ Xᵢ` such that the edges between `X₁` and `X₂` are exactly the pairs in `A₁ × A₂` and in
`B₁ × B₂`, and both sides satisfy `IsProperTwoJoinSide`. -/
def IsProperTwoJoin (G : SimpleGraph V) (X₁ X₂ : Set V) : Prop :=
  IsCompl X₁ X₂ ∧ ∃ A₁ B₁ A₂ B₂ : Set V,
    A₁ ⊆ X₁ ∧ B₁ ⊆ X₁ ∧ A₂ ⊆ X₂ ∧ B₂ ⊆ X₂ ∧
    A₁.Nonempty ∧ B₁.Nonempty ∧ A₂.Nonempty ∧ B₂.Nonempty ∧ Disjoint A₁ B₁ ∧ Disjoint A₂ B₂ ∧
    (∀ x ∈ X₁, ∀ y ∈ X₂, G.Adj x y ↔ (x ∈ A₁ ∧ y ∈ A₂) ∨ (x ∈ B₁ ∧ y ∈ B₂)) ∧
    IsProperTwoJoinSide G X₁ A₁ B₁ ∧ IsProperTwoJoinSide G X₂ A₂ B₂

/-- 3.1 The theorem of Cornuéjols and Cunningham: no minimal imperfect graph admits a proper
2-join. -/
theorem IsMinimalImperfect.not_isProperTwoJoin [Finite V] {G : SimpleGraph V}
    (hG : IsMinimalImperfect G) (X₁ X₂ : Set V) : ¬IsProperTwoJoin G X₁ X₂ := by
  sorry

/-- 3.2 A proper homogeneous pair `(A, B)`: disjoint nonempty sets such that every vertex outside
`A ∪ B` is complete or anticomplete to `A` and complete or anticomplete to `B`, all four
combinations occur, every vertex of `A` has a neighbour and a nonneighbour in `B`, and every vertex
of `B` has a neighbour and a nonneighbour in `A`. -/
def IsProperHomogeneousPair (G : SimpleGraph V) (A B : Set V) : Prop :=
  Disjoint A B ∧ A.Nonempty ∧ B.Nonempty ∧
    (∀ v, v ∉ A → v ∉ B → ((∀ a ∈ A, G.Adj v a) ∨ ∀ a ∈ A, ¬G.Adj v a) ∧
      ((∀ b ∈ B, G.Adj v b) ∨ ∀ b ∈ B, ¬G.Adj v b)) ∧
    (∀ a ∈ A, (∃ b ∈ B, G.Adj a b) ∧ ∃ b ∈ B, ¬G.Adj a b) ∧
    (∀ b ∈ B, (∃ a ∈ A, G.Adj b a) ∧ ∃ a ∈ A, ¬G.Adj b a) ∧
    (∃ v, v ∉ A ∧ v ∉ B ∧ (∀ a ∈ A, G.Adj v a) ∧ ∀ b ∈ B, G.Adj v b) ∧
    (∃ v, v ∉ A ∧ v ∉ B ∧ (∀ a ∈ A, G.Adj v a) ∧ ∀ b ∈ B, ¬G.Adj v b) ∧
    (∃ v, v ∉ A ∧ v ∉ B ∧ (∀ a ∈ A, ¬G.Adj v a) ∧ ∀ b ∈ B, G.Adj v b) ∧
    (∃ v, v ∉ A ∧ v ∉ B ∧ (∀ a ∈ A, ¬G.Adj v a) ∧ ∀ b ∈ B, ¬G.Adj v b)

/-- 3.2 A proper homogeneous pair of `G` is one of the complement. -/
theorem isProperHomogeneousPair_compl {G : SimpleGraph V} {A B : Set V} :
    IsProperHomogeneousPair Gᶜ A B ↔ IsProperHomogeneousPair G A B := by
  sorry

/-- 3.2 The theorem of Chvátal and Sbihi: no minimal imperfect graph admits a proper homogeneous
pair. -/
theorem IsMinimalImperfect.not_isProperHomogeneousPair [Finite V] {G : SimpleGraph V}
    (hG : IsMinimalImperfect G) (A B : Set V) : ¬IsProperHomogeneousPair G A B := by
  sorry

/-- 3.3 A skew partition `(A, B)`: a partition of the vertices with `A` not connected and `B` not
anticonnected. -/
def IsSkewPartition (G : SimpleGraph V) (A B : Set V) : Prop :=
  IsCompl A B ∧ ¬(G.induce A).Preconnected ∧ ¬(Gᶜ.induce B).Preconnected

/-- 3.3 A balanced pair `(A, B)`: no induced path of odd length joins two nonadjacent vertices of
`B` with interior in `A`, and no induced path of the complement of odd length joins two adjacent
vertices of `A` with interior in `B`. -/
def IsBalanced (G : SimpleGraph V) (A B : Set V) : Prop :=
  (∀ u ∈ B, ∀ v ∈ B, ¬G.Adj u v → ∀ p : G.Walk u v, IsInducedPath p → InteriorSubset p A →
    ¬Odd p.length) ∧
  (∀ u ∈ A, ∀ v ∈ A, G.Adj u v → ∀ p : Gᶜ.Walk u v, IsInducedPath p → InteriorSubset p B →
    ¬Odd p.length)

/-- 3.3 A balanced skew partition. -/
def IsBalancedSkewPartition (G : SimpleGraph V) (A B : Set V) : Prop :=
  IsSkewPartition G A B ∧ IsBalanced G A B

/-- 3.3 `(A, B)` is a balanced skew partition of `G` exactly when `(B, A)` is one of the
complement. -/
theorem isBalancedSkewPartition_compl {G : SimpleGraph V} {A B : Set V} :
    IsBalancedSkewPartition Gᶜ B A ↔ IsBalancedSkewPartition G A B := by
  sorry

/-- 3.3 No minimum imperfect graph admits a balanced skew partition. -/
theorem IsMinimumImperfect.not_isBalancedSkewPartition {G : SimpleGraph V}
    (hG : IsMinimumImperfect G) (A B : Set V) : ¬IsBalancedSkewPartition G A B := by
  sorry

/-! ## Layer 4: the Roussel–Rubio lemma -/

/-- 4.1 The Roussel–Rubio lemma. Let `G` be Berge, `X` an anticonnected set and `p` an induced
path of odd length with no vertex in `X` whose two ends are complete to `X`. Then some edge of `p`
has both ends complete to `X`; or `p` has length at least five and `X` contains a leap for `p`,
two nonadjacent vertices `a`, `b` whose neighbours on `p` are the first, second and last vertex,
respectively the first, last-but-one and last vertex; or `p` has length three and an induced path
of the complement of odd length with interior in `X` joins the two internal vertices of `p`. -/
theorem IsBerge.rousselRubio {G : SimpleGraph V} (hG : IsBerge G) {X : Set V}
    (hX : (Gᶜ.induce X).Preconnected) {u v : V} (p : G.Walk u v) (hp : IsInducedPath p)
    (hodd : Odd p.length) (hpX : ∀ w ∈ p.support, w ∉ X) (hu : ∀ x ∈ X, G.Adj u x)
    (hv : ∀ x ∈ X, G.Adj v x) :
    (∃ e ∈ p.edges, ∀ w ∈ e, ∀ x ∈ X, G.Adj w x) ∨
    (5 ≤ p.length ∧ ∃ a ∈ X, ∃ b ∈ X, ¬G.Adj a b ∧
      (∀ w ∈ p.support, G.Adj a w ↔ w = u ∨ w = p.getVert 1 ∨ w = v) ∧
      (∀ w ∈ p.support, G.Adj b w ↔ w = u ∨ w = p.getVert (p.length - 1) ∨ w = v)) ∨
    (p.length = 3 ∧ ∃ q : Gᶜ.Walk (p.getVert 1) (p.getVert 2),
      IsInducedPath q ∧ Odd q.length ∧ InteriorSubset q X) := by
  sorry

/-! ## Layers 5 to 7: prototypes of the main structures -/

/-- 5.1 `H` is a subdivision of `J`: an injection of the vertices of `J` and, for every dart of
`J`, a path of `H` (a track) between the images of its ends. The track of the reversed dart is the
reversed track; a vertex of a track that is the image of a vertex of `J` is one of its ends; two
tracks of darts that are not equal or reverse to each other meet only in images of vertices of
`J`; every vertex of `H` is on a track or is an image; every edge of `H` is an edge of a track. -/
structure Subdivision {W U : Type*} (J : SimpleGraph W) (H : SimpleGraph U) where
  toFun : W ↪ U
  track : ∀ d : J.Dart, H.Walk (toFun d.fst) (toFun d.snd)
  isPath_track : ∀ d, (track d).IsPath
  support_track_symm : ∀ d, (track d.symm).support = (track d).support.reverse
  eq_of_mem_support : ∀ d w, toFun w ∈ (track d).support → w = d.fst ∨ w = d.snd
  mem_range_of_mem_support : ∀ d d', d' ≠ d → d' ≠ d.symm → ∀ x ∈ (track d).support,
    x ∈ (track d').support → x ∈ Set.range toFun
  exists_mem_support : ∀ x, x ∈ Set.range toFun ∨ ∃ d, x ∈ (track d).support
  exists_mem_edges : ∀ e ∈ H.edgeSet, ∃ d, e ∈ (track d).edges

/-- 5.1 An appearance of `J` in `G`: a bipartite subdivision `H` of `J` on some `Fin n` with an
induced embedding of its line graph in `G`. -/
structure Appearance {W : Type*} (J : SimpleGraph W) (G : SimpleGraph V) where
  n : ℕ
  H : SimpleGraph (Fin n)
  isBipartite : H.IsBipartite
  subdivision : Subdivision J H
  embedding : H.lineGraph ↪g G

/-- 5.5 A `uv`-rung of a family of strips `S` and sets `N`: an induced path with vertices in
`S s(u, v)` whose first vertex is its only vertex in `N u` and whose last vertex is its only vertex
in `N v`. -/
def IsStripSystemRung {W : Type*} (S : Sym2 W → Set V) (N : W → Set V) (u v : W)
    {G : SimpleGraph V} {s t : V} (p : G.Walk s t) : Prop :=
  IsInducedPath p ∧ (∀ x ∈ p.support, x ∈ S s(u, v)) ∧
    (∀ x ∈ p.support, x ∈ N u ↔ x = s) ∧ ∀ x ∈ p.support, x ∈ N v ↔ x = t

/-- 5.5 A `J`-strip system `(S, N)` in `G`. The last field is the parity condition: there is a
choice of lengths of rungs, one for each edge, whose sum around every cycle of `J` has the parity of
the length of the cycle. -/
structure IsStripSystem {W : Type*} (G : SimpleGraph V) (J : SimpleGraph W)
    (S : Sym2 W → Set V) (N : W → Set V) : Prop where
  disjoint : ∀ e ∈ J.edgeSet, ∀ e' ∈ J.edgeSet, e ≠ e' → Disjoint (S e) (S e')
  subset_iUnion : ∀ u, N u ⊆ ⋃ v ∈ J.neighborSet u, S s(u, v)
  exists_rung : ∀ u v, J.Adj u v → ∀ x ∈ S s(u, v), ∃ (s t : V) (p : G.Walk s t),
    IsStripSystemRung S N u v p ∧ x ∈ p.support
  not_adj : ∀ u v w x, J.Adj u v → J.Adj w x → u ≠ w → u ≠ x → v ≠ w → v ≠ x →
    ∀ a ∈ S s(u, v), ∀ b ∈ S s(w, x), ¬G.Adj a b
  adj_iff : ∀ u v w, J.Adj u v → J.Adj u w → v ≠ w →
    ∀ a ∈ S s(u, v), ∀ b ∈ S s(u, w), G.Adj a b ↔ a ∈ N u ∧ b ∈ N u
  exists_special : ∃ ℓ : Sym2 W → ℕ,
    (∀ u v, J.Adj u v → ∃ (s t : V) (p : G.Walk s t),
      IsStripSystemRung S N u v p ∧ p.length = ℓ s(u, v)) ∧
    ∀ (w : W) (c : J.Walk w w), c.IsCycle → (c.edges.map ℓ).sum % 2 = c.length % 2

/-- 6.1 The adjacencies between a path `P` from `a` to `b` and an antipath `Q` from `x` to `y` in
a knot: the only edges between `V(P)` and `{x, y}` are `ax` and `by`, and the only nonedges between
`V(Q)` and `{a, b}` are `ay` and `bx`. -/
def IsKnotLink {G : SimpleGraph V} {a b x y : V} (P : G.Walk a b) (Q : Gᶜ.Walk x y) : Prop :=
  (∀ p ∈ P.support, (G.Adj p x ↔ p = a) ∧ (G.Adj p y ↔ p = b)) ∧
    ∀ q ∈ Q.support, (¬G.Adj q a ↔ q = y) ∧ (¬G.Adj q b ↔ q = x)

/-- 6.1 A knot `(P₁, P₂, Q₁, Q₂)`: two paths and two antipaths, pairwise disjoint, of length at
least one, with no edges between `P₁` and `P₂` and all edges between `Q₁` and `Q₂`, linked as in
`IsKnotLink`, the antipath `Q₂` being linked to `P₂` in the reversed direction. -/
def IsKnot {G : SimpleGraph V} {a₁ b₁ a₂ b₂ x₁ y₁ x₂ y₂ : V} (P₁ : G.Walk a₁ b₁)
    (P₂ : G.Walk a₂ b₂) (Q₁ : Gᶜ.Walk x₁ y₁) (Q₂ : Gᶜ.Walk x₂ y₂) : Prop :=
  IsInducedPath P₁ ∧ IsInducedPath P₂ ∧ IsInducedPath Q₁ ∧ IsInducedPath Q₂ ∧
    1 ≤ P₁.length ∧ 1 ≤ P₂.length ∧ 1 ≤ Q₁.length ∧ 1 ≤ Q₂.length ∧
    P₁.support.Disjoint P₂.support ∧ P₁.support.Disjoint Q₁.support ∧
    P₁.support.Disjoint Q₂.support ∧ P₂.support.Disjoint Q₁.support ∧
    P₂.support.Disjoint Q₂.support ∧ Q₁.support.Disjoint Q₂.support ∧
    (∀ p ∈ P₁.support, ∀ p' ∈ P₂.support, ¬G.Adj p p') ∧
    (∀ q ∈ Q₁.support, ∀ q' ∈ Q₂.support, G.Adj q q') ∧
    IsKnotLink P₁ Q₁ ∧ IsKnotLink P₁ Q₂ ∧ IsKnotLink P₂ Q₁ ∧ IsKnotLink P₂ Q₂.reverse

/-- 6.1 A rung of `(A, C, B)`: an induced path from a vertex of `A` to a vertex of `B` with no
other vertex in `A ∪ B` and with interior in `C`. -/
def IsRung (A C B : Set V) {G : SimpleGraph V} {a b : V} (p : G.Walk a b) : Prop :=
  IsInducedPath p ∧ a ∈ A ∧ b ∈ B ∧
    ∀ x ∈ p.support, (x ∈ A → x = a) ∧ (x ∈ B → x = b) ∧ (x ≠ a → x ≠ b → x ∈ C)

/-- 6.1 A strip `(A, C, B)`: pairwise disjoint sets with `A`, `B` nonempty such that every vertex
of `A ∪ B ∪ C` is on a rung. -/
def IsStrip (G : SimpleGraph V) (A C B : Set V) : Prop :=
  Disjoint A B ∧ Disjoint A C ∧ Disjoint B C ∧ A.Nonempty ∧ B.Nonempty ∧
    ∀ x ∈ A ∪ B ∪ C, ∃ (a b : V) (p : G.Walk a b), IsRung A C B p ∧ x ∈ p.support

/-- 7.1 A step: two vertex-disjoint rungs whose first vertices are adjacent, whose last vertices
are adjacent, and with no other edges between them. -/
def IsStep (A C B : Set V) {G : SimpleGraph V} {a₁ b₁ a₂ b₂ : V} (p₁ : G.Walk a₁ b₁)
    (p₂ : G.Walk a₂ b₂) : Prop :=
  IsRung A C B p₁ ∧ IsRung A C B p₂ ∧ p₁.support.Disjoint p₂.support ∧ G.Adj a₁ a₂ ∧ G.Adj b₁ b₂ ∧
    ∀ x ∈ p₁.support, ∀ y ∈ p₂.support, G.Adj x y → (x = a₁ ∧ y = a₂) ∨ (x = b₁ ∧ y = b₂)

/-- 7.1 A step-connected strip: every vertex is in a step, and every partition of `A`, or of `B`,
into two nonempty sets is crossed by a step. -/
def IsStepConnected (G : SimpleGraph V) (A C B : Set V) : Prop :=
  IsStrip G A C B ∧
    (∀ x ∈ A ∪ B ∪ C, ∃ (a₁ b₁ a₂ b₂ : V) (p₁ : G.Walk a₁ b₁) (p₂ : G.Walk a₂ b₂),
      IsStep A C B p₁ p₂ ∧ x ∈ p₁.support) ∧
    (∀ X ⊆ A, X.Nonempty → (A \ X).Nonempty →
      ∃ (a₁ b₁ a₂ b₂ : V) (p₁ : G.Walk a₁ b₁) (p₂ : G.Walk a₂ b₂),
        IsStep A C B p₁ p₂ ∧ a₁ ∈ X ∧ a₂ ∉ X) ∧
    ∀ Y ⊆ B, Y.Nonempty → (B \ Y).Nonempty →
      ∃ (a₁ b₁ a₂ b₂ : V) (p₁ : G.Walk a₁ b₁) (p₂ : G.Walk a₂ b₂),
        IsStep A C B p₁ p₂ ∧ b₁ ∈ Y ∧ b₂ ∉ Y

/-- 7.1 A left-star of `(A, C, B)`: a vertex outside the strip, complete to `A` and anticomplete
to `B ∪ C`. A right-star is a left-star of `(B, C, A)`. -/
def IsLeftStar (G : SimpleGraph V) (A C B : Set V) (v : V) : Prop :=
  v ∉ A ∪ B ∪ C ∧ (∀ a ∈ A, G.Adj v a) ∧ ∀ x ∈ B ∪ C, ¬G.Adj v x

/-- 7.1 A banister: an induced path outside the strip from a left-star to a right-star with no
edges between its interior and the strip. -/
def IsBanister (A C B : Set V) {G : SimpleGraph V} {a₀ b₀ : V} (p : G.Walk a₀ b₀) : Prop :=
  IsInducedPath p ∧ (∀ x ∈ p.support, x ∉ A ∪ B ∪ C) ∧ IsLeftStar G A C B a₀ ∧
    IsLeftStar G B C A b₀ ∧
    ∀ x ∈ p.support, x ≠ a₀ → x ≠ b₀ → ∀ y ∈ A ∪ B ∪ C, ¬G.Adj x y

/-- 7.2 A staircase: a step-connected strip with a banister of length at least three. -/
def IsStaircase (A C B : Set V) {G : SimpleGraph V} {a₀ b₀ : V} (p : G.Walk a₀ b₀) : Prop :=
  IsStepConnected G A C B ∧ IsBanister A C B p ∧ 3 ≤ p.length

/-- 7.2 A maximal staircase: no staircase of the same graph has a strip containing `A`, `C`, `B`
termwise and with a strictly larger vertex set. -/
def IsMaximalStaircase (A C B : Set V) {G : SimpleGraph V} {a₀ b₀ : V} (p : G.Walk a₀ b₀) :
    Prop :=
  IsStaircase A C B p ∧
    ∀ (A' C' B' : Set V) (a' b' : V) (p' : G.Walk a' b'), IsStaircase A' C' B' p' →
      A ⊆ A' → B ⊆ B' → C ⊆ C' → A' ∪ B' ∪ C' ⊆ A ∪ B ∪ C

/-- 7.2 A strongly maximal staircase: a maximal staircase such that `C` is nonempty or no
staircase of the complement, with any banister, has a strip with a strictly larger vertex set. -/
def IsStronglyMaximalStaircase (A C B : Set V) {G : SimpleGraph V} {a₀ b₀ : V}
    (p : G.Walk a₀ b₀) : Prop :=
  IsMaximalStaircase A C B p ∧
    (C.Nonempty ∨ ∀ (A' C' B' : Set V) (a' b' : V) (p' : Gᶜ.Walk a' b'),
      IsStaircase A' C' B' p' → A ∪ B ∪ C ⊆ A' ∪ B' ∪ C' → A' ∪ B' ∪ C' ⊆ A ∪ B ∪ C)

/-! ## Layer 10: the decomposition theorem and the strong perfect graph theorem -/

/-- 10.2 The decomposition theorem for Berge graphs: a finite Berge graph is basic, or it or its
complement admits a proper 2-join, or it admits a proper homogeneous pair, or it admits a balanced
skew partition. -/
theorem IsBerge.isBasic_or_decomposition [Finite V] {G : SimpleGraph V} (hG : IsBerge G) :
    IsBasic G ∨ (∃ X₁ X₂, IsProperTwoJoin G X₁ X₂) ∨ (∃ X₁ X₂, IsProperTwoJoin Gᶜ X₁ X₂) ∨
      (∃ A B, IsProperHomogeneousPair G A B) ∨ ∃ A B, IsBalancedSkewPartition G A B := by
  sorry

/-- 10.3 There is no minimum imperfect graph. -/
theorem not_isMinimumImperfect (G : SimpleGraph V) : ¬IsMinimumImperfect G := by
  sorry

/-- 10.3 The strong perfect graph theorem: a graph is perfect if and only if it is Berge. No
finiteness is assumed. -/
theorem isPerfect_iff_isBerge {G : SimpleGraph V} : IsPerfect G ↔ IsBerge G := by
  sorry

/-- 10.3 The strong perfect graph theorem for a finite graph, with every induced subgraph named:
the chromatic number of every induced subgraph equals its clique number exactly when no odd cycle
on at least five vertices is an induced subgraph of the graph or of its complement. -/
theorem forall_chromaticNumber_induce_eq_cliqueNum_iff [Finite V] {G : SimpleGraph V} :
    (∀ s : Set V, (G.induce s).chromaticNumber = (G.induce s).cliqueNum) ↔
      ∀ n, 5 ≤ n → Odd n → ¬(cycleGraph n ⊴ G) ∧ ¬(cycleGraph n ⊴ Gᶜ) := by
  sorry

/-- 10.3 A finite minimal imperfect graph is an odd cycle on at least five vertices or the
complement of one. -/
theorem IsMinimalImperfect.exists_iso_cycleGraph [Finite V] {G : SimpleGraph V}
    (hG : IsMinimalImperfect G) :
    ∃ n, 5 ≤ n ∧ Odd n ∧ (Nonempty (G ≃g cycleGraph n) ∨ Nonempty (G ≃g (cycleGraph n)ᶜ)) := by
  sorry

end TauCetiRoadmap.StrongPerfectGraphTheorem
