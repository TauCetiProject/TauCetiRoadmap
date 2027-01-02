import Mathlib

/-!
# Integral Transforms: Continuous Wavelet and Weinstein Transforms

This file is not the roadmap. The roadmap is `README.md`; this file states, with `sorry` proofs,
the headlines of the README that carry a Lean name, so that the statements are checked by Lean.
It is not an exhaustive acceptance test: the README's prose headlines are targets of the same
standing.

Headline theorems:
- Layer 1: `integral_eq_zero_of_waveletAdmissibility_lt_top`,
  `waveletAdmissibility_lt_top_of_integral_eq_zero`, `waveletAdmissibility_convolution_le`,
  `fourier_waveletDilate`, `continuousOn_waveletTransform`, `integral_waveletTransform_mul_conj`,
  `integral_waveletTransform_mul_conj_pos`, `mem_range_waveletTransform_iff`,
  `waveletAdmissibility_haar`, `waveletAdmissibility_mexicanHat`.
- Layer 2: `integral_hankelTransformNormalized_mul_conj`, `besselWaveletTransform_eq_integral`,
  `integral_besselWaveletTransform_mul_conj`.
- Layer 3: `besselJNormalized_eq_integral_cos`, `norm_iteratedDeriv_besselJNormalized_le`,
  `forall_norm_besselJNormalized_le_one_iff`, `besselJNormalized_ode`,
  `eq_besselJNormalized_of_ode`.
- Layer 4: `dense_weinsteinSchwartz`, `continuous_weinsteinTransform`,
  `integral_weinsteinTransform_mul`, `tendsto_weinsteinTransform_cocompact`,
  `weinsteinTransform_gaussian`, `weinsteinTransform_iterate_weinsteinOperator`,
  `weinsteinTransform_inversion`, `weinsteinTransform_mem_weinsteinSchwartz`,
  `exists_linearIsometryEquiv_eq_weinsteinTransform`, `eLpNorm_weinsteinTranslation_le`,
  `weinsteinTransform_weinsteinTranslation`, `weinsteinTransform_weinsteinConvolution`,
  `eLpNorm_weinsteinConvolution_le`.

Owned definitions: `waveletDilate`, `waveletTransform`, `waveletAdmissibility`,
`besselWaveletDilate`, `besselWaveletTransform`, `besselWaveletAdmissibility`,
`weinsteinMeasure`, `weinsteinKernel`, `weinsteinTransform`, `weinsteinSchwartz`,
`weinsteinOperator`, `weinsteinTranslation`, `weinsteinConvolution`.

Verbatim copies: `besselJNormalized`, `hankelMeasure`, `hankelTriangleKernel`,
`hankelTransformNormalized` and `hankelConvolution`, from the roadmap
FourierCosineSineAndHankelTransforms, README 5.1.

`continuous_weinsteinTransform` and `integral_weinsteinTransform_mul` are short (dominated
convergence with `|Λ_α| ≤ 1`, and one Fubini swap with the symmetry of `Λ_α`), but each restates a
numbered proposition of Upadhyay–Sartaj (4.3 and 4.4), and later theorems cite them by name.

Prose headlines of the README, without a Lean name because each is a one-step corollary of a
stated theorem or of a supplier: the Fourier form of the wavelet transform (1.2, Parseval with
`fourier_waveletDilate`); linearity and the covariance rules (1.2, changes of variables);
the isometry as a map with closed range, and weak inversion (1.3, the isometry); the elementary
Haar facts, the Mexican hat moments, and the Morlet function with its correction (1.4, the Gaussian
integral and 1.1); the dilation
properties, the translate form and the symmetric form of the Bessel wavelet transform (2.2,
substitutions and Fubini); weak inversion for it (2.3, the isometry); the kernel's equation and
bound (4.1, from 3.2 and 3.3); the inclusion of `𝒮_*` in every `L^p_α` (4.1, polynomial decay);
the bijection of `𝒮_*` and Parseval on `𝒮_*` (4.4, the stated theorems); the angular form of the
translation, its positivity and `τ_x 1 = 1` (4.5, the supplier's product formula and
normalization).

One prose headline is not a one-step corollary: the agreement of the normalized Hankel transform on
`L¹ ∩ L²(dm_ν)` with the unitary Hankel transform (2.1), a density argument with the bound
`|𝔧_ν| ≤ 1`. It has no Lean form here because the unitary Hankel transform is a target of
SpecialFunctionsMotionGroupsBessel §5.2 and not a declaration of Mathlib or Tau Ceti. Its
consequence used in 2.2 and 2.3 is stated: `integral_hankelTransformNormalized_mul_conj`.
-/

noncomputable section

namespace TauCetiRoadmap.ContinuousWaveletAndWeinsteinTransforms

open MeasureTheory Filter Topology Set Complex
open scoped Real FourierTransform ENNReal RealInnerProductSpace SchwartzMap Laplacian
  ComplexConjugate

/-! ## Mathlib suppliers named in the README -/

#check @MeasureTheory.Lp.fourierTransformₗᵢ
#check @MeasureTheory.Lp.inner_fourier_eq
#check @MeasureTheory.Lp.dense_hasCompactSupport_contDiff
#check @Real.fourier_mul_convolution_eq
#check @MeasureTheory.Integrable.fourierInv_fourier_eq
#check @Frullani.integral_Ioi_eq
#check @fourierIntegral_gaussian
#check @fourier_gaussian_innerProductSpace
#check @_root_.integral_rpow_mul_exp_neg_mul_rpow
#check @fourier_gaussian_pi
#check @norm_le_gronwallBound_of_norm_deriv_right_le
#check @Complex.regularizedHGFun
#check @Complex.besselJ

/-! ## Verbatim copies from FourierCosineSineAndHankelTransforms, README 5.1 -/

/-- Verbatim copy from FourierCosineSineAndHankelTransforms, README 5.1, which owns it.
The **normalized Bessel function** `𝔧_ν(z) = Γ(ν+1) ₀𝐅₁(; ν+1; −z²/4)`, entire in `z`, equal to
`Γ(ν+1) (2/z)^ν J_ν(z)` for `z ≠ 0` and to `1` at `z = 0` when `Γ(ν+1) ≠ 0`. -/
def besselJNormalized (ν z : ℂ) : ℂ :=
  Gamma (ν + 1) * regularizedHGFun 0 {ν + 1} (-(z / 2) ^ 2)

/-- Verbatim copy from FourierCosineSineAndHankelTransforms, README 5.1, which owns it.
The measure `dm_ν = r^{2ν+1} dr / (2^ν Γ(ν+1))` on `(0, ∞)`. -/
def hankelMeasure (ν : ℝ) : Measure ℝ :=
  (volume.restrict (Ioi 0)).withDensity fun r =>
    ENNReal.ofReal (r ^ (2 * ν + 1) / (2 ^ ν * Real.Gamma (ν + 1)))

/-- Verbatim copy from FourierCosineSineAndHankelTransforms, README 5.1, which owns it.
The **triangle kernel**
`D_ν(x, y, z) = 2^{3ν−1} Γ(ν+1)² / (Γ(ν+1/2) √π) · (xyz)^{−2ν} Δ^{2ν−1}` for
`|x − y| < z < x + y`, where `Δ` is the area of the triangle with sides `x, y, z` (Heron), and `0`
otherwise. -/
def hankelTriangleKernel (ν x y z : ℝ) : ℝ :=
  if |x - y| < z ∧ z < x + y then
    2 ^ (3 * ν - 1) * Real.Gamma (ν + 1) ^ 2 / (Real.Gamma (ν + 1 / 2) * Real.sqrt π) *
      (x * y * z) ^ (-2 * ν) *
        (Real.sqrt ((x + y + z) * (-x + y + z) * (x - y + z) * (x + y - z)) / 4) ^ (2 * ν - 1)
  else 0

/-- Verbatim copy from FourierCosineSineAndHankelTransforms, README 5.1, which owns it.
The **normalized Hankel transform** `f̃(k) = ∫ f(r) 𝔧_ν(kr) dm_ν(r)`. -/
def hankelTransformNormalized (ν : ℝ) (f : ℝ → ℂ) (k : ℝ) : ℂ :=
  ∫ r, besselJNormalized ν (k * r) * f r ∂hankelMeasure ν

/-- Verbatim copy from FourierCosineSineAndHankelTransforms, README 5.1, which owns it.
The **Hankel convolution** `(f # g)(x) = ∫∫ f(y) g(z) D_ν(x, y, z) dm_ν(z) dm_ν(y)`, an iterated
Bochner integral. -/
def hankelConvolution (ν : ℝ) (f g : ℝ → ℂ) (x : ℝ) : ℂ :=
  ∫ y, ∫ z, f y * g z * hankelTriangleKernel ν x y z ∂hankelMeasure ν ∂hankelMeasure ν

/-! ## Layer 1: the continuous wavelet transform -/

/-- README 1.2. The **wavelet family** `ψ_{a,b}(t) = |a|^{−1/2} ψ((t − b)/a)` (Debnath–Shah,
(3.2.13), p. 100). At `a = 0` the factor `|0|^{−1/2}` is `0`, so `ψ_{0,b} = 0`. -/
def waveletDilate (ψ : ℝ → ℂ) (a b t : ℝ) : ℂ :=
  ((|a| ^ (-(1 / 2 : ℝ)) : ℝ) : ℂ) * ψ ((t - b) / a)

/-- README 1.2. The **continuous wavelet transform** `W_ψ f(a, b) = ∫ conj(ψ_{a,b}(t)) f(t) dt`,
a Bochner integral, `0` where the integrand is not integrable (Debnath–Shah, Definition 3.2.2,
p. 100). -/
def waveletTransform (ψ f : ℝ → ℂ) (a b : ℝ) : ℂ :=
  ∫ t, conj (waveletDilate ψ a b t) * f t

/-- README 1.1. The **admissibility constant** `C_ψ = ∫ |𝓕ψ(ξ)|²/|ξ| dξ ∈ [0, ∞]` of `ψ ∈ L²(ℝ)`,
with Mathlib's Fourier transform on `L²` (Debnath–Shah, Definition 3.2.1, p. 95). -/
def waveletAdmissibility (ψ : Lp ℂ 2 (volume : Measure ℝ)) : ℝ≥0∞ :=
  ∫⁻ ξ, ‖((𝓕 ψ : Lp ℂ 2 (volume : Measure ℝ)) : ℝ → ℂ) ξ‖ₑ ^ 2 / ‖ξ‖ₑ

/-- README 1.1. **Admissibility forces mean zero** (Debnath–Shah, remark after Definition 3.2.1,
p. 95). -/
theorem integral_eq_zero_of_waveletAdmissibility_lt_top {ψ : ℝ → ℂ} (h1 : Integrable ψ)
    (h2 : MemLp ψ 2 (volume : Measure ℝ)) (hC : waveletAdmissibility (h2.toLp ψ) < ⊤) :
    ∫ t, ψ t = 0 := by
  sorry

/-- README 1.1. **Mean zero and a first moment give admissibility** (route in the README). -/
theorem waveletAdmissibility_lt_top_of_integral_eq_zero {ψ : ℝ → ℂ} (h1 : Integrable ψ)
    (h2 : MemLp ψ 2 (volume : Measure ℝ)) (hmom : Integrable fun t : ℝ ↦ (t : ℂ) * ψ t)
    (h0 : ∫ t, ψ t = 0) :
    waveletAdmissibility (h2.toLp ψ) < ⊤ := by
  sorry

/-- README 1.1. **Convolution with an integrable function preserves admissibility**,
`C_{ψ∗φ} ≤ ‖φ‖₁² C_ψ` (Debnath–Shah, Theorem 3.2.1, pp. 97–98, without its boundedness
hypothesis on `φ`). -/
theorem waveletAdmissibility_convolution_le {ψ φ : ℝ → ℂ} (hψ : MemLp ψ 2 (volume : Measure ℝ))
    (hφ : Integrable φ) :
    ∃ h : MemLp (convolution ψ φ (ContinuousLinearMap.mul ℂ ℂ) volume) 2 (volume : Measure ℝ),
      waveletAdmissibility (h.toLp _) ≤
        eLpNorm φ 1 volume ^ 2 * waveletAdmissibility (hψ.toLp ψ) := by
  sorry

/-- README 1.2. **The wavelet family on `L²`**: `‖ψ_{a,b}‖₂ = ‖ψ‖₂` and
`𝓕ψ_{a,b}(ξ) = |a|^{1/2} e^{−2πibξ} 𝓕ψ(aξ)` (Debnath–Shah, (3.2.8)–(3.2.10), p. 99). -/
theorem fourier_waveletDilate {ψ : ℝ → ℂ} (hψ : MemLp ψ 2 (volume : Measure ℝ)) {a : ℝ}
    (ha : a ≠ 0) (b : ℝ) :
    ∃ h : MemLp (waveletDilate ψ a b) 2 (volume : Measure ℝ),
      eLpNorm (waveletDilate ψ a b) 2 volume = eLpNorm ψ 2 volume ∧
      ((𝓕 (h.toLp _) : Lp ℂ 2 (volume : Measure ℝ)) : ℝ → ℂ) =ᵐ[volume] fun ξ ↦
        ((|a| ^ (1 / 2 : ℝ) : ℝ) : ℂ) * cexp (-(2 * π * I * b * ξ)) *
          ((𝓕 (hψ.toLp ψ) : Lp ℂ 2 (volume : Measure ℝ)) : ℝ → ℂ) (a * ξ) := by
  sorry

/-- README 1.2. **Continuity and the Cauchy–Schwarz bound** (route in the README). -/
theorem continuousOn_waveletTransform {ψ f : ℝ → ℂ} (hψ : MemLp ψ 2 (volume : Measure ℝ))
    (hf : MemLp f 2 (volume : Measure ℝ)) :
    ContinuousOn (fun q : ℝ × ℝ ↦ waveletTransform ψ f q.1 q.2) {q | q.1 ≠ 0} ∧
      ∀ a b : ℝ, ‖waveletTransform ψ f a b‖ ≤
        (eLpNorm f 2 volume).toReal * (eLpNorm ψ 2 volume).toReal := by
  sorry

/-- README 1.3. **The isometry (Parseval formula)**: `W_ψ f conj(W_ψ g) a^{−2}` is integrable on
`ℝ²` with integral `C_ψ ∫ f conj g` (Debnath–Shah, Theorem 3.2.3, (3.2.20), p. 104). -/
theorem integral_waveletTransform_mul_conj {ψ f g : ℝ → ℂ} (hψ : MemLp ψ 2 (volume : Measure ℝ))
    (hC : waveletAdmissibility (hψ.toLp ψ) < ⊤) (hf : MemLp f 2 (volume : Measure ℝ))
    (hg : MemLp g 2 (volume : Measure ℝ)) :
    Integrable (fun q : ℝ × ℝ ↦ waveletTransform ψ f q.1 q.2 *
        conj (waveletTransform ψ g q.1 q.2) / (q.1 : ℂ) ^ 2) ∧
      ∫ q : ℝ × ℝ, waveletTransform ψ f q.1 q.2 * conj (waveletTransform ψ g q.1 q.2) /
          (q.1 : ℂ) ^ 2 =
        ((waveletAdmissibility (hψ.toLp ψ)).toReal : ℂ) * ∫ t, f t * conj (g t) := by
  sorry

/-- README 1.3. **Positive scales**: if the half `ξ > 0` carries half of `C_ψ`, that is
`2 ∫₀^∞ |𝓕ψ(ξ)|²/ξ dξ = C_ψ`, the integral over `a > 0` is `(C_ψ/2) ∫ f conj g`; an adaptation of
the isometry, with the condition of Debnath–Shah, opening of §3.3, p. 106. -/
theorem integral_waveletTransform_mul_conj_pos {ψ f g : ℝ → ℂ} (hψ : MemLp ψ 2 (volume : Measure ℝ))
    (hC : waveletAdmissibility (hψ.toLp ψ) < ⊤)
    (hsym : (2 : ℝ≥0∞) * ∫⁻ ξ in Ioi (0 : ℝ),
        ‖((𝓕 (hψ.toLp ψ) : Lp ℂ 2 (volume : Measure ℝ)) : ℝ → ℂ) ξ‖ₑ ^ 2 / ‖ξ‖ₑ =
      waveletAdmissibility (hψ.toLp ψ))
    (hf : MemLp f 2 (volume : Measure ℝ)) (hg : MemLp g 2 (volume : Measure ℝ)) :
    ∫ q in Ioi (0 : ℝ) ×ˢ (univ : Set ℝ), waveletTransform ψ f q.1 q.2 *
        conj (waveletTransform ψ g q.1 q.2) / (q.1 : ℂ) ^ 2 =
      ((waveletAdmissibility (hψ.toLp ψ)).toReal / 2 : ℂ) * ∫ t, f t * conj (g t) := by
  sorry

/-- README 1.3. **The range and its reproducing kernel**: `F ∈ L²(a^{−2} da db)` is a wavelet
transform if and only if `F(a', b') = ∫∫ F(a, b) K(a', b'; a, b) a^{−2} db da` almost everywhere,
with `K(a', b'; a, b) = C_ψ⁻¹ ⟨ψ_{a,b}, ψ_{a',b'}⟩ = C_ψ⁻¹ W_ψ ψ_{a,b}(a', b')` (Poularikas,
§10.2.1.5, p. 10-7). -/
theorem mem_range_waveletTransform_iff {ψ : ℝ → ℂ} (hψ : MemLp ψ 2 (volume : Measure ℝ))
    (hC : waveletAdmissibility (hψ.toLp ψ) < ⊤) {F : ℝ × ℝ → ℂ}
    (hF : MemLp F 2 ((volume : Measure (ℝ × ℝ)).withDensity fun q ↦ ‖q.1‖ₑ⁻¹ ^ 2)) :
    (∃ f : ℝ → ℂ, MemLp f 2 (volume : Measure ℝ) ∧
        F =ᵐ[volume] fun q ↦ waveletTransform ψ f q.1 q.2) ↔
      ∀ᵐ q' ∂(volume : Measure (ℝ × ℝ)), F q' =
        ((waveletAdmissibility (hψ.toLp ψ)).toReal⁻¹ : ℂ) *
          ∫ q : ℝ × ℝ, F q * waveletTransform ψ (waveletDilate ψ q.1 q.2) q'.1 q'.2 /
            (q.1 : ℂ) ^ 2 := by
  sorry

/-- README 1.4. **The Haar wavelet**: `|𝓕ψ(ξ)| = sin²(πξ/2)/(π|ξ|/2)` for `ξ ≠ 0` and
`C_ψ = 2 log 2` (Debnath–Shah, Example 3.2.1, (3.2.4)–(3.2.6), p. 96). -/
theorem waveletAdmissibility_haar
    (h : MemLp (fun t : ℝ ↦ (Ico (0 : ℝ) (1 / 2)).indicator (fun _ ↦ (1 : ℂ)) t -
      (Ico (1 / 2 : ℝ) 1).indicator (fun _ ↦ (1 : ℂ)) t) 2 (volume : Measure ℝ)) :
    (∀ ξ : ℝ, ξ ≠ 0 → ‖𝓕 (fun t : ℝ ↦ (Ico (0 : ℝ) (1 / 2)).indicator (fun _ ↦ (1 : ℂ)) t -
        (Ico (1 / 2 : ℝ) 1).indicator (fun _ ↦ (1 : ℂ)) t) ξ‖ =
          Real.sin (π * ξ / 2) ^ 2 / (π * |ξ| / 2)) ∧
      waveletAdmissibility (h.toLp _) = ENNReal.ofReal (2 * Real.log 2) := by
  sorry

/-- README 1.4. **The Mexican hat** `ψ(t) = (1 − t²) e^{−t²/2}`:
`𝓕ψ(ξ) = √(2π) (2πξ)² e^{−2π²ξ²}` and `C_ψ = 2π` (Debnath–Shah, Example 3.2.3,
(3.2.11)–(3.2.12), p. 100, rescaled). -/
theorem waveletAdmissibility_mexicanHat
    (h : MemLp (fun t : ℝ ↦ (((1 - t ^ 2) * Real.exp (-(t ^ 2) / 2) : ℝ) : ℂ)) 2
      (volume : Measure ℝ)) :
    (∀ ξ : ℝ, 𝓕 (fun t : ℝ ↦ (((1 - t ^ 2) * Real.exp (-(t ^ 2) / 2) : ℝ) : ℂ)) ξ =
        ((Real.sqrt (2 * π) * (2 * π * ξ) ^ 2 * Real.exp (-(2 * π ^ 2 * ξ ^ 2)) : ℝ) : ℂ)) ∧
      waveletAdmissibility (h.toLp _) = ENNReal.ofReal (2 * π) := by
  sorry

/-! ## Layer 2: the Bessel wavelet transform -/

/-- README 2.2. The **Bessel dilation** `D_a ψ(z) = a^{−(ν+1)} ψ(z/a)`, unitary on `L²(dm_ν)`
for `a > 0`. -/
def besselWaveletDilate (ν : ℝ) (ψ : ℝ → ℂ) (a z : ℝ) : ℂ :=
  ((a ^ (-(ν + 1)) : ℝ) : ℂ) * ψ (z / a)

/-- README 2.2. The **Bessel wavelet transform** `B_ψ f(b, a) = (f # conj(D_a ψ))(b)`, the Hankel
convolution of `f` with the conjugate dilate, which is `∫ f conj(τ_b D_a ψ) dm_ν` for `b > 0`
(Upadhyay–Maurya, Definition 1.9, (1.86), p. 25, in the normalized form). -/
def besselWaveletTransform (ν : ℝ) (ψ f : ℝ → ℂ) (b a : ℝ) : ℂ :=
  hankelConvolution ν f (fun z ↦ conj (besselWaveletDilate ν ψ a z)) b

/-- README 2.2. The **Bessel admissibility constant** `C_{ν,ψ} = ∫₀^∞ |ψ̃(k)|² dk/k ∈ [0, ∞]`. -/
def besselWaveletAdmissibility (ν : ℝ) (ψ : ℝ → ℂ) : ℝ≥0∞ :=
  ∫⁻ k in Ioi (0 : ℝ), ‖hankelTransformNormalized ν ψ k‖ₑ ^ 2 / ‖k‖ₑ

/-- README 2.1. **Parseval's identity for the normalized Hankel transform** on `L¹ ∩ L²(dm_ν)`:
`f̃ ∈ L²(dm_ν)` and `∫ f̃ conj(g̃) dm_ν = ∫ f conj(g) dm_ν`. -/
theorem integral_hankelTransformNormalized_mul_conj {ν : ℝ} (hν : -1 / 2 < ν) {f g : ℝ → ℂ}
    (hf1 : Integrable f (hankelMeasure ν)) (hf2 : MemLp f 2 (hankelMeasure ν))
    (hg1 : Integrable g (hankelMeasure ν)) (hg2 : MemLp g 2 (hankelMeasure ν)) :
    MemLp (hankelTransformNormalized ν f) 2 (hankelMeasure ν) ∧
      ∫ k, hankelTransformNormalized ν f k * conj (hankelTransformNormalized ν g k)
          ∂hankelMeasure ν =
        ∫ r, f r * conj (g r) ∂hankelMeasure ν := by
  sorry

/-- README 2.2. **The transform form of the Bessel wavelet transform**:
`B_ψ f(b, a) = a^{ν+1} ∫ 𝔧_ν(bk) f̃(k) conj(ψ̃(ak)) dm_ν(k)` (Upadhyay–Maurya, (2.10), p. 43, in
the normalized form). -/
theorem besselWaveletTransform_eq_integral {ν : ℝ} (hν : -1 / 2 < ν) {ψ f : ℝ → ℂ}
    (hψ1 : Integrable ψ (hankelMeasure ν)) (hψ2 : MemLp ψ 2 (hankelMeasure ν))
    (hf1 : Integrable f (hankelMeasure ν)) (hf2 : MemLp f 2 (hankelMeasure ν))
    {a : ℝ} (ha : 0 < a) {b : ℝ} (hb : 0 < b) :
    besselWaveletTransform ν ψ f b a = ((a ^ (ν + 1) : ℝ) : ℂ) *
      ∫ k, besselJNormalized ν (b * k) * hankelTransformNormalized ν f k *
        conj (hankelTransformNormalized ν ψ (a * k)) ∂hankelMeasure ν := by
  sorry

/-- README 2.3. **The isometry of the Bessel wavelet transform**: on `(0, ∞)²` with the measure
`dm_ν(b) da`, `B_ψ f conj(B_ψ g) a^{−2ν−3}` is integrable with integral `C_{ν,ψ} ∫ f conj g dm_ν`
(Upadhyay–Maurya, Theorem 2.3, (2.12), p. 44, in the normalized form). -/
theorem integral_besselWaveletTransform_mul_conj {ν : ℝ} (hν : -1 / 2 < ν) {ψ f g : ℝ → ℂ}
    (hψ1 : Integrable ψ (hankelMeasure ν)) (hψ2 : MemLp ψ 2 (hankelMeasure ν))
    (hC : besselWaveletAdmissibility ν ψ < ⊤)
    (hf : MemLp f 2 (hankelMeasure ν)) (hg : MemLp g 2 (hankelMeasure ν)) :
    Integrable (fun q : ℝ × ℝ ↦ besselWaveletTransform ν ψ f q.1 q.2 *
        conj (besselWaveletTransform ν ψ g q.1 q.2) * ((q.2 ^ (-(2 * ν + 3)) : ℝ) : ℂ))
        ((hankelMeasure ν).prod (volume.restrict (Ioi 0))) ∧
      ∫ q, besselWaveletTransform ν ψ f q.1 q.2 * conj (besselWaveletTransform ν ψ g q.1 q.2) *
          ((q.2 ^ (-(2 * ν + 3)) : ℝ) : ℂ) ∂(hankelMeasure ν).prod (volume.restrict (Ioi 0)) =
        ((besselWaveletAdmissibility ν ψ).toReal : ℂ) * ∫ t, f t * conj (g t) ∂hankelMeasure ν := by
  sorry

/-! ## Layer 3: the normalized Bessel function -/

/-- README 3.1. **Poisson's form** of `𝔧_ν` for `Re ν > −1/2` and every complex `z`
(Upadhyay–Sartaj, (4.15), p. 33). -/
theorem besselJNormalized_eq_integral_cos {ν : ℂ} (hν : -1 / 2 < ν.re) (z : ℂ) :
    besselJNormalized ν z = 2 * Gamma (ν + 1) / (Real.sqrt π * Gamma (ν + 1 / 2)) *
      ∫ t in (0 : ℝ)..1, (1 - (t : ℂ) ^ 2) ^ (ν - 1 / 2) * Complex.cos (z * t) := by
  sorry

/-- README 3.2. **Derivative bounds**: `|d^k/dζ^k 𝔧_ν(xζ)| ≤ |x|^k e^{|Im ζ| |x|}` for real `x`
(Upadhyay–Sartaj, Proposition 4.1(1)–(2), p. 34). -/
theorem norm_iteratedDeriv_besselJNormalized_le {ν : ℝ} (hν : -1 / 2 < ν) (k : ℕ) (x : ℝ)
    (ζ : ℂ) :
    ‖iteratedDeriv k (fun w ↦ besselJNormalized ν (x * w)) ζ‖ ≤
      |x| ^ k * Real.exp (|ζ.im| * |x|) := by
  sorry

/-- README 3.2. **Boundedness exactly on the real axis**: `|𝔧_ν(xζ)| ≤ 1` for every real `x` if
and only if `ζ` is real (Upadhyay–Sartaj, Proposition 4.1(3), p. 34). -/
theorem forall_norm_besselJNormalized_le_one_iff {ν : ℝ} (hν : -1 / 2 < ν) (ζ : ℂ) :
    (∀ x : ℝ, ‖besselJNormalized ν (x * ζ)‖ ≤ 1) ↔ ζ.im = 0 := by
  sorry

/-- README 3.3. **The Bessel equation** `u'' + (2ν+1)/t u' = −λ² u` for `u(t) = 𝔧_ν(tλ)`
(Upadhyay–Sartaj, (4.12), p. 33, last variable). -/
theorem besselJNormalized_ode (ν : ℝ) (lam : ℂ) {t : ℝ} (ht : 0 < t) :
    deriv (deriv fun s : ℝ ↦ besselJNormalized ν (s * lam)) t +
        (((2 * ν + 1) / t : ℝ) : ℂ) * deriv (fun s : ℝ ↦ besselJNormalized ν (s * lam)) t =
      -lam ^ 2 * besselJNormalized ν (t * lam) := by
  sorry

/-- README 3.3. **Uniqueness**: a `C²` solution on `[0, ∞)` of the Bessel equation with
`u(0) = 1` and `u'(0) = 0` is `𝔧_ν(tλ)` (Upadhyay–Sartaj, (4.12)–(4.13), p. 33, last
variable). -/
theorem eq_besselJNormalized_of_ode {ν : ℝ} (hν : -1 / 2 < ν) (lam : ℂ) {u : ℝ → ℂ}
    (hu : ContDiffOn ℝ 2 u (Ici 0))
    (hode : ∀ t > 0, deriv (deriv u) t + (((2 * ν + 1) / t : ℝ) : ℂ) * deriv u t =
      -lam ^ 2 * u t)
    (h0 : u 0 = 1) (h1 : derivWithin u (Ici 0) 0 = 0) :
    ∀ t ≥ 0, u t = besselJNormalized ν (t * lam) := by
  sorry

/-! ## Layer 4: the Weinstein transform -/

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

variable (E) in
/-- README 4.1. The **Weinstein measure** `dμ_α = (2π)^{−(d−1)/2} dx' ⊗ dm_α(x_d)` on
`E × (0, ∞)`, `d − 1 = finrank ℝ E`, that is `A_α x_d^{2α+1} dx` with
`A_α = (2π)^{−(d−1)/2} / (2^α Γ(α+1))` (Upadhyay–Sartaj, (4.4)–(4.5), p. 30). -/
def weinsteinMeasure (α : ℝ) : Measure (E × ℝ) :=
  (ENNReal.ofReal ((2 * π) ^ (-(Module.finrank ℝ E : ℝ) / 2)) • (volume : Measure E)).prod
    (hankelMeasure α)

/-- README 4.1. The **Weinstein kernel** `Λ_α(x, ξ) = e^{−i⟨x', ξ'⟩} 𝔧_α(x_d ξ_d)`
(Upadhyay–Sartaj, (4.13), p. 33). -/
def weinsteinKernel (α : ℝ) (x ξ : E × ℝ) : ℂ :=
  cexp (-(I * ⟪x.1, ξ.1⟫)) * besselJNormalized α (x.2 * ξ.2)

variable (E) in
/-- README 4.1. The space `𝒮_*`: functions on `E × ℝ` that agree on `x_d > 0` with a Schwartz
function on `E × ℝ` even in the last variable (Upadhyay–Sartaj, Definition 4.1, p. 29, in the
corrected form). -/
def weinsteinSchwartz : Set (E × ℝ → ℂ) :=
  {φ | ∃ g : 𝓢(E × ℝ, ℂ), (∀ x, g (x.1, -x.2) = g x) ∧ ∀ x, 0 < x.2 → φ x = g x}

/-- README 4.1. The **Weinstein operator** `Δ_α = Δ_{x'} + ∂²_{x_d} + (2α+1)/x_d ∂_{x_d}`
(Upadhyay–Sartaj, (4.9)–(4.11), pp. 32–33). At `x_d = 0` the coefficient is the junk value
`0`. -/
def weinsteinOperator (α : ℝ) (φ : E × ℝ → ℂ) (x : E × ℝ) : ℂ :=
  Δ (fun y : E ↦ φ (y, x.2)) x.1 + deriv (deriv fun t ↦ φ (x.1, t)) x.2 +
    (((2 * α + 1) / x.2 : ℝ) : ℂ) * deriv (fun t ↦ φ (x.1, t)) x.2

/-- README 4.2. The **Weinstein transform** `𝓕_α φ(ξ) = ∫ Λ_α(x, ξ) φ(x) dμ_α(x)`, a Bochner
integral, `0` where the integrand is not integrable (Upadhyay–Sartaj, Definition 4.2, (4.17),
p. 34). -/
def weinsteinTransform (α : ℝ) (φ : E × ℝ → ℂ) (ξ : E × ℝ) : ℂ :=
  ∫ x, weinsteinKernel α x ξ * φ x ∂weinsteinMeasure E α

/-- README 4.5. The **Weinstein translation**
`τ_x φ(y) = ∫ φ(x' + y', z) D_α(x_d, y_d, z) dm_α(z)`: translation in `x'` and translation by the
triangle kernel in `x_d`. Upadhyay–Sartaj's translation (4.31)–(4.32), p. 39, is `φ(x' − y', ·)`
in `x'`; this one composes it with `y' ↦ −y'`. -/
def weinsteinTranslation (α : ℝ) (x : E × ℝ) (φ : E × ℝ → ℂ) (y : E × ℝ) : ℂ :=
  ∫ z, φ (x.1 + y.1, z) * (hankelTriangleKernel α x.2 y.2 z : ℂ) ∂hankelMeasure α

/-- README 4.5. The **Weinstein convolution** `(φ ∗_α ψ)(x) = ∫ τ_x φ(−y', y_d) ψ(y) dμ_α(y)`
(Upadhyay–Sartaj, Definition 4.5, (4.30), p. 39, where the reflection in `y'` is part of their
translation). -/
def weinsteinConvolution (α : ℝ) (φ ψ : E × ℝ → ℂ) (x : E × ℝ) : ℂ :=
  ∫ y, weinsteinTranslation α x φ (-y.1, y.2) * ψ y ∂weinsteinMeasure E α

/-- README 4.1. **Density of `𝒮_*` in `L^p_α`** for `1 ≤ p < ∞` (Upadhyay–Sartaj, Theorem 4.1,
p. 31). -/
theorem dense_weinsteinSchwartz {α : ℝ} (hα : -1 / 2 < α) {p : ℝ≥0∞} [Fact (1 ≤ p)]
    (hp : p ≠ ⊤) :
    Dense {F : Lp ℂ p (weinsteinMeasure E α) |
      ∃ φ ∈ weinsteinSchwartz E, (F : E × ℝ → ℂ) =ᵐ[weinsteinMeasure E α] φ} := by
  sorry

/-- README 4.2. **Continuity and the `L¹ → L^∞` bound** (Upadhyay–Sartaj, Proposition 4.3,
p. 35). -/
theorem continuous_weinsteinTransform {α : ℝ} (hα : -1 / 2 < α) {φ : E × ℝ → ℂ}
    (hφ : Integrable φ (weinsteinMeasure E α)) :
    Continuous (weinsteinTransform α φ) ∧
      ∀ ξ, ‖weinsteinTransform α φ ξ‖ ≤ ∫ x, ‖φ x‖ ∂weinsteinMeasure E α := by
  sorry

/-- README 4.2. **The multiplication formula** (Upadhyay–Sartaj, Proposition 4.4, (4.19),
p. 36). -/
theorem integral_weinsteinTransform_mul {α : ℝ} (hα : -1 / 2 < α) {φ ψ : E × ℝ → ℂ}
    (hφ : Integrable φ (weinsteinMeasure E α)) (hψ : Integrable ψ (weinsteinMeasure E α)) :
    ∫ ξ, weinsteinTransform α φ ξ * ψ ξ ∂weinsteinMeasure E α =
      ∫ x, φ x * weinsteinTransform α ψ x ∂weinsteinMeasure E α := by
  sorry

/-- README 4.2. **Riemann–Lebesgue**: `𝓕_α φ(ξ) → 0` as `|ξ| → ∞`. -/
theorem tendsto_weinsteinTransform_cocompact {α : ℝ} (hα : -1 / 2 < α) {φ : E × ℝ → ℂ}
    (hφ : Integrable φ (weinsteinMeasure E α)) :
    Tendsto (weinsteinTransform α φ) (cocompact (E × ℝ)) (𝓝 0) := by
  sorry

/-- README 4.3. **The Gaussian**:
`𝓕_α[e^{−t|x|²}](ξ) = (2t)^{−(α + (d+1)/2)} e^{−|ξ|²/(4t)}`, with `d + 1 = finrank ℝ E + 2`
(Upadhyay–Sartaj, Example, p. 35). -/
theorem weinsteinTransform_gaussian {α : ℝ} (hα : -1 / 2 < α) {t : ℝ} (ht : 0 < t)
    (ξ : E × ℝ) :
    weinsteinTransform α (fun x ↦ ((Real.exp (-(t * (‖x.1‖ ^ 2 + x.2 ^ 2))) : ℝ) : ℂ)) ξ =
      (((2 * t) ^ (-(α + ((Module.finrank ℝ E : ℝ) + 2) / 2)) *
        Real.exp (-((‖ξ.1‖ ^ 2 + ξ.2 ^ 2) / (4 * t))) : ℝ) : ℂ) := by
  sorry

/-- README 4.3. **The operational rules**: for `φ ∈ 𝒮_*` and `k ≥ 0`,
`𝓕_α(Δ_α^k φ)(ξ) = (−|ξ|²)^k 𝓕_α φ(ξ)` and, for `ξ_d > 0`,
`Δ_α^k (𝓕_α φ)(ξ) = 𝓕_α((−|x|²)^k φ)(ξ)` (Upadhyay–Sartaj, Proposition 4.5, (4.20)–(4.21),
p. 36). -/
theorem weinsteinTransform_iterate_weinsteinOperator {α : ℝ} (hα : -1 / 2 < α)
    {φ : E × ℝ → ℂ} (hφ : φ ∈ weinsteinSchwartz E) (k : ℕ) (ξ : E × ℝ) :
    weinsteinTransform α ((weinsteinOperator α)^[k] φ) ξ =
        (-((‖ξ.1‖ ^ 2 + ξ.2 ^ 2 : ℝ) : ℂ)) ^ k * weinsteinTransform α φ ξ ∧
      (0 < ξ.2 → (weinsteinOperator α)^[k] (weinsteinTransform α φ) ξ =
        weinsteinTransform α (fun x ↦ (-((‖x.1‖ ^ 2 + x.2 ^ 2 : ℝ) : ℂ)) ^ k * φ x) ξ) := by
  sorry

/-- README 4.4. **Inversion on `L¹_α`** (Upadhyay–Sartaj, (4.18), p. 34). -/
theorem weinsteinTransform_inversion {α : ℝ} (hα : -1 / 2 < α) {φ : E × ℝ → ℂ}
    (hφ : Integrable φ (weinsteinMeasure E α))
    (hFφ : Integrable (weinsteinTransform α φ) (weinsteinMeasure E α)) :
    ∀ᵐ x ∂weinsteinMeasure E α, φ x =
      ∫ ξ, conj (weinsteinKernel α x ξ) * weinsteinTransform α φ ξ ∂weinsteinMeasure E α := by
  sorry

/-- README 4.4. **`𝓕_α` maps `𝒮_*` onto itself**, with inverse
`𝓕_α⁻¹ φ(ξ) = 𝓕_α φ(−ξ', ξ_d)` (Upadhyay–Sartaj, Theorem 4.2, (4.22), p. 37). -/
theorem weinsteinTransform_mem_weinsteinSchwartz {α : ℝ} (hα : -1 / 2 < α) {φ : E × ℝ → ℂ}
    (hφ : φ ∈ weinsteinSchwartz E) :
    weinsteinTransform α φ ∈ weinsteinSchwartz E ∧
      ∀ x : E × ℝ, 0 < x.2 →
        weinsteinTransform α (fun ξ ↦ weinsteinTransform α φ (-ξ.1, ξ.2)) x = φ x := by
  sorry

/-- README 4.4. **Plancherel**: `𝓕_α` extends from `𝒮_*` to a linear isometry equivalence of
`L²_α` (Upadhyay–Sartaj, Proposition 4.6 and Theorem 4.3, pp. 37–38). -/
theorem exists_linearIsometryEquiv_eq_weinsteinTransform {α : ℝ} (hα : -1 / 2 < α) :
    ∃ U : Lp ℂ 2 (weinsteinMeasure E α) ≃ₗᵢ[ℂ] Lp ℂ 2 (weinsteinMeasure E α),
      ∀ φ ∈ weinsteinSchwartz E, ∀ hφ : MemLp φ 2 (weinsteinMeasure E α),
        (U (hφ.toLp φ) : E × ℝ → ℂ) =ᵐ[weinsteinMeasure E α] weinsteinTransform α φ := by
  sorry

/-- README 4.5. **The translation is a contraction of `L^p_α`** for `1 ≤ p ≤ ∞`. -/
theorem eLpNorm_weinsteinTranslation_le {α : ℝ} (hα : -1 / 2 < α) {p : ℝ≥0∞} (hp : 1 ≤ p)
    {x : E × ℝ} (hx : 0 < x.2) {φ : E × ℝ → ℂ} (hφ : MemLp φ p (weinsteinMeasure E α)) :
    eLpNorm (weinsteinTranslation α x φ) p (weinsteinMeasure E α) ≤
      eLpNorm φ p (weinsteinMeasure E α) := by
  sorry

/-- README 4.5. **The transform of a translate**:
`𝓕_α(τ_x φ)(ξ) = e^{+i⟨x', ξ'⟩} 𝔧_α(x_d ξ_d) 𝓕_α φ(ξ)` (Upadhyay–Sartaj, Lemma 4.2, (4.34),
p. 39, for the translation here; for theirs the factor is `e^{−i⟨x', ξ'⟩}` and `ξ'` is reflected,
which their (4.34) omits). -/
theorem weinsteinTransform_weinsteinTranslation {α : ℝ} (hα : -1 / 2 < α) {x : E × ℝ}
    (hx : 0 < x.2) {φ : E × ℝ → ℂ} (hφ : Integrable φ (weinsteinMeasure E α)) (ξ : E × ℝ) :
    weinsteinTransform α (weinsteinTranslation α x φ) ξ =
      cexp (I * ⟪x.1, ξ.1⟫) * besselJNormalized α (x.2 * ξ.2) * weinsteinTransform α φ ξ := by
  sorry

/-- README 4.5. **The convolution theorem**: for `φ, ψ ∈ L¹_α`, `φ ∗_α ψ ∈ L¹_α` and
`𝓕_α(φ ∗_α ψ) = 𝓕_α φ · 𝓕_α ψ` (Upadhyay–Sartaj, Theorems 4.5–4.6, (4.38), pp. 40–41). -/
theorem weinsteinTransform_weinsteinConvolution {α : ℝ} (hα : -1 / 2 < α) {φ ψ : E × ℝ → ℂ}
    (hφ : Integrable φ (weinsteinMeasure E α)) (hψ : Integrable ψ (weinsteinMeasure E α)) :
    Integrable (weinsteinConvolution α φ ψ) (weinsteinMeasure E α) ∧
      ∀ ξ, weinsteinTransform α (weinsteinConvolution α φ ψ) ξ =
        weinsteinTransform α φ ξ * weinsteinTransform α ψ ξ := by
  sorry

/-- README 4.5. **Young's inequality** for `1/p + 1/q = 1/r + 1` (Upadhyay–Sartaj,
Proposition 4.7(3), (4.41), p. 42). -/
theorem eLpNorm_weinsteinConvolution_le {α : ℝ} (hα : -1 / 2 < α) {p q r : ℝ≥0∞}
    (hp : 1 ≤ p) (hq : 1 ≤ q) (hpqr : p⁻¹ + q⁻¹ = r⁻¹ + 1) {φ ψ : E × ℝ → ℂ}
    (hφ : MemLp φ p (weinsteinMeasure E α)) (hψ : MemLp ψ q (weinsteinMeasure E α)) :
    eLpNorm (weinsteinConvolution α φ ψ) r (weinsteinMeasure E α) ≤
      eLpNorm φ p (weinsteinMeasure E α) * eLpNorm ψ q (weinsteinMeasure E α) := by
  sorry

end TauCetiRoadmap.ContinuousWaveletAndWeinsteinTransforms
