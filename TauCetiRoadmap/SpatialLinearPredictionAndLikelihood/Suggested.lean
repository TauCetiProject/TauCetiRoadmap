module

public import Mathlib
public import TauCeti.Probability.Distributions.Gaussian.Conditional.Basic
public import TauCeti.Probability.Distributions.Gaussian.Density
public import TauCeti.Probability.Distributions.Gaussian.Affine
public import TauCeti.Probability.Distributions.Gaussian.ChiSquared
public import TauCeti.Probability.Moments.Covariance
public import TauCeti.Analysis.Matrix.PosSemidef.Block

/-!
# Spatial linear prediction and likelihood: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the
headlines of the README that carry a Lean name, each with every conclusion the README attaches
to it, together with the definitions their statements need. The bullets of the README without a
Lean name are definitions given in prose, results supplied by Mathlib, Tau Ceti or other
roadmaps, or facts about a single definition that follow in one step from it; these are API
lemmas, not headlines.

Conventions, as in the README. A random field is `Z : T → Ω → ℝ` on one probability space, its
observations are `Z (x i)` for sites `x : ι → T` with `ι` finite, and the predictand is `Z x₀`.
Vectors are functions `ι → ℝ`, matrices are `Matrix ι ι ℝ` acting by `*ᵥ`, and `K⁻¹` is Mathlib's
`Matrix.inv`, which is `0` for a singular matrix; every closed form assumes nonsingularity. A
linear trend is `t ↦ f t ⬝ᵥ β` with known regressors `f : T → Fin p → ℝ` and unknown
`β : Fin p → ℝ`. Gaussian laws on `ℝ^ι` are Mathlib's `multivariateGaussian` on
`EuclideanSpace ℝ ι`, and their densities are Tau Ceti's `multivariateGaussianPDFReal`.

Definitions owned by other roadmaps are roadmap-local verbatim copies of the current
`Suggested.lean` of their owner, each with a docstring naming owner and section: the field
vocabulary of SecondOrderRandomFields (§§1.1, 1.3, 5.1) and convergence in probability on varying
spaces of MathematicalStatisticsAsymptotic (§1.1). The implementation namespace of the README is
`TauCeti`; the prototypes live in this roadmap's namespace.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology Matrix
open scoped ENNReal NNReal RealInnerProductSpace MatrixOrder

namespace TauCetiRoadmap.SpatialLinearPredictionAndLikelihood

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

/-- Local copy of SecondOrderRandomFields §1.3: an **intrinsically stationary field**:
square-integrable centred increments whose variance depends only on the lag. -/
def IsIntrinsicallyStationary (Z : G → Ω → ℝ) (P : Measure Ω) : Prop :=
  (∀ s h, MemLp (fun ω ↦ Z (s + h) ω - Z s ω) 2 P) ∧
    (∀ s h, ∫ ω, (Z (s + h) ω - Z s ω) ∂P = 0) ∧
    ∀ s t h, Var[fun ω ↦ Z (s + h) ω - Z s ω; P] = Var[fun ω ↦ Z (t + h) ω - Z t ω; P]

/-- Local copy of SecondOrderRandomFields §1.3: the **semivariogram**
`γ(h) = Var(Z(h) − Z(0))/2`. -/
def semivariogram (Z : G → Ω → ℝ) (P : Measure Ω) (h : G) : ℝ :=
  Var[fun ω ↦ Z h ω - Z 0 ω; P] / 2

/-- Local copy of SecondOrderRandomFields §5.1: **conditional negative definiteness** of a real
function on an additive group: `∑ cᵢ cⱼ γ(xᵢ − xⱼ) ≤ 0` whenever `∑ cᵢ = 0`. -/
def IsCondNegDef {G : Type*} [AddCommGroup G] (γ : G → ℝ) : Prop :=
  ∀ (n : ℕ) (c : Fin n → ℝ) (x : Fin n → G), ∑ i, c i = 0 →
    ∑ i, ∑ j, c i * c j * γ (x i - x j) ≤ 0

/-- Local copy of MathematicalStatisticsAsymptotic §1.1: convergence in probability to a
constant along a filter, on probability spaces that vary with the index. Sets are measured by
the outer measure, so no measurability is required. -/
def TendstoInProbability {ι : Type*} {Ω : ι → Type*} [∀ i, MeasurableSpace (Ω i)]
    (μ : ∀ i, Measure (Ω i)) {E : Type*} [PseudoMetricSpace E]
    (X : ∀ i, Ω i → E) (l : Filter ι) (c : E) : Prop :=
  ∀ ε > 0, Tendsto (fun i ↦ μ i {ω | ε ≤ dist (X i ω) c}) l (𝓝 0)

end LocalCopies

/-! ## Upstream declarations consumed -/

#check @TauCeti.Probability.condDistrib_multivariateGaussian
#check @EuclideanSpace.gaussianCondMean_of_posDef
#check @Matrix.gaussianCondCov_of_posDef
#check @Matrix.PosSemidef.range_toEuclideanLin_toBlocks₂₁_le
#check @TauCeti.posSemidef_covMatrix
#check @TauCeti.integral_inner_toEuclideanLin_sub_integral_eq_trace_mul_covMatrix
#check @TauCeti.Probability.multivariateGaussianPDFReal
#check @TauCeti.Probability.multivariateGaussian_eq_withDensity
#check @TauCeti.Probability.map_affine_multivariateGaussian
#check @TauCeti.Probability.mgf_sum_mul_sq_pi_gaussianReal
#check @ProbabilityTheory.integral_condVar_add_variance_condExp
#check @Submodule.norm_eq_iInf_iff_real_inner_eq_zero
#check @Submodule.starProjection_minimal
#check @RKHS.kerFun
#check @RKHS
#check @ProbabilityTheory.IsGaussianProcess
#check @ProbabilityTheory.condDistrib
#check @ProbabilityTheory.multivariateGaussian
#check @ProbabilityTheory.stdGaussian
#check @MeasureTheory.TendstoInDistribution
#check @Matrix.fromBlocks
#check @CFC.sqrt
#check @Matrix.IsHermitian
#check @Matrix.IsHermitian.eigenvalues
#check @Matrix.toEuclideanLin
#check @Submodule.starProjection
#check @Asymptotics.IsBigO
#check @Matrix.PosDef
#check @Matrix.charpoly
#check @MeasureTheory.MemLp.toLp
#check @Classical.epsilon
#check @Classical.epsilon_spec
#check @iteratedFDeriv
#check @Metric.ball
#check @ContDiffOn
#check @HasFDerivAt
#check @fderiv
#check @ProbabilityTheory.HasLaw
#check @ProbabilityTheory.IndepFun
#check @ProbabilityTheory.gaussianReal

/-! ## Layer 1: best linear prediction -/

section Layer1

variable {Ω T ι : Type*} [MeasurableSpace Ω] [Fintype ι]

/-- 1.1. The **mean squared error** `E(ψ − c − ∑ wᵢ Yᵢ)²` of the affine predictor
`c + ∑ wᵢ Yᵢ` of `ψ`. -/
def affineMSE (P : Measure Ω) (Y : ι → Ω → ℝ) (ψ : Ω → ℝ) (c : ℝ) (w : ι → ℝ) : ℝ :=
  ∫ ω, (ψ ω - c - ∑ i, w i * Y i ω) ^ 2 ∂P

/-- 1.1. `c + ∑ wᵢ Yᵢ` is a **best affine predictor** of `ψ`. -/
def IsBestAffinePredictor (P : Measure Ω) (Y : ι → Ω → ℝ) (ψ : Ω → ℝ) (c : ℝ) (w : ι → ℝ) :
    Prop :=
  ∀ c' w', affineMSE P Y ψ c w ≤ affineMSE P Y ψ c' w'

/-- 1.1. A chosen best affine predictor (intercept and weights). -/
def bestAffineWeights (P : Measure Ω) (Y : ι → Ω → ℝ) (ψ : Ω → ℝ) : ℝ × (ι → ℝ) :=
  Classical.epsilon fun p : ℝ × (ι → ℝ) ↦ IsBestAffinePredictor P Y ψ p.1 p.2

/-- 1.1. The error `ψ − ψ̂` of the chosen best affine predictor. -/
def predictionError (P : Measure Ω) (Y : ι → Ω → ℝ) (ψ : Ω → ℝ) (ω : Ω) : ℝ :=
  ψ ω - (bestAffineWeights P Y ψ).1 - ∑ i, (bestAffineWeights P Y ψ).2 i * Y i ω

/-- 1.1. The covariance matrix `𝐊 = (Cov(Z(xᵢ), Z(xⱼ)))` of the observations. -/
def obsCov (P : Measure Ω) (Z : T → Ω → ℝ) (x : ι → T) : Matrix ι ι ℝ :=
  Matrix.of fun i j ↦ cov[Z (x i), Z (x j); P]

/-- 1.1. The cross-covariance vector `𝐤 = (Cov(Z(xᵢ), Z(x₀)))`. -/
def crossCov (P : Measure Ω) (Z : T → Ω → ℝ) (x : ι → T) (x₀ : T) : ι → ℝ :=
  fun i ↦ cov[Z (x i), Z x₀; P]

variable {P : Measure Ω} [IsProbabilityMeasure P] {Z : T → Ω → ℝ} (x : ι → T) (x₀ : T)

/-- 1.1. **Expansion of the mean squared error.** -/
theorem affineMSE_eq (hZ : IsSecondOrderField Z P) (c : ℝ) (w : ι → ℝ) :
    affineMSE P (fun i ↦ Z (x i)) (Z x₀) c w =
      (P[Z x₀] - c - w ⬝ᵥ fun i ↦ P[Z (x i)]) ^ 2 + Var[Z x₀; P] -
        2 * (w ⬝ᵥ crossCov P Z x x₀) + w ⬝ᵥ (obsCov P Z x *ᵥ w) := by
  sorry

/-- 1.1. **The cross-covariance lies in the column space** of the covariance matrix. -/
theorem exists_obsCov_mulVec_eq_crossCov (hZ : IsSecondOrderField Z P) :
    ∃ v, obsCov P Z x *ᵥ v = crossCov P Z x x₀ := by
  sorry

/-- 1.1. **Characterization of best affine predictors**: `𝐊 w = 𝐤` and
`c = m(x₀) − w ⬝ 𝐦`. -/
theorem isBestAffinePredictor_iff (hZ : IsSecondOrderField Z P) (c : ℝ) (w : ι → ℝ) :
    IsBestAffinePredictor P (fun i ↦ Z (x i)) (Z x₀) c w ↔
      obsCov P Z x *ᵥ w = crossCov P Z x x₀ ∧ c = P[Z x₀] - w ⬝ᵥ fun i ↦ P[Z (x i)] := by
  sorry

/-- 1.1. **A best affine predictor exists.** -/
theorem exists_isBestAffinePredictor (hZ : IsSecondOrderField Z P) :
    ∃ c w, IsBestAffinePredictor P (fun i ↦ Z (x i)) (Z x₀) c w := by
  sorry

/-- 1.1. **Any two best affine predictors agree almost surely.** -/
theorem IsBestAffinePredictor.ae_eq (hZ : IsSecondOrderField Z P) {c c' : ℝ} {w w' : ι → ℝ}
    (h : IsBestAffinePredictor P (fun i ↦ Z (x i)) (Z x₀) c w)
    (h' : IsBestAffinePredictor P (fun i ↦ Z (x i)) (Z x₀) c' w') :
    (fun ω ↦ c + ∑ i, w i * Z (x i) ω) =ᵐ[P] fun ω ↦ c' + ∑ i, w' i * Z (x i) ω := by
  sorry

/-- 1.1. **The chosen predictor is best**: for square-integrable observations and predictand,
`bestAffineWeights` is a best affine predictor. -/
theorem isBestAffinePredictor_bestAffineWeights {Y : ι → Ω → ℝ} (hY : ∀ i, MemLp (Y i) 2 P)
    {ψ : Ω → ℝ} (hψ : MemLp ψ 2 P) :
    IsBestAffinePredictor P Y ψ (bestAffineWeights P Y ψ).1 (bestAffineWeights P Y ψ).2 := by
  sorry

/-- 1.1. **Simple kriging**: for nonsingular `𝐊` the best affine predictor is
`m(x₀) + 𝐤ᵀ𝐊⁻¹(𝐙 − 𝐦)`, with mean squared error `k₀ − 𝐤ᵀ𝐊⁻¹𝐤 ≤ k₀`. -/
theorem isBestAffinePredictor_simpleKriging [DecidableEq ι] (hZ : IsSecondOrderField Z P)
    (hK : IsUnit (obsCov P Z x).det) :
    let K := obsCov P Z x
    let k := crossCov P Z x x₀
    IsBestAffinePredictor P (fun i ↦ Z (x i)) (Z x₀)
        (P[Z x₀] - (K⁻¹ *ᵥ k) ⬝ᵥ fun i ↦ P[Z (x i)]) (K⁻¹ *ᵥ k) ∧
      affineMSE P (fun i ↦ Z (x i)) (Z x₀)
          (P[Z x₀] - (K⁻¹ *ᵥ k) ⬝ᵥ fun i ↦ P[Z (x i)]) (K⁻¹ *ᵥ k) =
        Var[Z x₀; P] - k ⬝ᵥ (K⁻¹ *ᵥ k) ∧
      Var[Z x₀; P] - k ⬝ᵥ (K⁻¹ *ᵥ k) ≤ Var[Z x₀; P] := by
  sorry

/-- 1.2. **Orthogonality characterization**: `c + ∑ wᵢ Z(xᵢ)` is best if and only if its error
is uncorrelated with every observation and its intercept matches the means. -/
theorem isBestAffinePredictor_iff_cov_eq_zero (hZ : IsSecondOrderField Z P) (c : ℝ)
    (w : ι → ℝ) :
    IsBestAffinePredictor P (fun i ↦ Z (x i)) (Z x₀) c w ↔
      (∀ i, cov[Z (x i), fun ω ↦ Z x₀ ω - c - ∑ j, w j * Z (x j) ω; P] = 0) ∧
        c = P[Z x₀] - w ⬝ᵥ fun i ↦ P[Z (x i)] := by
  sorry

/-- 1.2. **Pythagoras**: `Var Z(x₀) = Var Ẑ + E(Z(x₀) − Ẑ)²` for a best affine predictor `Ẑ`. -/
theorem IsBestAffinePredictor.variance_eq_add (hZ : IsSecondOrderField Z P) {c : ℝ}
    {w : ι → ℝ} (h : IsBestAffinePredictor P (fun i ↦ Z (x i)) (Z x₀) c w) :
    Var[Z x₀; P] = Var[fun ω ↦ ∑ i, w i * Z (x i) ω; P] +
      affineMSE P (fun i ↦ Z (x i)) (Z x₀) c w := by
  sorry

/-- 1.2. **Linearity in the predictand**: best affine predictors of `ψ` and `ψ'` combine to the
best affine predictor of `a ψ + b ψ'`. -/
theorem IsBestAffinePredictor.add_smul {Y : ι → Ω → ℝ} (hY : ∀ i, MemLp (Y i) 2 P)
    {ψ ψ' : Ω → ℝ} (hψ : MemLp ψ 2 P) (hψ' : MemLp ψ' 2 P) {c c' : ℝ} {w w' : ι → ℝ}
    (h : IsBestAffinePredictor P Y ψ c w) (h' : IsBestAffinePredictor P Y ψ' c' w') (a b : ℝ) :
    IsBestAffinePredictor P Y (fun ω ↦ a * ψ ω + b * ψ' ω) (a * c + b * c') (a • w + b • w') := by
  sorry

/-- 1.2. **The best affine predictor is an orthogonal projection**: in `L²(P)`, the projection
of the centred predictand onto the span of the centred observations is the centred best affine
predictor. -/
theorem starProjection_span_eq_of_isBestAffinePredictor (hZ : IsSecondOrderField Z P) {c : ℝ}
    {w : ι → ℝ} (h : IsBestAffinePredictor P (fun i ↦ Z (x i)) (Z x₀) c w) :
    let e : T → Lp ℝ 2 P := fun t ↦ ((hZ t).sub (memLp_const P[Z t])).toLp
    letI : FiniteDimensional ℝ (Submodule.span ℝ (Set.range fun i ↦ e (x i))) :=
      FiniteDimensional.span_of_finite ℝ (Set.finite_range _)
    (Submodule.span ℝ (Set.range fun i ↦ e (x i))).starProjection (e x₀) =
      ∑ i, w i • e (x i) := by
  sorry

/-- 1.3. **The conditional mean is the best predictor**: for every square-integrable
`m`-measurable `t`, `E(X − t)² = E Var(X | m) + E(E(X | m) − t)²`, and `t` minimizes the mean
squared error over such predictors if and only if `t = E(X | m)` almost surely. -/
theorem integral_sq_sub_eq_integral_condVar_add {m m₀ : MeasurableSpace Ω} (hm : m ≤ m₀)
    {P : @Measure Ω m₀} [@IsProbabilityMeasure Ω m₀ P] {X t : Ω → ℝ} (hX : MemLp X 2 P)
    (ht : StronglyMeasurable[m] t) (ht2 : MemLp t 2 P) :
    ∫ ω, (X ω - t ω) ^ 2 ∂P = ∫ ω, Var[X; P | m] ω ∂P + ∫ ω, (P[X | m] ω - t ω) ^ 2 ∂P ∧
      ((∀ s : Ω → ℝ, StronglyMeasurable[m] s → MemLp s 2 P →
          ∫ ω, (X ω - t ω) ^ 2 ∂P ≤ ∫ ω, (X ω - s ω) ^ 2 ∂P) ↔ t =ᵐ[P] P[X | m]) := by
  sorry

/-- 1.3. **Gaussian fields**: for a Gaussian field with nonsingular `𝐊`, the conditional mean of
`Z(x₀)` given the observations is the simple kriging predictor, and the conditional variance is
the constant `k₀ − 𝐤ᵀ𝐊⁻¹𝐤`. -/
theorem condExp_eq_simpleKriging [DecidableEq ι] (hZm : ∀ t, Measurable (Z t))
    (hZ : IsGaussianProcess Z P) (hK : IsUnit (obsCov P Z x).det) :
    let K := obsCov P Z x
    let k := crossCov P Z x x₀
    P[Z x₀ | MeasurableSpace.comap (fun ω i ↦ Z (x i) ω) inferInstance] =ᵐ[P]
        (fun ω ↦ P[Z x₀] + (K⁻¹ *ᵥ k) ⬝ᵥ fun i ↦ Z (x i) ω - P[Z (x i)]) ∧
      Var[Z x₀; P | MeasurableSpace.comap (fun ω i ↦ Z (x i) ω) inferInstance] =ᵐ[P]
        fun _ ↦ Var[Z x₀; P] - k ⬝ᵥ (K⁻¹ *ᵥ k) := by
  sorry

end Layer1

/-! ## Layer 2: universal and ordinary kriging -/

section Layer2

variable {Ω T ι : Type*} [MeasurableSpace Ω] [Fintype ι] {p : ℕ}

/-- 2.1. The **design matrix** `𝐅` with rows `f(xᵢ)`. -/
def designMatrix (f : T → Fin p → ℝ) (x : ι → T) : Matrix ι (Fin p) ℝ :=
  Matrix.of fun i j ↦ f (x i) j

/-- 2.1. The mean squared error, at the trend parameter `β`, of the affine predictor
`c + ∑ wᵢ Z_β(xᵢ)` of `Z_β(x₀)`, where `Z_β(t) = f(t) ⬝ β + ε(t)`. -/
def ukMSE (P : Measure Ω) (ε : T → Ω → ℝ) (f : T → Fin p → ℝ) (x : ι → T) (x₀ : T)
    (β : Fin p → ℝ) (c : ℝ) (w : ι → ℝ) : ℝ :=
  ∫ ω, (f x₀ ⬝ᵥ β + ε x₀ ω - c - ∑ i, w i * (f (x i) ⬝ᵥ β + ε (x i) ω)) ^ 2 ∂P

/-- 2.1. The affine predictor `c + ∑ wᵢ Z_β(xᵢ)` is **unbiased**: its error has mean zero for
every `β`. -/
def IsUnbiasedPredictor (P : Measure Ω) (ε : T → Ω → ℝ) (f : T → Fin p → ℝ) (x : ι → T)
    (x₀ : T) (c : ℝ) (w : ι → ℝ) : Prop :=
  ∀ β : Fin p → ℝ,
    ∫ ω, (f x₀ ⬝ᵥ β + ε x₀ ω - c - ∑ i, w i * (f (x i) ⬝ᵥ β + ε (x i) ω)) ∂P = 0

/-- 2.1. `∑ wᵢ Z_β(xᵢ)` is a **best linear unbiased predictor** of `Z_β(x₀)`: it is unbiased
and, for every `β`, its mean squared error is least among unbiased affine predictors. -/
def IsBLUP (P : Measure Ω) (ε : T → Ω → ℝ) (f : T → Fin p → ℝ) (x : ι → T) (x₀ : T)
    (w : ι → ℝ) : Prop :=
  IsUnbiasedPredictor P ε f x x₀ 0 w ∧ ∀ c' w', IsUnbiasedPredictor P ε f x x₀ c' w' →
    ∀ β, ukMSE P ε f x x₀ β 0 w ≤ ukMSE P ε f x x₀ β c' w'

/-- 2.2. A chosen best linear unbiased predictor (its weights). -/
def blupWeights (P : Measure Ω) (ε : T → Ω → ℝ) (f : T → Fin p → ℝ) (x : ι → T) (x₀ : T) :
    ι → ℝ :=
  Classical.epsilon fun w ↦ IsBLUP P ε f x x₀ w

/-- 2.4. The **generalized least-squares matrix** `(𝐅ᵀ𝐊⁻¹𝐅)⁻¹𝐅ᵀ𝐊⁻¹`. -/
def glsMatrix [DecidableEq ι] (K : Matrix ι ι ℝ) (F : Matrix ι (Fin p) ℝ) :
    Matrix (Fin p) ι ℝ :=
  (Fᵀ * K⁻¹ * F)⁻¹ * Fᵀ * K⁻¹

variable {P : Measure Ω} [IsProbabilityMeasure P] {ε : T → Ω → ℝ} {f : T → Fin p → ℝ}
  (x : ι → T) (x₀ : T)

/-- 2.1. **Unbiasedness**: `c + ∑ wᵢ Z_β(xᵢ)` is unbiased if and only if `c = 0` and
`𝐅ᵀw = f(x₀)`. -/
theorem isUnbiasedPredictor_iff (hε : IsSecondOrderField ε P) (hc : ∀ t, P[ε t] = 0) (c : ℝ)
    (w : ι → ℝ) :
    IsUnbiasedPredictor P ε f x x₀ c w ↔ c = 0 ∧ (designMatrix f x)ᵀ *ᵥ w = f x₀ := by
  sorry

/-- 2.1. **Existence of an unbiased predictor**: if and only if `f(x₀)` lies in the column space
of `𝐅ᵀ`. -/
theorem exists_isUnbiasedPredictor_iff (hε : IsSecondOrderField ε P) (hc : ∀ t, P[ε t] = 0) :
    (∃ c w, IsUnbiasedPredictor P ε f x x₀ c w) ↔ ∃ w, (designMatrix f x)ᵀ *ᵥ w = f x₀ := by
  sorry

/-- 2.2. **The kriging system**: `w` gives a best linear unbiased predictor if and only if the
bordered system `𝐊w + 𝐅μ = 𝐤`, `𝐅ᵀw = f(x₀)` has a solution `μ`. -/
theorem isBLUP_iff (hε : IsSecondOrderField ε P) (hc : ∀ t, P[ε t] = 0) (w : ι → ℝ) :
    IsBLUP P ε f x x₀ w ↔ ∃ μ : Fin p → ℝ,
      obsCov P ε x *ᵥ w + designMatrix f x *ᵥ μ = crossCov P ε x x₀ ∧
        (designMatrix f x)ᵀ *ᵥ w = f x₀ := by
  sorry

/-- 2.2. **Solvability**: the kriging system is solvable whenever an unbiased predictor
exists. -/
theorem exists_krigingSystem (hε : IsSecondOrderField ε P)
    (hex : ∃ w, (designMatrix f x)ᵀ *ᵥ w = f x₀) :
    ∃ (w : ι → ℝ) (μ : Fin p → ℝ),
      obsCov P ε x *ᵥ w + designMatrix f x *ᵥ μ = crossCov P ε x x₀ ∧
        (designMatrix f x)ᵀ *ᵥ w = f x₀ := by
  sorry

/-- 2.2. **The chosen weights are best**: whenever an unbiased predictor exists, `blupWeights`
gives a best linear unbiased predictor. -/
theorem isBLUP_blupWeights (hε : IsSecondOrderField ε P) (hc : ∀ t, P[ε t] = 0)
    (hex : ∃ w, (designMatrix f x)ᵀ *ᵥ w = f x₀) :
    IsBLUP P ε f x x₀ (blupWeights P ε f x x₀) := by
  sorry

/-- 2.2. **Uniqueness**: two best linear unbiased predictors agree almost surely, for every
`β`. -/
theorem IsBLUP.ae_eq (hε : IsSecondOrderField ε P) (hc : ∀ t, P[ε t] = 0) {w w' : ι → ℝ}
    (h : IsBLUP P ε f x x₀ w) (h' : IsBLUP P ε f x x₀ w') (β : Fin p → ℝ) :
    (fun ω ↦ ∑ i, w i * (f (x i) ⬝ᵥ β + ε (x i) ω)) =ᵐ[P]
      fun ω ↦ ∑ i, w' i * (f (x i) ⬝ᵥ β + ε (x i) ω) := by
  sorry

/-- 2.3. **The bordered matrix**: for positive semidefinite `K`, `[[K, F], [Fᵀ, 0]]` is
nonsingular if and only if `F` has full column rank and `ker K ∩ ker Fᵀ = 0`. -/
theorem det_borderedMatrix_ne_zero_iff [DecidableEq ι] {K : Matrix ι ι ℝ} (hK : K.PosSemidef)
    (F : Matrix ι (Fin p) ℝ) :
    (Matrix.fromBlocks K F Fᵀ 0).det ≠ 0 ↔
      Function.Injective F.mulVec ∧ ∀ v, K *ᵥ v = 0 → Fᵀ *ᵥ v = 0 → v = 0 := by
  sorry

/-- 2.3. For positive definite `K` and `F` of full column rank the bordered matrix is
nonsingular. -/
theorem det_borderedMatrix_ne_zero_of_posDef [DecidableEq ι] {K : Matrix ι ι ℝ}
    (hK : K.PosDef) {F : Matrix ι (Fin p) ℝ} (hF : Function.Injective F.mulVec) :
    (Matrix.fromBlocks K F Fᵀ 0).det ≠ 0 := by
  sorry

/-- 2.4. **Universal kriging**: for nonsingular `𝐊` and `𝐅` of full column rank, the weights
`𝐊⁻¹𝐤 + 𝐊⁻¹𝐅(𝐅ᵀ𝐊⁻¹𝐅)⁻¹g`, `g = f(x₀) − 𝐅ᵀ𝐊⁻¹𝐤`, give the best linear unbiased predictor
`f(x₀)ᵀβ̂ + 𝐤ᵀ𝐊⁻¹(𝐙 − 𝐅β̂)` with `β̂` the generalized least-squares estimate, and its mean
squared error is `k₀ − 𝐤ᵀ𝐊⁻¹𝐤 + gᵀ(𝐅ᵀ𝐊⁻¹𝐅)⁻¹g`. -/
theorem isBLUP_universalKriging [DecidableEq ι] (hε : IsSecondOrderField ε P)
    (hc : ∀ t, P[ε t] = 0) (hK : IsUnit (obsCov P ε x).det)
    (hF : Function.Injective (designMatrix f x).mulVec) :
    let K := obsCov P ε x
    let F := designMatrix f x
    let k := crossCov P ε x x₀
    let g := f x₀ - Fᵀ *ᵥ (K⁻¹ *ᵥ k)
    let w := K⁻¹ *ᵥ k + K⁻¹ *ᵥ (F *ᵥ ((Fᵀ * K⁻¹ * F)⁻¹ *ᵥ g))
    IsBLUP P ε f x x₀ w ∧
      (∀ z : ι → ℝ, w ⬝ᵥ z = f x₀ ⬝ᵥ (glsMatrix K F *ᵥ z) +
        k ⬝ᵥ (K⁻¹ *ᵥ (z - F *ᵥ (glsMatrix K F *ᵥ z)))) ∧
      ∀ β, ukMSE P ε f x x₀ β 0 w =
        Var[ε x₀; P] - k ⬝ᵥ (K⁻¹ *ᵥ k) + g ⬝ᵥ ((Fᵀ * K⁻¹ * F)⁻¹ *ᵥ g) := by
  sorry

/-- 2.5. **The error is a contrast**: the error of a best linear unbiased predictor has mean
zero for every `β` and is uncorrelated with every contrast `∑ cᵢ Z_β(xᵢ)`, `𝐅ᵀc = 0`. -/
theorem IsBLUP.error_contrast (hε : IsSecondOrderField ε P) (hc : ∀ t, P[ε t] = 0)
    {w : ι → ℝ} (h : IsBLUP P ε f x x₀ w) (β : Fin p → ℝ) :
    (∫ ω, (f x₀ ⬝ᵥ β + ε x₀ ω - ∑ i, w i * (f (x i) ⬝ᵥ β + ε (x i) ω)) ∂P) = 0 ∧
      ∀ c : ι → ℝ, (designMatrix f x)ᵀ *ᵥ c = 0 →
        cov[fun ω ↦ f x₀ ⬝ᵥ β + ε x₀ ω - ∑ i, w i * (f (x i) ⬝ᵥ β + ε (x i) ω),
          fun ω ↦ ∑ i, c i * (f (x i) ⬝ᵥ β + ε (x i) ω); P] = 0 := by
  sorry

/-- 2.5. **Dependence on contrasts only**: two residual fields whose contrasts have equal
variances have the same best linear unbiased predictors, with the same mean squared errors. -/
theorem isBLUP_iff_of_contrastVariance_eq {Ω' : Type*} [MeasurableSpace Ω'] {P' : Measure Ω'}
    [IsProbabilityMeasure P'] {ε' : T → Ω' → ℝ} (hε : IsSecondOrderField ε P)
    (hc : ∀ t, P[ε t] = 0) (hε' : IsSecondOrderField ε' P') (hc' : ∀ t, P'[ε' t] = 0)
    (hvar : ∀ (c₀ : ℝ) (c : ι → ℝ), c₀ • f x₀ + (designMatrix f x)ᵀ *ᵥ c = 0 →
      Var[fun ω ↦ c₀ * ε x₀ ω + ∑ i, c i * ε (x i) ω; P] =
        Var[fun ω ↦ c₀ * ε' x₀ ω + ∑ i, c i * ε' (x i) ω; P'])
    (w : ι → ℝ) :
    (IsBLUP P ε f x x₀ w ↔ IsBLUP P' ε' f x x₀ w) ∧
      (IsBLUP P ε f x x₀ w → ∀ β, ukMSE P ε f x x₀ β 0 w = ukMSE P' ε' f x x₀ β 0 w) := by
  sorry

/-- 2.6. **Ordinary kriging** (`p = 1`, `f ≡ 1`): for nonsingular `𝐊` the weights
`𝐊⁻¹𝐤 + ((1 − 𝟏ᵀ𝐊⁻¹𝐤)/(𝟏ᵀ𝐊⁻¹𝟏)) 𝐊⁻¹𝟏` give the best linear unbiased predictor; they sum to `1`,
and the mean squared error is `k₀ − 𝐤ᵀ𝐊⁻¹𝐤 + (1 − 𝟏ᵀ𝐊⁻¹𝐤)²/(𝟏ᵀ𝐊⁻¹𝟏)`. -/
theorem isBLUP_ordinaryKriging [DecidableEq ι] [Nonempty ι] (hε : IsSecondOrderField ε P)
    (hc : ∀ t, P[ε t] = 0) (hK : IsUnit (obsCov P ε x).det) :
    let K := obsCov P ε x
    let k := crossCov P ε x x₀
    let one : ι → ℝ := fun _ ↦ 1
    let w := K⁻¹ *ᵥ k + ((1 - one ⬝ᵥ (K⁻¹ *ᵥ k)) / (one ⬝ᵥ (K⁻¹ *ᵥ one))) • (K⁻¹ *ᵥ one)
    IsBLUP P ε (fun (_ : T) (_ : Fin 1) ↦ (1 : ℝ)) x x₀ w ∧ ∑ i, w i = 1 ∧
      ∀ β, ukMSE P ε (fun (_ : T) (_ : Fin 1) ↦ (1 : ℝ)) x x₀ β 0 w =
        Var[ε x₀; P] - k ⬝ᵥ (K⁻¹ *ᵥ k) +
          (1 - one ⬝ᵥ (K⁻¹ *ᵥ k)) ^ 2 / (one ⬝ᵥ (K⁻¹ *ᵥ one)) := by
  sorry

end Layer2

/-! ## Layer 3: variograms, invariances and dual kriging -/

section Layer3

variable {Ω ι : Type*} [MeasurableSpace Ω] [Fintype ι]

/-- 3.1. The **variogram form of the mean squared error** of weights `λ`:
`2 ∑ λᵢ γ(x₀ − xᵢ) − ∑ λᵢ λⱼ γ(xᵢ − xⱼ)`. -/
def variogramMSE {G : Type*} [AddCommGroup G] (γ : G → ℝ) (x : ι → G) (x₀ : G) (lam : ι → ℝ) :
    ℝ :=
  2 * ∑ i, lam i * γ (x₀ - x i) - ∑ i, ∑ j, lam i * lam j * γ (x i - x j)

variable {G : Type*} [AddCommGroup G] {P : Measure Ω} [IsProbabilityMeasure P]
  {Z : G → Ω → ℝ} (x : ι → G) (x₀ : G)

/-- 3.1. **Mean squared error through the semivariogram**: for an intrinsically stationary
field and weights summing to `1`, `E(Z(x₀) − ∑ λᵢ Z(xᵢ))²` is `variogramMSE`. -/
theorem integral_sq_sub_eq_variogramMSE (hZ : IsIntrinsicallyStationary Z P) {lam : ι → ℝ}
    (hlam : ∑ i, lam i = 1) :
    ∫ ω, (Z x₀ ω - ∑ i, lam i * Z (x i) ω) ^ 2 ∂P =
      variogramMSE (semivariogram Z P) x x₀ lam := by
  sorry

/-- 3.1. **The variogram kriging system**: for an even conditionally negative definite `γ`,
a minimizer of `variogramMSE` over the weights summing to `1` exists; `λ` is one if and only if
`∑ⱼ λⱼ γ(xᵢ − xⱼ) + μ = γ(x₀ − xᵢ)` for all `i` and some `μ`; and the minimum is then
`∑ λᵢ γ(x₀ − xᵢ) + μ`. -/
theorem isMinOn_variogramMSE_iff [Nonempty ι] {γ : G → ℝ} (hγ : IsCondNegDef γ)
    (heven : ∀ h, γ (-h) = γ h) :
    (∃ lam, IsMinOn (variogramMSE γ x x₀) {l | ∑ i, l i = 1} lam ∧ ∑ i, lam i = 1) ∧
      ∀ lam : ι → ℝ, ∑ i, lam i = 1 →
        (IsMinOn (variogramMSE γ x x₀) {l | ∑ i, l i = 1} lam ↔
          ∃ μ : ℝ, ∀ i, ∑ j, lam j * γ (x i - x j) + μ = γ (x₀ - x i)) ∧
        ∀ μ : ℝ, (∀ i, ∑ j, lam j * γ (x i - x j) + μ = γ (x₀ - x i)) →
          variogramMSE γ x x₀ lam = ∑ i, lam i * γ (x₀ - x i) + μ := by
  sorry

/-- 3.1. **Closed form**: if `Γ = (γ(xᵢ − xⱼ))` is nonsingular and `𝟏ᵀΓ⁻¹𝟏 ≠ 0`, the minimum of
`variogramMSE` over weights summing to `1` is `𝛄ᵀΓ⁻¹𝛄 − (𝟏ᵀΓ⁻¹𝛄 − 1)²/(𝟏ᵀΓ⁻¹𝟏)`, attained at
`Γ⁻¹(𝛄 − μ𝟏)` with `μ = (𝟏ᵀΓ⁻¹𝛄 − 1)/(𝟏ᵀΓ⁻¹𝟏)`. -/
theorem variogramMSE_closedForm [DecidableEq ι] {γ : G → ℝ} (hγ : IsCondNegDef γ)
    (heven : ∀ h, γ (-h) = γ h) :
    let Γ : Matrix ι ι ℝ := Matrix.of fun i j ↦ γ (x i - x j)
    let g : ι → ℝ := fun i ↦ γ (x₀ - x i)
    let one : ι → ℝ := fun _ ↦ 1
    let μ := (one ⬝ᵥ (Γ⁻¹ *ᵥ g) - 1) / (one ⬝ᵥ (Γ⁻¹ *ᵥ one))
    IsUnit Γ.det → one ⬝ᵥ (Γ⁻¹ *ᵥ one) ≠ 0 →
      ∑ i, (Γ⁻¹ *ᵥ (g - μ • one)) i = 1 ∧
      IsMinOn (variogramMSE γ x x₀) {l | ∑ i, l i = 1} (Γ⁻¹ *ᵥ (g - μ • one)) ∧
      variogramMSE γ x x₀ (Γ⁻¹ *ᵥ (g - μ • one)) =
        g ⬝ᵥ (Γ⁻¹ *ᵥ g) - (one ⬝ᵥ (Γ⁻¹ *ᵥ g) - 1) ^ 2 / (one ⬝ᵥ (Γ⁻¹ *ᵥ one)) := by
  sorry

/-- 3.1. **Agreement with ordinary kriging**: for a second-order stationary field, weights
summing to `1` minimize `variogramMSE` of its semivariogram if and only if they are the
ordinary kriging weights of the centred field. -/
theorem isMinOn_variogramMSE_iff_isBLUP (hZ : IsSecondOrderStationary Z P) (lam : ι → ℝ) :
    (IsMinOn (variogramMSE (semivariogram Z P) x x₀) {l | ∑ i, l i = 1} lam ∧
        ∑ i, lam i = 1) ↔
      IsBLUP P (fun t ω ↦ Z t ω - P[Z t]) (fun (_ : G) (_ : Fin 1) ↦ (1 : ℝ)) x x₀ lam := by
  sorry

variable {T : Type*} {ε : T → Ω → ℝ} {p : ℕ} {f : T → Fin p → ℝ}

/-- 3.2. **Scaling**: multiplying the residual field by `c ≠ 0` (the covariance by `c² > 0`)
leaves the best linear unbiased predictors unchanged and multiplies the mean squared error of
every unbiased predictor by `c²`. -/
theorem isBLUP_const_mul_iff (y : ι → T) (y₀ : T) (hε : IsSecondOrderField ε P)
    (hc : ∀ t, P[ε t] = 0) {c : ℝ} (hc0 : c ≠ 0) (w : ι → ℝ) :
    (IsBLUP P (fun t ω ↦ c * ε t ω) f y y₀ w ↔ IsBLUP P ε f y y₀ w) ∧
      ((designMatrix f y)ᵀ *ᵥ w = f y₀ → ∀ β,
        ukMSE P (fun t ω ↦ c * ε t ω) f y y₀ β 0 w = c ^ 2 * ukMSE P ε f y y₀ β 0 w) := by
  sorry

/-- 3.2. **Translation invariance**: if the covariance of the residual field is invariant
under the translation by `h` and the span of the regressors is too (`f(t + h) = M f(t)` with
`M` invertible), translating all sites by `h` leaves the best linear unbiased predictors and
their mean squared errors unchanged. -/
theorem isBLUP_add_iff {ε : G → Ω → ℝ} {f : G → Fin p → ℝ} (hε : IsSecondOrderField ε P)
    (hc : ∀ t, P[ε t] = 0) (h : G) (hcov : ∀ s t, cov[ε (s + h), ε (t + h); P] = cov[ε s, ε t; P])
    {M : Matrix (Fin p) (Fin p) ℝ} (hM : IsUnit M.det) (hf : ∀ t, f (t + h) = M *ᵥ f t)
    (w : ι → ℝ) :
    (IsBLUP P ε f (fun i ↦ x i + h) (x₀ + h) w ↔ IsBLUP P ε f x x₀ w) ∧
      (IsBLUP P ε f x x₀ w →
        ∀ β, ukMSE P ε f (fun i ↦ x i + h) (x₀ + h) β 0 w = ukMSE P ε f x x₀ β 0 w) := by
  sorry

/-- 3.2. **Exact interpolation, simple kriging**: at a data site the observation itself is a best
affine predictor, with mean squared error `0`; for nonsingular `𝐊` it is the only one. -/
theorem isBestAffinePredictor_single [DecidableEq ι] {Z : T → Ω → ℝ} (y : ι → T)
    (hZ : IsSecondOrderField Z P) (i : ι) :
    IsBestAffinePredictor P (fun j ↦ Z (y j)) (Z (y i)) 0 (Pi.single i 1) ∧
      affineMSE P (fun j ↦ Z (y j)) (Z (y i)) 0 (Pi.single i 1) = 0 ∧
      (IsUnit (obsCov P Z y).det → ∀ c w,
        IsBestAffinePredictor P (fun j ↦ Z (y j)) (Z (y i)) c w ↔
          c = 0 ∧ w = Pi.single i 1) := by
  sorry

/-- 3.2. **Exact interpolation, universal kriging**: at a data site the observation itself is a
best linear unbiased predictor, with mean squared error `0`; for nonsingular `𝐊` it is the only
one. -/
theorem isBLUP_single [DecidableEq ι] (y : ι → T) (hε : IsSecondOrderField ε P)
    (hc : ∀ t, P[ε t] = 0) (i : ι) :
    IsBLUP P ε f y (y i) (Pi.single i 1) ∧
      (∀ β, ukMSE P ε f y (y i) β 0 (Pi.single i 1) = 0) ∧
      (IsUnit (obsCov P ε y).det → ∀ w, IsBLUP P ε f y (y i) w ↔ w = Pi.single i 1) := by
  sorry

/-- 3.3. **Dual kriging**: for a symmetric kernel `K` with nonsingular bordered matrix, let
`(b, c)` solve `[[𝐊, 𝐅], [𝐅ᵀ, 0]] (b, c) = (z, 0)`. Then `𝐅ᵀ b = 0`, the function
`z*(t) = ∑ bᵢ K(xᵢ, t) + f(t) ⬝ c` interpolates the data, and at every `x₀` the kriging
prediction `∑ wᵢ zᵢ` from the solution `(w, μ)` of the kriging system equals `z*(x₀)`. -/
theorem dualKriging [DecidableEq ι] (K : T → T → ℝ) (hK : ∀ s t, K s t = K t s)
    (f : T → Fin p → ℝ) (y : ι → T) (z : ι → ℝ) :
    let F := designMatrix f y
    let B := Matrix.fromBlocks (Matrix.of fun i j ↦ K (y i) (y j)) F Fᵀ 0
    let bc := B⁻¹ *ᵥ Sum.elim z 0
    let b : ι → ℝ := fun i ↦ bc (Sum.inl i)
    let c : Fin p → ℝ := fun l ↦ bc (Sum.inr l)
    B.det ≠ 0 →
      Fᵀ *ᵥ b = 0 ∧ (∀ i, ∑ j, b j * K (y j) (y i) + f (y i) ⬝ᵥ c = z i) ∧
      ∀ y₀ : T, ∑ i, (B⁻¹ *ᵥ Sum.elim (fun j ↦ K (y j) y₀) (f y₀)) (Sum.inl i) * z i =
        ∑ i, b i * K (y i) y₀ + f y₀ ⬝ᵥ c := by
  sorry

/-- 3.3. **The cubic spline**: on the line, the kernel `|s − t|³` with linear drift `(1, t)`
and `n + 2` distinct sites has a nonsingular bordered matrix, and the dual kriging interpolant
is the natural cubic spline through the data: `C²`, cubic between consecutive sites, and affine
to the left of the first and to the right of the last. -/
theorem dualKriging_cube_isNaturalCubicSpline (n : ℕ) (y : Fin (n + 2) → ℝ) (hy : StrictMono y)
    (z : Fin (n + 2) → ℝ) :
    let F := designMatrix (fun t : ℝ ↦ ![1, t]) y
    let B := Matrix.fromBlocks (Matrix.of fun i j ↦ |y i - y j| ^ 3) F Fᵀ 0
    let bc := B⁻¹ *ᵥ Sum.elim z 0
    let g : ℝ → ℝ := fun t ↦ ∑ i, bc (Sum.inl i) * |y i - t| ^ 3 + bc (Sum.inr 0) +
      bc (Sum.inr 1) * t
    B.det ≠ 0 ∧ (∀ i, g (y i) = z i) ∧ ContDiff ℝ 2 g ∧
      (∀ k : Fin (n + 1), ∃ q : Polynomial ℝ, q.natDegree ≤ 3 ∧
        EqOn g (fun t ↦ q.eval t) (Icc (y k.castSucc) (y k.succ))) ∧
      (∃ a b : ℝ, EqOn g (fun t ↦ a + b * t) (Iic (y 0))) ∧
      ∃ a b : ℝ, EqOn g (fun t ↦ a + b * t) (Ici (y (Fin.last (n + 1)))) := by
  sorry

/-- 3.3. **Minimum-norm interpolation**: in a real reproducing kernel Hilbert space `H` on `T`
whose kernel matrix at the sites is positive definite, `g = ∑ (𝐊⁻¹z)ᵢ k_{xᵢ}` interpolates the
data `z` and is the unique interpolant of least norm; its value at `t` is the dual kriging form
`∑ (𝐊⁻¹z)ᵢ K(xᵢ, t)`. -/
theorem dualKriging_isMinOn_norm {T H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [CompleteSpace H] [RKHS ℝ H T ℝ] [DecidableEq ι] (y : ι → T)
    (hK : (Matrix.of fun i j ↦ (RKHS.kerFun H (y j) 1 : H) (y i)).PosDef) (z : ι → ℝ) :
    let Kx : Matrix ι ι ℝ := Matrix.of fun i j ↦ (RKHS.kerFun H (y j) 1 : H) (y i)
    let g : H := ∑ i, (Kx⁻¹ *ᵥ z) i • RKHS.kerFun H (y i) 1
    (∀ i, g (y i) = z i) ∧
      (∀ t, g t = ∑ i, (Kx⁻¹ *ᵥ z) i * (RKHS.kerFun H (y i) 1 : H) t) ∧
      ∀ h : H, (∀ i, h (y i) = z i) → ‖g‖ ≤ ‖h‖ ∧ (‖h‖ = ‖g‖ → h = g) := by
  sorry

end Layer3

/-! ## Layer 4: cokriging and the Bayesian reading -/

section Layer4

variable {Ω T : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

/-- 4.1. **More observations predict better**: a best affine predictor from `Y` has mean squared
error at most that of a best affine predictor from a subfamily `Y ∘ e`. -/
theorem IsBestAffinePredictor.affineMSE_le_comp {ι ι' : Type*} [Fintype ι] [Fintype ι']
    {Y : ι → Ω → ℝ} {ψ : Ω → ℝ} (e : ι' → ι) (he : Function.Injective e) {c c' : ℝ}
    {w : ι → ℝ} {w' : ι' → ℝ} (h : IsBestAffinePredictor P Y ψ c w)
    (h' : IsBestAffinePredictor P (Y ∘ e) ψ c' w') :
    affineMSE P Y ψ c w ≤ affineMSE P (Y ∘ e) ψ c' w' := by
  sorry

/-- 4.1. **Simple cokriging**: for a centred second-order vector field `(Z_k)` observed at
finitely many sites `xs k` for each component, the weights `w` give the best linear predictor of
`Z_{k₀}(x₀)` if and only if they solve the block system `∑_b C_{ab} w_b = c_{a0}`. -/
theorem isBestAffinePredictor_cokriging_iff {q : ℕ} {ιk : Fin q → Type*}
    [∀ k, Fintype (ιk k)] (Z : Fin q → T → Ω → ℝ) (hZ : ∀ k, IsSecondOrderField (Z k) P)
    (hc : ∀ k t, P[Z k t] = 0) (xs : ∀ k, ιk k → T) (k₀ : Fin q) (x₀ : T)
    (c : ℝ) (w : (Σ k, ιk k) → ℝ) :
    IsBestAffinePredictor P (fun a ↦ Z a.1 (xs a.1 a.2)) (Z k₀ x₀) c w ↔
      c = 0 ∧ ∀ a : Σ k, ιk k,
        ∑ b, cov[Z a.1 (xs a.1 a.2), Z b.1 (xs b.1 b.2); P] * w b =
          cov[Z a.1 (xs a.1 a.2), Z k₀ x₀; P] := by
  sorry

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {p : ℕ}

/-- 4.2. **Bayesian kriging**: if `ε` is a centred Gaussian field with positive definite `𝐊`
and the trend coefficient `β ∼ N(μ, a²V)` is independent of `ε`, the conditional law of
`Z(x₀) = f(x₀)ᵀβ + ε(x₀)` given the observations is Gaussian with mean
`f(x₀)ᵀμ + 𝐤ₐᵀ𝐊ₐ⁻¹(𝐳 − 𝐅μ)` and variance `k₀ₐ − 𝐤ₐᵀ𝐊ₐ⁻¹𝐤ₐ`, where `𝐊ₐ = 𝐊 + a²𝐅V𝐅ᵀ`,
`𝐤ₐ = 𝐤 + a²𝐅Vf(x₀)` and `k₀ₐ = k₀ + a² f(x₀)ᵀVf(x₀)`. -/
theorem condDistrib_bayesKriging (ε : T → Ω → ℝ) (hεm : ∀ t, Measurable (ε t))
    (hε : IsGaussianProcess ε P) (hc : ∀ t, P[ε t] = 0) (f : T → Fin p → ℝ) (x : ι → T)
    (x₀ : T) (hK : (obsCov P ε x).PosDef) (β : Ω → EuclideanSpace ℝ (Fin p))
    (μ : Fin p → ℝ) (V : Matrix (Fin p) (Fin p) ℝ) (hV : V.PosDef) (a : ℝ)
    (hβ : HasLaw β (multivariateGaussian (WithLp.toLp 2 μ) (a ^ 2 • V)) P)
    (hind : IndepFun β (fun ω t ↦ ε t ω) P) :
    let K := obsCov P ε x
    let F := designMatrix f x
    let k := crossCov P ε x x₀
    let Ka := K + a ^ 2 • (F * V * Fᵀ)
    let ka := k + a ^ 2 • (F *ᵥ (V *ᵥ f x₀))
    let k0a := Var[ε x₀; P] + a ^ 2 * (f x₀ ⬝ᵥ (V *ᵥ f x₀))
    let obs : Ω → ι → ℝ := fun ω i ↦ f (x i) ⬝ᵥ WithLp.ofLp (β ω) + ε (x i) ω
    condDistrib (fun ω ↦ f x₀ ⬝ᵥ WithLp.ofLp (β ω) + ε x₀ ω) obs P =ᵐ[P.map obs]
      fun z ↦ gaussianReal (f x₀ ⬝ᵥ μ + ka ⬝ᵥ (Ka⁻¹ *ᵥ (z - F *ᵥ μ)))
        (k0a - ka ⬝ᵥ (Ka⁻¹ *ᵥ ka)).toNNReal := by
  sorry

/-- 4.2. **The flat-prior limit**: as `a → ∞` the predictive mean converges at every data
vector to the universal kriging predictor and the predictive variance to its mean squared error.
-/
theorem tendsto_bayesKriging {K : Matrix ι ι ℝ} (hK : K.PosDef) {F : Matrix ι (Fin p) ℝ}
    (hF : Function.Injective F.mulVec) {V : Matrix (Fin p) (Fin p) ℝ} (hV : V.PosDef)
    (k : ι → ℝ) (k₀ : ℝ) (f₀ μ : Fin p → ℝ) (z : ι → ℝ) :
    let Ka : ℝ → Matrix ι ι ℝ := fun a ↦ K + a ^ 2 • (F * V * Fᵀ)
    let ka : ℝ → ι → ℝ := fun a ↦ k + a ^ 2 • (F *ᵥ (V *ᵥ f₀))
    let k0a : ℝ → ℝ := fun a ↦ k₀ + a ^ 2 * (f₀ ⬝ᵥ (V *ᵥ f₀))
    let g := f₀ - Fᵀ *ᵥ (K⁻¹ *ᵥ k)
    let w := K⁻¹ *ᵥ k + K⁻¹ *ᵥ (F *ᵥ ((Fᵀ * K⁻¹ * F)⁻¹ *ᵥ g))
    Tendsto (fun a ↦ f₀ ⬝ᵥ μ + ka a ⬝ᵥ ((Ka a)⁻¹ *ᵥ (z - F *ᵥ μ))) atTop (𝓝 (w ⬝ᵥ z)) ∧
      Tendsto (fun a ↦ k0a a - ka a ⬝ᵥ ((Ka a)⁻¹ *ᵥ ka a)) atTop
        (𝓝 (k₀ - k ⬝ᵥ (K⁻¹ *ᵥ k) + g ⬝ᵥ ((Fᵀ * K⁻¹ * F)⁻¹ *ᵥ g))) := by
  sorry

end Layer4

/-! ## Layer 5: Gaussian likelihood with a spatial covariance -/

section Layer5

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] {q : ℕ}

/-- 5.1. **Profile likelihood**: for `𝐘 ∼ N(𝐗β, σ²R)` with `𝐗` of full column rank, `R`
positive definite and data `y` outside the column space of `𝐗`, the density is maximized over
`β` and `σ² > 0` exactly at the generalized least-squares estimate `β̂` and
`σ̂² = n⁻¹(y − 𝐗β̂)ᵀR⁻¹(y − 𝐗β̂) > 0`, and the profile log-likelihood is
`−½{n log 2π + n log σ̂² + log det R + n}`. -/
theorem isMaxOn_gaussianLikelihood_profile {X : Matrix ι (Fin q) ℝ}
    (hX : Function.Injective X.mulVec) {R : Matrix ι ι ℝ} (hR : R.PosDef) {y : ι → ℝ}
    (hy : y ∉ Set.range X.mulVec) :
    let βh := glsMatrix R X *ᵥ y
    let s2 := (y - X *ᵥ βh) ⬝ᵥ (R⁻¹ *ᵥ (y - X *ᵥ βh)) / Fintype.card ι
    let L : (Fin q → ℝ) → ℝ → ℝ := fun β σ2 ↦
      TauCeti.Probability.multivariateGaussianPDFReal (WithLp.toLp 2 (X *ᵥ β)) (σ2 • R)
        (WithLp.toLp 2 y)
    0 < s2 ∧ (∀ β σ2, 0 < σ2 → L β σ2 ≤ L βh s2) ∧
      (∀ β σ2, 0 < σ2 → L β σ2 = L βh s2 → β = βh ∧ σ2 = s2) ∧
      Real.log (L βh s2) = -(1 / 2) * (Fintype.card ι * Real.log (2 * Real.pi) +
        Fintype.card ι * Real.log s2 + Real.log R.det + Fintype.card ι) := by
  sorry

/-- 5.2. The **restricted log-likelihood**
`−½{log det S + log det(𝐗ᵀS⁻¹𝐗) + (y − 𝐗β̃)ᵀS⁻¹(y − 𝐗β̃)}`, `β̃` the generalized least-squares
estimate for `S`. -/
def remlLogLik (S : Matrix ι ι ℝ) (X : Matrix ι (Fin q) ℝ) (y : ι → ℝ) : ℝ :=
  -(1 / 2) * (Real.log S.det + Real.log (Xᵀ * S⁻¹ * X).det +
    (y - X *ᵥ (glsMatrix S X *ᵥ y)) ⬝ᵥ (S⁻¹ *ᵥ (y - X *ᵥ (glsMatrix S X *ᵥ y))))

/-- 5.2. **The law of the contrasts is free of `β`**: if `Aᵀ𝐗 = 0`, then under `N(𝐗β, S)` the
contrasts `Aᵀ𝐘` have law `N(0, AᵀSA)` for every `β`. -/
theorem map_contrast_multivariateGaussian (X : Matrix ι (Fin q) ℝ) (A : Matrix ι κ ℝ)
    (hA : Aᵀ * X = 0) {S : Matrix ι ι ℝ} (hS : S.PosSemidef) (β : Fin q → ℝ) :
    (multivariateGaussian (WithLp.toLp 2 (X *ᵥ β)) S).map (Matrix.toEuclideanLin Aᵀ) =
      multivariateGaussian 0 (Aᵀ * S * A) := by
  sorry

/-- 5.2. **The restricted likelihood**: for `𝐗` of full column rank and `n − q` independent
contrasts `A` (`Aᵀ𝐗 = 0`, `A` injective, `card κ + q = card ι`), the log-density of `Aᵀy` under
`N(0, AᵀSA)` is `remlLogLik S 𝐗 y` plus the constant
`−((n − q)/2) log 2π − ½ log det(AᵀA) + ½ log det(𝐗ᵀ𝐗)`, for every positive definite `S`. -/
theorem log_pdf_contrast_eq_remlLogLik {X : Matrix ι (Fin q) ℝ}
    (hX : Function.Injective X.mulVec) {A : Matrix ι κ ℝ} (hA : Aᵀ * X = 0)
    (hAr : Function.Injective A.mulVec) (hcard : Fintype.card κ + q = Fintype.card ι)
    {S : Matrix ι ι ℝ} (hS : S.PosDef) (y : ι → ℝ) :
    Real.log (TauCeti.Probability.multivariateGaussianPDFReal 0 (Aᵀ * S * A)
        (WithLp.toLp 2 (Aᵀ *ᵥ y))) =
      -((Fintype.card κ : ℝ) / 2) * Real.log (2 * Real.pi) - (1 / 2) * Real.log (Aᵀ * A).det +
        (1 / 2) * Real.log (Xᵀ * X).det + remlLogLik S X y := by
  sorry

/-- 5.2. **The independent case**: for `S = s I`, `𝐗 = 𝟏` and `n ≥ 2` data not all equal, the
restricted log-likelihood has the unique maximizer `s = (n − 1)⁻¹ ∑ (yᵢ − ȳ)²` on `s > 0`. -/
theorem remlLogLik_iid_lt {n : ℕ} (hn : 2 ≤ n) (y : Fin n → ℝ) (hy : ∃ i j, y i ≠ y j)
    {s : ℝ} (hs : 0 < s) (hne : s ≠ (∑ i, (y i - (∑ j, y j) / n) ^ 2) / (n - 1)) :
    remlLogLik (s • (1 : Matrix (Fin n) (Fin n) ℝ)) (Matrix.of fun _ (_ : Fin 1) ↦ 1) y <
      remlLogLik (((∑ i, (y i - (∑ j, y j) / n) ^ 2) / (n - 1)) •
        (1 : Matrix (Fin n) (Fin n) ℝ)) (Matrix.of fun _ (_ : Fin 1) ↦ 1) y := by
  sorry

/-- 5.2. **Constant data**: for `n ≥ 2` equal data the restricted log-likelihood of `s I` tends
to `+∞` as `s ↓ 0`. -/
theorem tendsto_remlLogLik_iid_const {n : ℕ} (hn : 2 ≤ n) (a : ℝ) :
    Tendsto (fun s : ℝ ↦ remlLogLik (s • (1 : Matrix (Fin n) (Fin n) ℝ))
      (Matrix.of fun _ (_ : Fin 1) ↦ 1) (fun _ ↦ a)) (𝓝[>] 0) atTop := by
  sorry

end Layer5

/-! ## Layer 6: variogram estimation and generalized linear geostatistical models -/

section Layer6

variable {E ι : Type*} [AddCommGroup E] [DecidableEq E] [Fintype ι]

/-- 6.1. The set `N(h)` of pairs of data sites with `sᵢ − sⱼ = h`. -/
def lagPairs (s : ι → E) (h : E) : Finset (ι × ι) :=
  Finset.univ.filter fun p ↦ s p.1 - s p.2 = h

/-- 6.1. **Matheron's estimator** `γ̂(h) = (2|N(h)|)⁻¹ ∑_{N(h)} (zᵢ − zⱼ)²`. -/
def matheronEstimator (s : ι → E) (h : E) (z : ι → ℝ) : ℝ :=
  (2 * (lagPairs s h).card : ℝ)⁻¹ * ∑ p ∈ lagPairs s h, (z p.1 - z p.2) ^ 2

/-- 6.1. The matrix `A(h) = (2|N(h)|)⁻¹ ∑_{N(h)} (eᵢ − eⱼ)(eᵢ − eⱼ)ᵀ` of the estimator. -/
def matheronMatrix [DecidableEq ι] (s : ι → E) (h : E) : Matrix ι ι ℝ :=
  (2 * (lagPairs s h).card : ℝ)⁻¹ • ∑ p ∈ lagPairs s h,
    vecMulVec (Pi.single p.1 1 - Pi.single p.2 1) (Pi.single p.1 1 - Pi.single p.2 1)

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

/-- 6.1. **Unbiasedness** of Matheron's estimator at an observed lag of an intrinsically
stationary field. -/
theorem integral_matheronEstimator {Z : E → Ω → ℝ} (hZ : IsIntrinsicallyStationary Z P)
    (s : ι → E) {h : E} (hN : (lagPairs s h).Nonempty) :
    ∫ ω, 2 * matheronEstimator s h (fun i ↦ Z (s i) ω) ∂P = 2 * semivariogram Z P h := by
  sorry

/-- 6.1. **Bias under a trend**: for `Z = μ + ε` with `ε` intrinsically stationary,
`E(Z(x) − Z(y))² = 2γ_ε(x − y) + (μ(x) − μ(y))²`. -/
theorem integral_sq_sub_of_trend {ε : E → Ω → ℝ} (hε : IsIntrinsicallyStationary ε P)
    (μ : E → ℝ) (x y : E) :
    ∫ ω, ((μ x + ε x ω) - (μ y + ε y ω)) ^ 2 ∂P =
      2 * semivariogram ε P (x - y) + (μ x - μ y) ^ 2 := by
  sorry

variable [DecidableEq ι]

/-- 6.1. **The quadratic form**: `A(h)` is positive semidefinite, `A(h)𝟏 = 0`, and
`γ̂(h) = zᵀA(h)z`. -/
theorem matheronMatrix_properties (s : ι → E) (h : E) :
    (matheronMatrix s h).PosSemidef ∧ matheronMatrix s h *ᵥ (fun _ ↦ 1) = 0 ∧
      ∀ z, matheronEstimator s h z = z ⬝ᵥ (matheronMatrix s h *ᵥ z) := by
  sorry

/-- 6.1. **The Gaussian law**: under `N(μ𝟏, S)`, `γ̂(h)` has the law of `∑ λᵢ uᵢ²` with `u`
standard Gaussian and `λᵢ` the eigenvalues of `S^{1/2}A(h)S^{1/2}`, whose characteristic
polynomial is that of `A(h)S`. -/
theorem map_matheronEstimator_multivariateGaussian (s : ι → E) (h : E) (μ : ℝ)
    {S : Matrix ι ι ℝ} (hS : S.PosSemidef)
    (hB : (CFC.sqrt S * matheronMatrix s h * CFC.sqrt S).IsHermitian) :
    (multivariateGaussian (WithLp.toLp 2 fun _ ↦ μ) S).map
        (fun z ↦ matheronEstimator s h (WithLp.ofLp z)) =
      (stdGaussian (EuclideanSpace ℝ ι)).map
        (fun u ↦ ∑ i, hB.eigenvalues i * ((WithLp.ofLp u) i) ^ 2) ∧
      (CFC.sqrt S * matheronMatrix s h * CFC.sqrt S).charpoly =
        (matheronMatrix s h * S).charpoly := by
  sorry

/-- 6.1. **Moments under a Gaussian law**: mean `tr(A(h)S)` and variance `2 tr((A(h)S)²)`. -/
theorem moments_matheronEstimator_multivariateGaussian (s : ι → E) (h : E) (μ : ℝ)
    {S : Matrix ι ι ℝ} (hS : S.PosSemidef) :
    ∫ z, matheronEstimator s h (WithLp.ofLp z) ∂multivariateGaussian (WithLp.toLp 2 fun _ ↦ μ) S =
        (matheronMatrix s h * S).trace ∧
      Var[fun z ↦ matheronEstimator s h (WithLp.ofLp z);
          multivariateGaussian (WithLp.toLp 2 fun _ ↦ μ) S] =
        2 * ((matheronMatrix s h * S) ^ 2).trace := by
  sorry

/-- 6.1. **The estimate need not be conditionally negative definite**: there are sites, data,
points `xₖ` all of whose differences are observed lags, and coefficients summing to `0` with
`∑ cₖ cₗ γ̂(xₖ − xₗ) > 0`. -/
theorem exists_matheronEstimator_not_condNegDef :
    ∃ (n : ℕ) (s z : Fin n → ℝ) (m : ℕ) (x c : Fin m → ℝ), ∑ k, c k = 0 ∧
      (∀ k l, (lagPairs s (x k - x l)).Nonempty) ∧
      0 < ∑ k, ∑ l, c k * c l * matheronEstimator s (x k - x l) z := by
  sorry

/-- 6.2. **Variogram of a conditionally specified model**: if, given a sub-σ-algebra `m`, the
observations `Yᵢ` have conditional means `μᵢ`, conditional variances `v(μᵢ)`, and `Yᵢ`, `Yⱼ`
are conditionally uncorrelated, then `½E(Yᵢ − Yⱼ)² = ½E(μᵢ − μⱼ)² + ½(E v(μᵢ) + E v(μⱼ))`. -/
theorem half_integral_sq_sub_of_condExp {m m₀ : MeasurableSpace Ω} (hm : m ≤ m₀)
    {P : @Measure Ω m₀} [@IsProbabilityMeasure Ω m₀ P] {Y μ : ι → Ω → ℝ}
    (hY : ∀ i, MemLp (Y i) 2 P) (hμ : ∀ i, MemLp (μ i) 2 P)
    (hμm : ∀ i, StronglyMeasurable[m] (μ i)) {v : ℝ → ℝ}
    (hv : ∀ i, Integrable (fun ω ↦ v (μ i ω)) P)
    (hmean : ∀ i, P[Y i | m] =ᵐ[P] μ i)
    (hvar : ∀ i, P[fun ω ↦ (Y i ω - μ i ω) ^ 2 | m] =ᵐ[P] fun ω ↦ v (μ i ω)) {i j : ι}
    (hcorr : P[fun ω ↦ (Y i ω - μ i ω) * (Y j ω - μ j ω) | m] =ᵐ[P] 0) :
    (1 / 2) * ∫ ω, (Y i ω - Y j ω) ^ 2 ∂P =
      (1 / 2) * ∫ ω, (μ i ω - μ j ω) ^ 2 ∂P +
        (1 / 2) * (∫ ω, v (μ i ω) ∂P + ∫ ω, v (μ j ω) ∂P) := by
  sorry

/-- 6.2. **The generalized linear geostatistical model**: let `S` be a stationary Gaussian field
on `E`, and, given `S`, let `Yᵢ` have mean `g(α + S(xᵢ))` and variance `v(g(α + S(xᵢ)))`, with
`Yᵢ`, `Yⱼ` conditionally uncorrelated for `i ≠ j`. Then `½E(Yᵢ − Yⱼ)²` is the semivariogram of
`g(α + S)` at `xᵢ − xⱼ` plus the constant `E v(g(α + S(0)))`, which is positive when `v > 0`. -/
theorem half_integral_sq_sub_glgm {S : E → Ω → ℝ} (hSm : ∀ t, Measurable (S t))
    (hS : IsGaussianProcess S P) (hSs : IsSecondOrderStationary S P) {g v : ℝ → ℝ}
    (hg : Measurable g) (hv : Measurable v) (α : ℝ) (hg2 : MemLp (fun ω ↦ g (α + S 0 ω)) 2 P)
    (hvi : Integrable (fun ω ↦ v (g (α + S 0 ω))) P) (x : ι → E) {Y : ι → Ω → ℝ}
    (hY : ∀ i, MemLp (Y i) 2 P) :
    (∀ i, P[Y i | MeasurableSpace.comap (fun ω t ↦ S t ω) inferInstance] =ᵐ[P]
      fun ω ↦ g (α + S (x i) ω)) →
    (∀ i, P[fun ω ↦ (Y i ω - g (α + S (x i) ω)) ^ 2 |
        MeasurableSpace.comap (fun ω t ↦ S t ω) inferInstance] =ᵐ[P]
      fun ω ↦ v (g (α + S (x i) ω))) →
    ∀ i j, i ≠ j →
      P[fun ω ↦ (Y i ω - g (α + S (x i) ω)) * (Y j ω - g (α + S (x j) ω)) |
        MeasurableSpace.comap (fun ω t ↦ S t ω) inferInstance] =ᵐ[P] 0 →
      (1 / 2) * ∫ ω, (Y i ω - Y j ω) ^ 2 ∂P =
          semivariogram (fun t ω ↦ g (α + S t ω)) P (x i - x j) +
            ∫ ω, v (g (α + S 0 ω)) ∂P ∧
        ((∀ y, 0 < v y) → 0 < ∫ ω, v (g (α + S 0 ω)) ∂P) := by
  sorry

end Layer6

/-! ## Layer 7: increasing-domain asymptotics of maximum likelihood -/

section Layer7

open scoped Matrix.Norms.L2Operator

variable {p q : ℕ}

/-- 7.1. **Central limit theorem for Gaussian quadratic forms**: for `𝐘ₙ ∼ N(0, Vₙ)` and
symmetric `Aₙ` with `tr((AₙVₙ)²) > 0` eventually and `‖Vₙ^{1/2}AₙVₙ^{1/2}‖² / tr((AₙVₙ)²) → 0`
(operator norm), the standardized form `(𝐘ₙᵀAₙ𝐘ₙ − tr(AₙVₙ)) / (2 tr((AₙVₙ)²))^{1/2}` converges in
law to `N(0, 1)`. -/
theorem tendstoInDistribution_quadForm_multivariateGaussian {κ : ℕ → Type*}
    [∀ n, Fintype (κ n)] [∀ n, DecidableEq (κ n)] (A V : ∀ n, Matrix (κ n) (κ n) ℝ)
    (hA : ∀ n, (A n).IsHermitian) (hV : ∀ n, (V n).PosDef)
    (hpos : ∀ᶠ n in atTop, 0 < ((A n * V n) ^ 2).trace)
    (hlim : Tendsto (fun n ↦ ‖CFC.sqrt (V n) * A n * CFC.sqrt (V n)‖ ^ 2 /
      ((A n * V n) ^ 2).trace) atTop (𝓝 0)) :
    TendstoInDistribution
      (fun n (y : EuclideanSpace ℝ (κ n)) ↦ (WithLp.ofLp y ⬝ᵥ (A n *ᵥ WithLp.ofLp y) -
        (A n * V n).trace) / Real.sqrt (2 * ((A n * V n) ^ 2).trace)) atTop id
      (fun n ↦ multivariateGaussian 0 (V n)) (gaussianReal 0 1) := by
  sorry

/-- 7.1. The entrywise partial derivative `∂V/∂θᵢ` of a matrix function of `θ ∈ ℝᵖ`. -/
def matrixPartial {κ : Type*} (V : (Fin p → ℝ) → Matrix κ κ ℝ) (i : Fin p) (θ : Fin p → ℝ) :
    Matrix κ κ ℝ :=
  Matrix.of fun a b ↦ fderiv ℝ (fun θ' ↦ V θ' a b) θ (Pi.single i 1)

/-- 7.1. The Gaussian log-likelihood of the parameter `(β, θ)` at the data `y`. -/
def gaussianLogLik {κ : Type*} [Fintype κ] [DecidableEq κ] (X : Matrix κ (Fin q) ℝ)
    (V : (Fin p → ℝ) → Matrix κ κ ℝ) (φ : (Fin q → ℝ) × (Fin p → ℝ))
    (y : EuclideanSpace ℝ κ) : ℝ :=
  Real.log (TauCeti.Probability.multivariateGaussianPDFReal (WithLp.toLp 2 (X *ᵥ φ.1)) (V φ.2) y)

/-- 7.1. The **Fisher information** `diag(𝐗ᵀV⁻¹𝐗, (½ tr(V⁻¹VᵢV⁻¹Vⱼ)))` of the Gaussian model
`N(𝐗β, V(θ))` at `θ`. -/
def gaussianFisherInformation {κ : Type*} [Fintype κ] [DecidableEq κ] (X : Matrix κ (Fin q) ℝ)
    (V : (Fin p → ℝ) → Matrix κ κ ℝ) (θ : Fin p → ℝ) : Matrix (Fin q ⊕ Fin p) (Fin q ⊕ Fin p) ℝ :=
  Matrix.fromBlocks (Xᵀ * (V θ)⁻¹ * X) 0 0 (Matrix.of fun i j ↦
    (1 / 2) * ((V θ)⁻¹ * matrixPartial V i θ * (V θ)⁻¹ * matrixPartial V j θ).trace)

/-- 7.1. The conclusion of the Mardia–Marshall theorem for the models `N(𝐗ₙβ, Vₙ(θ))` at
`(β, θ)`: measurable estimators that are roots of the likelihood equations in `ℝ^q × Θ` with
probability tending to one, are consistent, and satisfy `Bₙ^{1/2}(φ̂ₙ − φ) ⇒ N(0, I)`. -/
def HasConsistentNormalRoots {κ : ℕ → Type*} [∀ n, Fintype (κ n)] [∀ n, DecidableEq (κ n)]
    (X : ∀ n, Matrix (κ n) (Fin q) ℝ) (V : ∀ n, (Fin p → ℝ) → Matrix (κ n) (κ n) ℝ)
    (Θ : Set (Fin p → ℝ)) (β : Fin q → ℝ) (θ : Fin p → ℝ) : Prop :=
  ∃ φ : ∀ n, EuclideanSpace ℝ (κ n) → (Fin q → ℝ) × (Fin p → ℝ), (∀ n, Measurable (φ n)) ∧
    Tendsto (fun n ↦ multivariateGaussian (WithLp.toLp 2 (X n *ᵥ β)) (V n θ)
      {y | ¬ ((φ n y).2 ∈ Θ ∧
        HasFDerivAt (fun ψ ↦ gaussianLogLik (X n) (V n) ψ y)
          (0 : ((Fin q → ℝ) × (Fin p → ℝ)) →L[ℝ] ℝ) (φ n y))}) atTop (𝓝 0) ∧
    TendstoInProbability (fun n ↦ multivariateGaussian (WithLp.toLp 2 (X n *ᵥ β)) (V n θ)) φ
      atTop (β, θ) ∧
    TendstoInDistribution
      (fun n y ↦ WithLp.toLp 2 (CFC.sqrt (gaussianFisherInformation (X n) (V n) θ) *ᵥ
        Sum.elim ((φ n y).1 - β) ((φ n y).2 - θ))) atTop id
      (fun n ↦ multivariateGaussian (WithLp.toLp 2 (X n *ᵥ β)) (V n θ))
      (stdGaussian (EuclideanSpace ℝ (Fin q ⊕ Fin p)))

/-- 7.1. **The Mardia–Marshall theorem**, with the strengthened hypotheses of the README: (i) on a
ball around `θ`, the eigenvalues of `Vₙ` are bounded below by some `m > 0` and the derivatives of
order at most `3` of `Vₙ` are bounded in operator norm, uniformly in `n`; (ii)
`‖Vᵢ(θ)‖_F⁻² = O(n⁻¹)`; (iii) the normalized information `tᵢⱼ/(tᵢᵢtⱼⱼ)^{1/2}` converges to a
nonsingular matrix; (iv) `(𝐗ᵀ𝐗)⁻¹ → 0`. Then the likelihood equations have consistent
asymptotically normal roots. -/
theorem mardia_marshall {κ : ℕ → Type*} [∀ n, Fintype (κ n)] [∀ n, DecidableEq (κ n)]
    (X : ∀ n, Matrix (κ n) (Fin q) ℝ) (V : ∀ n, (Fin p → ℝ) → Matrix (κ n) (κ n) ℝ)
    {Θ : Set (Fin p → ℝ)} (hΘ : IsOpen Θ) (β : Fin q → ℝ) {θ : Fin p → ℝ} (hθ : θ ∈ Θ)
    (hcard : Tendsto (fun n ↦ Fintype.card (κ n)) atTop atTop)
    (hX : ∀ n, Function.Injective (X n).mulVec) (hV : ∀ n, ∀ θ' ∈ Θ, (V n θ').PosDef)
    (hVd : ∀ n, ContDiffOn ℝ 3 (V n) Θ)
    (h₁ : ∃ r > 0, Metric.ball θ r ⊆ Θ ∧ ∃ m > 0, ∃ M, ∀ n, ∀ θ' ∈ Metric.ball θ r,
      (V n θ' - m • (1 : Matrix (κ n) (κ n) ℝ)).PosSemidef ∧
        ∀ k ≤ 3, ‖iteratedFDeriv ℝ k (V n) θ'‖ ≤ M)
    (h₂ : ∀ i,
      (fun n ↦ (((matrixPartial (V n) i θ)ᵀ * matrixPartial (V n) i θ).trace)⁻¹) =O[atTop]
        fun n ↦ (Fintype.card (κ n) : ℝ)⁻¹)
    (h₃ : ∃ A : Matrix (Fin p) (Fin p) ℝ, A.det ≠ 0 ∧ ∀ i j, Tendsto (fun n ↦
      ((V n θ)⁻¹ * matrixPartial (V n) i θ * (V n θ)⁻¹ * matrixPartial (V n) j θ).trace /
        Real.sqrt (((V n θ)⁻¹ * matrixPartial (V n) i θ * (V n θ)⁻¹ *
            matrixPartial (V n) i θ).trace *
          ((V n θ)⁻¹ * matrixPartial (V n) j θ * (V n θ)⁻¹ * matrixPartial (V n) j θ).trace))
        atTop (𝓝 (A i j)))
    (h₄ : ∀ i j, Tendsto (fun n ↦ ((X n)ᵀ * X n)⁻¹ i j) atTop (𝓝 0)) :
    HasConsistentNormalRoots X V Θ β θ := by
  sorry

/-- 7.1. The lattice box `∏ₖ {0, …, Lₖ − 1} ⊆ ℕ^d`. -/
def latticeBox {d : ℕ} (L : Fin d → ℕ) : Finset (Fin d → ℕ) :=
  Fintype.piFinset fun k ↦ Finset.range (L k)

/-- 7.1. **Mardia–Marshall on a lattice**: for a stationary Gaussian field on `ℤ^d`, `d ≥ 1`,
observed on boxes whose side lengths all tend to infinity, with covariance `c(θ', h)` whose
derivatives of order at most `3` in `θ'` are dominated, uniformly on a ball around `θ`, by a
summable function of the lag, and with the eigenvalues of the covariance matrices bounded below
on that ball uniformly in `n`, conditions (iii) and (iv) give consistent asymptotically normal
roots. -/
theorem mardia_marshall_lattice {d : ℕ} (hd : 0 < d) (L : ℕ → Fin d → ℕ)
    (hL : ∀ k, Tendsto (fun n ↦ L n k) atTop atTop)
    (X : ∀ n, Matrix (latticeBox (L n)) (Fin q) ℝ) (c : (Fin p → ℝ) → (Fin d → ℤ) → ℝ)
    {Θ : Set (Fin p → ℝ)} (hΘ : IsOpen Θ) (β : Fin q → ℝ) {θ : Fin p → ℝ} (hθ : θ ∈ Θ)
    (hX : ∀ n, Function.Injective (X n).mulVec)
    (hV : ∀ n, ∀ θ' ∈ Θ, (Matrix.of fun a b : latticeBox (L n) ↦
      c θ' fun k ↦ (a.1 k : ℤ) - b.1 k).PosDef)
    (hc : ∀ h, ContDiffOn ℝ 3 (fun θ' ↦ c θ' h) Θ)
    (h₁ : ∃ r > 0, Metric.ball θ r ⊆ Θ ∧
      (∃ g : (Fin d → ℤ) → ℝ, Summable g ∧ ∀ h, ∀ θ' ∈ Metric.ball θ r, ∀ k ≤ 3,
        ‖iteratedFDeriv ℝ k (fun θ'' ↦ c θ'' h) θ'‖ ≤ g h) ∧
      ∃ m > 0, ∀ n, ∀ θ' ∈ Metric.ball θ r,
        ((Matrix.of fun a b : latticeBox (L n) ↦ c θ' fun k ↦ (a.1 k : ℤ) - b.1 k) -
          m • (1 : Matrix (latticeBox (L n)) (latticeBox (L n)) ℝ)).PosSemidef)
    (h₃ : let V : ∀ n, (Fin p → ℝ) → Matrix (latticeBox (L n)) (latticeBox (L n)) ℝ :=
        fun n θ' ↦ Matrix.of fun a b ↦ c θ' fun k ↦ (a.1 k : ℤ) - b.1 k
      ∃ A : Matrix (Fin p) (Fin p) ℝ, A.det ≠ 0 ∧ ∀ i j, Tendsto (fun n ↦
        ((V n θ)⁻¹ * matrixPartial (V n) i θ * (V n θ)⁻¹ * matrixPartial (V n) j θ).trace /
          Real.sqrt (((V n θ)⁻¹ * matrixPartial (V n) i θ * (V n θ)⁻¹ *
              matrixPartial (V n) i θ).trace *
            ((V n θ)⁻¹ * matrixPartial (V n) j θ * (V n θ)⁻¹ * matrixPartial (V n) j θ).trace))
          atTop (𝓝 (A i j)))
    (h₄ : ∀ i j, Tendsto (fun n ↦ ((X n)ᵀ * X n)⁻¹ i j) atTop (𝓝 0)) :
    HasConsistentNormalRoots X
      (fun n θ' ↦ Matrix.of fun a b : latticeBox (L n) ↦ c θ' fun k ↦ (a.1 k : ℤ) - b.1 k)
      Θ β θ := by
  sorry

end Layer7

end TauCetiRoadmap.SpatialLinearPredictionAndLikelihood
