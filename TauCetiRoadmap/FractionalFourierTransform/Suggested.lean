import Mathlib
import TauCeti.Analysis.SpecialFunctions.Hermite.Function.Fourier.HilbertBasis
import TauCeti.Analysis.Normed.Lp.Diagonal.Basic

/-!
# The fractional Fourier transform: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's targets against
the pinned Mathlib and Tau Ceti, each theorem with `sorry`, together with the few definitions they
need; every definition has a real body. Every target of the README is statable at the pins and is
stated here.

The Fourier transform is Mathlib's, `𝓕 f (ξ) = ∫ e^{-2πixξ} f(x) dx`, and the Hermite basis is
Tau Ceti's `TauCeti.twoPiHermiteHilbertBasis ℂ` of `L²(ℝ)`, whose `n`-th vector `Φₙ` satisfies
`𝓕 Φₙ = (-i)ⁿ Φₙ`. The fractional Fourier transform of angle `α` multiplies the `n`-th coordinate
in this basis by `e^{-iαn}`. Position and momentum are `Q = x` and `P = -(i/2π) d/dx` on Schwartz
space, the pair for which Mathlib's transform turns `P` into `Q`.
-/

noncomputable section

open MeasureTheory Complex FourierTransform
open scoped InnerProductSpace ENNReal SchwartzMap lp

namespace TauCetiRoadmap.FractionalFourierTransform

local notation "L²" => Lp ℂ 2 (volume : Measure ℝ)

/-! ## Layer 1: the fractional Fourier group on `L²(ℝ)` -/

/-- 1.1 The multiplier sequence `n ↦ e^{-iαn}`, a bounded sequence of numbers of modulus one. -/
def fractionalFourierMultiplier (α : ℝ) : ℓ^∞(ℕ, ℂ) :=
  ⟨fun n : ℕ => Complex.exp (((-(α * n)) : ℝ) * Complex.I),
    memℓp_infty ⟨1, by
      rintro _ ⟨n, rfl⟩
      simp only [Complex.norm_exp_ofReal_mul_I, le_refl]⟩⟩

/-- 1.1 The fractional Fourier transform `F_α` of angle `α` on `L²(ℝ)`: the operator that
multiplies the `n`-th coordinate in the Hermite basis `Φₙ` of Mathlib's Fourier convention by
`e^{-iαn}`, that is `F_α f = Σₙ e^{-iαn} ⟪Φₙ, f⟫ Φₙ`. -/
def fractionalFourier (α : ℝ) : L² →L[ℂ] L² :=
  ((TauCeti.twoPiHermiteHilbertBasis ℂ).repr.symm.toContinuousLinearEquiv :
      ℓ²(ℕ, ℂ) →L[ℂ] L²) ∘L
    lp.diagonalCLM (fractionalFourierMultiplier α) ∘L
    ((TauCeti.twoPiHermiteHilbertBasis ℂ).repr.toContinuousLinearEquiv : L² →L[ℂ] ℓ²(ℕ, ℂ))

/-- 1.1 The fractional Fourier transforms form a strongly continuous one-parameter group of
unitary operators on `L²(ℝ)` of period `2π` that interpolates the Fourier transform: `F_0 = 1`,
`F_{α+β} = F_α F_β`, `F_{α+2π} = F_α`, every `F_α` is unitary, `α ↦ F_α f` is continuous for
every `f`, `F_{π/2}` is Mathlib's Fourier transform on `L²` and `F_π` is the parity
`f ↦ f(-·)`. -/
theorem fractionalFourier_unitaryGroup :
    fractionalFourier 0 = 1 ∧
    (∀ α β : ℝ, fractionalFourier (α + β) = fractionalFourier α * fractionalFourier β) ∧
    (∀ α : ℝ, fractionalFourier (α + 2 * Real.pi) = fractionalFourier α) ∧
    (∀ α : ℝ, fractionalFourier α ∈ unitary (L² →L[ℂ] L²)) ∧
    (∀ f : L², Continuous fun α : ℝ => fractionalFourier α f) ∧
    fractionalFourier (Real.pi / 2) = fourierCLM ℂ L² ∧
    ∀ f : L², fractionalFourier Real.pi f =
      Lp.compMeasurePreserving (fun x : ℝ => -x) (Measure.measurePreserving_neg volume) f := by
  sorry

/-- 1.2 Spectrum and eigenvectors. The spectrum of `F_α` is the closure of `{e^{-iαn} : n ∈ ℕ}`,
which is the whole unit circle when `α / (2π)` is irrational; and for every `c ∈ ℂ` the
eigenspace of `F_α` for `c` is the closed span of the `Φₙ` with `e^{-iαn} = c` (zero when there
is none). -/
theorem spectrum_eigenspace_fractionalFourier (α : ℝ) :
    spectrum ℂ (fractionalFourier α) =
        closure (Set.range fun n : ℕ => Complex.exp (((-(α * n)) : ℝ) * Complex.I)) ∧
    (Irrational (α / (2 * Real.pi)) →
      spectrum ℂ (fractionalFourier α) = Metric.sphere (0 : ℂ) 1) ∧
    ∀ c : ℂ, Module.End.eigenspace (fractionalFourier α : L² →ₗ[ℂ] L²) c =
      (Submodule.span ℂ (TauCeti.twoPiHermiteFunctionLp ℂ ''
        {n : ℕ | Complex.exp (((-(α * n)) : ℝ) * Complex.I) = c})).topologicalClosure := by
  sorry

/-- 1.3 The spectral projection of the Fourier transform for the eigenvalue `(-i)ᵏ`: the
polynomial `¼ Σ_{j<4} iᵏʲ 𝓕ʲ` in Mathlib's Fourier transform on `L²`. -/
def fourierProjection (k : ℕ) : L² →L[ℂ] L² :=
  (4 : ℂ)⁻¹ • ∑ j ∈ Finset.range 4, (Complex.I ^ (k * j)) • (fourierCLM ℂ L²) ^ j

/-- 1.3 The four eigenspaces of the Fourier transform. For `k < 4`, `fourierProjection k` is the
orthogonal projection of `L²(ℝ)` onto `{f : 𝓕 f = (-i)ᵏ f}`, which is the closed span of the
`Φₙ` with `n ≡ k (mod 4)`; the four projections are mutually orthogonal and sum to the
identity. -/
theorem fourierProjection_spec :
    (∀ k < 4, IsStarProjection (fourierProjection k) ∧
      LinearMap.range (fourierProjection k : L² →ₗ[ℂ] L²) =
        Module.End.eigenspace (fourierCLM ℂ L² : L² →ₗ[ℂ] L²) ((-Complex.I) ^ k) ∧
      LinearMap.range (fourierProjection k : L² →ₗ[ℂ] L²) =
        (Submodule.span ℂ (TauCeti.twoPiHermiteFunctionLp ℂ ''
          {n : ℕ | n % 4 = k})).topologicalClosure) ∧
    (∀ k < 4, ∀ l < 4, k ≠ l → fourierProjection k * fourierProjection l = 0) ∧
    ∑ k ∈ Finset.range 4, fourierProjection k = 1 := by
  sorry

/-! ## Layer 2: Schwartz space, the generator and the rotation of phase space -/

/-- 2.1 The fractional Fourier transforms restrict to Schwartz space: there are continuous linear
maps `T α` of `𝓢(ℝ, ℂ)` with `T α ψ = F_α ψ` in `L²`, and `α ↦ T α ψ` is continuous into
Schwartz space for every `ψ`. -/
theorem exists_schwartz_fractionalFourier :
    ∃ T : ℝ → 𝓢(ℝ, ℂ) →L[ℂ] 𝓢(ℝ, ℂ),
      (∀ α (ψ : 𝓢(ℝ, ℂ)), (T α ψ).toLp 2 = fractionalFourier α (ψ.toLp 2)) ∧
      ∀ ψ : 𝓢(ℝ, ℂ), Continuous fun α => T α ψ := by
  sorry

/-- 2.2 The position operator `Q ψ = x ψ` on Schwartz space. -/
def positionOperator : 𝓢(ℝ, ℂ) →L[ℂ] 𝓢(ℝ, ℂ) :=
  SchwartzMap.smulLeftCLM ℂ (fun x : ℝ => (x : ℂ))

/-- 2.2 The momentum operator `P ψ = -(i/2π) ψ'` on Schwartz space. -/
def momentumOperator : 𝓢(ℝ, ℂ) →L[ℂ] 𝓢(ℝ, ℂ) :=
  (-Complex.I / (2 * Real.pi)) • SchwartzMap.derivCLM ℂ ℂ

/-- 2.2 The number operator `N = π (Q² + P²) - ½`, that is
`N ψ = -(4π)⁻¹ ψ'' + π x² ψ - ½ ψ`, for which `N Φₙ = n Φₙ`. -/
def numberOperator : 𝓢(ℝ, ℂ) →L[ℂ] 𝓢(ℝ, ℂ) :=
  (Real.pi : ℂ) • (positionOperator ^ 2 + momentumOperator ^ 2) - (1 / 2 : ℂ) • 1

/-- 2.2 The generator. For a Schwartz function `ψ` and every real `α`, the curve `β ↦ F_β ψ` in
`L²(ℝ)` is differentiable at `α` with derivative `-i F_α (N ψ)`. -/
theorem hasDerivAt_fractionalFourier (ψ : 𝓢(ℝ, ℂ)) (α : ℝ) :
    HasDerivAt (fun β : ℝ => fractionalFourier β (ψ.toLp 2))
      ((-Complex.I) • fractionalFourier α ((numberOperator ψ).toLp 2)) α := by
  sorry

/-- 2.3 The rotation of position and momentum characterises `F_α` up to a scalar. A bounded
operator `U` on `L²(ℝ)` maps every Schwartz function `ψ` to a Schwartz function `φ` with
`Q φ = U (cos α · Q ψ + sin α · P ψ)` and `P φ = U (cos α · P ψ - sin α · Q ψ)` if and only if
`U = c F_α` for some `c ∈ ℂ`. -/
theorem rotation_iff_eq_smul_fractionalFourier (α : ℝ) (U : L² →L[ℂ] L²) :
    (∀ ψ : 𝓢(ℝ, ℂ), ∃ φ : 𝓢(ℝ, ℂ), U (ψ.toLp 2) = φ.toLp 2 ∧
      (positionOperator φ).toLp 2 =
        U ((Real.cos α • positionOperator ψ + Real.sin α • momentumOperator ψ).toLp 2) ∧
      (momentumOperator φ).toLp 2 =
        U ((Real.cos α • momentumOperator ψ - Real.sin α • positionOperator ψ).toLp 2)) ↔
    ∃ c : ℂ, U = c • fractionalFourier α := by
  sorry

/-! ## Layer 3: the kernel, time-frequency shifts and the Wigner distribution -/

/-- 3.1 The kernel of `F_α` for `sin α ≠ 0`,
`√(1 - i cot α) · exp(iπ((x² + y²) cot α - 2xy / sin α))`, with the principal square root
(`1 - i cot α` has real part `1`). -/
def fractionalFourierKernel (α x y : ℝ) : ℂ :=
  (1 - Complex.I * (Real.cot α : ℂ)) ^ (1 / 2 : ℂ) *
    Complex.exp (((Real.pi * ((x ^ 2 + y ^ 2) * Real.cot α - 2 * x * y / Real.sin α) : ℝ) : ℂ) *
      Complex.I)

/-- 3.1 The kernel formula. If `sin α ≠ 0` and `f ∈ L²(ℝ)` is integrable, then
`y ↦ K_α(x, y) f(y)` is integrable for every `x`, `x ↦ ∫ K_α(x, y) f(y) dy` is square
integrable, and its class is `F_α f`. -/
theorem fractionalFourier_eq_integral_kernel {α : ℝ} (hα : Real.sin α ≠ 0) (f : L²)
    (hf : Integrable (f : ℝ → ℂ) volume) :
    (∀ x, Integrable (fun y => fractionalFourierKernel α x y * f y) volume) ∧
      ∃ hm : MemLp (fun x : ℝ => ∫ y, fractionalFourierKernel α x y * f y) 2 volume,
        fractionalFourier α f = hm.toLp _ := by
  sorry

/-- 3.2 The time-frequency shift `(M_ξ T_x f)(t) = e^{2πiξt} f(t - x)`. -/
def timeFrequencyShift (x ξ : ℝ) (f : ℝ → ℂ) (t : ℝ) : ℂ :=
  Complex.exp (((2 * Real.pi * ξ * t : ℝ) : ℂ) * Complex.I) * f (t - x)

/-- 3.2 Covariance with time-frequency shifts. For `f ∈ L²(ℝ)` and real `α, x, ξ`, put
`x' = x cos α + ξ sin α` and `ξ' = ξ cos α - x sin α`. Then
`F_α (M_ξ T_x f) = e^{iπ(xξ - x'ξ')} M_{ξ'} T_{x'} (F_α f)`. -/
theorem fractionalFourier_timeFrequencyShift (α x ξ : ℝ) (f : L²) :
    ∃ (hf : MemLp (timeFrequencyShift x ξ f) 2 volume)
      (hg : MemLp (timeFrequencyShift (x * Real.cos α + ξ * Real.sin α)
        (ξ * Real.cos α - x * Real.sin α) (fractionalFourier α f)) 2 volume),
      fractionalFourier α (hf.toLp _) =
        Complex.exp (((Real.pi * (x * ξ - (x * Real.cos α + ξ * Real.sin α) *
          (ξ * Real.cos α - x * Real.sin α)) : ℝ) : ℂ) * Complex.I) • hg.toLp _ := by
  sorry

/-- 3.3 The Wigner distribution `W f (x, ξ) = ∫ f(x + t/2) conj(f(x - t/2)) e^{-2πiξt} dt`. -/
def wignerDistribution (f : ℝ → ℂ) (x ξ : ℝ) : ℂ :=
  ∫ t : ℝ, f (x + t / 2) * (starRingEnd ℂ) (f (x - t / 2)) *
    Complex.exp (((-(2 * Real.pi * ξ * t)) : ℝ) * Complex.I)

/-- 3.3 The Wigner distribution rotates. For `f ∈ L²(ℝ)` and real `α, x, ξ`,
`W (F_α f) (x cos α + ξ sin α, ξ cos α - x sin α) = W f (x, ξ)`. -/
theorem wignerDistribution_fractionalFourier (α : ℝ) (f : L²) (x ξ : ℝ) :
    wignerDistribution (fractionalFourier α f) (x * Real.cos α + ξ * Real.sin α)
        (ξ * Real.cos α - x * Real.sin α) =
      wignerDistribution f x ξ := by
  sorry

end TauCetiRoadmap.FractionalFourierTransform
