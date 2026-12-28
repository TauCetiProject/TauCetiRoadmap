import Mathlib
import TauCeti.Probability.PointProcess.Poisson.Basic

/-!
# Shot noise and Campbell's theorem: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body.

The point process is Tau Ceti's Poisson random measure `IsPoissonRandomMeasure P N Λ`: a
measurable map `N : Ω → Measure X` with independent Poisson counts on disjoint measurable sets of
finite intensity and almost surely infinite counts on measurable sets of infinite intensity.
Layer 1 holds for every measurable space `X` and every intensity `Λ`; there the integral of a real
function `f` against a realization is the Bochner integral `∫ x, f x ∂(N ω)`, which is zero where
`f` is not integrable against `N ω`. Layers 2–3 take `X = ℝ × E`, a time and a mark, with the
intensity `rate • (volume.prod ν)` for a rate `rate : ℝ≥0` and a mark law `ν`, a probability
measure. The marked shot noise with kernel `g` is
`markedShotNoise g N t ω = ∫ p, g (t - p.1, p.2) ∂(N ω)`; for measurable `g` and a realization
that is a sum of point masses, it is the sum of `g (t - s, m)` over the points `(s, m)` when that
sum converges absolutely.

The library's Campbell formula (`MeasureTheory.Measure.lintegral_intensity`) and the Laplace
functional of a Poisson random measure
(`TauCeti.Probability.IsPoissonRandomMeasure.laplaceFunctional_eq_expNeg`) are not restated. The
stationary law of the infinite-server queue is a worked example of the README, read off from the
library's count laws, and is not stated here.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology Complex
open scoped ENNReal NNReal

namespace TauCetiRoadmap.ShotNoiseAndCampbellTheorem

open TauCeti.Probability (IsPoissonRandomMeasure)

variable {Ω X E : Type*} [MeasurableSpace Ω] [MeasurableSpace X] [MeasurableSpace E]

/-! ## Layer 1: integrals against a Poisson random measure -/

section General

variable {P : Measure Ω} {N : Ω → Measure X} {Λ : Measure X}

/-- 1.4: integrability. For measurable real `f`, if `∫ min (|f|, 1) dΛ < ∞` then `f` is almost
surely integrable against `N`, and if `∫ min (|f|, 1) dΛ = ∞` then almost surely it is not. -/
theorem integrable_dichotomy (h : IsPoissonRandomMeasure P N Λ) {f : X → ℝ}
    (hf : Measurable f) :
    (∫⁻ x, min ‖f x‖ₑ 1 ∂Λ < ∞ → ∀ᵐ ω ∂P, Integrable f (N ω)) ∧
      (∫⁻ x, min ‖f x‖ₑ 1 ∂Λ = ∞ → ∀ᵐ ω ∂P, ¬ Integrable f (N ω)) := by
  sorry

/-- 1.5: the characteristic functional. For measurable real `f` with `∫ min (|f|, 1) dΛ < ∞`,
`E exp (i ∫ f dN) = exp (∫ (exp (i f) - 1) dΛ)`. -/
theorem integral_cexp_integral (h : IsPoissonRandomMeasure P N Λ) {f : X → ℝ}
    (hf : Measurable f) (hfin : ∫⁻ x, min ‖f x‖ₑ 1 ∂Λ < ∞) :
    ∫ ω, cexp (I * ((∫ x, f x ∂(N ω) : ℝ) : ℂ)) ∂P = cexp (∫ x, (cexp (I * f x) - 1) ∂Λ) := by
  sorry

/-- 1.6: the mean. For `f` integrable against `Λ`, the integral `∫ f dN` is integrable and its
mean is `∫ f dΛ`. -/
theorem mean_poissonIntegral (h : IsPoissonRandomMeasure P N Λ) {f : X → ℝ}
    (hf : Integrable f Λ) :
    Integrable (fun ω => ∫ x, f x ∂(N ω)) P ∧
      ∫ ω, (∫ x, f x ∂(N ω)) ∂P = ∫ x, f x ∂Λ := by
  sorry

/-- 1.7: the covariance. For `f` and `h` in `L¹(Λ) ∩ L²(Λ)`, the integral `∫ f dN` is square
integrable and `Cov (∫ f dN, ∫ h dN) = ∫ f h dΛ`. -/
theorem covariance_poissonIntegral (hN : IsPoissonRandomMeasure P N Λ) {f h : X → ℝ}
    (hf₁ : Integrable f Λ) (hf₂ : MemLp f 2 Λ) (hh₁ : Integrable h Λ) (hh₂ : MemLp h 2 Λ) :
    MemLp (fun ω => ∫ x, f x ∂(N ω)) 2 P ∧
      covariance (fun ω => ∫ x, f x ∂(N ω)) (fun ω => ∫ x, h x ∂(N ω)) P =
        ∫ x, f x * h x ∂Λ := by
  sorry

/-- 1.8: cumulants. For a bounded `f` integrable against `Λ`, the cumulant generating function of
`∫ f dN` is `θ ↦ ∫ (exp (θ f) - 1) dΛ` and, for `n ≥ 1`, its `n`-th derivative at zero is
`∫ f ^ n dΛ`. -/
theorem cgf_poissonIntegral (h : IsPoissonRandomMeasure P N Λ) {f : X → ℝ}
    (hf : Integrable f Λ) (hb : ∃ C, ∀ x, |f x| ≤ C) :
    (∀ θ : ℝ, cgf (fun ω => ∫ x, f x ∂(N ω)) P θ = ∫ x, (Real.exp (θ * f x) - 1) ∂Λ) ∧
      ∀ n : ℕ, 1 ≤ n → iteratedDeriv n (cgf (fun ω => ∫ x, f x ∂(N ω)) P) 0 =
        ∫ x, f x ^ n ∂Λ := by
  sorry

end General

/-- 1.9: the Gaussian limit at high intensity. Let `Ns n` be Poisson random measures with
intensities `rates n • Λ`, the rates tending to infinity. For `f` in `L¹(Λ) ∩ L²(Λ)`, the
characteristic function at one of `(∫ f dN_n - rates n * ∫ f dΛ) / √(rates n)` tends to
`exp (-½ ∫ f ^ 2 dΛ)`. -/
theorem tendsto_cexp_standardized_poissonIntegral {P : Measure Ω} {Λ : Measure X}
    {rates : ℕ → ℝ≥0} (hrates : Tendsto (fun n => (rates n : ℝ)) atTop atTop)
    {Ns : ℕ → Ω → Measure X} (h : ∀ n, IsPoissonRandomMeasure P (Ns n) ((rates n : ℝ≥0∞) • Λ))
    {f : X → ℝ} (hf₁ : Integrable f Λ) (hf₂ : MemLp f 2 Λ) :
    Tendsto (fun n => ∫ ω, cexp (I * (((∫ x, f x ∂(Ns n ω) - rates n * ∫ x, f x ∂Λ) /
        Real.sqrt (rates n) : ℝ) : ℂ)) ∂P) atTop
      (𝓝 (cexp (-(1 / 2 : ℂ) * ((∫ x, f x ^ 2 ∂Λ : ℝ) : ℂ)))) := by
  sorry

/-! ## Layer 2: Campbell's theorem for shot noise -/

/-- 2.1: the marked shot noise `X t = ∫ g (t - s, m) N(ds, dm)` with kernel `g`. -/
def markedShotNoise (g : ℝ × E → ℝ) (N : Ω → Measure (ℝ × E)) (t : ℝ) : Ω → ℝ :=
  fun ω => ∫ p, g (t - p.1, p.2) ∂(N ω)

variable {P : Measure Ω} {rate : ℝ≥0} {ν : Measure E} {N : Ω → Measure (ℝ × E)}

/-- 2.1: Campbell's theorem, the mean. For an integrable kernel `g`, the shot noise at time `t` is
integrable with mean `rate * ∫ g`. -/
theorem integral_markedShotNoise [IsProbabilityMeasure ν]
    (h : IsPoissonRandomMeasure P N ((rate : ℝ≥0∞) • volume.prod ν)) {g : ℝ × E → ℝ}
    (hg : Integrable g (volume.prod ν)) (t : ℝ) :
    Integrable (markedShotNoise g N t) P ∧
      ∫ ω, markedShotNoise g N t ω ∂P = rate * ∫ p, g p ∂(volume.prod ν) := by
  sorry

/-- 2.2: Campbell's theorem, the covariance. For a kernel `g` in `L¹ ∩ L²`, the shot noise is square
integrable and `Cov (X t, X (t + τ)) = rate * ∫ g (s, m) g (s + τ, m)`. -/
theorem covariance_markedShotNoise [IsProbabilityMeasure ν]
    (h : IsPoissonRandomMeasure P N ((rate : ℝ≥0∞) • volume.prod ν)) {g : ℝ × E → ℝ}
    (hg₁ : Integrable g (volume.prod ν)) (hg₂ : MemLp g 2 (volume.prod ν)) (t τ : ℝ) :
    MemLp (markedShotNoise g N t) 2 P ∧
      covariance (markedShotNoise g N t) (markedShotNoise g N (t + τ)) P =
        rate * ∫ p, g p * g (p.1 + τ, p.2) ∂(volume.prod ν) := by
  sorry

/-- 2.3: cumulants. For a bounded integrable kernel `g`, the cumulant generating function of the
shot noise is `θ ↦ rate * ∫ (exp (θ g) - 1)` and, for `n ≥ 1`, its `n`-th derivative at zero is
`rate * ∫ g ^ n`. -/
theorem cgf_markedShotNoise [IsProbabilityMeasure ν]
    (h : IsPoissonRandomMeasure P N ((rate : ℝ≥0∞) • volume.prod ν)) {g : ℝ × E → ℝ}
    (hg : Integrable g (volume.prod ν)) (hb : ∃ C, ∀ p, |g p| ≤ C) (t : ℝ) :
    (∀ θ : ℝ, cgf (markedShotNoise g N t) P θ =
        rate * ∫ p, (Real.exp (θ * g p) - 1) ∂(volume.prod ν)) ∧
      ∀ n : ℕ, 1 ≤ n → iteratedDeriv n (cgf (markedShotNoise g N t) P) 0 =
        rate * ∫ p, g p ^ n ∂(volume.prod ν) := by
  sorry

/-! ## Layer 3: stationarity and the Gaussian limit -/

/-- 3.1: strict stationarity. For every measurable kernel `g`, the path map `ω ↦ (t ↦ X t ω)` is
measurable and its law is invariant under every time shift. -/
theorem map_markedShotNoise_shift [IsProbabilityMeasure ν]
    (h : IsPoissonRandomMeasure P N ((rate : ℝ≥0∞) • volume.prod ν)) {g : ℝ × E → ℝ}
    (hg : Measurable g) (s : ℝ) :
    Measurable (fun ω t => markedShotNoise g N t ω) ∧
      P.map (fun ω t => markedShotNoise g N (t + s) ω) =
        P.map (fun ω t => markedShotNoise g N t ω) := by
  sorry

/-- 3.2: the Gaussian limit at high density. Along rates tending to infinity, for a kernel `g` in
`L¹ ∩ L²`, the finite-dimensional characteristic functions of the standardised shot noise
`(X t - rate ∫ g) / √rate` converge to those of the centred Gaussian process with covariance
`C τ = ∫ g (s, m) g (s + τ, m)`. -/
theorem tendsto_cexp_standardized_markedShotNoise [IsProbabilityMeasure ν] {rates : ℕ → ℝ≥0}
    (hrates : Tendsto (fun n => (rates n : ℝ)) atTop atTop) {Ns : ℕ → Ω → Measure (ℝ × E)}
    (h : ∀ n, IsPoissonRandomMeasure P (Ns n) ((rates n : ℝ≥0∞) • volume.prod ν))
    {g : ℝ × E → ℝ} (hg₁ : Integrable g (volume.prod ν)) (hg₂ : MemLp g 2 (volume.prod ν))
    {k : ℕ} (t u : Fin k → ℝ) :
    Tendsto (fun n => ∫ ω, cexp (I * ∑ j, (u j : ℂ) *
        (((markedShotNoise g (Ns n) (t j) ω - rates n * ∫ p, g p ∂(volume.prod ν)) /
          Real.sqrt (rates n) : ℝ) : ℂ)) ∂P) atTop
      (𝓝 (cexp (-(1 / 2 : ℂ) * ∑ j, ∑ l, (u j : ℂ) * (u l : ℂ) *
        ((∫ p, g p * g (p.1 + (t l - t j), p.2) ∂(volume.prod ν) : ℝ) : ℂ)))) := by
  sorry

end TauCetiRoadmap.ShotNoiseAndCampbellTheorem
