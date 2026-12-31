module

public import Mathlib.Algebra.MvPolynomial.Degrees
public import Mathlib.Analysis.Calculus.FDeriv.Analytic
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Data.Set.Card

/-!
The roadmap is README.md; this file is not the roadmap. These are suggested declaration
forms for selected targets. They are not exhaustive, and discharging them does not
complete the roadmap.
-/

public noncomputable section

namespace TauCetiRoadmap.PfaffianFunctions

/-- Row i may use exactly the first i + 1 chain variables, including itself. -/
structure Chain (n r α : ℕ) (U : Set (Fin n → ℝ)) where
  isOpen : IsOpen U
  f : Fin r → (Fin n → ℝ) → ℝ
  analytic : ∀ i, AnalyticOnNhd ℝ (f i) U
  row : (i : Fin r) → Fin n → MvPolynomial (Fin n ⊕ Fin (i.val + 1)) ℝ
  degree : ∀ i j, (row i j).totalDegree ≤ α
  equation : ∀ i j x, x ∈ U →
    fderiv ℝ (f i) x (Pi.single j 1) =
      MvPolynomial.eval (Sum.elim x (fun k => f (Fin.castLE i.isLt k) x)) (row i j)

variable {n r α : ℕ} {U : Set (Fin n → ℝ)}

def Chain.eval (C : Chain n r α U) (p : MvPolynomial (Fin n ⊕ Fin r) ℝ)
    (x : Fin n → ℝ) : ℝ :=
  MvPolynomial.eval (Sum.elim x (fun i => C.f i x)) p

def bound (r α : ℕ) (b : Fin n → ℕ) : ℕ :=
  2 ^ r.choose 2 * (∏ i, b i) * (1 + (∑ i, (b i - 1)) + min n r * α) ^ r

theorem khovanskii (hn : 0 < n) (C : Chain n r α Set.univ)
    (p : Fin n → MvPolynomial (Fin n ⊕ Fin r) ℝ) (b : Fin n → ℕ)
    (hb : ∀ i, 0 < b i) (hp : ∀ i, (p i).totalDegree ≤ b i) :
    {x | (∀ i, C.eval (p i) x = 0) ∧
      (Matrix.of fun i j => fderiv ℝ (C.eval (p i)) x (Pi.single j 1)).det ≠ 0}.encard ≤
      bound r α b := by
  sorry

end TauCetiRoadmap.PfaffianFunctions
