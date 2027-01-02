import Mathlib
import TauCeti.Analysis.Fourier.RieszDerivative.Basic
import TauCeti.RingTheory.MvPolynomial.Harmonic

/-!
# Integral transforms: the Radon transform (target signatures)

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. The other targets of the README are in
prose, for one of two reasons:
* they need a definition that a sibling roadmap owns and that is not at the pins: the Weyl form of
  the radial transform (6.1) and the identifications at `n = 2` with the Abel transform (6.1, 6.2),
  which use the quadratic Weyl integral and the Abel transform of
  FractionalIntegralsAndAbelIntegralEquations §§6.1 and 7.1;
* they are left in prose by choice, as corollaries, variants and comparisons of the stated ones; no
  definition is missing for them.

The space is a finite-dimensional real inner product space `E` of dimension `n`, with Lebesgue
measure `volume`; data take values in a complete complex normed space `F`, so that Bochner
integrals are not the junk value `0` of an incomplete space. A direction is a unit vector `θ`,
and the hyperplane `{x | ⟪x, θ⟫ = p}` is parametrized by `p • θ + y` with `y ∈ (ℝ ∙ θ)ᗮ`, which
carries its own Lebesgue measure. The Radon transform is the junk value `0` where a slice is not
integrable; the extended-valued form `radonTransformENNReal` carries the divergence statements.
The backprojection integrates over the unit sphere with the unnormalized surface measure
`(volume : Measure E).toSphere`, of total mass `|S^{n-1}|`; sources that use the probability
measure differ by that factor.

The Fourier transform is Mathlib's `𝓕`, with kernel `e^{-2πi⟪x, ξ⟫}`. Fractional powers of the
Laplacian on Schwartz functions are Tau Ceti's `SchwartzMap.rieszDeriv`, the multiplier
`(2π‖ξ‖)^s`; the filter `radonFilter` on the line uses the same multiplier `(2π|σ|)^β`, so that
the inversion constants are those of Helgason and Natterer. The Hilbert transform on the line is a
local copy of the definitions owned by HilbertTransformOnTheLine §1.1.
-/

noncomputable section

open MeasureTheory Set Filter Complex
open scoped Real ENNReal Topology ContDiff FourierTransform SchwartzMap RealInnerProductSpace
  Laplacian

namespace TauCetiRoadmap.RadonTransform

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℂ F] [CompleteSpace F]

/-! ## Local copies of sibling definitions -/

/-- Local copy of `hilbertTruncated`, owned by HilbertTransformOnTheLine §1.1:
`H^{(ε)} f (x) = π⁻¹ ∫_{|x - y| > ε} f(y) / (x - y) dy`. -/
def hilbertTruncated (f : ℝ → F) (ε x : ℝ) : F :=
  π⁻¹ • ∫ y in {y : ℝ | ε < |x - y|}, (x - y)⁻¹ • f y

/-- Local copy of `HasHilbertTransformAt`, owned by HilbertTransformOnTheLine §1.1: the
principal value of the Hilbert transform of `f` at `x` exists and equals `L`. -/
def HasHilbertTransformAt (f : ℝ → F) (L : F) (x : ℝ) : Prop :=
  Tendsto (fun ε => hilbertTruncated f ε x) (𝓝[>] 0) (𝓝 L)

open Classical in
/-- Local copy of `hilbertTransform`, owned by HilbertTransformOnTheLine §1.1: the principal
value where it exists, and `0` where it does not. -/
def hilbertTransform (f : ℝ → F) (x : ℝ) : F :=
  if h : ∃ L, HasHilbertTransformAt f L x then h.choose else 0

/-! ## Layer 1: the Radon transform -/

/-- README 1.1. The Radon transform `R f (θ, p) = ∫_{θ^⊥} f (p θ + y) dy`, the integral of `f`
over the hyperplane `{x | ⟪x, θ⟫ = p}` for unit `θ`; the junk value `0` where the slice is not
integrable. -/
def radonTransform (f : E → F) (θ : E) (p : ℝ) : F :=
  ∫ y : (ℝ ∙ θ)ᗮ, f (p • θ + (y : E))

/-- README 1.1. The extended-valued Radon transform `∫⁻_{θ^⊥} f (p θ + y) dy`. -/
def radonTransformENNReal (f : E → ℝ≥0∞) (θ : E) (p : ℝ) : ℝ≥0∞ :=
  ∫⁻ y : (ℝ ∙ θ)ᗮ, f (p • θ + (y : E))

/-- README 1.1. Slicing in `[0, ∞]`: for measurable `f ≥ 0` and unit `θ`,
`∫⁻ R f (θ, p) dp = ∫⁻ f`. -/
theorem lintegral_radonTransformENNReal {f : E → ℝ≥0∞} (hf : Measurable f) {θ : E}
    (hθ : ‖θ‖ = 1) :
    ∫⁻ p, radonTransformENNReal f θ p = ∫⁻ x, f x := by
  sorry

/-- README 1.1. Slicing of integrable functions: for integrable `f` and unit `θ`, almost every
slice is integrable, `R f (θ, ·)` is integrable, `∫ R f (θ, p) dp = ∫ f` and
`∫ ‖R f (θ, p)‖ dp ≤ ∫ ‖f‖`. -/
theorem integrable_radonTransform {f : E → F} (hf : Integrable f) {θ : E} (hθ : ‖θ‖ = 1) :
    (∀ᵐ p : ℝ, Integrable fun y : (ℝ ∙ θ)ᗮ ↦ f (p • θ + (y : E))) ∧
      Integrable (radonTransform f θ) ∧
      ∫ p, radonTransform f θ p = ∫ x, f x ∧
      ∫ p, ‖radonTransform f θ p‖ ≤ ∫ x, ‖f x‖ := by
  sorry

/-- README 1.1. Evenness: `R f (-θ, -p) = R f (θ, p)` for every `f`, `θ` and `p`. -/
theorem radonTransform_neg (f : E → F) (θ : E) (p : ℝ) :
    radonTransform f (-θ) (-p) = radonTransform f θ p := by
  sorry

/-- README 1.2. Translation: `R [f (· + t)] (θ, p) = R f (θ, p + ⟪t, θ⟫)` for unit `θ`. -/
theorem radonTransform_comp_add (f : E → F) {θ : E} (hθ : ‖θ‖ = 1) (t : E) (p : ℝ) :
    radonTransform (fun x ↦ f (x + t)) θ p = radonTransform f θ (p + ⟪t, θ⟫) := by
  sorry

/-- README 1.3. The Laplacian: for Schwartz `f` and unit `θ`, `R (Δ f) (θ, p) = ∂_p² R f (θ, p)`. -/
theorem radonTransform_laplacian (f : 𝓢(E, ℂ)) {θ : E} (hθ : ‖θ‖ = 1) (p : ℝ) :
    radonTransform (Δ (f : E → ℂ)) θ p = iteratedDeriv 2 (radonTransform (f : E → ℂ) θ) p := by
  sorry

/-- README 1.3. Derivative rules for `C²` data: if the derivatives of `f` of order at most `2` are
bounded by `C (1 + ‖x‖)^{-N}` with `N > n - 1`, then `R (∂_v f) (θ, p) = ⟪v, θ⟫ ∂_p R f (θ, p)` and
`R (Δ f) (θ, p) = ∂_p² R f (θ, p)` for unit `θ`. This contains Schwartz and `C_c²` data. -/
theorem radonTransform_fderiv_laplacian_of_contDiff {f : E → F} (hf : ContDiff ℝ 2 f) {C N : ℝ}
    (hN : (Module.finrank ℝ E : ℝ) - 1 < N)
    (hb : ∀ k ≤ 2, ∀ x, ‖iteratedFDeriv ℝ k f x‖ ≤ C * (1 + ‖x‖) ^ (-N)) {θ : E} (hθ : ‖θ‖ = 1)
    (p : ℝ) :
    (∀ v : E, radonTransform (fun x ↦ fderiv ℝ f x v) θ p =
        ⟪v, θ⟫ • deriv (radonTransform f θ) p) ∧
      radonTransform (Δ f) θ p = iteratedDeriv 2 (radonTransform f θ) p := by
  sorry

/-- README 1.3. Rapid decay in the height: for Schwartz `f` and unit `θ`, `R f (θ, ·)` is a
Schwartz function on the line. -/
theorem exists_schwartzMap_eq_radonTransform (f : 𝓢(E, ℂ)) {θ : E} (hθ : ‖θ‖ = 1) :
    ∃ g : 𝓢(ℝ, ℂ), ∀ p, g p = radonTransform (f : E → ℂ) θ p := by
  sorry

/-- README 1.3. The moment conditions: for Schwartz `f` and every `k`, the moment
`θ ↦ ∫ p^k R f (θ, p) dp` on the unit sphere is the restriction of a homogeneous polynomial of
degree `k`, given by a continuous `k`-linear form. -/
theorem exists_multilinear_integral_pow_mul_radonTransform (f : 𝓢(E, ℂ)) (k : ℕ) :
    ∃ M : ContinuousMultilinearMap ℝ (fun _ : Fin k ↦ E) ℂ, ∀ θ : E, ‖θ‖ = 1 →
      ∫ p : ℝ, (p : ℂ) ^ k * radonTransform (f : E → ℂ) θ p = M (fun _ ↦ θ) := by
  sorry

#check @hasDerivAt_integral_of_dominated_loc_of_deriv_le
#check @hasFDerivAt_integral_of_dominated_of_fderiv_le

/-! ## Layer 2: the Fourier slice theorem and injectivity -/

/-- README 2.1. The projection-slice theorem: for integrable `f` and unit `θ`, the Fourier
transform of `p ↦ R f (θ, p)` at `σ` is `𝓕 f (σ θ)`. -/
theorem fourier_radonTransform {f : E → F} (hf : Integrable f) {θ : E} (hθ : ‖θ‖ = 1) (σ : ℝ) :
    𝓕 (radonTransform f θ) σ = 𝓕 f (σ • θ) := by
  sorry

/-- README 2.1. Convolution: for integrable `f, g` and unit `θ`, the Radon transform of `f ⋆ g`
is almost everywhere the convolution on the line of the transforms. -/
theorem radonTransform_convolution {f g : E → ℂ} (hf : Integrable f) (hg : Integrable g) {θ : E}
    (hθ : ‖θ‖ = 1) :
    radonTransform (convolution f g (ContinuousLinearMap.mul ℂ ℂ) volume) θ =ᵐ[volume]
      convolution (radonTransform f θ) (radonTransform g θ) (ContinuousLinearMap.mul ℂ ℂ)
        volume := by
  sorry

/-- README 2.2. Injectivity on `L¹`: on a nontrivial space, an integrable `f` whose Radon
transform vanishes for almost every direction and almost every height vanishes almost
everywhere. -/
theorem ae_eq_zero_of_radonTransform [Nontrivial E] {f : E → F} (hf : Integrable f)
    (h : ∀ᵐ θ : Metric.sphere (0 : E) 1 ∂(volume : Measure E).toSphere,
      ∀ᵐ p : ℝ, radonTransform f θ p = 0) :
    f =ᵐ[volume] 0 := by
  sorry

/-- README 2.2. Local injectivity: an integrable `f` with compact support whose Radon transform
vanishes for all directions in a nonempty open set of the sphere vanishes almost everywhere. -/
theorem ae_eq_zero_of_radonTransform_eq_zero_on_open [Nontrivial E] {f : E → F}
    (hf : Integrable f) (hc : HasCompactSupport f) {U : Set (Metric.sphere (0 : E) 1)}
    (hU : IsOpen U) (hne : U.Nonempty) (h : ∀ θ ∈ U, ∀ p : ℝ, radonTransform f θ p = 0) :
    f =ᵐ[volume] 0 := by
  sorry

#check @AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero

/-! ## Layer 3: backprojection -/

/-- README 3.1. The backprojection (dual Radon transform)
`R^# g (x) = ∫_{S^{n-1}} g (θ, ⟪x, θ⟫) dθ`, with the unnormalized surface measure. -/
def backprojection (g : E → ℝ → F) (x : E) : F :=
  ∫ θ : Metric.sphere (0 : E) 1, g θ ⟪x, (θ : E)⟫ ∂(volume : Measure E).toSphere

/-- README 3.1. Duality: `∫_{S^{n-1}} ∫ R f (θ, p) g (θ, p) dp dθ = ∫ f (x) R^# g (x) dx`
whenever `(θ, x) ↦ f (x) g (θ, ⟪x, θ⟫)` is integrable. -/
theorem integral_integral_radonTransform_eq_integral_backprojection {f : E → ℂ}
    {g : E → ℝ → F}
    (h : Integrable (fun z : Metric.sphere (0 : E) 1 × E ↦ f z.2 • g z.1 ⟪z.2, (z.1 : E)⟫)
      (((volume : Measure E).toSphere).prod volume)) :
    ∫ θ : Metric.sphere (0 : E) 1, (∫ p : ℝ, radonTransform f θ p • g θ p)
        ∂(volume : Measure E).toSphere =
      ∫ x, f x • backprojection g x := by
  sorry

/-- README 3.2. `R^# R f = |S^{n-2}| (|·|⁻¹ ⋆ f)` almost everywhere, for integrable `f` and
`n ≥ 2`, with `|S^{n-2}| = 2 π^{(n-1)/2} / Γ((n-1)/2)`. -/
theorem backprojection_radonTransform (hn : 2 ≤ Module.finrank ℝ E) {f : E → F}
    (hf : Integrable f) :
    ∀ᵐ x ∂volume, backprojection (radonTransform f) x =
      (2 * π ^ (((Module.finrank ℝ E : ℝ) - 1) / 2) /
          Real.Gamma (((Module.finrank ℝ E : ℝ) - 1) / 2)) •
        ∫ y, ‖x - y‖⁻¹ • f y := by
  sorry

#check @MeasureTheory.integral_prod
#check @SchwartzMap.integrable_rieszDeriv_symbol_smul_fourier

/-! ## Layer 4: inversion -/

/-- README 4.1. The filter `Λ^β g = 𝓕⁻ ((2π|σ|)^β 𝓕 g)` on the line, the Riesz derivative of
order `β` in the height variable. -/
def radonFilter (β : ℝ) (g : ℝ → ℂ) (p : ℝ) : ℂ :=
  𝓕⁻ (fun σ : ℝ ↦ ((2 * π * |σ|) ^ β : ℝ) • 𝓕 g σ) p

/-- README 4.1. The Riesz-potential form of the inversion: for Schwartz `f` on a nontrivial
space and `γ < n`, `R^# Λ^{n-1-γ} R f = 2 (2π)^{n-1} (-Δ)^{-γ/2} f`. -/
theorem backprojection_radonFilter_radonTransform [Nontrivial E] (f : 𝓢(E, ℂ)) {γ : ℝ}
    (hγ : γ < Module.finrank ℝ E) :
    backprojection (fun θ ↦ radonFilter ((Module.finrank ℝ E : ℝ) - 1 - γ)
        (radonTransform (f : E → ℂ) θ)) =
      fun x ↦ (2 * (2 * π) ^ ((Module.finrank ℝ E : ℝ) - 1)) • f.rieszDeriv (-γ) x := by
  sorry

/-- README 4.1. Filtered backprojection: for Schwartz `f` on a nontrivial space,
`f = ½ (2π)^{1-n} R^# Λ^{n-1} R f`. -/
theorem eq_backprojection_radonFilter_radonTransform [Nontrivial E] (f : 𝓢(E, ℂ)) (x : E) :
    f x = ((2 * π) ^ (1 - (Module.finrank ℝ E : ℝ)) / 2) •
      backprojection (fun θ ↦ radonFilter ((Module.finrank ℝ E : ℝ) - 1)
        (radonTransform (f : E → ℂ) θ)) x := by
  sorry

/-- README 4.2. Odd dimension, derivative form: for Schwartz `f` and odd `n`,
`f (x) = ½ (2π)^{1-n} (-1)^{(n-1)/2} ∫_{S^{n-1}} ∂_p^{n-1} R f (θ, ⟪x, θ⟫) dθ`. -/
theorem eq_backprojection_iteratedDeriv_radonTransform (hn : Odd (Module.finrank ℝ E))
    (f : 𝓢(E, ℂ)) (x : E) :
    f x = ((2 * π) ^ (1 - (Module.finrank ℝ E : ℝ)) / 2 *
        (-1) ^ ((Module.finrank ℝ E - 1) / 2)) •
      backprojection (fun θ ↦ iteratedDeriv (Module.finrank ℝ E - 1)
        (radonTransform (f : E → ℂ) θ)) x := by
  sorry

/-- README 4.2. Odd dimension, Laplacian form: for Schwartz `f` and odd `n`,
`f = ½ (2π)^{1-n} (-Δ)^{(n-1)/2} R^# R f`. -/
theorem eq_laplacian_backprojection_radonTransform (hn : Odd (Module.finrank ℝ E))
    (f : 𝓢(E, ℂ)) (x : E) :
    f x = ((2 * π) ^ (1 - (Module.finrank ℝ E : ℝ)) / 2) •
      ((fun g : E → ℂ ↦ -Δ g)^[(Module.finrank ℝ E - 1) / 2])
        (backprojection (radonTransform (f : E → ℂ))) x := by
  sorry

/-- README 4.3. Even dimension: for Schwartz `f` and even `n ≥ 2`,
`f (x) = ½ (2π)^{1-n} (-1)^{(n-2)/2} ∫_{S^{n-1}} H ∂_p^{n-1} R f (θ, ⟪x, θ⟫) dθ`, with the
Hilbert transform `H` in the height variable. -/
theorem eq_backprojection_hilbertTransform_iteratedDeriv_radonTransform
    (hn : Even (Module.finrank ℝ E)) (hn2 : 2 ≤ Module.finrank ℝ E) (f : 𝓢(E, ℂ)) (x : E) :
    f x = ((2 * π) ^ (1 - (Module.finrank ℝ E : ℝ)) / 2 *
        (-1) ^ ((Module.finrank ℝ E - 2) / 2)) •
      backprojection (fun θ ↦ hilbertTransform (iteratedDeriv (Module.finrank ℝ E - 1)
        (radonTransform (f : E → ℂ) θ))) x := by
  sorry

#check @SchwartzMap.rieszDeriv_zero
#check @Continuous.fourierInv_fourier_eq

/-! ## Layer 5: the Plancherel formula -/

/-- README 5.1. Plancherel: for Schwartz `f` on a nontrivial space,
`∫ |f|² = ½ (2π)^{1-n} ∫_{S^{n-1}} ∫ |Λ^{(n-1)/2} R f (θ, p)|² dp dθ`. -/
theorem integral_norm_sq_eq_integral_norm_sq_radonFilter [Nontrivial E] (f : 𝓢(E, ℂ)) :
    ∫ x, ‖f x‖ ^ 2 = (2 * π) ^ (1 - (Module.finrank ℝ E : ℝ)) / 2 *
      ∫ θ : Metric.sphere (0 : E) 1, (∫ p : ℝ,
        ‖radonFilter (((Module.finrank ℝ E : ℝ) - 1) / 2) (radonTransform (f : E → ℂ) θ) p‖ ^ 2)
        ∂(volume : Measure E).toSphere := by
  sorry

/-! ## Layer 6: radial functions and explicit transforms -/

/-- README 6.1. The radial formula: for `n ≥ 2`, every profile `f₀`, unit `θ` and every `p`,
`R f (θ, p) = |S^{n-2}| ∫_{|p|}^∞ (r² - p²)^{(n-3)/2} r f₀ (r) dr` with `f = f₀ ∘ ‖·‖`; both sides
are totalized integrals. -/
theorem radonTransform_radial (hn : 2 ≤ Module.finrank ℝ E) (f₀ : ℝ → F) {θ : E}
    (hθ : ‖θ‖ = 1) (p : ℝ) :
    radonTransform (fun x ↦ f₀ ‖x‖) θ p =
      (2 * π ^ (((Module.finrank ℝ E : ℝ) - 1) / 2) /
          Real.Gamma (((Module.finrank ℝ E : ℝ) - 1) / 2)) •
        ∫ r in Ioi |p|, ((r ^ 2 - p ^ 2) ^ (((Module.finrank ℝ E : ℝ) - 3) / 2) * r) • f₀ r := by
  sorry

/-- README 6.1. Divergence: for `n ≥ 2` and measurable `f₀ ≥ 0` with
`∫_a^∞ f₀ (r) r^{n-2} dr = ∞` for every `a > 0`, the Radon transform of `f₀ ∘ ‖·‖` is `∞` on every
hyperplane. -/
theorem radonTransformENNReal_radial_eq_top (hn : 2 ≤ Module.finrank ℝ E) {f₀ : ℝ → ℝ≥0∞}
    (hf₀ : Measurable f₀)
    (h : ∀ a > 0, ∫⁻ r in Ioi a, f₀ r * ENNReal.ofReal (r ^ (Module.finrank ℝ E - 2)) = ⊤)
    {θ : E} (hθ : ‖θ‖ = 1) (p : ℝ) :
    radonTransformENNReal (fun x ↦ f₀ ‖x‖) θ p = ⊤ := by
  sorry

/-- README 6.2. Radial inversion in odd dimension: for odd `n ≥ 3` and `f₀` with
`r^{n-2} f₀ (r)` integrable on every `(a, ∞)`, `a > 0`, `(-D)^{(n-1)/2} F₀ = π^{(n-1)/2} f₀`
almost everywhere on `(0, ∞)`, where `F₀ = R f (θ, ·)` and `D = (2r)⁻¹ d/dr`; the iterated
operator below is `-D`. -/
theorem ae_iterate_radialDeriv_radonTransform_radial (hn : Odd (Module.finrank ℝ E))
    (hn3 : 3 ≤ Module.finrank ℝ E) {f₀ : ℝ → F}
    (hf₀ : ∀ a > 0, IntegrableOn (fun r ↦ r ^ (Module.finrank ℝ E - 2) • f₀ r) (Ioi a))
    {θ : E} (hθ : ‖θ‖ = 1) :
    ∀ᵐ r ∂volume.restrict (Ioi (0 : ℝ)),
      ((fun g : ℝ → F ↦ fun s ↦ (-(2 * s)⁻¹) • deriv g s)^[(Module.finrank ℝ E - 1) / 2])
          (radonTransform (fun x ↦ f₀ ‖x‖) θ) r =
        (π ^ (((Module.finrank ℝ E : ℝ) - 1) / 2)) • f₀ r := by
  sorry

/-- README 6.2. Radial inversion in even dimension: for even `n ≥ 2` and integrable `f₀ ∘ ‖·‖`,
`(-D)^{n/2} [∫_r^∞ F₀ (s) (s² - r²)^{-1/2} s ds] = ½ π^{n/2} f₀ (r)` for almost every `r > 0`,
where `F₀ = R f (θ, ·)` and `D = (2r)⁻¹ d/dr`. -/
theorem ae_iterate_radialDeriv_integral_radonTransform_radial (hn : Even (Module.finrank ℝ E))
    (hn2 : 2 ≤ Module.finrank ℝ E) {f₀ : ℝ → F} (hf : Integrable fun x : E ↦ f₀ ‖x‖)
    {θ : E} (hθ : ‖θ‖ = 1) :
    ∀ᵐ r ∂volume.restrict (Ioi (0 : ℝ)),
      ((fun g : ℝ → F ↦ fun s ↦ (-(2 * s)⁻¹) • deriv g s)^[Module.finrank ℝ E / 2])
          (fun r ↦ ∫ s in Ioi r, ((s ^ 2 - r ^ 2) ^ (-(1 / 2) : ℝ) * s) •
            radonTransform (fun x ↦ f₀ ‖x‖) θ s) r =
        (π ^ ((Module.finrank ℝ E : ℝ) / 2) / 2) • f₀ r := by
  sorry

/-- README 6.2. The radial support theorem: for `n ≥ 2`, integrable radial `f = f₀ ∘ ‖·‖` and
`A ≥ 0`, if `R f (θ, p) = 0` for `|p| > A`, then `f₀ = 0` almost everywhere on `(A, ∞)`. -/
theorem ae_eq_zero_of_radonTransform_radial_eq_zero (hn : 2 ≤ Module.finrank ℝ E) {f₀ : ℝ → F}
    (hf : Integrable fun x : E ↦ f₀ ‖x‖) {A : ℝ} (hA : 0 ≤ A) {θ : E} (hθ : ‖θ‖ = 1)
    (h : ∀ p : ℝ, A < |p| → radonTransform (fun x ↦ f₀ ‖x‖) θ p = 0) :
    ∀ᵐ r ∂volume.restrict (Ioi A), f₀ r = 0 := by
  sorry

/-- README 6.3. The Gaussian: for `Re a > 0` and unit `θ`,
`R [e^{-a|x|²}] (θ, p) = (π/a)^{(n-1)/2} e^{-a p²}`. -/
theorem radonTransform_gaussian {a : ℂ} (ha : 0 < a.re) {θ : E} (hθ : ‖θ‖ = 1) (p : ℝ) :
    radonTransform (fun x : E ↦ cexp (-a * (‖x‖ : ℂ) ^ 2)) θ p =
      (π / a) ^ (((Module.finrank ℝ E : ℂ) - 1) / 2) * cexp (-a * (p : ℂ) ^ 2) := by
  sorry

/-- README 6.3. Truncated powers: for `n ≥ 2`, `Re α > 0`, `a > 0` and unit `θ`,
`R [(a² - |x|²)_+^{α/2-1}] (θ, p) = λ_α (a² - p²)_+^{(α+n-1)/2-1}` with
`λ_α = π^{(n-1)/2} Γ(α/2) / Γ((α+n-1)/2)`. -/
theorem radonTransform_rpow_sub_sq (hn : 2 ≤ Module.finrank ℝ E) {α : ℂ} (hα : 0 < α.re)
    {a : ℝ} (ha : 0 < a) {θ : E} (hθ : ‖θ‖ = 1) (p : ℝ) :
    radonTransform
        (fun x : E ↦ if ‖x‖ < a then (((a ^ 2 - ‖x‖ ^ 2 : ℝ)) : ℂ) ^ (α / 2 - 1) else 0) θ p =
      if |p| < a then
        ((π ^ (((Module.finrank ℝ E : ℝ) - 1) / 2) : ℝ) : ℂ) * Complex.Gamma (α / 2) /
            Complex.Gamma ((α + Module.finrank ℝ E - 1) / 2) *
          ((a ^ 2 - p ^ 2 : ℝ) : ℂ) ^ ((α + Module.finrank ℝ E - 1) / 2 - 1)
      else 0 := by
  sorry

/-- README 6.3. Poisson-type powers: for `n ≥ 2`, `Re α > 0`, `u ≥ 0`, unit `θ` and `u > 0` or
`p ≠ 0`, `R [(u + |x|²)^{-(α+n-1)/2}] (θ, p) = λ_α (u + p²)^{-α/2}`. -/
theorem radonTransform_add_sq_rpow (hn : 2 ≤ Module.finrank ℝ E) {α : ℂ} (hα : 0 < α.re)
    {u : ℝ} (hu : 0 ≤ u) {θ : E} (hθ : ‖θ‖ = 1) {p : ℝ} (hup : 0 < u ∨ p ≠ 0) :
    radonTransform
        (fun x : E ↦ ((u + ‖x‖ ^ 2 : ℝ) : ℂ) ^ (-(α + Module.finrank ℝ E - 1) / 2)) θ p =
      ((π ^ (((Module.finrank ℝ E : ℝ) - 1) / 2) : ℝ) : ℂ) * Complex.Gamma (α / 2) /
          Complex.Gamma ((α + Module.finrank ℝ E - 1) / 2) *
        ((u + p ^ 2 : ℝ) : ℂ) ^ (-α / 2) := by
  sorry

/-- README 6.3. Hermite functions in the plane: with the probabilists' Hermite polynomials
`He_k` (Mathlib's `Polynomial.hermite`),
`R [He_l(x₀) He_k(x₁) e^{-|x|²/2}] (θ, p) = √(2π) θ₀^l θ₁^k He_{l+k}(p) e^{-p²/2}`. -/
theorem radonTransform_hermite (l k : ℕ) {θ : EuclideanSpace ℝ (Fin 2)} (hθ : ‖θ‖ = 1)
    (p : ℝ) :
    radonTransform (fun x : EuclideanSpace ℝ (Fin 2) ↦
        ((Polynomial.aeval (x 0) (Polynomial.hermite l) *
          Polynomial.aeval (x 1) (Polynomial.hermite k) * Real.exp (-(‖x‖ ^ 2 / 2)) : ℝ) : ℂ))
        θ p =
      ((Real.sqrt (2 * π) * θ 0 ^ l * θ 1 ^ k * Polynomial.aeval p (Polynomial.hermite (l + k)) *
        Real.exp (-(p ^ 2 / 2)) : ℝ) : ℂ) := by
  sorry

#check @MeasureTheory.integral_fun_norm_addHaar
#check @IntervalIntegrable.ae_hasDerivAt_integral
#check @integral_gaussian_complex

/-! ## Layer 7: the X-ray and Funk transforms -/

/-- README 7.1. The X-ray transform `P f (θ, y) = ∫ f (y + t θ) dt`, used for unit `θ` and
`y ⊥ θ`. -/
def xrayTransform (f : E → F) (θ : E) (y : E) : F :=
  ∫ t : ℝ, f (y + t • θ)

/-- README 7.1. Slicing by lines: for integrable `f` and unit `θ`, `P f (θ, ·)` is integrable on
`θ^⊥` with integral `∫ f`. -/
theorem integrable_xrayTransform {f : E → F} (hf : Integrable f) {θ : E} (hθ : ‖θ‖ = 1) :
    Integrable (fun y : (ℝ ∙ θ)ᗮ ↦ xrayTransform f θ y) ∧
      ∫ y : (ℝ ∙ θ)ᗮ, xrayTransform f θ y = ∫ x, f x := by
  sorry

/-- README 7.1. The projection-slice theorem for lines: for integrable `f`, unit `θ` and
`ξ ∈ θ^⊥`, the Fourier transform on `θ^⊥` of `P f (θ, ·)` at `ξ` is `𝓕 f (ξ)`. -/
theorem fourier_xrayTransform {f : E → F} (hf : Integrable f) {θ : E} (hθ : ‖θ‖ = 1)
    (ξ : (ℝ ∙ θ)ᗮ) :
    𝓕 (fun y : (ℝ ∙ θ)ᗮ ↦ xrayTransform f θ y) ξ = 𝓕 f ξ := by
  sorry

/-- README 7.1. The plane: for `n = 2` and orthonormal `θ, θ'`, `P f (θ, p θ') = R f (θ', p)` for
every `f` and `p`. -/
theorem xrayTransform_eq_radonTransform (hn : Module.finrank ℝ E = 2) (f : E → F) {θ θ' : E}
    (hθ : ‖θ‖ = 1) (hθ' : ‖θ'‖ = 1) (h : ⟪θ, θ'⟫ = 0) (p : ℝ) :
    xrayTransform f θ (p • θ') = radonTransform f θ' p := by
  sorry

/-- README 7.1. The dual X-ray transform `P^# g (x) = ∫_{S^{n-1}} g (θ, x - ⟪x, θ⟫ θ) dθ`. -/
def xrayBackprojection (g : E → E → F) (x : E) : F :=
  ∫ θ : Metric.sphere (0 : E) 1, g θ (x - ⟪x, (θ : E)⟫ • (θ : E)) ∂(volume : Measure E).toSphere

/-- README 7.1. `P^# P f = 2 (|·|^{1-n} ⋆ f)` almost everywhere, for integrable `f` and `n ≥ 2`. -/
theorem xrayBackprojection_xrayTransform (hn : 2 ≤ Module.finrank ℝ E) {f : E → F}
    (hf : Integrable f) :
    ∀ᵐ x ∂volume, xrayBackprojection (xrayTransform f) x =
      (2 : ℝ) • ∫ y, ‖x - y‖ ^ (1 - (Module.finrank ℝ E : ℝ)) • f y := by
  sorry

/-- README 7.2. The Funk transform: the mean of `f` over the great sphere `S^{n-1} ∩ θ^⊥`, for
the surface measure of the hyperplane `θ^⊥`. -/
def funkTransform (f : E → F) (θ : E) : F :=
  ((volume : Measure (ℝ ∙ θ)ᗮ).toSphere.real univ)⁻¹ •
    ∫ σ : Metric.sphere (0 : (ℝ ∙ θ)ᗮ) 1, f ((σ : (ℝ ∙ θ)ᗮ) : E)
      ∂(volume : Measure (ℝ ∙ θ)ᗮ).toSphere

/-- README 7.2. Funk's eigenvalues: for `n ≥ 2` and a harmonic homogeneous polynomial `Y` of
degree `m` on `ℝⁿ`, `F Y = f_m Y` on the sphere, with
`f_m = (-1)^{m/2} Γ((n-1)/2) Γ((m+1)/2) / (√π Γ((m+n-1)/2))` for even `m` and `f_m = 0` for odd
`m`. -/
theorem funkTransform_harmonic {n : ℕ} (hn : 2 ≤ n) {m : ℕ} {Y : MvPolynomial (Fin n) ℝ}
    (hY : Y ∈ MvPolynomial.harmonicSubmodule (Fin n) ℝ m) {θ : EuclideanSpace ℝ (Fin n)}
    (hθ : ‖θ‖ = 1) :
    funkTransform (fun x : EuclideanSpace ℝ (Fin n) ↦ ((MvPolynomial.eval (⇑x) Y : ℝ) : ℂ)) θ =
      (((if Even m then (-1) ^ (m / 2) * Real.Gamma (((n : ℝ) - 1) / 2) *
            Real.Gamma (((m : ℝ) + 1) / 2) /
            (Real.sqrt π * Real.Gamma (((m : ℝ) + n - 1) / 2)) else 0) *
          MvPolynomial.eval (⇑θ) Y : ℝ) : ℂ) := by
  sorry

/-- README 7.2. Symmetry of the Funk transform: for `n ≥ 2` and continuous `f, g`,
`∫ (F f) g = ∫ f (F g)` over the unit sphere. -/
theorem integral_funkTransform_mul (hn : 2 ≤ Module.finrank ℝ E) {f g : E → ℂ}
    (hf : Continuous f) (hg : Continuous g) :
    ∫ θ : Metric.sphere (0 : E) 1, funkTransform f θ * g θ ∂(volume : Measure E).toSphere =
      ∫ θ : Metric.sphere (0 : E) 1, f θ * funkTransform g θ ∂(volume : Measure E).toSphere := by
  sorry

/-- README 7.2. Funk's theorem: for `n ≥ 2`, a continuous even function whose Funk transform
vanishes at every unit vector vanishes on the unit sphere. -/
theorem eq_zero_of_funkTransform_eq_zero (hn : 2 ≤ Module.finrank ℝ E) {f : E → F}
    (hf : Continuous f) (heven : ∀ x, f (-x) = f x)
    (h : ∀ θ : E, ‖θ‖ = 1 → funkTransform f θ = 0) {x : E} (hx : ‖x‖ = 1) :
    f x = 0 := by
  sorry

end TauCetiRoadmap.RadonTransform
