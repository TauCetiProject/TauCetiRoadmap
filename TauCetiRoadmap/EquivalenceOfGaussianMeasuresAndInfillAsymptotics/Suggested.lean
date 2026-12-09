module

public import Mathlib
public import TauCeti.Probability.Distributions.Gaussian.Density
public import TauCeti.Probability.Distributions.Gaussian.MixedMoments
public import TauCeti.Analysis.InnerProductSpace.HilbertSchmidt.Basic

/-!
# Equivalence of Gaussian measures and infill asymptotics: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`. This
file states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the headlines of the
README that carry a Lean name, each with every conclusion the README attaches to it, together with
the definitions their statements need and the one owned definition that only prose uses,
`IsMicroergodic` of 3.1, which the README's prose headline of 7.1 applies. The README's other
headlines are targets of the same standing, stated there in prose, each for the reason given: the
matrix Kantorovich inequality (1.1) is the finite form of MeansMajorizationAndDiscreteInequalities
§2.4 after the spectral theorem; the operator form of the Hilbert–Schmidt criterion (2.5) needs the
Gaussian space of a law as a Hilbert space with its covariance operator, a carrier neither library
has; and the microergodicity of `σ²/θ^{2ν}` (7.1) is one step from Zhang's theorem. The
finite-dimensional criterion and dichotomy (2.2) and Kakutani's criterion for Gaussian sequences
(2.3) are not targets here: they are BayesianInverseProblemsAndGaussianPriors §§1.2–1.3, which the
README cites as worked instances.

Conventions, as in the README. A Gaussian law of a field indexed by a type `D` is a probability
measure on `D → ℝ` with the product σ-algebra, under which the coordinates form a Gaussian
process with given mean and covariance. Equivalence of measures is written `μ ≪ ν ∧ ν ≪ μ` and
orthogonality `μ ⟂ₘ ν`. Prediction errors are those of the best affine predictor from finitely
many observations. Spectral densities use angular frequency: `C(h) = ∫ cos⟪h, ω⟫ f(ω) dω`.

Definitions owned by other roadmaps are roadmap-local verbatim copies of the `Suggested.lean` of
their owner, each with a docstring naming owner and section: the field vocabulary and the Matérn
correlation of SecondOrderRandomFields (§§1.1, 1.3, 4.1), best affine and best linear unbiased
prediction of SpatialLinearPredictionAndLikelihood (§§1.1, 2.1, 2.2), and the real-valued
Hellinger affinity of MathematicalStatisticsNonparametric (§1.1). No definition depends on
`sorry`. The implementation namespace of the README is `TauCeti`; the prototypes live in this
roadmap's namespace.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology Matrix
open scoped ENNReal NNReal RealInnerProductSpace MatrixOrder

namespace TauCetiRoadmap.EquivalenceOfGaussianMeasuresAndInfillAsymptotics

/-! ## Local copies of vocabulary owned elsewhere -/

section LocalCopies

variable {Ω T : Type*} [MeasurableSpace Ω]

/-- Local copy of SecondOrderRandomFields §1.1: a **second-order field**, every `Z t` square
integrable. -/
def IsSecondOrderField (Z : T → Ω → ℝ) (P : Measure Ω) : Prop :=
  ∀ t, MemLp (Z t) 2 P

variable {G : Type*} [AddCommGroup G]

/-- Local copy of SecondOrderRandomFields §1.3: a **second-order stationary field**: second
order, with constant mean and covariance invariant under translation of both arguments. -/
def IsSecondOrderStationary (Z : G → Ω → ℝ) (P : Measure Ω) : Prop :=
  IsSecondOrderField Z P ∧ (∀ s t, P[Z s] = P[Z t]) ∧
    ∀ s t h, cov[Z (s + h), Z (t + h); P] = cov[Z s, Z t; P]

/-- Local copy of SecondOrderRandomFields §1.3: the **stationary covariance**
`C(h) = Cov(Z(h), Z(0))`. -/
def stationaryCov (Z : G → Ω → ℝ) (P : Measure Ω) (h : G) : ℝ :=
  cov[Z h, Z 0; P]

/-- Local copy of SecondOrderRandomFields (Conventions; AnalyticNumberTheoryPartI §2.1a): the
modified Bessel function `K_ν(c) = ½ ∫₀^∞ exp(−c(u + u⁻¹)/2) u^{ν−1} du`. -/
def positiveAxisBesselK (ν : ℂ) (c : ℝ) : ℂ :=
  (1 / 2 : ℂ) * ∫ u : ℝ in Set.Ioi 0,
    Complex.exp (-(c : ℂ) * ((u : ℂ) + (u : ℂ)⁻¹) / 2) *
      Complex.exp (ν * (Real.log u : ℂ)) / (u : ℂ)

/-- Local copy of SecondOrderRandomFields §4.1: the **Matérn correlation**
`φ_{ν,θ}(t) = 2^{1−ν}/Γ(ν) (|t|/θ)^ν K_ν(|t|/θ)`, with `φ_{ν,θ}(0) = 1`. -/
def maternCorrelation (ν θ t : ℝ) : ℝ :=
  if t = 0 then 1 else
    2 ^ (1 - ν) / Real.Gamma ν * (|t| / θ) ^ ν * (positiveAxisBesselK ν (|t| / θ)).re

variable {ι : Type*} [Fintype ι]

/-- Local copy of SpatialLinearPredictionAndLikelihood §1.1: the mean squared error of the
affine predictor `c + ∑ wᵢ Yᵢ` of `ψ`. -/
def affineMSE (P : Measure Ω) (Y : ι → Ω → ℝ) (ψ : Ω → ℝ) (c : ℝ) (w : ι → ℝ) : ℝ :=
  ∫ ω, (ψ ω - c - ∑ i, w i * Y i ω) ^ 2 ∂P

/-- Local copy of SpatialLinearPredictionAndLikelihood §1.1: `(c, w)` is a **best affine
predictor** of `ψ` from `Y`. -/
def IsBestAffinePredictor (P : Measure Ω) (Y : ι → Ω → ℝ) (ψ : Ω → ℝ) (c : ℝ) (w : ι → ℝ) :
    Prop :=
  ∀ c' w', affineMSE P Y ψ c w ≤ affineMSE P Y ψ c' w'

/-- Local copy of SpatialLinearPredictionAndLikelihood §1.1: a chosen best affine predictor. -/
def bestAffineWeights (P : Measure Ω) (Y : ι → Ω → ℝ) (ψ : Ω → ℝ) : ℝ × (ι → ℝ) :=
  Classical.epsilon fun p : ℝ × (ι → ℝ) ↦ IsBestAffinePredictor P Y ψ p.1 p.2

/-- Local copy of SpatialLinearPredictionAndLikelihood §1.1: the **prediction error** of the
chosen best affine predictor. -/
def predictionError (P : Measure Ω) (Y : ι → Ω → ℝ) (ψ : Ω → ℝ) (ω : Ω) : ℝ :=
  ψ ω - (bestAffineWeights P Y ψ).1 - ∑ i, (bestAffineWeights P Y ψ).2 i * Y i ω

variable {p : ℕ}

/-- Local copy of SpatialLinearPredictionAndLikelihood §2.1: the **design matrix** with rows
`f(xᵢ)`. -/
def designMatrix (f : T → Fin p → ℝ) (x : ι → T) : Matrix ι (Fin p) ℝ :=
  Matrix.of fun i j ↦ f (x i) j

/-- Local copy of SpatialLinearPredictionAndLikelihood §2.1: the mean squared error, at trend
coefficient `β`, of an affine predictor under a linear trend. -/
def ukMSE (P : Measure Ω) (ε : T → Ω → ℝ) (f : T → Fin p → ℝ) (x : ι → T) (x₀ : T)
    (β : Fin p → ℝ) (c : ℝ) (w : ι → ℝ) : ℝ :=
  ∫ ω, (f x₀ ⬝ᵥ β + ε x₀ ω - c - ∑ i, w i * (f (x i) ⬝ᵥ β + ε (x i) ω)) ^ 2 ∂P

/-- Local copy of SpatialLinearPredictionAndLikelihood §2.1: an **unbiased** affine predictor,
unbiased at every `β`. -/
def IsUnbiasedPredictor (P : Measure Ω) (ε : T → Ω → ℝ) (f : T → Fin p → ℝ) (x : ι → T)
    (x₀ : T) (c : ℝ) (w : ι → ℝ) : Prop :=
  ∀ β : Fin p → ℝ,
    ∫ ω, (f x₀ ⬝ᵥ β + ε x₀ ω - c - ∑ i, w i * (f (x i) ⬝ᵥ β + ε (x i) ω)) ∂P = 0

/-- Local copy of SpatialLinearPredictionAndLikelihood §2.1: a **best linear unbiased
predictor**. -/
def IsBLUP (P : Measure Ω) (ε : T → Ω → ℝ) (f : T → Fin p → ℝ) (x : ι → T) (x₀ : T)
    (w : ι → ℝ) : Prop :=
  IsUnbiasedPredictor P ε f x x₀ 0 w ∧ ∀ c' w', IsUnbiasedPredictor P ε f x x₀ c' w' →
    ∀ β, ukMSE P ε f x x₀ β 0 w ≤ ukMSE P ε f x x₀ β c' w'

/-- Local copy of SpatialLinearPredictionAndLikelihood §2.2: chosen **kriging weights**. -/
def blupWeights (P : Measure Ω) (ε : T → Ω → ℝ) (f : T → Fin p → ℝ) (x : ι → T) (x₀ : T) :
    ι → ℝ :=
  Classical.epsilon fun w ↦ IsBLUP P ε f x x₀ w

end LocalCopies

section LocalCopiesNonparametric

variable {X : Type*} [MeasurableSpace X]

/-- Local copy of MathematicalStatisticsNonparametric §1.1: the Hellinger affinity
`∫ √(p q) dν`, with densities relative to `ν = P + Q`. -/
def hellingerAffinity (P Q : Measure X) : ℝ :=
  ∫ x, √((P.rnDeriv (P + Q) x).toReal * (Q.rnDeriv (P + Q) x).toReal) ∂(P + Q)

end LocalCopiesNonparametric

/-! ## Layer 1: misspecified prediction from finitely many observations -/

section Misspecified

variable {Ω ι : Type*} [MeasurableSpace Ω] [Fintype ι]

/-- **1.1** Pythagoras, Cleveland's bound and the presumed-error bounds. Let the observations
`Y` and the predictand `ψ` be centred and square integrable under the true law `P₀` and the
presumed law `P₁`, and let `a ≤ E₁ h² / E₀ h² ≤ b` for every `h` in their linear span with
`E₀ h² > 0`. With `eⱼ` the error of the best affine predictor computed under `Pⱼ`,
`1 ≤ E₀ e₁² / E₀ e₀² = 1 + E₀ (e₁ − e₀)² / E₀ e₀² ≤ 1 + (b − a)² / (4ab)` and
`a ≤ E₁ e₁² / E₀ e₁² ≤ b`. -/
theorem misspecified_prediction_bounds {P₀ P₁ : Measure Ω} [IsProbabilityMeasure P₀]
    [IsProbabilityMeasure P₁] {Y : ι → Ω → ℝ} {ψ : Ω → ℝ} (hY₀ : ∀ i, MemLp (Y i) 2 P₀)
    (hY₁ : ∀ i, MemLp (Y i) 2 P₁) (hψ₀ : MemLp ψ 2 P₀) (hψ₁ : MemLp ψ 2 P₁)
    (hcY₀ : ∀ i, P₀[Y i] = 0) (hcY₁ : ∀ i, P₁[Y i] = 0) (hcψ₀ : P₀[ψ] = 0) (hcψ₁ : P₁[ψ] = 0)
    {a b : ℝ} (ha : 0 < a)
    (hcomp : ∀ (c₀ : ℝ) (c : ι → ℝ),
      0 < ∫ ω, (c₀ * ψ ω + ∑ i, c i * Y i ω) ^ 2 ∂P₀ →
        a * ∫ ω, (c₀ * ψ ω + ∑ i, c i * Y i ω) ^ 2 ∂P₀ ≤
            ∫ ω, (c₀ * ψ ω + ∑ i, c i * Y i ω) ^ 2 ∂P₁ ∧
          ∫ ω, (c₀ * ψ ω + ∑ i, c i * Y i ω) ^ 2 ∂P₁ ≤
            b * ∫ ω, (c₀ * ψ ω + ∑ i, c i * Y i ω) ^ 2 ∂P₀)
    (he : 0 < ∫ ω, predictionError P₀ Y ψ ω ^ 2 ∂P₀) :
    let e₀ := predictionError P₀ Y ψ
    let e₁ := predictionError P₁ Y ψ
    1 ≤ (∫ ω, e₁ ω ^ 2 ∂P₀) / ∫ ω, e₀ ω ^ 2 ∂P₀ ∧
      (∫ ω, e₁ ω ^ 2 ∂P₀) / (∫ ω, e₀ ω ^ 2 ∂P₀) =
        1 + (∫ ω, (e₁ ω - e₀ ω) ^ 2 ∂P₀) / ∫ ω, e₀ ω ^ 2 ∂P₀ ∧
      (∫ ω, e₁ ω ^ 2 ∂P₀) / (∫ ω, e₀ ω ^ 2 ∂P₀) ≤ 1 + (b - a) ^ 2 / (4 * a * b) ∧
      a ≤ (∫ ω, e₁ ω ^ 2 ∂P₁) / ∫ ω, e₁ ω ^ 2 ∂P₀ ∧
      (∫ ω, e₁ ω ^ 2 ∂P₁) / (∫ ω, e₁ ω ^ 2 ∂P₀) ≤ b := by
  sorry

-- Route tool of 1.1: the spectral theorem, for the matrix Kantorovich inequality.
#check @Matrix.IsHermitian.spectral_theorem

/-- **1.2** The **ordered comparison**: if the presumed second moments are at most the true
ones on the span of `ψ` and `Y`, then `E₁ e₁² ≤ E₁ e₀² ≤ E₀ e₀² ≤ E₀ e₁²`. -/
theorem misspecified_prediction_chain {P₀ P₁ : Measure Ω} [IsProbabilityMeasure P₀]
    [IsProbabilityMeasure P₁] {Y : ι → Ω → ℝ} {ψ : Ω → ℝ} (hY₀ : ∀ i, MemLp (Y i) 2 P₀)
    (hY₁ : ∀ i, MemLp (Y i) 2 P₁) (hψ₀ : MemLp ψ 2 P₀) (hψ₁ : MemLp ψ 2 P₁)
    (hcY₀ : ∀ i, P₀[Y i] = 0) (hcY₁ : ∀ i, P₁[Y i] = 0) (hcψ₀ : P₀[ψ] = 0) (hcψ₁ : P₁[ψ] = 0)
    (hle : ∀ (c₀ : ℝ) (c : ι → ℝ),
      ∫ ω, (c₀ * ψ ω + ∑ i, c i * Y i ω) ^ 2 ∂P₁ ≤
        ∫ ω, (c₀ * ψ ω + ∑ i, c i * Y i ω) ^ 2 ∂P₀) :
    let e₀ := predictionError P₀ Y ψ
    let e₁ := predictionError P₁ Y ψ
    ∫ ω, e₁ ω ^ 2 ∂P₁ ≤ ∫ ω, e₀ ω ^ 2 ∂P₁ ∧ ∫ ω, e₀ ω ^ 2 ∂P₁ ≤ ∫ ω, e₀ ω ^ 2 ∂P₀ ∧
      ∫ ω, e₀ ω ^ 2 ∂P₀ ≤ ∫ ω, e₁ ω ^ 2 ∂P₀ := by
  sorry

/-- **1.2** **Perfect prediction under both laws**: if the two laws have the same null
combinations of `ψ` and `Y`, then `E₀ e₀² = 0` if and only if `E₀ e₁²`, `E₁ e₀²` and `E₁ e₁²` all
vanish. -/
theorem misspecified_prediction_eq_zero_iff {P₀ P₁ : Measure Ω} [IsProbabilityMeasure P₀]
    [IsProbabilityMeasure P₁] {Y : ι → Ω → ℝ} {ψ : Ω → ℝ} (hY₀ : ∀ i, MemLp (Y i) 2 P₀)
    (hY₁ : ∀ i, MemLp (Y i) 2 P₁) (hψ₀ : MemLp ψ 2 P₀) (hψ₁ : MemLp ψ 2 P₁)
    (hcY₀ : ∀ i, P₀[Y i] = 0) (hcY₁ : ∀ i, P₁[Y i] = 0) (hcψ₀ : P₀[ψ] = 0) (hcψ₁ : P₁[ψ] = 0)
    (hnull : ∀ (c₀ : ℝ) (c : ι → ℝ),
      ∫ ω, (c₀ * ψ ω + ∑ i, c i * Y i ω) ^ 2 ∂P₀ = 0 ↔
        ∫ ω, (c₀ * ψ ω + ∑ i, c i * Y i ω) ^ 2 ∂P₁ = 0) :
    let e₀ := predictionError P₀ Y ψ
    let e₁ := predictionError P₁ Y ψ
    ∫ ω, e₀ ω ^ 2 ∂P₀ = 0 ↔
      ∫ ω, e₁ ω ^ 2 ∂P₀ = 0 ∧ ∫ ω, e₀ ω ^ 2 ∂P₁ = 0 ∧ ∫ ω, e₁ ω ^ 2 ∂P₁ = 0 := by
  sorry

end Misspecified

/-! ## Layer 2: equivalence and orthogonality of Gaussian measures -/

section PathSpace

variable {D : Type*}

/-- **2.1** Under `μ`, the coordinates of `D → ℝ` form a Gaussian field with mean `m` and
covariance `K`. -/
def IsGaussianFieldLaw (m : D → ℝ) (K : D → D → ℝ) (μ : Measure (D → ℝ)) : Prop :=
  IsProbabilityMeasure μ ∧ IsGaussianProcess (fun t (x : D → ℝ) ↦ x t) μ ∧
    (∀ t, ∫ x, x t ∂μ = m t) ∧ ∀ s t, cov[fun x : D → ℝ ↦ x s, fun x ↦ x t; μ] = K s t

open Classical in
/-- **2.1** The law `G_D(m, K)` on `D → ℝ` of the Gaussian field with mean `m` and covariance
`K`, and the Dirac mass at `m` when no such law exists. -/
def gaussianFieldLaw (m : D → ℝ) (K : D → D → ℝ) : Measure (D → ℝ) :=
  if h : ∃ μ, IsGaussianFieldLaw m K μ then Classical.choose h else Measure.dirac m

/-- **2.1** `G_D(m, K)` is a probability measure. -/
instance (m : D → ℝ) (K : D → D → ℝ) : IsProbabilityMeasure (gaussianFieldLaw m K) := by
  rw [gaussianFieldLaw]
  split_ifs with h
  · exact (Classical.choose_spec h).1
  · infer_instance

/-- **2.1** For a positive semidefinite covariance, `G_D(m, K)` is the unique Gaussian field law
with mean `m` and covariance `K`. -/
theorem isGaussianFieldLaw_iff_eq_gaussianFieldLaw (m : D → ℝ) {K : D → D → ℝ}
    (hK : (Matrix.of K).PosSemidef) (μ : Measure (D → ℝ)) :
    IsGaussianFieldLaw m K μ ↔ μ = gaussianFieldLaw m K := by
  sorry

end PathSpace

-- 2.2 (BayesianInverseProblemsAndGaussianPriors §1.2 in finite dimension), direct route: supports
-- of Gaussian vectors and singularity of a degenerate one.
#check @TauCeti.Probability.support_multivariateGaussian
#check @TauCeti.Probability.mutuallySingular_multivariateGaussian_volume

section Products

/-- **2.3** The **Hellinger affinity of two Gaussian laws** on `ℝ`:
`√(2√(vw)/(v + w)) · exp(−(a − b)² / (4(v + w)))`. -/
theorem hellingerAffinity_gaussianReal_gaussianReal (a b : ℝ) {v w : ℝ≥0} (hv : v ≠ 0)
    (hw : w ≠ 0) :
    hellingerAffinity (gaussianReal a v) (gaussianReal b w) =
      √(2 * √((v : ℝ) * w) / (v + w)) * Real.exp (-(a - b) ^ 2 / (4 * (v + w))) := by
  sorry

-- 2.3, Kakutani's criterion for Gaussian sequences, is not a target here: it is
-- BayesianInverseProblemsAndGaussianPriors §1.3 (diagonal covariances) read on `ℕ → ℝ`.
#check @Measure.infinitePi

end Products

section PathSpaceDichotomy

variable {D : Type*}

/-- **2.4** The **Feldman–Hájek dichotomy**: two Gaussian field laws on `D → ℝ` are either
equivalent or orthogonal. -/
theorem gaussianFieldLaw_equiv_or_mutuallySingular (m₀ m₁ : D → ℝ) (K₀ K₁ : D → D → ℝ) :
    (gaussianFieldLaw m₀ K₀ ≪ gaussianFieldLaw m₁ K₁ ∧
        gaussianFieldLaw m₁ K₁ ≪ gaussianFieldLaw m₀ K₀) ∨
      gaussianFieldLaw m₀ K₀ ⟂ₘ gaussianFieldLaw m₁ K₁ := by
  sorry

/-- **2.4** **Mean and covariance separate**: `G_D(m₀, K₀) ≡ G_D(m₁, K₁)` iff
`G_D(m₀, K₀) ≡ G_D(m₁, K₀)` and `G_D(m₀, K₀) ≡ G_D(m₀, K₁)`. -/
theorem gaussianFieldLaw_equiv_iff (m₀ m₁ : D → ℝ) (K₀ K₁ : D → D → ℝ) :
    (gaussianFieldLaw m₀ K₀ ≪ gaussianFieldLaw m₁ K₁ ∧
        gaussianFieldLaw m₁ K₁ ≪ gaussianFieldLaw m₀ K₀) ↔
      (gaussianFieldLaw m₀ K₀ ≪ gaussianFieldLaw m₁ K₀ ∧
          gaussianFieldLaw m₁ K₀ ≪ gaussianFieldLaw m₀ K₀) ∧
        (gaussianFieldLaw m₀ K₀ ≪ gaussianFieldLaw m₀ K₁ ∧
          gaussianFieldLaw m₀ K₁ ≪ gaussianFieldLaw m₀ K₀) := by
  sorry

/-- **2.5** The **Hilbert–Schmidt criterion**. Let the variances under the two laws be
comparable on the linear span of the coordinates, and let `(ψⱼ)` be an orthonormal basis of the
Gaussian space of `G_D(m₀, K₀)` made of finite combinations of centred coordinates, whose finite
combinations approximate every centred coordinate in `L²` of both laws. With
`b_{jk} = Cov₁(ψⱼ, ψₖ) − δ_{jk}` and `μⱼ = E₁ ψⱼ − E₀ ψⱼ`, the laws are equivalent iff
`∑ b_{jk}² < ∞` and `∑ μⱼ² < ∞`. -/
theorem gaussianFieldLaw_equiv_iff_summable {J : Type*} [Countable J] [DecidableEq J]
    (m₀ m₁ : D → ℝ) {K₀ K₁ : D → D → ℝ}
    (hcomp : ∃ a b : ℝ, 0 < a ∧ ∀ (S : Finset D) (c : D → ℝ),
      a * Var[fun x ↦ ∑ t ∈ S, c t * x t; gaussianFieldLaw m₀ K₀] ≤
          Var[fun x ↦ ∑ t ∈ S, c t * x t; gaussianFieldLaw m₁ K₁] ∧
        Var[fun x ↦ ∑ t ∈ S, c t * x t; gaussianFieldLaw m₁ K₁] ≤
          b * Var[fun x ↦ ∑ t ∈ S, c t * x t; gaussianFieldLaw m₀ K₀])
    (ψ : J → (D → ℝ) → ℝ)
    (hψ : ∀ j, ∃ (S : Finset D) (c : D → ℝ), ψ j = fun x ↦ ∑ t ∈ S, c t * (x t - m₀ t))
    (hon : ∀ j k, ∫ x, ψ j x * ψ k x ∂(gaussianFieldLaw m₀ K₀) = if j = k then 1 else 0)
    (hbasis₀ : ∀ t, ∀ ε > (0 : ℝ), ∃ (S : Finset J) (c : J → ℝ),
      ∫ x, (x t - m₀ t - ∑ j ∈ S, c j * ψ j x) ^ 2 ∂(gaussianFieldLaw m₀ K₀) < ε)
    (hbasis₁ : ∀ t, ∀ ε > (0 : ℝ), ∃ (S : Finset J) (c : J → ℝ),
      ∫ x, (x t - m₀ t - ∑ j ∈ S, c j * ψ j x) ^ 2 ∂(gaussianFieldLaw m₁ K₁) < ε) :
    (gaussianFieldLaw m₀ K₀ ≪ gaussianFieldLaw m₁ K₁ ∧
        gaussianFieldLaw m₁ K₁ ≪ gaussianFieldLaw m₀ K₀) ↔
      Summable (fun p : J × J ↦ (cov[ψ p.1, ψ p.2; gaussianFieldLaw m₁ K₁] -
          if p.1 = p.2 then 1 else 0) ^ 2) ∧
        Summable fun j ↦ (∫ x, ψ j x ∂(gaussianFieldLaw m₁ K₁) -
          ∫ x, ψ j x ∂(gaussianFieldLaw m₀ K₀)) ^ 2 := by
  sorry

/-- **2.6** **Admissible mean shifts**: `G_D(m, K) ≡ G_D(0, K)` iff `m` is a function of the
reproducing kernel Hilbert space of `K`. -/
theorem gaussianFieldLaw_equiv_zero_iff_exists_rkhs (m : D → ℝ) {K : D → D → ℝ}
    (H : Type*) [NormedAddCommGroup H]
    [InnerProductSpace ℝ H] [CompleteSpace H] [RKHS ℝ H D ℝ]
    (hH : ∀ s t, RKHS.kernel H s t 1 = K s t) :
    (gaussianFieldLaw m K ≪ gaussianFieldLaw 0 K ∧ gaussianFieldLaw 0 K ≪ gaussianFieldLaw m K) ↔
      ∃ h : H, ⇑h = m := by
  sorry

end PathSpaceDichotomy

-- Route tool of 2.5 (operator form, prose): the squared Hilbert–Schmidt norm in a Hilbert basis.
#check @ContinuousLinearMap.hilbertSchmidtEnergy

/-! ## Layer 3: microergodicity and quadratic variation -/

section Microergodic

variable {Ω : Type*} [MeasurableSpace Ω]

/-- **3.1** A function `h` of the parameter of a family `P θ` is **microergodic** when
`h θ ≠ h θ'` implies `P θ ⟂ₘ P θ'`. -/
def IsMicroergodic {Θ α : Type*} (P : Θ → Measure Ω) (h : Θ → α) : Prop :=
  ∀ θ θ', h θ ≠ h θ' → P θ ⟂ₘ P θ'

/-- **3.1** If `P θ₁ ≪ P θ₀` and `h θ₀ ≠ h θ₁`, no sequence of estimators converges in
probability to `h` under both `P θ₀` and `P θ₁`. -/
theorem not_consistent_of_absolutelyContinuous {Θ α : Type*} [MetricSpace α] (P : Θ → Measure Ω)
    [∀ θ, IsProbabilityMeasure (P θ)] (h : Θ → α) {θ₀ θ₁ : Θ}
    (hac : P θ₁ ≪ P θ₀) (hne : h θ₀ ≠ h θ₁) (est : ℕ → Ω → α) :
    ¬ (TendstoInMeasure (P θ₀) est atTop (fun _ ↦ h θ₀) ∧
      TendstoInMeasure (P θ₁) est atTop (fun _ ↦ h θ₁)) := by
  sorry

-- Route tool of 3.1: a sequence converging in measure has an almost surely convergent subsequence.
#check @MeasureTheory.TendstoInMeasure.exists_seq_tendsto_ae

/-- **3.2** Half the **quadratic variation** of `Z` on the mesh `j/n` of `[0, 1]`:
`U_n = ½ ∑_{j < n} (Z((j + 1)/n) − Z(j/n))²`. -/
def halfQuadraticVariation (Z : ℝ → Ω → ℝ) (n : ℕ) (ω : Ω) : ℝ :=
  (1 / 2) * ∑ j ∈ Finset.range n, (Z (((j : ℝ) + 1) / n) ω - Z ((j : ℝ) / n) ω) ^ 2

/-- **3.2** The mean of the quadratic variation of a second-order stationary process:
`E U_n = n (K(0) − K(1/n))`. -/
theorem integral_halfQuadraticVariation {P : Measure Ω} [IsProbabilityMeasure P]
    {Z : ℝ → Ω → ℝ} (hstat : IsSecondOrderStationary Z P) (n : ℕ) :
    P[halfQuadraticVariation Z n] =
      n * (stationaryCov Z P 0 - stationaryCov Z P (1 / n)) := by
  sorry

-- Route tool of 3.2: the fourth moments of a centred Gaussian vector (Isserlis).
#check @TauCeti.Probability.integral_mul_mul_mul_multivariateGaussian

/-- **3.2** **Rates** for a stationary Gaussian process with `K(t) = C − D|t| + o(|t|)` and a
bounded second derivative on `(0, 1]`: `E U_n = D + O(1/n)` and `Var U_n = 2D²/n + O(1/n²)`. -/
theorem halfQuadraticVariation_rates {P : Measure Ω} [IsProbabilityMeasure P]
    {Z : ℝ → Ω → ℝ} (hZ : IsGaussianProcess Z P) (hstat : IsSecondOrderStationary Z P)
    {C D : ℝ} (hK : (fun t ↦ stationaryCov Z P t - (C - D * |t|)) =o[𝓝 0] fun t ↦ t)
    (hK2 : ContDiffOn ℝ 2 (stationaryCov Z P) (Ioc 0 1))
    (hK2b : ∃ M, ∀ t ∈ Ioc (0 : ℝ) 1,
      |iteratedDerivWithin 2 (stationaryCov Z P) (Ioc 0 1) t| ≤ M) :
    (fun n : ℕ ↦ P[halfQuadraticVariation Z n] - D) =O[atTop] (fun n : ℕ ↦ (n : ℝ)⁻¹) ∧
      (fun n : ℕ ↦ Var[halfQuadraticVariation Z n; P] - 2 * D ^ 2 / n) =O[atTop]
        (fun n : ℕ ↦ ((n : ℝ) ^ 2)⁻¹) := by
  sorry

/-- **3.2** **Lévy–Baxter convergence**: for a stationary Gaussian process with
`K(t) = C − D|t| + o(|t|)`, the quadratic variations `U_n` converge to `D` in `L²`. -/
theorem tendsto_quadraticVariation {P : Measure Ω} [IsProbabilityMeasure P] {Z : ℝ → Ω → ℝ}
    (hZ : IsGaussianProcess Z P) (hstat : IsSecondOrderStationary Z P) {C D : ℝ}
    (hK : (fun t ↦ stationaryCov Z P t - (C - D * |t|)) =o[𝓝 0] fun t ↦ t) :
    Tendsto (fun n : ℕ ↦ ∫ ω, (halfQuadraticVariation Z n ω - D) ^ 2 ∂P) atTop (𝓝 0) := by
  sorry

end Microergodic

/-- **3.3** **Different slopes give orthogonal laws**: for stationary covariances
`Kⱼ(t) = Cⱼ − Dⱼ|t| + o(|t|)` with `D₀ ≠ D₁`, the centred Gaussian laws on `[0, 1]` are
orthogonal. -/
theorem gaussianFieldLaw_mutuallySingular_of_slope_ne {K₀ K₁ : ℝ → ℝ}
    (hK₀ : (Matrix.of fun s t : ℝ ↦ K₀ (s - t)).PosSemidef)
    (hK₁ : (Matrix.of fun s t : ℝ ↦ K₁ (s - t)).PosSemidef) {C₀ C₁ D₀ D₁ : ℝ} (hne : D₀ ≠ D₁)
    (h₀ : (fun t ↦ K₀ t - (C₀ - D₀ * |t|)) =o[𝓝 0] fun t ↦ t)
    (h₁ : (fun t ↦ K₁ t - (C₁ - D₁ * |t|)) =o[𝓝 0] fun t ↦ t) :
    gaussianFieldLaw (D := Icc (0 : ℝ) 1) 0 (fun s t ↦ K₀ ((s : ℝ) - t)) ⟂ₘ
      gaussianFieldLaw (D := Icc (0 : ℝ) 1) 0 (fun s t ↦ K₁ ((s : ℝ) - t)) := by
  sorry

/-! ## Layer 4: spectral criteria -/

section Spectral

variable {d : ℕ}

/-- **4.1** The stationary covariance `C(h) = ∫ cos⟪h, ω⟫ f(ω) dω` with spectral density `f`. -/
def spectralCov (f : EuclideanSpace ℝ (Fin d) → ℝ) (h : EuclideanSpace ℝ (Fin d)) : ℝ :=
  ∫ ξ, Real.cos ⟪h, ξ⟫ * f ξ

/-- **4.1** **Spectral criterion**: for `d ≥ 1`, if `f₀(ω)‖ω‖^α` is bounded away from `0` and `∞`
for large `‖ω‖`, with `α > d`, and `∫_{‖ω‖ > C} ((f₁ − f₀)/f₀)² < ∞`, the centred Gaussian laws with
spectral densities `f₀` and `f₁` are equivalent on every bounded `D ⊆ ℝ^d`. -/
theorem gaussianFieldLaw_equiv_of_spectralDensity (hd : 1 ≤ d)
    {f₀ f₁ : EuclideanSpace ℝ (Fin d) → ℝ} (hf₀ : ∀ ξ, 0 ≤ f₀ ξ) (hf₁ : ∀ ξ, 0 ≤ f₁ ξ)
    (hi₀ : Integrable f₀) (hi₁ : Integrable f₁) {α : ℝ} (hα : (d : ℝ) < α)
    (hbd : ∃ c C R : ℝ, 0 < c ∧ ∀ ξ, R ≤ ‖ξ‖ → c ≤ f₀ ξ * ‖ξ‖ ^ α ∧ f₀ ξ * ‖ξ‖ ^ α ≤ C)
    (hint : ∃ C : ℝ,
      IntegrableOn (fun ξ ↦ ((f₁ ξ - f₀ ξ) / f₀ ξ) ^ 2) {ξ | C < ‖ξ‖})
    {D : Set (EuclideanSpace ℝ (Fin d))} (hD : Bornology.IsBounded D) :
    gaussianFieldLaw (D := D) 0 (fun s t ↦ spectralCov f₀ ((s : EuclideanSpace ℝ (Fin d)) - t)) ≪
        gaussianFieldLaw (D := D) 0
          (fun s t ↦ spectralCov f₁ ((s : EuclideanSpace ℝ (Fin d)) - t)) ∧
      gaussianFieldLaw (D := D) 0
          (fun s t ↦ spectralCov f₁ ((s : EuclideanSpace ℝ (Fin d)) - t)) ≪
        gaussianFieldLaw (D := D) 0
          (fun s t ↦ spectralCov f₀ ((s : EuclideanSpace ℝ (Fin d)) - t)) := by
  sorry

end Spectral

/-- **4.2** **Exponential covariances**: on `[0, L]`, the centred Gaussian laws with covariances
`σⱼ² e^{−αⱼ|t|}` are equivalent if `σ₀² α₀ = σ₁² α₁` and orthogonal otherwise. -/
theorem gaussianFieldLaw_exponential {L : ℝ} (hL : 0 < L) {σsq₀ σsq₁ α₀ α₁ : ℝ}
    (hσ₀ : 0 < σsq₀) (hσ₁ : 0 < σsq₁) (hα₀ : 0 < α₀) (hα₁ : 0 < α₁) :
    let G : ℝ → ℝ → Measure (Icc 0 L → ℝ) := fun σsq α ↦
      gaussianFieldLaw 0 fun s t ↦ σsq * Real.exp (-α * |(s : ℝ) - t|)
    (σsq₀ * α₀ = σsq₁ * α₁ → G σsq₀ α₀ ≪ G σsq₁ α₁ ∧ G σsq₁ α₁ ≪ G σsq₀ α₀) ∧
      (σsq₀ * α₀ ≠ σsq₁ * α₁ → G σsq₀ α₀ ⟂ₘ G σsq₁ α₁) := by
  sorry

/-! ## Layer 5: asymptotic optimality of misspecified predictors -/

/-- **5.1** **Stein's theorem**: let the coordinates of `ℕ → ℝ` be Gaussian under two
equivalent laws `μ₀` and `μ₁`, and let `eⱼ(ψ, n)` be the error of the best affine predictor of
`ψ` from the first `n` coordinates computed under `μⱼ`. Uniformly over predictands `ψ` in the
closed affine span of the coordinates in `L²(μ₀)` with `E₀ e₀(ψ, n)² > 0`, the four relative
discrepancies `(E₁e₀² − E₀e₀²)/E₀e₀²`, `(E₀e₁² − E₁e₁²)/E₁e₁²`, `(E₀e₁² − E₀e₀²)/E₀e₀²` and
`(E₁e₀² − E₁e₁²)/E₁e₁²` tend to `0`. -/
theorem stein_asymptotic_efficiency {μ₀ μ₁ : Measure (ℕ → ℝ)} [IsProbabilityMeasure μ₀]
    [IsProbabilityMeasure μ₁] (h₀ : IsGaussianProcess (fun i (x : ℕ → ℝ) ↦ x i) μ₀)
    (h₁ : IsGaussianProcess (fun i (x : ℕ → ℝ) ↦ x i) μ₁) (hequiv : μ₀ ≪ μ₁ ∧ μ₁ ≪ μ₀) :
    let H : Set ((ℕ → ℝ) → ℝ) := {ψ | MemLp ψ 2 μ₀ ∧ ∀ ε > (0 : ℝ), ∃ (n : ℕ) (a : ℝ)
      (c : Fin n → ℝ), ∫ x, (ψ x - a - ∑ i, c i * x i) ^ 2 ∂μ₀ < ε}
    let e₀ : ℕ → ((ℕ → ℝ) → ℝ) → (ℕ → ℝ) → ℝ := fun n ψ ↦
      predictionError μ₀ (fun (i : Fin n) (x : ℕ → ℝ) ↦ x i) ψ
    let e₁ : ℕ → ((ℕ → ℝ) → ℝ) → (ℕ → ℝ) → ℝ := fun n ψ ↦
      predictionError μ₁ (fun (i : Fin n) (x : ℕ → ℝ) ↦ x i) ψ
    ∀ ε > (0 : ℝ), ∀ᶠ n in atTop, ∀ ψ ∈ H, 0 < ∫ x, e₀ n ψ x ^ 2 ∂μ₀ →
      |∫ x, e₀ n ψ x ^ 2 ∂μ₁ - ∫ x, e₀ n ψ x ^ 2 ∂μ₀| ≤ ε * ∫ x, e₀ n ψ x ^ 2 ∂μ₀ ∧
      |∫ x, e₁ n ψ x ^ 2 ∂μ₀ - ∫ x, e₁ n ψ x ^ 2 ∂μ₁| ≤ ε * ∫ x, e₁ n ψ x ^ 2 ∂μ₁ ∧
      ∫ x, e₁ n ψ x ^ 2 ∂μ₀ - ∫ x, e₀ n ψ x ^ 2 ∂μ₀ ≤ ε * ∫ x, e₀ n ψ x ^ 2 ∂μ₀ ∧
      ∫ x, e₀ n ψ x ^ 2 ∂μ₁ - ∫ x, e₁ n ψ x ^ 2 ∂μ₁ ≤ ε * ∫ x, e₁ n ψ x ^ 2 ∂μ₁ := by
  sorry

/-- **5.2** **Universal kriging under a misspecified covariance**: let `G_T(0, K₀) ≡ G_T(0, K₁)`,
let unbiased predictors of `Z(x₀)` from `x₁, …, x_n` eventually exist, let `eⱼ(n)` be the error
of the best linear unbiased predictor computed under `Kⱼ`, and let `0 < E₀ e₀(n)² → 0`. Then
`E₀ e₁² / E₀ e₀² → 1` and `E₀ e₁² / E₁ e₁² → 1`. -/
theorem stein_asymptotic_efficiency_universalKriging {T : Type*} {K₀ K₁ : T → T → ℝ}
    (hequiv : gaussianFieldLaw 0 K₀ ≪ gaussianFieldLaw 0 K₁ ∧
      gaussianFieldLaw 0 K₁ ≪ gaussianFieldLaw 0 K₀)
    {p : ℕ} (f : T → Fin p → ℝ) (x : ℕ → T) (x₀ : T)
    (hunb : ∀ᶠ n in atTop, ∃ w, (designMatrix f fun i : Fin n ↦ x i)ᵀ *ᵥ w = f x₀) :
    let μ : Fin 2 → Measure (T → ℝ) := ![gaussianFieldLaw 0 K₀, gaussianFieldLaw 0 K₁]
    let e : Fin 2 → ℕ → (T → ℝ) → ℝ := fun j n z ↦ z x₀ - ∑ i : Fin n,
      blupWeights (μ j) (fun t (z : T → ℝ) ↦ z t) f (fun i : Fin n ↦ x i) x₀ i * z (x i)
    (∀ᶠ n in atTop, 0 < ∫ z, e 0 n z ^ 2 ∂μ 0) →
    Tendsto (fun n ↦ ∫ z, e 0 n z ^ 2 ∂μ 0) atTop (𝓝 0) →
    Tendsto (fun n ↦ (∫ z, e 1 n z ^ 2 ∂μ 0) / ∫ z, e 0 n z ^ 2 ∂μ 0) atTop (𝓝 1) ∧
      Tendsto (fun n ↦ (∫ z, e 1 n z ^ 2 ∂μ 0) / ∫ z, e 1 n z ^ 2 ∂μ 1) atTop (𝓝 1) := by
  sorry

/-- **5.3** **Merging of opinions** (Blackwell–Dubins): if `μ₁ ≪ μ₀` on `ℕ → ℝ`, then
`μ₁`-almost surely the conditional laws of the future coordinates given the first `n`, under
`μ₀` and under `μ₁`, merge in total variation. -/
theorem tendsto_tvDist_condDistrib_of_absolutelyContinuous {μ₀ μ₁ : Measure (ℕ → ℝ)}
    [IsProbabilityMeasure μ₀] [IsProbabilityMeasure μ₁] (hac : μ₁ ≪ μ₀) :
    ∀ᵐ x ∂μ₁, Tendsto (fun n ↦ tvDist
      (condDistrib (fun y (k : ℕ) ↦ y (n + k)) (fun y (i : Fin n) ↦ y i) μ₀ fun i ↦ x i)
      (condDistrib (fun y (k : ℕ) ↦ y (n + k)) (fun y (i : Fin n) ↦ y i) μ₁ fun i ↦ x i))
      atTop (𝓝 0) := by
  sorry

-- Route tools of 5.3 and its Check: Lévy's upward theorem, and the distance of singular laws.
#check @MeasureTheory.tendsto_ae_condExp
#check @MeasureTheory.tvDist_of_mutuallySingular

/-! ## Layer 6: observations on a lattice -/

section Lattice

variable {d : ℕ}

/-- **6.1** The point `j` of the integer lattice `ℤ^d` in `ℝ^d`. -/
def latticePoint (j : Fin d → ℤ) : EuclideanSpace ℝ (Fin d) :=
  WithLp.toLp 2 fun i ↦ (j i : ℝ)

/-- **6.1** The **lattice prediction error** in the spectral domain: for a predictand with
spectral transfer function `H`, the error of the best linear predictor from the observations
at `δℤ^d` under spectral density `f` has transfer function
`H(ω) − ∑ⱼ f(ω + 2πj/δ) H(ω + 2πj/δ) / ∑ⱼ f(ω + 2πj/δ)`. -/
def latticeError (f : EuclideanSpace ℝ (Fin d) → ℝ) (δ : ℝ)
    (H : EuclideanSpace ℝ (Fin d) → ℂ) (ω : EuclideanSpace ℝ (Fin d)) : ℂ :=
  H ω - (∑' j : Fin d → ℤ, (f (ω + (2 * Real.pi / δ) • latticePoint j) : ℂ) *
      H (ω + (2 * Real.pi / δ) • latticePoint j)) /
    ∑' j : Fin d → ℤ, (f (ω + (2 * Real.pi / δ) • latticePoint j) : ℂ)

/-- **6.1** **The best predictor from a lattice**: for measurable `H` with `∫ |H|² f < ∞`,
`H − latticeError f δ H` is `2π/δ`-periodic in every coordinate, `∫ |latticeError f δ H|² f < ∞`,
and among all measurable periodic `G` with `∫ |G|² f < ∞` it minimizes `∫ |H − G|² f`. -/
theorem latticeError_isMinimal {f : EuclideanSpace ℝ (Fin d) → ℝ} (hf : ∀ ω, 0 ≤ f ω)
    (hfi : Integrable f) {δ : ℝ} (hδ : 0 < δ) {H : EuclideanSpace ℝ (Fin d) → ℂ}
    (hHm : AEStronglyMeasurable H) (hH : Integrable fun ω ↦ ‖H ω‖ ^ 2 * f ω) :
    (∀ ω k, (H - latticeError f δ H) (ω + (2 * Real.pi / δ) • latticePoint k) =
        (H - latticeError f δ H) ω) ∧
      Integrable (fun ω ↦ ‖latticeError f δ H ω‖ ^ 2 * f ω) ∧
      ∀ G : EuclideanSpace ℝ (Fin d) → ℂ,
        (∀ ω k, G (ω + (2 * Real.pi / δ) • latticePoint k) = G ω) →
        AEStronglyMeasurable G → Integrable (fun ω ↦ ‖G ω‖ ^ 2 * f ω) →
        ∫ ω, ‖latticeError f δ H ω‖ ^ 2 * f ω ≤ ∫ ω, ‖H ω - G ω‖ ^ 2 * f ω := by
  sorry

/-- **6.2** **Stein's lattice theorem**: for integrable `f₀, f₁ ≥ 0`, if `f₁/f₀ → c > 0` at
infinity, `f₀ ≍ f₁`, `f₁` is bounded away from `0` on bounded sets and its alias sums
`∑_{j ≠ 0} f₁(ω + 2πj/δ)` tend to `0` as `δ ↓ 0`, uniformly on bounded sets, then as `δ ↓ 0`,
uniformly over measurable predictands `H` with `∫ |H|² f₁ < ∞`, `E₁e₁²/E₀e₁² → c`,
`E₀e₀²/E₁e₀² → 1/c` and `E₀(e₀ − e₁)²/E₀e₀² → 0`. -/
theorem lattice_misspecified_asymptotics {f₀ f₁ : EuclideanSpace ℝ (Fin d) → ℝ}
    (hf₀ : ∀ ω, 0 ≤ f₀ ω) (hi₀ : Integrable f₀) (hi₁ : Integrable f₁) {c : ℝ} (hc : 0 < c)
    (hlim : Tendsto (fun ω ↦ f₁ ω / f₀ ω) (cocompact _) (𝓝 c))
    (hcomp : ∃ A B : ℝ, 0 < A ∧ ∀ ω, A * f₀ ω ≤ f₁ ω ∧ f₁ ω ≤ B * f₀ ω)
    (hbdd : ∀ R : ℝ, ∃ a > 0, ∀ ω, ‖ω‖ ≤ R → a ≤ f₁ ω)
    (halias : ∀ R : ℝ, Tendsto (fun δ : ℝ ↦ ⨆ (ω : EuclideanSpace ℝ (Fin d)) (_ : ‖ω‖ ≤ R),
      ∑' j : {j : Fin d → ℤ // j ≠ 0},
        ENNReal.ofReal (f₁ (ω + (2 * Real.pi / δ) • latticePoint (j : Fin d → ℤ))))
      (𝓝[>] 0) (𝓝 0)) :
    let E : (EuclideanSpace ℝ (Fin d) → ℝ) → (EuclideanSpace ℝ (Fin d) → ℂ) → ℝ :=
      fun g e ↦ ∫ ω, ‖e ω‖ ^ 2 * g ω
    ∀ ε > (0 : ℝ), ∀ᶠ δ in 𝓝[>] 0, ∀ H : EuclideanSpace ℝ (Fin d) → ℂ,
      AEStronglyMeasurable H → Integrable (fun ω ↦ ‖H ω‖ ^ 2 * f₁ ω) →
      (0 < E f₁ (latticeError f₁ δ H) →
        |E f₁ (latticeError f₁ δ H) / E f₀ (latticeError f₁ δ H) - c| ≤ ε) ∧
      (0 < E f₀ (latticeError f₀ δ H) →
        |E f₀ (latticeError f₀ δ H) / E f₁ (latticeError f₀ δ H) - 1 / c| ≤ ε) ∧
      (0 < E f₀ (latticeError f₀ δ H) →
        E f₀ (latticeError f₀ δ H - latticeError f₁ δ H) ≤ ε * E f₀ (latticeError f₀ δ H)) := by
  sorry

end Lattice

/-! ## Layer 7: the Matérn family under infill sampling -/

section Matern

variable {d : ℕ}

/-- **7.1** The centred Gaussian law on `T → ℝ`, `T ⊆ ℝ^d`, with isotropic Matérn covariance
`σ² φ_{ν,θ}(‖s − t‖)`. -/
def maternLaw (ν σsq θ : ℝ) (T : Set (EuclideanSpace ℝ (Fin d))) : Measure (T → ℝ) :=
  gaussianFieldLaw 0 fun s t : T ↦
    σsq * maternCorrelation ν θ ‖(s : EuclideanSpace ℝ (Fin d)) - t‖

/-- **7.1** The Matérn law is a probability measure. -/
instance (ν σsq θ : ℝ) (T : Set (EuclideanSpace ℝ (Fin d))) :
    IsProbabilityMeasure (maternLaw ν σsq θ T) := by
  rw [maternLaw]
  infer_instance

/-- **7.1** **Zhang's theorem**: for `d ≤ 3`, a common smoothness `ν` and a bounded infinite
`T ⊆ ℝ^d`, the Matérn laws with parameters `(σ₁², θ₁)` and `(σ₂², θ₂)` are equivalent on `T` if
`σ₁²/θ₁^{2ν} = σ₂²/θ₂^{2ν}` and orthogonal otherwise. -/
theorem maternLaw_equiv_iff (hd₁ : 1 ≤ d) (hd₃ : d ≤ 3) {ν σsq₁ σsq₂ θ₁ θ₂ : ℝ} (hν : 0 < ν)
    (hσ₁ : 0 < σsq₁) (hσ₂ : 0 < σsq₂) (hθ₁ : 0 < θ₁) (hθ₂ : 0 < θ₂)
    {T : Set (EuclideanSpace ℝ (Fin d))} (hT : Bornology.IsBounded T) (hTi : T.Infinite) :
    (σsq₁ / θ₁ ^ (2 * ν) = σsq₂ / θ₂ ^ (2 * ν) →
        maternLaw ν σsq₁ θ₁ T ≪ maternLaw ν σsq₂ θ₂ T ∧
          maternLaw ν σsq₂ θ₂ T ≪ maternLaw ν σsq₁ θ₁ T) ∧
      (σsq₁ / θ₁ ^ (2 * ν) ≠ σsq₂ / θ₂ ^ (2 * ν) →
        maternLaw ν σsq₁ θ₁ T ⟂ₘ maternLaw ν σsq₂ θ₂ T) := by
  sorry

/-- **7.2** Under infill sampling of a bounded set, `σ²` has no estimator that
converges in probability at every parameter. -/
theorem not_consistent_maternVariance (hd₁ : 1 ≤ d) (hd₃ : d ≤ 3) {ν : ℝ} (hν : 0 < ν)
    {T : Set (EuclideanSpace ℝ (Fin d))} (hT : Bornology.IsBounded T) (est : ℕ → (T → ℝ) → ℝ) :
    ¬ ∀ σsq θ : ℝ, 0 < σsq → 0 < θ →
      TendstoInMeasure (maternLaw ν σsq θ T) est atTop fun _ ↦ σsq := by
  sorry

/-- **7.2** Under infill sampling of a bounded set, the scale `θ` has no estimator that
converges in probability at every parameter. -/
theorem not_consistent_maternRange (hd₁ : 1 ≤ d) (hd₃ : d ≤ 3) {ν : ℝ} (hν : 0 < ν)
    {T : Set (EuclideanSpace ℝ (Fin d))} (hT : Bornology.IsBounded T) (est : ℕ → (T → ℝ) → ℝ) :
    ¬ ∀ σsq θ : ℝ, 0 < σsq → 0 < θ →
      TendstoInMeasure (maternLaw ν σsq θ T) est atTop fun _ ↦ θ := by
  sorry

/-- **7.3** Under two equivalent Matérn laws, almost surely under the first, the conditional
laws of the future observations given the first `n` merge in total variation. -/
theorem tendsto_tvDist_condDistrib_maternLaw (hd₁ : 1 ≤ d) (hd₃ : d ≤ 3)
    {ν σsq₁ σsq₂ θ₁ θ₂ : ℝ} (hν : 0 < ν) (hσ₁ : 0 < σsq₁) (hσ₂ : 0 < σsq₂) (hθ₁ : 0 < θ₁)
    (hθ₂ : 0 < θ₂) {T : Set (EuclideanSpace ℝ (Fin d))} (hT : Bornology.IsBounded T)
    (heq : σsq₁ / θ₁ ^ (2 * ν) = σsq₂ / θ₂ ^ (2 * ν)) (s : ℕ → T) :
    ∀ᵐ z ∂maternLaw ν σsq₁ θ₁ T, Tendsto (fun n ↦ tvDist
      (condDistrib (fun z (k : ℕ) ↦ z (s (n + k))) (fun z (i : Fin n) ↦ z (s i))
        (maternLaw ν σsq₁ θ₁ T) fun i ↦ z (s i))
      (condDistrib (fun z (k : ℕ) ↦ z (s (n + k))) (fun z (i : Fin n) ↦ z (s i))
        (maternLaw ν σsq₂ θ₂ T) fun i ↦ z (s i))) atTop (𝓝 0) := by
  sorry

open Classical in
/-- **7.4** **Consistency of the microergodic parameter**: let `ν` be known, `Dₙ` an increasing
sequence of finite sets with bounded infinite union, and `θ₁ > 0` fixed. If `σ̂ₙ²` maximizes over
`σ² > 0` the Gaussian likelihood of the data on `Dₙ` with scale `θ₁` (for nonzero data), then
`σ̂ₙ²/θ₁^{2ν} → σ₀²/θ₀^{2ν}` almost surely under the true parameters `(σ₀², θ₀)`. -/
theorem tendsto_maternMLE_microergodic (hd₁ : 1 ≤ d) (hd₃ : d ≤ 3) {ν σsq₀ θ₀ θ₁ : ℝ}
    (hν : 0 < ν) (hσ₀ : 0 < σsq₀) (hθ₀ : 0 < θ₀) (hθ₁ : 0 < θ₁)
    (D : ℕ → Finset (EuclideanSpace ℝ (Fin d))) (hmono : Monotone D)
    (hbdd : Bornology.IsBounded (⋃ n, (D n : Set (EuclideanSpace ℝ (Fin d)))))
    (hinf : (⋃ n, (D n : Set (EuclideanSpace ℝ (Fin d)))).Infinite)
    (σhat : ℕ → (EuclideanSpace ℝ (Fin d) → ℝ) → ℝ)
    (hmax : ∀ n z, (fun i : D n ↦ z i) ≠ 0 → 0 < σhat n z ∧ ∀ s : ℝ, 0 < s →
      TauCeti.Probability.multivariateGaussianPDFReal 0
          (s • Matrix.of fun i j : D n ↦
            maternCorrelation ν θ₁ ‖(i : EuclideanSpace ℝ (Fin d)) - j‖)
          (WithLp.toLp 2 fun i : D n ↦ z i) ≤
        TauCeti.Probability.multivariateGaussianPDFReal 0
          (σhat n z • Matrix.of fun i j : D n ↦
            maternCorrelation ν θ₁ ‖(i : EuclideanSpace ℝ (Fin d)) - j‖)
          (WithLp.toLp 2 fun i : D n ↦ z i)) :
    ∀ᵐ z ∂maternLaw ν σsq₀ θ₀ univ, Tendsto (fun n ↦ σhat n (fun x ↦ z ⟨x, mem_univ x⟩) /
      θ₁ ^ (2 * ν)) atTop (𝓝 (σsq₀ / θ₀ ^ (2 * ν))) := by
  sorry

end Matern

end TauCetiRoadmap.EquivalenceOfGaussianMeasuresAndInfillAsymptotics
