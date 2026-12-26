module

public import Mathlib

/-!
# Flat level sets in phase transitions: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists, routes and Checks are not restated, and the forms below are suggestions, not an exhaustive
checklist.

`IsDoubleWell` and `IsLocalMinimizer` restate the definitions of AllenCahnPhaseTransitions §1.1
and §2.2, since this file imports no other roadmap's module. Cylinders are `cyl ξ l h`. The
constant `η₀` below is quantified after the potential, and `η₁`, `η₂` before it, as README 2.3 and
3.3 state their dependence on the dimension and the potential.
-/

@[expose] public section

namespace TauCetiRoadmap.FlatLevelSetsInPhaseTransitions

open MeasureTheory Set Module Filter Topology

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- AllenCahnPhaseTransitions §1.1 (README Conventions). A double-well potential: `C²`,
nonnegative, vanishing exactly at `±1`, with positive second derivative at both wells. -/
structure IsDoubleWell (W : ℝ → ℝ) : Prop where
  contDiff : ContDiff ℝ 2 W
  nonneg : ∀ t, 0 ≤ W t
  eq_zero_iff : ∀ t, W t = 0 ↔ t = 1 ∨ t = -1
  deriv2_one_pos : 0 < deriv (deriv W) 1
  deriv2_neg_one_pos : 0 < deriv (deriv W) (-1)

/-- The open cylinder of radius `l` and half-height `h` about the direction `ξ`. -/
def cyl (ξ : E) (l h : ℝ) : Set E :=
  {x | ‖x - inner ℝ x ξ • ξ‖ < l ∧ |inner ℝ x ξ| < h}

/-- `w` is the heteroclinic solution of the potential `W` (README Conventions): the solution of
`w' = √(2 W(w))` with `w 0 = 0`. -/
def IsHeteroclinic (W w : ℝ → ℝ) : Prop :=
  ContDiff ℝ 1 w ∧ w 0 = 0 ∧ ∀ t, deriv w t = Real.sqrt (2 * W (w t))

/-! ## Layer 1: comparison in the viscosity sense -/

/-- README 1.1. A continuous function is harmonic when every `C²` function touching it from above
has nonnegative Laplacian at the contact point and every one touching it from below has
nonpositive Laplacian there. The README states the hypotheses with quadratic polynomials and
strict inequalities; a second-order Taylor expansion shows that the two forms are equivalent. -/
theorem harmonicOnNhd_of_viscosity {A : Set E} (hA : IsOpen A) {w : E → ℝ}
    (hw : ContinuousOn w A)
    (habove : ∀ P : E → ℝ, ContDiff ℝ 2 P → ∀ y ∈ A, P y = w y →
      (∀ᶠ z in 𝓝 y, w z ≤ P z) → 0 ≤ Laplacian.laplacian P y)
    (hbelow : ∀ P : E → ℝ, ContDiff ℝ 2 P → ∀ y ∈ A, P y = w y →
      (∀ᶠ z in 𝓝 y, P z ≤ w z) → Laplacian.laplacian P y ≤ 0) :
    InnerProductSpace.HarmonicOnNhd w A := by
  sorry

section Minimizers

variable [MeasurableSpace E] [BorelSpace E]

/-- AllenCahnPhaseTransitions §2.2 (README Conventions), for `C¹` functions. `u` is a local
minimizer in the open set `Ω`: adding a `C¹` perturbation with compact support in `Ω` does not
decrease the energy `∫ (‖∇u‖²/2 + W(u))`. -/
def IsLocalMinimizer (W : ℝ → ℝ) (Ω : Set E) (u : E → ℝ) : Prop :=
  ContDiffOn ℝ 1 u Ω ∧ ∀ v : E → ℝ, ContDiff ℝ 1 v → HasCompactSupport v → tsupport v ⊆ Ω →
    0 ≤ ∫ x, ((‖fderiv ℝ (u + v) x‖ ^ 2 / 2 + W ((u + v) x)) -
      (‖fderiv ℝ u x‖ ^ 2 / 2 + W (u x)))

/-! ## Layer 2: the Harnack inequality -/

/-- README 2.3 (Savin), the **Harnack inequality** for flat level sets. -/
theorem zeroSet_subset_of_flat (hn : 2 ≤ finrank ℝ E) {W : ℝ → ℝ} (hW : IsDoubleWell W) :
    ∃ η₀ : ℝ, 0 < η₀ ∧ η₀ < 1 ∧ ∀ θ₀ : ℝ, 0 < θ₀ → ∃ ε₀ : ℝ, 0 < ε₀ ∧
      ∀ (u : E → ℝ) (ξ : E) (l θ : ℝ), ‖ξ‖ = 1 → 0 < l →
        IsLocalMinimizer W (cyl ξ l l) u → (∀ x ∈ cyl ξ l l, |u x| ≤ 1) → u 0 = 0 →
        (∀ x ∈ cyl ξ l l, u x = 0 → |inner ℝ x ξ| < θ) → θ / l ≤ ε₀ → θ₀ ≤ θ →
        ∀ x ∈ cyl ξ (η₀ * l) l, u x = 0 → |inner ℝ x ξ| < (1 - η₀) * θ := by
  sorry

/-! ## Layer 3: improvement of flatness -/

/-- README 3.3 (Savin), **improvement of flatness**. The constants `η₁ < η₂` depend on the
dimension only. -/
theorem exists_flatter_cylinder (hn : 2 ≤ finrank ℝ E) :
    ∃ η₁ η₂ : ℝ, 0 < η₁ ∧ η₁ < η₂ ∧ η₂ < 1 ∧ ∀ W : ℝ → ℝ, IsDoubleWell W →
      ∀ θ₀ : ℝ, 0 < θ₀ → ∃ ε₁ : ℝ, 0 < ε₁ ∧
      ∀ (u : E → ℝ) (ν : E) (l θ : ℝ), ‖ν‖ = 1 → 0 < l →
        IsLocalMinimizer W (cyl ν l l) u → (∀ x ∈ cyl ν l l, |u x| ≤ 1) → u 0 = 0 →
        (∀ x ∈ cyl ν l l, u x = 0 → |inner ℝ x ν| < θ) → θ / l ≤ ε₁ → θ₀ ≤ θ →
        ∃ ξ : E, ‖ξ‖ = 1 ∧
          ∀ x ∈ cyl ξ (η₂ * l) (η₂ * l), u x = 0 → |inner ℝ x ξ| < η₁ * θ := by
  sorry

/-! ## Layer 4: one-dimensional symmetry -/

/-- README 4.3 (Savin). An entire minimizer one of whose blow-down sets is a half-space is
one-dimensional. The blow-down is the convergence of `x ↦ u (R k • x)` to `χ_F − χ_{Fᶜ}` in `L¹`
on compact sets along `R k → ∞`, with `F = {x | 0 < ⟪ν, x⟫}`; a half-space that is a blow-down
set of a minimizer has the origin on its boundary (README 4.3, step 1). -/
theorem eq_heteroclinic_of_blowDown_halfSpace (hn : 2 ≤ finrank ℝ E) {W w : ℝ → ℝ}
    (hW : IsDoubleWell W) (hw : IsHeteroclinic W w) {u : E → ℝ}
    (hu : IsLocalMinimizer W univ u) (hb : ∀ x, |u x| ≤ 1)
    {R : ℕ → ℝ} (hR : Tendsto R atTop atTop) {ν : E} (hν : ‖ν‖ = 1)
    (hconv : ∀ K : Set E, IsCompact K → Tendsto (fun k => ∫ x in K,
      |u (R k • x) - (if 0 < inner ℝ ν x then (1 : ℝ) else -1)|) atTop (𝓝 0)) :
    ∃ (a : E) (c : ℝ), ‖a‖ = 1 ∧ ∀ x, u x = w (inner ℝ a x - c) := by
  sorry

/-- README 4.4 (Savin). Entire minimizers in dimension at most seven are constant or
one-dimensional. -/
theorem eq_heteroclinic_of_isLocalMinimizer_of_finrank_le_seven (hn : finrank ℝ E ≤ 7)
    {W w : ℝ → ℝ} (hW : IsDoubleWell W) (hw : IsHeteroclinic W w) {u : E → ℝ}
    (hu : IsLocalMinimizer W univ u) (hb : ∀ x, |u x| ≤ 1) :
    (∀ x, u x = 1) ∨ (∀ x, u x = -1) ∨
      ∃ (a : E) (c : ℝ), ‖a‖ = 1 ∧ ∀ x, u x = w (inner ℝ a x - c) := by
  sorry

end Minimizers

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
