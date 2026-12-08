module

public import Mathlib
public import TauCeti.Analysis.PDE.GreenFunction.HalfSpace

/-!
# Scalar diffraction and Fourier optics: suggested target signatures

`README.md` is the definitive document; this file gives Lean statements of its theorems against the
pinned Mathlib and Tau Ceti, with `sorry` proofs, and the definitions they need.

The headlines are the Helmholtz–Kirchhoff representation (1.2), the representation of radiating
solutions in a half-space by the first Rayleigh–Sommerfeld integral (2.4), the angular-spectrum
representation (3.2), the Fresnel and Fraunhofer approximations with explicit error bounds (4.1,
4.2) and the Airy pattern of a circular aperture (4.3).

Space is `ℝ³ = EuclideanSpace ℝ (Fin 3)`. A half-space is `0 < ⟪v, x⟫` for a unit vector `v`, as
in Tau Ceti's `TauCeti.halfSpacePoissonKernel`; its boundary plane is the subtype
`(ℝ ∙ v)ᗮ` with its Lebesgue measure, and boundary data are functions on that subtype. The
Rayleigh–Sommerfeld kernel is the Poisson kernel times `(1 - i k R) e^{i k R}`, so that `k = 0`
gives the Poisson integral. Fourier transforms on the plane are Mathlib's `𝓕`, with the phase
`e^{-2πi⟪x, ξ⟫}`.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.ScalarDiffractionAndFourierOptics

open MeasureTheory Filter Topology Set Complex Asymptotics
open scoped Real InnerProductSpace RealInnerProductSpace FourierTransform Laplacian ContDiff

/-- Euclidean space `ℝ³`. -/
local notation "ℝ³" => EuclideanSpace ℝ (Fin 3)

/-! ## Layer 1: the fundamental solution and the Helmholtz–Kirchhoff formula -/

/-- 1.1. The outgoing fundamental solution `Φ_k(x) = e^{i k ‖x‖} / (4π ‖x‖)` of `Δ + k²` on `ℝ³`,
written with Tau Ceti's Newtonian kernel `1 / (4π ‖x‖)`; its value at `0` is `0`. -/
def helmholtzKernel (k : ℂ) (x : ℝ³) : ℂ :=
  cexp (I * k * ‖x‖) * (TauCeti.newtonianKernel 3 x : ℂ)

/-- 1.1. Off the origin, `Φ_k` is smooth and solves `ΔΦ_k + k² Φ_k = 0`, for every complex `k`. -/
theorem helmholtzKernel_helmholtz (k : ℂ) {x : ℝ³} (hx : x ≠ 0) :
    ContDiffAt ℝ ∞ (helmholtzKernel k) x ∧
      Δ (helmholtzKernel k) x + k ^ 2 * helmholtzKernel k x = 0 := by
  sorry

/-- 1.2. **Helmholtz–Kirchhoff integral theorem.** Let `Ω` be a bounded open set of `ℝ³` that
satisfies the divergence theorem with a finite boundary measure `σ` and a measurable field `ν` of
length at most one. If `u` is `C²` on an open set containing `closure Ω` and solves
`Δu + k²u = 0` in `Ω`, then for `x ∈ Ω`,
`u(x) = ∫ (Φ_k(x - y) ∂_ν u(y) - u(y) ∂_{ν,y} Φ_k(x - y)) dσ(y)`. -/
theorem helmholtz_kirchhoff (k : ℂ) {Ω U : Set (ℝ³)}
    (hb : Bornology.IsBounded Ω) (hΩ : IsOpen Ω) (hU : IsOpen U) (hΩU : closure Ω ⊆ U)
    (σ : Measure (ℝ³)) [IsFiniteMeasure σ] (hσ : σ (frontier Ω)ᶜ = 0)
    (ν : ℝ³ → ℝ³) (hνm : Measurable ν)
    (hν : ∀ y, ‖ν y‖ ≤ 1)
    (hGG : ∀ F : ℝ³ → ℝ³, ContDiff ℝ 1 F →
      HasCompactSupport F →
        ∫ y in Ω, LinearMap.trace ℝ (ℝ³) (fderiv ℝ F y).toLinearMap =
          ∫ y, ⟪F y, ν y⟫ ∂σ)
    {u : ℝ³ → ℂ} (hu : ContDiffOn ℝ 2 u U)
    (hH : ∀ y ∈ Ω, Δ u y + k ^ 2 * u y = 0) {x : ℝ³} (hx : x ∈ Ω) :
    u x = ∫ y, (helmholtzKernel k (x - y) * fderiv ℝ u y (ν y) -
      u y * fderiv ℝ (fun z => helmholtzKernel k (x - z)) y (ν y)) ∂σ := by
  sorry

/-! ## Layer 2: the first Rayleigh–Sommerfeld integral in a half-space -/

/-- 2.1. The first **Rayleigh–Sommerfeld kernel** of the half-space `0 < ⟪v, x⟫`:
`K_k(x, y) = P(x, y) (1 - i k ‖y - x‖) e^{i k ‖y - x‖}`, with
`P = TauCeti.halfSpacePoissonKernel 3`, that is `⟪v, x⟫ (1 - i k R) e^{i k R} / (2π R³)` with
`R = ‖y - x‖`. -/
def rsKernel (k : ℝ) (v : {w : ℝ³ // ‖w‖ = 1})
    (x y : ℝ³) : ℂ :=
  (TauCeti.halfSpacePoissonKernel 3 v x y : ℂ) * (1 - I * k * ‖y - x‖) * cexp (I * k * ‖y - x‖)

/-- 2.1. The **first Rayleigh–Sommerfeld integral** of data `g` on the plane `(ℝ ∙ v)ᗮ`:
`u(x) = ∫ K_k(x, y) g(y) dy`. -/
def rayleighSommerfeld (k : ℝ) (v : {w : ℝ³ // ‖w‖ = 1})
    (g : (ℝ ∙ (v : ℝ³))ᗮ → ℂ) (x : ℝ³) : ℂ :=
  ∫ y : (ℝ ∙ (v : ℝ³))ᗮ, rsKernel k v x y * g y

/-- 2.1. For integrable data the Rayleigh–Sommerfeld integral is smooth in the open half-space and
solves the Helmholtz equation there, for every real `k`. -/
theorem rayleighSommerfeld_helmholtz (k : ℝ) (v : {w : ℝ³ // ‖w‖ = 1})
    {g : (ℝ ∙ (v : ℝ³))ᗮ → ℂ} (hg : Integrable g)
    {x : ℝ³} (hx : 0 < ⟪(v : ℝ³), x⟫) :
    ContDiffAt ℝ ∞ (rayleighSommerfeld k v g) x ∧
      Δ (rayleighSommerfeld k v g) x + (k : ℂ) ^ 2 * rayleighSommerfeld k v g x = 0 := by
  sorry

/-- 2.2. **Boundary values.** For integrable and bounded data `g`, continuous at a point `ξ` of the
plane, the Rayleigh–Sommerfeld integral tends to `g ξ` as `x → ξ` through the open half-space. -/
theorem tendsto_rayleighSommerfeld (k : ℝ) (v : {w : ℝ³ // ‖w‖ = 1})
    {g : (ℝ ∙ (v : ℝ³))ᗮ → ℂ} (hg : Integrable g) {C : ℝ}
    (hC : ∀ y, ‖g y‖ ≤ C) {ξ : (ℝ ∙ (v : ℝ³))ᗮ} (hξ : ContinuousAt g ξ) :
    Tendsto (rayleighSommerfeld k v g)
      (𝓝[{x | 0 < ⟪(v : ℝ³), x⟫}] (ξ : ℝ³))
      (𝓝 (g ξ)) := by
  sorry

/-- 2.3. A function `u` on `ℝ³` is **radiating in the half-space** `0 < ⟪v, x⟫` (with wave number
`k`) if, as `‖x‖ → ∞` within the open half-space, `u(x) = O(1 / ‖x‖)` and the gradient form of the
Sommerfeld condition holds: the derivative of `u` minus `i k u(x) ⟪x / ‖x‖, ·⟫` is `o(1 / ‖x‖)` in
operator norm. -/
def IsRadiating (k : ℝ) (v : {w : ℝ³ // ‖w‖ = 1})
    (u : ℝ³ → ℂ) : Prop :=
  u =O[cocompact ℝ³ ⊓ 𝓟 {x | 0 < ⟪(v : ℝ³), x⟫}] (fun x => ‖x‖⁻¹) ∧
    (fun x => fderiv ℝ u x -
        (I * k * u x) • Complex.ofRealCLM.comp (innerSL ℝ (‖x‖⁻¹ • x))) =o[cocompact ℝ³ ⊓
          𝓟 {x | 0 < ⟪(v : ℝ³), x⟫}] (fun x => ‖x‖⁻¹)

/-- 2.3. The Rayleigh–Sommerfeld integral of integrable data with bounded support is radiating. -/
theorem isRadiating_rayleighSommerfeld (k : ℝ) (v : {w : ℝ³ // ‖w‖ = 1})
    {g : (ℝ ∙ (v : ℝ³))ᗮ → ℂ} (hg : Integrable g) {ρ : ℝ}
    (hsupp : ∀ y, ρ < ‖y‖ → g y = 0) :
    IsRadiating k v (rayleighSommerfeld k v g) := by
  sorry

/-- 2.4. **Rayleigh–Sommerfeld representation.** A radiating solution of `Δu + k²u = 0` in the
open half-space, `C²` there and continuous up to the plane, is the first Rayleigh–Sommerfeld
integral of its values on the plane; the integral converges absolutely. -/
theorem eq_rayleighSommerfeld_of_isRadiating (k : ℝ)
    (v : {w : ℝ³ // ‖w‖ = 1}) {u : ℝ³ → ℂ}
    (hu : ContDiffOn ℝ 2 u {x | 0 < ⟪(v : ℝ³), x⟫})
    (hc : ContinuousOn u {x | 0 ≤ ⟪(v : ℝ³), x⟫})
    (hH : ∀ x, 0 < ⟪(v : ℝ³), x⟫ → Δ u x + (k : ℂ) ^ 2 * u x = 0)
    (hr : IsRadiating k v u) {x : ℝ³}
    (hx : 0 < ⟪(v : ℝ³), x⟫) :
    Integrable (fun y : (ℝ ∙ (v : ℝ³))ᗮ => rsKernel k v x y * u y) ∧
      u x = rayleighSommerfeld k v (fun y => u y) x := by
  sorry

/-! ## Layer 3: the angular spectrum -/

/-- 3.1. The **axial wave number** `γ(s) = √(k² - s²)` for `s ≤ k` and `i √(s² - k²)` for `s > k`,
as a function of the length `s` of a transverse wave vector. -/
def axialWavenumber (k s : ℝ) : ℂ :=
  if s ≤ k then (Real.sqrt (k ^ 2 - s ^ 2) : ℂ) else I * (Real.sqrt (s ^ 2 - k ^ 2) : ℂ)

/-- 3.1. **Weyl's identity for the Rayleigh–Sommerfeld kernel.** For `k ≥ 0`, a point `x` of the
open half-space and `y` on the plane, the kernel is the absolutely convergent integral of plane
waves `∫ e^{2πi⟪ξ, x - y⟫} e^{i γ(2π‖ξ‖) ⟪v, x⟫} dξ` over the plane. -/
theorem rsKernel_eq_integral (k : ℝ) (hk : 0 ≤ k) (v : {w : ℝ³ // ‖w‖ = 1})
    {x : ℝ³} (hx : 0 < ⟪(v : ℝ³), x⟫)
    (y : (ℝ ∙ (v : ℝ³))ᗮ) :
    Integrable (fun ξ : (ℝ ∙ (v : ℝ³))ᗮ =>
        cexp (2 * π * I * (⟪(ξ : ℝ³), x - y⟫ : ℝ)) *
          cexp (I * axialWavenumber k (2 * π * ‖ξ‖) * (⟪(v : ℝ³), x⟫ : ℝ))) ∧
      rsKernel k v x y = ∫ ξ : (ℝ ∙ (v : ℝ³))ᗮ,
        cexp (2 * π * I * (⟪(ξ : ℝ³), x - y⟫ : ℝ)) *
          cexp (I * axialWavenumber k (2 * π * ‖ξ‖) * (⟪(v : ℝ³), x⟫ : ℝ)) := by
  sorry

/-- 3.2. **Angular-spectrum representation.** For `k ≥ 0` and integrable data `g`, the
Rayleigh–Sommerfeld field at a point of the open half-space is the absolutely convergent
superposition `∫ 𝓕g(ξ) e^{2πi⟪ξ, x⟫} e^{i γ(2π‖ξ‖) ⟪v, x⟫} dξ` of propagating and evanescent
plane waves. -/
theorem rayleighSommerfeld_eq_angularSpectrum (k : ℝ) (hk : 0 ≤ k)
    (v : {w : ℝ³ // ‖w‖ = 1})
    {g : (ℝ ∙ (v : ℝ³))ᗮ → ℂ} (hg : Integrable g)
    {x : ℝ³} (hx : 0 < ⟪(v : ℝ³), x⟫) :
    Integrable (fun ξ : (ℝ ∙ (v : ℝ³))ᗮ =>
        𝓕 g ξ * cexp (2 * π * I * (⟪(ξ : ℝ³), x⟫ : ℝ)) *
          cexp (I * axialWavenumber k (2 * π * ‖ξ‖) * (⟪(v : ℝ³), x⟫ : ℝ))) ∧
      rayleighSommerfeld k v g x = ∫ ξ : (ℝ ∙ (v : ℝ³))ᗮ,
        𝓕 g ξ * cexp (2 * π * I * (⟪(ξ : ℝ³), x⟫ : ℝ)) *
          cexp (I * axialWavenumber k (2 * π * ‖ξ‖) * (⟪(v : ℝ³), x⟫ : ℝ)) := by
  sorry

/-! ## Layer 4: the Fresnel and Fraunhofer approximations -/

/-- 4.1. **Fresnel approximation with an explicit error.** Let `g` be integrable and vanish outside
the disc `‖y‖ ≤ ρ` of the plane, and let `x` be at height `z = ⟪v, x⟫ > 0` above a foot point of
norm at most `ρ'`. Then the field differs from the Fresnel integral
`(k / (2πi z)) e^{ikz} ∫ g(y) e^{ik ‖x - z v - y‖² / (2z)} dy` by at most
`‖g‖₁ (1/z² + |k| D²/z³ + k² D⁴/(8 z⁴)) / (2π)`, where `D = ρ + ρ'`. -/
theorem norm_rayleighSommerfeld_sub_fresnel_le (k : ℝ)
    (v : {w : ℝ³ // ‖w‖ = 1})
    {g : (ℝ ∙ (v : ℝ³))ᗮ → ℂ} (hg : Integrable g) {ρ ρ' : ℝ}
    (hsupp : ∀ y, ρ < ‖y‖ → g y = 0) {x : ℝ³}
    (hx : 0 < ⟪(v : ℝ³), x⟫)
    (hx' : ‖x - ⟪(v : ℝ³), x⟫ • (v : ℝ³)‖ ≤ ρ') :
    ‖rayleighSommerfeld k v g x -
        k / (2 * π * I * (⟪(v : ℝ³), x⟫ : ℝ)) *
          cexp (I * k * (⟪(v : ℝ³), x⟫ : ℝ)) *
          ∫ y : (ℝ ∙ (v : ℝ³))ᗮ, g y *
            cexp (I * k * ((‖x - ⟪(v : ℝ³), x⟫ •
              (v : ℝ³) - y‖ ^ 2 /
                (2 * ⟪(v : ℝ³), x⟫) : ℝ) : ℂ))‖ ≤
      (∫ y, ‖g y‖) / (2 * π) *
        (1 / ⟪(v : ℝ³), x⟫ ^ 2 +
          |k| * (ρ + ρ') ^ 2 / ⟪(v : ℝ³), x⟫ ^ 3 +
          k ^ 2 * (ρ + ρ') ^ 4 / (8 * ⟪(v : ℝ³), x⟫ ^ 4)) := by
  sorry

/-- 4.2. **Fraunhofer far field with an explicit error.** Let `g` be integrable and vanish outside
the disc `‖y‖ ≤ ρ` of the plane, let `θ` be a unit vector with `⟪v, θ⟫ > 0` and let `r > 0` with
`2ρ ≤ r`. Then `u(rθ)` differs from
`(k ⟪v, θ⟫ / (2πi)) (e^{ikr} / r) ∫ g(y) e^{-ik⟪θ, y⟫} dy` by at most
`(8 + 10 |k| ρ + k² ρ²) ‖g‖₁ / (2π r²)`. -/
theorem norm_rayleighSommerfeld_sub_farField_le (k : ℝ)
    (v : {w : ℝ³ // ‖w‖ = 1})
    {g : (ℝ ∙ (v : ℝ³))ᗮ → ℂ} (hg : Integrable g) {ρ : ℝ} (hρ : 0 ≤ ρ)
    (hsupp : ∀ y, ρ < ‖y‖ → g y = 0) {θ : ℝ³} (hθ : ‖θ‖ = 1)
    (hθv : 0 < ⟪(v : ℝ³), θ⟫) {r : ℝ} (hr₀ : 0 < r) (hr : 2 * ρ ≤ r) :
    ‖rayleighSommerfeld k v g (r • θ) -
        k * (⟪(v : ℝ³), θ⟫ : ℝ) / (2 * π * I) * (cexp (I * k * r) / r) *
          ∫ y : (ℝ ∙ (v : ℝ³))ᗮ, g y *
            cexp (-(I * k * (⟪θ, (y : ℝ³)⟫ : ℝ)))‖ ≤
      (8 + 10 * |k| * ρ + k ^ 2 * ρ ^ 2) * (∫ y, ‖g y‖) / (2 * π * r ^ 2) := by
  sorry

/-- 4.3. The **Airy amplitude** `Λ(t) = 2 J₁(t) / t`, with `Λ(0) = 1`, `J₁` Mathlib's
`Complex.besselJ 1`. -/
def airyAmplitude (t : ℝ) : ℂ :=
  if t = 0 then 1 else 2 * Complex.besselJ 1 t / t

/-- 4.3. **The Airy pattern.** For the circular aperture `‖y‖ ≤ a` with unit illumination, a unit
vector `θ` with `⟪v, θ⟫ > 0` and `r > 0` with `2a ≤ r`, the field `u(rθ)` differs from
`(k ⟪v, θ⟫ / (2πi)) (e^{ikr} / r) π a² Λ(k a ‖θ_∥‖)`, where `θ_∥ = θ - ⟪v, θ⟫ v`, by at most
`(8 + 10 |k| a + k² a²) a² / (2 r²)`. -/
theorem norm_rayleighSommerfeld_disc_sub_airy_le (k : ℝ)
    (v : {w : ℝ³ // ‖w‖ = 1}) {a : ℝ} (ha : 0 ≤ a)
    {θ : ℝ³} (hθ : ‖θ‖ = 1)
    (hθv : 0 < ⟪(v : ℝ³), θ⟫) {r : ℝ} (hr₀ : 0 < r) (hr : 2 * a ≤ r) :
    ‖rayleighSommerfeld k v
        ((Metric.closedBall (0 : (ℝ ∙ (v : ℝ³))ᗮ) a).indicator 1) (r • θ) -
        k * (⟪(v : ℝ³), θ⟫ : ℝ) / (2 * π * I) * (cexp (I * k * r) / r) *
          (π * a ^ 2 * airyAmplitude (k * a * ‖θ - ⟪(v : ℝ³), θ⟫ •
            (v : ℝ³)‖))‖ ≤
      (8 + 10 * |k| * a + k ^ 2 * a ^ 2) * a ^ 2 / (2 * r ^ 2) := by
  sorry

end TauCetiRoadmap.ScalarDiffractionAndFourierOptics
