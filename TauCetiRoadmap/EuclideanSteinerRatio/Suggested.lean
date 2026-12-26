module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import TauCeti.Combinatorics.SimpleGraph.MinSpanningForest.Minimax
public import TauCeti.Combinatorics.SimpleGraph.MinSpanningForest.Weights

/-!
# Finite Steiner networks and the Euclidean Steiner ratio

**This file is not the roadmap.** The definitive specification is in `README.md`.
These are suggested forms for selected targets. The definitions have bodies.
The declarations with `sorry` are proof obligations. In particular,
`gilbert_pollak` reduces the planar bound to `steinerCost_attained` and
`connected_bound`, both of which remain open here.

The other principal target, the marked disk inequality (Theorem 2, §§3.2 and
5.2), has no statement in this file. At the pinned revisions neither Mathlib
nor Tau Ceti provides the triangulated polygon of §3.1 with its barycentric
carrier and intrinsic pseudometric given by an infimum over walks in faces.
-/

@[expose] public section

noncomputable section

open SimpleGraph
open scoped Classical

namespace TauCetiRoadmap.EuclideanSteinerRatio

/-! ## 1. Finite networks -/

/-- The infimum of total weights of trees on exactly the given vertices. -/
def minTreeWeight {V : Type*} [Finite V] (w : Sym2 V → ℝ) : ℝ :=
  sInf {c | ∃ T : SimpleGraph V, T.IsTree ∧ totalWeight w T = c}

/-- On a nonempty vertex type this is the existing minimum spanning forest
problem on the complete graph. The weight need not be positive or injective. -/
theorem exists_minTreeWeight {V : Type*} [Finite V] [Nonempty V] (w : Sym2 V → ℝ) :
    ∃ T : SimpleGraph V, T.IsMinSpanningForest w (completeGraph V) ∧
      T.IsTree ∧ totalWeight w T = minTreeWeight w := by
  obtain ⟨T, hT⟩ := exists_isMinSpanningForest w (completeGraph V)
  have ht := hT.isSpanningForest.isTree connected_top
  refine ⟨T, hT, ht, Eq.symm (IsLeast.csInf_eq ?_)⟩
  refine ⟨⟨T, ht, rfl⟩, ?_⟩
  rintro _ ⟨F, hF, rfl⟩
  exact hT.totalWeight_le (connected_top.isSpanningForest_iff_le_and_isTree.mpr ⟨le_top, hF⟩)

/-- Distance as a weight on unordered pairs. -/
def distWeight (X : Type*) [PseudoMetricSpace X] : Sym2 X → ℝ :=
  Sym2.lift ⟨fun x y => dist x y, dist_comm⟩

variable {X Y : Type*} [PseudoMetricSpace X] [PseudoMetricSpace Y]

/-- Spanning cost on the terminals alone, with the subspace distance. -/
def spanningCost (P : Finset X) : ℝ :=
  minTreeWeight (distWeight ↥P)

/-- Steiner cost. The vertex set can be any finite superset in the ambient space. -/
def steinerCost (P : Finset X) : ℝ :=
  sInf {c | ∃ Q : Finset X, P ⊆ Q ∧
    ∃ T : SimpleGraph ↥Q, T.IsTree ∧ totalWeight (distWeight ↥Q) T = c}

/-- A minimizing terminal tree exists even if distinct terminals are at distance zero. -/
theorem spanningCost_attained {P : Finset X} (hP : P.Nonempty) :
    ∃ T : SimpleGraph ↥P, T.IsTree ∧ totalWeight (distWeight ↥P) T = spanningCost P := by
  have := hP.to_subtype
  obtain ⟨T, _, hT, h⟩ := exists_minTreeWeight (distWeight ↥P)
  exact ⟨T, hT, h⟩

/-- Adding required terminals can only increase the Steiner cost. -/
theorem steinerCost_mono {P Q : Finset X} (h : P ⊆ Q) :
    steinerCost P ≤ steinerCost Q := by
  sorry

/-- A map on the ambient spaces transports every competing network. -/
theorem steinerCost_image_le (P : Finset X) (f : X → Y) (hf : LipschitzWith 1 f) :
    steinerCost (P.image f) ≤ steinerCost P := by
  sorry

/-- Check for §§1.2 and 6.3. Both costs recover the distance, even for coincident terminals. -/
theorem pair_costs (a b : X) :
    spanningCost {a, b} = dist a b ∧ steinerCost {a, b} = dist a b := by
  sorry

/-- In a proper metric space the infimum over finite supersets is attained (§1.3). -/
theorem steinerCost_attained {Z : Type*} [MetricSpace Z] [ProperSpace Z]
    {P : Finset Z} (hP : P.Nonempty) :
    ∃ Q : Finset Z, P ⊆ Q ∧ ∃ T : SimpleGraph ↥Q,
      T.IsTree ∧ totalWeight (distWeight ↥Q) T = steinerCost P := by
  sorry

/-- The denominator of the Steiner ratio is positive on its stated domain. -/
theorem spanningCost_pos {Z : Type*} [MetricSpace Z] {P : Finset Z} (hP : 2 ≤ P.card) :
    0 < spanningCost P := by
  sorry

/-! ## 2. Chains through the entire label set -/

variable {V W : Type*}

/-- Single linkage for the distance on all labels, including unmarked ones.
This local expression uses chains. The shared definition is proposed in
KMeansAndHierarchicalClustering §3.1 (PR #2957). -/
def bottleneck (p : V → X) (i j : V) : ℝ :=
  sInf {r : ℝ | 0 ≤ r ∧ Relation.ReflTransGen (fun u v => dist (p u) (p v) ≤ r) i j}

/-- The right side expands `singleLinkageUltra` from PR #2957 at the label distance.
Symmetry of each threshold relation suffices, even when labels coincide. -/
theorem bottleneck_eq_singleLinkageUltra (p : V → X) (i j : V) :
    bottleneck p i j =
      sInf {r : ℝ | 0 ≤ r ∧ Relation.EqvGen (fun u v => dist (p u) (p v) ≤ r) i j} := by
  unfold bottleneck
  congr 1
  ext r
  let R : V → V → Prop := fun u v => dist (p u) (p v) ≤ r
  have : Std.Symm R := ⟨fun u v h => by simpa [R, dist_comm (p u) (p v)] using h⟩
  change (0 ≤ r ∧ Relation.ReflTransGen R i j) ↔ (0 ≤ r ∧ Relation.EqvGen R i j)
  rw [Relation.eqvGen_eq_reflTransGen R]

/-- Symmetry allows the bottleneck distance to weight an unordered edge. -/
theorem bottleneck_comm (p : V → X) (i j : V) : bottleneck p i j = bottleneck p j i := by
  rw [bottleneck_eq_singleLinkageUltra, bottleneck_eq_singleLinkageUltra]
  congr 1
  ext r
  exact and_congr_right fun _ => ⟨Relation.EqvGen.symm _ _, Relation.EqvGen.symm _ _⟩

/-- Finiteness ensures that the threshold is attained. -/
theorem bottleneck_le_iff [Finite V] (p : V → X) (i j : V) (r : ℝ) :
    bottleneck p i j ≤ r ↔
      0 ≤ r ∧ Relation.ReflTransGen (fun u v => dist (p u) (p v) ≤ r) i j := by
  sorry

/-- The endpoints of tree edges belong to A. Intermediate labels of chains range over V. -/
def markedCost (p : V → X) (A : Finset V) : ℝ :=
  minTreeWeight (V := ↥A) (Sym2.lift
    ⟨fun i j => bottleneck p i.val j.val, fun i j => bottleneck_comm p i.val j.val⟩)

/-- With every label marked one recovers the ordinary spanning cost, even with repetitions. -/
theorem markedCost_univ [Fintype V] (p : V → X) :
    markedCost p Finset.univ = spanningCost (Finset.univ.image p) := by
  sorry

/-- The map must control all label pairs, including those outside the marking. -/
theorem markedCost_image_le [Finite V] [Finite W] (p : V → X) (q : W → Y) (f : V → W)
    (hf : ∀ i j, dist (q (f i)) (q (f j)) ≤ dist (p i) (p j)) (A : Finset V) :
    markedCost q (A.image f) ≤ markedCost p A := by
  sorry

/-! ## The planar conclusions -/

/-- The real Euclidean plane, with its Euclidean norm. -/
abbrev Plane := EuclideanSpace ℝ (Fin 2)

/-- The lower bound holds for every connected competitor, before taking an infimum. -/
theorem connected_bound {P Q : Finset Plane} (hP : P.Nonempty) (hPQ : P ⊆ Q)
    (G : SimpleGraph ↥Q) (hG : G.Connected) :
    Real.sqrt 3 / 2 * spanningCost P ≤ totalWeight (distWeight ↥Q) G := by
  sorry

/-- The sharp planar inequality has no general-position hypothesis. -/
theorem gilbert_pollak (P : Finset Plane) (hP : 2 ≤ P.card) :
    Real.sqrt 3 / 2 * spanningCost P ≤ steinerCost P := by
  obtain ⟨Q, hPQ, T, hT, h⟩ := steinerCost_attained
    (P := P) (Finset.card_pos.mp (by omega))
  exact (connected_bound (Finset.card_pos.mp (by omega)) hPQ T hT.connected).trans_eq h

/-- Every equilateral triangle of positive side length realizes the two stated costs. -/
theorem equilateral_costs (a b c : Plane) {s : ℝ} (hs : 0 < s)
    (hab : dist a b = s) (hac : dist a c = s) (hbc : dist b c = s) :
    spanningCost {a, b, c} = 2 * s ∧ steinerCost {a, b, c} = Real.sqrt 3 * s := by
  sorry

/-- Ratios use terminal sets of cardinality at least two. -/
def planarRatios : Set ℝ :=
  {r | ∃ P : Finset Plane, 2 ≤ P.card ∧ steinerCost P / spanningCost P = r}

/-- The minimum statement includes existence of an attaining set. -/
theorem isLeast_planarRatios : IsLeast planarRatios (Real.sqrt 3 / 2) := by
  sorry

/-- Check for §6.3. The minimum statement gives the infimum without a further estimate. -/
theorem sInf_planarRatios : sInf planarRatios = Real.sqrt 3 / 2 :=
  isLeast_planarRatios.csInf_eq

/-- Equivalent sharp constant stated entirely in terms of graphs. -/
theorem isGreatest_connected_bound :
    IsGreatest {c : ℝ | ∀ P Q : Finset Plane, 2 ≤ P.card → P ⊆ Q →
      ∀ G : SimpleGraph ↥Q, G.Connected →
        ∃ T : SimpleGraph ↥P, T.IsTree ∧
          c * totalWeight (distWeight ↥P) T ≤ totalWeight (distWeight ↥Q) G}
      (Real.sqrt 3 / 2) := by
  sorry

end TauCetiRoadmap.EuclideanSteinerRatio
