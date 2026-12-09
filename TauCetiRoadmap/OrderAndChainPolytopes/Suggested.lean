import Mathlib

/-! # Order and chain polytopes: target signatures

These statements use finite orders, Mathlib's `IsChain`, coordinate functions,
integer lattice points, monotone bijections and product Lebesgue measure.
Transfer includes the zero endpoint at minimal elements. Both lattice counts
and the two volume headlines are stated below. Their proofs require the
transfer and real sorting-cell comparisons of the README. The descent-series
identity also needs the label-word/descent-polynomial adapters, not defined
in this file. Every `sorry` declaration is an unproved specification.
-/

namespace TauCetiRoadmap.OrderAndChainPolytopes
noncomputable section

variable {P : Type*} [PartialOrder P] [Fintype P]

/-- The order polytope uses weakly increasing functions in the unit cube. -/
def orderPolytope : Set (P → ℝ) :=
  {f | (∀ x, 0 ≤ f x ∧ f x ≤ 1) ∧ Monotone f}

/-- The chain polytope imposes a unit bound on every finite chain sum. -/
def chainPolytope : Set (P → ℝ) :=
  {g | (∀ x, 0 ≤ g x) ∧ ∀ s : Finset P,
    IsChain (· ≤ ·) (s : Set P) → ∑ x ∈ s, g x ≤ 1}

/-- Stanley's transfer, with a zero predecessor at every minimal element. -/
def transfer (f : P → ℝ) (x : P) : ℝ :=
  f x - sSup (insert 0 (f '' {y : P | y < x}))

/-- The inverse transfer takes the largest chain sum ending at the coordinate. -/
def inverseTransfer (g : P → ℝ) (x : P) : ℝ :=
  sSup {r : ℝ | ∃ s : Finset P, x ∈ s ∧ IsChain (· ≤ ·) (s : Set P) ∧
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

/-- Transfer preserves every nonnegative integral denominator, including zero. -/
theorem transfer_integral (m : ℕ)
    (f : P → ℝ) (hf : f ∈ orderPolytope) :
    (∀ x, ∃ z : ℤ, (m : ℝ) * f x = z) ↔
      (∀ x, ∃ z : ℤ, (m : ℝ) * transfer f x = z) := by
  sorry


/-- Integer points of an order-polytope dilate are bounded monotone maps. -/
theorem latticeCount_order (m : ℕ) :
    {h : P → ℤ | ∃ f ∈ (orderPolytope : Set (P → ℝ)),
      ∀ x, (h x : ℝ) = (m : ℝ) * f x}.ncard =
        Nat.card (P →o Fin (m + 1)) := by
  sorry

/-- The transfer bijection gives the same lattice count for the chain polytope. -/
theorem latticeCount_chain (m : ℕ) :
    {h : P → ℤ | ∃ f ∈ (chainPolytope : Set (P → ℝ)),
      ∀ x, (h x : ℝ) = (m : ℝ) * f x}.ncard =
        Nat.card (P →o Fin (m + 1)) := by
  sorry

/-- Coordinate volume is the number of linear extensions divided by n!. -/
theorem volume_orderPolytope :
    MeasureTheory.volume (orderPolytope : Set (P → ℝ)) = ENNReal.ofReal
      ((Nat.card {e : P ≃ Fin (Fintype.card P) // Monotone e} : ℝ) /
        (Fintype.card P).factorial) := by
  sorry

/-- The piecewise unimodular transfer preserves coordinate volume. -/
theorem volume_chainPolytope :
    MeasureTheory.volume (chainPolytope : Set (P → ℝ)) =
      MeasureTheory.volume (orderPolytope : Set (P → ℝ)) := by
  sorry

end
end TauCetiRoadmap.OrderAndChainPolytopes
