/- Suggested forms only. The parent README is definitive.
   Research source: Richard J. Reyes, Independent Researcher, Wave Confinement Theory (WCT).
   ORCID 0009-0005-5975-8718. Fresh general-purpose proofs, AI-assisted.
   See math, revision b59519cbaa8936bee3f3184973503e2cf151aff9,
   OrbitalStabilityCriterion.lean (2026-10-27) and VariationalBinding.lean (2026-10-26).
-/
import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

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

#print axioms stable_of_uniform_estimates
#print axioms strict_split_of_specific_energy
end TauCetiRoadmap.SolitaryWavesAndBlowUp.VariationalReductions
