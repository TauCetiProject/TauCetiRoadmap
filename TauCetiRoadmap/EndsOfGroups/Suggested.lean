module

import Mathlib

/-!
# EndsOfGroups: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definition and headline theorems against the pinned Mathlib, each
theorem with `sorry`; the forms are suggestions.

The Cayley graph of a generating family `P` is written `SimpleGraph.mulCayley (Set.range P.val)`,
the graph whose distance CoarseGeometryOfGroupsDictionary §1.4 computes. The theorems about
groups are stated for the Cayley graph of an arbitrary generating family with finite index type,
which is what `Group.numEnds` of §2.1 unfolds to.

CoarseGeometryOfGroupsDictionary §1.5 counts the ends of a locally finite connected graph on a
vertex type in `Type` by infinite components, and proves that a finitely generated group has no
ends iff it is finite. `numEnds_eq_card_end` and `numEnds_mulCayley_eq_zero_iff` compare `numEnds`
with that count, for types in any universe.

Stated here: the number of ends of a graph and its comparison with Mathlib's ends (§1.1); the
ray, the line, the grid and trees (§1.2); invariance under quasi-isometry of graphs (§1.3);
independence of the generating family (§2.1); subgroups of finite index and quotients by finite
normal subgroups (§2.2); the Freudenthal–Hopf theorem (§2.3); free abelian and free groups
(§3.1); semidirect products (§3.2); two-ended groups (§4.1).

Not stated here, with what each lacks:
* that `ℝ` is not quasi-isometric to a half-line (§1.3): quasi-isometric metric spaces are
  CoarseGeometryOfGroupsDictionary §1.2 and are not at the pins;
* invariance under quasi-isometry of groups (§2.2) and groups quasi-isometric to `ℤ` (§4.2):
  quasi-isometric finitely generated groups are CoarseGeometryOfGroupsDictionary §1.4 and are
  not at the pins.
-/

namespace TauCetiRoadmap.EndsOfGroups

/-! ## Layer 1: ends of graphs -/

/-- The number of ends of a graph: the supremum, over finite sets `K` of vertices, of the number
of infinite components of the complement of `K` (§1.1). -/
noncomputable def numEnds {V : Type*} (G : SimpleGraph V) : ℕ∞ :=
  ⨆ K : Finset V, ENat.card {C : G.ComponentCompl (K : Set V) // C.supp.Infinite}

/-- For a locally finite connected graph, `numEnds` is the cardinality of Mathlib's type of ends
(§1.1). For `V` in `Type` this is the count of CoarseGeometryOfGroupsDictionary §1.5. -/
theorem numEnds_eq_card_end {V : Type*} (G : SimpleGraph V) [G.LocallyFinite]
    (hG : G.Connected) : numEnds G = ENat.card G.end := by
  sorry

/-- The ray has one end, a sanity check of the definition of `numEnds` (§1.2). -/
theorem numEnds_hasse_nat : numEnds (SimpleGraph.hasse ℕ) = 1 := by
  sorry

/-- The line has two ends, a sanity check of the definition of `numEnds` (§1.2). -/
theorem numEnds_hasse_int : numEnds (SimpleGraph.hasse ℤ) = 2 := by
  sorry

/-- The planar grid has one end, a sanity check of the definition of `numEnds` (§1.2). -/
theorem numEnds_boxProd_hasse_int :
    numEnds ((SimpleGraph.hasse ℤ).boxProd (SimpleGraph.hasse ℤ)) = 1 := by
  sorry

/-- A locally finite tree in which every vertex has degree at least `3` has infinitely many
ends (§1.2). -/
theorem numEnds_eq_top_of_isTree {V : Type*} (G : SimpleGraph V) [G.LocallyFinite]
    (hG : G.IsTree) (h : ∀ v, 3 ≤ G.degree v) : numEnds G = ⊤ := by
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

/-- A subgroup of finite index has as many ends as the group (§2.2). -/
theorem numEnds_mulCayley_subgroup [Finite ι] [Finite κ] (H : Subgroup G) [H.FiniteIndex]
    (P : Group.Generators G ι) (Q : Group.Generators H κ) :
    numEnds (SimpleGraph.mulCayley (Set.range Q.val)) =
      numEnds (SimpleGraph.mulCayley (Set.range P.val)) := by
  sorry

/-- The quotient by a finite normal subgroup has as many ends as the group (§2.2). -/
theorem numEnds_mulCayley_quotient [Finite ι] [Finite κ] (N : Subgroup G) [N.Normal] [Finite N]
    (P : Group.Generators G ι) (Q : Group.Generators (G ⧸ N) κ) :
    numEnds (SimpleGraph.mulCayley (Set.range Q.val)) =
      numEnds (SimpleGraph.mulCayley (Set.range P.val)) := by
  sorry

/-- **Freudenthal–Hopf** (§2.3): a finitely generated group has zero, one, two or infinitely
many ends. -/
theorem numEnds_mulCayley_mem [Finite ι] (P : Group.Generators G ι) :
    numEnds (SimpleGraph.mulCayley (Set.range P.val)) ∈ ({0, 1, 2, ⊤} : Set ℕ∞) := by
  sorry

/-- A finitely generated group has no ends iff it is finite (§2.3). For `G` in `Type` this is the
criterion of CoarseGeometryOfGroupsDictionary §1.5, stated for `numEnds`. -/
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

/-- The Cayley graph of a free group for the family `FreeGroup.of` is a tree (§3.1). -/
theorem isTree_mulCayley_freeGroup (α : Type*) :
    (SimpleGraph.mulCayley (Set.range (FreeGroup.of : α → FreeGroup α))).IsTree := by
  sorry

/-- A free group of rank at least two has infinitely many ends (§3.1). -/
theorem numEnds_mulCayley_freeGroup [Finite ι] {n : ℕ} (hn : 2 ≤ n)
    (P : Group.Generators (FreeGroup (Fin n)) ι) :
    numEnds (SimpleGraph.mulCayley (Set.range P.val)) = ⊤ := by
  sorry

/-- A semidirect product of two infinite finitely generated groups has one end (§3.2). -/
theorem numEnds_mulCayley_semidirectProduct [Finite ι] {N : Type*} [Group N] [Group.FG N]
    [Group.FG G] [Infinite N] [Infinite G] (φ : G →* MulAut N)
    (P : Group.Generators (N ⋊[φ] G) ι) :
    numEnds (SimpleGraph.mulCayley (Set.range P.val)) = 1 := by
  sorry

/-! ## Layer 4: groups with two ends -/

/-- A finitely generated group has two ends iff it is infinite and virtually cyclic (§4.1). -/
theorem numEnds_mulCayley_eq_two_iff [Finite ι] (P : Group.Generators G ι) :
    numEnds (SimpleGraph.mulCayley (Set.range P.val)) = 2 ↔
      Infinite G ∧ Group.IsVirtuallyCyclic G := by
  sorry

end TauCetiRoadmap.EndsOfGroups
