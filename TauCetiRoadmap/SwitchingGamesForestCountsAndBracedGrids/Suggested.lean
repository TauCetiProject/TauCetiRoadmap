import Mathlib

/-!
# Switching games, forest counts and braced grids: target signatures

**This file is not the roadmap.** The roadmap is `README.md`; the statements below are suggested
forms of its targets, not an exhaustive checklist. Every theorem is `sorry`; every definition has a
real body.

Graphs are Mathlib's `SimpleGraph V` on a finite type; a set `S` of unordered pairs is read as the
spanning subgraph `SimpleGraph.fromEdgeSet S` on all of `V`. Matroids are Mathlib's `Matroid α`.
The switching game is played on a finite set `N` of elements by Cut and Short, Cut first; Short
wins when the set she has tagged at the end satisfies the goal `W`. A framework in the plane is
a family of points `p : ι → ℝ × ℝ` with a bar relation; its infinitesimal flexes are the
velocities `u : ι → ℝ × ℝ` that keep every bar length fixed to first order.
-/

noncomputable section

open Finset Matroid

namespace TauCetiRoadmap.SwitchingGamesForestCountsAndBracedGrids

/-! ## Layer 1: one edge more than `k` forests -/

section Forests

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- 1.1 Adding any edge to `G` leaves a union of `k` forests (Nash-Williams; the case `k = 2` is
the Laman count `i(X) ≤ 2|X| - 3`). For every pair `u ≠ v` the edges of `G` split into `k`
pairwise disjoint forests, in one of which `u` and `v` are not joined, if and only if every set
`X` of at least two vertices spans at most `k (|X| - 1) - 1` edges. -/
theorem forall_exists_forests_iff (G : SimpleGraph V) [DecidableRel G.Adj] (k : ℕ) :
    (∀ u v : V, u ≠ v → ∃ F : Fin k → Set (Sym2 V),
      (∀ i, F i ⊆ G.edgeSet ∧ (SimpleGraph.fromEdgeSet (F i)).IsAcyclic) ∧
        Pairwise (Function.onFun Disjoint F) ∧ ⋃ i, F i = G.edgeSet ∧
          ∃ i, ¬ (SimpleGraph.fromEdgeSet (F i)).Reachable u v) ↔
      ∀ X : Finset V, 2 ≤ #X → #(G.edgeFinset ∩ X.sym2) + 1 + k ≤ k * #X := by
  sorry

end Forests

/-! ## Layer 2: the switching game on a matroid -/

section Cospanning

variable {α : Type*}

/-- 2.1 Edmonds' cospanning-set theorem. In a finite matroid, with `N` and `K` sets of elements,
there are `k` pairwise disjoint subsets of `N` with one common closure containing `K` if and
only if there is no contraction `M ／ C` in which `N \ C` is the union of `k` independent sets,
one of which does not span `K \ C`. -/
theorem exists_cospanning_iff (M : Matroid α) [M.Finite] {N : Set α} (hN : N ⊆ M.E)
    (K : Set α) (k : ℕ) :
    (∃ A : Fin k → Set α, (∀ i, A i ⊆ N) ∧ Pairwise (Function.onFun Disjoint A) ∧
        (∀ i j, M.closure (A i) = M.closure (A j)) ∧ ∀ i, K ⊆ M.closure (A i)) ↔
      ¬ ∃ C ⊆ M.E, ∃ I : Fin k → Set α, (∀ i, (M ／ C).Indep (I i)) ∧ ⋃ i, I i = N \ C ∧
        ∃ i, ¬ K \ C ⊆ (M ／ C).closure (I i) := by
  sorry

end Cospanning

section Game

variable {α : Type*} [DecidableEq α]

/-- 2.0 Short wins from a position of the switching game with goal `W`. The position is the set
`U` of untagged elements, the set `S` of elements Short has tagged, and whose turn it is. When
`U` is empty the game is over and Short has won if `W S`. Otherwise, if Cut is to move, Short
wins if she wins after every tag of Cut; if Short is to move, she wins if some tag of hers leads
to a position she wins. -/
def ShortWinsFrom (W : Set α → Prop) (cutToMove : Bool) (U S : Finset α) : Prop :=
  if U = ∅ then W S
  else if cutToMove then ∀ e, e ∈ U → ShortWinsFrom W false (U.erase e) S
  else ∃ e, ∃ (_ : e ∈ U), ShortWinsFrom W true (U.erase e) (insert e S)
termination_by U.card
decreasing_by all_goals exact Finset.card_erase_lt_of_mem ‹_›

/-- 2.0 Short wins the switching game on `N` with goal `W`, Cut moving first. -/
def ShortWins (N : Finset α) (W : Set α → Prop) : Prop :=
  ShortWinsFrom W true N ∅

/-- 2.2 Lehman's theorem. In the switching game on a finite set `N` of elements of a finite
matroid, where Short wins when her tagged set spans `K`, Short wins with Cut moving first if and
only if `N` contains two disjoint sets with the same closure, and that closure contains `K`. -/
theorem shortWins_iff (M : Matroid α) [M.Finite] (N : Finset α) (K : Set α) :
    ShortWins N (fun S ↦ K ⊆ M.closure S) ↔
      ∃ A B : Set α, A ⊆ N ∧ B ⊆ N ∧ Disjoint A B ∧ M.closure A = M.closure B ∧
        K ⊆ M.closure A := by
  sorry

end Game

/-! ## Layer 3: Shannon's switching game on a graph -/

section Shannon

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- 3.1 The spanning switching game (Lehman). On a finite graph, Short, moving second, can tag
the edges of a connected spanning subgraph if and only if the graph has two edge-disjoint
spanning trees. -/
theorem shortWins_connected_iff (G : SimpleGraph V) [DecidableRel G.Adj] :
    ShortWins G.edgeFinset (fun S ↦ (SimpleGraph.fromEdgeSet S).Connected) ↔
      ∃ T₁ T₂ : Set (Sym2 V), T₁ ⊆ G.edgeSet ∧ T₂ ⊆ G.edgeSet ∧ Disjoint T₁ T₂ ∧
        (SimpleGraph.fromEdgeSet T₁).IsTree ∧ (SimpleGraph.fromEdgeSet T₂).IsTree := by
  sorry

/-- 3.2 Shannon's switching game (Lehman). On a finite graph with terminals `s` and `t`, Short,
moving second, can tag the edges of a path from `s` to `t` if and only if some set `U` of
vertices containing `s` and `t` carries two edge-disjoint spanning trees of the subgraph induced
by `G` on `U`. -/
theorem shortWins_reachable_iff (G : SimpleGraph V) [DecidableRel G.Adj] (s t : V) :
    ShortWins G.edgeFinset (fun S ↦ (SimpleGraph.fromEdgeSet S).Reachable s t) ↔
      ∃ U : Set V, s ∈ U ∧ t ∈ U ∧ ∃ T₁ T₂ : Set (Sym2 V), T₁ ⊆ G.edgeSet ∧ T₂ ⊆ G.edgeSet ∧
        Disjoint T₁ T₂ ∧ ((SimpleGraph.fromEdgeSet T₁).induce U).IsTree ∧
          ((SimpleGraph.fromEdgeSet T₂).induce U).IsTree := by
  sorry

end Shannon

/-! ## Layer 4: braced grids -/

section Grids

variable {ι : Type*}

/-- 4.0 The infinitesimal flexes of a framework in the plane with points `p` and bars `bar`:
the velocity fields `u` with `(u i - u j) · (p i - p j) = 0` for every bar `i j`. -/
def infFlexes (p : ι → ℝ × ℝ) (bar : ι → ι → Prop) : Submodule ℝ (ι → ℝ × ℝ) where
  carrier := {u | ∀ i j, bar i j →
    ((u i).1 - (u j).1) * ((p i).1 - (p j).1) + ((u i).2 - (u j).2) * ((p i).2 - (p j).2) = 0}
  zero_mem' := by intro i j _; simp
  add_mem' := by
    intro u w hu hw i j h
    simp only [Pi.add_apply, Prod.fst_add, Prod.snd_add]
    linear_combination hu i j h + hw i j h
  smul_mem' := by
    intro c u hu i j h
    simp only [Pi.smul_apply, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    linear_combination c * hu i j h

/-- 4.0 A framework is infinitesimally rigid when every infinitesimal flex is the velocity field
of a rigid motion: a translation `(a, b)` plus a rotation with angular speed `ω` about the
origin. -/
def IsInfRigid (p : ι → ℝ × ℝ) (bar : ι → ι → Prop) : Prop :=
  ∀ u ∈ infFlexes p bar, ∃ a b ω : ℝ, ∀ i, u i = (a - ω * (p i).2, b + ω * (p i).1)

/-- 4.0 The joint `(a, b)` of the grid of `m × n` unit squares sits at the point `(a, b)`. -/
def gridPoint (m n : ℕ) (q : Fin (m + 1) × Fin (n + 1)) : ℝ × ℝ :=
  ((q.1 : ℕ), (q.2 : ℕ))

/-- 4.0 The bars of the braced grid: the sides of the unit squares, and the diagonal from
`(i, j)` to `(i + 1, j + 1)` of each braced square `(i, j) ∈ B`. -/
def IsGridBar (m n : ℕ) (B : Set (Fin m × Fin n)) (q r : Fin (m + 1) × Fin (n + 1)) : Prop :=
  ((r.1 : ℕ) = q.1 + 1 ∧ r.2 = q.2) ∨ (r.1 = q.1 ∧ (r.2 : ℕ) = q.2 + 1) ∨
    ∃ s ∈ B, (q.1 : ℕ) = s.1 ∧ (q.2 : ℕ) = s.2 ∧ (r.1 : ℕ) = s.1 + 1 ∧ (r.2 : ℕ) = s.2 + 1

/-- 4.0 The bracing graph: the bipartite graph on the `m` columns and the `n` rows of squares,
with the column `i` joined to the row `j` when the square `(i, j)` is braced. -/
def braceGraph {m n : ℕ} (B : Set (Fin m × Fin n)) : SimpleGraph (Fin m ⊕ Fin n) :=
  SimpleGraph.fromRel fun x y ↦ ∃ s ∈ B, x = Sum.inl s.1 ∧ y = Sum.inr s.2

/-- 4.1 The infinitesimal flexes of a braced grid form a space of dimension two more than the
number of connected components of the bracing graph. -/
theorem finrank_infFlexes_grid (m n : ℕ) (B : Set (Fin m × Fin n)) :
    Module.finrank ℝ (infFlexes (gridPoint m n) (IsGridBar m n B)) =
      2 + Nat.card (braceGraph B).ConnectedComponent := by
  sorry

/-- 4.1 The Bolker–Crapo theorem. A braced grid with `m + n ≥ 1` is infinitesimally rigid if
and only if its bracing graph is connected. -/
theorem isInfRigid_grid_iff {m n : ℕ} (hmn : 0 < m + n) (B : Set (Fin m × Fin n)) :
    IsInfRigid (gridPoint m n) (IsGridBar m n B) ↔ (braceGraph B).Connected := by
  sorry

end Grids

end TauCetiRoadmap.SwitchingGamesForestCountsAndBracedGrids
