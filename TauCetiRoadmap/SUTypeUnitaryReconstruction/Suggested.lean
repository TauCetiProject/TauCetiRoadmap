import Mathlib.Basic.Complex.Basic
import TauCeti.Algebra.TypeAHeckeAlgebra.Finite

/-!
# SU(d)-type unitary reconstruction: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It fixes, against the pinned Mathlib and Tau Ceti and each with `sorry`, the Hecke
conventions of the README's Conventions and §1.1 on the native algebra
`TauCeti.TypeAHeckeAlgebra ℂ μ n`: Jordans' generator `g_i = μ T_i` (`jordansGenerator`), with
Hecke parameter `Q = μ²`, and the exterior projection `a_i = (Q − g_i)/(1 + Q)`
(`exteriorProjection`), which is Wenzl's projection of TypeAHeckeAlgebras (Conventions item 4).
The three theorems are sanity checks of these conventions. The first two follow from the native
quadratic relation `TauCeti.TypeAHeckeAlgebra.T_mul_self`; the third follows from the definitions
when `1 + μ² ≠ 0`. For the infinite tower, Tau Ceti already proves the idempotence and the
inversion formula as
`TauCeti.InfiniteTypeAHeckeAlgebra.isIdempotentElem_wenzlProjection` and
`TauCeti.InfiniteTypeAHeckeAlgebra.smul_T_eq_smul_one_sub_wenzlProjection_sub`.

The README's other targets are not stated here. The C*-category carriers are Tau Ceti's
(`TauCeti.CStarCategory`, `TauCeti.DaggerCategory`, `TauCeti.HasUnitarySplittings`,
`TauCeti.DaggerMonoidalCategory`, `CategoryTheory.Functor.IsUnitaryMonoidal`,
`TauCeti.DaggerTensorFunctor`). What the classification (§2.2), braiding (§3.1) and recognition
(§3.2) theorems lack at the pins is narrower: the based fusion semiring of SU(d) with its marked
fundamental object (§0.1), standard conjugate solutions and their traces on these carriers
(CategoricalOperatorAlgebras CA2a), and the Hilbert model `Rep(SU_μ(d))` with its cyclic twists
(§§0.2, 2.1). The realization theorem (§4.1) also needs the unitary fiber functors constructed
there.
-/

namespace TauCetiRoadmap.SUTypeUnitaryReconstruction

open TauCeti

/-- Conventions and §1.1: Jordans' generator `g_i = μ T_i` on the native μ-normalized algebra. -/
def jordansGenerator (μ : ℂˣ) {n : ℕ} (i : Fin (n - 1)) :
    TypeAHeckeAlgebra ℂ μ n :=
  (μ : ℂ) • TypeAHeckeAlgebra.T μ i

/-- Sanity check of the convention `g_i = μ T_i`: the native quadratic relation
`TauCeti.TypeAHeckeAlgebra.T_mul_self`, rescaled by `μ²`, is `(g_i + 1)(g_i − Q) = 0` with
`Q = μ²`. -/
theorem jordansGenerator_quadratic (μ : ℂˣ) {n : ℕ} (i : Fin (n - 1)) :
    (jordansGenerator μ i + 1) *
      (jordansGenerator μ i - (μ : ℂ)^2 • 1) = 0 := by
  sorry

/-- §1.1: the exterior projection `a_i = (Q − g_i)/(1 + Q)`, Wenzl's projection of
TypeAHeckeAlgebras, with the scalar inverse explicit. -/
noncomputable def exteriorProjection (μ : ℂˣ) {n : ℕ} (i : Fin (n - 1)) :
    TypeAHeckeAlgebra ℂ μ n :=
  (1 + (μ : ℂ)^2)⁻¹ • ((μ : ℂ)^2 • 1 - jordansGenerator μ i)

/-- Sanity check: `a_i` is idempotent; compare
`TauCeti.InfiniteTypeAHeckeAlgebra.isIdempotentElem_wenzlProjection`. No hypothesis on `μ` is
needed: when `1 + μ² = 0` the scalar `(1 + μ²)⁻¹` is `0` and `a_i = 0`. -/
theorem exteriorProjection_idempotent (μ : ℂˣ) {n : ℕ} (i : Fin (n - 1)) :
    exteriorProjection μ i * exteriorProjection μ i = exteriorProjection μ i := by
  sorry

/-- Sanity check: the generator is recovered from the projection as `g_i = Q − (1 + Q) a_i`,
the formula by which §1.1 defines the Hecke action; compare
`TauCeti.InfiniteTypeAHeckeAlgebra.smul_T_eq_smul_one_sub_wenzlProjection_sub`. This needs
`1 + μ² ≠ 0`: at `μ = i` the right side is `-1` while `g_i = i T_i` is not a scalar. -/
theorem jordansGenerator_eq_sub_smul_exteriorProjection (μ : ℂˣ) {n : ℕ} (i : Fin (n - 1))
    (h : 1 + (μ : ℂ)^2 ≠ 0) :
    jordansGenerator μ i = (μ : ℂ)^2 • 1 - (1 + (μ : ℂ)^2) • exteriorProjection μ i := by
  sorry

end TauCetiRoadmap.SUTypeUnitaryReconstruction
