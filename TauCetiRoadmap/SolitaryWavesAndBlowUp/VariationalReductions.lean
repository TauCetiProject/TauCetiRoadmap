/- Suggested forms only. The parent README is definitive.
   Research source: Richard J. Reyes, Independent Researcher, Wave Confinement Theory (WCT).
   ORCID 0009-0005-5975-8718. Fresh general-purpose proofs, AI-assisted.
   See math, revision b59519cbaa8936bee3f3184973503e2cf151aff9,
   OrbitalStabilityCriterion.lean (2026-10-27) and VariationalBinding.lean (2026-10-26).
-/
import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.MeasureTheory.Integral.Bochner.Basic

open MeasureTheory

namespace TauCetiRoadmap.SolitaryWavesAndBlowUp.VariationalReductions

def nearSet {X : Type*} [MetricSpace X] (S : Set X) (x : X) (r : ℝ) : Prop :=
  ∃ y ∈ S, dist x y < r

theorem stable_of_uniform_estimates {X T : Type*} [MetricSpace X]
    (S : Set X) (evolve : T → X → X) (mass energy : X → ℝ) (m e : ℝ)
    (forward : ∀ d > 0, ∃ r > 0, ∀ x, nearSet S x r →
      |mass x - m| < d ∧ energy x < e + d)
    (backward : ∀ r > 0, ∃ d > 0, ∀ x,
      |mass x - m| < d → energy x < e + d → nearSet S x r)
    (massInvariant : ∀ t x, mass (evolve t x) = mass x)
    (energyInvariant : ∀ t x, energy (evolve t x) = energy x) :
    ∀ r > 0, ∃ s > 0, ∀ x, nearSet S x s → ∀ t, nearSet S (evolve t x) r := by
  intro r hr
  rcases backward r hr with ⟨d, hd, transport⟩
  rcases forward d hd with ⟨s, hs, initial⟩
  refine ⟨s, hs, fun x hx t => transport _ ?_ ?_⟩
  · rw [massInvariant]
    exact (initial x hx).1
  · rw [energyInvariant]
    exact (initial x hx).2

theorem strict_split_of_specific_energy (I : ℝ → ℝ) (m u : ℝ)
    (hu : 0 < u) (hum : u < m)
    (h1 : I m / m < I u / u)
    (h2 : I m / m < I (m - u) / (m - u)) :
    I m < I u + I (m - u) := by
  have hm : 0 < m := hu.trans hum
  have hv : 0 < m - u := sub_pos.mpr hum
  have hleft := (div_lt_div_iff₀ hm hu).mp h1
  have hright := (div_lt_div_iff₀ hm hv).mp h2
  apply (mul_lt_mul_iff_of_pos_left hm).mp
  nlinarith [hleft, hright]


/-- Exact residual square for the cubic–quintic potential at density q. -/
theorem potential_completion (β γ q : ℝ) (hγ : γ ≠ 0) :
    γ / 3 * q^3 - β / 2 * q^2 + (3*β^2/(16*γ))*q =
      γ / 3 * q * (q - 3*β/(4*γ))^2 := by
  field_simp
  ring

/-- A lower bound proportional to the mass density (sharp for β ≥ 0). -/
theorem potential_lower_bound (β γ q : ℝ) (hγ : 0 < γ) (hq : 0 ≤ q) :
    -(3*β^2/(16*γ))*q ≤ γ / 3 * q^3 - β / 2 * q^2 := by
  have he := potential_completion β γ q hγ.ne'
  have h : 0 ≤ γ / 3 * q * (q - 3*β/(4*γ))^2 := by positivity
  linarith

/-- Transport the pointwise estimate to arbitrary integrable nonnegative densities. -/
theorem integral_potential_lower_bound {X : Type*} [MeasurableSpace X]
    (μ : MeasureTheory.Measure X) (β γ : ℝ) (hγ : 0 < γ) (q : X → ℝ)
    (hq : ∀ᵐ x ∂μ, 0 ≤ q x)
    (h1 : MeasureTheory.Integrable q μ)
    (h2 : MeasureTheory.Integrable (fun x => q x ^ 2) μ)
    (h3 : MeasureTheory.Integrable (fun x => q x ^ 3) μ) :
    -(3*β^2/(16*γ)) * (∫ x, q x ∂μ) ≤
      (∫ x, γ / 3 * q x^3 - β / 2 * q x^2 ∂μ) := by
  rw [← MeasureTheory.integral_const_mul]
  apply MeasureTheory.integral_mono_ae (h1.const_mul _) ((h3.const_mul _).sub (h2.const_mul _))
  filter_upwards [hq] with x hx
  exact potential_lower_bound β γ (q x) hγ hx

#print axioms potential_completion
#print axioms potential_lower_bound
#print axioms integral_potential_lower_bound
#print axioms stable_of_uniform_estimates
#print axioms strict_split_of_specific_energy
end TauCetiRoadmap.SolitaryWavesAndBlowUp.VariationalReductions
