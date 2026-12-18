module

public import Mathlib

/-!
# Allen–Cahn phase transitions: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists, routes and Checks are not restated, and the forms below are suggestions, not an exhaustive
checklist.

The equation is `Δ u x = deriv W (u x)` with Mathlib's `Laplacian.laplacian`. Local minimizers
and stable solutions are stated here for `C¹` functions and `C¹` perturbations with compact
support; README 2.2 shows that for functions with values in `[−1, 1]` this agrees with the
definition on `H¹_loc`. The `Γ`-convergence statements of README Layer 3 are not restated.
-/

@[expose] public section

namespace TauCetiRoadmap.AllenCahnPhaseTransitions

open MeasureTheory Set Module Filter Topology

/-! ## Layer 1: the potential and the heteroclinic solution -/

/-- README 1.1. A double-well potential: `C²`, nonnegative, vanishing exactly at `±1`, with
positive second derivative at both wells. -/
structure IsDoubleWell (W : ℝ → ℝ) : Prop where
  contDiff : ContDiff ℝ 2 W
  nonneg : ∀ t, 0 ≤ W t
  eq_zero_iff : ∀ t, W t = 0 ↔ t = 1 ∨ t = -1
  deriv2_one_pos : 0 < deriv (deriv W) 1
  deriv2_neg_one_pos : 0 < deriv (deriv W) (-1)

/-- The model potential `(1 − t²)²/4`. -/
noncomputable def modelPotential (t : ℝ) : ℝ := (1 - t ^ 2) ^ 2 / 4

/-- README 1.1. -/
theorem isDoubleWell_modelPotential : IsDoubleWell modelPotential := by
  sorry

/-- README 1.2. The heteroclinic solution exists and is unique. -/
theorem existsUnique_heteroclinic {W : ℝ → ℝ} (hW : IsDoubleWell W) :
    ∃! w : ℝ → ℝ, ContDiff ℝ 1 w ∧ w 0 = 0 ∧ ∀ t, deriv w t = Real.sqrt (2 * W (w t)) := by
  sorry

/-- README 1.2. Every solution of `g'' = W'(g)` with limits `±1` is a translate of the
heteroclinic solution. -/
theorem exists_eq_heteroclinic_comp_sub {W : ℝ → ℝ} (hW : IsDoubleWell W) {w g : ℝ → ℝ}
    (hw : ContDiff ℝ 1 w ∧ w 0 = 0 ∧ ∀ t, deriv w t = Real.sqrt (2 * W (w t)))
    (hg : ContDiff ℝ 2 g) (hg2 : ∀ t, deriv (deriv g) t = deriv W (g t))
    (htop : Tendsto g atTop (𝓝 1)) (hbot : Tendsto g atBot (𝓝 (-1))) :
    ∃ a : ℝ, ∀ t, g t = w (t - a) := by
  sorry

/-- README 1.2. Increasing solutions of `g'' = g³ − g` with values in `[−1, 1]`. -/
theorem exists_eq_tanh_of_deriv_pos {g : ℝ → ℝ} (hg : ContDiff ℝ 2 g)
    (hg2 : ∀ t, deriv (deriv g) t = g t ^ 3 - g t) (hb : ∀ t, |g t| ≤ 1)
    (hmono : ∀ t, 0 < deriv g t) :
    ∃ c : ℝ, ∀ t, g t = Real.tanh ((t - c) / Real.sqrt 2) := by
  sorry

/-! ## Layers 2 to 5: solutions on a Euclidean space -/

section Solutions

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- The energy density `‖∇u‖²/2 + W(u)`. -/
noncomputable def energyDensity (W : ℝ → ℝ) (u : E → ℝ) (x : E) : ℝ :=
  ‖fderiv ℝ u x‖ ^ 2 / 2 + W (u x)

/-- README 2.2, for `C¹` functions. `u` is a local minimizer in the open set `Ω`: adding a `C¹`
perturbation with compact support in `Ω` does not decrease the energy. -/
def IsLocalMinimizer (W : ℝ → ℝ) (Ω : Set E) (u : E → ℝ) : Prop :=
  ContDiffOn ℝ 1 u Ω ∧ ∀ v : E → ℝ, ContDiff ℝ 1 v → HasCompactSupport v → tsupport v ⊆ Ω →
    0 ≤ ∫ x, (energyDensity W (u + v) x - energyDensity W u x)

/-- README 2.2. A `C²` function is stable when the second variation of the energy is
nonnegative. -/
def IsStable (W : ℝ → ℝ) (u : E → ℝ) : Prop :=
  ∀ ξ : E → ℝ, ContDiff ℝ 1 ξ → HasCompactSupport ξ →
    0 ≤ ∫ x, (‖fderiv ℝ ξ x‖ ^ 2 + deriv (deriv W) (u x) * ξ x ^ 2)

/-- A function of one linear coordinate. -/
def IsOneDimensional (u : E → ℝ) : Prop :=
  ∃ (a : E) (g : ℝ → ℝ), ‖a‖ = 1 ∧ ∀ x, u x = g (inner ℝ a x)

/-- README 2.3, **Modica's inequality**. -/
theorem norm_gradient_sq_le_two_mul {W : ℝ → ℝ} (hW : ContDiff ℝ 2 W) (hW0 : ∀ t, 0 ≤ W t)
    {u : E → ℝ} (hu : ContDiff ℝ 2 u) (hb : ∃ M : ℝ, ∀ x, |u x| ≤ M)
    (h : ∀ x, Laplacian.laplacian u x = deriv W (u x)) (x : E) :
    ‖gradient u x‖ ^ 2 ≤ 2 * W (u x) := by
  sorry

/-- README 4.1 (Caffarelli–Córdoba). The density estimate for local minimizers. -/
theorem le_volume_superlevel_inter_ball {W : ℝ → ℝ} (hW : IsDoubleWell W) :
    ∃ c : ℝ, 0 < c ∧ ∀ α β : ℝ, -1 < α → β < 1 → ∃ R₀ : ℝ, ∀ (u : E → ℝ) (x : E) (R : ℝ),
      R₀ ≤ R → IsLocalMinimizer W (Metric.ball x R) u → (∀ y ∈ Metric.ball x R, |u y| ≤ 1) →
      α ≤ u x → c * R ^ finrank ℝ E ≤ volume.real ({y | β < u y} ∩ Metric.ball x R) := by
  sorry

/-- README 5.3. Bounded stable entire solutions in the plane are one-dimensional. -/
theorem isOneDimensional_of_stable_of_finrank_eq_two (hn : finrank ℝ E = 2) {W : ℝ → ℝ}
    (hW : ContDiff ℝ 2 W) {u : E → ℝ} (hu : ContDiff ℝ 2 u) (hb : ∃ M : ℝ, ∀ x, |u x| ≤ M)
    (h : ∀ x, Laplacian.laplacian u x = deriv W (u x)) (hs : IsStable W u) :
    IsOneDimensional u := by
  sorry

/-- README 5.4 (Alberti–Ambrosio–Cabré, Theorem 4.4). A bounded monotone solution minimizes the
energy among compactly supported `C¹` perturbations that stay between its limits along the
direction of monotonicity. -/
theorem le_energy_of_monotone {W : ℝ → ℝ} (hW : ContDiff ℝ 2 W) {u : E → ℝ}
    (hu : ContDiff ℝ 2 u) (hb : ∃ M : ℝ, ∀ x, |u x| ≤ M)
    (h : ∀ x, Laplacian.laplacian u x = deriv W (u x)) {e : E}
    (hmono : ∀ x, 0 < fderiv ℝ u x e) {v : E → ℝ} (hv : ContDiff ℝ 1 v)
    (hvc : HasCompactSupport (v - u))
    (hbetween : ∀ x ℓ₁ ℓ₂, Tendsto (fun t : ℝ => u (x + t • e)) atBot (𝓝 ℓ₁) →
      Tendsto (fun t : ℝ => u (x + t • e)) atTop (𝓝 ℓ₂) → ℓ₁ ≤ v x ∧ v x ≤ ℓ₂) :
    0 ≤ ∫ x, (energyDensity W v x - energyDensity W u x) := by
  sorry

/-- README 5.4. A monotone solution with limits `±1` along the direction of monotonicity is a
local minimizer. -/
theorem isLocalMinimizer_of_monotone_of_tendsto {W : ℝ → ℝ} (hW : ContDiff ℝ 2 W)
    (hW0 : ∀ t, 0 ≤ W t) (hW1 : W 1 = 0) (hW1' : W (-1) = 0) {u : E → ℝ} (hu : ContDiff ℝ 2 u)
    (hb : ∀ x, |u x| ≤ 1) (h : ∀ x, Laplacian.laplacian u x = deriv W (u x)) {e : E}
    (hmono : ∀ x, 0 < fderiv ℝ u x e)
    (htop : ∀ x, Tendsto (fun t : ℝ => u (x + t • e)) atTop (𝓝 1))
    (hbot : ∀ x, Tendsto (fun t : ℝ => u (x + t • e)) atBot (𝓝 (-1))) :
    IsLocalMinimizer W univ u := by
  sorry

/-- README 5.5 (Ambrosio–Cabré; Alberti–Ambrosio–Cabré). Bounded entire solutions in dimension
three that are monotone in a direction are one-dimensional. -/
theorem isOneDimensional_of_monotone_of_finrank_eq_three (hn : finrank ℝ E = 3) {W : ℝ → ℝ}
    (hW : ContDiff ℝ 2 W) {u : E → ℝ} (hu : ContDiff ℝ 2 u) (hb : ∃ M : ℝ, ∀ x, |u x| ≤ M)
    (h : ∀ x, Laplacian.laplacian u x = deriv W (u x)) {e : E}
    (hmono : ∀ x, 0 < fderiv ℝ u x e) : IsOneDimensional u := by
  sorry

end Solutions

/-- README 5.6. Bounded solutions of `Δu = u³ − u` in dimension at most three that are monotone
in a direction are `tanh((⟪a, x⟫ − c)/√2)`. -/
theorem eq_tanh_of_monotone_of_le_three {n : ℕ} (hn : n ≤ 3)
    {u : EuclideanSpace ℝ (Fin n) → ℝ} (hu : ContDiff ℝ 2 u) (hb : ∃ M : ℝ, ∀ x, |u x| ≤ M)
    (h : ∀ x, Laplacian.laplacian u x = u x ^ 3 - u x) {e : EuclideanSpace ℝ (Fin n)}
    (hmono : ∀ x, 0 < fderiv ℝ u x e) :
    ∃ (a : EuclideanSpace ℝ (Fin n)) (c : ℝ), ‖a‖ = 1 ∧
      ∀ x, u x = Real.tanh ((inner ℝ a x - c) / Real.sqrt 2) := by
  sorry

end TauCetiRoadmap.AllenCahnPhaseTransitions
