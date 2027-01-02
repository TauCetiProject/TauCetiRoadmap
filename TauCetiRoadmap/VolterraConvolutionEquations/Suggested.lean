import Mathlib
import TauCeti.Analysis.Fourier.IntegrableUniqueness
import TauCeti.Analysis.LaplaceTransform.Decay
import TauCeti.Analysis.LaplaceTransform.Elementary
import TauCeti.Analysis.Convolution.Young
import TauCeti.MeasureTheory.Function.Lp.Translation

/-!
# Suggested statements: Volterra convolution equations

`README.md` is the definitive specification of this roadmap. This file gives suggested forms of its
definitions and of the headline theorems that carry a Lean name; it is not an exhaustive checklist,
and the targets that the README states without a Lean name are targets of the same standing. Among
these are the `L^p` bounds of §2.4, the poles of §3.1, the description of the remainder in §3.2, the
criterion for solutions without exponentials in §3.3, and the rates of §4.2.

The equation is `x(t) = f(t) + ∫₀ᵗ k(t - s) x(s) ds` for `t ≥ 0`, with a kernel `k` in a complex
Banach algebra `A` and with `f` and `x` in a Banach space `E` on which `A` acts.
-/

open MeasureTheory Set Filter Topology Asymptotics

namespace TauCetiRoadmap.VolterraConvolutionEquations

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]
  [Module A E] [IsBoundedSMul A E] [IsScalarTower ℂ A E]

/-! ## Layer 1: the resolvent -/

/-! ### 1.1 The resolvent of a kernel -/

#check @MeasureTheory.convolution_assoc
#check @MeasureTheory.posConvolution
#check @MeasureTheory.eLpNorm_convolution_le

/-- `r` is a resolvent of the kernel `k` on the half-line: it is locally integrable on `[0, ∞)`, and
`r = k + k ∗ r` and `r = k + r ∗ k` almost everywhere on `(0, ∞)`. -/
structure IsVolterraResolvent (k r : ℝ → A) : Prop where
  locallyIntegrableOn : LocallyIntegrableOn r (Ici 0)
  eq_add_left : ∀ᵐ t ∂volume.restrict (Ioi 0), r t = k t + ∫ s in (0 : ℝ)..t, k (t - s) * r s
  eq_add_right : ∀ᵐ t ∂volume.restrict (Ioi 0), r t = k t + ∫ s in (0 : ℝ)..t, r (t - s) * k s

/-- A locally integrable kernel has a resolvent. -/
theorem exists_isVolterraResolvent {k : ℝ → A} (hk : LocallyIntegrableOn k (Ici 0)) :
    ∃ r, IsVolterraResolvent k r := by
  sorry

/-- The resolvent is unique up to a null set. -/
theorem IsVolterraResolvent.ae_eq {k r r' : ℝ → A} (hk : LocallyIntegrableOn k (Ici 0))
    (hr : IsVolterraResolvent k r) (hr' : IsVolterraResolvent k r') :
    r =ᵐ[volume.restrict (Ioi 0)] r' := by
  sorry

/-- The resolvent of `e^{at} k(t)` is `e^{at} r(t)`. -/
theorem IsVolterraResolvent.cexp_smul {k r : ℝ → A} (hr : IsVolterraResolvent k r) (a : ℂ) :
    IsVolterraResolvent (fun t ↦ Complex.exp (a * t) • k t)
      (fun t ↦ Complex.exp (a * t) • r t) := by
  sorry

/-- A kernel of norm at most `θ < 1` in `L¹(0, ∞)` has a resolvent of norm at most `θ / (1 - θ)`. -/
theorem IsVolterraResolvent.integral_norm_le {k r : ℝ → A} (hr : IsVolterraResolvent k r)
    (hk : IntegrableOn k (Ioi 0)) {θ : ℝ} (hθ : ∫ t in Ioi 0, ‖k t‖ ≤ θ) (hθ1 : θ < 1) :
    IntegrableOn r (Ioi 0) ∧ ∫ t in Ioi 0, ‖r t‖ ≤ θ / (1 - θ) := by
  sorry

/-- The resolvent of a nonnegative kernel is nonnegative. -/
theorem IsVolterraResolvent.nonneg {k r : ℝ → ℝ} (hk : LocallyIntegrableOn k (Ici 0))
    (hk0 : ∀ᵐ t ∂volume.restrict (Ioi 0), 0 ≤ k t)
    (hr : IsVolterraResolvent (fun t ↦ (k t : ℂ)) (fun t ↦ (r t : ℂ))) :
    ∀ᵐ t ∂volume.restrict (Ioi 0), 0 ≤ r t := by
  sorry

/-! ### 1.2 The solution of the equation -/

/-- For locally integrable `f` and `x`, the equation `x = f + k ∗ x` holds almost everywhere if and
only if `x = f + r ∗ f` almost everywhere, where `r` is the resolvent of `k`. -/
theorem IsVolterraResolvent.ae_eq_add_integral_iff {k r : ℝ → A}
    (hk : LocallyIntegrableOn k (Ici 0)) (hr : IsVolterraResolvent k r) {f x : ℝ → E}
    (hf : LocallyIntegrableOn f (Ici 0)) (hx : LocallyIntegrableOn x (Ici 0)) :
    (∀ᵐ t ∂volume.restrict (Ioi 0), x t = f t + ∫ s in (0 : ℝ)..t, k (t - s) • x s) ↔
      ∀ᵐ t ∂volume.restrict (Ioi 0), x t = f t + ∫ s in (0 : ℝ)..t, r (t - s) • f s := by
  sorry

/-- For `f` continuous on `[0, ∞)` the function `f + r ∗ f` is continuous on `[0, ∞)`, it satisfies
`x = f + k ∗ x` at every `t ≥ 0`, and it is the only continuous function with this property. -/
theorem IsVolterraResolvent.continuousOn_solution {k r : ℝ → A}
    (hk : LocallyIntegrableOn k (Ici 0)) (hr : IsVolterraResolvent k r) {f : ℝ → E}
    (hf : ContinuousOn f (Ici 0)) :
    ContinuousOn (fun t ↦ f t + ∫ s in (0 : ℝ)..t, r (t - s) • f s) (Ici 0) ∧
      ∀ x : ℝ → E, ContinuousOn x (Ici 0) →
        ((∀ t, 0 ≤ t → x t = f t + ∫ s in (0 : ℝ)..t, k (t - s) • x s) ↔
          ∀ t, 0 ≤ t → x t = f t + ∫ s in (0 : ℝ)..t, r (t - s) • f s) := by
  sorry

/-- If `‖f(t)‖ ≤ M e^{ct}` and `∫ e^{-ct}‖k(t)‖ dt ≤ θ < 1`, then `‖x(t)‖ ≤ M e^{ct} / (1 - θ)`. -/
theorem norm_le_of_integral_norm_le {k : ℝ → A} {f x : ℝ → E} {c M θ : ℝ}
    (hk : IntegrableOn (fun t ↦ Real.exp (-(c * t)) * ‖k t‖) (Ioi 0))
    (hθ : ∫ t in Ioi 0, Real.exp (-(c * t)) * ‖k t‖ ≤ θ) (hθ1 : θ < 1)
    (hkm : AEStronglyMeasurable k (volume.restrict (Ioi 0)))
    (hf : ∀ t, 0 ≤ t → ‖f t‖ ≤ M * Real.exp (c * t)) (hx : ContinuousOn x (Ici 0))
    (h : ∀ t, 0 ≤ t → x t = f t + ∫ s in (0 : ℝ)..t, k (t - s) • x s) {t : ℝ} (ht : 0 ≤ t) :
    ‖x t‖ ≤ M / (1 - θ) * Real.exp (c * t) := by
  sorry

/-! ## Layer 2: integrable resolvents -/

/-! ### 2.1 The equation on the line -/

/-- `r` is a resolvent of the kernel `k` on the line: it is integrable, and `r = k + k ∗ r` and
`r = k + r ∗ k` almost everywhere, with the convolution on `ℝ`. -/
structure IsLineResolvent (k r : ℝ → A) : Prop where
  integrable : Integrable r
  eq_add_left : ∀ᵐ t, r t = k t + ∫ s, k (t - s) * r s
  eq_add_right : ∀ᵐ t, r t = k t + ∫ s, r (t - s) * k s

#check @Real.fourier_mul_convolution_eq
#check @Real.fourier_smul_convolution_eq
#check @HasCompactSupport.toSchwartzMap
#check @SchwartzMap.compCLMOfContinuousLinearEquiv
#check @MeasureTheory.Integrable.ae_eq_of_fourier_eq
#check @MeasureTheory.MemLp.tendsto_eLpNorm_comp_add_sub

/-- A kernel of norm at most `θ < 1` in `L¹(ℝ)` has a resolvent on the line of norm at most
`θ / (1 - θ)`. -/
theorem exists_isLineResolvent_of_integral_norm_le {k : ℝ → A} (hk : Integrable k) {θ : ℝ}
    (hθ : ∫ t, ‖k t‖ ≤ θ) (hθ1 : θ < 1) :
    ∃ r, IsLineResolvent k r ∧ ∫ t, ‖r t‖ ≤ θ / (1 - θ) := by
  sorry

/-- An integrable kernel on the line has an integrable resolvent if and only if `1 - k̂(iω)` is
invertible for every real `ω`. -/
theorem exists_isLineResolvent_iff {k : ℝ → A} (hk : Integrable k) :
    (∃ r, IsLineResolvent k r) ↔
      ∀ ω : ℝ, IsUnit (1 - ∫ t : ℝ, Complex.exp (-(Complex.I * ω * t)) • k t) := by
  sorry

/-- The resolvent on the line is unique up to a null set. -/
theorem IsLineResolvent.ae_eq {k r r' : ℝ → A} (hk : Integrable k)
    (hr : IsLineResolvent k r) (hr' : IsLineResolvent k r') : r =ᵐ[volume] r' := by
  sorry

/-! ### 2.2 Transforms that continue to a half-plane -/

#check @Continuous.fourierInv_fourier_eq
#check @Complex.integral_boundary_rect_eq_zero_of_differentiable_on_off_countable
#check @PhragmenLindelof.right_half_plane_of_bounded_on_real

/-- If the transform of an integrable function `a` on the imaginary axis has a bounded continuous
extension `φ` to `Re z ≥ 0` that is holomorphic in `Re z > 0`, then `a` vanishes almost everywhere
on `(-∞, 0)` and `φ` is its Laplace transform. -/
theorem ae_eq_zero_of_transform_eq {a : ℝ → E} (ha : Integrable a) {φ : ℂ → E} {B : ℝ}
    (hφc : ContinuousOn φ {z | 0 ≤ z.re}) (hφd : DifferentiableOn ℂ φ {z | 0 < z.re})
    (hφb : ∀ z : ℂ, 0 ≤ z.re → ‖φ z‖ ≤ B)
    (h : ∀ ω : ℝ, ∫ t : ℝ, Complex.exp (-(Complex.I * ω * t)) • a t = φ (Complex.I * ω)) :
    (∀ᵐ t ∂volume.restrict (Iio 0), a t = 0) ∧
      ∀ z : ℂ, 0 ≤ z.re → TauCeti.HasLaplace a z (φ z) := by
  sorry

/-! ### 2.3 The Paley–Wiener criterion -/

#check @MeasureTheory.integral_posConvolution
#check @TauCeti.tendsto_integral_Ici_smul_cexp_neg_mul_cocompact

/-- **Paley–Wiener criterion.** Let `e^{-ct} k(t)` be integrable on `(0, ∞)`, with Laplace transform
`K` on `Re z ≥ c`. Then `e^{-ct} r(t)` is integrable on `(0, ∞)` if and only if `1 - K(z)` is
invertible for every `z` with `Re z ≥ c`. -/
theorem IsVolterraResolvent.integrableOn_iff {k r : ℝ → A} (hr : IsVolterraResolvent k r) {c : ℝ}
    {K : ℂ → A} (hK : ∀ z : ℂ, c ≤ z.re → TauCeti.HasLaplace k z (K z)) :
    IntegrableOn (fun t ↦ Real.exp (-(c * t)) • r t) (Ioi 0) ↔
      ∀ z : ℂ, c ≤ z.re → IsUnit (1 - K z) := by
  sorry

/-- If `e^{-ct} r(t)` is integrable, then the Laplace transform of `r` on `Re z ≥ c` is
`(1 - K(z))⁻¹ - 1`. -/
theorem IsVolterraResolvent.hasLaplace {k r : ℝ → A} (hr : IsVolterraResolvent k r) {c : ℝ}
    {K : ℂ → A} (hK : ∀ z : ℂ, c ≤ z.re → TauCeti.HasLaplace k z (K z))
    (hri : IntegrableOn (fun t ↦ Real.exp (-(c * t)) • r t) (Ioi 0)) {z : ℂ} (hz : c ≤ z.re) :
    TauCeti.HasLaplace r z (Ring.inverse (1 - K z) - 1) := by
  sorry

/-- The resolvent of a nonnegative integrable kernel is integrable if and only if the integral of
the kernel is less than one. -/
theorem IsVolterraResolvent.integrableOn_iff_of_nonneg {k : ℝ → ℝ} {r : ℝ → ℂ}
    (hk : IntegrableOn k (Ioi 0)) (hk0 : ∀ᵐ t ∂volume.restrict (Ioi 0), 0 ≤ k t)
    (hr : IsVolterraResolvent (fun t ↦ (k t : ℂ)) r) :
    IntegrableOn r (Ioi 0) ↔ ∫ t in Ioi 0, k t < 1 := by
  sorry

/-! ### 2.4 Stability -/

/-- If the kernel and its resolvent are integrable and `f(t) → l`, then the solution tends to
`(1 - ∫ k)⁻¹ l`. -/
theorem IsVolterraResolvent.tendsto_solution {k r : ℝ → A} (hk : IntegrableOn k (Ioi 0))
    (hr : IsVolterraResolvent k r) (hri : IntegrableOn r (Ioi 0)) {f x : ℝ → E} {l : E}
    (hf : ContinuousOn f (Ici 0)) (hx : ContinuousOn x (Ici 0))
    (h : ∀ t, 0 ≤ t → x t = f t + ∫ s in (0 : ℝ)..t, k (t - s) • x s)
    (hl : Tendsto f atTop (𝓝 l)) :
    Tendsto x atTop (𝓝 (Ring.inverse (1 - ∫ t in Ioi 0, k t) • l)) := by
  sorry

/-- In finite dimension the resolvent of an integrable kernel is integrable if and only if the
solution tends to zero for every continuous `f` that tends to zero. -/
theorem IsVolterraResolvent.integrableOn_iff_forall_tendsto_zero {V : Type*} [NormedAddCommGroup V]
    [NormedSpace ℂ V] [FiniteDimensional ℂ V] {k r : ℝ → V →L[ℂ] V}
    (hk : IntegrableOn k (Ioi 0)) (hr : IsVolterraResolvent k r) :
    IntegrableOn r (Ioi 0) ↔
      ∀ f x : ℝ → V, ContinuousOn f (Ici 0) → ContinuousOn x (Ici 0) →
        (∀ t, 0 ≤ t → x t = f t + ∫ s in (0 : ℝ)..t, k (t - s) (x s)) →
        Tendsto f atTop (𝓝 0) → Tendsto x atTop (𝓝 0) := by
  sorry

/-! ## Layer 3: characteristic exponents -/

/-! ### 3.1 The exponents in a half-plane -/

#check @AnalyticOnNhd.eqOn_zero_of_preconnected_of_frequently_eq_zero

/-- In finite dimension, if `1 - K(z)` is invertible on the line `Re z = c`, then it is invertible
in `Re z ≥ c` with finitely many exceptions. -/
theorem finite_setOf_not_isUnit {V : Type*} [NormedAddCommGroup V] [NormedSpace ℂ V]
    [FiniteDimensional ℂ V] {k : ℝ → V →L[ℂ] V} {c : ℝ} {K : ℂ → V →L[ℂ] V}
    (hK : ∀ z : ℂ, c ≤ z.re → TauCeti.HasLaplace k z (K z))
    (hc : ∀ z : ℂ, z.re = c → IsUnit (1 - K z)) :
    {z : ℂ | c ≤ z.re ∧ ¬ IsUnit (1 - K z)}.Finite := by
  sorry

/-! ### 3.2 The expansion of the resolvent -/

#check @TauCeti.hasLaplace_cexp_mul_pow
#check @Complex.differentiableOn_update_limUnder_of_bddAbove

/-- Let `1 - K(ζ)` be invertible for `Re ζ ≥ c` except at a finite set `Z` of points with
`Re z > c`, and let `(1 - K(ζ))⁻¹` have a pole at each `z ∈ Z`, with the coefficient `b z j` of
`(ζ - z)^{-(j+1)}`. Then `r(t)` is the sum of the terms `(t^j / j!) e^{zt} b z j` and of a function
`q` for which `e^{-ct} q(t)` is integrable. -/
theorem IsVolterraResolvent.integrableOn_sub_sum {k r : ℝ → A} (hr : IsVolterraResolvent k r)
    {c : ℝ} {K : ℂ → A} (hK : ∀ z : ℂ, c ≤ z.re → TauCeti.HasLaplace k z (K z)) {Z : Finset ℂ}
    (hZ : ∀ z ∈ Z, c < z.re) (hu : ∀ z : ℂ, c ≤ z.re → z ∉ Z → IsUnit (1 - K z)) {N : ℕ}
    {b : ℂ → ℕ → A}
    (hb : ∀ z ∈ Z, (fun ζ : ℂ ↦ Ring.inverse (1 - K ζ) -
      ∑ j ∈ Finset.range N, ((ζ - z) ^ (j + 1))⁻¹ • b z j) =O[𝓝[≠] z] (fun _ ↦ (1 : ℝ))) :
    IntegrableOn (fun t : ℝ ↦ Real.exp (-(c * t)) • (r t -
      ∑ z ∈ Z, ∑ j ∈ Finset.range N,
        ((t : ℂ) ^ j / (j.factorial : ℂ) * Complex.exp (z * t)) • b z j)) (Ioi 0) := by
  sorry

/-! ### 3.3 The expansion of the solution -/

/-- With `Z`, `N` and `b` as in the previous theorem there is a constant `C`, which depends only on
the kernel and on `c`, such that `‖f(t)‖ ≤ M e^{ct}` implies that `x(t)` differs from the sum of the
terms `b z j ∫₀^∞ ((t - s)^j / j!) e^{z(t-s)} f(s) ds` by at most `C M e^{ct}`. -/
theorem exists_norm_sub_sum_le {k : ℝ → A} {c : ℝ} {K : ℂ → A}
    (hK : ∀ z : ℂ, c ≤ z.re → TauCeti.HasLaplace k z (K z)) {Z : Finset ℂ}
    (hZ : ∀ z ∈ Z, c < z.re) (hu : ∀ z : ℂ, c ≤ z.re → z ∉ Z → IsUnit (1 - K z)) {N : ℕ}
    {b : ℂ → ℕ → A}
    (hb : ∀ z ∈ Z, (fun ζ : ℂ ↦ Ring.inverse (1 - K ζ) -
      ∑ j ∈ Finset.range N, ((ζ - z) ^ (j + 1))⁻¹ • b z j) =O[𝓝[≠] z] (fun _ ↦ (1 : ℝ))) :
    ∃ C : ℝ, ∀ (f x : ℝ → E) (M : ℝ), ContinuousOn f (Ici 0) → ContinuousOn x (Ici 0) →
      (∀ t, 0 ≤ t → ‖f t‖ ≤ M * Real.exp (c * t)) →
      (∀ t, 0 ≤ t → x t = f t + ∫ s in (0 : ℝ)..t, k (t - s) • x s) →
      ∀ t, 0 ≤ t → ‖x t - ∑ z ∈ Z, ∑ j ∈ Finset.range N, b z j • ∫ s in Ioi (0 : ℝ),
        (((t - s : ℝ) : ℂ) ^ j / (j.factorial : ℂ) * Complex.exp (z * (t - s : ℝ))) • f s‖ ≤
        C * M * Real.exp (c * t) := by
  sorry

/-- The case of simple poles, with residue `b z` at `z`: `x(t)` differs from the sum of the terms
`e^{zt} b z f̂(z)` by at most `C M e^{ct}`. -/
theorem exists_norm_sub_sum_le_of_simple {k : ℝ → A} {c : ℝ} {K : ℂ → A}
    (hK : ∀ z : ℂ, c ≤ z.re → TauCeti.HasLaplace k z (K z)) {Z : Finset ℂ}
    (hZ : ∀ z ∈ Z, c < z.re) (hu : ∀ z : ℂ, c ≤ z.re → z ∉ Z → IsUnit (1 - K z)) {b : ℂ → A}
    (hb : ∀ z ∈ Z, (fun ζ : ℂ ↦ Ring.inverse (1 - K ζ) - (ζ - z)⁻¹ • b z)
      =O[𝓝[≠] z] (fun _ ↦ (1 : ℝ))) :
    ∃ C : ℝ, ∀ (f x : ℝ → E) (M : ℝ), ContinuousOn f (Ici 0) → ContinuousOn x (Ici 0) →
      (∀ t, 0 ≤ t → ‖f t‖ ≤ M * Real.exp (c * t)) →
      (∀ t, 0 ≤ t → x t = f t + ∫ s in (0 : ℝ)..t, k (t - s) • x s) →
      ∀ t, 0 ≤ t → ‖x t - ∑ z ∈ Z, Complex.exp (z * t) •
        b z • ∫ s in Ioi (0 : ℝ), Complex.exp (-(z * s)) • f s‖ ≤ C * M * Real.exp (c * t) := by
  sorry

/-! ### 3.4 Nonnegative kernels -/

/-- Let `k ≥ 0` and `1 < ∫ e^{-ct} k(t) dt < ∞`. There is exactly one real `α > c` with
`∫ e^{-αt} k(t) dt = 1`. Every other exponent in `Re z ≥ c` has real part less than `α`. -/
theorem existsUnique_integral_exp_mul_eq_one {k : ℝ → ℝ} {c : ℝ}
    (hk0 : ∀ᵐ t ∂volume.restrict (Ioi 0), 0 ≤ k t)
    (hk : IntegrableOn (fun t ↦ Real.exp (-(c * t)) * k t) (Ioi 0))
    (h1 : 1 < ∫ t in Ioi 0, Real.exp (-(c * t)) * k t) :
    ∃! α : ℝ, c < α ∧ ∫ t in Ioi 0, Real.exp (-(α * t)) * k t = 1 ∧
      ∀ z : ℂ, c ≤ z.re → ∫ t in Ioi (0 : ℝ), Complex.exp (-(z * t)) * k t = 1 →
        z ≠ α → z.re < α := by
  sorry

/-- With `k` and `α` as in the previous theorem there is `ε > 0` such that, for every continuous `f`
with `|f(t)| ≤ M e^{ct}`, the solution is `C e^{αt} + O(e^{(α-ε)t})`, where
`C = ∫ e^{-αt} f(t) dt / ∫ t e^{-αt} k(t) dt`. -/
theorem exists_isBigO_sub_exp {k : ℝ → ℝ} {c α : ℝ}
    (hk0 : ∀ᵐ t ∂volume.restrict (Ioi 0), 0 ≤ k t)
    (hk : IntegrableOn (fun t ↦ Real.exp (-(c * t)) * k t) (Ioi 0)) (hα : c < α)
    (h1 : ∫ t in Ioi 0, Real.exp (-(α * t)) * k t = 1) :
    ∃ ε > 0, ∀ (f x : ℝ → ℝ) (M : ℝ), ContinuousOn f (Ici 0) → ContinuousOn x (Ici 0) →
      (∀ t, 0 ≤ t → |f t| ≤ M * Real.exp (c * t)) →
      (∀ t, 0 ≤ t → x t = f t + ∫ s in (0 : ℝ)..t, k (t - s) * x s) →
      (fun t ↦ x t - (∫ s in Ioi 0, Real.exp (-(α * s)) * f s) /
        (∫ s in Ioi 0, s * Real.exp (-(α * s)) * k s) * Real.exp (α * t))
        =O[atTop] fun t ↦ Real.exp ((α - ε) * t) := by
  sorry

/-! ## Layer 4: integrodifferential equations -/

/-! ### 4.1 The differential resolvent -/

/-- `u` is the differential resolvent of `a` and `k`: it is continuous on `[0, ∞)`, and it satisfies
`u' = a u + k ∗ u` and `u(0) = 1` in integrated form. -/
structure IsDifferentialResolvent (a : A) (k u : ℝ → A) : Prop where
  continuousOn : ContinuousOn u (Ici 0)
  eq_one_add : ∀ t, 0 ≤ t →
    u t = 1 + ∫ s in (0 : ℝ)..t, (a * u s + ∫ τ in (0 : ℝ)..s, k (s - τ) * u τ)

/-- The differential resolvent exists. -/
theorem exists_isDifferentialResolvent (a : A) {k : ℝ → A} (hk : LocallyIntegrableOn k (Ici 0)) :
    ∃ u, IsDifferentialResolvent a k u := by
  sorry

/-- For locally integrable `f` the function `u(t) x₀ + ∫₀ᵗ u(t - s) f(s) ds` is continuous on
`[0, ∞)`, and it is the only continuous function that satisfies `x' = a x + k ∗ x + f` and
`x(0) = x₀` in integrated form. -/
theorem IsDifferentialResolvent.solution_iff {a : A} {k u : ℝ → A}
    (hk : LocallyIntegrableOn k (Ici 0)) (hu : IsDifferentialResolvent a k u) {f : ℝ → E}
    (hf : LocallyIntegrableOn f (Ici 0)) (x₀ : E) :
    ContinuousOn (fun t ↦ u t • x₀ + ∫ s in (0 : ℝ)..t, u (t - s) • f s) (Ici 0) ∧
      ∀ x : ℝ → E, ContinuousOn x (Ici 0) →
        ((∀ t, 0 ≤ t → x t = x₀ +
          ∫ s in (0 : ℝ)..t, (a • x s + (∫ τ in (0 : ℝ)..s, k (s - τ) • x τ) + f s)) ↔
          ∀ t, 0 ≤ t → x t = u t • x₀ + ∫ s in (0 : ℝ)..t, u (t - s) • f s) := by
  sorry

/-! ### 4.2 Integrability -/

#check @MeasureTheory.tendsto_zero_of_hasDerivAt_of_integrableOn_Ioi

/-- Let `k` be integrable on `(0, ∞)` with Laplace transform `K`. The differential resolvent is
integrable if and only if `z - a - K(z)` is invertible for every `z` with `Re z ≥ 0`. -/
theorem IsDifferentialResolvent.integrableOn_iff {a : A} {k u : ℝ → A}
    (hu : IsDifferentialResolvent a k u) {K : ℂ → A}
    (hK : ∀ z : ℂ, 0 ≤ z.re → TauCeti.HasLaplace k z (K z)) :
    IntegrableOn u (Ioi 0) ↔
      ∀ z : ℂ, 0 ≤ z.re → IsUnit (algebraMap ℂ A z - a - K z) := by
  sorry

/-- If the differential resolvent is integrable, it tends to zero. -/
theorem IsDifferentialResolvent.tendsto_zero {a : A} {k u : ℝ → A}
    (hu : IsDifferentialResolvent a k u) (hk : IntegrableOn k (Ioi 0))
    (hui : IntegrableOn u (Ioi 0)) : Tendsto u atTop (𝓝 0) := by
  sorry

end TauCetiRoadmap.VolterraConvolutionEquations
