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

Stated here: Berge graphs, their characterisation by holes, and the fact that perfect graphs are
Berge (Layer 1); minimal and minimum imperfect graphs (Layer 1); Chvátal's star cutset lemma and
Olariu's antitwin lemma (Layer 2); the basic classes and their perfection (Layer 2); the three
decompositions and the theorems that a minimal or minimum imperfect graph admits none of them
(Layer 3); the Roussel–Rubio lemma (Layer 4); the decomposition theorem and the strong perfect
graph theorem (Layer 10).

Not stated: the structural theorems of Layers 5 to 9. They are steps towards the decomposition
theorem, not headline theorems, and their statements need the carriers of those layers
(appearances, strip systems, knots, strips, staircases, cubes, wheels and wheel systems). Each is a
README target with its hypotheses.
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

/-- 2.3 Olariu's antitwin lemma: a finite minimal imperfect graph has no two distinct vertices `u`,
`v` such that every other vertex is adjacent to exactly one of them. -/
theorem IsMinimalImperfect.not_antitwins [Finite V] {G : SimpleGraph V}
    (hG : IsMinimalImperfect G) {u v : V} (huv : u ≠ v) :
    ¬∀ w, w ≠ u → w ≠ v → (G.Adj w u ↔ ¬G.Adj w v) := by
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

/-- 3.2 The consequence for proper homogeneous pairs of the homogeneous pair lemma of Chvátal and
Sbihi: no minimal imperfect graph admits a proper homogeneous pair. -/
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

/-! ## Layer 10: the decomposition theorem and the strong perfect graph theorem -/

/-- 10.2 The decomposition theorem for Berge graphs: a finite Berge graph is basic, or it or its
complement admits a proper 2-join, or it admits a proper homogeneous pair, or it admits a balanced
skew partition. -/
theorem IsBerge.isBasic_or_decomposition [Finite V] {G : SimpleGraph V} (hG : IsBerge G) :
    IsBasic G ∨ (∃ X₁ X₂, IsProperTwoJoin G X₁ X₂) ∨ (∃ X₁ X₂, IsProperTwoJoin Gᶜ X₁ X₂) ∨
      (∃ A B, IsProperHomogeneousPair G A B) ∨ ∃ A B, IsBalancedSkewPartition G A B := by
  sorry

/-- 10.3 There is no minimum imperfect graph. No `Finite V` instance is assumed: finiteness is a
conjunct of `IsMinimumImperfect`. -/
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
