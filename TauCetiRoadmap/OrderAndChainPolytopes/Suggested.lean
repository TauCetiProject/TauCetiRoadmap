import Mathlib

/-! The README is the roadmap. These targets use finite orders, real functions
and finite chains. The transfer map includes the zero endpoint, including at
minimal elements. The Ehrhart and volume targets additionally require the
finite linear-extension/triangulation comparisons described in the README.
Declarations with `sorry` are specifications, not proved results. -/

namespace TauCetiRoadmap.OrderAndChainPolytopes
noncomputable section

variable {P : Type*} [PartialOrder P] [Fintype P]

/-- The order polytope uses weakly increasing functions in the unit cube. -/
def orderPolytope : Set (P → ℝ) :=
  {f | (∀ x, 0 ≤ f x ∧ f x ≤ 1) ∧ Monotone f}

/-- Pairwise comparable finite subsets are the chains used for inequalities. -/
def IsChainSubset (s : Finset P) : Prop :=
  ∀ a ∈ s, ∀ b ∈ s, a ≤ b ∨ b ≤ a

/-- The chain polytope imposes a unit bound on every finite chain sum. -/
def chainPolytope : Set (P → ℝ) :=
  {g | (∀ x, 0 ≤ g x) ∧ ∀ s : Finset P,
    IsChainSubset s → ∑ x ∈ s, g x ≤ 1}

/-- Stanley's transfer, with a zero predecessor at every minimal element. -/
def transfer (f : P → ℝ) (x : P) : ℝ :=
  f x - sSup (insert 0 (f '' {y : P | y < x}))

/-- The inverse transfer takes the largest chain sum ending at the coordinate. -/
def inverseTransfer (g : P → ℝ) (x : P) : ℝ :=
  sSup {r : ℝ | ∃ s : Finset P, x ∈ s ∧ IsChainSubset s ∧
    (∀ y ∈ s, y ≤ x) ∧ r = ∑ y ∈ s, g y}

/-- Transfer preserves the chain inequalities. -/
theorem transfer_mem (f : P → ℝ) (hf : f ∈ orderPolytope) :
    transfer f ∈ chainPolytope := by
  sorry

/-- The inverse chain-sum map preserves the order inequalities. -/
theorem inverseTransfer_mem (g : P → ℝ) (hg : g ∈ chainPolytope) :
    inverseTransfer g ∈ orderPolytope := by
  sorry

/-- The first inverse identity, including minimal coordinates. -/
theorem inverseTransfer_transfer (f : P → ℝ) (hf : f ∈ orderPolytope) :
    inverseTransfer (transfer f) = f := by
  sorry

/-- The second inverse identity for nonnegative chain-polytope coordinates. -/
theorem transfer_inverseTransfer (g : P → ℝ) (hg : g ∈ chainPolytope) :
    transfer (inverseTransfer g) = g := by
  sorry

/-- Transfer preserves every positive integral denominator. -/
theorem transfer_integral (m : ℕ) (hm : 0 < m)
    (f : P → ℝ) (hf : f ∈ orderPolytope) :
    (∀ x, ∃ z : ℤ, (m : ℝ) * f x = z) ↔
      (∀ x, ∃ z : ℤ, (m : ℝ) * transfer f x = z) := by
  sorry

end
end TauCetiRoadmap.OrderAndChainPolytopes
