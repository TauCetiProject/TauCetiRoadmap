module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic

/-!
# Selected algebraic interfaces for planar deforming swimmers

`README.md` is the definitive roadmap. These elementary identities check signs
and denominators in the reduction; they do not construct the exterior PDE or
prove the averaging application. The admitted positivity statement is a target.
-/

public section

namespace PlanarDeformingSwimmers

/-- The quadratic angular response after eliminating the rigid velocities. -/
noncomputable def quadraticResponse (p q r z θ : ℝ) : ℝ :=
  -(Real.sin θ * (p * Real.cos θ - q * Real.sin θ) +
    Real.cos θ * (r * Real.cos θ - z * Real.sin θ))

theorem quadraticResponse_eq (p q r z θ : ℝ) :
    quadraticResponse p q r z θ =
      (q-r)/2 - ((q+r)/2) * Real.cos (2*θ) - ((p-z)/2) * Real.sin (2*θ) := by
  unfold quadraticResponse
  rw [Real.cos_two_mul, Real.sin_two_mul]
  linear_combination q * Real.sin_sq_add_cos_sq θ

/-- This premise is produced by the actual rotational resistance column. -/
theorem constant_coefficient (q r : ℝ) (hcolumn : q-r=1) : (q-r)/2=1/2 := by
  rw [hcolumn]

noncomputable def firstMoment (a L : ℝ) : ℝ := a*L+L^2/2

noncomputable def secondMoment (a L : ℝ) : ℝ := a^2*L+a*L^2+L^3/3

theorem moment_variance (a L : ℝ) :
    L * secondMoment a L - (firstMoment a L)^2 = L^4/12 := by
  unfold firstMoment secondMoment
  ring

/-- Schur complement of the translation drag in the filament's resistance. -/
noncomputable def effectiveDrag (a L β b : ℝ) : ℝ :=
  β*secondMoment a L - β^2*(firstMoment a L)^2/(β*L+b)

theorem effectiveDrag_pos (a L β b : ℝ) (hL : 0 < L) (hβ : 0 < β)
    (hb : 0 ≤ b) : 0 < effectiveDrag a L β b := by
  sorry

/-- Generic elimination, with H₀,H₁ the two transverse gait moments.
The shear contribution is encoded by S=γ*sin(θ)^2. -/
theorem eliminate_transverse (a L β b q S γ W H₀ H₁ v Ω : ℝ)
    (hden : β*L+b ≠ 0) (hrot : effectiveDrag a L β b+q ≠ 0)
    (hforce : (β*L+b)*v - β*firstMoment a L*Ω =
      -β*firstMoment a L*S - β*W*H₀)
    (htorque : -β*firstMoment a L*v + (β*secondMoment a L+q)*Ω =
      β*secondMoment a L*S + q*γ/2 + β*W*H₁) :
    Ω = (effectiveDrag a L β b*S+q*γ/2+
      β*W*(H₁-β*firstMoment a L/(β*L+b)*H₀)) /
        (effectiveDrag a L β b+q) := by
  apply (eq_div_iff hrot).2
  unfold effectiveDrag
  field_simp
  linear_combination 2*(β*L+b)*htorque + 2*β*firstMoment a L*hforce

end PlanarDeformingSwimmers
