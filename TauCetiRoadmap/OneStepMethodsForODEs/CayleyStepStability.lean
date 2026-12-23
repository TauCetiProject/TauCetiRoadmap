/-
Copyright (c) 2026 Richard J. Reyes. All rights reserved.
Released under the MIT license as described in the file CayleyStepStability.MIT.txt.
Authors: Richard J. Reyes
-/
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.LaxMilgram
import TauCetiRoadmap.OneStepMethodsForODEs.Suggested

/-!
# Convergence of one-step methods: the implicit midpoint method for linear fields

This file is not the roadmap: the roadmap is `README.md`. It gives suggested forms for the targets
of 6.4 with their proofs, in the setting of the definitions of `Suggested.lean`. The source of the
proofs is recorded under Provenance in the README.
-/

noncomputable section

open scoped RealInnerProductSpace

namespace TauCetiRoadmap.OneStepMethodsForODEs

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-! ### The energy identity, without completeness -/

/-- 6.4: the energy identity. For `G` symmetric, the energies `⟪G ·, ·⟫` of `u + s • K u` and
`u - s • K u` differ by `4 * s * ⟪G (K u), u⟫`. -/
theorem inner_add_smul_sub_inner_sub_smul {G : F →ₗ[ℝ] F} (hG : G.IsSymmetric) (K : F →ₗ[ℝ] F)
    (s : ℝ) (u : F) :
    ⟪G (u + s • K u), u + s • K u⟫ - ⟪G (u - s • K u), u - s • K u⟫ = 4 * s * ⟪G (K u), u⟫ := by
  have hcross : ⟪G u, K u⟫ = ⟪G (K u), u⟫ := by rw [hG, real_inner_comm]
  simp only [map_add, map_sub, map_smul, inner_add_left, inner_add_right, inner_sub_left,
    inner_sub_right, real_inner_smul_left, real_inner_smul_right, hcross]
  ring

/-- 6.4: if the energy of `v` is at most that of `w`, and the energy is comparable to the squared
norm with constants `m` and `M`, then `‖v‖ ≤ √(M / m) * ‖w‖`. -/
theorem norm_le_sqrt_div_mul_norm {G : F →ₗ[ℝ] F} {m M : ℝ} (hm : 0 < m)
    (hlow : ∀ u, m * ‖u‖ ^ 2 ≤ ⟪G u, u⟫) (hup : ∀ u, ⟪G u, u⟫ ≤ M * ‖u‖ ^ 2) {v w : F}
    (h : ⟪G v, v⟫ ≤ ⟪G w, w⟫) : ‖v‖ ≤ √(M / m) * ‖w‖ := by
  have hsq : ‖v‖ ^ 2 ≤ M / m * ‖w‖ ^ 2 := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hm]
    linarith [hlow v, hup w]
  calc ‖v‖ = √(‖v‖ ^ 2) := (Real.sqrt_sq (norm_nonneg _)).symm
    _ ≤ √(M / m * ‖w‖ ^ 2) := Real.sqrt_le_sqrt hsq
    _ = √(M / m) * ‖w‖ := by
      rw [Real.sqrt_mul' _ (sq_nonneg _), Real.sqrt_sq (norm_nonneg _)]

/-- 6.4: the one-step gain, on an inner product space that need not be complete. -/
theorem norm_add_smul_le {G : F →ₗ[ℝ] F} (hG : G.IsSymmetric) {m M : ℝ} (hm : 0 < m)
    (hlow : ∀ u, m * ‖u‖ ^ 2 ≤ ⟪G u, u⟫) (hup : ∀ u, ⟪G u, u⟫ ≤ M * ‖u‖ ^ 2) {K : F →ₗ[ℝ] F}
    {s : ℝ} (hK : ∀ u, s * ⟪G (K u), u⟫ ≤ 0) (u : F) :
    ‖u + s • K u‖ ≤ √(M / m) * ‖u - s • K u‖ :=
  norm_le_sqrt_div_mul_norm hm hlow hup <| by
    linarith [inner_add_smul_sub_inner_sub_smul hG K s u, hK u]

/-- 6.4: `u ↦ u - s • K u` is injective, on an inner product space that need not be complete. -/
theorem injective_id_sub_smul {G : F →ₗ[ℝ] F} {m : ℝ} (hm : 0 < m)
    (hlow : ∀ u, m * ‖u‖ ^ 2 ≤ ⟪G u, u⟫) {K : F →ₗ[ℝ] F} {s : ℝ}
    (hK : ∀ u, s * ⟪G (K u), u⟫ ≤ 0) : Function.Injective (LinearMap.id - s • K : F →ₗ[ℝ] F) := by
  refine (injective_iff_map_eq_zero _).mpr fun u hu ↦ ?_
  have hu' : u = s • K u := sub_eq_zero.mp hu
  have h₁ : ⟪G u, u⟫ = s * ⟪G (K u), u⟫ := by
    conv_lhs => rw [show G u = s • G (K u) by rw [← map_smul, ← hu']]
    exact real_inner_smul_left _ _ _
  have h₂ : ‖u‖ ^ 2 ≤ 0 := nonpos_of_mul_nonpos_right (by linarith [hlow u, hK u]) hm
  exact norm_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp (le_antisymm h₂ (sq_nonneg _)))

/-- 6.4: for `K` skew, `‖u + s • K u‖ ^ 2 = ‖u‖ ^ 2 + s ^ 2 * ‖K u‖ ^ 2`. -/
theorem norm_add_smul_sq_of_skew {K : F →ₗ[ℝ] F} (hK : ∀ u, ⟪K u, u⟫ = 0) (s : ℝ) (u : F) :
    ‖u + s • K u‖ ^ 2 = ‖u‖ ^ 2 + s ^ 2 * ‖K u‖ ^ 2 := by
  rw [norm_add_sq_real, real_inner_smul_right, real_inner_comm, hK, norm_smul, mul_pow,
    Real.norm_eq_abs, sq_abs]
  ring

/-- 6.4: for `K` skew, `‖u - s • K u‖ ^ 2 = ‖u‖ ^ 2 + s ^ 2 * ‖K u‖ ^ 2`. -/
theorem norm_sub_smul_sq_of_skew {K : F →ₗ[ℝ] F} (hK : ∀ u, ⟪K u, u⟫ = 0) (s : ℝ) (u : F) :
    ‖u - s • K u‖ ^ 2 = ‖u‖ ^ 2 + s ^ 2 * ‖K u‖ ^ 2 := by
  simpa [sub_eq_add_neg] using norm_add_smul_sq_of_skew hK (-s) u

/-- 6.4: for `K` skew, `u + s • K u` and `u - s • K u` have the same norm. -/
theorem norm_add_smul_eq_norm_sub_smul {K : F →ₗ[ℝ] F} (hK : ∀ u, ⟪K u, u⟫ = 0) (s : ℝ) (u : F) :
    ‖u + s • K u‖ = ‖u - s • K u‖ := by
  exact (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp
    ((norm_add_smul_sq_of_skew hK s u).trans (norm_sub_smul_sq_of_skew hK s u).symm)

/-! ### The Cayley step -/

/-- 6.4: the Cayley step `(1 + (h / 2) • K) (1 - (h / 2) • K)⁻¹` of a bounded operator `K`, which
is one step of the implicit midpoint method for `u' = K u`. It is `0` when `1 - (h / 2) • K` is not
invertible. -/
def cayleyStep (K : F →L[ℝ] F) (h : ℝ) : F →L[ℝ] F :=
  (1 + (h / 2) • K) * Ring.inverse (1 - (h / 2) • K)

/-- 6.4: the Cayley step takes `u - (h / 2) • K u` to `u + (h / 2) • K u`. -/
theorem cayleyStep_apply_sub {K : F →L[ℝ] F} {h : ℝ} (hu : IsUnit (1 - (h / 2) • K)) (u : F) :
    cayleyStep K h (u - (h / 2) • K u) = u + (h / 2) • K u := by
  have h₁ : cayleyStep K h * (1 - (h / 2) • K) = 1 + (h / 2) • K := by
    rw [cayleyStep, mul_assoc, Ring.inverse_mul_cancel _ hu, mul_one]
  exact congrArg (fun T : F →L[ℝ] F ↦ T u) h₁

/-- If `1 - (h / 2) • K` is invertible, every vector is `u - (h / 2) • K u` for some `u`. -/
theorem exists_sub_half_smul_eq {K : F →L[ℝ] F} {h : ℝ} (hu : IsUnit (1 - (h / 2) • K)) (y : F) :
    ∃ u, u - (h / 2) • K u = y :=
  ⟨Ring.inverse (1 - (h / 2) • K) y,
    congrArg (fun T : F →L[ℝ] F ↦ T y) (Ring.mul_inverse_cancel _ hu)⟩

/-- 6.4: `z = cayleyStep K h y` is the only solution of the implicit midpoint equation
`z = y + h • K ((1 / 2) • (y + z))`. -/
theorem eq_cayleyStep_iff {K : F →L[ℝ] F} {h : ℝ} (hu : IsUnit (1 - (h / 2) • K)) {y z : F} :
    z = cayleyStep K h y ↔ z = y + h • K ((1 / 2 : ℝ) • (y + z)) := by
  constructor
  · rintro rfl
    obtain ⟨u, rfl⟩ := exists_sub_half_smul_eq hu y
    have hmid : (1 / 2 : ℝ) • (u - (h / 2) • K u + (u + (h / 2) • K u)) = u := by module
    rw [cayleyStep_apply_sub hu, hmid]
    module
  · intro hz
    set w := (1 / 2 : ℝ) • (y + z) with hw
    have hy : w - (h / 2) • K w = y := by
      have : h • K w = z - y := by rw [hz]; abel
      rw [div_eq_inv_mul, mul_smul, this, hw]
      module
    have hz' : w + (h / 2) • K w = z := by
      have : h • K w = z - y := by rw [hz]; abel
      rw [div_eq_inv_mul, mul_smul, this, hw]
      module
    rw [← hy, cayleyStep_apply_sub hu, hz']

/-- 6.4: where `1 - (h / 2) • K` is invertible, `implicitMidpoint` has exactly one stage vector for
the field `K`. -/
theorem existsUnique_isStage_implicitMidpoint {K : F →L[ℝ] F} {h : ℝ}
    (hu : IsUnit (1 - (h / 2) • K)) (t : ℝ) (y : F) :
    ∃! k, implicitMidpoint.IsStage (fun _ ↦ K) t y h k := by
  have key (k : Fin 1 → F) : implicitMidpoint.IsStage (fun _ ↦ K) t y h k ↔
      k 0 - (h / 2) • K (k 0) = K y := by
    simp only [ButcherTableau.IsStage, implicitMidpoint, Fin.forall_fin_one,
      Finset.univ_unique, Fin.default_eq_zero, Finset.sum_singleton, Matrix.of_apply,
      Matrix.cons_val_fin_one, map_add, map_smul, smul_smul]
    rw [sub_eq_iff_eq_add, show h * (1 / 2) = h / 2 by ring]
  obtain ⟨x, hx⟩ := exists_sub_half_smul_eq hu (K y)
  refine ⟨fun _ ↦ x, (key _).mpr hx, fun k hk ↦ funext fun i ↦ ?_⟩
  have hinj {a b : F} (hab : a - (h / 2) • K a = b - (h / 2) • K b) : a = b := by
    have hinv (x : F) : Ring.inverse (1 - (h / 2) • K) (x - (h / 2) • K x) = x :=
      congrArg (fun T : F →L[ℝ] F ↦ T x) (Ring.inverse_mul_cancel _ hu)
    rw [← hinv a, hab, hinv b]
  rw [Subsingleton.elim i 0]
  exact hinj (((key k).mp hk).trans hx.symm)

/-- 6.4: the Cayley step is the step of the method `implicitMidpoint` for the field `K`. -/
theorem add_smul_increment_implicitMidpoint {K : F →L[ℝ] F} {h : ℝ}
    (hu : IsUnit (1 - (h / 2) • K)) (t : ℝ) (y : F) :
    y + h • implicitMidpoint.increment (fun _ ↦ K) t y h = cayleyStep K h y := by
  have hex := existsUnique_isStage_implicitMidpoint hu t y
  have hk : implicitMidpoint.IsStage (fun _ ↦ K) t y h
      (implicitMidpoint.stages (fun _ ↦ K) t y h) := by
    rw [ButcherTableau.stages, dite_eq_left hex]
    exact hex.choose_spec.1
  rw [eq_cayleyStep_iff hu]
  have h₀ := hk 0
  simp only [implicitMidpoint, Finset.univ_unique, Fin.default_eq_zero, Finset.sum_singleton,
    Matrix.of_apply, Matrix.cons_val_fin_one] at h₀
  simp only [ButcherTableau.increment, implicitMidpoint, Finset.univ_unique, Fin.default_eq_zero,
    Finset.sum_singleton, Matrix.cons_val_fin_one, one_smul]
  congr 2
  convert h₀ using 2
  module

section Complete

variable [CompleteSpace F] {G K : F →L[ℝ] F} {m M h : ℝ}

/-- An operator `T` with `m * ‖u‖ ^ 2 ≤ ⟪T u, u⟫` for some `m > 0` is invertible (Lax–Milgram). -/
theorem isUnit_of_forall_mul_sq_le_inner {T : F →L[ℝ] F} (hm : 0 < m)
    (hT : ∀ u, m * ‖u‖ ^ 2 ≤ ⟪T u, u⟫) : IsUnit T := by
  have hB : IsCoercive ((innerSL ℝ).comp T : F →L[ℝ] F →L[ℝ] ℝ) :=
    ⟨m, hm, fun u ↦ by simpa [mul_assoc, sq] using hT u⟩
  have : (hB.continuousLinearEquivOfBilin : F →L[ℝ] F) = T := by
    ext u
    exact ext_inner_right ℝ fun w ↦ by simp
  rw [← this]
  exact (ContinuousLinearEquiv.toUnit hB.continuousLinearEquivOfBilin).isUnit

/-- 6.4: **solvability without a step-size restriction.** -/
theorem isUnit_one_sub_half_smul (hm : 0 < m) (hlow : ∀ u, m * ‖u‖ ^ 2 ≤ ⟪G u, u⟫)
    (hK : ∀ u, h * ⟪G (K u), u⟫ ≤ 0) : IsUnit (1 - (h / 2) • K) := by
  have h₁ : IsUnit (G * (1 - (h / 2) • K)) := by
    refine isUnit_of_forall_mul_sq_le_inner hm fun u ↦ (hlow u).trans ?_
    have h₂ : (G * (1 - (h / 2) • K)) u = G u - (h / 2) • G (K u) := by
      change G (u - (h / 2) • K u) = _
      rw [map_sub, map_smul]
    rw [h₂, inner_sub_left, real_inner_smul_left]
    linarith [hK u]
  exact ((isUnit_of_forall_mul_sq_le_inner hm hlow).mul_left_iff).mp h₁

/-- 6.4: the Cayley step does not increase the energy. -/
theorem inner_cayleyStep_le (hG : (G : F →ₗ[ℝ] F).IsSymmetric) (hm : 0 < m)
    (hlow : ∀ u, m * ‖u‖ ^ 2 ≤ ⟪G u, u⟫) (hK : ∀ u, h * ⟪G (K u), u⟫ ≤ 0) (y : F) :
    ⟪G (cayleyStep K h y), cayleyStep K h y⟫ ≤ ⟪G y, y⟫ := by
  have hu := isUnit_one_sub_half_smul hm hlow hK
  obtain ⟨u, rfl⟩ := exists_sub_half_smul_eq hu y
  rw [cayleyStep_apply_sub hu]
  have := inner_add_smul_sub_inner_sub_smul hG (K : F →ₗ[ℝ] F) (h / 2) u
  simp only [ContinuousLinearMap.coe_coe] at this
  linarith [hK u]

/-- 6.4: **the bound uniform in the number of steps.** -/
theorem norm_cayleyStep_pow_apply_le (hG : (G : F →ₗ[ℝ] F).IsSymmetric) (hm : 0 < m)
    (hlow : ∀ u, m * ‖u‖ ^ 2 ≤ ⟪G u, u⟫) (hup : ∀ u, ⟪G u, u⟫ ≤ M * ‖u‖ ^ 2)
    (hK : ∀ u, h * ⟪G (K u), u⟫ ≤ 0) (n : ℕ) (y : F) :
    ‖(cayleyStep K h ^ n) y‖ ≤ √(M / m) * ‖y‖ := by
  refine norm_le_sqrt_div_mul_norm (G := (G : F →ₗ[ℝ] F)) hm hlow hup ?_
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ']
    exact (inner_cayleyStep_le hG hm hlow hK _).trans ih

/-- 6.4: **the Cayley step of a skew-adjoint operator is orthogonal**, for every real `h`. -/
theorem cayleyStep_mem_unitary (hK : K ∈ skewAdjoint (F →L[ℝ] F)) (h : ℝ) :
    cayleyStep K h ∈ unitary (F →L[ℝ] F) := by
  have hK₀ (u : F) : ⟪K u, u⟫ = 0 := by
    have h₁ : ⟪u, star K u⟫ = ⟪K u, u⟫ := ContinuousLinearMap.adjoint_inner_right K u u
    rw [skewAdjoint.mem_iff.mp hK, neg_apply, inner_neg_right, real_inner_comm] at h₁
    linarith
  have hunit (s : ℝ) : IsUnit (1 - (s / 2) • K) :=
    isUnit_one_sub_half_smul (G := 1) one_pos (fun u ↦ by simp) (fun u ↦ by simp [hK₀])
  have hR : IsUnit (cayleyStep K h) := by
    refine IsUnit.mul ?_ (hunit h).ringInverse
    simpa [neg_div, sub_eq_add_neg] using hunit (-h)
  have hstar : star (cayleyStep K h) * cayleyStep K h = 1 := by
    refine (ContinuousLinearMap.norm_map_iff_adjoint_comp_self _).mp fun y ↦ ?_
    obtain ⟨u, rfl⟩ := exists_sub_half_smul_eq (hunit h) y
    rw [cayleyStep_apply_sub (hunit h)]
    exact norm_add_smul_eq_norm_sub_smul (K := (K : F →ₗ[ℝ] F)) hK₀ (h / 2) u
  obtain ⟨R, hR⟩ := hR
  rw [← hR] at hstar ⊢
  exact Unitary.mem_iff.mpr
    ⟨hstar, by rw [Units.eq_inv_of_mul_eq_one_right hstar, Units.mul_inv]⟩

end Complete

/-! ### Finite dimension -/

/-- 6.4: in finite dimension every linear map is bounded, so a linear map that is skew for the inner
product has a linear isometry as its Cayley step, for every real `s`. -/
theorem exists_linearIsometryEquiv_of_skew [FiniteDimensional ℝ F] {K : F →ₗ[ℝ] F}
    (hK : ∀ u, ⟪K u, u⟫ = 0) (s : ℝ) :
    ∃ R : F ≃ₗᵢ[ℝ] F, ∀ u, R (u - s • K u) = u + s • K u := by
  have hinj : Function.Injective (LinearMap.id - s • K : F →ₗ[ℝ] F) :=
    injective_id_sub_smul (G := .id) one_pos (fun u ↦ by simp) (fun u ↦ by simp [hK])
  let P : F ≃ₗ[ℝ] F := LinearEquiv.ofInjectiveEndo _ hinj
  have hP (u : F) : P u = u - s • K u := rfl
  let R : F →ₗᵢ[ℝ] F := ⟨(LinearMap.id + s • K) ∘ₗ P.symm, fun y ↦ by
    obtain ⟨u, rfl⟩ := P.surjective y
    rw [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, P.symm_apply_apply, hP]
    exact norm_add_smul_eq_norm_sub_smul hK s u⟩
  refine ⟨R.toLinearIsometryEquiv rfl, fun u ↦ ?_⟩
  change (LinearMap.id + s • K : F →ₗ[ℝ] F) (P.symm (u - s • K u)) = _
  rw [← hP, P.symm_apply_apply]
  rfl

end TauCetiRoadmap.OneStepMethodsForODEs
