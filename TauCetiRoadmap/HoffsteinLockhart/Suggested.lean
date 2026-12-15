import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import TauCeti.NumberTheory.ModularForms.Petersson.Basic

/-!
# Hoffstein–Lockhart for holomorphic forms of level one

**This file is not the roadmap and is not exhaustive.** The definitive specification is
`README.md`. This statement suggests a Lean interface for the unit-norm result in §4.1.
The prime Hecke equations are expanded as in §1.1. The residue identity in §2.2 and
the lower bound used in §4.1 require the finite adjoint L-function A₁ of §1.3.
The pinned libraries do not yet provide that carrier.
-/

open UpperHalfPlane
open scoped MatrixGroups ModularForm Modular Real

namespace TauCetiRoadmap.HoffsteinLockhart

/-- The first Fourier coefficient of a Petersson-normalized level-one Hecke cusp form,
with a constant depending only on ε. The fundamental domain has area π / 3. -/
theorem hoffstein_lockhart_level_one :
    ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 < C ∧
      ∀ k : ℤ, 12 ≤ k → Even k → ∀ f : CuspForm 𝒮ℒ k,
      f ≠ 0 →
      (∀ p : ℕ, p.Prime → ∃ a : ℂ, ∀ m : ℕ,
        a * (qExpansion 1 f).coeff m = (qExpansion 1 f).coeff (m * p) +
        if p ∣ m then (p : ℂ) ^ (k - 1) * (qExpansion 1 f).coeff (m / p) else 0) →
      Real.sqrt (CuspForm.peterssonInnerFd f f).re = 1 →
      ‖(qExpansion 1 f).coeff 1‖ *
        Real.sqrt (((k.toNat - 1).factorial : ℝ) / (4 * π) ^ k.toNat) ≤ C * (k : ℝ) ^ ε := by
  sorry

end TauCetiRoadmap.HoffsteinLockhart
