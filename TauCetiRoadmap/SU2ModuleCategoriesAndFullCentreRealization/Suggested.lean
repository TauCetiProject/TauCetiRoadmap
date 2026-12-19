import Mathlib

/-!
# SU2ModuleCategoriesAndFullCentreRealization: target signatures

These are suggested forms, never an exhaustive checklist; README.md is
definitive. Native finite vector-space categories and actual integral matrices
are used below. The graph classification of §0.2 is stated on native integer matrices.
The categorical classification of §2.1 lacks the assembled semisimplified
SL₂ tilting category with its coherent module actions. The realization of
§3.3 and bijection of §3.4 additionally lack the full-centre algebra functor
and its coefficient/transport interfaces. These targets remain in README.md;
the graph theorem does not implement them.
-/

namespace TauCetiRoadmap.SU2ModuleCategoriesAndFullCentreRealization

open CategoryTheory

/-- The actual finite vertex category, roadmap 0.3. -/
abbrev VertexCategory (I : Type) := Discrete I ⥤ FGModuleCat.{0} ℂ

/-- Integral recurrence including the Jones–Wenzl cutoff, roadmap 0.1. -/
def fused {I : Type} [Fintype I] [DecidableEq I]
    (A : Matrix I I ℤ) : ℕ → Matrix I I ℤ
  | 0 => 1
  | 1 => A
  | n + 2 => A * fused A (n + 1) - fused A n

/-- The chain A_r on r vertices; roadmap §0.1. -/
def chainAdjacency (r : ℕ) : Matrix (Fin r) (Fin r) ℤ :=
  fun i j => if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0

/-- A chain on r vertices with a loop at its last vertex; roadmap §0.1. -/
def tadpoleAdjacency (r : ℕ) : Matrix (Fin r) (Fin r) ℤ :=
  fun i j => if i.val + 1 = j.val ∨ j.val + 1 = i.val ∨
    (i = j ∧ i.val + 1 = r) then 1 else 0

/-- The integral fusion-graph classification of README §0.2.
This is an admitted target signature, not a classification proof. -/
theorem fusionGraph_classification (h : ℕ) (hh : 3 ≤ h)
    {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
    (A : Matrix I I ℤ) (hs : A.IsSymm) (hirr : A.IsIrreducible)
    (hN : ∀ a < h - 1, ∀ i j, 0 ≤ fused A a i j)
    (hcut : fused A (h - 1) = 0) :
    (∃ e : I ≃ Fin (h - 1), A.reindex e e = chainAdjacency (h - 1)) ∨
    (∃ r, 4 ≤ r ∧ h = 2 * r - 2 ∧
      ∃ e : I ≃ Fin r, A.reindex e e = 2 - CartanMatrix.D r) ∨
    (h = 12 ∧ ∃ e : I ≃ Fin 6, A.reindex e e = 2 - CartanMatrix.E 6) ∨
    (h = 18 ∧ ∃ e : I ≃ Fin 7, A.reindex e e = 2 - CartanMatrix.E 7) ∨
    (h = 30 ∧ ∃ e : I ≃ Fin 8, A.reindex e e = 2 - CartanMatrix.E 8) ∨
    (∃ r, 1 ≤ r ∧ h = 2 * r + 1 ∧
      ∃ e : I ≃ Fin r, A.reindex e e = tadpoleAdjacency r) := by
  sorry

end TauCetiRoadmap.SU2ModuleCategoriesAndFullCentreRealization
