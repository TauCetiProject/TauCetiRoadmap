/- Copyright (c) 2026 Richard J. Reyes. Source MIT notice in LICENSE-source.txt.
Research: Richard J. Reyes (ORCID 0009-0005-5975-8718), Independent Researcher,
Wave Confinement Theory (WCT). Port of Propagators.lean, revision
36b03a753811f1cc080b6e8c59c523438e2ac5cf. AI-assisted proof migration.
-/
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

namespace CayleyStepStability

open RealInnerProductSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- `A` is skew with respect to the inner product. -/
def Skew (A : E →ₗ[ℝ] E) : Prop := ∀ z, ⟪A z, z⟫ = 0

theorem norm_sq_add_smul_skew (A : E →ₗ[ℝ] E) (hA : Skew A) (H : ℝ) (z : E) :
    ‖z + H • A z‖ ^ 2 = ‖z‖ ^ 2 + H ^ 2 * ‖A z‖ ^ 2 := by
  rw [norm_add_sq_real, real_inner_smul_right, real_inner_comm, hA z, norm_smul,
    Real.norm_eq_abs, mul_pow, sq_abs]
  ring

theorem norm_sq_sub_smul_skew (A : E →ₗ[ℝ] E) (hA : Skew A) (H : ℝ) (z : E) :
    ‖z - H • A z‖ ^ 2 = ‖z‖ ^ 2 + H ^ 2 * ‖A z‖ ^ 2 := by
  have := norm_sq_add_smul_skew A hA (-H) z
  rw [neg_smul, ← sub_eq_add_neg, neg_sq] at this
  exact this

/-- **Cayley norm identity.** -/
theorem cayley_norm_eq (A : E →ₗ[ℝ] E) (hA : Skew A) (H : ℝ) (z : E) :
    ‖z + H • A z‖ = ‖z - H • A z‖ := by
  have h1 := norm_sq_add_smul_skew A hA H z
  have h2 := norm_sq_sub_smul_skew A hA H z
  have : ‖z + H • A z‖ ^ 2 = ‖z - H • A z‖ ^ 2 := by rw [h1, h2]
  exact (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp this

/-- The Padé denominator `I - H A`. -/
def padeDen (A : E →ₗ[ℝ] E) (H : ℝ) : E →ₗ[ℝ] E := LinearMap.id - H • A

/-- The Padé numerator `I + H A`. -/
def padeNum (A : E →ₗ[ℝ] E) (H : ℝ) : E →ₗ[ℝ] E := LinearMap.id + H • A

theorem one_sub_injective_of_skew (A : E →ₗ[ℝ] E) (hA : Skew A) (H : ℝ) :
    Function.Injective (padeDen A H) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro z hz
  have h : ‖z - H • A z‖ ^ 2 = 0 := by
    simp only [padeDen, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.smul_apply] at hz
    rw [hz, norm_zero]; ring
  rw [norm_sq_sub_smul_skew A hA H z] at h
  have : ‖z‖ ^ 2 = 0 := by nlinarith [sq_nonneg (‖A z‖), sq_nonneg H]
  simpa using this

/-- **Exact isometry of the Padé step for skew generators (finite dimension).** The Padé step
`R = (I + H A)(I - H A)⁻¹` exists and preserves norms. -/
theorem pade_isometry [FiniteDimensional ℝ E] (A : E →ₗ[ℝ] E) (hA : Skew A) (H : ℝ) :
    ∃ R : E →ₗ[ℝ] E, (∀ z, R (padeDen A H z) = padeNum A H z) ∧ ∀ x, ‖R x‖ = ‖x‖ := by
  have hinj := one_sub_injective_of_skew A hA H
  have hsurj : Function.Surjective (padeDen A H) :=
    LinearMap.injective_iff_surjective.mp hinj
  let e : E ≃ₗ[ℝ] E := LinearEquiv.ofBijective (padeDen A H) ⟨hinj, hsurj⟩
  refine ⟨padeNum A H ∘ₗ (e.symm : E →ₗ[ℝ] E), fun z => ?_, fun x => ?_⟩
  · simp only [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap]
    congr 1
    exact e.symm_apply_apply z
  · obtain ⟨z, rfl⟩ := hsurj x
    simp only [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap]
    have : e.symm (padeDen A H z) = z := e.symm_apply_apply z
    rw [this]
    simp only [padeNum, padeDen, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.id_apply,
      LinearMap.smul_apply]
    exact cayley_norm_eq A hA H z

/-- Isometric substeps compose to an isometry. -/
theorem isometry_comp (R S : E →ₗ[ℝ] E) (hR : ∀ x, ‖R x‖ = ‖x‖) (hS : ∀ x, ‖S x‖ = ‖x‖) :
    ∀ x, ‖(R ∘ₗ S) x‖ = ‖x‖ := fun x => by simp [hR, hS]

/-! ## Energy-metric skewness and the L² gain -/

/-- **Gain bound through an energy metric.** Let `G` be symmetric with
`m‖x‖² ≤ ⟪Gx, x⟫ ≤ M‖x‖²` (`0 < m`), and let `A` be `G`-skew. Then every Padé output satisfies
`m ‖(I+HA) z‖² ≤ M ‖(I-HA) z‖²`, i.e. the `L²` gain is at most `√(M/m)`. -/
theorem pade_gain_le_sqrt_condition (A G : E →ₗ[ℝ] E) (H m M : ℝ) (hm : 0 < m)
    (hG : ∀ x y, ⟪G x, y⟫ = ⟪x, G y⟫)
    (hlow : ∀ x, m * ‖x‖ ^ 2 ≤ ⟪G x, x⟫) (hup : ∀ x, ⟪G x, x⟫ ≤ M * ‖x‖ ^ 2)
    (hA : ∀ z, ⟪G (A z), z⟫ = 0) (z : E) :
    ‖z + H • A z‖ ≤ Real.sqrt (M / m) * ‖z - H • A z‖ := by
  -- energy is conserved by the Cayley step
  have hcons : ⟪G (z + H • A z), z + H • A z⟫ = ⟪G (z - H • A z), z - H • A z⟫ := by
    have hcross : ⟪G z, A z⟫ = 0 := by rw [hG, real_inner_comm, hA z]
    simp only [map_add, map_sub, map_smul, inner_add_left, inner_add_right, inner_sub_left,
      inner_sub_right, real_inner_smul_left, real_inner_smul_right, hA z, hcross]
    ring
  have h1 := hlow (z + H • A z)
  have h2 := hup (z - H • A z)
  have hsq : ‖z + H • A z‖ ^ 2 ≤ (M / m) * ‖z - H • A z‖ ^ 2 := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hm]
    nlinarith [hcons]
  by_cases hx : z - H • A z = 0
  · have h0 : ‖z + H • A z‖ ^ 2 ≤ 0 := by rw [hx, norm_zero] at hsq; simpa using hsq
    have : ‖z + H • A z‖ = 0 := by nlinarith [norm_nonneg (z + H • A z)]
    rw [this, hx, norm_zero, mul_zero]
  · have hpos : 0 < ‖z - H • A z‖ ^ 2 := by positivity
    have hmM : m ≤ M := by
      have := (hlow (z - H • A z)).trans (hup (z - H • A z))
      exact le_of_mul_le_mul_right this hpos
    have hM : 0 ≤ M / m := div_nonneg (by linarith) hm.le
    calc ‖z + H • A z‖ = Real.sqrt (‖z + H • A z‖ ^ 2) := (Real.sqrt_sq (norm_nonneg _)).symm
      _ ≤ Real.sqrt ((M / m) * ‖z - H • A z‖ ^ 2) := Real.sqrt_le_sqrt hsq
      _ = Real.sqrt (M / m) * ‖z - H • A z‖ := by
        rw [Real.sqrt_mul hM, Real.sqrt_sq (norm_nonneg _)]

end CayleyStepStability


#print axioms CayleyStepStability.norm_sq_add_smul_skew
#print axioms CayleyStepStability.norm_sq_sub_smul_skew
#print axioms CayleyStepStability.cayley_norm_eq
#print axioms CayleyStepStability.one_sub_injective_of_skew
#print axioms CayleyStepStability.pade_isometry
#print axioms CayleyStepStability.isometry_comp
#print axioms CayleyStepStability.pade_gain_le_sqrt_condition
