import Mathlib

/-!
# SU2ModuleCategoriesAndFullCentreRealization: suggested forms

These are suggested forms, never an exhaustive checklist; README.md is
definitive. Native finite vector-space categories and actual integral matrices
are used below. Actions, coherence, internal-End and full-centre targets
are specified in the README, without empty Prop fields or private categories.
-/

namespace TauCetiRoadmap.SU2ModuleCategoriesAndFullCentreRealization

open CategoryTheory

/-- The actual finite vertex category, roadmap 0.3. -/
abbrev VertexCategory (I : Type) := Discrete I ⥤ FGModuleCat ℂ

/-- Zero-based labels; the CIZ supplier displays `a.val + 1`. -/
abbrev Labels (h : ℕ) := Fin (h - 1)

/-- Integral recurrence including the Jones–Wenzl cutoff, roadmap 0.1. -/
def fused {I : Type} [Fintype I] [DecidableEq I]
    (A : Matrix I I ℤ) : ℕ → Matrix I I ℤ
  | 0 => 1
  | 1 => A
  | n + 2 => A * fused A (n + 1) - fused A n

/-- Multiplicity of V_a in the internal End of vertex i, roadmap 2.2. -/
def internalEndMultiplicity {I : Type} [Fintype I] [DecidableEq I]
    (A : Matrix I I ℤ) (i : I) (a : ℕ) : ℤ := fused A a i i

/-- The graph still requires pairings and a coherent action. -/
def chainAdjacency (r : ℕ) : Matrix (Fin r) (Fin r) ℤ :=
  fun i j => if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0

/-- An actual looped adjacency matrix, roadmap 0.1. -/
def tadpoleAdjacency (r : ℕ) : Matrix (Fin r) (Fin r) ℤ :=
  fun i j => if i.val + 1 = j.val ∨ j.val + 1 = i.val ∨
    (i = j ∧ i.val + 1 = r) then 1 else 0

end TauCetiRoadmap.SU2ModuleCategoriesAndFullCentreRealization
