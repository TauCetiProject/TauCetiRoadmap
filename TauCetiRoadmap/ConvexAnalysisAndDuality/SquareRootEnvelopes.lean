module

public import Mathlib
public import TauCeti.Analysis.Convex.Conjugate

/-!
# Square roots of concave quadratics (§4.7)

This file is not the roadmap and is not exhaustive: the roadmap is `README.md`. It gives suggested
forms for the targets of 4.7, with their proofs from Mathlib and Tau Ceti. Throughout, `H` is a
real inner product space, not assumed complete, and `D x = c + 2⟪g, x⟫ - b‖x‖²` with `b > 0`.

* `sq_sqrt_add_inner_sub`: the exact gap between `√(D x)` and its supporting affine function.
* `isMinOn_inner_sub_sqrt` and `inner_sub_sqrt_lt`: `x ↦ ⟪a, x⟫ - √(D x)` has the unique minimizer
  `sqrtEnvelopeArgmin a b g c` on `{D ≥ 0}`, with the value of `inner_sub_sqrt_argmin`.
* `fenchelConjugate_neg_sqrt_quadratic` and `fenchelConjugate_neg_sqrt_sq_sub`: the conjugate of
  `-√D`, and of the lower hemisphere `-√(r² - ‖x‖²)`, which is `r √(1 + ‖y‖²)`.
* `forall_neg_sqrt_le_iff`: the optimality condition at `0` on a star-convex set.
* `sqrtEnvelopeArgmin_pos_iff` and `sub_sqrt_lt_of_nonneg`: on the line, the sharp threshold for a
  positive minimizer, and the unique minimizer on `x ≥ 0`.

The one-dimensional statements are due to Richard J. Reyes, `DispersionMinimum.lean` (repository
math, revision b59519cbaa8936bee3f3184973503e2cf151aff9); see §4.7 of `README.md`.
-/

@[expose] public section

noncomputable section

open Set TauCeti
open scoped RealInnerProductSpace

namespace TauCetiRoadmap.ConvexAnalysisAndDuality

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] {a g x y : H} {b c : ℝ}

/-- The set where a concave quadratic is nonnegative is a closed ball. -/
theorem quadratic_nonneg_iff (hb : 0 < b) :
    0 ≤ c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2 ↔ ‖b • x - g‖ ^ 2 ≤ ‖g‖ ^ 2 + b * c := by
  have : ‖b • x - g‖ ^ 2 = ‖g‖ ^ 2 + b * c - b * (c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2) := by
    rw [norm_sub_sq_real, norm_smul, real_inner_smul_left, real_inner_comm, mul_pow,
      Real.norm_eq_abs, sq_abs]
    ring
  rw [this, sub_le_self_iff, mul_nonneg_iff_of_pos_left hb]

/-- **The gap identity.** At a point `y` with `√(D y) • a = g - b • y`, the square of the
supporting affine function exceeds `D` by a positive definite quadratic form. -/
theorem sq_sqrt_add_inner_sub (hx : 0 ≤ c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2)
    (hy : 0 ≤ c + 2 * ⟪g, y⟫ - b * ‖y‖ ^ 2)
    (hs : √(c + 2 * ⟪g, y⟫ - b * ‖y‖ ^ 2) • a = g - b • y) :
    (√(c + 2 * ⟪g, y⟫ - b * ‖y‖ ^ 2) + ⟪a, x - y⟫) ^ 2 -
        √(c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2) ^ 2 = ⟪a, x - y⟫ ^ 2 + b * ‖x - y‖ ^ 2 := by
  have h := congrArg (fun v ↦ ⟪v, x - y⟫) hs
  simp only [real_inner_smul_left, inner_sub_left, inner_sub_right g, inner_sub_right y,
    real_inner_self_eq_norm_sq] at h
  rw [add_sq, Real.sq_sqrt hx, Real.sq_sqrt hy, norm_sub_sq_real, real_inner_comm y x]
  linear_combination 2 * h

/-- A nonnegative supporting affine function gives a strict minimum. -/
theorem inner_sub_sqrt_lt_of_supporting (hb : 0 < b) (hx : 0 ≤ c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2)
    (hy : 0 ≤ c + 2 * ⟪g, y⟫ - b * ‖y‖ ^ 2)
    (hs : √(c + 2 * ⟪g, y⟫ - b * ‖y‖ ^ 2) • a = g - b • y)
    (ht : 0 ≤ √(c + 2 * ⟪g, y⟫ - b * ‖y‖ ^ 2) + ⟪a, x - y⟫) (hne : x ≠ y) :
    ⟪a, y⟫ - √(c + 2 * ⟪g, y⟫ - b * ‖y‖ ^ 2) < ⟪a, x⟫ - √(c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2) := by
  have hp : 0 < ⟪a, x - y⟫ ^ 2 + b * ‖x - y‖ ^ 2 :=
    add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos hb (pow_pos (norm_sub_pos_iff.2 hne) 2))
  rw [← sq_sqrt_add_inner_sub hx hy hs] at hp
  have := lt_of_pow_lt_pow_left₀ 2 ht (sub_pos.1 hp)
  rw [inner_sub_right] at this
  linarith

/-- The minimizer of `x ↦ ⟪a, x⟫ - √(c + 2⟪g, x⟫ - b‖x‖²)`. -/
def sqrtEnvelopeArgmin (a : H) (b : ℝ) (g : H) (c : ℝ) : H :=
  b⁻¹ • (g - √((‖g‖ ^ 2 + b * c) / (‖a‖ ^ 2 + b)) • a)

/-- The value of the quadratic at the minimizer. -/
theorem quadratic_argmin (hb : 0 < b) (hc : 0 ≤ ‖g‖ ^ 2 + b * c) :
    c + 2 * ⟪g, sqrtEnvelopeArgmin a b g c⟫ - b * ‖sqrtEnvelopeArgmin a b g c‖ ^ 2 =
      (‖g‖ ^ 2 + b * c) / (‖a‖ ^ 2 + b) := by
  have hA : 0 < ‖a‖ ^ 2 + b := by positivity
  set ρ := √((‖g‖ ^ 2 + b * c) / (‖a‖ ^ 2 + b)) with hρ
  have hρ2 : ρ ^ 2 * (‖a‖ ^ 2 + b) = ‖g‖ ^ 2 + b * c := by
    rw [hρ, Real.sq_sqrt (by positivity), div_mul_cancel₀ _ hA.ne']
  rw [← Real.sq_sqrt (show 0 ≤ (‖g‖ ^ 2 + b * c) / (‖a‖ ^ 2 + b) by positivity), ← hρ,
    sqrtEnvelopeArgmin, ← hρ, real_inner_smul_right, inner_sub_right, real_inner_smul_right,
    real_inner_self_eq_norm_sq, norm_smul, mul_pow, norm_sub_sq_real, real_inner_smul_right,
    norm_smul, mul_pow, Real.norm_eq_abs, Real.norm_eq_abs, sq_abs, sq_abs]
  field_simp
  linear_combination -hρ2

/-- The stationarity equation at the minimizer. -/
theorem sqrt_smul_eq_argmin (hb : 0 < b) (hc : 0 ≤ ‖g‖ ^ 2 + b * c) :
    √(c + 2 * ⟪g, sqrtEnvelopeArgmin a b g c⟫ - b * ‖sqrtEnvelopeArgmin a b g c‖ ^ 2) • a =
      g - b • sqrtEnvelopeArgmin a b g c := by
  rw [quadratic_argmin hb hc, sqrtEnvelopeArgmin, smul_inv_smul₀ hb.ne', sub_sub_cancel]

/-- The supporting affine function at the minimizer, in closed form. -/
theorem mul_sqrt_add_inner_argmin (hb : 0 < b) (hc : 0 ≤ ‖g‖ ^ 2 + b * c) (x : H) :
    b * (√(c + 2 * ⟪g, sqrtEnvelopeArgmin a b g c⟫ - b * ‖sqrtEnvelopeArgmin a b g c‖ ^ 2) +
        ⟪a, x - sqrtEnvelopeArgmin a b g c⟫) =
      √((‖a‖ ^ 2 + b) * (‖g‖ ^ 2 + b * c)) + ⟪a, b • x - g⟫ := by
  have hA : 0 < ‖a‖ ^ 2 + b := by positivity
  have hs : √((‖a‖ ^ 2 + b) * (‖g‖ ^ 2 + b * c)) =
      (‖a‖ ^ 2 + b) * √((‖g‖ ^ 2 + b * c) / (‖a‖ ^ 2 + b)) := by
    rw [show (‖a‖ ^ 2 + b) * (‖g‖ ^ 2 + b * c) =
      (‖a‖ ^ 2 + b) ^ 2 * ((‖g‖ ^ 2 + b * c) / (‖a‖ ^ 2 + b)) by field_simp,
      Real.sqrt_mul (by positivity), Real.sqrt_sq hA.le]
  rw [quadratic_argmin hb hc, hs, sqrtEnvelopeArgmin, inner_sub_right, inner_sub_right,
    real_inner_smul_right, real_inner_smul_right, inner_sub_right, real_inner_smul_right,
    real_inner_self_eq_norm_sq]
  field_simp
  ring

/-- The supporting affine function at the minimizer is nonnegative on `{D ≥ 0}`. -/
theorem supporting_nonneg (hb : 0 < b) (hx : 0 ≤ c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2) :
    0 ≤ √(c + 2 * ⟪g, sqrtEnvelopeArgmin a b g c⟫ - b * ‖sqrtEnvelopeArgmin a b g c‖ ^ 2) +
      ⟪a, x - sqrtEnvelopeArgmin a b g c⟫ := by
  have hx' := (quadratic_nonneg_iff hb).1 hx
  have hc : 0 ≤ ‖g‖ ^ 2 + b * c := (sq_nonneg _).trans hx'
  refine (mul_nonneg_iff_of_pos_left hb).1 ?_
  rw [mul_sqrt_add_inner_argmin hb hc]
  have h₁ : ‖a‖ * ‖b • x - g‖ ≤ √((‖a‖ ^ 2 + b) * (‖g‖ ^ 2 + b * c)) := by
    refine Real.le_sqrt_of_sq_le ?_
    rw [mul_pow]
    exact mul_le_mul (by linarith) hx' (sq_nonneg _) (by positivity)
  linarith [(abs_le.1 (abs_real_inner_le_norm a (b • x - g))).1]

/-- If the ball `{D ≥ 0}` has positive radius, the supporting affine function is positive on it. -/
theorem supporting_pos (hb : 0 < b) (hc : 0 < ‖g‖ ^ 2 + b * c)
    (hx : 0 ≤ c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2) :
    0 < √(c + 2 * ⟪g, sqrtEnvelopeArgmin a b g c⟫ - b * ‖sqrtEnvelopeArgmin a b g c‖ ^ 2) +
      ⟪a, x - sqrtEnvelopeArgmin a b g c⟫ := by
  have hx' := (quadratic_nonneg_iff hb).1 hx
  refine (mul_pos_iff_of_pos_left hb).1 ?_
  rw [mul_sqrt_add_inner_argmin hb hc.le]
  have h₁ : ‖a‖ * ‖b • x - g‖ < √((‖a‖ ^ 2 + b) * (‖g‖ ^ 2 + b * c)) := by
    refine Real.lt_sqrt_of_sq_lt ?_
    rw [mul_pow]
    exact (mul_le_mul_of_nonneg_left hx' (sq_nonneg _)).trans_lt
      (mul_lt_mul_of_pos_right (by linarith) hc)
  linarith [(abs_le.1 (abs_real_inner_le_norm a (b • x - g))).1]

/-- **Uniqueness of the minimizer** on the whole set `{D ≥ 0}`. -/
theorem inner_sub_sqrt_lt (hb : 0 < b) (hx : 0 ≤ c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2)
    (hne : x ≠ sqrtEnvelopeArgmin a b g c) :
    ⟪a, sqrtEnvelopeArgmin a b g c⟫ -
        √(c + 2 * ⟪g, sqrtEnvelopeArgmin a b g c⟫ - b * ‖sqrtEnvelopeArgmin a b g c‖ ^ 2) <
      ⟪a, x⟫ - √(c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2) := by
  have hc : 0 ≤ ‖g‖ ^ 2 + b * c := (sq_nonneg _).trans ((quadratic_nonneg_iff hb).1 hx)
  refine inner_sub_sqrt_lt_of_supporting hb hx ?_ (sqrt_smul_eq_argmin hb hc)
    (supporting_nonneg hb hx) hne
  rw [quadratic_argmin hb hc]
  positivity

/-- **The minimizer** of `x ↦ ⟪a, x⟫ - √(D x)` on `{D ≥ 0}`. -/
theorem isMinOn_inner_sub_sqrt (hb : 0 < b) :
    IsMinOn (fun x : H ↦ ⟪a, x⟫ - √(c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2))
      {x | 0 ≤ c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2} (sqrtEnvelopeArgmin a b g c) := by
  intro x hx
  by_cases hne : x = sqrtEnvelopeArgmin a b g c
  · exact hne ▸ le_rfl
  · exact (inner_sub_sqrt_lt hb hx hne).le

/-- **The minimum value.** -/
theorem inner_sub_sqrt_argmin (hb : 0 < b) (hc : 0 ≤ ‖g‖ ^ 2 + b * c) :
    ⟪a, sqrtEnvelopeArgmin a b g c⟫ -
        √(c + 2 * ⟪g, sqrtEnvelopeArgmin a b g c⟫ - b * ‖sqrtEnvelopeArgmin a b g c‖ ^ 2) =
      (⟪a, g⟫ - √((‖a‖ ^ 2 + b) * (‖g‖ ^ 2 + b * c))) / b := by
  have hA : 0 < ‖a‖ ^ 2 + b := by positivity
  have hs : √((‖a‖ ^ 2 + b) * (‖g‖ ^ 2 + b * c)) =
      (‖a‖ ^ 2 + b) * √((‖g‖ ^ 2 + b * c) / (‖a‖ ^ 2 + b)) := by
    rw [show (‖a‖ ^ 2 + b) * (‖g‖ ^ 2 + b * c) =
      (‖a‖ ^ 2 + b) ^ 2 * ((‖g‖ ^ 2 + b * c) / (‖a‖ ^ 2 + b)) by field_simp,
      Real.sqrt_mul (by positivity), Real.sqrt_sq hA.le]
  rw [quadratic_argmin hb hc, hs, sqrtEnvelopeArgmin, real_inner_smul_right, inner_sub_right,
    real_inner_smul_right, real_inner_self_eq_norm_sq]
  field_simp
  ring

/-! ## Conjugates -/

open Classical in
/-- **The conjugate of the square root of a concave quadratic.** -/
theorem fenchelConjugate_neg_sqrt_quadratic (hb : 0 < b) (hc : 0 ≤ ‖g‖ ^ 2 + b * c) (y : H) :
    fenchelConjugate (innerₗ H)
        (fun x : H ↦ if 0 ≤ c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2 then
          ((-√(c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2) : ℝ) : EReal) else ⊤) y =
      (((⟪g, y⟫ + √((‖y‖ ^ 2 + b) * (‖g‖ ^ 2 + b * c))) / b : ℝ) : EReal) := by
  have hval := inner_sub_sqrt_argmin (a := -y) hb hc
  rw [inner_neg_left, inner_neg_left, norm_neg, real_inner_comm g y] at hval
  set z := sqrtEnvelopeArgmin (-y) b g c with hz
  have hzD : 0 ≤ c + 2 * ⟪g, z⟫ - b * ‖z‖ ^ 2 := by
    rw [hz, quadratic_argmin hb hc]
    positivity
  have hv : (⟪g, y⟫ + √((‖y‖ ^ 2 + b) * (‖g‖ ^ 2 + b * c))) / b =
      ⟪z, y⟫ - -√(c + 2 * ⟪g, z⟫ - b * ‖z‖ ^ 2) := by
    rw [real_inner_comm y z]
    have : (⟪g, y⟫ + √((‖y‖ ^ 2 + b) * (‖g‖ ^ 2 + b * c))) / b =
      -((-⟪g, y⟫ - √((‖y‖ ^ 2 + b) * (‖g‖ ^ 2 + b * c))) / b) := by ring
    rw [this, ← hval]
    ring
  refine le_antisymm (fenchelConjugate_le _ fun x ↦ ?_) ?_
  · by_cases hx : 0 ≤ c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2
    · have := isMinOn_inner_sub_sqrt (a := -y) hb hx
      simp only [mem_ofPred_eq, inner_neg_left] at this
      rw [ite_eq_left hx, innerₗ_apply_apply, ← EReal.coe_sub, EReal.coe_le_coe_iff, hv,
        real_inner_comm y x, real_inner_comm y z]
      linarith
    · rw [ite_eq_right hx, EReal.sub_top]
      exact bot_le
  · refine le_trans (le_of_eq ?_) (sub_le_fenchelConjugate (innerₗ H) _ z y)
    rw [ite_eq_left hzD, innerₗ_apply_apply, ← EReal.coe_sub, ← hv]

open Classical in
/-- **The conjugate of the lower hemisphere** of radius `r ≥ 0`. -/
theorem fenchelConjugate_neg_sqrt_sq_sub {r : ℝ} (hr : 0 ≤ r) (y : H) :
    fenchelConjugate (innerₗ H)
        (fun x : H ↦ if ‖x‖ ≤ r then ((-√(r ^ 2 - ‖x‖ ^ 2) : ℝ) : EReal) else ⊤) y =
      ((r * √(1 + ‖y‖ ^ 2) : ℝ) : EReal) := by
  have h := fenchelConjugate_neg_sqrt_quadratic (g := (0 : H)) (c := r ^ 2) one_pos
    (by positivity) y
  have hiff (x : H) : ‖x‖ ≤ r ↔ 0 ≤ r ^ 2 - ‖x‖ ^ 2 := by
    rw [sub_nonneg, sq_le_sq₀ (norm_nonneg x) hr]
  simp only [inner_zero_left, mul_zero, add_zero, one_mul, norm_zero, ne_eq, OfNat.ofNat_ne_zero,
    not_false_eq_true, zero_pow, zero_add, div_one] at h
  simp only [hiff, h]
  rw [Real.sqrt_mul (by positivity), Real.sqrt_sq hr, mul_comm, add_comm (‖y‖ ^ 2)]

/-! ## The minimum at the origin -/

/-- If the directional derivative at `0` in the direction `x` is nonnegative, the value at `x`
exceeds the value at `0` strictly. -/
theorem neg_sqrt_lt_of_inner_le (hb : 0 < b) (hc : 0 < c)
    (hx : 0 ≤ c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2) (h : ⟪g, x⟫ ≤ √c * ⟪a, x⟫) (hne : x ≠ 0) :
    -√c < ⟪a, x⟫ - √(c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2) := by
  have hs : 0 < √c := Real.sqrt_pos.2 hc
  have hs2 : √c ^ 2 = c := Real.sq_sqrt hc.le
  have hxn : 0 < b * ‖x‖ ^ 2 := mul_pos hb (pow_pos (norm_pos_iff.2 hne) 2)
  have ht : 0 < √c + ⟪a, x⟫ := by
    refine (mul_pos_iff_of_pos_left hs).1 ?_
    nlinarith
  have : √(c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2) < √c + ⟪a, x⟫ := by
    rw [Real.sqrt_lt' ht]
    nlinarith [sq_nonneg ⟪a, x⟫]
  linarith

/-- **The optimality condition at the origin.** On a set `C` that is star-convex about `0`, the
function `x ↦ ⟪a, x⟫ - √(D x)` is least at `0` exactly when `√c • a - g` is nonnegative on `C`. -/
theorem forall_neg_sqrt_le_iff {C : Set H} (hC : StarConvex ℝ 0 C) (hb : 0 < b) (hc : 0 < c) :
    (∀ x ∈ C, 0 ≤ c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2 →
        -√c ≤ ⟪a, x⟫ - √(c + 2 * ⟪g, x⟫ - b * ‖x‖ ^ 2)) ↔
      ∀ x ∈ C, 0 ≤ ⟪√c • a - g, x⟫ := by
  have hs : 0 < √c := Real.sqrt_pos.2 hc
  have hs2 : √c ^ 2 = c := Real.sq_sqrt hc.le
  have hin (x : H) : 0 ≤ ⟪√c • a - g, x⟫ ↔ ⟪g, x⟫ ≤ √c * ⟪a, x⟫ := by
    rw [inner_sub_left, real_inner_smul_left, sub_nonneg]
  simp only [hin]
  constructor
  · intro h x hx
    by_contra! hlt
    set δ := ⟪g, x⟫ - √c * ⟪a, x⟫ with hδ
    have hδ0 : 0 < δ := sub_pos.2 hlt
    set K := 1 + |⟪a, x⟫| * √c + 2 * |⟪g, x⟫| + ⟪a, x⟫ ^ 2 + b * ‖x‖ ^ 2 with hK
    have hK0 : 1 ≤ K := by
      have : 0 ≤ |⟪a, x⟫| * √c + 2 * |⟪g, x⟫| + ⟪a, x⟫ ^ 2 + b * ‖x‖ ^ 2 := by positivity
      linarith
    set t := min 1 (min c δ / K) with ht
    have hm : 0 < min c δ := lt_min hc hδ0
    have ht0 : 0 < t := lt_min one_pos (by positivity)
    have ht1 : t ≤ 1 := min_le_left _ _
    have htK : t * K ≤ min c δ := by
      rw [← le_div_iff₀ (by linarith)]
      exact min_le_right _ _
    have hq : 0 ≤ ⟪a, x⟫ ^ 2 + b * ‖x‖ ^ 2 := by positivity
    have hKq : ⟪a, x⟫ ^ 2 + b * ‖x‖ ^ 2 ≤ K := by
      have : 0 ≤ |⟪a, x⟫| * √c + 2 * |⟪g, x⟫| := by positivity
      linarith
    have hKg : 2 * |⟪g, x⟫| + b * ‖x‖ ^ 2 ≤ K := by
      have : 0 ≤ |⟪a, x⟫| * √c + ⟪a, x⟫ ^ 2 := by positivity
      linarith
    have hD : 0 ≤ c + 2 * ⟪g, t • x⟫ - b * ‖t • x‖ ^ 2 := by
      rw [real_inner_smul_right, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs]
      have h₁ : t * (2 * |⟪g, x⟫| + b * ‖x‖ ^ 2) ≤ c :=
        ((mul_le_mul_of_nonneg_left hKg ht0.le).trans htK).trans (min_le_left _ _)
      have h₂ := mul_le_mul_of_nonneg_left (neg_abs_le ⟪g, x⟫) ht0.le
      have h₃ : t ^ 2 * (b * ‖x‖ ^ 2) ≤ t * (b * ‖x‖ ^ 2) :=
        mul_le_mul_of_nonneg_right (by nlinarith) (by positivity)
      nlinarith
    have hmem : t • x ∈ C := by
      simpa using hC hx (sub_nonneg.2 ht1) ht0.le (by ring)
    have hle := h _ hmem hD
    have hsq := Real.sq_sqrt hD
    have hr0 := Real.sqrt_nonneg (c + 2 * ⟪g, t • x⟫ - b * ‖t • x‖ ^ 2)
    set ρ := √(c + 2 * ⟪g, t • x⟫ - b * ‖t • x‖ ^ 2)
    rw [real_inner_smul_right, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs] at hsq
    rw [real_inner_smul_right] at hle
    have h₄ : ρ ^ 2 ≤ (√c + t * ⟪a, x⟫) ^ 2 := pow_le_pow_left₀ hr0 (by linarith) 2
    have h₅ : t * (⟪a, x⟫ ^ 2 + b * ‖x‖ ^ 2) ≤ δ :=
      ((mul_le_mul_of_nonneg_left hKq ht0.le).trans htK).trans (min_le_right _ _)
    have h₆ : 0 ≤ t * (t * (⟪a, x⟫ ^ 2 + b * ‖x‖ ^ 2) - 2 * δ) := by
      rw [hδ]
      nlinarith
    exact absurd ((mul_nonneg_iff_of_pos_left ht0).1 h₆) (by linarith)
  · intro h x hx hxD
    rcases eq_or_ne x 0 with rfl | hne
    · simp
    · exact (neg_sqrt_lt_of_inner_le hb hc hxD (h x hx) hne).le

/-! ## The line -/

/-- **The sharp threshold.** On the line, for `c ≥ 0`, the minimizer is positive exactly when
`a √c < g`. -/
theorem sqrtEnvelopeArgmin_pos_iff {a b g c : ℝ} (hb : 0 < b) (hc : 0 ≤ c) :
    0 < sqrtEnvelopeArgmin a b g c ↔ a * √c < g := by
  have hA : 0 < a ^ 2 + b := by positivity
  simp only [sqrtEnvelopeArgmin, Real.norm_eq_abs, sq_abs, smul_eq_mul]
  rw [mul_pos_iff_of_pos_left (inv_pos.2 hb), sub_pos]
  set ρ := √((g ^ 2 + b * c) / (a ^ 2 + b)) with hρ
  have hρ0 : 0 ≤ ρ := Real.sqrt_nonneg _
  have hs0 := Real.sqrt_nonneg c
  have hs2 := Real.sq_sqrt hc
  set s := √c
  have hρ2 : ρ ^ 2 * (a ^ 2 + b) = g ^ 2 + b * c := by
    rw [hρ, Real.sq_sqrt (by positivity), div_mul_cancel₀ _ hA.ne']
  have key : (g ^ 2 - (ρ * a) ^ 2) * (a ^ 2 + b) = b * (g ^ 2 - (a * s) ^ 2) := by
    linear_combination -a ^ 2 * hρ2 + b * a ^ 2 * hs2
  have hsign : 0 < g ^ 2 - (ρ * a) ^ 2 ↔ 0 < g ^ 2 - (a * s) ^ 2 := by
    rw [← mul_pos_iff_of_pos_right hA, key, mul_pos_iff_of_pos_left hb]
  have hsign' : 0 < (ρ * a) ^ 2 - g ^ 2 ↔ 0 < (a * s) ^ 2 - g ^ 2 := by
    rw [← mul_pos_iff_of_pos_right hA, show ((ρ * a) ^ 2 - g ^ 2) * (a ^ 2 + b) =
      b * ((a * s) ^ 2 - g ^ 2) by linear_combination -key, mul_pos_iff_of_pos_left hb]
  rcases le_or_gt 0 a with ha | ha
  · have h₁ := mul_nonneg hρ0 ha
    have h₂ := mul_nonneg ha hs0
    rcases le_or_gt 0 g with hg | hg
    · rw [← sq_lt_sq₀ h₁ hg, ← sq_lt_sq₀ h₂ hg, ← sub_pos, hsign, sub_pos]
    · exact ⟨fun h ↦ by linarith, fun h ↦ by linarith⟩
  · have h₁ := mul_nonpos_of_nonneg_of_nonpos hρ0 ha.le
    have h₂ := mul_nonpos_of_nonpos_of_nonneg ha.le hs0
    rcases lt_or_ge 0 g with hg | hg
    · exact ⟨fun _ ↦ by linarith, fun _ ↦ by linarith⟩
    · have e₁ : ρ * a < g ↔ 0 < (ρ * a) ^ 2 - g ^ 2 := by
        rw [sub_pos, ← neg_sq g, ← neg_sq (ρ * a), sq_lt_sq₀ (by linarith) (by linarith),
          neg_lt_neg_iff]
      have e₂ : a * s < g ↔ 0 < (a * s) ^ 2 - g ^ 2 := by
        rw [sub_pos, ← neg_sq g, ← neg_sq (a * s), sq_lt_sq₀ (by linarith) (by linarith),
          neg_lt_neg_iff]
      rw [e₁, e₂, hsign']

/-- **The minimizer on the half-line.** For `c ≥ 0` the unique minimizer of
`x ↦ a x - √(c + 2 g x - b x²)` on `{x ≥ 0 : D x ≥ 0}` is the larger of `0` and the minimizer on
the line; it is `0` exactly when `g ≤ a √c`. -/
theorem sub_sqrt_lt_of_nonneg {a b g c x : ℝ} (hb : 0 < b) (hc : 0 ≤ c) (hx0 : 0 ≤ x)
    (hx : 0 ≤ c + 2 * (g * x) - b * x ^ 2) (hne : x ≠ max 0 (sqrtEnvelopeArgmin a b g c)) :
    a * max 0 (sqrtEnvelopeArgmin a b g c) -
        √(c + 2 * (g * max 0 (sqrtEnvelopeArgmin a b g c)) -
          b * max 0 (sqrtEnvelopeArgmin a b g c) ^ 2) <
      a * x - √(c + 2 * (g * x) - b * x ^ 2) := by
  have hin (u v : ℝ) : ⟪u, v⟫ = u * v := by rw [real_inner_comm]; rfl
  have habs (u : ℝ) : ‖u‖ ^ 2 = u ^ 2 := by rw [Real.norm_eq_abs, sq_abs]
  rcases lt_or_ge 0 (sqrtEnvelopeArgmin a b g c) with hpos | hneg
  · rw [max_eq_right hpos.le] at hne ⊢
    have := inner_sub_sqrt_lt (a := a) (g := g) (c := c) (x := x) hb (by rwa [hin, habs]) hne
    simpa only [hin, habs] using this
  · rw [max_eq_left hneg] at hne ⊢
    have hle : g ≤ a * √c := not_lt.1 fun h ↦ hneg.not_gt ((sqrtEnvelopeArgmin_pos_iff hb hc).2 h)
    have hxpos : 0 < x := lt_of_le_of_ne hx0 hne.symm
    rcases hc.eq_or_lt with rfl | hc'
    · rw [Real.sqrt_zero, mul_zero] at hle
      nlinarith [mul_pos hb (pow_pos hxpos 2), mul_nonneg hx0 (neg_nonneg.2 hle)]
    · have := neg_sqrt_lt_of_inner_le (a := a) (g := g) (x := x) hb hc'
        (by rwa [hin, habs]) (by rw [hin, hin]; nlinarith) hne
      simpa only [hin, habs, mul_zero, add_zero, zero_sub, sub_zero, ne_eq, OfNat.ofNat_ne_zero,
        not_false_eq_true, zero_pow] using this

end TauCetiRoadmap.ConvexAnalysisAndDuality
