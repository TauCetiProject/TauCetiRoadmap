import Mathlib

/-! Numerical modular-data targets in the raw Ng–Rowell–Wen convention.
The native targets include relabeling equivalence, Verlinde associativity, and
rank-one classification. The full II.1 admissibility predicate, SL2 lifts,
integral dimension types and rank 2–12 table families require the number-field,
Galois/indicator and explicit table carriers specified in README §§1.2,2–3.
They are not implied by CoreConditions. `sorry` targets are unproved.
-/

namespace TauCetiRoadmap.ModularDataClassificationCertificates
noncomputable section

/-- Raw numerical input, with unit label zero and a specified duality. -/
structure NumericalInput (r : ℕ) where
  S : Matrix (Fin r) (Fin r) ℂ
  twists : Fin r → ℂ
  dual : Equiv.Perm (Fin r)

variable {r : ℕ} [NeZero r]

/-- Dimensions in the source's unnormalized unit row. -/
def dimensions (a : NumericalInput r) : Fin r → ℂ := a.S 0

/-- The squared total dimension uses complex conjugation. -/
def dimensionSquared (a : NumericalInput r) : ℂ :=
  ∑ i : Fin r, dimensions a i * star (dimensions a i)

/-- The positive Gauss sum in the source convention. -/
def gaussPlus (a : NumericalInput r) : ℂ :=
  ∑ i : Fin r, (dimensions a i) ^ 2 * a.twists i

/-- Charge conjugation as a permutation matrix. -/
def chargeMatrix (a : NumericalInput r) : Matrix (Fin r) (Fin r) ℂ := by
  classical
  exact fun i j => if a.dual j = i then 1 else 0

/-- Exact Verlinde coefficients for raw S; dimensions must be nonzero. -/
def verlinde (a : NumericalInput r) (i j k : Fin r) : ℂ :=
  (dimensionSquared a)⁻¹ * ∑ l : Fin r,
    a.S l i * a.S l j * star (a.S l k) / dimensions a l

/-- Core source identities, without unproved physical exclusion conditions. -/
def CoreConditions (N : ℕ) (a : NumericalInput r) : Prop :=
  a.S 0 0 = 1 ∧ a.twists 0 = 1 ∧ a.dual 0 = 0 ∧
  Function.Involutive a.dual ∧
  (∀ i, (dimensions a i).im = 0 ∧ dimensions a i ≠ 0) ∧
  (∀ i, a.twists i ^ N = 1) ∧
  a.S.transpose = a.S ∧
  a.S * a.S.conjTranspose = dimensionSquared a • (1 : Matrix (Fin r) (Fin r) ℂ) ∧
  a.S * a.S = dimensionSquared a • chargeMatrix a ∧
  (a.S * Matrix.diagonal a.twists) ^ 3 = gaussPlus a • (a.S * a.S)

/-- The source uses inverse twists in its balancing identity. -/
def SourceBalancing (a : NumericalInput r) (n : Fin r → Fin r → Fin r → ℕ) : Prop :=
  ∀ i j, a.S i j = ∑ k : Fin r,
    (n i j k : ℂ) * (a.twists i * a.twists j / a.twists k) * dimensions a k

/-- The four spectral hypotheses actually used by the Verlinde argument. -/
def SpectralConditions (a : NumericalInput r) : Prop :=
  a.S 0 0 = 1 ∧ a.S.transpose = a.S ∧
  (∀ i, dimensions a i ≠ 0) ∧
  a.S * a.S.conjTranspose = dimensionSquared a •
    (1 : Matrix (Fin r) (Fin r) ℂ)

/-- Integer Verlinde witnesses form an associative unital fusion rule. -/
theorem verlinde_associative (a : NumericalInput r)
    (ha : SpectralConditions a) (n : Fin r → Fin r → Fin r → ℕ)
    (hn : ∀ i j k, verlinde a i j k = (n i j k : ℂ)) :
    (∀ i j k l, ∑ x : Fin r, n i j x * n x k l =
      ∑ x : Fin r, n j k x * n i x l) ∧
    (∀ i j, n 0 i j = if i = j then 1 else 0) := by
  sorry

/-- Simultaneous relabeling, fixing the distinguished unit. -/
def RawEquivalent (a b : NumericalInput r) : Prop :=
  ∃ σ : Equiv.Perm (Fin r), σ 0 = 0 ∧
    (∀ i j, b.S (σ i) (σ j) = a.S i j) ∧
    (∀ i, b.twists (σ i) = a.twists i) ∧
    (∀ i, b.dual (σ i) = σ (a.dual i))

theorem rawEquivalent_equivalence :
    Equivalence (RawEquivalent (r := r)) := by
  sorry

/-- The sole normalized raw datum at rank one. -/
def rankOneDatum : NumericalInput 1 where
  S := fun _ _ => 1
  twists := fun _ => 1
  dual := Equiv.refl _

/-- Rank-one classification already follows from the stated numerical core. -/
theorem rank_one_classification (N : ℕ) (a : NumericalInput 1) :
    CoreConditions N a ↔ a = rankOneDatum := by
  sorry

end
end TauCetiRoadmap.ModularDataClassificationCertificates
