module

public import Mathlib

/-!
# Fourier restriction spaces and the Korteweg–de Vries equation: target signatures

The roadmap is `README.md`, and this file is not the roadmap. It states the headline theorems of the
README's summary against the pinned Mathlib, for smooth or Schwartz solutions and for the weak
solutions of Layer 10. The extension of the flows to all data in `H^s`, uniqueness in restriction
spaces, and the global attractor of Layer 11 on `L̇²(𝕋)` are not stated, because they need the
spaces of Layer 1 for rough functions, which the pinned libraries do not have. For the attractor,
the abstract criterion, the energy bound, asymptotic smoothing and the case of large damping are
stated.

* `sobolevNormSq` and `periodicSobolevNormSq` are the squares of the `H^s` norms of a function on
  `ℝ` and of a function of period `1`, with values in `ℝ≥0∞`. They are used for Schwartz functions
  and for smooth periodic functions only. The Fourier transform is an integral, and it is `0` by
  definition when the integrand is not integrable.
* `IsSchwartzSolution k μ` and `IsPeriodicSolution k μ` concern the equation
  `∂ₜu + ∂ₓ³u = 6μuᵏ∂ₓu`. The Korteweg–de Vries equation is the case `k = 1`, `μ = 1`, and the
  modified equation is the case `k = 2`, with `μ = 1` (defocusing) or `μ = -1` (focusing).
  `IsSchwartzNLSSolution μ` and `IsPeriodicNLSSolution μ` concern `i∂ₜu + ∂ₓ²u = μ|u|²u`. All
  solutions are defined for all times.
* `IsPeriodicWeakSolution k μ s T` concerns weak solutions of `∂ₜu + ∂ₓ³u = 6μuᵏ∂ₓu` on `[0, T]`
  with period `1` in space, continuous in time with values in `H^s`, tested against smooth functions
  of period `1` in space that vanish near `t = 0` and `t = T`.
* `IsDampedForcedSolution γ f` concerns smooth solutions of `∂ₜu + ∂ₓ³u + γu = 6u∂ₓu + f` with
  period `1` in space. `IsAbsorbing`, `IsAsymptoticallyCompact` and `IsGlobalAttractor` concern maps
  `S t` of a metric space for `t : ℝ≥0`.
* `restrictionNormSq h s b` is the square of the `X^{s,b}` norm on the line for the dispersion
  relation `τ = h(ξ)`. Functions of `(t, x)` are functions on `WithLp 2 (ℝ × ℝ)`, whose first
  coordinate is time, because Mathlib's Fourier transform needs an inner product space.
* Global well-posedness is stated as a Lipschitz bound in `H^s` for pairs of Schwartz or smooth
  solutions, on bounded sets of data and bounded time intervals. Such data are dense, so this is
  what extends the flow to all of `H^s`.
* Failure of uniform continuity is stated for pairs of Schwartz or smooth solutions, for every
  length `T` of the time interval and every radius of the ball of data.
* All norms appear squared. So the bounds `R` for the data, the constants `C` in the Lipschitz and
  smoothing bounds, and the numbers `δ` and `c` of Layer 8 refer to squares of norms, and the
  condition `γ^{3/2} > 11‖f‖₂` of Layer 11 appears as `121‖f‖₂² < γ³`.
-/

@[expose] public section

open MeasureTheory Set
open scoped ENNReal NNReal SchwartzMap FourierTransform ContDiff

noncomputable section

namespace TauCetiRoadmap.FourierRestrictionSpacesAndKdV

/-! ## Conventions: norms, the Airy relation and solutions -/

/-- The square of the `H^s` norm of a Schwartz function on the line,
`∫ (1 + ξ²)^s |f̂(ξ)|² dξ`. -/
def sobolevNormSq (s : ℝ) (f : ℝ → ℂ) : ℝ≥0∞ :=
  ∫⁻ ξ : ℝ, ENNReal.ofReal ((1 + ξ ^ 2) ^ s) * ‖𝓕 f ξ‖ₑ ^ 2

/-- The square of the `H^s` norm of a smooth function of period `1`, `∑ (1 + k²)^s |f̂(k)|²`, where
`f̂(k)` are the Fourier coefficients on `[0, 1]`. -/
def periodicSobolevNormSq (s : ℝ) (f : ℝ → ℂ) : ℝ≥0∞ :=
  ∑' k : ℤ, ENNReal.ofReal ((1 + (k : ℝ) ^ 2) ^ s) * ‖fourierCoeffOn zero_lt_one f k‖ₑ ^ 2

/-- The dispersion relation `τ = 4π²ξ³` of the Airy equation `∂ₜu + ∂ₓ³u = 0`. -/
def airyRelation (ξ : ℝ) : ℝ :=
  4 * Real.pi ^ 2 * ξ ^ 3

/-- `u` is a real solution of `∂ₜu + ∂ₓ³u = 6μuᵏ∂ₓu` on `ℝ × ℝ` that is continuous in time with
values in the Schwartz space. The Korteweg–de Vries equation is the case `k = 1`, `μ = 1`, and the
modified equation is the case `k = 2`. -/
structure IsSchwartzSolution (k : ℕ) (μ : ℝ) (u : ℝ → 𝓢(ℝ, ℝ)) : Prop where
  /-- The solution is continuous in time with values in the Schwartz space. -/
  continuous : Continuous u
  /-- The equation holds at every point. -/
  hasDerivAt (t x : ℝ) : HasDerivAt (fun r ↦ u r x)
    (6 * μ * u t x ^ k * deriv (u t) x - iteratedDeriv 3 (u t) x) t

/-- `u` is a smooth real solution of `∂ₜu + ∂ₓ³u = 6μuᵏ∂ₓu` on `ℝ × ℝ` that has period `1` in
space. -/
structure IsPeriodicSolution (k : ℕ) (μ : ℝ) (u : ℝ → ℝ → ℝ) : Prop where
  /-- The solution is smooth in time and space. -/
  contDiff : ContDiff ℝ ∞ (Function.uncurry u)
  /-- At every time the solution has period `1` in space. -/
  periodic (t : ℝ) : Function.Periodic (u t) 1
  /-- The equation holds at every point. -/
  hasDerivAt (t x : ℝ) : HasDerivAt (fun r ↦ u r x)
    (6 * μ * u t x ^ k * deriv (u t) x - iteratedDeriv 3 (u t) x) t

/-- `u` is a solution of the cubic Schrödinger equation `i∂ₜu + ∂ₓ²u = μ|u|²u` on `ℝ × ℝ` that is
continuous in time with values in the Schwartz space. -/
structure IsSchwartzNLSSolution (μ : ℝ) (u : ℝ → 𝓢(ℝ, ℂ)) : Prop where
  /-- The solution is continuous in time with values in the Schwartz space. -/
  continuous : Continuous u
  /-- The equation holds at every point. -/
  hasDerivAt (t x : ℝ) : HasDerivAt (fun r ↦ u r x)
    (Complex.I * (iteratedDeriv 2 (u t) x - μ * ‖u t x‖ ^ 2 * u t x)) t

/-- `u` is a smooth solution of the cubic Schrödinger equation `i∂ₜu + ∂ₓ²u = μ|u|²u` on `ℝ × ℝ`
that has period `1` in space. -/
structure IsPeriodicNLSSolution (μ : ℝ) (u : ℝ → ℝ → ℂ) : Prop where
  /-- The solution is smooth in time and space. -/
  contDiff : ContDiff ℝ ∞ (Function.uncurry u)
  /-- At every time the solution has period `1` in space. -/
  periodic (t : ℝ) : Function.Periodic (u t) 1
  /-- The equation holds at every point. -/
  hasDerivAt (t x : ℝ) : HasDerivAt (fun r ↦ u r x)
    (Complex.I * (iteratedDeriv 2 (u t) x - μ * ‖u t x‖ ^ 2 * u t x)) t

/-! ## Layer 1: Fourier restriction norms -/

/-- The square of the `X^{s,b}` norm for the dispersion relation `τ = h(ξ)`,
`∫∫ (1 + ξ²)^s (1 + (τ - h(ξ))²)^b |f̃(τ, ξ)|² dτ dξ`, where `f̃` is the space-time Fourier
transform. The first coordinate is time. -/
def restrictionNormSq (h : ℝ → ℝ) (s b : ℝ) (f : WithLp 2 (ℝ × ℝ) → ℂ) : ℝ≥0∞ :=
  ∫⁻ z : WithLp 2 (ℝ × ℝ),
    ENNReal.ofReal ((1 + z.snd ^ 2) ^ s * (1 + (z.fst - h z.snd) ^ 2) ^ b) * ‖𝓕 f z‖ₑ ^ 2

/-- The derivative `∂ₓf` of a function `f` of `(t, x)`. -/
def spaceDeriv (f : WithLp 2 (ℝ × ℝ) → ℂ) (z : WithLp 2 (ℝ × ℝ)) : ℂ :=
  lineDeriv ℝ f z (WithLp.toLp 2 (0, 1))

/-! ## Layer 2: the `L⁴` estimate -/

/-- **The `L⁴` estimate** for the Airy equation on the line: `‖u‖_{L⁴} ≤ C‖u‖_{X^{0,1/3}}`. -/
theorem exists_eLpNorm_four_sq_le :
    ∃ C : ℝ≥0, ∀ u : 𝓢(WithLp 2 (ℝ × ℝ), ℂ),
      eLpNorm u 4 volume ^ 2 ≤ C * restrictionNormSq airyRelation 0 (1 / 3) u := by
  sorry

/-! ## Layer 3: the bilinear estimate -/

/-- **The bilinear estimate** of Kenig, Ponce and Vega: for `s > -3/4` there are `b > 1/2` and
`b' > b - 1` with `‖∂ₓ(uv)‖_{X^{s,b'}} ≤ C‖u‖_{X^{s,b}}‖v‖_{X^{s,b}}`. -/
theorem exists_restrictionNormSq_spaceDeriv_mul_le {s : ℝ} (hs : -3 / 4 < s) :
    ∃ b b' : ℝ, 1 / 2 < b ∧ b - 1 < b' ∧ ∃ C : ℝ≥0, ∀ u v : 𝓢(WithLp 2 (ℝ × ℝ), ℂ),
      restrictionNormSq airyRelation s b' (spaceDeriv (⇑u * ⇑v)) ≤
        C * restrictionNormSq airyRelation s b u * restrictionNormSq airyRelation s b v := by
  sorry

/-- **The bilinear estimate fails** for `s ≤ -3/4`: for every real `b`, there is no constant `C`
with `‖∂ₓ(uv)‖_{X^{s,b-1}} ≤ C‖u‖_{X^{s,b}}‖v‖_{X^{s,b}}` for all Schwartz functions. -/
theorem exists_lt_restrictionNormSq_spaceDeriv_mul {s : ℝ} (hs : s ≤ -3 / 4) (b : ℝ) (C : ℝ≥0) :
    ∃ u v : 𝓢(WithLp 2 (ℝ × ℝ), ℂ),
      C * restrictionNormSq airyRelation s b u * restrictionNormSq airyRelation s b v <
        restrictionNormSq airyRelation s (b - 1) (spaceDeriv (⇑u * ⇑v)) := by
  sorry

/-! ## Layer 5: global solutions with smooth data, and the Schrödinger equation on the circle -/

/-- **Smooth solutions of KdV and mKdV on the circle.** For the Korteweg–de Vries equation
(`k = 1`, `μ = 1`) and the modified equation (`k = 2`, `μ = ±1`), smooth real data of period `1`
have a unique global smooth solution of period `1`. The case `k = 1`, `μ = -1` is the first case
for `-u`. -/
theorem existsUnique_isPeriodicSolution {k : ℕ} (hk : k = 1 ∨ k = 2) {μ : ℝ}
    (hμ : μ = 1 ∨ μ = -1) {f : ℝ → ℝ} (hf : ContDiff ℝ ∞ f) (hper : Function.Periodic f 1) :
    ∃! u : ℝ → ℝ → ℝ, IsPeriodicSolution k μ u ∧ u 0 = f := by
  sorry

/-- **Smooth solutions of the cubic Schrödinger equation on the circle.** Smooth data of period `1`
have a unique global smooth solution of period `1`. -/
theorem existsUnique_isPeriodicNLSSolution {μ : ℝ} (hμ : μ = 1 ∨ μ = -1) {f : ℝ → ℂ}
    (hf : ContDiff ℝ ∞ f) (hper : Function.Periodic f 1) :
    ∃! u : ℝ → ℝ → ℂ, IsPeriodicNLSSolution μ u ∧ u 0 = f := by
  sorry

/-- **Schwartz solutions of KdV and mKdV on the line.** For the Korteweg–de Vries equation
(`k = 1`, `μ = 1`) and the modified equation (`k = 2`, `μ = ±1`), real Schwartz data have a unique
global Schwartz solution. The case `k = 1`, `μ = -1` is the first case for `-u`. -/
theorem existsUnique_isSchwartzSolution {k : ℕ} (hk : k = 1 ∨ k = 2) {μ : ℝ}
    (hμ : μ = 1 ∨ μ = -1) (f : 𝓢(ℝ, ℝ)) :
    ∃! u : ℝ → 𝓢(ℝ, ℝ), IsSchwartzSolution k μ u ∧ u 0 = f := by
  sorry

/-- **Schwartz solutions of the cubic Schrödinger equation on the line.** Schwartz data have a
unique global Schwartz solution. -/
theorem existsUnique_isSchwartzNLSSolution {μ : ℝ} (hμ : μ = 1 ∨ μ = -1) (f : 𝓢(ℝ, ℂ)) :
    ∃! u : ℝ → 𝓢(ℝ, ℂ), IsSchwartzNLSSolution μ u ∧ u 0 = f := by
  sorry

/-- **The cubic Schrödinger equation on the circle** is globally well posed in `H^s` for `s ≥ 0`:
on bounded sets of data and bounded time intervals, the flow is Lipschitz in `H^s`. -/
theorem exists_periodicSobolevNormSq_sub_le_nls {μ s : ℝ} (hμ : μ = 1 ∨ μ = -1) (hs : 0 ≤ s)
    (T : ℝ) (R : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ u v : ℝ → ℝ → ℂ, IsPeriodicNLSSolution μ u → IsPeriodicNLSSolution μ v →
      periodicSobolevNormSq s (u 0) ≤ R → periodicSobolevNormSq s (v 0) ≤ R →
      ∀ t ∈ Icc (-T) T, periodicSobolevNormSq s (u t - v t) ≤
        C * periodicSobolevNormSq s (u 0 - v 0) := by
  sorry

/-! ## Layer 6: KdV on the line -/

/-- **KdV on the line** is globally well posed in `H^s` for `s > -3/4`: on bounded sets of data and
bounded time intervals, the flow is Lipschitz in `H^s`. -/
theorem exists_sobolevNormSq_sub_le_kdv {s : ℝ} (hs : -3 / 4 < s) (T : ℝ) (R : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ u v : ℝ → 𝓢(ℝ, ℝ), IsSchwartzSolution 1 1 u → IsSchwartzSolution 1 1 v →
      sobolevNormSq s (fun x ↦ u 0 x) ≤ R → sobolevNormSq s (fun x ↦ v 0 x) ≤ R →
      ∀ t ∈ Icc (-T) T, sobolevNormSq s (fun x ↦ u t x - v t x) ≤
        C * sobolevNormSq s (fun x ↦ u 0 x - v 0 x) := by
  sorry

/-! ## Layer 7: KdV on the circle, and mKdV -/

/-- **KdV on the circle** is globally well posed in `H^s` for `s ≥ -1/2`: on bounded sets of data
with the same mean and bounded time intervals, the flow is Lipschitz in `H^s`. -/
theorem exists_periodicSobolevNormSq_sub_le_kdv {s : ℝ} (hs : -1 / 2 ≤ s) (T : ℝ) (R : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ u v : ℝ → ℝ → ℝ, IsPeriodicSolution 1 1 u → IsPeriodicSolution 1 1 v →
      ∫ x in (0 : ℝ)..1, u 0 x = ∫ x in (0 : ℝ)..1, v 0 x →
      periodicSobolevNormSq s (fun x ↦ u 0 x) ≤ R →
      periodicSobolevNormSq s (fun x ↦ v 0 x) ≤ R →
      ∀ t ∈ Icc (-T) T, periodicSobolevNormSq s (fun x ↦ u t x - v t x) ≤
        C * periodicSobolevNormSq s (fun x ↦ u 0 x - v 0 x) := by
  sorry

/-- **mKdV on the line**, defocusing or focusing, is globally well posed in `H^s` for `s > 1/4`: on
bounded sets of data and bounded time intervals, the flow is Lipschitz in `H^s`. -/
theorem exists_sobolevNormSq_sub_le_mkdv {μ s : ℝ} (hμ : μ = 1 ∨ μ = -1) (hs : 1 / 4 < s) (T : ℝ)
    (R : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ u v : ℝ → 𝓢(ℝ, ℝ), IsSchwartzSolution 2 μ u → IsSchwartzSolution 2 μ v →
      sobolevNormSq s (fun x ↦ u 0 x) ≤ R → sobolevNormSq s (fun x ↦ v 0 x) ≤ R →
      ∀ t ∈ Icc (-T) T, sobolevNormSq s (fun x ↦ u t x - v t x) ≤
        C * sobolevNormSq s (fun x ↦ u 0 x - v 0 x) := by
  sorry

/-- **mKdV on the circle**, defocusing or focusing, is globally well posed in `H^s` for
`s ≥ 1/2`: on bounded sets of data with the same `L²` norm and bounded time intervals, the flow is
Lipschitz in `H^s`. -/
theorem exists_periodicSobolevNormSq_sub_le_mkdv {μ s : ℝ} (hμ : μ = 1 ∨ μ = -1) (hs : 1 / 2 ≤ s)
    (T : ℝ) (R : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ u v : ℝ → ℝ → ℝ, IsPeriodicSolution 2 μ u → IsPeriodicSolution 2 μ v →
      ∫ x in (0 : ℝ)..1, u 0 x ^ 2 = ∫ x in (0 : ℝ)..1, v 0 x ^ 2 →
      periodicSobolevNormSq s (fun x ↦ u 0 x) ≤ R →
      periodicSobolevNormSq s (fun x ↦ v 0 x) ≤ R →
      ∀ t ∈ Icc (-T) T, periodicSobolevNormSq s (fun x ↦ u t x - v t x) ≤
        C * periodicSobolevNormSq s (fun x ↦ u 0 x - v 0 x) := by
  sorry

/-! ## Layer 8: failure of uniform continuity -/

/-- **KdV on the circle below `-1/2`.** For `-2 ≤ s < -1/2` the flow on smooth data with mean zero
is not uniformly continuous in `H^s`, on any ball of data and any time interval. -/
theorem exists_le_periodicSobolevNormSq_sub_kdv {s : ℝ} (hs : s ∈ Ico (-2) (-1 / 2)) {T : ℝ}
    (hT : 0 < T) {R : ℝ≥0∞} (hR : 0 < R) :
    ∃ c > 0, ∀ δ > 0, ∃ u v : ℝ → ℝ → ℝ,
      IsPeriodicSolution 1 1 u ∧ IsPeriodicSolution 1 1 v ∧
      ∫ x in (0 : ℝ)..1, u 0 x = 0 ∧ ∫ x in (0 : ℝ)..1, v 0 x = 0 ∧
      periodicSobolevNormSq s (fun x ↦ u 0 x) ≤ R ∧
      periodicSobolevNormSq s (fun x ↦ v 0 x) ≤ R ∧
      periodicSobolevNormSq s (fun x ↦ u 0 x - v 0 x) ≤ δ ∧
      ∃ t ∈ Icc 0 T, c ≤ periodicSobolevNormSq s (fun x ↦ u t x - v t x) := by
  sorry

/-- **mKdV on the circle below `1/2`.** For `-1 ≤ s < 1/2` and both signs, the flow on smooth data
is not uniformly continuous in `H^s`, on any ball of data and any time interval, even for pairs of
data with equal `L²` norms. -/
theorem exists_le_periodicSobolevNormSq_sub_mkdv {μ s : ℝ} (hμ : μ = 1 ∨ μ = -1)
    (hs : s ∈ Ico (-1) (1 / 2)) {T : ℝ} (hT : 0 < T) {R : ℝ≥0∞} (hR : 0 < R) :
    ∃ c > 0, ∀ δ > 0, ∃ u v : ℝ → ℝ → ℝ,
      IsPeriodicSolution 2 μ u ∧ IsPeriodicSolution 2 μ v ∧
      ∫ x in (0 : ℝ)..1, u 0 x ^ 2 = ∫ x in (0 : ℝ)..1, v 0 x ^ 2 ∧
      periodicSobolevNormSq s (fun x ↦ u 0 x) ≤ R ∧
      periodicSobolevNormSq s (fun x ↦ v 0 x) ≤ R ∧
      periodicSobolevNormSq s (fun x ↦ u 0 x - v 0 x) ≤ δ ∧
      ∃ t ∈ Icc 0 T, c ≤ periodicSobolevNormSq s (fun x ↦ u t x - v t x) := by
  sorry

/-- **The cubic Schrödinger equation on the circle below `0`.** For `s < 0` and both signs, the
flow on smooth data is not uniformly continuous in `H^s`, on any ball of data and any time
interval. -/
theorem exists_le_periodicSobolevNormSq_sub_nls {μ s : ℝ} (hμ : μ = 1 ∨ μ = -1) (hs : s < 0)
    {T : ℝ} (hT : 0 < T) {R : ℝ≥0∞} (hR : 0 < R) :
    ∃ c > 0, ∀ δ > 0, ∃ u v : ℝ → ℝ → ℂ,
      IsPeriodicNLSSolution μ u ∧ IsPeriodicNLSSolution μ v ∧
      periodicSobolevNormSq s (u 0) ≤ R ∧ periodicSobolevNormSq s (v 0) ≤ R ∧
      periodicSobolevNormSq s (u 0 - v 0) ≤ δ ∧
      ∃ t ∈ Icc 0 T, c ≤ periodicSobolevNormSq s (u t - v t) := by
  sorry

/-- **The cubic Schrödinger equation on the line below `0`.** For `s < 0` and both signs, the flow
on Schwartz data is not uniformly continuous in `H^s`, on any ball of data and any time
interval. -/
theorem exists_le_sobolevNormSq_sub_nls {μ s : ℝ} (hμ : μ = 1 ∨ μ = -1) (hs : s < 0) {T : ℝ}
    (hT : 0 < T) {R : ℝ≥0∞} (hR : 0 < R) :
    ∃ c > 0, ∀ δ > 0, ∃ u v : ℝ → 𝓢(ℝ, ℂ),
      IsSchwartzNLSSolution μ u ∧ IsSchwartzNLSSolution μ v ∧
      sobolevNormSq s (u 0) ≤ R ∧ sobolevNormSq s (v 0) ≤ R ∧
      sobolevNormSq s (u 0 - v 0) ≤ δ ∧
      ∃ t ∈ Icc 0 T, c ≤ sobolevNormSq s (u t - v t) := by
  sorry

/-- **mKdV on the line below `1/4`.** For `-1/2 < s < 1/4` and both signs, the flow on real
Schwartz data is not uniformly continuous in `H^s`, on any ball of data and any time interval. -/
theorem exists_le_sobolevNormSq_sub_mkdv {μ s : ℝ} (hμ : μ = 1 ∨ μ = -1)
    (hs : s ∈ Ioo (-1 / 2) (1 / 4)) {T : ℝ} (hT : 0 < T) {R : ℝ≥0∞} (hR : 0 < R) :
    ∃ c > 0, ∀ δ > 0, ∃ u v : ℝ → 𝓢(ℝ, ℝ),
      IsSchwartzSolution 2 μ u ∧ IsSchwartzSolution 2 μ v ∧
      sobolevNormSq s (fun x ↦ u 0 x) ≤ R ∧ sobolevNormSq s (fun x ↦ v 0 x) ≤ R ∧
      sobolevNormSq s (fun x ↦ u 0 x - v 0 x) ≤ δ ∧
      ∃ t ∈ Icc 0 T, c ≤ sobolevNormSq s (fun x ↦ u t x - v t x) := by
  sorry

/-- **KdV on the line below `-3/4`.** For `-1 ≤ s < -3/4` the flow on real Schwartz data is not
uniformly continuous in `H^s`, on any ball of data and any time interval. -/
theorem exists_le_sobolevNormSq_sub_kdv {s : ℝ} (hs : s ∈ Ico (-1) (-3 / 4)) {T : ℝ} (hT : 0 < T)
    {R : ℝ≥0∞} (hR : 0 < R) :
    ∃ c > 0, ∀ δ > 0, ∃ u v : ℝ → 𝓢(ℝ, ℝ),
      IsSchwartzSolution 1 1 u ∧ IsSchwartzSolution 1 1 v ∧
      sobolevNormSq s (fun x ↦ u 0 x) ≤ R ∧ sobolevNormSq s (fun x ↦ v 0 x) ≤ R ∧
      sobolevNormSq s (fun x ↦ u 0 x - v 0 x) ≤ δ ∧
      ∃ t ∈ Icc 0 T, c ≤ sobolevNormSq s (fun x ↦ u t x - v t x) := by
  sorry

/-! ## Layer 9: the endpoints `s = -3/4` for KdV and `s = 1/4` for mKdV on the line -/

/-- **KdV on the line at the endpoint `-3/4`** is globally well posed: on bounded sets of data and
bounded time intervals, the flow is Lipschitz in `H^{-3/4}`. -/
theorem exists_sobolevNormSq_sub_le_kdv_endpoint (T : ℝ) (R : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ u v : ℝ → 𝓢(ℝ, ℝ), IsSchwartzSolution 1 1 u → IsSchwartzSolution 1 1 v →
      sobolevNormSq (-3 / 4) (fun x ↦ u 0 x) ≤ R → sobolevNormSq (-3 / 4) (fun x ↦ v 0 x) ≤ R →
      ∀ t ∈ Icc (-T) T, sobolevNormSq (-3 / 4) (fun x ↦ u t x - v t x) ≤
        C * sobolevNormSq (-3 / 4) (fun x ↦ u 0 x - v 0 x) := by
  sorry

/-- **mKdV on the line at the endpoint `1/4`**, defocusing or focusing, is globally well posed: on
bounded sets of data and bounded time intervals, the flow is Lipschitz in `H^{1/4}`. -/
theorem exists_sobolevNormSq_sub_le_mkdv_endpoint {μ : ℝ} (hμ : μ = 1 ∨ μ = -1) (T : ℝ)
    (R : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ u v : ℝ → 𝓢(ℝ, ℝ), IsSchwartzSolution 2 μ u → IsSchwartzSolution 2 μ v →
      sobolevNormSq (1 / 4) (fun x ↦ u 0 x) ≤ R → sobolevNormSq (1 / 4) (fun x ↦ v 0 x) ≤ R →
      ∀ t ∈ Icc (-T) T, sobolevNormSq (1 / 4) (fun x ↦ u t x - v t x) ≤
        C * sobolevNormSq (1 / 4) (fun x ↦ u 0 x - v 0 x) := by
  sorry

/-! ## Layer 10: normal forms on the circle -/

/-- `u` is a real weak solution of `∂ₜu + ∂ₓ³u = 6μuᵏ∂ₓu` on `[0, T] × ℝ` with period `1` in space,
continuous in time with values in `H^s`: the equation holds against smooth test functions of period
`1` in space that vanish near `t = 0` and `t = T`. It is used for KdV (`k = 1`, `μ = 1`) with
`s ≥ 0` and for mKdV (`k = 2`) with `s ≥ 1/2`, where the integrals in the weak form converge. -/
structure IsPeriodicWeakSolution (k : ℕ) (μ s T : ℝ) (u : ℝ → ℝ → ℝ) : Prop where
  /-- At every time the solution has period `1` in space. -/
  periodic (t : ℝ) (ht : t ∈ Icc 0 T) : Function.Periodic (u t) 1
  /-- At every time the solution is square integrable over a period. -/
  memLp (t : ℝ) (ht : t ∈ Icc 0 T) : MemLp (u t) 2 (volume.restrict (Ioc 0 1))
  /-- At every time the solution lies in `H^s`. -/
  finite (t : ℝ) (ht : t ∈ Icc 0 T) : periodicSobolevNormSq s (fun x ↦ u t x) ≠ ⊤
  /-- The solution is continuous in time with values in `H^s`. -/
  tendsto (t₀ : ℝ) (ht₀ : t₀ ∈ Icc 0 T) :
    Filter.Tendsto (fun t ↦ periodicSobolevNormSq s (fun x ↦ u t x - u t₀ x))
      (nhdsWithin t₀ (Icc 0 T)) (nhds 0)
  /-- The equation holds in the sense of distributions. -/
  weak (φ : ℝ → ℝ → ℝ) (hφ : ContDiff ℝ ∞ (Function.uncurry φ))
    (hper : ∀ t, Function.Periodic (φ t) 1) (hsupp : ∃ δ > 0, ∀ t ∉ Icc δ (T - δ), φ t = 0) :
    ∫ t in (0 : ℝ)..T, ∫ x in (0 : ℝ)..1,
      (u t x * (deriv (fun r ↦ φ r x) t + iteratedDeriv 3 (φ t) x) -
        6 * μ / (k + 1) * u t x ^ (k + 1) * deriv (φ t) x) = 0

/-- **Unconditional uniqueness** on the circle: two weak solutions of KdV in `C([0, T]; H^s)` for
`s ≥ 0`, or of mKdV in `C([0, T]; H^s)` for `s ≥ 1/2`, that agree at time `0` agree at all times. -/
theorem periodicSobolevNormSq_sub_eq_zero_of_isPeriodicWeakSolution {k : ℕ} {μ s T : ℝ}
    (hk : (k = 1 ∧ μ = 1 ∧ 0 ≤ s) ∨ (k = 2 ∧ (μ = 1 ∨ μ = -1) ∧ 1 / 2 ≤ s)) {u v : ℝ → ℝ → ℝ}
    (hu : IsPeriodicWeakSolution k μ s T u) (hv : IsPeriodicWeakSolution k μ s T v)
    (h0 : periodicSobolevNormSq s (fun x ↦ u 0 x - v 0 x) = 0) :
    ∀ t ∈ Icc 0 T, periodicSobolevNormSq s (fun x ↦ u t x - v t x) = 0 := by
  sorry

/-- **Nonlinear smoothing** for KdV on the circle: for `s > -1/2` and `0 ≤ a < min (2s + 1) 1`, a
solution with mean zero differs from the free solution `W(t)u(0)` by a function that is bounded in
`H^{s+a}` on bounded sets of data and bounded time intervals. The norm is squared. -/
theorem exists_tsum_fourierCoeff_sub_le_of_isPeriodicSolution {s a : ℝ} (hs : -1 / 2 < s)
    (ha : 0 ≤ a) (ha' : a < min (2 * s + 1) 1) (T : ℝ) (R : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ u : ℝ → ℝ → ℝ, IsPeriodicSolution 1 1 u → ∫ x in (0 : ℝ)..1, u 0 x = 0 →
      periodicSobolevNormSq s (fun x ↦ u 0 x) ≤ R → ∀ t ∈ Icc (-T) T,
      ∑' k : ℤ, ENNReal.ofReal ((1 + (k : ℝ) ^ 2) ^ (s + a)) *
        ‖fourierCoeffOn zero_lt_one (fun x ↦ (u t x : ℂ)) k -
          Complex.exp (8 * Real.pi ^ 3 * k ^ 3 * Complex.I * t) *
            fourierCoeffOn zero_lt_one (fun x ↦ (u 0 x : ℂ)) k‖ₑ ^ 2 ≤ C := by
  sorry

/-! ## Layer 11: the weakly damped, forced equation and its global attractor -/

/-- A set `B` is absorbing for the maps `S t`: every bounded set is mapped into `B` from some time
on. -/
def IsAbsorbing {X : Type*} [MetricSpace X] (S : ℝ≥0 → X → X) (B : Set X) : Prop :=
  ∀ D : Set X, Bornology.IsBounded D → ∀ᶠ t in Filter.atTop, MapsTo (S t) D B

/-- The maps `S t` are asymptotically compact on `B`: for `xₙ ∈ B` and `tₙ → ∞`, the sequence
`S tₙ xₙ` has a cluster point, and so a convergent subsequence. -/
def IsAsymptoticallyCompact {X : Type*} [MetricSpace X] (S : ℝ≥0 → X → X) (B : Set X) : Prop :=
  ∀ (t : ℕ → ℝ≥0) (x : ℕ → X), Filter.Tendsto t Filter.atTop Filter.atTop → (∀ n, x n ∈ B) →
    ∃ y, MapClusterPt y Filter.atTop (fun n ↦ S (t n) (x n))

/-- `A` is a global attractor of the maps `S t`: a compact invariant set that attracts every bounded
set uniformly. -/
structure IsGlobalAttractor {X : Type*} [MetricSpace X] (S : ℝ≥0 → X → X) (A : Set X) : Prop where
  /-- The attractor is compact. -/
  isCompact : IsCompact A
  /-- The attractor is invariant. -/
  image_eq (t : ℝ≥0) : S t '' A = A
  /-- The attractor attracts every bounded set uniformly: from some time on, the image of the set
  lies in the `ε`-neighbourhood of the attractor. -/
  attracts (D : Set X) (hD : Bornology.IsBounded D) (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ t in Filter.atTop, MapsTo (S t) D (Metric.thickening ε A)

/-- **Temam's criterion.** If the maps `S t` are continuous, satisfy `S (s + t) = S s ∘ S t`, and
have an absorbing set `B` on which they are asymptotically compact, then the ω-limit set of `B` is
a global attractor. Continuity in `t` is not assumed. -/
theorem isGlobalAttractor_omegaLimit {X : Type*} [MetricSpace X] {S : ℝ≥0 → X → X}
    (hadd : ∀ s t x, S (s + t) x = S s (S t x)) (hcont : ∀ t, Continuous (S t)) {B : Set X}
    (habs : IsAbsorbing S B) (hac : IsAsymptoticallyCompact S B) :
    IsGlobalAttractor S (omegaLimit Filter.atTop S B) := by
  sorry

/-- `u` is a smooth real solution of the weakly damped, forced equation
`∂ₜu + ∂ₓ³u + γu = 6u∂ₓu + f` on `[0, ∞) × ℝ` that has period `1` in space. -/
structure IsDampedForcedSolution (γ : ℝ) (f : ℝ → ℝ) (u : ℝ → ℝ → ℝ) : Prop where
  /-- The solution is smooth on `[0, ∞) × ℝ`. -/
  contDiffOn : ContDiffOn ℝ ∞ (Function.uncurry u) (Ici 0 ×ˢ univ)
  /-- At every time `t ≥ 0` the solution has period `1` in space. -/
  periodic (t : ℝ) (ht : 0 ≤ t) : Function.Periodic (u t) 1
  /-- The equation holds at every point with `t ≥ 0`, with a one-sided derivative at `t = 0`. -/
  hasDerivWithinAt (t x : ℝ) (ht : 0 ≤ t) : HasDerivWithinAt (fun r ↦ u r x)
    (6 * u t x * deriv (u t) x - iteratedDeriv 3 (u t) x - γ * u t x + f x) (Ici 0) t

/-- **The energy bound** for the weakly damped, forced equation: for `t ≥ 0`,
`‖u(t)‖₂² ≤ e^{-γt}‖u(0)‖₂² + (1 - e^{-γt})‖f‖₂²/γ²`, the norms taken over a period. -/
theorem integral_sq_le_of_isDampedForcedSolution {γ : ℝ} (hγ : 0 < γ) {f : ℝ → ℝ}
    {u : ℝ → ℝ → ℝ} (hu : IsDampedForcedSolution γ f u) {t : ℝ} (ht : 0 ≤ t) :
    ∫ x in (0 : ℝ)..1, u t x ^ 2 ≤ Real.exp (-γ * t) * (∫ x in (0 : ℝ)..1, u 0 x ^ 2) +
      (1 - Real.exp (-γ * t)) * (∫ x in (0 : ℝ)..1, f x ^ 2) / γ ^ 2 := by
  sorry

/-- **Asymptotic smoothing.** For `0 < s < 1` there is a constant `C`, depending only on `s`, `γ`
and `f`, such that for every `R` there is a time `T`, depending on `R`, after which every solution
with mean zero and `‖u(0)‖₂² ≤ R` differs from the damped free solution `e^{-γ(t-T)}W(t - T)u(T)`
by at most `C` in the square of the norm of `H^s`. -/
theorem exists_tsum_fourierCoeff_sub_le_of_isDampedForcedSolution {γ s : ℝ} (hγ : 0 < γ)
    (hs : s ∈ Ioo 0 1) {f : ℝ → ℝ} (hf : ContDiff ℝ ∞ f) (hper : Function.Periodic f 1)
    (hmean : ∫ x in (0 : ℝ)..1, f x = 0) :
    ∃ C : ℝ≥0, ∀ R : ℝ, ∃ T ≥ (0 : ℝ), ∀ u : ℝ → ℝ → ℝ, IsDampedForcedSolution γ f u →
      ∫ x in (0 : ℝ)..1, u 0 x = 0 → ∫ x in (0 : ℝ)..1, u 0 x ^ 2 ≤ R → ∀ t ≥ T,
      ∑' k : ℤ, ENNReal.ofReal ((1 + (k : ℝ) ^ 2) ^ s) *
        ‖fourierCoeffOn zero_lt_one (fun x ↦ (u t x : ℂ)) k -
          Complex.exp ((8 * Real.pi ^ 3 * k ^ 3 * Complex.I - γ) * (t - T)) *
            fourierCoeffOn zero_lt_one (fun x ↦ (u T x : ℂ)) k‖ₑ ^ 2 ≤ C := by
  sorry

/-- **Large damping.** If `γ³ > 121‖f‖₂²`, there is a smooth stationary solution `v`, and every
solution converges to it in `L²` at the rate `e^{-3γt/4}`. So the global attractor is `{v}`. -/
theorem exists_stationary_of_isDampedForcedSolution {γ : ℝ} (hγ : 0 < γ) {f : ℝ → ℝ}
    (hf : ContDiff ℝ ∞ f) (hper : Function.Periodic f 1) (hmean : ∫ x in (0 : ℝ)..1, f x = 0)
    (hlarge : 121 * ∫ x in (0 : ℝ)..1, f x ^ 2 < γ ^ 3) :
    ∃ v : ℝ → ℝ, ContDiff ℝ ∞ v ∧ Function.Periodic v 1 ∧
      (∀ x, iteratedDeriv 3 v x + γ * v x - 6 * v x * deriv v x = f x) ∧
      ∀ u : ℝ → ℝ → ℝ, IsDampedForcedSolution γ f u → ∀ t ≥ (0 : ℝ),
        ∫ x in (0 : ℝ)..1, (u t x - v x) ^ 2 ≤
          Real.exp (-(3 / 2) * γ * t) * ∫ x in (0 : ℝ)..1, (u 0 x - v x) ^ 2 := by
  sorry

end TauCetiRoadmap.FourierRestrictionSpacesAndKdV
