import Mathlib

/-!
# Integral Transforms: Fourier Cosine, Sine and Hankel Transforms

This file is not the roadmap. The roadmap is `README.md`; this file states, with `sorry` proofs,
the headlines of the README that carry a Lean name, so that the statements are checked by Lean.
It is not an exhaustive acceptance test: the README's prose headlines are targets of the same
standing.

Headline theorems:
- Layer 1: `fourierCos_eq_fourier`, `fourierSin_eq_fourier`, `tendsto_fourierCos_inversion`,
  `tendsto_fourierSin_inversion`, `existsUnique_unitary_fourierCos`,
  `existsUnique_unitary_fourierSin`, `fourierCos_cosineConvolution`, `fourierCos_exp_neg`,
  `fourierSin_exp_neg`, `fourierCos_inv_sq_add_sq`, `tendsto_fourierSin_div_sq_add_sq`.
- Layer 2: `exists_sqrt_mul_norm_besselJ_le`, `norm_hankelTransform_le`,
  `continuousOn_hankelTransform`, `tendsto_integral_hankelTransform_mul_besselJ`,
  `integral_mul_hankelTransform_comm`.
- Layer 3: `hankelTransform_deriv`, `hankelTransform_besselOperator`.
- Layer 4: `hankelTransform_cpow_mul_exp`, `tendsto_integral_besselJ_mul_besselJ_cpow`.
- Layer 5: `integral_besselJNormalized_mul_hankelTriangleKernel`,
  `hankelTransformNormalized_hankelTranslation`, `eLpNorm_hankelTranslation_le`,
  `hankelConvolution_ae_eq_integral_hankelTranslation`,
  `hankelTransformNormalized_hankelConvolution`, `eLpNorm_hankelConvolution_le`.
- Layer 6: `finiteHankelTransform_besselOperator`.

Owned definitions: `fourierCos`, `fourierSin`, `besselJNormalized`, `hankelMeasure`,
`hankelTriangleKernel`, `hankelTransformNormalized`, `hankelTranslation`, `hankelConvolution`,
`finiteHankelTransform`.

Verbatim copy: `hankelTransform`, from the roadmap SpecialFunctionsMotionGroupsBessel, README 5.2.

Prose headlines of the README, without a Lean name because each is a one-step corollary of a stated
theorem or of a supplier: the bounds, continuity and decay of the cosine and sine transforms (1.1,
the bridge and the `L¹ → C₀` operator); the dilation rules (1.1, a substitution); the Parseval forms
(1.3, Tau Ceti's `MeasureTheory.Integrable.integral_inner_fourier_fourier`, not imported here, with
the bridge); the sine–sine convolution form (1.4, the cosine theorem for odd extensions); the
Gaussian pairs (1.5, the bridge); the orders `±1/2` of the Hankel transform (2.1, closed forms of
`J_{∓1/2}`); the scaling and recurrence rules and the order-one derivative rule (3.1, a
substitution, DLMF 10.6.1 and the case `ν = 1`); the simplified conditions for the Bessel operator
(3.2, asymptotics of `J_ν`); the special cases and complex `a` of the Ferrers form (4.1,
specialization and the identity theorem); `b > a` and the special cases of the Weber–Schafheitlin
integral (4.2, exchange and specialization); the bridge of the normalized transform (5.1, an
identity of kernels); the convolution as a superposition of translates (5.1, the two definitions);
the normalization, symmetry and positivity of the triangle kernel (5.2, the case `t = 0`); and the
`L¹` bound for the Hankel convolution (5.3, the case `p = q = r = 1`). The bullets marked consumed
in the README are not targets.
-/

noncomputable section

namespace TauCetiRoadmap.FourierCosineSineAndHankelTransforms

open MeasureTheory Filter Topology Set Complex
open scoped Real FourierTransform ENNReal

/-! ## Mathlib suppliers named in the README -/

#check @Real.fourier_mul_convolution_eq
#check @integral_comp_mul_left_Ioi
#check @Complex.besselJ
#check @Complex.Gamma
#check @Complex.regularizedGaussHGFun
#check @Complex.regularizedHGFun
#check @BoundedVariationOn

/-! ## Layer 1: the Fourier cosine and sine transforms -/

/-- README 1.1. The **Fourier cosine transform** `𝓕_c f(ξ) = 2 ∫₀^∞ f(x) cos(2πxξ) dx`, the
normalization in which `𝓕_c` is its own inverse (Debnath–Bhatta (2.13.1), p. 98, rescaled). The
Bochner integral is `0` where the integrand is not integrable. -/
def fourierCos (f : ℝ → ℂ) (ξ : ℝ) : ℂ :=
  2 * ∫ x in Ioi (0 : ℝ), (Real.cos (2 * π * x * ξ) : ℂ) * f x

/-- README 1.1. The **Fourier sine transform** `𝓕_s f(ξ) = 2 ∫₀^∞ f(x) sin(2πxξ) dx`
(Debnath–Bhatta (2.13.3), p. 98, rescaled). The Bochner integral is `0` where the integrand is
not integrable. -/
def fourierSin (f : ℝ → ℂ) (ξ : ℝ) : ℂ :=
  2 * ∫ x in Ioi (0 : ℝ), (Real.sin (2 * π * x * ξ) : ℂ) * f x

/-- README 1.1. The cosine transform is the Fourier transform of the even extension. -/
theorem fourierCos_eq_fourier {f : ℝ → ℂ} (hf : IntegrableOn f (Ioi 0)) (ξ : ℝ) :
    fourierCos f ξ = 𝓕 (fun x : ℝ => f |x|) ξ := by
  sorry

/-- README 1.1. The sine transform is `i` times the Fourier transform of the odd extension. -/
theorem fourierSin_eq_fourier {f : ℝ → ℂ} (hf : IntegrableOn f (Ioi 0)) (ξ : ℝ) :
    fourierSin f ξ = I * 𝓕 (fun x : ℝ => (Real.sign x : ℂ) * f |x|) ξ := by
  sorry

/-- README 1.2. **Cosine inversion** at a point of local bounded variation (Debnath–Bhatta
(2.13.2), p. 98, rescaled). -/
theorem tendsto_fourierCos_inversion {f : ℝ → ℂ} (hf : IntegrableOn f (Ioi 0)) {x : ℝ}
    (hx : 0 < x) (hbv : ∃ δ > 0, BoundedVariationOn f (Icc (x - δ) (x + δ))) {fm fp : ℂ}
    (hm : Tendsto f (𝓝[<] x) (𝓝 fm)) (hp : Tendsto f (𝓝[>] x) (𝓝 fp)) :
    Tendsto (fun R : ℝ => 2 * ∫ ξ in (0 : ℝ)..R, (Real.cos (2 * π * x * ξ) : ℂ) * fourierCos f ξ)
      atTop (𝓝 ((fm + fp) / 2)) := by
  sorry

/-- README 1.2. **Sine inversion** at a point of local bounded variation (Debnath–Bhatta
(2.13.4), p. 98, rescaled). -/
theorem tendsto_fourierSin_inversion {f : ℝ → ℂ} (hf : IntegrableOn f (Ioi 0)) {x : ℝ}
    (hx : 0 < x) (hbv : ∃ δ > 0, BoundedVariationOn f (Icc (x - δ) (x + δ))) {fm fp : ℂ}
    (hm : Tendsto f (𝓝[<] x) (𝓝 fm)) (hp : Tendsto f (𝓝[>] x) (𝓝 fp)) :
    Tendsto (fun R : ℝ => 2 * ∫ ξ in (0 : ℝ)..R, (Real.sin (2 * π * x * ξ) : ℂ) * fourierSin f ξ)
      atTop (𝓝 ((fm + fp) / 2)) := by
  sorry

/-- README 1.3. **The unitary cosine transform** of `L²(0, ∞)`: exactly one unitary involution
agrees with `fourierCos` on `L¹ ∩ L²` (Debnath–Bhatta (2.14.9), p. 102, for the isometry). It is the
Hankel transform on `L²` of SpecialFunctionsMotionGroupsBessel, README 5.2, at `ν = -1/2`, up to the
changes of variable of README 1.3. -/
theorem existsUnique_unitary_fourierCos :
    ∃! U : Lp ℂ 2 (volume.restrict (Ioi (0 : ℝ))) ≃ₗᵢ[ℂ] Lp ℂ 2 (volume.restrict (Ioi (0 : ℝ))),
      (∀ g, U (U g) = g) ∧
      ∀ (f : ℝ → ℂ) (_ : IntegrableOn f (Ioi 0)) (hf : MemLp f 2 (volume.restrict (Ioi 0))),
        U (hf.toLp f) =ᵐ[volume.restrict (Ioi 0)] fourierCos f := by
  sorry

/-- README 1.3. **The unitary sine transform** of `L²(0, ∞)`: exactly one unitary involution agrees
with `fourierSin` on `L¹ ∩ L²` (Debnath–Bhatta (2.14.12), p. 103, for the isometry). It is the case
`ν = 1/2`. -/
theorem existsUnique_unitary_fourierSin :
    ∃! U : Lp ℂ 2 (volume.restrict (Ioi (0 : ℝ))) ≃ₗᵢ[ℂ] Lp ℂ 2 (volume.restrict (Ioi (0 : ℝ))),
      (∀ g, U (U g) = g) ∧
      ∀ (f : ℝ → ℂ) (_ : IntegrableOn f (Ioi 0)) (hf : MemLp f 2 (volume.restrict (Ioi 0))),
        U (hf.toLp f) =ᵐ[volume.restrict (Ioi 0)] fourierSin f := by
  sorry

/-- README 1.4. **The cosine convolution theorem** (Debnath–Bhatta, Theorem 2.14.2, (2.14.7),
p. 101, rescaled). -/
theorem fourierCos_cosineConvolution {f g : ℝ → ℂ} (hf : IntegrableOn f (Ioi 0))
    (hg : IntegrableOn g (Ioi 0)) (ξ : ℝ) :
    fourierCos (fun x => ∫ y in Ioi (0 : ℝ), f y * (g (x + y) + g |x - y|)) ξ =
      fourierCos f ξ * fourierCos g ξ := by
  sorry

/-- README 1.5. Cosine transform of `e^{−2πax}`, `Re a > 0` (Debnath–Bhatta, Example 2.13.1,
pp. 98–99, rescaled). -/
theorem fourierCos_exp_neg {a : ℂ} (ha : 0 < a.re) (ξ : ℝ) :
    fourierCos (fun x : ℝ => exp (-(2 * π * a * x))) ξ = a / (π * (a ^ 2 + ξ ^ 2)) := by
  sorry

/-- README 1.5. Sine transform of `e^{−2πax}`, `Re a > 0` (Debnath–Bhatta, Example 2.13.1,
pp. 98–99, rescaled). -/
theorem fourierSin_exp_neg {a : ℂ} (ha : 0 < a.re) (ξ : ℝ) :
    fourierSin (fun x : ℝ => exp (-(2 * π * a * x))) ξ = ξ / (π * (a ^ 2 + ξ ^ 2)) := by
  sorry

/-- README 1.5. Cosine transform of `(x² + a²)⁻¹`, `Re a > 0`, `ξ ≥ 0` (Debnath–Bhatta,
Example 2.13.1, p. 99, rescaled). -/
theorem fourierCos_inv_sq_add_sq {a : ℂ} (ha : 0 < a.re) {ξ : ℝ} (hξ : 0 ≤ ξ) :
    fourierCos (fun x : ℝ => ((x : ℂ) ^ 2 + a ^ 2)⁻¹) ξ =
      π / a * exp (-(2 * π * a * ξ)) := by
  sorry

/-- README 1.5. The improper sine integral of `x/(x² + a²)`, `Re a > 0`, `ξ > 0`
(Debnath–Bhatta, Example 2.13.1, p. 99, rescaled). -/
theorem tendsto_fourierSin_div_sq_add_sq {a : ℂ} (ha : 0 < a.re) {ξ : ℝ} (hξ : 0 < ξ) :
    Tendsto (fun R : ℝ => 2 * ∫ x in (0 : ℝ)..R,
        (Real.sin (2 * π * x * ξ) : ℂ) * ((x : ℂ) / ((x : ℂ) ^ 2 + a ^ 2)))
      atTop (𝓝 (π * exp (-(2 * π * a * ξ)))) := by
  sorry

/-! ## Layer 2: the Hankel transform on `r^{1/2} L¹` -/

/-- Verbatim copy of `hankelTransform` from the roadmap SpecialFunctionsMotionGroupsBessel,
README 5.2, whose docstring reads: README 5.2. The Hankel transform of order `ν`,
`(H_ν φ)(R) = ∫₀^∞ φ(r) J_ν(R r) r dr`. -/
def hankelTransform (ν : ℂ) (φ : ℝ → ℂ) (R : ℝ) : ℂ :=
  ∫ r in Ioi (0 : ℝ), φ r * besselJ ν (R * r) * r

/-- README 2.1. **The kernel bound** `sup_{x > 0} x^{1/2} |J_ν(x)| < ∞` for complex `ν`
with `Re ν ≥ −1/2` (Sneddon (5-2-8), p. 301, for real `ν`). -/
theorem exists_sqrt_mul_norm_besselJ_le {ν : ℂ} (hν : -1 / 2 ≤ ν.re) :
    ∃ A : ℝ, ∀ x : ℝ, 0 < x → Real.sqrt x * ‖besselJ ν (x : ℂ)‖ ≤ A := by
  sorry

/-- README 2.1. **Absolute convergence and the bound** for `r^{1/2} f ∈ L¹(0, ∞)`
(Sneddon §5-2, p. 301). -/
theorem norm_hankelTransform_le {ν : ℂ} (hν : -1 / 2 ≤ ν.re) :
    ∃ A : ℝ, 0 ≤ A ∧ ∀ f : ℝ → ℂ, IntegrableOn (fun r => (Real.sqrt r : ℂ) * f r) (Ioi 0) →
      ∀ k : ℝ, 0 < k →
        IntegrableOn (fun r : ℝ => f r * besselJ ν (k * r) * r) (Ioi 0) ∧
        ‖hankelTransform ν f k‖ ≤ A / Real.sqrt k * ∫ r in Ioi 0, Real.sqrt r * ‖f r‖ := by
  sorry

/-- README 2.1. **Continuity** of the Hankel transform on `(0, ∞)`. -/
theorem continuousOn_hankelTransform {ν : ℂ} (hν : -1 / 2 ≤ ν.re) {f : ℝ → ℂ}
    (hf : IntegrableOn (fun r => (Real.sqrt r : ℂ) * f r) (Ioi 0)) :
    ContinuousOn (hankelTransform ν f) (Ioi 0) := by
  sorry

/-- README 2.2. **Hankel inversion** at a point of local bounded variation (Sneddon, Theorem 1
of §5-3, p. 309; Lebedev (5.14.11), p. 130). -/
theorem tendsto_integral_hankelTransform_mul_besselJ {ν : ℝ} (hν : -1 / 2 ≤ ν) {f : ℝ → ℂ}
    (hf : IntegrableOn (fun r => (Real.sqrt r : ℂ) * f r) (Ioi 0)) {r₀ : ℝ} (hr₀ : 0 < r₀)
    (hbv : ∃ δ > 0, BoundedVariationOn f (Icc (r₀ - δ) (r₀ + δ))) {fm fp : ℂ}
    (hm : Tendsto f (𝓝[<] r₀) (𝓝 fm)) (hp : Tendsto f (𝓝[>] r₀) (𝓝 fp)) :
    Tendsto (fun K : ℝ => ∫ k in (0 : ℝ)..K, hankelTransform ν f k * besselJ ν (k * r₀) * k)
      atTop (𝓝 ((fm + fp) / 2)) := by
  sorry

/-- README 2.3. **The Parseval relation** (Upadhyay–Maurya, Theorem 1.22, (1.77), p. 24). -/
theorem integral_mul_hankelTransform_comm {ν : ℝ} (hν : -1 / 2 ≤ ν) {f g : ℝ → ℂ}
    (hf : IntegrableOn (fun r => (Real.sqrt r : ℂ) * f r) (Ioi 0))
    (hg : IntegrableOn (fun k => (Real.sqrt k : ℂ) * g k) (Ioi 0)) :
    ∫ r in Ioi (0 : ℝ), f r * hankelTransform ν g r * r =
      ∫ k in Ioi (0 : ℝ), hankelTransform ν f k * g k * k := by
  sorry

/-! ## Layer 3: operational rules -/

/-- README 3.1. **The derivative rule** (Sneddon (5-4-2), p. 310). -/
theorem hankelTransform_deriv {ν : ℂ} (hν : ν ≠ 0) {f f' : ℝ → ℂ} {k : ℝ} (hk : 0 < k)
    (hf : ∀ r ∈ Ioi (0 : ℝ), HasDerivAt f (f' r) r)
    (h' : IntegrableOn (fun r : ℝ => f' r * besselJ ν (k * r) * r) (Ioi 0))
    (h₁ : IntegrableOn (fun r : ℝ => f r * besselJ (ν - 1) (k * r) * r) (Ioi 0))
    (h₂ : IntegrableOn (fun r : ℝ => f r * besselJ (ν + 1) (k * r) * r) (Ioi 0))
    (h0 : Tendsto (fun r : ℝ => f r * besselJ ν (k * r) * r) (𝓝[>] 0) (𝓝 0))
    (hinf : Tendsto (fun r : ℝ => f r * besselJ ν (k * r) * r) atTop (𝓝 0)) :
    hankelTransform ν f' k =
      k / (2 * ν) *
        ((ν - 1) * hankelTransform (ν + 1) f k - (ν + 1) * hankelTransform (ν - 1) f k) := by
  sorry

/-- README 3.2. **The Bessel operator** `Δ_ν f = f'' + r⁻¹ f' − ν² r⁻² f` with its boundary
term (Debnath–Bhatta, Theorem 7.3.4, (7.3.10), p. 349; Sneddon (5-4-8), p. 312). -/
theorem hankelTransform_besselOperator {ν : ℂ} {f f' f'' : ℝ → ℂ} {k : ℝ} (hk : 0 < k)
    (hf : ∀ r ∈ Ioi (0 : ℝ), HasDerivAt f (f' r) r)
    (hf' : ∀ r ∈ Ioi (0 : ℝ), HasDerivAt f' (f'' r) r)
    (h₁ : IntegrableOn (fun r : ℝ => f r * besselJ ν (k * r) * r) (Ioi 0))
    (h₂ : IntegrableOn (fun r : ℝ =>
      (f'' r + f' r / r - ν ^ 2 / (r : ℂ) ^ 2 * f r) * besselJ ν (k * r) * r) (Ioi 0))
    (h0 : Tendsto (fun r : ℝ => (r : ℂ) *
      (f' r * besselJ ν (k * r) - k * f r * deriv (besselJ ν) (k * r))) (𝓝[>] 0) (𝓝 0))
    (hinf : Tendsto (fun r : ℝ => (r : ℂ) *
      (f' r * besselJ ν (k * r) - k * f r * deriv (besselJ ν) (k * r))) atTop (𝓝 0)) :
    hankelTransform ν (fun r => f'' r + f' r / r - ν ^ 2 / (r : ℂ) ^ 2 * f r) k =
      -(k : ℂ) ^ 2 * hankelTransform ν f k := by
  sorry

/-! ## Layer 4: two integrals -/

/-- README 4.1. **The Ferrers form** `H_ν[r^{μ−1} e^{−ar}](k) =
Γ(μ+ν+1) (a²+k²)^{−(μ+1)/2} 𝖯_μ^{−ν}(a/√(a²+k²))`, with the Ferrers function written through
the regularized `₂F₁` (Oberhettinger 1972, entry 5.6, p. 45). -/
theorem hankelTransform_cpow_mul_exp {μ ν : ℂ} (hμν : -1 < (μ + ν).re) {a k : ℝ}
    (ha : 0 < a) (hk : 0 < k) :
    hankelTransform ν (fun r => (r : ℂ) ^ (μ - 1) * Real.exp (-(a * r))) k =
      Gamma (μ + ν + 1) * ((a ^ 2 + k ^ 2 : ℝ) : ℂ) ^ (-(μ + 1) / 2) *
        (((Real.sqrt (a ^ 2 + k ^ 2) + a) / (Real.sqrt (a ^ 2 + k ^ 2) - a) : ℝ) : ℂ) ^
          (-ν / 2) *
        regularizedGaussHGFun (μ + 1) (-μ) (ν + 1)
          (((Real.sqrt (a ^ 2 + k ^ 2) - a) / (2 * Real.sqrt (a ^ 2 + k ^ 2)) : ℝ) : ℂ) := by
  sorry

/-- README 4.2. **The Weber–Schafheitlin integral** for `0 < b < a` and
`−1 < Re λ < Re(μ + ν + 1)`, as a limit of truncated integrals (Erdélyi et al., *Tables of
Integral Transforms*, vol. 2, 8.11 (9), p. 48; DLMF 10.22.56 with `(μ, a)` and `(ν, b)`
exchanged). -/
theorem tendsto_integral_besselJ_mul_besselJ_cpow {μ ν lam : ℂ} (h₀ : -1 < lam.re)
    (h₁ : lam.re < (μ + ν + 1).re) {a b : ℝ} (hb : 0 < b) (hba : b < a) :
    Tendsto (fun R : ℝ => ∫ t in (0 : ℝ)..R,
        besselJ μ (a * t) * besselJ ν (b * t) * (t : ℂ) ^ (-lam))
      atTop (𝓝 ((b : ℂ) ^ ν * Gamma ((μ + ν - lam + 1) / 2) /
        ((2 : ℂ) ^ lam * (a : ℂ) ^ (ν - lam + 1) * Gamma ((μ - ν + lam + 1) / 2)) *
          regularizedGaussHGFun ((μ + ν - lam + 1) / 2) ((ν - μ - lam + 1) / 2) (ν + 1)
            (((b / a) ^ 2 : ℝ) : ℂ))) := by
  sorry

/-! ## Layer 5: Hankel translation and convolution -/

/-- README 5.1. The **normalized Bessel function** `𝔧_ν(z) = Γ(ν+1) ₀𝐅₁(; ν+1; −z²/4)`, entire in
`z`, equal to `Γ(ν+1) (2/z)^ν J_ν(z)` for `z ≠ 0` and to `1` at `z = 0` when `Γ(ν+1) ≠ 0`. -/
def besselJNormalized (ν z : ℂ) : ℂ :=
  Gamma (ν + 1) * regularizedHGFun 0 {ν + 1} (-(z / 2) ^ 2)

/-- README 5.1. The measure `dm_ν = r^{2ν+1} dr / (2^ν Γ(ν+1))` on `(0, ∞)` (Upadhyay–Maurya,
§4.2, p. 66, with their `μ = ν + 1/2`). -/
def hankelMeasure (ν : ℝ) : Measure ℝ :=
  (volume.restrict (Ioi 0)).withDensity fun r =>
    ENNReal.ofReal (r ^ (2 * ν + 1) / (2 ^ ν * Real.Gamma (ν + 1)))

/-- README 5.1. The **triangle kernel**
`D_ν(x, y, z) = 2^{3ν−1} Γ(ν+1)² / (Γ(ν+1/2) √π) · (xyz)^{−2ν} Δ^{2ν−1}` for
`|x − y| < z < x + y`, where `Δ` is the area of the triangle with sides `x, y, z` (Heron), and `0`
otherwise (Upadhyay–Maurya (4.7), p. 67, with their `μ = ν + 1/2`). -/
def hankelTriangleKernel (ν x y z : ℝ) : ℝ :=
  if |x - y| < z ∧ z < x + y then
    2 ^ (3 * ν - 1) * Real.Gamma (ν + 1) ^ 2 / (Real.Gamma (ν + 1 / 2) * Real.sqrt π) *
      (x * y * z) ^ (-2 * ν) *
        (Real.sqrt ((x + y + z) * (-x + y + z) * (x - y + z) * (x + y - z)) / 4) ^ (2 * ν - 1)
  else 0

/-- README 5.1. The **normalized Hankel transform** `f̃(k) = ∫ f(r) 𝔧_ν(kr) dm_ν(r)`. -/
def hankelTransformNormalized (ν : ℝ) (f : ℝ → ℂ) (k : ℝ) : ℂ :=
  ∫ r, besselJNormalized ν (k * r) * f r ∂hankelMeasure ν

/-- README 5.1. The **Hankel translation** `τ_y f(x) = ∫ f(z) D_ν(x, y, z) dm_ν(z)`, read for
`x, y > 0`. The Bochner integral is `0` where the integrand is not integrable. -/
def hankelTranslation (ν y : ℝ) (f : ℝ → ℂ) (x : ℝ) : ℂ :=
  ∫ z, f z * hankelTriangleKernel ν x y z ∂hankelMeasure ν

/-- README 5.1. The **Hankel convolution**
`(f # g)(x) = ∫∫ f(y) g(z) D_ν(x, y, z) dm_ν(z) dm_ν(y)`, an iterated Bochner integral. -/
def hankelConvolution (ν : ℝ) (f g : ℝ → ℂ) (x : ℝ) : ℂ :=
  ∫ y, ∫ z, f y * g z * hankelTriangleKernel ν x y z ∂hankelMeasure ν ∂hankelMeasure ν

/-- README 5.2. **The product formula** `∫ 𝔧_ν(zt) D_ν(x, y, z) dm_ν(z) = 𝔧_ν(xt) 𝔧_ν(yt)`
(Upadhyay–Maurya (4.8), p. 67). -/
theorem integral_besselJNormalized_mul_hankelTriangleKernel {ν : ℝ} (hν : -1 / 2 < ν)
    {x y : ℝ} (hx : 0 < x) (hy : 0 < y) (t : ℝ) :
    ∫ z, besselJNormalized ν (z * t) * hankelTriangleKernel ν x y z ∂hankelMeasure ν =
      besselJNormalized ν (x * t) * besselJNormalized ν (y * t) := by
  sorry

/-- README 5.3. **The transform of a translate** `(τ_y f)~(k) = 𝔧_ν(ky) f̃(k)` for `f ∈ L¹(dm_ν)`
and `y > 0`. -/
theorem hankelTransformNormalized_hankelTranslation {ν : ℝ} (hν : -1 / 2 < ν) {f : ℝ → ℂ}
    (hf : Integrable f (hankelMeasure ν)) {y : ℝ} (hy : 0 < y) (k : ℝ) :
    hankelTransformNormalized ν (hankelTranslation ν y f) k =
      besselJNormalized ν (k * y) * hankelTransformNormalized ν f k := by
  sorry

/-- README 5.3. **The Hankel translation is a contraction** of `L^p(dm_ν)`, `1 ≤ p ≤ ∞`, for
`y > 0`. -/
theorem eLpNorm_hankelTranslation_le {ν : ℝ} (hν : -1 / 2 < ν) {p : ℝ≥0∞} (hp : 1 ≤ p)
    {f : ℝ → ℂ} (hf : MemLp f p (hankelMeasure ν)) {y : ℝ} (hy : 0 < y) :
    eLpNorm (hankelTranslation ν y f) p (hankelMeasure ν) ≤ eLpNorm f p (hankelMeasure ν) := by
  sorry

/-- README 5.3. **The Hankel convolution through the translation**:
`(f # g)(x) = ∫ τ_x f(y) g(y) dm_ν(y)` for almost every `x > 0`, for `f ∈ L^p(dm_ν)` and
`g ∈ L^q(dm_ν)` with `1/p + 1/q ≥ 1`. Without a hypothesis on `f` it fails (README 5.3, Checks). -/
theorem hankelConvolution_ae_eq_integral_hankelTranslation {ν : ℝ} (hν : -1 / 2 < ν) {p q : ℝ≥0∞}
    (hp : 1 ≤ p) (hq : 1 ≤ q) (hpq : 1 ≤ p⁻¹ + q⁻¹) {f g : ℝ → ℂ}
    (hf : MemLp f p (hankelMeasure ν)) (hg : MemLp g q (hankelMeasure ν)) :
    ∀ᵐ x ∂hankelMeasure ν, hankelConvolution ν f g x =
      ∫ y, hankelTranslation ν x f y * g y ∂hankelMeasure ν := by
  sorry

/-- README 5.3. **The convolution theorem** `(f # g)~ = f̃ g̃` on `L¹(dm_ν)` (Upadhyay–Maurya
(4.13), p. 67). -/
theorem hankelTransformNormalized_hankelConvolution {ν : ℝ} (hν : -1 / 2 < ν) {f g : ℝ → ℂ}
    (hf : Integrable f (hankelMeasure ν)) (hg : Integrable g (hankelMeasure ν)) (k : ℝ) :
    hankelTransformNormalized ν (hankelConvolution ν f g) k =
      hankelTransformNormalized ν f k * hankelTransformNormalized ν g k := by
  sorry

/-- README 5.3. **Young's inequality** for the Hankel convolution, `1/p + 1/q = 1/r + 1`
(Upadhyay–Maurya (4.16), p. 68). -/
theorem eLpNorm_hankelConvolution_le {ν : ℝ} (hν : -1 / 2 < ν) {p q r : ℝ≥0∞}
    (hp : 1 ≤ p) (hq : 1 ≤ q) (hpqr : p⁻¹ + q⁻¹ = r⁻¹ + 1) {f g : ℝ → ℂ}
    (hf : MemLp f p (hankelMeasure ν)) (hg : MemLp g q (hankelMeasure ν)) :
    eLpNorm (hankelConvolution ν f g) r (hankelMeasure ν) ≤
      eLpNorm f p (hankelMeasure ν) * eLpNorm g q (hankelMeasure ν) := by
  sorry

/-! ## Layer 6: the finite Hankel transform -/

/-- README 6.1. The **finite Hankel transform** `𝓗_{ν,a} f(k) = ∫₀^a f(r) J_ν(kr) r dr`
(Sneddon (8-4-7), p. 446). The interval integral is `0` where the integrand is not interval
integrable. -/
def finiteHankelTransform (ν : ℂ) (a : ℝ) (f : ℝ → ℂ) (k : ℝ) : ℂ :=
  ∫ r in (0 : ℝ)..a, f r * besselJ ν (k * r) * r

/-- README 6.1. **The Bessel operator under the finite transform** at a zero `α` of `J_ν`,
`k = α/a` (Sneddon (8-4-16), p. 448). -/
theorem finiteHankelTransform_besselOperator {ν : ℝ} (hν : 0 ≤ ν) {a α : ℝ} (ha : 0 < a)
    (hα : 0 < α) (hzα : besselJ ν α = 0) {f f' f'' : ℝ → ℂ}
    (hf : ∀ r ∈ Ioc (0 : ℝ) a, HasDerivAt f (f' r) r)
    (hf' : ∀ r ∈ Ioc (0 : ℝ) a, HasDerivAt f' (f'' r) r)
    (hb₀ : ∃ C δ, 0 < δ ∧ ∀ r ∈ Ioo (0 : ℝ) δ, ‖f r‖ ≤ C ∧ ‖r * f' r‖ ≤ C)
    (hint : IntegrableOn (fun r : ℝ =>
      (f'' r + f' r / r - (ν : ℂ) ^ 2 / (r : ℂ) ^ 2 * f r) * besselJ ν (α / a * r) * r)
      (Ioc 0 a)) :
    finiteHankelTransform ν a (fun r => f'' r + f' r / r - (ν : ℂ) ^ 2 / (r : ℂ) ^ 2 * f r)
        (α / a) =
      -((α / a : ℝ) : ℂ) ^ 2 * finiteHankelTransform ν a f (α / a) +
        a * (α / a : ℝ) * f a * besselJ (ν + 1) α := by
  sorry

end TauCetiRoadmap.FourierCosineSineAndHankelTransforms
