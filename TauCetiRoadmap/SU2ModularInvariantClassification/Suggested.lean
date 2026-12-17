import Mathlib

/-!
# SU2ModularInvariantClassification: target signatures

This file contains suggested forms, never an exhaustive checklist; README.md
is definitive. The data below are actual finite matrices and arithmetic
conditions. Admitted theorems specify meaningful goals, not completed proofs.
The categorical SU(2) and full-centre comparison is specified in README 4.1;
it is not replaced here by a private category or an empty Prop field.
-/

namespace TauCetiRoadmap.SU2ModularInvariantClassification

abbrev Labels (n : ℕ) := Fin (n - 1)
abbrev Coefficients (n : ℕ) := Matrix (Labels n) (Labels n) ℕ

/-- One-based displayed label, Gannon §1; roadmap 0.1. -/
def label {n : ℕ} (a : Labels n) : ℕ := a.val + 1

def vacuum (n : ℕ) (hn : 3 ≤ n) : Labels n := ⟨0, by omega⟩

/-- J(a) = n-a, in the actual finite label type; roadmap 0.1. -/
def current (n : ℕ) (a : Labels n) : Labels n :=
  ⟨n - 2 - a.val, by have ha := a.isLt; omega⟩

/-- The positive real normalization is part of the numerical S convention. -/
noncomputable def S (n : ℕ) : Matrix (Labels n) (Labels n) ℂ :=
  fun a b => ((Real.sqrt (2 / (n : ℝ)) *
    Real.sin (Real.pi * (label a : ℝ) * (label b : ℝ) / (n : ℝ)) : ℝ) : ℂ)

/-- Gannon §1 uses this T without a central-charge scalar. -/
noncomputable def T (n : ℕ) : Matrix (Labels n) (Labels n) ℂ :=
  Matrix.diagonal fun a => Complex.exp
    ((((Real.pi * (label a : ℝ) ^ 2 / (2 * (n : ℝ))) : ℝ) : ℂ) * Complex.I)

def complexCoefficients {n : ℕ} (M : Coefficients n) :
    Matrix (Labels n) (Labels n) ℂ := fun a b => (M a b : ℂ)

/-- Exactly the three conditions of Gannon §1; roadmap 0.2. -/
noncomputable def PhysicalInvariant (n : ℕ) (hn : 3 ≤ n) (M : Coefficients n) : Prop :=
  complexCoefficients M * S n = S n * complexCoefficients M ∧
  complexCoefficients M * T n = T n * complexCoefficients M ∧
  M (vacuum n hn) (vacuum n hn) = 1

/-- Sum of the all-ones blocks specified by one-based labels; roadmap 0.3. -/
def blocks (n : ℕ) (bs : List (List ℕ)) : Coefficients n :=
  fun a b => (bs.map fun B => if label a ∈ B ∧ label b ∈ B then 1 else 0).sum

/-- Both D families, with the fixed-point multiplicity retained; roadmap 0.3. -/
def D (n : ℕ) : Coefficients n := fun a b =>
  if n % 4 = 0 then
    if label b = (if label a % 2 = 1 then label a else n - label a) then 1 else 0
  else if label a % 2 = 1 then
    (if label b = label a then 1 else 0) +
    (if label b = n - label a then 1 else 0)
  else 0

def E6 (n : ℕ) : Coefficients n := blocks n [[1, 7], [4, 8], [5, 11]]

def E7 (n : ℕ) : Coefficients n := fun a b =>
  blocks n [[1, 17], [5, 13], [7, 11], [9]] a b +
  (if (label a = 9 ∧ (label b = 3 ∨ label b = 15)) ∨
      (label b = 9 ∧ (label a = 3 ∨ label a = 15)) then 1 else 0)

def E8 (n : ℕ) : Coefficients n :=
  blocks n [[1, 11, 19, 29], [7, 13, 17, 23]]

/-- A3 and D3 are deliberately both present when n = 4. -/
def candidates (n : ℕ) : List (Coefficients n) :=
  [1] ++ (if n % 2 = 0 then [D n] else []) ++
  (if n = 12 then [E6 n] else []) ++
  (if n = 18 then [E7 n] else []) ++
  (if n = 30 then [E8 n] else [])

/-- The two selection rules specialized to a vacuum coupling; roadmap 2.3. -/
def VacuumAdmissible (n a : ℕ) : Prop :=
  1 ≤ a ∧ a < n ∧ Nat.ModEq (4 * n) (a * a) 1 ∧
  ∀ ℓ : ℕ, Nat.Coprime ℓ (2 * n) →
    ((ℓ * a) % (2 * n) < n ↔ ℓ % (2 * n) < n)

/-- Gannon (2.2), roadmap 1.1. -/
theorem sine_square (n : ℕ) (hn : 3 ≤ n) : S n * S n = 1 := by
  sorry

/-- Gannon (2.1), roadmap 1.2; M is an actual natural-number matrix. -/
theorem support_congruence (n : ℕ) (hn : 3 ≤ n) (M : Coefficients n)
    (hM : PhysicalInvariant n hn M) (a b : Labels n) (hab : M a b ≠ 0) :
    Nat.ModEq (4 * n) (label a * label a) (label b * label b) := by
  sorry

/-- The complete unbounded arithmetic statement, Gannon (3.4), roadmap 2.3. -/
theorem vacuum_admissible_iff (n : ℕ) (hn : 3 ≤ n) (a : ℕ) :
    VacuumAdmissible n a ↔
      a = 1 ∨ (n % 4 = 2 ∧ a = n - 1) ∨
      (n = 12 ∧ a = 7) ∨ (n = 30 ∧ (a = 11 ∨ a = 19)) := by
  sorry

/-- CIZ classification, Gannon §1 theorem, roadmap 3.4. -/
theorem physical_iff_candidate (n : ℕ) (hn : 3 ≤ n) (M : Coefficients n) :
    PhysicalInvariant n hn M ↔ M ∈ candidates n := by
  sorry

end TauCetiRoadmap.SU2ModularInvariantClassification
