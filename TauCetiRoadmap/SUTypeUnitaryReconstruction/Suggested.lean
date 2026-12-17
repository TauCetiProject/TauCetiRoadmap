import Mathlib.Data.Complex.Basic
import TauCeti.Algebra.TypeAHeckeAlgebra.Finite

/-!
# Suggested forms for SU(d)-type unitary reconstruction

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.

The native Hecke parameter is μ, whereas Jordans uses Q=μ² and g=μT.
The geometric/analytic headlines require CategoricalOperatorAlgebras'
C*-category and standard-trace carriers, section 0.2's determinant Hilbert
model, section 2.2's full Hom padding and unitary tensor comparison, and
section 4.1's coherent fiber functor. They are named construction targets,
not a new dialect of existing categories or bare Prop assumptions.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

namespace SUTypeUnitaryReconstruction

open TauCeti

/-- Conventions/section 1.1: g=μT on the native μ-normalized algebra. -/
def jordansGenerator (μ : ℂˣ) {n : ℕ} (i : Fin (n - 1)) :
    TypeAHeckeAlgebra ℂ μ n :=
  (μ : ℂ) • TypeAHeckeAlgebra.T μ i

/-- Section 1.1: the scaled native quadratic relation has parameter Q=μ². -/
theorem jordansGenerator_quadratic (μ : ℂˣ) {n : ℕ} (i : Fin (n - 1)) :
    (jordansGenerator μ i + 1) *
      (jordansGenerator μ i - (μ : ℂ)^2 • 1) = 0 := by
  sorry

/-- Section 1.1: the exterior idempotent, with scalar inverse explicit. -/
noncomputable def exteriorProjection (μ : ℂˣ) {n : ℕ} (i : Fin (n - 1)) :
    TypeAHeckeAlgebra ℂ μ n :=
  (1 + (μ : ℂ)^2)⁻¹ • ((μ : ℂ)^2 • 1 - jordansGenerator μ i)

/-- Section 1.1: positivity in the application guarantees this denominator. -/
theorem exteriorProjection_idempotent (μ : ℂˣ) {n : ℕ} (i : Fin (n - 1))
    (h : 1 + (μ : ℂ)^2 ≠ 0) :
    exteriorProjection μ i * exteriorProjection μ i = exteriorProjection μ i := by
  sorry

end SUTypeUnitaryReconstruction
