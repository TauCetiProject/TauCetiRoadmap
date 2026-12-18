module

public import Mathlib
public import TauCetiRoadmap.AllenCahnPhaseTransitions.Suggested
public import TauCetiRoadmap.MinimalConesAndBernsteinProblem.Suggested

/-!
# Flat level sets in phase transitions: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists, routes and Checks are not restated, and the forms below are suggestions, not an exhaustive
checklist.

`IsDoubleWell`, `IsLocalMinimizer` and `modelPotential` are those of
`TauCetiRoadmap.AllenCahnPhaseTransitions`. Cylinders are `cyl ξ l h`. The constants `η₀`, `η₁`,
`η₂` below are quantified after the space and the potential; README 2.3 and 3.3 give their
dependence on the dimension and the potential.
-/

@[expose] public section

namespace TauCetiRoadmap.FlatLevelSetsInPhaseTransitions

open MeasureTheory Set Module Filter Topology
open TauCetiRoadmap.AllenCahnPhaseTransitions

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- The open cylinder of radius `l` and half-height `h` about the direction `ξ`. -/
def cyl (ξ : E) (l h : ℝ) : Set E :=
  {x | ‖x - inner ℝ x ξ • ξ‖ < l ∧ |inner ℝ x ξ| < h}

/-- `w` is the heteroclinic solution of the potential `W` (README Conventions): the solution of
`w' = √(2 W(w))` with `w 0 = 0`. -/
def IsHeteroclinic (W w : ℝ → ℝ) : Prop :=
  ContDiff ℝ 1 w ∧ w 0 = 0 ∧ ∀ t, deriv w t = Real.sqrt (2 * W (w t))

/-- README 1.1. A continuous function that satisfies the two touching conditions for the
Laplacian is harmonic. The conditions are stated with `C²` test functions. -/
theorem harmonicOnNhd_of_viscosity {A : Set E} (hA : IsOpen A) {w : E → ℝ}
    (hw : ContinuousOn w A)
    (habove : ∀ P : E → ℝ, ContDiff ℝ 2 P → ∀ y ∈ A, P y = w y →
      (∀ᶠ z in 𝓝 y, w z ≤ P z) → Laplacian.laplacian P y ≤ 0)
    (hbelow : ∀ P : E → ℝ, ContDiff ℝ 2 P → ∀ y ∈ A, P y = w y →
      (∀ᶠ z in 𝓝 y, P z ≤ w z) → 0 ≤ Laplacian.laplacian P y) :
    InnerProductSpace.HarmonicOnNhd w A := by
  sorry

section Minimizers

variable [MeasurableSpace E] [BorelSpace E]

/-- README 2.3 (Savin), the **Harnack inequality** for flat level sets. -/
theorem zeroSet_subset_of_flat (hn : 2 ≤ finrank ℝ E) {W : ℝ → ℝ} (hW : IsDoubleWell W) :
    ∃ η₀ : ℝ, 0 < η₀ ∧ η₀ < 1 ∧ ∀ θ₀ : ℝ, 0 < θ₀ → ∃ ε₀ : ℝ, 0 < ε₀ ∧
      ∀ (u : E → ℝ) (ξ : E) (l θ : ℝ), ‖ξ‖ = 1 → 0 < l →
        IsLocalMinimizer W (cyl ξ l l) u → (∀ x ∈ cyl ξ l l, |u x| ≤ 1) → u 0 = 0 →
        (∀ x ∈ cyl ξ l l, u x = 0 → |inner ℝ x ξ| < θ) → θ / l ≤ ε₀ → θ₀ ≤ θ →
        ∀ x ∈ cyl ξ (η₀ * l) l, u x = 0 → |inner ℝ x ξ| < (1 - η₀) * θ := by
  sorry

/-- README 3.3 (Savin), **improvement of flatness**. -/
theorem exists_flatter_cylinder (hn : 2 ≤ finrank ℝ E) {W : ℝ → ℝ} (hW : IsDoubleWell W) :
    ∃ η₁ η₂ : ℝ, 0 < η₁ ∧ η₁ < η₂ ∧ η₂ < 1 ∧ ∀ θ₀ : ℝ, 0 < θ₀ → ∃ ε₁ : ℝ, 0 < ε₁ ∧
      ∀ (u : E → ℝ) (ν : E) (l θ : ℝ), ‖ν‖ = 1 → 0 < l →
        IsLocalMinimizer W (cyl ν l l) u → (∀ x ∈ cyl ν l l, |u x| ≤ 1) → u 0 = 0 →
        (∀ x ∈ cyl ν l l, u x = 0 → |inner ℝ x ν| < θ) → θ / l ≤ ε₁ → θ₀ ≤ θ →
        ∃ ξ : E, ‖ξ‖ = 1 ∧
          ∀ x ∈ cyl ξ (η₂ * l) (η₂ * l), u x = 0 → |inner ℝ x ξ| < η₁ * θ := by
  sorry

/-- README 4.4 (Savin). Entire minimizers in dimension at most seven are constant or
one-dimensional. -/
theorem eq_heteroclinic_of_isLocalMinimizer_of_finrank_le_seven (hn : finrank ℝ E ≤ 7)
    {W w : ℝ → ℝ} (hW : IsDoubleWell W) (hw : IsHeteroclinic W w) {u : E → ℝ}
    (hu : IsLocalMinimizer W univ u) (hb : ∀ x, |u x| ≤ 1) :
    (∀ x, u x = 1) ∨ (∀ x, u x = -1) ∨
      ∃ (a : E) (c : ℝ), ‖a‖ = 1 ∧ ∀ x, u x = w (inner ℝ a x - c) := by
  sorry

/-- README 4.5 (Savin). In dimension at most eight, a solution with values in `[−1, 1]` that is
monotone in a direction and has limits `±1` along it is one-dimensional. -/
theorem eq_heteroclinic_of_monotone_of_finrank_le_eight (hn : finrank ℝ E ≤ 8)
    {W w : ℝ → ℝ} (hW : IsDoubleWell W) (hw : IsHeteroclinic W w) {u : E → ℝ}
    (hu : ContDiff ℝ 2 u) (h : ∀ x, Laplacian.laplacian u x = deriv W (u x))
    (hb : ∀ x, |u x| ≤ 1) {e : E} (hmono : ∀ x, 0 < fderiv ℝ u x e)
    (htop : ∀ x, Tendsto (fun t : ℝ => u (x + t • e)) atTop (𝓝 1))
    (hbot : ∀ x, Tendsto (fun t : ℝ => u (x + t • e)) atBot (𝓝 (-1))) :
    ∃ (a : E) (c : ℝ), ‖a‖ = 1 ∧ 0 < inner ℝ a e ∧ ∀ x, u x = w (inner ℝ a x - c) := by
  sorry

end Minimizers

/-- README 4.6, **Savin's theorem** for the model equation: for `n ≤ 8`, a `C²` solution of
`Δu = u³ − u` on `ℝⁿ` with `|u| ≤ 1` that is strictly increasing in a direction `e` and tends to
`±1` along it is `tanh((⟪a, x⟫ − c)/√2)`. -/
theorem eq_tanh_of_monotone_of_tendsto_of_le_eight {n : ℕ} (hn : n ≤ 8)
    {u : EuclideanSpace ℝ (Fin n) → ℝ} (hu : ContDiff ℝ 2 u)
    (h : ∀ x, Laplacian.laplacian u x = u x ^ 3 - u x) (hb : ∀ x, |u x| ≤ 1)
    {e : EuclideanSpace ℝ (Fin n)} (hmono : ∀ x, 0 < fderiv ℝ u x e)
    (htop : ∀ x, Tendsto (fun t : ℝ => u (x + t • e)) atTop (𝓝 1))
    (hbot : ∀ x, Tendsto (fun t : ℝ => u (x + t • e)) atBot (𝓝 (-1))) :
    ∃ (a : EuclideanSpace ℝ (Fin n)) (c : ℝ), ‖a‖ = 1 ∧ 0 < inner ℝ a e ∧
      ∀ x, u x = Real.tanh ((inner ℝ a x - c) / Real.sqrt 2) := by
  sorry

end TauCetiRoadmap.FlatLevelSetsInPhaseTransitions
