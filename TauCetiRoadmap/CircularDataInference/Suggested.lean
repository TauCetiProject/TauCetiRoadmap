import Mathlib
import TauCeti.Analysis.SpecialFunctions.Bessel.I
import TauCeti.Analysis.Normed.Module.Normalize
import TauCeti.Probability.Distributions.VonMisesFisher.Basic

/-!
# Inference for circular and spherical data: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here suggest Lean forms for particular milestones; discharging all of them
finishes neither a layer nor the roadmap.

The headlines stated here are the maximum-entropy property of the von Mises–Fisher law, the
existence and uniqueness of its maximum likelihood estimate, its appearance as the law of the
direction of a Gaussian vector `ν + σ Z` given the radius, the Rayleigh limit
`(d / n) ‖∑ Xᵢ‖² ⇝ χ²(d)`, and for Kuiper's `V` and Watson's `U²`: independence of the origin
on the circle, the order-statistic and Fourier formulas, distribution-freeness, and the limit
laws, with Watson's limit law identified through the Kolmogorov distribution function. The
monotonicity and range of the mean resultant length (1.1) is stated as an input of the likelihood
theorem, not as a headline.

The definitions `IsIndependentIdenticallyDistributed` (MathematicalStatisticsFoundations 8.5),
`empiricalCdf`, `firstN`, `cvmStatistic` and `kolmogorovCdf` (MathematicalStatisticsNonparametric)
are copied verbatim, each in a section with the owner's `variable` line.
-/

open MeasureTheory ProbabilityTheory Filter Set Topology InformationTheory Metric
open scoped ENNReal NNReal RealInnerProductSpace

noncomputable section

namespace TauCetiRoadmap.CircularDataInference

open TauCeti TauCeti.Probability

local instance factTwoPiPos : Fact (0 < 2 * Real.pi) := ⟨Real.two_pi_pos⟩

/-! ## Copied definitions -/

section CopiedFoundations

variable {Ω Ω' E F : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']

/-- **Conventions** An i.i.d. family with law `P` (copied verbatim from
MathematicalStatisticsFoundations 8.5). -/
def IsIndependentIdenticallyDistributed {ι : Type*} [MeasurableSpace E] (μ : Measure Ω)
    (X : ι → Ω → E) (P : Measure E) : Prop :=
  (∀ i, Measurable (X i)) ∧ iIndepFun X μ ∧ ∀ i, μ.map (X i) = P

end CopiedFoundations

section CopiedNonparametricFoundations

variable {X Ω E : Type*} [MeasurableSpace X] [MeasurableSpace Ω]

/-- **Conventions** The empirical distribution function of a finite sample (copied verbatim from
MathematicalStatisticsNonparametric, Foundations section, its copy of
MathematicalStatisticsFoundations 9.1). -/
def empiricalCdf {n : ℕ} (x : Fin n → ℝ) (t : ℝ) : ℝ :=
  ((Finset.univ.filter fun i ↦ x i ≤ t).card : ℝ) / n

/-- **Conventions** The first `n` observations of a sequence, as a sample on `Fin n` (copied
verbatim from MathematicalStatisticsNonparametric, Foundations section). -/
def firstN {α : Type*} (Y : ℕ → Ω → α) (n : ℕ) (ω : Ω) : Fin n → α := fun i ↦ Y i ω

end CopiedNonparametricFoundations

section CopiedNonparametricLayer3

/-- **Conventions** The Cramér–von Mises statistic `n ∫ (F̂ₙ - F)² dP` (copied verbatim from
MathematicalStatisticsNonparametric 3.5). -/
def cvmStatistic (P : Measure ℝ) {n : ℕ} (x : Fin n → ℝ) : ℝ :=
  n * ∫ t, (empiricalCdf x t - cdf P t) ^ 2 ∂P

/-- **Conventions** The Kolmogorov distribution function (copied verbatim from
MathematicalStatisticsNonparametric 3.6). -/
def kolmogorovCdf (x : ℝ) : ℝ :=
  if 0 < x then 1 - 2 * ∑' k : ℕ, (-1) ^ k * Real.exp (-2 * (k + 1) ^ 2 * x ^ 2) else 0

end CopiedNonparametricLayer3

/-! ## Layer 1: the von Mises–Fisher model -/

section Layer1

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- **1.1** The mean resultant length `A_d(κ) = I_{d/2}(κ) / I_{d/2 - 1}(κ)` of the von
Mises–Fisher law on the sphere of a `d`-dimensional space. -/
def vmfMeanResultantLength (d : ℕ) (κ : ℝ) : ℝ :=
  Real.besselI ((d : ℝ) / 2) κ / Real.besselI ((d : ℝ) / 2 - 1) κ

/-- **1.1** For `d ≥ 2`, `A_d` is strictly increasing on `[0, ∞)` and maps it onto `[0, 1)`. -/
theorem strictMonoOn_vmfMeanResultantLength {d : ℕ} (hd : 2 ≤ d) :
    StrictMonoOn (vmfMeanResultantLength d) (Ici 0) ∧
      vmfMeanResultantLength d '' Ici 0 = Ico 0 1 := by
  sorry

/-- **1.2** Maximum entropy: among probability laws on the sphere with mean vector
`A_d(κ) m`, the von Mises–Fisher law of mean direction `m` and concentration `κ` has the least
relative entropy with respect to the uniform law, and it is the only law attaining it. -/
theorem klDiv_vonMisesFisherMeasure_le (hd : 2 ≤ Module.finrank ℝ E) (m : sphere (0 : E) 1)
    {κ : ℝ} (hκ : 0 ≤ κ) (P : Measure (sphere (0 : E) 1)) [IsProbabilityMeasure P]
    (hP : ∫ x, (x : E) ∂P = vmfMeanResultantLength (Module.finrank ℝ E) κ • (m : E)) :
    klDiv (vonMisesFisherMeasure m κ) (uniformSphereMeasure E) ≤
        klDiv P (uniformSphereMeasure E) ∧
      (klDiv P (uniformSphereMeasure E) =
          klDiv (vonMisesFisherMeasure m κ) (uniformSphereMeasure E) ↔
        P = vonMisesFisherMeasure m κ) := by
  sorry

/-- **1.3** The von Mises–Fisher log-likelihood of a sample `x` at mean direction `m` and
concentration `κ`: the sum of the logarithms of the densities `exp (κ ⟪m, xᵢ⟫) / Z` with respect
to the uniform law on the sphere, `Z = ∫ exp (κ ⟪m, y⟫) dσ(y)`. -/
def vmfLogLikelihood {n : ℕ} (x : Fin n → sphere (0 : E) 1) (m : sphere (0 : E) 1) (κ : ℝ) :
    ℝ :=
  ∑ i, (κ * ⟪(m : E), (x i : E)⟫ -
    Real.log (∫ y, Real.exp (κ * ⟪(m : E), (y : E)⟫) ∂uniformSphereMeasure E))

/-- **1.3** The maximum likelihood estimate of `(m, κ)` over `κ ≥ 0` exists and is unique
exactly when the resultant `S = ∑ xᵢ` satisfies `0 < ‖S‖ < n`. -/
theorem existsUnique_isMax_vmfLogLikelihood_iff (hd : 2 ≤ Module.finrank ℝ E) {n : ℕ}
    (x : Fin n → sphere (0 : E) 1) :
    (∃! p : sphere (0 : E) 1 × ℝ, 0 ≤ p.2 ∧
        ∀ q : sphere (0 : E) 1 × ℝ, 0 ≤ q.2 → vmfLogLikelihood x q.1 q.2 ≤
          vmfLogLikelihood x p.1 p.2) ↔
      0 < ‖∑ i, (x i : E)‖ ∧ ‖∑ i, (x i : E)‖ < n := by
  sorry

/-- **1.3** When `0 < ‖S‖ < n`, the maximiser is the mean direction `S / ‖S‖` and the unique
positive root `κ̂` of `A_d(κ̂) = ‖S‖ / n`. -/
theorem isMax_vmfLogLikelihood_iff (hd : 2 ≤ Module.finrank ℝ E) {n : ℕ}
    (x : Fin n → sphere (0 : E) 1) (hS : 0 < ‖∑ i, (x i : E)‖) (hSn : ‖∑ i, (x i : E)‖ < n)
    (p : sphere (0 : E) 1 × ℝ) (hp : 0 ≤ p.2) :
    (∀ q : sphere (0 : E) 1 × ℝ, 0 ≤ q.2 → vmfLogLikelihood x q.1 q.2 ≤
        vmfLogLikelihood x p.1 p.2) ↔
      ((p.1 : E) = ‖∑ i, (x i : E)‖⁻¹ • ∑ i, (x i : E) ∧
        vmfMeanResultantLength (Module.finrank ℝ E) p.2 = ‖∑ i, (x i : E)‖ / n) := by
  sorry

/-- **1.4** The kernel `r ↦` von Mises–Fisher law with natural parameter `(r / σ²) ν`. -/
def vmfDirectionKernel (ν : E) (σ : ℝ) : ProbabilityTheory.Kernel ℝ (sphere (0 : E) 1) where
  toFun r := vonMisesFisherNaturalMeasure ((r / σ ^ 2) • ν)
  measurable' := measurable_vonMisesFisherNaturalMeasure.comp (by fun_prop)

/-- **1.4** For `X = ν + σ Z` with `Z` standard Gaussian and `σ > 0`, the joint law of the
radius `‖X‖` and the direction of `X` is the law of the radius composed with the kernel that
sends the radius `r` to the von Mises–Fisher law with natural parameter `(r / σ²) ν`. -/
theorem map_norm_sphereDirection_gaussian (ν : E) {σ : ℝ} (hσ : 0 < σ)
    (e : sphere (0 : E) 1) :
    ((stdGaussian E).map fun z ↦ ν + σ • z).map (fun x ↦ (‖x‖, sphereDirection e x)) =
      (((stdGaussian E).map fun z ↦ ν + σ • z).map fun x ↦ ‖x‖) ⊗ₘ vmfDirectionKernel ν σ := by
  sorry

end Layer1

/-! ## Layer 2: the Rayleigh test -/

section Layer2

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]
  {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]

/-- **2.1** Rayleigh: for i.i.d. uniform directions on the sphere of a `d`-dimensional space,
`(d / n) ‖X₀ + ⋯ + X_{n-1}‖²` converges in law to `‖Z‖²` with `Z` standard Gaussian on `E`,
whose law is `χ²(d)`. -/
theorem tendstoInDistribution_rayleigh (X : ℕ → Ω → sphere (0 : E) 1)
    (hX : IsIndependentIdenticallyDistributed μ X (uniformSphereMeasure E)) :
    TendstoInDistribution
      (fun (n : ℕ) ω ↦ ((Module.finrank ℝ E : ℝ) / n) * ‖∑ i ∈ Finset.range n, (X i ω : E)‖ ^ 2)
      atTop (fun z : E ↦ ‖z‖ ^ 2) (fun _ ↦ μ) (stdGaussian E) := by
  sorry

end Layer2

/-! ## Layer 3: Kuiper's and Watson's statistics -/

section Layer3

/-- **3.1** Kuiper's statistic `V = sup_t (F̂ₙ - F) + sup_t (F - F̂ₙ)`, suprema over `ℚ`. -/
def kuiperStatistic (P : Measure ℝ) {n : ℕ} (x : Fin n → ℝ) : ℝ :=
  (⨆ t : ℚ, (empiricalCdf x t - cdf P t)) + ⨆ t : ℚ, (cdf P t - empiricalCdf x t)

/-- **3.1** Watson's statistic `U² = n ∫ (F̂ₙ - F - ∫ (F̂ₙ - F) dP)² dP`. -/
def watsonU2 (P : Measure ℝ) {n : ℕ} (x : Fin n → ℝ) : ℝ :=
  n * ∫ t, (empiricalCdf x t - cdf P t - ∫ s, (empiricalCdf x s - cdf P s) ∂P) ^ 2 ∂P

/-- **3.1** The real angle of a point of the circle in the chart `[a, a + 2π)`. -/
def circleChart (a : ℝ) (θ : AddCircle (2 * Real.pi)) : ℝ :=
  (AddCircle.equivIco (2 * Real.pi) a θ : ℝ)

/-- **3.1** Kuiper's statistic of circle data `θ` for the hypothesised law `ν`, computed with
the origin `a`. -/
def circleKuiper (ν : Measure (AddCircle (2 * Real.pi))) (a : ℝ) {n : ℕ}
    (θ : Fin n → AddCircle (2 * Real.pi)) : ℝ :=
  kuiperStatistic (ν.map (circleChart a)) fun i ↦ circleChart a (θ i)

/-- **3.1** Watson's statistic of circle data `θ` for the hypothesised law `ν`, computed with
the origin `a`. -/
def circleWatsonU2 (ν : Measure (AddCircle (2 * Real.pi))) (a : ℝ) {n : ℕ}
    (θ : Fin n → AddCircle (2 * Real.pi)) : ℝ :=
  watsonU2 (ν.map (circleChart a)) fun i ↦ circleChart a (θ i)

/-- **3.1** On the circle, Kuiper's and Watson's statistics do not depend on the origin. -/
theorem circleKuiper_circleWatsonU2_origin (ν : Measure (AddCircle (2 * Real.pi)))
    [IsProbabilityMeasure ν] (a b : ℝ) {n : ℕ} (θ : Fin n → AddCircle (2 * Real.pi)) :
    circleKuiper ν a θ = circleKuiper ν b θ ∧ circleWatsonU2 ν a θ = circleWatsonU2 ν b θ := by
  sorry

/-- **3.2** Watson's statistic is the Cramér–von Mises statistic minus `n (ū - 1/2)²`, with
`ū` the mean of the `F(xᵢ)`; with MathematicalStatisticsNonparametric's `cvmStatistic_eq` this is
the order-statistic formula for `U²`. -/
theorem watsonU2_eq_cvmStatistic_sub (P : Measure ℝ) [IsProbabilityMeasure P]
    (hP : Continuous (cdf P)) {n : ℕ} (x : Fin n → ℝ) :
    watsonU2 P x = cvmStatistic P x - n * ((∑ i, cdf P (x i)) / n - 1 / 2) ^ 2 := by
  sorry

/-- **3.3** Kuiper's order-statistic formula, with a zero-based index. -/
theorem kuiperStatistic_eq_iSup {n : ℕ} [NeZero n] (P : Measure ℝ) [IsProbabilityMeasure P]
    (hP : Continuous (cdf P)) (x : Fin n → ℝ) (hx : Monotone x) :
    kuiperStatistic P x =
      (⨆ i : Fin n, (((i : ℝ) + 1) / n - cdf P (x i))) + ⨆ i : Fin n, (cdf P (x i) - i / n) := by
  sorry

/-- **3.4** Kuiper's statistic is distribution-free for a continuous distribution function. -/
theorem map_kuiperStatistic_pi {n : ℕ} (P : Measure ℝ) [IsProbabilityMeasure P]
    (hP : Continuous (cdf P)) :
    (Measure.pi fun _ : Fin n ↦ P).map (kuiperStatistic P) =
      (Measure.pi fun _ : Fin n ↦ volume.restrict (Icc (0 : ℝ) 1)).map
        (kuiperStatistic (volume.restrict (Icc (0 : ℝ) 1))) := by
  sorry

/-- **3.4** Watson's statistic is distribution-free for a continuous distribution function. -/
theorem map_watsonU2_pi {n : ℕ} (P : Measure ℝ) [IsProbabilityMeasure P]
    (hP : Continuous (cdf P)) :
    (Measure.pi fun _ : Fin n ↦ P).map (watsonU2 P) =
      (Measure.pi fun _ : Fin n ↦ volume.restrict (Icc (0 : ℝ) 1)).map
        (watsonU2 (volume.restrict (Icc (0 : ℝ) 1))) := by
  sorry

/-- **3.5** Fourier form of Watson's statistic:
`U² = (2π² n)⁻¹ ∑_{j ≥ 1} |∑ᵢ exp (2πi j F(xᵢ))|² / j²`. -/
theorem watsonU2_eq_tsum (P : Measure ℝ) [IsProbabilityMeasure P] (hP : Continuous (cdf P))
    {n : ℕ} (x : Fin n → ℝ) :
    watsonU2 P x = (2 * Real.pi ^ 2 * n)⁻¹ * ∑' j : ℕ,
      ‖∑ i, Complex.exp (2 * Real.pi * Complex.I * ((j + 1 : ℕ) : ℂ) * (cdf P (x i) : ℂ))‖ ^ 2 /
        ((j : ℝ) + 1) ^ 2 := by
  sorry

end Layer3

/-! ## Layer 4: limit laws -/

section Layer4

/-- **4.1** The Watson series `∑_{j ≥ 1} (z_{2j-2}² + z_{2j-1}²) / (4π² j²)`, summed in `ℝ≥0∞`
and read in `ℝ`. -/
def watsonSeries (z : ℕ → ℝ) : ℝ :=
  (∑' j : ℕ, ENNReal.ofReal ((z (2 * j) ^ 2 + z (2 * j + 1) ^ 2) /
    (2 * ((j : ℝ) + 1) * Real.pi) ^ 2)).toReal

/-- **4.1** Watson's limit law: the law of `watsonSeries` under i.i.d. standard Gaussians. -/
def watsonLimitLaw : Measure ℝ :=
  (Measure.infinitePi fun _ : ℕ ↦ gaussianReal 0 1).map watsonSeries

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]

/-- **4.1** Watson's limit theorem: for i.i.d. observations from a law with continuous
distribution function, `U²` converges in law to the Watson series of i.i.d. standard Gaussians. -/
theorem tendstoInDistribution_watsonU2 (P : Measure ℝ) [IsProbabilityMeasure P]
    (hP : Continuous (cdf P)) (X : ℕ → Ω → ℝ) (hX : IsIndependentIdenticallyDistributed μ X P) :
    TendstoInDistribution (fun (n : ℕ) ω ↦ watsonU2 P (firstN X n ω)) atTop watsonSeries
      (fun _ ↦ μ) (Measure.infinitePi fun _ : ℕ ↦ gaussianReal 0 1) := by
  sorry

/-- **4.2** Watson's limit law is a probability law with mean `1/12` and variance `1/360`, and
its distribution function is `x ↦ K(π √x)` with `K` the Kolmogorov distribution function. -/
theorem watsonLimitLaw_cdf : IsProbabilityMeasure watsonLimitLaw ∧
    ∫ x, x ∂watsonLimitLaw = 1 / 12 ∧ Var[fun x ↦ x; watsonLimitLaw] = 1 / 360 ∧
    ∀ x, cdf watsonLimitLaw x = kolmogorovCdf (Real.pi * Real.sqrt x) := by
  sorry

/-- **4.3** Kuiper's limit theorem: for i.i.d. observations from a law with continuous
distribution function, `√n V` converges in law to the range `sup B - inf B` of a standard
Brownian bridge `B`, given here as a law on `C([0, 1], ℝ)` by its Gaussian marginals. -/
theorem tendstoInDistribution_kuiperStatistic (P : Measure ℝ) [IsProbabilityMeasure P]
    (hP : Continuous (cdf P)) (X : ℕ → Ω → ℝ) (hX : IsIndependentIdenticallyDistributed μ X P)
    (B : Measure C(unitInterval, ℝ)) [IsProbabilityMeasure B]
    (hB : ∀ (m : ℕ) (s : Fin m → unitInterval),
      B.map (fun x ↦ WithLp.toLp 2 fun j ↦ x (s j)) = multivariateGaussian 0
        (Matrix.of fun a b ↦ min (s a : ℝ) (s b) - (s a : ℝ) * s b)) :
    TendstoInDistribution (fun (n : ℕ) ω ↦ Real.sqrt n * kuiperStatistic P (firstN X n ω)) atTop
      (fun x : C(unitInterval, ℝ) ↦ (⨆ t, x t) - ⨅ t, x t) (fun _ ↦ μ) B := by
  sorry

end Layer4

end TauCetiRoadmap.CircularDataInference
