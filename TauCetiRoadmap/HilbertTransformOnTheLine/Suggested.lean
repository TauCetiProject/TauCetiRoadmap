import Mathlib
import TauCeti.Analysis.Fourier.RieszTransform.Hilbert.Basic
import TauCeti.Analysis.Fourier.RieszTransform.RieszProjection
import TauCeti.Analysis.Complex.UpperHalfPlane.Poisson.Function

/-!
# The Hilbert transform on the line (target signatures)

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the other headlines of the README are targets of the same standing, stated in prose.

The Hilbert transform is the principal value `H f (x) = π⁻¹ p.v. ∫ f(y) / (x - y) dy`, with the
kernel `1 / (π (x - y))`. Its `L²` form is Tau Ceti's `TauCeti.rieszTransform ℂ (1 : ℝ)`, the
Fourier multiplier with symbol `-i sign ξ` for Mathlib's `𝓕` (kernel `e^{-2πixξ}`); this file
defines no second `L²` operator. The Poisson kernel of the upper half-plane is Tau Ceti's
`TauCeti.upperHalfPlanePoissonKernel`, which is Mathlib's `ProbabilityTheory.cauchyPDFReal 0 y`.

The headline theorems are `integrableOn_inv_sub_smul_of_memLp`,
`hasHilbertTransformAt_of_holderOnWith`, `hasHilbertTransformAt_comp_mul_add_iff`,
`hasHilbertTransformAt_iff_of_even`, `hasHilbertTransformAt_iff_of_odd`,
`exists_mul_volume_lt_maximalHilbertTransform_le`, `ae_hasHilbertTransformAt_of_integrable`,
`hilbertTransform_ae_eq_rieszTransform`, `im_upperHalfPlaneSchwarzIntegralFunNormalized`,
`convolution_eq_integral_fourier_mul_fourier`, `fourier_mul_eq_integral_fourier_mul_fourier`,
`tendsto_eLpNorm_conjugatePoisson_sub_hilbertTruncated`,
`ae_tendsto_conjugatePoisson_hilbertTransform`, `hasHilbertTransformAt_cauchyPDFReal`,
`fourier_conjugatePoissonKernel`, `hasHilbertTransformAt_abs_rpow_neg`,
`eLpNorm_hilbertTransform_le`, `exists_eLpNorm_hilbertTransform_gt`,
`integral_hilbertTransform_mul`, `hilbertTransform_hilbertTransform_ae`,
`integral_conjugatePoissonKernel_mul_eq`, `exists_eLpNorm_maximalHilbertTransform_le`,
`volume_lt_abs_hilbertTransform_indicator`, `integral_eq_zero_of_integrable_hilbertTransform`,
`exists_integrable_integral_eq_zero_not_integrable_hilbertTransform`, `tfae_hilbertTransform_re_im`,
`hasHilbertTransformAt_cayley`, `exists_orthonormal_cayley`, `spectrum_rieszTransform_real`,
`exists_eq_add_hilbertTransform_of_commute`, `HasHilbertTransformAt.pow_mul`,
`hilbertTransform_convolution_ae`, `hilbertTransform_mul_of_fourier_support`,
`hilbertTransform_tricomi` and `hasHilbertTransformAt_mul_hilbertTransform`; each has a `sorry`
proof. The definitions `hilbertTruncated`, `HasHilbertTransformAt`, `hilbertTransform`,
`maximalHilbertTransform`, `pichoridesConstant` and `conjugatePoissonKernel` are complete.

The prose headlines of the README, and why each is prose: the Schwartz case of 1.1 (the Hölder case
of order one); weak type `(1, 1)` of `H` (`|H f| ≤ H^* f`); the `L²` multiplier, isometry, square
and adjoint (Tau Ceti lemmas read through `hilbertTransform_ae_eq_rieszTransform`); holomorphy and
real part of the Cauchy integral for `p > 1` (Tau Ceti's Schwarz integral plus a constant); the
boundary values and the conjugate semigroup (one step each from the other statements of 2.1); the
elementary bounds `2p` and `2p/(p - 1)` (inequalities for `pichoridesConstant`); Parseval's formula
(skew-symmetry and inversion); the infinite multiplicity of `±i` (the eigenbasis); the symbol of an
operator commuting with translations (a step of the route to
`exists_eq_add_hilbertTransform_of_commute`, stated for that use); the reflection refinement of the
uniqueness theorem and the product of eigenfunctions (one line each). The consumed bullets (M.
Riesz's theorem, `Lᵖ` convergence and almost everywhere existence for `p > 1`; the `L¹` and `L^∞`
endpoints; the holomorphic-extension condition; the Riesz projections) are not stated here.

The `#check` lines at the end record the Tau Ceti declarations the README consumes.-/

noncomputable section

open MeasureTheory Filter Topology Set Complex
open scoped Real ENNReal NNReal FourierTransform SchwartzMap

namespace TauCetiRoadmap.HilbertTransformOnTheLine

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-! ## Layer 1: the principal value -/

/-! ### 1.1 Truncations and the principal value -/

/-- **The truncated Hilbert transform** `H^{(ε)} f (x) = π⁻¹ ∫_{|x - y| > ε} f(y) / (x - y) dy`.
For `f ∈ Lᵖ`, `1 ≤ p < ∞`, and `ε > 0` the integral converges absolutely
(`integrableOn_inv_sub_smul_of_memLp`); otherwise the Bochner integral is `0`. The form is that of
`SFIT.Hilbert.Basic.PrincipalValue` in lean-SFIT (Grafakos, (5.1.5), p. 315). -/
def hilbertTruncated (f : ℝ → E) (ε x : ℝ) : E :=
  π⁻¹ • ∫ y in {y : ℝ | ε < |x - y|}, (x - y)⁻¹ • f y

/-- The principal value of the Hilbert transform of `f` at `x` exists and equals `L`
(Grafakos, Definition 5.1.1, p. 314). -/
def HasHilbertTransformAt (f : ℝ → E) (L : E) (x : ℝ) : Prop :=
  Tendsto (fun ε => hilbertTruncated f ε x) (𝓝[>] 0) (𝓝 L)

open Classical in
/-- **The Hilbert transform** `H f (x)`: the principal value where it exists, and `0` where it
does not (the convention of Mathlib's `fderiv`). Pointwise values are stated with
`HasHilbertTransformAt`. -/
def hilbertTransform (f : ℝ → E) (x : ℝ) : E :=
  if h : ∃ L, HasHilbertTransformAt f L x then h.choose else 0

/-- **The maximal Hilbert transform** `H^* f (x) = sup_{ε > 0} ‖H^{(ε)} f (x)‖`, with values in
`[0, ∞]` (Grafakos, Definition 5.1.10 and (5.1.28), p. 322). -/
def maximalHilbertTransform (f : ℝ → E) (x : ℝ) : ℝ≥0∞ :=
  ⨆ ε > (0 : ℝ), ‖hilbertTruncated f ε x‖ₑ

/-- **Absolute convergence of the truncations** (README §1.1). -/
theorem integrableOn_inv_sub_smul_of_memLp {f : ℝ → E} {p : ℝ≥0∞} (hp : 1 ≤ p) (hp' : p ≠ ∞)
    (hf : MemLp f p) (x : ℝ) {ε : ℝ} (hε : 0 < ε) :
    IntegrableOn (fun y => (x - y)⁻¹ • f y) {y : ℝ | ε < |x - y|} := by
  sorry

/-- **Existence at points of Hölder continuity** (README §1.1): for integrable `f`, Hölder
continuous near `x`, the principal value exists and is the odd-difference integral. -/
theorem hasHilbertTransformAt_of_holderOnWith {f : ℝ → E} (hf : Integrable f) {x δ : ℝ}
    (hδ : 0 < δ) {C r : ℝ≥0} (hr : 0 < r) (hH : HolderOnWith C r f (Metric.ball x δ)) :
    HasHilbertTransformAt f (π⁻¹ • ∫ t in Ioi (0 : ℝ), t⁻¹ • (f (x - t) - f (x + t))) x := by
  sorry

/-! ### 1.2 Affine changes of variable and parity -/

/-- **Translations, dilations and reflection** (README §1.2). -/
theorem hasHilbertTransformAt_comp_mul_add_iff {f : ℝ → E} {L : E} {a b x : ℝ} (ha : a ≠ 0) :
    HasHilbertTransformAt (fun t => f (a * t + b)) (Real.sign a • L) x ↔
      HasHilbertTransformAt f L (a * x + b) := by
  sorry

/-- **Even functions** (README §1.2). -/
theorem hasHilbertTransformAt_iff_of_even {f : ℝ → ℂ} {p : ℝ≥0∞} (hp : 1 ≤ p) (hp' : p ≠ ∞)
    (hf : MemLp f p) (heven : ∀ y, f (-y) = f y) {x : ℝ} (hx : x ≠ 0) {L : ℂ} :
    HasHilbertTransformAt f L x ↔
      Tendsto (fun ε => (2 * x / π : ℂ) *
        ∫ y in {y : ℝ | 0 < y ∧ ε < |(|x|) - y|}, f y / (x ^ 2 - y ^ 2)) (𝓝[>] 0) (𝓝 L) := by
  sorry

/-- **Odd functions** (README §1.2). -/
theorem hasHilbertTransformAt_iff_of_odd {f : ℝ → ℂ} {p : ℝ≥0∞} (hp : 1 ≤ p) (hp' : p ≠ ∞)
    (hf : MemLp f p) (hodd : ∀ y, f (-y) = -f y) {x : ℝ} (hx : x ≠ 0) {L : ℂ} :
    HasHilbertTransformAt f L x ↔
      Tendsto (fun ε => (2 / π : ℂ) *
        ∫ y in {y : ℝ | 0 < y ∧ ε < |(|x|) - y|}, y * f y / (x ^ 2 - y ^ 2)) (𝓝[>] 0)
        (𝓝 L) := by
  sorry

/-! ### 1.3 Maximal truncation and almost everywhere existence -/

/-- **Weak type `(1, 1)` of the maximal Hilbert transform** (README §1.3). -/
theorem exists_mul_volume_lt_maximalHilbertTransform_le :
    ∃ C : ℝ≥0, ∀ f : ℝ → ℂ, Integrable f → ∀ t : ℝ≥0,
      t * volume {x | (t : ℝ≥0∞) < maximalHilbertTransform f x} ≤ C * ∫⁻ x, ‖f x‖ₑ := by
  sorry

/-- **Almost everywhere existence of the principal value** for integrable `f` (README §1.3).
The case `f ∈ Lᵖ`, `1 < p < ∞`, is consumed from HilbertTransformAndLittlewoodPaleyTheory §1.2. -/
theorem ae_hasHilbertTransformAt_of_integrable {f : ℝ → ℂ} (hf : Integrable f) :
    ∀ᵐ x, HasHilbertTransformAt f (hilbertTransform f x) x := by
  sorry

/-! ### 1.4 The bridge to the `L²` operator -/

/-- **The principal value is Tau Ceti's `L²` Hilbert transform** (README §1.4). -/
theorem hilbertTransform_ae_eq_rieszTransform {f : ℝ → ℂ} (hf : MemLp f 2) :
    hilbertTransform f =ᵐ[volume] ⇑(TauCeti.rieszTransform ℂ (1 : ℝ) (hf.toLp f)) := by
  sorry

/-! ## Layer 2: the Cauchy integral and the conjugate Poisson kernel -/

/-! ### 2.1 Poisson and conjugate Poisson kernels -/

/-- **The conjugate Poisson kernel** `Q_y (x) = x / (π (x² + y²))`; at `y = 0` it is the Hilbert
kernel `1 / (π x)` (value `0` at `x = 0`) (Grafakos, (5.1.17), p. 318). -/
def conjugatePoissonKernel (y x : ℝ) : ℝ :=
  π⁻¹ * (x / (x ^ 2 + y ^ 2))

/-- **The imaginary part of the Cauchy integral** (README §2.1): for real `f ∈ Lᵖ`,
`1 ≤ p < ∞`, the imaginary part of Tau Ceti's normalized Schwarz integral
`(π i)⁻¹ ∫ f(t) / (t - z) dt` at `z = x + i y` is the conjugate Poisson integral `(Q_y * f)(x)`. -/
theorem im_upperHalfPlaneSchwarzIntegralFunNormalized {f : ℝ → ℝ} {p : ℝ≥0∞} (hp : 1 ≤ p)
    (hp' : p ≠ ∞) (hf : MemLp f p) {y : ℝ≥0} (hy : 0 < y) (x : ℝ) :
    (TauCeti.upperHalfPlaneSchwarzIntegralFunNormalized (fun t => (f t : ℂ)) (x + y * I)).im =
      ∫ t, conjugatePoissonKernel y (x - t) * f t := by
  sorry

/-- **Conjugate Poisson integrals against truncations in `Lᵖ`** (README §2.1). -/
theorem tendsto_eLpNorm_conjugatePoisson_sub_hilbertTruncated {f : ℝ → ℝ} {p : ℝ≥0∞}
    (hp : 1 ≤ p) (hp' : p ≠ ∞) (hf : MemLp f p) :
    Tendsto (fun y => eLpNorm (fun x => (∫ t, conjugatePoissonKernel y (x - t) * f t) -
      hilbertTruncated f y x) p volume) (𝓝[>] 0) (𝓝 0) := by
  sorry

/-- **Almost everywhere boundary values of conjugate Poisson integrals** (README §2.1). -/
theorem ae_tendsto_conjugatePoisson_hilbertTransform {f : ℝ → ℂ} {p : ℝ≥0∞} (hp : 1 ≤ p)
    (hp' : p ≠ ∞) (hf : MemLp f p) :
    ∀ᵐ x, Tendsto (fun y => ∫ t, (conjugatePoissonKernel y (x - t) : ℂ) * f t) (𝓝[>] 0)
      (𝓝 (hilbertTransform f x)) := by
  sorry

/-- **`H P_y = Q_y`** at every point (README §2.1). -/
theorem hasHilbertTransformAt_cauchyPDFReal {y : ℝ≥0} (hy : 0 < y) (x : ℝ) :
    HasHilbertTransformAt (fun t => ProbabilityTheory.cauchyPDFReal 0 y t)
      (conjugatePoissonKernel y x) x := by
  sorry

/-- **The Fourier transform of `Q_y`** is `-i sign ξ e^{-2π y |ξ|}` (README §2.1). -/
theorem fourier_conjugatePoissonKernel {y : ℝ≥0} (hy : 0 < y) :
    ∃ h : MemLp (fun x => (conjugatePoissonKernel y x : ℂ)) 2,
      ⇑(𝓕 (h.toLp _) : Lp ℂ 2 (volume : Measure ℝ)) =ᵐ[volume]
        fun ξ => -I * Real.sign ξ * cexp (-(2 * π * y * |ξ|)) := by
  sorry

/-- **The convolution of two `L²` functions on the Fourier side** (README §2.1): for
`f, g ∈ L²`, `(f ∗ g)(x) = ∫ 𝓕 f(ξ) 𝓕 g(ξ) e^{2πixξ} dξ` at every `x`, with `𝓕` the unitary
transform on `L²`. -/
theorem convolution_eq_integral_fourier_mul_fourier {f g : ℝ → ℂ} (hf : MemLp f 2)
    (hg : MemLp g 2) (x : ℝ) :
    ∫ t, f t * g (x - t) =
      ∫ ξ, Lp.fourierTransformₗᵢ ℝ ℂ (hf.toLp f) ξ * Lp.fourierTransformₗᵢ ℝ ℂ (hg.toLp g) ξ *
        cexp (2 * π * I * x * ξ) := by
  sorry

/-- **The transform of a product of two `L²` functions** (README §2.1): for `f, g ∈ L²`, the
integral transform of the integrable `f g` is `𝓕(f g)(ξ) = ∫ 𝓕 f(η) 𝓕 g(ξ - η) dη` at every `ξ`,
with `𝓕 f`, `𝓕 g` the unitary transforms on `L²`. -/
theorem fourier_mul_eq_integral_fourier_mul_fourier {f g : ℝ → ℂ} (hf : MemLp f 2)
    (hg : MemLp g 2) (ξ : ℝ) :
    𝓕 (fun x => f x * g x) ξ =
      ∫ η, Lp.fourierTransformₗᵢ ℝ ℂ (hf.toLp f) η *
        Lp.fourierTransformₗᵢ ℝ ℂ (hg.toLp g) (ξ - η) := by
  sorry

/-! ## Layer 3: `Lᵖ` theory -/

/-! ### 3.1 M. Riesz's theorem with Pichorides' constant -/

/-- **Pichorides' constant** `A_p = tan (π / (2p))` for `p ≤ 2` and `cot (π / (2p))` for `p > 2`.
Statements use it for `1 < p < ∞` only. -/
def pichoridesConstant (p : ℝ) : ℝ :=
  if p ≤ 2 then Real.tan (Real.pi / (2 * p)) else Real.cot (Real.pi / (2 * p))

/-- **The power functions** (README §3.1): for `0 < a < 1` and `x ≠ 0`,
`H |t|^{-a} = tan (π a / 2) sign x |x|^{-a}` and `H (sign t |t|^{-a}) = -cot (π a / 2) |x|^{-a}`. -/
theorem hasHilbertTransformAt_abs_rpow_neg {a : ℝ} (ha₀ : 0 < a) (ha₁ : a < 1) {x : ℝ}
    (hx : x ≠ 0) :
    HasHilbertTransformAt (fun t : ℝ => |t| ^ (-a))
        (Real.tan (π * a / 2) * Real.sign x * |x| ^ (-a)) x ∧
      HasHilbertTransformAt (fun t : ℝ => Real.sign t * |t| ^ (-a))
        (-Real.cot (π * a / 2) * |x| ^ (-a)) x := by
  sorry

/-- **Pichorides' bound** `‖H f‖_p ≤ A_p ‖f‖_p` (README §3.1; King (4.382)–(4.384), p. 203). -/
theorem eLpNorm_hilbertTransform_le {p : ℝ≥0∞} (hp : 1 < p) (hp' : p ≠ ∞) {f : ℝ → ℂ}
    (hf : MemLp f p) :
    eLpNorm (hilbertTransform f) p volume ≤
      ENNReal.ofReal (pichoridesConstant p.toReal) * eLpNorm f p volume := by
  sorry

/-- **Sharpness of `A_p`, already for real-valued `f`** (README §3.1; Grafakos,
Exercise 5.1.12(f), p. 333). -/
theorem exists_eLpNorm_hilbertTransform_gt {p : ℝ≥0∞} (hp : 1 < p) (hp' : p ≠ ∞) {C : ℝ}
    (hC : C < pichoridesConstant p.toReal) :
    ∃ f : ℝ → ℝ, MemLp f p ∧
      ENNReal.ofReal C * eLpNorm f p volume < eLpNorm (hilbertTransform f) p volume := by
  sorry

/-! ### 3.2 Duality, inversion and the maximal inequality -/

/-- **Skew-symmetry** (README §3.2). -/
theorem integral_hilbertTransform_mul {p q : ℝ≥0∞} [p.HolderConjugate q] (hp : 1 < p)
    (hq : 1 < q) {f g : ℝ → ℂ} (hf : MemLp f p) (hg : MemLp g q) :
    ∫ x, hilbertTransform f x * g x = -∫ x, f x * hilbertTransform g x := by
  sorry

/-- **Inversion** `H (H f) = -f` on `Lᵖ`, `1 < p < ∞` (README §3.2). -/
theorem hilbertTransform_hilbertTransform_ae {p : ℝ≥0∞} (hp : 1 < p) (hp' : p ≠ ∞)
    {f : ℝ → ℂ} (hf : MemLp f p) : hilbertTransform (hilbertTransform f) =ᵐ[volume] -f := by
  sorry

/-- **`f * Q_y = (H f) * P_y`** at every point, for `f ∈ Lᵖ`, `1 < p < ∞` (README §3.2). -/
theorem integral_conjugatePoissonKernel_mul_eq {f : ℝ → ℂ} {p : ℝ≥0∞} (hp : 1 < p)
    (hp' : p ≠ ∞) (hf : MemLp f p) {y : ℝ≥0} (hy : 0 < y) (x : ℝ) :
    ∫ t, (conjugatePoissonKernel y (x - t) : ℂ) * f t =
      ∫ t, (ProbabilityTheory.cauchyPDFReal 0 y (x - t) : ℂ) * hilbertTransform f t := by
  sorry

/-- **The maximal inequality with its dependence on `p`** (README §3.2). -/
theorem exists_eLpNorm_maximalHilbertTransform_le :
    ∃ C : ℝ≥0, ∀ {p : ℝ≥0∞}, 1 < p → p ≠ ∞ → ∀ f : ℝ → ℂ, MemLp f p →
      eLpNorm (maximalHilbertTransform f) p volume ≤
        C * ENNReal.ofReal (max p.toReal ((p.toReal - 1) ^ (-2 : ℤ))) * eLpNorm f p volume := by
  sorry

/-! ### 3.3 The distribution of `H 1_E` -/

/-- **The level-set law** (README §3.3): `|{|H 1_E| > α}| = 2 |E| / sinh (π α)`. -/
theorem volume_lt_abs_hilbertTransform_indicator {s : Set ℝ} (hs : MeasurableSet s)
    (hs' : volume s ≠ ∞) {α : ℝ} (hα : 0 < α) :
    volume {x | α < |hilbertTransform (s.indicator (1 : ℝ → ℝ)) x|} =
      ENNReal.ofReal (2 * volume.real s / Real.sinh (π * α)) := by
  sorry

/-! ### 3.4 Integrable functions with integrable transform -/

/-- **Kober's theorem** (README §3.4). -/
theorem integral_eq_zero_of_integrable_hilbertTransform {f : ℝ → ℂ} (hf : Integrable f)
    (hHf : Integrable (hilbertTransform f)) : ∫ x, f x = 0 := by
  sorry

/-- **The mean-zero condition is not sufficient** (README §3.4). -/
theorem exists_integrable_integral_eq_zero_not_integrable_hilbertTransform :
    ∃ f : ℝ → ℝ, Integrable f ∧ ∫ x, f x = 0 ∧ ¬ Integrable (hilbertTransform f) := by
  sorry

/-! ## Layer 4: conjugate pairs and eigenfunctions -/

/-! ### 4.1 Conjugate pairs -/

/-- **Conjugate pairs in `L²`** (README §4.1): `Im F = H (Re F)`, `Re F = -H (Im F)`,
`𝓕 F = 0` a.e. on `(-∞, 0)` and `P₊ F = F` are equivalent. -/
theorem tfae_hilbertTransform_re_im (F : Lp ℂ 2 (volume : Measure ℝ)) :
    List.TFAE
      [ (fun x => ((F x).im : ℂ)) =ᵐ[volume] hilbertTransform (fun x => ((F x).re : ℂ)),
        (fun x => ((F x).re : ℂ)) =ᵐ[volume] -hilbertTransform (fun x => ((F x).im : ℂ)),
        ∀ᵐ ξ, ξ < 0 → Lp.fourierTransformₗᵢ ℝ ℂ F ξ = 0,
        TauCeti.rieszProjection ℂ F = F ] := by
  sorry

/-! ### 4.2 Eigenfunctions and the spectrum -/

/-- **The rational eigenfunctions** `φ_n (x) = (1 + i x)^n / (1 - i x)^{n + 1}`, `n ∈ ℤ`:
`H φ_n = -i φ_n` for `n ≥ 0` and `i φ_n` for `n < 0`, at every point (README §4.2). -/
theorem hasHilbertTransformAt_cayley (n : ℤ) (x : ℝ) :
    HasHilbertTransformAt (fun t : ℝ => (1 + I * t) ^ n / (1 - I * t) ^ (n + 1))
      ((if 0 ≤ n then -I else I) * ((1 + I * x) ^ n / (1 - I * x) ^ (n + 1))) x := by
  sorry

/-- **The functions `π^{-1/2} φ_n` form a Hilbert basis of `L²(ℝ)`** (README §4.2). -/
theorem exists_orthonormal_cayley :
    ∃ v : ℤ → Lp ℂ 2 (volume : Measure ℝ),
      (∀ n, ⇑(v n) =ᵐ[volume]
        fun t : ℝ => ((√π)⁻¹ : ℂ) * ((1 + I * t) ^ n / (1 - I * t) ^ (n + 1))) ∧
      Orthonormal ℂ v ∧ (Submodule.span ℂ (Set.range v)).topologicalClosure = ⊤ := by
  sorry

/-- **The spectrum of `H` on `L²` is `{i, -i}`** (README §4.2). -/
theorem spectrum_rieszTransform_real :
    spectrum ℂ (TauCeti.rieszTransform ℂ (1 : ℝ)) = {I, -I} := by
  sorry

/-! ## Layer 5: algebraic identities -/

/-! ### 5.1 Operators commuting with translations and dilations -/

/-- **Uniqueness of `H`** (README §5.1): a bounded operator on `Lᵖ`, `1 < p < ∞`, commuting with
translations and positive dilations is `c I + d H`. -/
theorem exists_eq_add_hilbertTransform_of_commute {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : 1 < p)
    (hp' : p ≠ ∞) (T : Lp ℂ p (volume : Measure ℝ) →L[ℂ] Lp ℂ p (volume : Measure ℝ))
    (htr : ∀ (a : ℝ) (f g : Lp ℂ p (volume : Measure ℝ)), (g =ᵐ[volume] fun x => f (x - a)) →
      (T g =ᵐ[volume] fun x => T f (x - a)))
    (hdil : ∀ (a : ℝ), 0 < a → ∀ f g : Lp ℂ p (volume : Measure ℝ),
      (g =ᵐ[volume] fun x => f (a * x)) → (T g =ᵐ[volume] fun x => T f (a * x))) :
    ∃ c d : ℂ, ∀ f : Lp ℂ p (volume : Measure ℝ),
      T f =ᵐ[volume] fun x => c * f x + d * hilbertTransform (⇑f) x := by
  sorry

/-! ### 5.2 Moments and convolution -/

/-- **The moment formula** (README §5.2): no integrability of `t^n f` itself is assumed. -/
theorem HasHilbertTransformAt.pow_mul {f : ℝ → ℂ} {n : ℕ}
    (hmom : ∀ m < n, Integrable fun t : ℝ => (t : ℂ) ^ m * f t) {x : ℝ} {L : ℂ}
    (h : HasHilbertTransformAt f L x) :
    HasHilbertTransformAt (fun t : ℝ => (t : ℂ) ^ n * f t)
      ((x : ℂ) ^ n * L - (π : ℂ)⁻¹ * ∑ k ∈ Finset.range n,
        (x : ℂ) ^ k * ∫ t : ℝ, (t : ℂ) ^ (n - 1 - k) * f t) x := by
  sorry

/-- **`H (f * h) = (H f) * h`** for `f ∈ Lᵖ`, `1 < p < ∞`, and `h ∈ L¹` (README §5.2). -/
theorem hilbertTransform_convolution_ae {f h : ℝ → ℂ} {p : ℝ≥0∞} (hp : 1 < p) (hp' : p ≠ ∞)
    (hf : MemLp f p) (hh : Integrable h) :
    hilbertTransform (fun x => ∫ t, f (x - t) * h t) =ᵐ[volume]
      fun x => ∫ t, hilbertTransform f (x - t) * h t := by
  sorry

/-! ### 5.3 Products: Bedrosian, Tricomi and Cotlar -/

/-- **Bedrosian's theorem** (README §5.3). -/
theorem hilbertTransform_mul_of_fourier_support {f g : ℝ → ℂ} (hf : MemLp f 2)
    (hg : MemLp g 2) {a : ℝ} (ha : 0 < a)
    (hfs : ∀ᵐ ξ, a < |ξ| → Lp.fourierTransformₗᵢ ℝ ℂ (hf.toLp f) ξ = 0)
    (hgs : ∀ᵐ ξ, |ξ| < a → Lp.fourierTransformₗᵢ ℝ ℂ (hg.toLp g) ξ = 0) :
    hilbertTransform (f * g) =ᵐ[volume] f * hilbertTransform g := by
  sorry

/-- **Tricomi's identity** (README §5.3). -/
theorem hilbertTransform_tricomi {p₁ p₂ : ℝ≥0∞} (h₁ : 1 < p₁) (h₂ : 1 < p₂) (h₁' : p₁ ≠ ∞)
    (h₂' : p₂ ≠ ∞) (h : p₁⁻¹ + p₂⁻¹ < 1) {f g : ℝ → ℂ} (hf : MemLp f p₁) (hg : MemLp g p₂) :
    hilbertTransform (f * hilbertTransform g + g * hilbertTransform f) =ᵐ[volume]
      hilbertTransform f * hilbertTransform g - f * g := by
  sorry

/-- **Cotlar's identity** `(H f)² = f² + 2 H (f H f)` at every point, for real Schwartz `f`
(README §5.3). -/
theorem hasHilbertTransformAt_mul_hilbertTransform (f : 𝓢(ℝ, ℝ)) (x : ℝ) :
    HasHilbertTransformAt (fun y => f y * hilbertTransform f y)
      ((hilbertTransform f x ^ 2 - f x ^ 2) / 2) x := by
  sorry

#check @TauCeti.upperHalfPlanePoissonKernel_add_mul_I_eq_cauchyPDFReal
#check @TauCeti.differentiableOn_upperHalfPlaneSchwarzIntegralFun
#check @TauCeti.upperHalfPlaneSchwarzIntegralFunNormalized_sub_upperHalfPlaneSchwarzIntegralFun
#check @TauCeti.re_upperHalfPlaneSchwarzIntegralFun
#check @TauCeti.rieszProjection_eq_smul_add
#check @TauCeti.exists_eLpNorm_rieszTransform_le
#check @TauCeti.norm_rieszTransform_real_apply
#check @TauCeti.rieszTransform_rieszTransform_apply
#check @TauCeti.adjoint_rieszTransform
#check @TauCeti.ae_rieszTransform_eq_integral
#check @TauCeti.ae_rieszTransform_indicatorConstLp_eq_log_smul
#check @TauCeti.not_integrable_rieszTransform_indicatorConstLp
#check @TauCeti.not_exists_eLpNorm_one_rieszTransform_real_le
#check @TauCeti.not_exists_eLpNorm_top_rieszTransform_real_le
#check @TauCeti.HasStandardKernel.exists_mul_volume_lt_enorm_le
#check @TauCeti.hasStandardKernel_rieszTransform
#check @TauCeti.coeFn_fourier_convolutionLp

end TauCetiRoadmap.HilbertTransformOnTheLine
