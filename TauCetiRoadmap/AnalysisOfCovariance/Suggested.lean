import Mathlib
import TauCeti.Probability.Distributions.NoncentralF.Basic
import TauCeti.Probability.Distributions.StudentT.Basic

/-!
# Analysis of covariance: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body.

The headlines are: the projection identity of partitioned least squares
(`starProjection_sup_eq_add`); the dimension of the parallel-lines model and the identifiability
of its slope (`finrank_parallelLinesSpace_and_slope_unique`); its fitted values and residual sum
of squares (`starProjection_parallelLinesSpace`) and its least-squares solutions
(`sum_sq_eq_ancovaRSS_iff`); the adjusted treatment sum of squares and its relation to the
adjusted means (`adjustedTreatmentSS_eq`); the separate-lines model
(`separateLines_finrank_and_rss`); the mean and variance of adjusted contrasts
(`integral_and_variance_adjustedContrast`); the exact `F` laws for treatments
adjusted for the covariate and for the covariate (`hasLaw_noncentralF_adjustedTreatment`,
`hasLaw_noncentralF_covariate`), the Student law of a studentized adjusted contrast
(`hasLaw_studentT_adjustedContrast`), the `F` law of the test of equal slopes
(`hasLaw_noncentralF_equalSlopes`); and, for a Gaussian random covariate, the exact variance of
adjusted contrasts (`variance_adjustedContrast_randomCovariate`) and the unconditional Student law
(`hasLaw_studentT_adjustedContrast_randomCovariate`).

Observations are indexed by a finite type `ι`, groups by a type `G` with decidable equality
(groups may be empty); the observation space is `EuclideanSpace ℝ ι`, and Gaussian errors are
`σ • Z` with `Z` of law `stdGaussian`.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Module
open scoped RealInnerProductSpace NNReal

namespace TauCetiRoadmap.AnalysisOfCovariance

/-! ## Layer 1: the geometry of the parallel-lines model -/

section Partitioned

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]

/-- 1.1: partitioned least squares. For subspaces `A` and `B` of a finite-dimensional real inner
product space, the projection onto `A ⊔ B` is the projection onto `A` plus the projection onto
the image of `B` under the projection onto `Aᗮ`. No independence of `A` and `B` is assumed. -/
theorem starProjection_sup_eq_add (A B : Submodule ℝ F) :
    (A ⊔ B).starProjection =
      A.starProjection + (B.map (Aᗮ.starProjection : F →ₗ[ℝ] F)).starProjection := by
  sorry

end Partitioned

section GroupDefinitions

variable {ι G : Type*} [Fintype ι] [DecidableEq G]

/-- 1.2 (copied verbatim from GaussianLinearModels 4.1): the mean of the observations `y` in group
`j` of the one-way layout `g`. -/
def groupMean (g : ι → G) (y : ι → ℝ) (j : G) : ℝ :=
  (∑ i with g i = j, y i) / (Finset.univ.filter fun i ↦ g i = j).card

/-- 1.2 (copied verbatim from GaussianLinearModels 4.1): the within-group sum of squares
`∑ᵢ (yᵢ - ȳ_{g i})²`. -/
def withinSS (g : ι → G) (y : ι → ℝ) : ℝ :=
  ∑ i, (y i - groupMean g y (g i)) ^ 2

/-- 1.4 (copied verbatim from GaussianLinearModels 4.1): the between-group sum of squares
`∑ᵢ (ȳ_{g i} - ȳ)²`, with `ȳ` the grand mean. -/
def betweenSS (g : ι → G) (y : ι → ℝ) : ℝ :=
  ∑ i, (groupMean g y (g i) - (∑ l, y l) / Fintype.card ι) ^ 2

/-- 1.2: the within-group sum of cross products `E_xy = ∑ᵢ (xᵢ - x̄_{g i}) (yᵢ - ȳ_{g i})`. -/
def withinSP (g : ι → G) (x y : ι → ℝ) : ℝ :=
  ∑ i, (x i - groupMean g x (g i)) * (y i - groupMean g y (g i))

/-- 1.3: the pooled within-group slope `E_xy / E_xx` (it is `0` when `E_xx = 0`). -/
def pooledSlope (g : ι → G) (x y : ι → ℝ) : ℝ :=
  withinSP g x y / withinSS g x

/-- 1.3: the residual sum of squares of the parallel-lines model, `E_yy - E_xy² / E_xx`. -/
def ancovaRSS (g : ι → G) (x y : ι → ℝ) : ℝ :=
  withinSS g y - withinSP g x y ^ 2 / withinSS g x

/-- 1.3: the covariate-adjusted mean of group `j`, `ȳ_j - β̂ (x̄_j - x̄)`, with `x̄` the grand mean
of the covariate. -/
def adjustedMean (g : ι → G) (x y : ι → ℝ) (j : G) : ℝ :=
  groupMean g y j - pooledSlope g x y * (groupMean g x j - (∑ i, x i) / Fintype.card ι)

/-- 1.4: the treatment sum of squares adjusted for the covariate: the residual sum of squares of
the single-line model (the parallel-lines model of the layout with one group) minus that of the
parallel-lines model. -/
def adjustedTreatmentSS (g : ι → G) (x y : ι → ℝ) : ℝ :=
  ancovaRSS (fun _ : ι ↦ ()) x y - ancovaRSS g x y

/-- 2.1: the adjusted contrast `∑ⱼ cⱼ ȳ_j,adj` over the nonempty groups. -/
def adjustedContrast (g : ι → G) (x y : ι → ℝ) (c : G → ℝ) : ℝ :=
  ∑ j ∈ Finset.univ.image g, c j * adjustedMean g x y j

/-- 2.1: the variance factor `∑ⱼ cⱼ² / nⱼ + (∑ⱼ cⱼ (x̄_j - x̄))² / E_xx` of an adjusted contrast,
over the nonempty groups. -/
def contrastVarianceFactor (g : ι → G) (x : ι → ℝ) (c : G → ℝ) : ℝ :=
  (∑ j ∈ Finset.univ.image g, c j ^ 2 / (Finset.univ.filter fun i ↦ g i = j).card) +
    (∑ j ∈ Finset.univ.image g, c j * (groupMean g x j - (∑ i, x i) / Fintype.card ι)) ^ 2 /
      withinSS g x

/-- 1.5: the sum of cross products within the single group `j`,
`∑_{g i = j} (xᵢ - x̄_j) (yᵢ - ȳ_j)`. -/
def groupSP (g : ι → G) (x y : ι → ℝ) (j : G) : ℝ :=
  ∑ i with g i = j, (x i - groupMean g x j) * (y i - groupMean g y j)

/-- 1.5: the nonempty groups in which the covariate is not constant. -/
def spreadGroups (g : ι → G) (x : ι → ℝ) : Finset G :=
  (Finset.univ.image g).filter fun j ↦ 0 < groupSP g x x j

/-- 1.5: the residual sum of squares of the separate-lines model,
`∑ⱼ (E_yy^(j) - E_xy^(j)² / E_xx^(j))` over the nonempty groups. -/
def separateLinesRSS (g : ι → G) (x y : ι → ℝ) : ℝ :=
  ∑ j ∈ Finset.univ.image g, (groupSP g y y j - groupSP g x y j ^ 2 / groupSP g x x j)

/-- 1.2: the parallel-lines space, spanned by the indicators of the groups and the covariate:
the vectors `(a (g i) + b xᵢ)ᵢ`. -/
def parallelLinesSpace (g : ι → G) (x : ι → ℝ) : Submodule ℝ (EuclideanSpace ℝ ι) :=
  Submodule.span ℝ (Set.range fun j : G ↦ WithLp.toLp 2 fun i ↦ if g i = j then (1 : ℝ) else 0) ⊔
    Submodule.span ℝ {WithLp.toLp 2 x}

/-- 1.5: the separate-lines space, spanned by the indicators of the groups and the covariate
restricted to each group: the vectors `(a (g i) + b (g i) xᵢ)ᵢ`. -/
def separateLinesSpace (g : ι → G) (x : ι → ℝ) : Submodule ℝ (EuclideanSpace ℝ ι) :=
  Submodule.span ℝ (Set.range fun j : G ↦ WithLp.toLp 2 fun i ↦ if g i = j then (1 : ℝ) else 0) ⊔
    Submodule.span ℝ (Set.range fun j : G ↦ WithLp.toLp 2 fun i ↦ if g i = j then x i else 0)

end GroupDefinitions

section Geometry

variable {ι G : Type*} [Fintype ι] [DecidableEq G]

/-- 1.2: the parallel-lines space has dimension `k + 1` when the within-group sum of squares of
the covariate is positive and `k` otherwise, `k` the number of nonempty groups; and the slope
`b` of a vector `(a (g i) + b xᵢ)ᵢ` is determined by the vector exactly when that sum of squares
is positive. -/
theorem finrank_parallelLinesSpace_and_slope_unique (g : ι → G) (x : ι → ℝ) :
    finrank ℝ (parallelLinesSpace g x) =
        (Finset.univ.image g).card + (if 0 < withinSS g x then 1 else 0) ∧
      ((∀ (a a' : G → ℝ) (b b' : ℝ), (∀ i, a (g i) + b * x i = a' (g i) + b' * x i) → b = b') ↔
        0 < withinSS g x) := by
  sorry

/-- 1.3: the fitted values of the parallel-lines model are `ȳ_{g i} + β̂ (xᵢ - x̄_{g i})` with the
pooled within-group slope `β̂`, and its residual sum of squares is `E_yy - E_xy² / E_xx`. No
hypothesis on the covariate is needed. -/
theorem starProjection_parallelLinesSpace (g : ι → G) (x y : ι → ℝ) :
    (parallelLinesSpace g x).starProjection (WithLp.toLp 2 y : EuclideanSpace ℝ ι) =
        WithLp.toLp 2
          (fun i ↦ groupMean g y (g i) + pooledSlope g x y * (x i - groupMean g x (g i))) ∧
      ‖(WithLp.toLp 2 y : EuclideanSpace ℝ ι) -
          (parallelLinesSpace g x).starProjection (WithLp.toLp 2 y)‖ ^ 2 = ancovaRSS g x y := by
  sorry

/-- 1.3: if the within-group sum of squares of the covariate is positive, the group intercepts
`a` and the slope `b` minimize `∑ᵢ (yᵢ - a (g i) - b xᵢ)²` exactly when `b` is the pooled
within-group slope and `a j = ȳ_j - β̂ x̄_j` for every nonempty group `j`. -/
theorem sum_sq_eq_ancovaRSS_iff (g : ι → G) {x : ι → ℝ} (hx : 0 < withinSS g x) (y : ι → ℝ)
    (a : G → ℝ) (b : ℝ) :
    ∑ i, (y i - a (g i) - b * x i) ^ 2 = ancovaRSS g x y ↔
      b = pooledSlope g x y ∧
        ∀ j ∈ Finset.univ.image g, a j = groupMean g y j - pooledSlope g x y * groupMean g x j := by
  sorry

/-- 1.4: the adjusted treatment sum of squares is the squared length of the difference of the
fitted values of the parallel-lines and the single-line models; and it equals the between-group
sum of squares of `y - β̂ x` minus `(β̂ - b_T)² T_xx`, with `β̂` the pooled within-group slope,
`b_T` the slope and `T_xx` the total sum of squares of the covariate in the single-line model. -/
theorem adjustedTreatmentSS_eq (g : ι → G) (x y : ι → ℝ) :
    adjustedTreatmentSS g x y =
        ‖(parallelLinesSpace g x).starProjection (WithLp.toLp 2 y : EuclideanSpace ℝ ι) -
          (parallelLinesSpace (fun _ : ι ↦ ()) x).starProjection (WithLp.toLp 2 y)‖ ^ 2 ∧
      adjustedTreatmentSS g x y =
        betweenSS g (fun i ↦ y i - pooledSlope g x y * x i) -
          (pooledSlope g x y - pooledSlope (fun _ : ι ↦ ()) x y) ^ 2 *
            withinSS (fun _ : ι ↦ ()) x := by
  sorry

/-- 1.5: the separate-lines space has dimension `k + q`, `k` the number of nonempty groups and `q`
the number of groups in which the covariate is not constant, and its residual sum of squares is
`∑ⱼ (E_yy^(j) - E_xy^(j)² / E_xx^(j))`. No hypothesis on the covariate is needed. -/
theorem separateLines_finrank_and_rss (g : ι → G) (x y : ι → ℝ) :
    finrank ℝ (separateLinesSpace g x) = (Finset.univ.image g).card + (spreadGroups g x).card ∧
      ‖(WithLp.toLp 2 y : EuclideanSpace ℝ ι) -
          (separateLinesSpace g x).starProjection (WithLp.toLp 2 y)‖ ^ 2 =
        separateLinesRSS g x y := by
  sorry

end Geometry

/-! ## Layer 2: second-order theory -/

section Copied

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
  {Ω : Type*} [MeasurableSpace Ω]

/-- 2.1 (copied verbatim from GaussianLinearModels 2.1): the random vector `ε` is square
integrable, has mean zero, and has covariance operator `S`: `E ⟪u, ε⟫ = 0` and
`E ⟪u, ε⟫ ⟪v, ε⟫ = ⟪u, S v⟫` for all `u`, `v`. White noise of variance `σ²` is the case
`S = σ ^ 2 • LinearMap.id`. -/
structure IsCenteredWithCovariance (ε : Ω → F) (S : F →ₗ[ℝ] F) (P : Measure Ω) : Prop where
  memLp : MemLp ε 2 P
  integral_inner : ∀ u : F, ∫ ω, ⟪u, ε ω⟫ ∂P = 0
  integral_inner_mul_inner : ∀ u v : F, ∫ ω, ⟪u, ε ω⟫ * ⟪v, ε ω⟫ ∂P = ⟪u, S v⟫

end Copied

section SecondOrder

variable {ι G : Type*} [Fintype ι] [DecidableEq G]
  {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {ε : Ω → EuclideanSpace ℝ ι}

/-- 2.1: in the parallel-lines model `Yᵢ = m (g i) + β xᵢ + εᵢ` with white noise of variance
`σ²` and a positive within-group sum of squares of the covariate, the adjusted contrast
`∑ⱼ cⱼ ȳ_j,adj` has mean `∑ⱼ cⱼ (m j + β x̄)` and variance `σ²` times
`∑ⱼ cⱼ² / nⱼ + (∑ⱼ cⱼ (x̄_j - x̄))² / E_xx`, the sums running over the nonempty groups. -/
theorem integral_and_variance_adjustedContrast {σ : ℝ}
    (hε : IsCenteredWithCovariance ε (σ ^ 2 • LinearMap.id) P) (g : ι → G) {x : ι → ℝ}
    (hx : 0 < withinSS g x) (m : G → ℝ) (β : ℝ) (c : G → ℝ) :
    ∫ ω, adjustedContrast g x (fun i ↦ m (g i) + β * x i + ε ω i) c ∂P =
        ∑ j ∈ Finset.univ.image g, c j * (m j + β * ((∑ i, x i) / Fintype.card ι)) ∧
      Var[fun ω ↦ adjustedContrast g x (fun i ↦ m (g i) + β * x i + ε ω i) c; P] =
        σ ^ 2 * contrastVarianceFactor g x c := by
  sorry

end SecondOrder

/-! ## Layer 3: exact Gaussian theory -/

section Gaussian

variable {ι G : Type*} [Fintype ι] [DecidableEq G]
  {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {Z : Ω → EuclideanSpace ℝ ι}

/-- 3.1: the `F` test for treatments adjusted for the covariate. In the parallel-lines model
`Yᵢ = m (g i) + β xᵢ + σ Zᵢ` with `σ ≠ 0`, at least two nonempty groups, more than `k + 1`
observations and a positive within-group sum of squares of the covariate, the ratio of the
adjusted treatment mean square to the residual mean square has the noncentral `F` law with
degrees `k - 1` and `n - k - 1` and noncentrality the adjusted treatment sum of squares of the
mean vector divided by `σ²`. -/
theorem hasLaw_noncentralF_adjustedTreatment (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ ι)) P)
    (g : ι → G) {x : ι → ℝ} (hx : 0 < withinSS g x) (m : G → ℝ) (β : ℝ) {σ : ℝ} (hσ : σ ≠ 0)
    (hk : 2 ≤ (Finset.univ.image g).card)
    (hn : (Finset.univ.image g).card + 1 < Fintype.card ι) :
    HasLaw
      (fun ω ↦ adjustedTreatmentSS g x (fun i ↦ m (g i) + β * x i + σ * Z ω i) /
          ((Finset.univ.image g).card - 1 : ℝ) /
        (ancovaRSS g x (fun i ↦ m (g i) + β * x i + σ * Z ω i) /
          (Fintype.card ι - (Finset.univ.image g).card - 1 : ℝ)))
      (TauCeti.Probability.noncentralFMeasure ((Finset.univ.image g).card - 1 : ℝ)
        (Fintype.card ι - (Finset.univ.image g).card - 1 : ℝ)
        (Real.toNNReal (adjustedTreatmentSS g x (fun i ↦ m (g i) + β * x i) / σ ^ 2))) P := by
  sorry

/-- 3.1: the `F` test for the covariate. Under the hypotheses of the previous theorem without the
condition on the number of groups, `(E_xy² / E_xx) / (RSS / (n - k - 1))` has the noncentral `F`
law with degrees `1` and `n - k - 1` and noncentrality `β² E_xx / σ²`. -/
theorem hasLaw_noncentralF_covariate (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ ι)) P)
    (g : ι → G) {x : ι → ℝ} (hx : 0 < withinSS g x) (m : G → ℝ) (β : ℝ) {σ : ℝ} (hσ : σ ≠ 0)
    (hn : (Finset.univ.image g).card + 1 < Fintype.card ι) :
    HasLaw
      (fun ω ↦ withinSP g x (fun i ↦ m (g i) + β * x i + σ * Z ω i) ^ 2 / withinSS g x /
        (ancovaRSS g x (fun i ↦ m (g i) + β * x i + σ * Z ω i) /
          (Fintype.card ι - (Finset.univ.image g).card - 1 : ℝ)))
      (TauCeti.Probability.noncentralFMeasure 1
        (Fintype.card ι - (Finset.univ.image g).card - 1 : ℝ)
        (Real.toNNReal (β ^ 2 * withinSS g x / σ ^ 2))) P := by
  sorry

/-- 3.2: the studentized adjusted contrast. Under the hypotheses of the covariate `F` test, for
`c` nonzero on some nonempty group, `(∑ⱼ cⱼ ȳ_j,adj - ∑ⱼ cⱼ (m j + β x̄)) / √(s² V_c)`, with
`s² = RSS / (n - k - 1)` and `V_c` the variance factor of 2.1, has Student's law with
`n - k - 1` degrees of freedom. -/
theorem hasLaw_studentT_adjustedContrast (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ ι)) P)
    (g : ι → G) {x : ι → ℝ} (hx : 0 < withinSS g x) (m : G → ℝ) (β : ℝ) {σ : ℝ} (hσ : σ ≠ 0)
    (hn : (Finset.univ.image g).card + 1 < Fintype.card ι) (c : G → ℝ)
    (hc : ∃ j ∈ Finset.univ.image g, c j ≠ 0) :
    HasLaw
      (fun ω ↦ (adjustedContrast g x (fun i ↦ m (g i) + β * x i + σ * Z ω i) c -
          ∑ j ∈ Finset.univ.image g, c j * (m j + β * ((∑ i, x i) / Fintype.card ι))) /
        √(ancovaRSS g x (fun i ↦ m (g i) + β * x i + σ * Z ω i) /
            (Fintype.card ι - (Finset.univ.image g).card - 1 : ℝ) * contrastVarianceFactor g x c))
      (TauCeti.Probability.studentTMeasure
        (Fintype.card ι - (Finset.univ.image g).card - 1 : ℝ)) P := by
  sorry

/-- 3.3: the test of equal slopes. In the separate-lines model
`Yᵢ = m (g i) + b (g i) xᵢ + σ Zᵢ` with `σ ≠ 0`, at least two groups in which the covariate is not
constant (`q` of them) and more than `k + q` observations, the ratio
`((RSS - RSS') / (q - 1)) / (RSS' / (n - k - q))` of the parallel-lines and separate-lines
residual sums of squares has the noncentral `F` law with degrees `q - 1` and `n - k - q` and
noncentrality `(RSS - RSS')` of the mean vector divided by `σ²`. -/
theorem hasLaw_noncentralF_equalSlopes (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ ι)) P)
    (g : ι → G) (x : ι → ℝ) (m b : G → ℝ) {σ : ℝ} (hσ : σ ≠ 0)
    (hq : 2 ≤ (spreadGroups g x).card)
    (hn : (Finset.univ.image g).card + (spreadGroups g x).card < Fintype.card ι) :
    HasLaw
      (fun ω ↦ (ancovaRSS g x (fun i ↦ m (g i) + b (g i) * x i + σ * Z ω i) -
            separateLinesRSS g x (fun i ↦ m (g i) + b (g i) * x i + σ * Z ω i)) /
          ((spreadGroups g x).card - 1 : ℝ) /
        (separateLinesRSS g x (fun i ↦ m (g i) + b (g i) * x i + σ * Z ω i) /
          (Fintype.card ι - (Finset.univ.image g).card - (spreadGroups g x).card : ℝ)))
      (TauCeti.Probability.noncentralFMeasure ((spreadGroups g x).card - 1 : ℝ)
        (Fintype.card ι - (Finset.univ.image g).card - (spreadGroups g x).card : ℝ)
        (Real.toNNReal ((ancovaRSS g x (fun i ↦ m (g i) + b (g i) * x i) -
          separateLinesRSS g x (fun i ↦ m (g i) + b (g i) * x i)) / σ ^ 2))) P := by
  sorry

variable {X : Ω → EuclideanSpace ℝ ι}

/-- 3.4: a Gaussian random covariate. Let `X` and `Z` be independent standard Gaussian vectors,
the covariate `xᵢ = ν + τ Xᵢ` with `τ ≠ 0`, and `Yᵢ = m (g i) + β xᵢ + σ Zᵢ`. For a contrast `c`
(`∑ⱼ cⱼ = 0` over the nonempty groups) and `n > k + 2`, the adjusted contrast has variance
`σ² (∑ⱼ cⱼ² / nⱼ) (n - k - 1) / (n - k - 2)`, and the unadjusted contrast `∑ⱼ cⱼ ȳ_j` has
variance `(σ² + β² τ²) ∑ⱼ cⱼ² / nⱼ`. -/
theorem variance_adjustedContrast_randomCovariate
    (hXZ : HasLaw (fun ω ↦ (X ω, Z ω))
      ((stdGaussian (EuclideanSpace ℝ ι)).prod (stdGaussian (EuclideanSpace ℝ ι))) P)
    (g : ι → G) (m : G → ℝ) (β ν τ σ : ℝ) (hτ : τ ≠ 0)
    (hn : (Finset.univ.image g).card + 2 < Fintype.card ι) (c : G → ℝ)
    (hc : ∑ j ∈ Finset.univ.image g, c j = 0) :
    Var[fun ω ↦ adjustedContrast g (fun i ↦ ν + τ * X ω i)
          (fun i ↦ m (g i) + β * (ν + τ * X ω i) + σ * Z ω i) c; P] =
        σ ^ 2 * (∑ j ∈ Finset.univ.image g, c j ^ 2 / (Finset.univ.filter fun i ↦ g i = j).card) *
          ((Fintype.card ι - (Finset.univ.image g).card - 1 : ℝ) /
            (Fintype.card ι - (Finset.univ.image g).card - 2 : ℝ)) ∧
      Var[fun ω ↦ ∑ j ∈ Finset.univ.image g,
          c j * groupMean g (fun i ↦ m (g i) + β * (ν + τ * X ω i) + σ * Z ω i) j; P] =
        (σ ^ 2 + β ^ 2 * τ ^ 2) *
          ∑ j ∈ Finset.univ.image g, c j ^ 2 / (Finset.univ.filter fun i ↦ g i = j).card := by
  sorry

/-- 3.4: with a Gaussian random covariate as in the previous theorem, `σ ≠ 0`, `n > k + 1` and a
contrast `c` nonzero on some nonempty group, the studentized adjusted contrast of 3.2, centred
at `∑ⱼ cⱼ m j`, has Student's law with `n - k - 1` degrees of freedom unconditionally. -/
theorem hasLaw_studentT_adjustedContrast_randomCovariate
    (hXZ : HasLaw (fun ω ↦ (X ω, Z ω))
      ((stdGaussian (EuclideanSpace ℝ ι)).prod (stdGaussian (EuclideanSpace ℝ ι))) P)
    (g : ι → G) (m : G → ℝ) (β ν τ σ : ℝ) (hτ : τ ≠ 0) (hσ : σ ≠ 0)
    (hn : (Finset.univ.image g).card + 1 < Fintype.card ι) (c : G → ℝ)
    (hc : ∑ j ∈ Finset.univ.image g, c j = 0) (hc' : ∃ j ∈ Finset.univ.image g, c j ≠ 0) :
    HasLaw
      (fun ω ↦ (adjustedContrast g (fun i ↦ ν + τ * X ω i)
            (fun i ↦ m (g i) + β * (ν + τ * X ω i) + σ * Z ω i) c -
          ∑ j ∈ Finset.univ.image g, c j * m j) /
        √(ancovaRSS g (fun i ↦ ν + τ * X ω i)
              (fun i ↦ m (g i) + β * (ν + τ * X ω i) + σ * Z ω i) /
            (Fintype.card ι - (Finset.univ.image g).card - 1 : ℝ) *
          contrastVarianceFactor g (fun i ↦ ν + τ * X ω i) c))
      (TauCeti.Probability.studentTMeasure
        (Fintype.card ι - (Finset.univ.image g).card - 1 : ℝ)) P := by
  sorry

end Gaussian

end TauCetiRoadmap.AnalysisOfCovariance
