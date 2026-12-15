import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import TauCeti.NumberTheory.ModularForms.Petersson.Basic

/-!
# Hoffstein–Lockhart for holomorphic forms of level one

**This file is not the roadmap and is not exhaustive.** The definitive specification is
`README.md`. The statement below gives the homogeneous bound in §4.1,
with the prime Hecke equations expanded as in §1.1. The residue
identity in §2.2, the zero-free disc in §3.3 and the lower bound at one used in §4.1
all require the finite adjoint L-function A₁ of §1.3. The pinned libraries do not
yet provide that carrier.
-/

open UpperHalfPlane
open scoped MatrixGroups ModularForm Modular Real

namespace TauCetiRoadmap.HoffsteinLockhart

/-- The homogeneous first-coefficient bound with one absolute constant for all
weights and all scalings of the form. The fundamental domain has area π / 3. -/
theorem hoffstein_lockhart_level_one_log :
    ∃ C : ℝ, 0 < C ∧
      ∀ k : ℤ, 12 ≤ k → ∀ f : CuspForm 𝒮ℒ k,
      (∀ p : ℕ, p.Prime → ∃ a : ℂ, ∀ m : ℕ,
        a * (qExpansion 1 f).coeff m = (qExpansion 1 f).coeff (m * p) +
        if p ∣ m then (p : ℂ) ^ (k - 1) * (qExpansion 1 f).coeff (m / p) else 0) →
      ‖(qExpansion 1 f).coeff 1‖ *
        Real.sqrt (((k.toNat - 1).factorial : ℝ) / (4 * π) ^ k.toNat) ≤
          C * Real.sqrt (CuspForm.peterssonInnerFd f f).re * Real.sqrt (Real.log (3 * k)) := by
  sorry

end TauCetiRoadmap.HoffsteinLockhart
