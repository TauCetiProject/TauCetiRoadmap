module

public import Mathlib

/-!
# Real zeros of random polynomials: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and each with `sorry`, the headlines of the
README, each with every conclusion the README attaches to it, together with the definitions their
statements need.

Conventions, as in the README and in GaussianFieldsSupremaAndExcursions: numbers of zeros are
`Set.encard` in `ℕ∞`, and their means are lower integrals `∫⁻`, finite or not. A centred Gaussian
coefficient vector is a random vector in `EuclideanSpace ℝ ι` with Mathlib's law
`multivariateGaussian 0 S`, or `stdGaussian` when `S = 1`.

`Eucl` and `coordDeriv` are verbatim local copies of the definitions of
GaussianFieldsSupremaAndExcursions (its Conventions and §6.3), each with a docstring naming owner
and section. The implementation namespace of the README is `TauCeti`; the prototypes live in this
roadmap's namespace.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology Set
open scoped ENNReal NNReal Matrix

namespace TauCetiRoadmap.RealZerosOfRandomPolynomials

/-- 1.2. Local copy of GaussianFieldsSupremaAndExcursions, Conventions (there a copy of
IntegralGeometryOfConvexBodies, Conventions, `Eucl`): the model Euclidean space `ℝ^d`. -/
abbrev Eucl (d : ℕ) := EuclideanSpace ℝ (Fin d)

variable {n : ℕ} in
/-- 1.2. Local copy of GaussianFieldsSupremaAndExcursions §6.3 (`coordDeriv`): differentiation
along the `i`th coordinate direction. -/
def coordDeriv (i : Fin n) (g : Eucl n → ℝ) (t : Eucl n) : ℝ :=
  fderiv ℝ g t (EuclideanSpace.single i 1)

/-! ## Layer 1: Gaussian linear combinations of functions -/

section Layer1

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 1.1. The Gram expression `q(v, v) q(v', v') − q(v, v')²` of the curve `v t = (φ i t)ᵢ` and
its derivative, for the quadratic form `q(x, y) = x ⬝ᵥ S *ᵥ y`. -/
def zeroGram {ι : Type*} [Fintype ι] (S : Matrix ι ι ℝ) (φ : ι → ℝ → ℝ) (t : ℝ) : ℝ :=
  let v : ι → ℝ := fun i ↦ φ i t
  let w : ι → ℝ := fun i ↦ deriv (φ i) t
  (v ⬝ᵥ S *ᵥ v) * (w ⬝ᵥ S *ᵥ w) - (v ⬝ᵥ S *ᵥ w) ^ 2

/-- 1.1. The Edelman–Kostlan zero intensity `√(zeroGram S φ t) / (π q(v, v))` of
`t ↦ ∑ i, a i * φ i t` for a coefficient vector `a` of law `N(0, S)`. -/
def zeroIntensity {ι : Type*} [Fintype ι] (S : Matrix ι ι ℝ) (φ : ι → ℝ → ℝ) (t : ℝ) : ℝ :=
  Real.sqrt (zeroGram S φ t) /
    (Real.pi * ((fun i ↦ φ i t) ⬝ᵥ S *ᵥ (fun i ↦ φ i t)))

/-- 1.1. **The Edelman–Kostlan formula** in one variable: for a centred Gaussian coefficient
vector `a` with covariance `S` and functions `φ i` of class `C²` on an open set `U` on which
`zeroGram S φ` is positive, the mean number of zeros of `t ↦ ∑ i, a i * φ i t` in a Borel set
`B ⊆ U` is the integral of `zeroIntensity S φ` over `B`. -/
theorem lintegral_encard_zeros_eq [IsProbabilityMeasure P] {ι : Type*} [Fintype ι]
    [DecidableEq ι] {S : Matrix ι ι ℝ} (hS : S.PosSemidef) {a : Ω → EuclideanSpace ℝ ι}
    (ha : HasLaw a (multivariateGaussian 0 S) P) {φ : ι → ℝ → ℝ} {U : Set ℝ} (hU : IsOpen U)
    (hφ : ∀ i, ContDiffOn ℝ 2 (φ i) U) (hnd : ∀ t ∈ U, 0 < zeroGram S φ t) {B : Set ℝ}
    (hB : MeasurableSet B) (hBU : B ⊆ U) :
    ∫⁻ ω, {t ∈ B | ∑ i, a ω i * φ i t = 0}.encard ∂P =
      ∫⁻ t in B, ENNReal.ofReal (zeroIntensity S φ t) := by
  sorry

/-- 1.2. The pull-back of the Fubini–Study metric along `t ↦ (φ i t)ᵢ` on `ℝ^m` for the
quadratic form of `S`: entry `(j, k)` is
`(q(v, v) q(∂ⱼ v, ∂ₖ v) − q(v, ∂ⱼ v) q(v, ∂ₖ v)) / q(v, v)²`. -/
def fubiniStudyPullback {ι : Type*} [Fintype ι] {m : ℕ} (S : Matrix ι ι ℝ)
    (φ : ι → Eucl m → ℝ) (t : Eucl m) : Matrix (Fin m) (Fin m) ℝ :=
  let v : ι → ℝ := fun i ↦ φ i t
  let w : Fin m → ι → ℝ := fun j i ↦ coordDeriv j (φ i) t
  let q : ℝ := v ⬝ᵥ S *ᵥ v
  Matrix.of fun j k ↦ (q * (w j ⬝ᵥ S *ᵥ w k) - (v ⬝ᵥ S *ᵥ w j) * (v ⬝ᵥ S *ᵥ w k)) / q ^ 2

/-- 1.2. **The Edelman–Kostlan formula for systems**: for `m` independent coefficient rows, each
of law `N(0, S)`, and functions `φ k` of class `C²` on an open `U ⊆ ℝ^m` on which `q(v, v) > 0`
and the pulled-back metric `G` is positive definite, the mean number of common zeros of the
`m` functions `t ↦ ∑ k, A i k * φ k t` in a Borel set `B ⊆ U` is
`∫_B π^{-(m+1)/2} Γ((m+1)/2) (det G)^{1/2}`. -/
theorem lintegral_encard_commonZeros_eq [IsProbabilityMeasure P] {ι : Type*} [Fintype ι]
    [DecidableEq ι] {m : ℕ} {S : Matrix ι ι ℝ} (hS : S.PosSemidef)
    {A : Fin m → Ω → EuclideanSpace ℝ ι} (hA : ∀ i, HasLaw (A i) (multivariateGaussian 0 S) P)
    (hind : iIndepFun A P) {φ : ι → Eucl m → ℝ} {U : Set (Eucl m)} (hU : IsOpen U)
    (hφ : ∀ k, ContDiffOn ℝ 2 (φ k) U)
    (hnd : ∀ t ∈ U, 0 < (fun k ↦ φ k t) ⬝ᵥ S *ᵥ (fun k ↦ φ k t) ∧
      (fubiniStudyPullback S φ t).PosDef)
    {B : Set (Eucl m)} (hB : MeasurableSet B) (hBU : B ⊆ U) :
    ∫⁻ ω, {t ∈ B | ∀ i, ∑ k, A i ω k * φ k t = 0}.encard ∂P =
      ∫⁻ t in B, ENNReal.ofReal (Real.pi ^ (-((m : ℝ) + 1) / 2) *
        Real.Gamma (((m : ℝ) + 1) / 2) * Real.sqrt (fubiniStudyPullback S φ t).det) := by
  sorry

end Layer1

/-! ## Layer 2: Kac polynomials -/

section Layer2

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 2.1. Kac's zero intensity
`ρₙ(t) = π⁻¹ (1/(1 − t²)² − (n + 1)² t^{2n}/(1 − t^{2n+2})²)^{1/2}`. -/
def kacIntensity (n : ℕ) (t : ℝ) : ℝ :=
  Real.sqrt (1 / (1 - t ^ 2) ^ 2 - ((n : ℝ) + 1) ^ 2 * t ^ (2 * n) / (1 - t ^ (2 * n + 2)) ^ 2) /
    Real.pi

/-- 2.1. **Kac's formula**: for independent standard normal coefficients `a 0, …, a n`, the mean
number of zeros of `∑ i, a i * t ^ i` in a Borel set `B` is `∫_B ρₙ`; the mean number of real
zeros is `4 ∫₀¹ ρₙ`; and each of `(−∞, −1)`, `(−1, 0)`, `(0, 1)`, `(1, ∞)` carries `∫₀¹ ρₙ`. -/
theorem kac_formula [IsProbabilityMeasure P] {n : ℕ} {a : Ω → EuclideanSpace ℝ (Fin (n + 1))}
    (ha : HasLaw a (stdGaussian (EuclideanSpace ℝ (Fin (n + 1)))) P) :
    (∀ B : Set ℝ, MeasurableSet B →
      ∫⁻ ω, {t ∈ B | ∑ i, a ω i * t ^ (i : ℕ) = 0}.encard ∂P =
        ∫⁻ t in B, ENNReal.ofReal (kacIntensity n t)) ∧
    ∫⁻ ω, {t : ℝ | ∑ i, a ω i * t ^ (i : ℕ) = 0}.encard ∂P =
      ENNReal.ofReal (4 * ∫ t in (0 : ℝ)..1, kacIntensity n t) ∧
    ∀ B ∈ ({Iio (-1), Ioo (-1) 0, Ioo 0 1, Ioi 1} : Set (Set ℝ)),
      ∫⁻ ω, {t ∈ B | ∑ i, a ω i * t ^ (i : ℕ) = 0}.encard ∂P =
        ENNReal.ofReal (∫ t in (0 : ℝ)..1, kacIntensity n t) := by
  sorry

/-- 2.2. The constant `C₁ = (2/π) (log 2 + ∫₀^∞ ((1/x² − 1/sinh² x)^{1/2} − 1/(x + 1)) dx)`. -/
def kacConstant : ℝ :=
  2 / Real.pi * (Real.log 2 +
    ∫ x in Ioi (0 : ℝ), (Real.sqrt (1 / x ^ 2 - 1 / Real.sinh x ^ 2) - 1 / (x + 1)))

/-- 2.2. **The asymptotics of Kac's formula**: for every `n` let `a n` be a vector of `n + 1`
independent standard normal coefficients; the mean number `E Nₙ` of real zeros of
`∑ i, a n i * t ^ i` satisfies `E Nₙ − (2/π) log n → C₁`. -/
theorem tendsto_kac_sub_log [IsProbabilityMeasure P]
    {a : (n : ℕ) → Ω → EuclideanSpace ℝ (Fin (n + 1))}
    (ha : ∀ n, HasLaw (a n) (stdGaussian (EuclideanSpace ℝ (Fin (n + 1)))) P) :
    Tendsto (fun n : ℕ ↦
        (∫⁻ ω, {t : ℝ | ∑ i, a n ω i * t ^ (i : ℕ) = 0}.encard ∂P).toReal -
          2 / Real.pi * Real.log n) atTop (𝓝 kacConstant) := by
  sorry

end Layer2

/-! ## Layer 3: Kostlan polynomials and the Shub–Smale theorem -/

section Layer3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 3.1. **Kostlan polynomials**: for independent centred normal coefficients with
`Var a i = C(n, i)`, the zeros of `∑ i, a i * t ^ i` have intensity `√n / (π (1 + t²))`, and their
mean number is `√n`. -/
theorem kostlan_expected_zeros [IsProbabilityMeasure P] {n : ℕ}
    {a : Ω → EuclideanSpace ℝ (Fin (n + 1))}
    (ha : HasLaw a (multivariateGaussian 0 (Matrix.diagonal fun i ↦ ((n.choose i : ℕ) : ℝ))) P) :
    (∀ B : Set ℝ, MeasurableSet B →
      ∫⁻ ω, {t ∈ B | ∑ i, a ω i * t ^ (i : ℕ) = 0}.encard ∂P =
        ∫⁻ t in B, ENNReal.ofReal (Real.sqrt n / (Real.pi * (1 + t ^ 2)))) ∧
    ∫⁻ ω, {t : ℝ | ∑ i, a ω i * t ^ (i : ℕ) = 0}.encard ∂P = ENNReal.ofReal (Real.sqrt n) := by
  sorry

/-- 3.2. Multi-indices `j : Fin m → ℕ` of total degree at most `d`, each entry stored in
`Fin (d + 1)`. -/
abbrev MultiIndex (m d : ℕ) : Type := {j : Fin m → Fin (d + 1) // ∑ k, (j k : ℕ) ≤ d}

/-- 3.2. The Kostlan variance of the coefficient of `t ^ j`, the multinomial coefficient
`d! / (j₁! ⋯ jₘ! (d − |j|)!)` of the `m + 1` numbers `j₁, …, jₘ, d − |j|`. -/
def kostlanWeight {m d : ℕ} (j : MultiIndex m d) : ℝ :=
  Nat.multinomial Finset.univ (Option.elim' (d - ∑ k, (j.1 k : ℕ)) fun k ↦ (j.1 k : ℕ))

/-- 3.2. **The Shub–Smale theorem**: for `m` independent Kostlan polynomials in `m` variables, of
degrees `d i`, the common real zeros have intensity
`π^{-(m+1)/2} Γ((m+1)/2) (d₁ ⋯ dₘ)^{1/2} (1 + ‖t‖²)^{-(m+1)/2}` on `ℝ^m`, and their mean number is
`(d₁ ⋯ dₘ)^{1/2}`. -/
theorem shub_smale_expected_zeros [IsProbabilityMeasure P] {m : ℕ} {d : Fin m → ℕ}
    {a : (i : Fin m) → Ω → EuclideanSpace ℝ (MultiIndex m (d i))}
    (ha : ∀ i, HasLaw (a i)
      (multivariateGaussian 0 (Matrix.diagonal fun j : MultiIndex m (d i) ↦ kostlanWeight j)) P)
    (hind : iIndepFun a P) :
    (∀ B : Set (Eucl m), MeasurableSet B →
      ∫⁻ ω, {t ∈ B | ∀ i, ∑ j, a i ω j * ∏ k, t k ^ (j.1 k : ℕ) = 0}.encard ∂P =
        ∫⁻ t in B, ENNReal.ofReal (Real.pi ^ (-((m : ℝ) + 1) / 2) *
          Real.Gamma (((m : ℝ) + 1) / 2) * Real.sqrt (∏ i, (d i : ℝ)) *
          (1 + ‖t‖ ^ 2) ^ (-((m : ℝ) + 1) / 2))) ∧
    ∫⁻ ω, {t : Eucl m | ∀ i, ∑ j, a i ω j * ∏ k, t k ^ (j.1 k : ℕ) = 0}.encard
        ∂P = ENNReal.ofReal (Real.sqrt (∏ i, (d i : ℝ))) := by
  sorry

end Layer3

/-! ## Layer 4: random trigonometric sums -/

section Layer4

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 4.1. **Random trigonometric sums**: for independent standard normal `c (inl k)`,
`c (inr k)`, amplitudes `σ` with `∑ σ k ² > 0` and real frequencies `ν`, the zeros of
`∑ k, σ k (c (inl k) cos (ν k t) + c (inr k) sin (ν k t))` have constant intensity
`π⁻¹ (∑ ν k ² σ k ² / ∑ σ k ²)^{1/2}`. -/
theorem trigSum_expected_zeros [IsProbabilityMeasure P] {K : ℕ}
    {c : Ω → EuclideanSpace ℝ (Fin K ⊕ Fin K)}
    (hc : HasLaw c (stdGaussian (EuclideanSpace ℝ (Fin K ⊕ Fin K))) P) (σ ν : Fin K → ℝ)
    (hσ : 0 < ∑ k, σ k ^ 2) {B : Set ℝ} (hB : MeasurableSet B) :
    ∫⁻ ω, {t ∈ B | ∑ k, σ k * (c ω (Sum.inl k) * Real.cos (ν k * t) +
        c ω (Sum.inr k) * Real.sin (ν k * t)) = 0}.encard ∂P =
      volume B * ENNReal.ofReal
        (Real.sqrt ((∑ k, ν k ^ 2 * σ k ^ 2) / ∑ k, σ k ^ 2) / Real.pi) := by
  sorry

end Layer4

/-! ## Layer 5: Gaussian random power series -/

section Layer5

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 5.1. **Almost sure limits of Gaussian processes are Gaussian**: if real Gaussian processes
`X N` converge almost surely to `Y t` at every `t`, then `Y` is a Gaussian process. -/
theorem isGaussianProcess_of_ae_tendsto [IsProbabilityMeasure P] {T : Type*}
    {X : ℕ → T → Ω → ℝ} {Y : T → Ω → ℝ} (hX : ∀ N, IsGaussianProcess (X N) P)
    (hlim : ∀ t, ∀ᵐ ω ∂P, Tendsto (fun N ↦ X N t ω) atTop (𝓝 (Y t ω))) :
    IsGaussianProcess Y P := by
  sorry

/-- 5.2. **Gaussian random power series**: for independent `a k` of law `N(0, c k)` with
`∑ c k r^{2k} < ∞` for every `r < R`, almost surely `∑ a k t ^ k` converges for every `|t| < R`;
on `{|t| < R}` the sum is a Gaussian process with covariance `∑ c k (s t)^k`. -/
theorem randomPowerSeries_isGaussianProcess [IsProbabilityMeasure P] {a : ℕ → Ω → ℝ}
    {c : ℕ → ℝ≥0} (ha : ∀ k, HasLaw (a k) (gaussianReal 0 (c k)) P) (hind : iIndepFun a P)
    {R : ℝ≥0∞} (hc : ∀ r : ℝ≥0, (r : ℝ≥0∞) < R → Summable fun k ↦ (c k : ℝ) * (r : ℝ) ^ (2 * k)) :
    (∀ᵐ ω ∂P, ∀ t : ℝ, ENNReal.ofReal |t| < R → Summable fun k ↦ a k ω * t ^ k) ∧
    IsGaussianProcess (fun (t : {t : ℝ // ENNReal.ofReal |t| < R}) ω ↦ ∑' k, a k ω * (t : ℝ) ^ k)
      P ∧
    ∀ s t : ℝ, ENNReal.ofReal |s| < R → ENNReal.ofReal |t| < R →
      cov[fun ω ↦ ∑' k, a k ω * s ^ k, fun ω ↦ ∑' k, a k ω * t ^ k; P] =
        ∑' k, (c k : ℝ) * (s * t) ^ k := by
  sorry

/-- 5.3. **Random power series with standard normal coefficients**: the zeros of
`∑' k, a k * t ^ k` in `(−1, 1)` have intensity `1 / (π (1 − t²))`; on `[x, y] ⊆ (−1, 1)` their
mean number is `(2π)⁻¹ log ((1 − x)(1 + y) / ((1 + x)(1 − y)))`. -/
theorem powerSeries_expected_zeros [IsProbabilityMeasure P] {a : ℕ → Ω → ℝ}
    (ha : ∀ k, HasLaw (a k) (gaussianReal 0 1) P) (hind : iIndepFun a P) :
    (∀ B : Set ℝ, MeasurableSet B → B ⊆ Ioo (-1) 1 →
      ∫⁻ ω, {t ∈ B | ∑' k, a k ω * t ^ k = 0}.encard ∂P =
        ∫⁻ t in B, ENNReal.ofReal (1 / (Real.pi * (1 - t ^ 2)))) ∧
    ∀ x y : ℝ, -1 < x → x ≤ y → y < 1 →
      ∫⁻ ω, {t ∈ Icc x y | ∑' k, a k ω * t ^ k = 0}.encard ∂P =
        ENNReal.ofReal (Real.log ((1 - x) * (1 + y) / ((1 + x) * (1 - y))) / (2 * Real.pi)) := by
  sorry

/-- 5.4. **Random entire series**: for independent `a k` of law `N(0, 1/k!)`, the zeros of
`∑' k, a k * t ^ k` are spread over `ℝ` with constant intensity `1/π`. -/
theorem entireSeries_expected_zeros [IsProbabilityMeasure P] {a : ℕ → Ω → ℝ}
    (ha : ∀ k, HasLaw (a k) (gaussianReal 0 ((k.factorial : ℝ≥0)⁻¹)) P) (hind : iIndepFun a P)
    {B : Set ℝ} (hB : MeasurableSet B) :
    ∫⁻ ω, {t ∈ B | ∑' k, a k ω * t ^ k = 0}.encard ∂P =
      volume B * ENNReal.ofReal (1 / Real.pi) := by
  sorry

end Layer5

end TauCetiRoadmap.RealZerosOfRandomPolynomials
