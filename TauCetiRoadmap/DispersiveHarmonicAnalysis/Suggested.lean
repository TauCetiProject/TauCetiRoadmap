module

public import Mathlib
public import TauCeti.Analysis.Calculus.Morse.Index

/-!
# Harmonic analysis for dispersive equations: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the headline theorems of the roadmap, with the few definitions
their statements need. Everything else the roadmap plans, including every API bullet and every
Check, lives in the README.

The conventions are the README's: `E` is a finite-dimensional real inner product space with
Lebesgue measure, the Fourier transform is Mathlib's `𝓕 f (ξ) = ∫ exp(-2πi⟪x, ξ⟫) f(x) dx`, the
Bessel derivative `J^s` has symbol `(1 + ‖ξ‖²)^{s/2}` (Mathlib's `besselPotential`), the Riesz
derivative `D^s` has symbol `(2π‖ξ‖)^s`, the Schrödinger group `e^{itΔ}` has symbol
`exp(-4π² i t ‖ξ‖²)`, and the Airy group `e^{-t∂ₓ³}` on `ℝ` has symbol `exp(i t (2πξ)³)`.

Stated here: the Coifman–Meyer theorem (§2.2); the Kato–Ponce inequality for `J^s` and for
`D^s`, the Kato–Ponce commutator estimate and the Kenig–Ponce–Vega fractional Leibniz rule
(§3.1–§3.3); the fractional chain rules for `C¹` functions with a bound on the derivative along
segments and for Hölder continuous functions (§4.1–§4.2); the restriction theorem for finite
measures with ball growth and Fourier decay, and the Stein–Tomas theorem for the sphere
(§6.2–§6.3);
local smoothing for the Schrödinger group (§7.1); the sharp Kato smoothing identity and the
Kenig–Ponce–Vega maximal estimate for the Airy group (§8.3–§8.4); the bilinear refinement of the
Strichartz estimate (§9.1); stationary phase at a nondegenerate critical point (§10.2); the
Fourier decay of graph pieces of hypersurfaces with nonvanishing Gaussian curvature and with at
least `k` nonvanishing principal curvatures (§10.3); and the Stein–Tomas theorem for such pieces
(§10.4). The fractional derivatives of non-Schwartz functions that the chain rules need are
expressed through the `L²` Fourier transform (`IsRieszDerivOf`). No headline theorem of the README
is left unstated. Layer 10's supporting results, which are not headlines, stay in the README: the
Gaussian formula and its expansion (§10.1), the full expansion and the uniform version of §10.2,
the curvature identities of §10.3, through which the invertibility and the rank of the Hessian of
`g` below mean nonvanishing Gaussian curvature and the number of nonvanishing principal
curvatures, and the asymptotics of §10.3(c).
-/

@[expose] public section

open MeasureTheory Real FourierTransform Module
open scoped ENNReal NNReal InnerProductSpace SchwartzMap FourierTransform ContDiff

noncomputable section

namespace TauCetiRoadmap.DispersiveHarmonicAnalysis

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-! ## Layer 1: fractional derivatives on Lᵖ -/

/-- The **Bessel derivative** `J^s` on complex Schwartz functions: the Fourier multiplier with
symbol `(1 + ‖ξ‖²)^{s/2}`. It is Mathlib's `TemperedDistribution.besselPotential` restricted to
`𝓢(E, ℂ)`, so `J^s = (1 - (2π)⁻² Δ)^{s/2}` (§1.1). -/
def besselDeriv (s : ℝ) : 𝓢(E, ℂ) →L[ℝ] 𝓢(E, ℂ) :=
  SchwartzMap.fourierMultiplierCLM ℂ fun ξ : E ↦ (1 + ‖ξ‖ ^ 2) ^ (s / 2)

/-- The **Riesz derivative** `D^s f = 𝓕⁻((2π‖ξ‖)^s 𝓕 f)` of a Schwartz function, as an inverse
Fourier integral, absolutely convergent for `s > -dim E`; `D² = -Δ` (§1.1). -/
def rieszDeriv (s : ℝ) (f : 𝓢(E, ℂ)) : E → ℂ :=
  𝓕⁻ fun ξ : E ↦ ((2 * π * ‖ξ‖) ^ s : ℝ) • 𝓕 (f : E → ℂ) ξ

/-- `w ∈ L²` is the Riesz derivative `D^s h` of an integrable function `h`: the `L²` Fourier
transform of `w` equals `(2π‖ξ‖)^s` times the Fourier integral of `h` almost everywhere (§1.1). -/
def IsRieszDerivOf (s : ℝ) (h : E → ℂ) (w : Lp ℂ 2 (volume : Measure E)) : Prop :=
  ((𝓕 w : Lp ℂ 2 (volume : Measure E)) : E → ℂ) =ᵐ[volume] fun ξ ↦ ((2 * π * ‖ξ‖) ^ s : ℝ) • 𝓕 h ξ

/-! ## Layer 2: bilinear multipliers -/

/-- The **bilinear Fourier multiplier** with symbol `m` on Schwartz functions (§2.2):
`T_m(f, g)(x) = ∫∫ m(ξ, η) 𝓕f(ξ) 𝓕g(η) exp(2πi⟪ξ + η, x⟫) dξ dη`. For `m = 1` it is `f g`. -/
def bilinearMultiplier (m : E × E → ℂ) (f g : 𝓢(E, ℂ)) (x : E) : ℂ :=
  ∫ ζ : E × E, Complex.exp (((2 * π * ⟪ζ.1 + ζ.2, x⟫_ℝ : ℝ) : ℂ) * Complex.I) *
    (m ζ * 𝓕 (f : E → ℂ) ζ.1 * 𝓕 (g : E → ℂ) ζ.2)

/-- **The Coifman–Meyer theorem** (§2.2). There is a number `N` of derivatives such that for
`1 < p, q ≤ ∞` with `1/r = 1/p + 1/q` and `r < ∞` there is a constant `C` with the following
property: if `m` is smooth on `(E × E) ∖ {0}` and `‖D^k m (ζ)‖ ≤ A ‖ζ‖^{-k}` for `k ≤ N`, then
`‖T_m(f, g)‖_r ≤ C A ‖f‖_p ‖g‖_q` for all Schwartz `f`, `g`. The target exponent `r` may lie in
`(1/2, 1)`, where `‖·‖_r` is a quasi-norm. -/
theorem exists_eLpNorm_bilinearMultiplier_le [Nontrivial E] :
    ∃ N : ℕ, ∀ {p q r : ℝ≥0∞}, 1 < p → 1 < q → r ≠ ⊤ → r⁻¹ = p⁻¹ + q⁻¹ →
      ∃ C : ℝ≥0, ∀ {m : E × E → ℂ}, ContDiffOn ℝ ∞ m {0}ᶜ → ∀ {A : ℝ≥0},
        (∀ k ≤ N, ∀ ζ ≠ 0, ‖iteratedFDeriv ℝ k m ζ‖ ≤ A / ‖ζ‖ ^ k) →
        ∀ f g : 𝓢(E, ℂ), eLpNorm (bilinearMultiplier m f g) r volume ≤
          C * A * eLpNorm f p volume * eLpNorm g q volume := by
  sorry

/-! ## Layer 3: fractional Leibniz rules -/

/-- **The Kato–Ponce inequality** for the Bessel derivative (§3.1), in the range of
Grafakos–Oh: for `1/2 < r < ∞`, `1 < p₁, q₁, p₂, q₂ ≤ ∞` with
`1/r = 1/p₁ + 1/q₁ = 1/p₂ + 1/q₂`, and `s > max(0, d/r - d)` or `s` a positive even integer,
`‖J^s(f g)‖_r ≤ C (‖J^s f‖_{p₁} ‖g‖_{q₁} + ‖f‖_{p₂} ‖J^s g‖_{q₂})`. -/
theorem exists_eLpNorm_besselDeriv_mul_le [Nontrivial E] {s : ℝ} {r p₁ q₁ p₂ q₂ : ℝ≥0∞}
    (hr : r ≠ ⊤) (hp₁ : 1 < p₁) (hq₁ : 1 < q₁) (hp₂ : 1 < p₂) (hq₂ : 1 < q₂)
    (h₁ : r⁻¹ = p₁⁻¹ + q₁⁻¹) (h₂ : r⁻¹ = p₂⁻¹ + q₂⁻¹)
    (hs : max 0 ((finrank ℝ E : ℝ) / r.toReal - finrank ℝ E) < s ∨ ∃ k : ℕ, 0 < k ∧ s = 2 * k) :
    ∃ C : ℝ≥0, ∀ f g : 𝓢(E, ℂ),
      eLpNorm (besselDeriv s (SchwartzMap.pairing (ContinuousLinearMap.mul ℂ ℂ) f g)) r volume ≤
        C * (eLpNorm (besselDeriv s f) p₁ volume * eLpNorm g q₁ volume +
          eLpNorm f p₂ volume * eLpNorm (besselDeriv s g) q₂ volume) := by
  sorry

/-- **The Kato–Ponce inequality** for the Riesz derivative (§3.1), in the same range:
`‖D^s(f g)‖_r ≤ C (‖D^s f‖_{p₁} ‖g‖_{q₁} + ‖f‖_{p₂} ‖D^s g‖_{q₂})`. -/
theorem exists_eLpNorm_rieszDeriv_mul_le [Nontrivial E] {s : ℝ} {r p₁ q₁ p₂ q₂ : ℝ≥0∞}
    (hr : r ≠ ⊤) (hp₁ : 1 < p₁) (hq₁ : 1 < q₁) (hp₂ : 1 < p₂) (hq₂ : 1 < q₂)
    (h₁ : r⁻¹ = p₁⁻¹ + q₁⁻¹) (h₂ : r⁻¹ = p₂⁻¹ + q₂⁻¹)
    (hs : max 0 ((finrank ℝ E : ℝ) / r.toReal - finrank ℝ E) < s ∨ ∃ k : ℕ, 0 < k ∧ s = 2 * k) :
    ∃ C : ℝ≥0, ∀ f g : 𝓢(E, ℂ),
      eLpNorm (rieszDeriv s (SchwartzMap.pairing (ContinuousLinearMap.mul ℂ ℂ) f g)) r volume ≤
        C * (eLpNorm (rieszDeriv s f) p₁ volume * eLpNorm g q₁ volume +
          eLpNorm f p₂ volume * eLpNorm (rieszDeriv s g) q₂ volume) := by
  sorry

/-- **The Kato–Ponce commutator estimate** (§3.2): for `s > 0` and `1 < p < ∞`,
`‖J^s(f g) - f J^s g‖_p ≤ C (‖∇f‖_∞ ‖J^{s-1} g‖_p + ‖J^s f‖_p ‖g‖_∞)`. -/
theorem exists_eLpNorm_besselDeriv_mul_sub_le [Nontrivial E] {s : ℝ} (hs : 0 < s)
    {p : ℝ≥0∞} (hp : 1 < p) (hp_top : p ≠ ⊤) :
    ∃ C : ℝ≥0, ∀ f g : 𝓢(E, ℂ),
      eLpNorm (fun x ↦ besselDeriv s (SchwartzMap.pairing (ContinuousLinearMap.mul ℂ ℂ) f g) x -
          f x * besselDeriv s g x) p volume ≤
        C * (eLpNorm (fderiv ℝ (f : E → ℂ)) ⊤ volume * eLpNorm (besselDeriv (s - 1) g) p volume +
          eLpNorm (besselDeriv s f) p volume * eLpNorm g ⊤ volume) := by
  sorry

/-- **The Kenig–Ponce–Vega fractional Leibniz rule** (§3.3): for `0 < s < 1`, `s₁, s₂ ≥ 0` with
`s₁ + s₂ = s`, and `1 < p, p₁, p₂ < ∞` with `1/p = 1/p₁ + 1/p₂`,
`‖D^s(f g) - f D^s g - g D^s f‖_p ≤ C ‖D^{s₁} f‖_{p₁} ‖D^{s₂} g‖_{p₂}`. -/
theorem exists_eLpNorm_rieszDeriv_mul_sub_sub_le [Nontrivial E] {s s₁ s₂ : ℝ} (hs₀ : 0 < s)
    (hs₁ : s < 1) (h₁ : 0 ≤ s₁) (h₂ : 0 ≤ s₂) (hs : s₁ + s₂ = s) {p p₁ p₂ : ℝ≥0∞} (hp : 1 < p)
    (hp₁ : p₁ ≠ ⊤) (hp₂ : p₂ ≠ ⊤) (h : p⁻¹ = p₁⁻¹ + p₂⁻¹) :
    ∃ C : ℝ≥0, ∀ f g : 𝓢(E, ℂ),
      eLpNorm (fun x ↦ rieszDeriv s (SchwartzMap.pairing (ContinuousLinearMap.mul ℂ ℂ) f g) x -
          f x * rieszDeriv s g x - g x * rieszDeriv s f x) p volume ≤
        C * eLpNorm (rieszDeriv s₁ f) p₁ volume * eLpNorm (rieszDeriv s₂ g) p₂ volume := by
  sorry

/-! ## Layer 4: fractional chain rules -/

/-- **The fractional chain rule** (§4.1): for `0 < s ≤ 1` and `1 < p, p₁, p₂ < ∞` with
`1/p = 1/p₁ + 1/p₂`, every `C¹` map `F : ℂ → ℂ` with `F(0) = 0`, every `G : ℂ → ℝ` bounding the
derivative of `F` along segments, `‖F'(τv + (1 - τ)w)‖ ≤ G(v) + G(w)` for `τ ∈ [0, 1]`, and every
Schwartz `u` satisfy `‖D^s F(u)‖_p ≤ C ‖G(u)‖_{p₁} ‖D^s u‖_{p₂}`, where `D^s F(u) ∈ L²`. Without
the bound along segments the estimate with `G = ‖F'‖` fails (the README's Checks). -/
theorem exists_isRieszDerivOf_comp_and_eLpNorm_le [Nontrivial E] {s : ℝ} (hs₀ : 0 < s)
    (hs₁ : s ≤ 1) {p p₁ p₂ : ℝ≥0∞} (hp : 1 < p) (hp₁ : p₁ ≠ ⊤) (hp₂ : p₂ ≠ ⊤)
    (h : p⁻¹ = p₁⁻¹ + p₂⁻¹) :
    ∃ C : ℝ≥0, ∀ {F : ℂ → ℂ} {G : ℂ → ℝ}, ContDiff ℝ 1 F → F 0 = 0 →
      (∀ v w : ℂ, ∀ τ ∈ Set.Icc (0 : ℝ) 1,
        ‖fderiv ℝ F (τ • v + (1 - τ) • w)‖ ≤ G v + G w) →
      ∀ u : 𝓢(E, ℂ), ∃ w : Lp ℂ 2 (volume : Measure E), IsRieszDerivOf s (F ∘ ⇑u) w ∧
        eLpNorm w p volume ≤
          C * eLpNorm (fun x ↦ G (u x)) p₁ volume * eLpNorm (rieszDeriv s u) p₂ volume := by
  sorry

/-- **The fractional chain rule for Hölder continuous functions** (§4.2): let `F : ℂ → ℂ` be
Hölder of order `0 < α < 1` with constant `K` and `F(0) = 0`, let `0 < σ < α`,
`σ/α < s < 1` and `1 < p < ∞` with `1/p = 1/p₁ + 1/p₂`, `1 < (σ/s) p₂ < ∞` and
`(1 - σ/(α s)) p₁ > 1`. Then `‖D^σ F(u)‖_p ≤ C K ‖|u|^{α - σ/s}‖_{p₁} ‖D^s u‖_{(σ/s) p₂}^{σ/s}` for
Schwartz `u`. -/
theorem exists_isRieszDerivOf_comp_and_eLpNorm_le_of_holderWith [Nontrivial E] {α : ℝ≥0}
    (hα₀ : 0 < α) (hα₁ : α < 1) {σ s : ℝ} (hσ₀ : 0 < σ) (hσα : σ < α) (hσs : σ / α < s)
    (hs₁ : s < 1) {p p₁ p₂ : ℝ≥0∞} (hp : 1 < p) (hp_top : p ≠ ⊤) (hp₂ : p₂ ≠ ⊤)
    (hp₂' : 1 < ENNReal.ofReal (σ / s) * p₂) (h : p⁻¹ = p₁⁻¹ + p₂⁻¹)
    (hp₁ : 1 < ENNReal.ofReal (1 - σ / (α * s)) * p₁) :
    ∃ C : ℝ≥0, ∀ {K : ℝ≥0} {F : ℂ → ℂ}, HolderWith K α F → F 0 = 0 → ∀ u : 𝓢(E, ℂ),
      ∃ w : Lp ℂ 2 (volume : Measure E), IsRieszDerivOf σ (F ∘ ⇑u) w ∧
        eLpNorm w p volume ≤ C * K * eLpNorm (fun x ↦ ‖u x‖ ^ ((α : ℝ) - σ / s)) p₁ volume *
          eLpNorm (rieszDeriv s u) (ENNReal.ofReal (σ / s) * p₂) volume ^ (σ / s) := by
  sorry

/-! ## Layer 6: Fourier restriction -/

/-- **The restriction theorem for measures** (§6.2): for `0 < β ≤ a < d` and
`1 ≤ p ≤ (4d - 4a + 2β)/(4d - 4a + β)` there is `C` such that every finite Borel measure `μ` on `E`
with `μ(E) ≤ K`, `μ(B(x, ρ)) ≤ A ρ^a` for `ρ ≤ 1` and `|μ̂(ξ)| ≤ B |ξ|^{-β/2}` for `|ξ| ≥ 1`
satisfies `‖𝓕 f‖_{L²(μ)} ≤ C ‖f‖_p` for all Schwartz `f`. -/
theorem exists_lintegral_norm_fourier_sq_le [Nontrivial E] {a β A B K : ℝ} (hβ : 0 < β)
    (hβa : β ≤ a) (had : a < finrank ℝ E) {p : ℝ≥0∞} (hp₁ : 1 ≤ p)
    (hp : p ≤ ENNReal.ofReal ((4 * finrank ℝ E - 4 * a + 2 * β) / (4 * finrank ℝ E - 4 * a + β))) :
    ∃ C : ℝ≥0, ∀ (μ : Measure E) [IsFiniteMeasure μ], μ.real Set.univ ≤ K →
      (∀ x : E, ∀ ρ : ℝ, 0 < ρ → ρ ≤ 1 → μ.real (Metric.ball x ρ) ≤ A * ρ ^ a) →
      (∀ ξ : E, 1 ≤ ‖ξ‖ →
        ‖∫ x, Complex.exp (((-(2 * π * ⟪x, ξ⟫_ℝ) : ℝ) : ℂ) * Complex.I) ∂μ‖ ≤ B * ‖ξ‖ ^ (-(β / 2))) →
      ∀ f : 𝓢(E, ℂ), (∫⁻ x, ‖𝓕 (f : E → ℂ) x‖ₑ ^ 2 ∂μ) ^ (1 / 2 : ℝ) ≤ C * eLpNorm f p volume := by
  sorry

/-- **The Stein–Tomas theorem** (§6.3): for `d ≥ 2` and `1 ≤ p ≤ 2(d + 1)/(d + 3)`, the
restriction of the Fourier transform of a Schwartz function to the unit sphere satisfies
`‖𝓕 f‖_{L²(σ)} ≤ C ‖f‖_p`, with `σ` the surface measure. -/
theorem exists_lintegral_sphere_norm_fourier_sq_le (hd : 2 ≤ finrank ℝ E) {p : ℝ≥0∞}
    (hp₁ : 1 ≤ p) (hp : p ≤ ENNReal.ofReal (2 * (finrank ℝ E + 1) / (finrank ℝ E + 3))) :
    ∃ C : ℝ≥0, ∀ f : 𝓢(E, ℂ),
      (∫⁻ y : Metric.sphere (0 : E) 1, ‖𝓕 (f : E → ℂ) (y : E)‖ₑ ^ 2
          ∂(volume : Measure E).toSphere) ^ (1 / 2 : ℝ) ≤ C * eLpNorm f p volume := by
  sorry

/-! ## Layer 7: local smoothing -/

/-- `D^σ e^{itΔ} f` for a Schwartz function `f`, as the inverse Fourier integral with symbol
`(2π‖ξ‖)^σ exp(-4π² i t ‖ξ‖²)`; for `σ = 0` it is the free Schrödinger evolution `e^{itΔ} f`. -/
def rieszSchrodinger (σ t : ℝ) (f : 𝓢(E, ℂ)) : E → ℂ :=
  𝓕⁻ fun ξ : E ↦ (((2 * π * ‖ξ‖) ^ σ : ℝ) : ℂ) *
    Complex.exp (((-(4 * π ^ 2 * t * ‖ξ‖ ^ 2) : ℝ) : ℂ) * Complex.I) * 𝓕 (f : E → ℂ) ξ

/-- **Local smoothing for the Schrödinger group** (§7.1): the free evolution gains half a
derivative locally in space, `∫_ℝ ∫_{B(x₀, R)} |D^{1/2} e^{itΔ} f|² ≤ C R ‖f‖₂²`. -/
theorem exists_lintegral_lintegral_ball_rieszSchrodinger_le :
    ∃ C : ℝ≥0, ∀ (f : 𝓢(E, ℂ)) (x₀ : E) (R : ℝ), 0 < R →
      ∫⁻ t : ℝ, ∫⁻ x in Metric.ball x₀ R, ‖rieszSchrodinger (1 / 2) t f x‖ₑ ^ 2 ≤
        C * ENNReal.ofReal R * eLpNorm f 2 volume ^ 2 := by
  sorry

/-! ## Layer 8: dispersive groups on the line -/

/-- `D^σ e^{-t∂ₓ³} f` for a Schwartz function `f` on the line, as the inverse Fourier integral
with symbol `(2π|ξ|)^σ exp(i t (2πξ)³)`; for `σ = 0` it is the Airy evolution, which solves
`∂ₜu + ∂ₓ³u = 0`. -/
def rieszAiry (σ t : ℝ) (f : 𝓢(ℝ, ℂ)) : ℝ → ℂ :=
  𝓕⁻ fun ξ : ℝ ↦ (((2 * π * |ξ|) ^ σ : ℝ) : ℂ) *
    Complex.exp (((t * (2 * π * ξ) ^ 3 : ℝ) : ℂ) * Complex.I) * 𝓕 (f : ℝ → ℂ) ξ

/-- **The sharp Kato smoothing identity** (§8.3): for every `x ∈ ℝ`,
`∫_ℝ |∂ₓ e^{-t∂ₓ³} f (x)|² dt = ‖f‖₂² / 3`. -/
theorem lintegral_norm_deriv_rieszAiry_sq (f : 𝓢(ℝ, ℂ)) (x : ℝ) :
    ∫⁻ t : ℝ, ‖deriv (rieszAiry 0 t f) x‖ₑ ^ 2 = 3⁻¹ * eLpNorm f 2 volume ^ 2 := by
  sorry

/-- **The Kenig–Ponce–Vega maximal estimate for the Airy group** (§8.4):
`‖sup_t |e^{-t∂ₓ³} f|‖_{L⁴(ℝ)} ≤ C ‖D^{1/4} f‖₂`. -/
theorem exists_lintegral_iSup_rieszAiry_le :
    ∃ C : ℝ≥0, ∀ f : 𝓢(ℝ, ℂ),
      (∫⁻ x : ℝ, (⨆ t : ℝ, ‖rieszAiry 0 t f x‖ₑ) ^ 4) ^ (1 / 4 : ℝ) ≤
        C * eLpNorm (rieszDeriv (1 / 4) f) 2 volume := by
  sorry

/-! ## Layer 9: the bilinear refinement of the Strichartz estimate -/

/-- **The bilinear refinement of the Strichartz estimate** (§9.1): if `𝓕 f` vanishes outside the
ball of radius `M` and `𝓕 g` vanishes inside the ball of radius `N`, with `M ≤ N` (and `4M ≤ N`
on the line), then `‖e^{itΔ}f · e^{itΔ}g‖_{L²(ℝ × E)} ≤ C (M^{d-1}/N)^{1/2} ‖f‖₂ ‖g‖₂`. -/
theorem exists_lintegral_lintegral_mul_rieszSchrodinger_le [Nontrivial E] :
    ∃ C : ℝ≥0, ∀ {M N : ℝ}, 0 < M → M ≤ N → (finrank ℝ E = 1 → 4 * M ≤ N) →
      ∀ f g : 𝓢(E, ℂ), (∀ ξ, 𝓕 (f : E → ℂ) ξ ≠ 0 → ‖ξ‖ ≤ M) →
        (∀ ξ, 𝓕 (g : E → ℂ) ξ ≠ 0 → N ≤ ‖ξ‖) →
        ∫⁻ t : ℝ, ∫⁻ x : E, ‖rieszSchrodinger 0 t f x * rieszSchrodinger 0 t g x‖ₑ ^ 2 ≤
          C * ENNReal.ofReal (M ^ ((finrank ℝ E : ℝ) - 1) / N) * eLpNorm f 2 volume ^ 2 *
            eLpNorm g 2 volume ^ 2 := by
  sorry

/-! ## Layer 10: stationary phase and curved hypersurfaces -/

/-- The determinant of the Hessian `D²φ(x)` of `φ : E → ℝ` at `x`, the determinant of its matrix
in Mathlib's orthonormal basis `stdOrthonormalBasis ℝ E`; a change of orthonormal basis has
determinant `±1`, so it is the same in every orthonormal basis (Conventions, §10.2). -/
def hessianDet (φ : E → ℝ) (x : E) : ℝ :=
  (Matrix.of fun i j ↦ fderiv ℝ (fderiv ℝ φ) x (stdOrthonormalBasis ℝ E i)
    (stdOrthonormalBasis ℝ E j)).det

/-- **Stationary phase at a nondegenerate critical point** (§10.2): let `φ` be real and smooth, `a`
smooth with compact support, and `x₀` a nondegenerate critical point of `φ`, the only critical
point of `φ` in the support of `a`. With `d = dim E` and `H = D²φ(x₀)` of Morse index `ind`, for
`t ≥ 1`,
`|∫ e^{itφ} a − e^{itφ(x₀)} (2π/t)^{d/2} |det H|^{-1/2} e^{iπ(d − 2 ind)/4} a(x₀)|` is at most
`C t^{-d/2-1}`. -/
theorem exists_norm_integral_cexp_mul_sub_le {φ : E → ℝ} {a : E → ℂ} {x₀ : E}
    (hφ : ContDiff ℝ ∞ φ) (ha : ContDiff ℝ ∞ a) (hac : HasCompactSupport a)
    (hx₀ : TauCeti.IsNondegenerateCriticalPoint φ x₀)
    (hcrit : ∀ x ∈ tsupport a, fderiv ℝ φ x = 0 → x = x₀) :
    ∃ C : ℝ, ∀ t : ℝ, 1 ≤ t →
      ‖(∫ x, Complex.exp (((t * φ x : ℝ) : ℂ) * Complex.I) * a x) -
          Complex.exp (((t * φ x₀ : ℝ) : ℂ) * Complex.I) *
            (((2 * π / t) ^ ((finrank ℝ E : ℝ) / 2) * |hessianDet φ x₀| ^ (-(1 / 2 : ℝ)) : ℝ) : ℂ) *
            Complex.exp (((π / 4 * ((finrank ℝ E : ℝ) - 2 * (TauCeti.morseIndex φ x₀ : ℝ)) : ℝ) :
              ℂ) * Complex.I) * a x₀‖ ≤
        C * t ^ (-((finrank ℝ E : ℝ) / 2 + 1)) := by
  sorry

section GraphPieces

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
  [MeasurableSpace F] [BorelSpace F]

/-- **Fourier decay of a curved hypersurface** (§10.3(a)): let `y ↦ L y + g(y) e` be a graph piece
of a hypersurface (`L` a linear isometry from `F`, of dimension `d − 1`, into `E`, of dimension
`d`, and `e` a unit normal to its range), and `ψ` smooth with compact support on `F`. If the
Hessian of `g` is invertible on the support of `ψ`, which is nonvanishing Gaussian curvature there,
then
`|∫ e^{-2πi⟪L y + g(y) e, ξ⟫} ψ(y) dy| ≤ C (1 + |ξ|)^{-(d-1)/2}`. -/
theorem exists_norm_integral_graph_le (L : F →ₗᵢ[ℝ] E) {e : E} (he : ‖e‖ = 1)
    (hLe : ∀ y, ⟪L y, e⟫_ℝ = 0) (hdim : finrank ℝ F + 1 = finrank ℝ E) {g : F → ℝ}
    (hg : ContDiff ℝ ∞ g) {ψ : F → ℂ} (hψ : ContDiff ℝ ∞ ψ) (hψc : HasCompactSupport ψ)
    (hH : ∀ y ∈ tsupport ψ, (fderiv ℝ (fderiv ℝ g) y).IsInvertible) :
    ∃ C : ℝ, ∀ ξ : E,
      ‖∫ y, Complex.exp (((-(2 * π * ⟪L y + g y • e, ξ⟫_ℝ) : ℝ) : ℂ) * Complex.I) * ψ y‖ ≤
        C * (1 + ‖ξ‖) ^ (-((finrank ℝ F : ℝ) / 2)) := by
  sorry

/-- **Littman's decay for at least `k` nonvanishing principal curvatures** (§10.3(b)): for a
graph piece as in `exists_norm_integral_graph_le`, if the Hessian of `g` has rank at least `k` on
the support of `ψ`, then `|∫ e^{-2πi⟪L y + g(y) e, ξ⟫} ψ(y) dy| ≤ C (1 + |ξ|)^{-k/2}`. -/
theorem exists_norm_integral_graph_le_of_le_finrank_range (L : F →ₗᵢ[ℝ] E) {e : E}
    (he : ‖e‖ = 1) (hLe : ∀ y, ⟪L y, e⟫_ℝ = 0) (hdim : finrank ℝ F + 1 = finrank ℝ E)
    {g : F → ℝ} (hg : ContDiff ℝ ∞ g) {ψ : F → ℂ} (hψ : ContDiff ℝ ∞ ψ)
    (hψc : HasCompactSupport ψ) {k : ℕ}
    (hk : ∀ y ∈ tsupport ψ,
      k ≤ finrank ℝ (LinearMap.range (fderiv ℝ (fderiv ℝ g) y : F →ₗ[ℝ] F →L[ℝ] ℝ))) :
    ∃ C : ℝ, ∀ ξ : E,
      ‖∫ y, Complex.exp (((-(2 * π * ⟪L y + g y • e, ξ⟫_ℝ) : ℝ) : ℂ) * Complex.I) * ψ y‖ ≤
        C * (1 + ‖ξ‖) ^ (-((k : ℝ) / 2)) := by
  sorry

/-- **The Stein–Tomas theorem for curved hypersurfaces** (§10.4): for `d ≥ 2`, a graph piece
`y ↦ L y + g(y) e` as in `exists_norm_integral_graph_le`, a compact `W ⊆ F` on which the Hessian
of `g` is invertible, and `1 ≤ p ≤ 2(d + 1)/(d + 3)`,
`(∫_W |𝓕 f (L y + g(y) e)|² dy)^{1/2} ≤ C ‖f‖_p` for Schwartz `f`. -/
theorem exists_lintegral_graph_norm_fourier_sq_le (hd : 2 ≤ finrank ℝ E) (L : F →ₗᵢ[ℝ] E)
    {e : E} (he : ‖e‖ = 1) (hLe : ∀ y, ⟪L y, e⟫_ℝ = 0) (hdim : finrank ℝ F + 1 = finrank ℝ E)
    {g : F → ℝ} (hg : ContDiff ℝ ∞ g) {W : Set F} (hW : IsCompact W)
    (hH : ∀ y ∈ W, (fderiv ℝ (fderiv ℝ g) y).IsInvertible) {p : ℝ≥0∞} (hp₁ : 1 ≤ p)
    (hp : p ≤ ENNReal.ofReal (2 * (finrank ℝ E + 1) / (finrank ℝ E + 3))) :
    ∃ C : ℝ≥0, ∀ f : 𝓢(E, ℂ),
      (∫⁻ y in W, ‖𝓕 (f : E → ℂ) (L y + g y • e)‖ₑ ^ 2) ^ (1 / 2 : ℝ) ≤
        C * eLpNorm f p volume := by
  sorry

end GraphPieces

end TauCetiRoadmap.DispersiveHarmonicAnalysis
