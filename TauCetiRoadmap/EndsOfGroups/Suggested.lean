module

import Mathlib

/-!
# EndsOfGroups: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definition and headline theorems against the pinned Mathlib, each
theorem with `sorry`; the forms are suggestions.

The Cayley graph of a generating family `P` is written `SimpleGraph.mulCayley (Set.range P.val)`,
which is the definition of `Group.Generators.cayleySimpleGraph` in QuasiIsometries §3.2. The
theorems about groups are stated for the Cayley graph of an arbitrary generating family with
finite index type, which is what `Group.numEnds` of §2.1 unfolds to.

Stated here: the number of ends of a graph and its description by Mathlib's ends (§1.1); the
ray, the line and the grid (§1.2); invariance under quasi-isometry (§1.3); independence of the
generating family (§2.1); the Freudenthal–Hopf theorem (§2.3); free abelian and free groups
(§3.1); two-ended groups (§4.1).
-/

namespace TauCetiRoadmap.EndsOfGroups

/-! ## Layer 1: ends of graphs -/

/-- The number of ends of a graph: the supremum, over finite sets `K` of vertices, of the number
of infinite components of the complement of `K` (§1.1). -/
noncomputable def numEnds {V : Type*} (G : SimpleGraph V) : ℕ∞ :=
  ⨆ K : Finset V, ENat.card {C : G.ComponentCompl (K : Set V) // C.supp.Infinite}

/-- For a locally finite connected graph, the number of ends is the cardinality of Mathlib's
type of ends (§1.1). -/
theorem numEnds_eq_card_end {V : Type*} (G : SimpleGraph V) [G.LocallyFinite]
    (hG : G.Connected) : numEnds G = ENat.card G.end := by
  sorry

/-- The ray has one end (§1.2). -/
theorem numEnds_hasse_nat : numEnds (SimpleGraph.hasse ℕ) = 1 := by
  sorry

/-- The line has two ends (§1.2). -/
theorem numEnds_hasse_int : numEnds (SimpleGraph.hasse ℤ) = 2 := by
  sorry

/-- The planar grid has one end (§1.2). -/
theorem numEnds_boxProd_hasse_int :
    numEnds ((SimpleGraph.hasse ℤ).boxProd (SimpleGraph.hasse ℤ)) = 1 := by
  sorry

/-- Quasi-isometric locally finite connected graphs have the same number of ends (§1.3). -/
theorem numEnds_eq_of_quasiIsometry {V W : Type*} (G : SimpleGraph V) (H : SimpleGraph W)
    [G.LocallyFinite] [H.LocallyFinite] (hG : G.Connected) (hH : H.Connected) (f : V → W)
    (c : ℕ) (h₁ : ∀ u v, H.dist (f u) (f v) ≤ c * G.dist u v + c)
    (h₂ : ∀ u v, G.dist u v ≤ c * H.dist (f u) (f v) + c)
    (h₃ : ∀ w, ∃ v, H.dist (f v) w ≤ c) : numEnds G = numEnds H := by
  sorry

/-! ## Layer 2: ends of groups -/

variable {G ι κ : Type*} [Group G]

/-- The number of ends of the Cayley graph does not depend on the finite generating family
(§2.1). -/
theorem numEnds_mulCayley_eq [Finite ι] [Finite κ] (P : Group.Generators G ι)
    (Q : Group.Generators G κ) :
    numEnds (SimpleGraph.mulCayley (Set.range P.val)) =
      numEnds (SimpleGraph.mulCayley (Set.range Q.val)) := by
  sorry

/-- **Freudenthal–Hopf** (§2.3): a finitely generated group has zero, one, two or infinitely
many ends. -/
theorem numEnds_mulCayley_mem [Finite ι] (P : Group.Generators G ι) :
    numEnds (SimpleGraph.mulCayley (Set.range P.val)) ∈ ({0, 1, 2, ⊤} : Set ℕ∞) := by
  sorry

/-- A finitely generated group has no ends iff it is finite (§2.3). -/
theorem numEnds_mulCayley_eq_zero_iff [Finite ι] (P : Group.Generators G ι) :
    numEnds (SimpleGraph.mulCayley (Set.range P.val)) = 0 ↔ Finite G := by
  sorry

/-! ## Layer 3: computations -/

/-- The infinite cyclic group has two ends (§3.1). -/
theorem numEnds_mulCayley_int [Finite ι] (P : Group.Generators (Multiplicative ℤ) ι) :
    numEnds (SimpleGraph.mulCayley (Set.range P.val)) = 2 := by
  sorry

/-- A free abelian group of rank at least two has one end (§3.1). -/
theorem numEnds_mulCayley_freeAbelian [Finite ι] {n : ℕ} (hn : 2 ≤ n)
    (P : Group.Generators (Multiplicative (Fin n → ℤ)) ι) :
    numEnds (SimpleGraph.mulCayley (Set.range P.val)) = 1 := by
  sorry

/-- A free group of rank at least two has infinitely many ends (§3.1). -/
theorem numEnds_mulCayley_freeGroup {n : ℕ} (hn : 2 ≤ n) :
    numEnds (SimpleGraph.mulCayley
      (Set.range (FreeGroup.of : Fin n → FreeGroup (Fin n)))) = ⊤ := by
  sorry

/-! ## Layer 4: groups with two ends -/

/-- A finitely generated group has two ends iff it is infinite and virtually cyclic (§4.1). -/
theorem numEnds_mulCayley_eq_two_iff [Finite ι] (P : Group.Generators G ι) :
    numEnds (SimpleGraph.mulCayley (Set.range P.val)) = 2 ↔
      Infinite G ∧ Group.IsVirtuallyCyclic G := by
  sorry

end TauCetiRoadmap.EndsOfGroups
