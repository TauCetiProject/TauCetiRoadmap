import Mathlib

/-!
# Domination in graphs: suggested statements

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems against
the pinned Mathlib, each with `sorry`, together with the definitions they need; every definition
has a real body. The headlines are the characterization of minimal dominating sets by private
neighbours, the domination chain `ir ≤ γ ≤ i ≤ α ≤ Γ ≤ IR`, the equality `i = γ` for claw-free
graphs, the sum bound `γ(G) + γ(Gᶜ) ≤ n + 1`, the alteration bound
`γ ≤ n (1 + log (δ + 1)) / (δ + 1)`, the harmonic bound against fractional dominating functions,
and the bound `3 γₜ ≤ 2 n` for connected graphs on at least three vertices.

Graphs are Mathlib `SimpleGraph`s. The parameters are defined for a finite vertex type as
infima and suprema over finsets; an infimum over no finset is `0`, which matters only for the total
domination number of a graph with an isolated vertex.
-/

namespace TauCetiRoadmap.DominationInGraphs

open Finset SimpleGraph

variable {V : Type*}

/-! ## Layer 1: dominating, independent and irredundant sets -/

/-- 1.1 The closed neighbourhood of `v`: the vertex `v` and its neighbours. -/
def closedNbhd (G : SimpleGraph V) (v : V) : Set V := {w | v = w ∨ G.Adj v w}

/-- 1.1 `S` dominates `G`: every vertex lies in the closed neighbourhood of some vertex of `S`. -/
def IsDominating (G : SimpleGraph V) (S : Set V) : Prop :=
  ∀ w, ∃ v ∈ S, w ∈ closedNbhd G v

/-- 1.1 `w` is a private neighbour of `v` with respect to `S`: it lies in the closed neighbourhood
of `v` and in that of no other vertex of `S`. -/
def IsPrivateNeighbor (G : SimpleGraph V) (S : Set V) (v w : V) : Prop :=
  w ∈ closedNbhd G v ∧ ∀ u ∈ S, u ≠ v → w ∉ closedNbhd G u

/-- 1.1 `S` is irredundant: every vertex of `S` has a private neighbour with respect to `S`. -/
def IsIrredundant (G : SimpleGraph V) (S : Set V) : Prop :=
  ∀ v ∈ S, ∃ w, IsPrivateNeighbor G S v w

/-- 1.1 A set is a minimal dominating set exactly when it is dominating and irredundant. -/
theorem minimal_isDominating_iff {G : SimpleGraph V} {S : Set V} :
    Minimal (IsDominating G) S ↔ IsDominating G S ∧ IsIrredundant G S := by
  sorry

/-- 1.2 In a graph without isolated vertices the complement of a minimal dominating set is
dominating. -/
theorem isDominating_compl_of_minimal {G : SimpleGraph V} (hG : ∀ v, ∃ w, G.Adj v w)
    {S : Set V} (hS : Minimal (IsDominating G) S) : IsDominating G Sᶜ := by
  sorry

/-- 1.2 The domination number: the least size of a dominating finset. -/
noncomputable def domNum [Fintype V] (G : SimpleGraph V) : ℕ :=
  ⨅ S : {S : Finset V // IsDominating G (S : Set V)}, (S : Finset V).card

/-- 1.2 A finite graph without isolated vertices has `2 γ ≤ n`. -/
theorem two_mul_domNum_le_card [Fintype V] {G : SimpleGraph V} (hG : ∀ v, ∃ w, G.Adj v w) :
    2 * domNum G ≤ Fintype.card V := by
  sorry

/-- 1.3 An independent set is dominating exactly when it is a maximal independent set. -/
theorem isIndepSet_and_isDominating_iff {G : SimpleGraph V} {S : Set V} :
    G.IsIndepSet S ∧ IsDominating G S ↔ Maximal G.IsIndepSet S := by
  sorry

/-! ## Layer 2: the domination chain and claw-free graphs -/

/-- 2.1 A minimal dominating set is a maximal irredundant set. -/
theorem maximal_isIrredundant_of_minimal {G : SimpleGraph V} {S : Set V}
    (hS : Minimal (IsDominating G) S) : Maximal (IsIrredundant G) S := by
  sorry

/-- 2.2 The independent domination number: the least size of an independent dominating finset. -/
noncomputable def indepDomNum [Fintype V] (G : SimpleGraph V) : ℕ :=
  ⨅ S : {S : Finset V // G.IsIndepSet (S : Set V) ∧ IsDominating G (S : Set V)},
    (S : Finset V).card

/-- 2.2 The upper domination number: the largest size of a minimal dominating finset. -/
noncomputable def upperDomNum [Fintype V] (G : SimpleGraph V) : ℕ :=
  ⨆ S : {S : Finset V // Minimal (IsDominating G) (S : Set V)}, (S : Finset V).card

/-- 2.2 The lower irredundance number: the least size of a maximal irredundant finset. -/
noncomputable def irNum [Fintype V] (G : SimpleGraph V) : ℕ :=
  ⨅ S : {S : Finset V // Maximal (IsIrredundant G) (S : Set V)}, (S : Finset V).card

/-- 2.2 The upper irredundance number: the largest size of an irredundant finset. -/
noncomputable def upperIrNum [Fintype V] (G : SimpleGraph V) : ℕ :=
  ⨆ S : {S : Finset V // IsIrredundant G (S : Set V)}, (S : Finset V).card

/-- 2.2 The domination chain `ir ≤ γ ≤ i ≤ α ≤ Γ ≤ IR`. -/
theorem domination_chain [Fintype V] (G : SimpleGraph V) :
    irNum G ≤ domNum G ∧ domNum G ≤ indepDomNum G ∧ indepDomNum G ≤ G.indepNum ∧
      G.indepNum ≤ upperDomNum G ∧ upperDomNum G ≤ upperIrNum G := by
  sorry

/-- 2.3 Allan–Laskar: a finite graph with no induced claw `K₁,₃` has `i = γ`. -/
theorem indepDomNum_eq_domNum_of_clawFree [Fintype V] {G : SimpleGraph V}
    (hG : ¬ (starGraph (0 : Fin 4)).IsIndContained G) : indepDomNum G = domNum G := by
  sorry

/-! ## Layer 3: bounds for the domination number -/

/-- 3.1 Jaeger–Payan: `γ(G) + γ(Gᶜ) ≤ n + 1`. -/
theorem domNum_add_domNum_compl_le [Fintype V] (G : SimpleGraph V) :
    domNum G + domNum Gᶜ ≤ Fintype.card V + 1 := by
  sorry

/-- 3.2 The alteration bound `γ ≤ n (1 + log (δ + 1)) / (δ + 1)`. -/
theorem domNum_le_alteration [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] :
    (domNum G : ℝ) ≤
      Fintype.card V * (1 + Real.log ((G.minDegree : ℝ) + 1)) / ((G.minDegree : ℝ) + 1) := by
  sorry

/-- 3.3 The harmonic bound: `γ ≤ H_{Δ+1} ∑ x` for every fractional dominating function `x`. -/
theorem domNum_le_harmonic_mul [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] {x : V → ℝ} (hx₀ : ∀ v, 0 ≤ x v)
    (hx : ∀ v, 1 ≤ ∑ u with u = v ∨ G.Adj u v, x u) :
    (domNum G : ℝ) ≤ (harmonic (G.maxDegree + 1) : ℝ) * ∑ v, x v := by
  sorry

/-! ## Layer 4: total domination -/

/-- 4.1 `S` is a total dominating set: every vertex has a neighbour in `S`. -/
def IsTotalDominating (G : SimpleGraph V) (S : Set V) : Prop :=
  ∀ w, ∃ v ∈ S, G.Adj v w

/-- 4.1 The total domination number: the least size of a total dominating finset (`0` when there
is none). -/
noncomputable def totalDomNum [Fintype V] (G : SimpleGraph V) : ℕ :=
  ⨅ S : {S : Finset V // IsTotalDominating G (S : Set V)}, (S : Finset V).card

/-- 4.1 Without isolated vertices, `γ ≤ γₜ ≤ 2 γ`. -/
theorem domNum_le_totalDomNum_and_le_two_mul [Fintype V] {G : SimpleGraph V}
    (hG : ∀ v, ∃ w, G.Adj v w) :
    domNum G ≤ totalDomNum G ∧ totalDomNum G ≤ 2 * domNum G := by
  sorry

/-- 4.2 Cockayne–Dawes–Hedetniemi: a connected graph on `n ≥ 3` vertices has `3 γₜ ≤ 2 n`. -/
theorem three_mul_totalDomNum_le [Fintype V] {G : SimpleGraph V} (hG : G.Connected)
    (hn : 3 ≤ Fintype.card V) : 3 * totalDomNum G ≤ 2 * Fintype.card V := by
  sorry

end TauCetiRoadmap.DominationInGraphs
