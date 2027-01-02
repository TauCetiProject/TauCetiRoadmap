module

public import Mathlib
public import TauCeti.NumberTheory.Pisot.Basic

/-!
# Bernoulli convolutions: target signatures

The roadmap is `README.md` in this folder; this file is not the roadmap. It states the roadmap's
principal definitions and headline theorems against the pinned Mathlib and Tau Ceti, each with
`sorry`. Every definition has a real body. Every other target, with its API and its Checks, is
specified in `README.md` only.
-/

@[expose] public section

namespace TauCetiRoadmap.BernoulliConvolutions

open MeasureTheory Filter Set Topology
open scoped ENNReal NNReal

/-! ## Layer 0: self-similarity, moments, Fourier transform, and continuity -/

/-- The fair-coin probability measure on `Bool`, defined via Mathlib's
`ProbabilityTheory.bernoulliMeasure` (README Conventions). -/
noncomputable def fairCoin : Measure Bool :=
  ProbabilityTheory.bernoulliMeasure true false ⟨(1 / 2 : ℝ), by constructor <;> norm_num⟩

/-- The i.i.d. fair-coin product measure on `ℕ → Bool` (README Conventions). -/
noncomputable def bernoulliSeqMeasure : Measure (ℕ → Bool) :=
  Measure.infinitePi fun _ : ℕ ↦ fairCoin

/-- Symmetric random power series `∑_{n ≥ 0} (±1) r^n` (README Conventions). -/
noncomputable def bernoulliSeries (r : ℝ) (ω : ℕ → Bool) : ℝ :=
  ∑' n : ℕ, (if ω n then (1 : ℝ) else -1) * r ^ n

/-- The symmetric Bernoulli convolution `ν_r` for `r ∈ (0, 1)` (README 0.1). -/
noncomputable def bernoulliConv (r : ℝ) : Measure ℝ :=
  bernoulliSeqMeasure.map (bernoulliSeries r)

/-- `[0, 1]`-normalized random power series `(1 - r) ∑_{n ≥ 0} b_n r^n` (README Conventions). -/
noncomputable def bernoulliUnitSeries (r : ℝ) (ω : ℕ → Bool) : ℝ :=
  (1 - r) * ∑' n : ℕ, (if ω n then (1 : ℝ) else 0) * r ^ n

/-- The `[0, 1]`-normalized Bernoulli convolution `ν_r^{unit}` (README 0.1). -/
noncomputable def bernoulliConvUnit (r : ℝ) : Measure ℝ :=
  bernoulliSeqMeasure.map (bernoulliUnitSeries r)

/-- IFS self-similarity and uniqueness of `bernoulliConv r` (README 0.1). -/
theorem bernoulliConv_selfSimilar {r : ℝ} (hr0 : 0 < r) (hr1 : r < 1) :
    IsProbabilityMeasure (bernoulliConv r) ∧
    bernoulliConv r =
      (1 / 2 : ℝ≥0∞) • (bernoulliConv r).map (fun x ↦ r * x - 1) +
      (1 / 2 : ℝ≥0∞) • (bernoulliConv r).map (fun x ↦ r * x + 1) ∧
    (∀ μ : Measure ℝ, IsProbabilityMeasure μ →
      μ = (1 / 2 : ℝ≥0∞) • μ.map (fun x ↦ r * x - 1) +
          (1 / 2 : ℝ≥0∞) • μ.map (fun x ↦ r * x + 1) →
      μ = bernoulliConv r) :=
  sorry

/-- Exact second and fourth moments of `bernoulliConv r` (README 0.1). -/
theorem bernoulliConv_moments {r : ℝ} (hr0 : 0 < r) (hr1 : r < 1) :
    (∫ x, x ∂(bernoulliConv r) = 0) ∧
    (∫ x, x ^ 2 ∂(bernoulliConv r) = (1 - r ^ 2)⁻¹) ∧
    (∫ x, x ^ 4 ∂(bernoulliConv r) = 3 * (1 - r ^ 2)⁻¹ ^ 2 - 2 * (1 - r ^ 4)⁻¹) :=
  sorry

/-- Infinite-product characteristic function of `bernoulliConv r` (README 0.2). -/
theorem charFun_bernoulliConv {r : ℝ} (hr0 : 0 < r) (hr1 : r < 1) (t : ℝ) :
    charFun (bernoulliConv r) t = ∏' n : ℕ, (Real.cos (r ^ n * t) : ℂ) :=
  sorry

/-- Continuity (non-atomicity): every Bernoulli convolution has no point masses (README 0.2). -/
theorem bernoulliConv_singleton_eq_zero {r : ℝ} (hr0 : 0 < r) (hr1 : r < 1) (x : ℝ) :
    bernoulliConv r {x} = 0 :=
  sorry

/-! ## Layer 1: support dichotomy, `r = 1 / 2`, and the Cantor regime `0 < r < 1 / 2` -/

/-- Support dichotomy: `(bernoulliConv r).support` is the full interval iff `1 / 2 ≤ r < 1`
(README 1.1). -/
theorem support_bernoulliConv_eq_Icc_iff {r : ℝ} (hr0 : 0 < r) (hr1 : r < 1) :
    (bernoulliConv r).support = Icc (-(1 - r)⁻¹) (1 - r)⁻¹ ↔ (1 / 2 : ℝ) ≤ r :=
  sorry

/-- At `r = 1 / 2`, `bernoulliConvUnit (1 / 2)` is Lebesgue measure on `[0, 1]` (README 1.1). -/
theorem bernoulliConvUnit_half_eq_volume :
    bernoulliConvUnit (1 / 2) = volume.restrict (Icc (0 : ℝ) 1) :=
  sorry

/-- Cantor regime `0 < r < 1 / 2`: Hausdorff dimension `log 2 / log(r⁻¹) < 1` and mutual
singularity with Lebesgue measure (README 1.1). -/
theorem bernoulliConv_singular_of_lt_half {r : ℝ} (hr0 : 0 < r) (hrhalf : r < 1 / 2) :
    dimH (bernoulliConv r).support = ENNReal.ofReal (Real.log 2 / Real.log r⁻¹) ∧
    (bernoulliConv r).MutuallySingular (volume : Measure ℝ) :=
  sorry

/-! ## Layer 2: Jessen–Wintner pure-type dichotomy and `r = 2^{-1/k}` smoothness -/

/-- **Jessen–Wintner pure-type theorem (1935)**: for every `r ∈ (0, 1)`, `bernoulliConv r` is
either purely absolutely continuous or purely singular with respect to Lebesgue measure
(README 2.1). -/
theorem jessen_wintner_pure_type {r : ℝ} (hr0 : 0 < r) (hr1 : r < 1) :
    (bernoulliConv r) ≪ (volume : Measure ℝ) ∨
      (bernoulliConv r).MutuallySingular (volume : Measure ℝ) :=
  sorry

/-- Smoothness at `r = 2^{-1/k}`: `bernoulliConv ((1 / 2) ^ (1 / k))` is absolutely continuous,
with a `C^{k - 2}` density for `k ≥ 2` (README 2.2). -/
theorem bernoulliConv_absolutelyContinuous_root_half {k : ℕ} (hk : 2 ≤ k) :
    ∃ f : ℝ → ℝ, (∀ x, 0 ≤ f x) ∧ ContDiff ℝ (k - 2) f ∧
      bernoulliConv ((1 / 2 : ℝ) ^ ((1 : ℝ) / k)) =
        (volume : Measure ℝ).withDensity (fun x ↦ ENNReal.ofReal (f x)) :=
  sorry

/-! ## Layer 3: Erdős's theorem on Pisot reciprocals -/

/-- **Erdős's theorem (1939)**: if `r ∈ (1 / 2, 1)` and `r⁻¹` is a Pisot number (`TauCeti.IsPisot`),
then `charFun (bernoulliConv r) (π r⁻ᵏ)` fails to vanish and `bernoulliConv r` is purely singular
(README 3.1). -/
theorem erdos_pisot_singular {r : ℝ} (hrhalf : 1 / 2 < r) (hr1 : r < 1)
    (hpisot : TauCeti.IsPisot r⁻¹) :
    ¬ Tendsto (fun k : ℕ ↦ charFun (bernoulliConv r) (Real.pi * (r⁻¹) ^ k)) atTop (nhds 0) ∧
    (bernoulliConv r).MutuallySingular (volume : Measure ℝ) :=
  sorry

/-- Golden-ratio sanity-check instantiation of `erdos_pisot_singular` (via
`TauCeti.isPisot_goldenRatio`): `ν_{(√5 - 1) / 2}` is purely singular despite full support
(README 3.1). -/
theorem bernoulliConv_goldenRatio_singular :
    (bernoulliConv ((Real.sqrt 5 - 1) / 2)).MutuallySingular (volume : Measure ℝ) :=
  sorry

/-! ## Layer 4: Garsia numbers, Solomyak's theorem, and the `ν_{2/3}` benchmark -/

/-- A real number `β ∈ (1, 2)` is a Garsia number when it is an algebraic integer with constant
term `±2` whose complex conjugates all lie outside the closed unit disc (README 4.1). -/
def IsGarsia (β : ℝ) : Prop :=
  IsIntegral ℤ β ∧ 1 < β ∧ β < 2 ∧
    |(minpoly ℤ β).coeff 0| = 2 ∧
    ∀ z ∈ (minpoly ℤ β).aroots ℂ, 1 < ‖z‖

/-- **Garsia's theorem (1962)**: if `r⁻¹` is a Garsia number, then `bernoulliConv r` is absolutely
continuous with a measurable bounded density (README 4.1). -/
theorem garsia_absolutelyContinuous_bounded_density {r : ℝ} (hrhalf : 1 / 2 < r) (hr1 : r < 1)
    (hgarsia : IsGarsia r⁻¹) :
    ∃ (f : ℝ → ℝ≥0∞) (C : ℝ≥0∞), Measurable f ∧ C < ⊤ ∧ (∀ x, f x ≤ C) ∧
      bernoulliConv r = (volume : Measure ℝ).withDensity f :=
  sorry

/-- **Solomyak's theorem (1995) / Peres–Solomyak (1996)**: for Lebesgue-almost every
`r ∈ (1 / 2, 1)`, `bernoulliConv r` is absolutely continuous with an `L²` density (README 4.3). -/
theorem solomyak_ae_absolutelyContinuous_L2 :
    ∀ᵐ r ∂((volume : Measure ℝ).restrict (Ioo (1 / 2 : ℝ) 1)),
      ∃ f : ℝ → ℝ, (∀ x, 0 ≤ f x) ∧ MemLp f 2 (volume : Measure ℝ) ∧
        bernoulliConv r = (volume : Measure ℝ).withDensity (fun x ↦ ENNReal.ofReal (f x)) :=
  sorry

/-- Worked sanity-check instantiation at `r = 2 / 3` combining the general support dichotomy,
continuity, and exact moment theorems (README 4.3). -/
theorem bernoulliConv_twoThirds_summary :
    (bernoulliConv (2 / 3)).support = Icc (-3 : ℝ) 3 ∧
    (bernoulliConvUnit (2 / 3)).support = Icc (0 : ℝ) 1 ∧
    (∀ x : ℝ, bernoulliConv (2 / 3) {x} = 0) ∧
    (∫ x, x ^ 2 ∂(bernoulliConv (2 / 3)) = 9 / 5) ∧
    (∫ x, x ^ 4 ∂(bernoulliConv (2 / 3)) = 2349 / 325) ∧
    (∫ x, (x - 1 / 2) ^ 2 ∂(bernoulliConvUnit (2 / 3)) = 1 / 20) :=
  sorry

end TauCetiRoadmap.BernoulliConvolutions
