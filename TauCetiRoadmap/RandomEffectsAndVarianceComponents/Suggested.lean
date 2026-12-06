import Mathlib
import TauCeti.Probability.Distributions.NoncentralF.Basic
import TauCeti.Probability.Quantile

/-!
# Random effects and variance components: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
targets against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body.

The headlines are: the law of the squared projections of a Gaussian vector whose covariance is
a positive combination of orthogonal projections (`hasLaw_pi_norm_sq_starProjection_div`); the
expected mean squares, exact laws, scaled `F` law, probability of a negative estimate and exact
intervals for the variance ratio and the intraclass correlation in the balanced one-way random
model (`isCenteredWithCovariance_oneWayRandom`, `hasLaw_betweenSS_withinSS_oneWayRandom`,
`hasLaw_fisherSnedecor_oneWayRandom`, `measureReal_varianceRatio_and_icc_mem`); Williams'
conservative interval for a variance component (`le_measureReal_williamsBound`); the exact laws
of the balanced two-way random model and of the two mixed models
(`hasLaw_pi_sumsOfSquares_twoWayRandom`, `hasLaw_pi_sumsOfSquares_twoWayMixed`,
`hasLaw_pi_sumsOfSquares_twoWayMixedRestricted`); and the expectation of the
completely-randomized-design error estimate under random blocks
(`integral_crdVarianceEstimate`).

Observations are indexed by a finite type `ι` and live in `EuclideanSpace ℝ ι`. The random
effects and the errors of a model are the coordinates of one random vector `Z` indexed by a sum
type, of law `stdGaussian` for the exact laws and white noise (`IsCenteredWithCovariance Z id`)
for the second-order statements. The laws are Tau Ceti's `chiSquaredMeasure`,
`noncentralChiSquaredMeasure` and `fisherSnedecorMeasure`, with real degrees of freedom.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Module
open scoped RealInnerProductSpace

namespace TauCetiRoadmap.RandomEffectsAndVarianceComponents

/-! ## Definitions of GaussianLinearModels (copied verbatim from GaussianLinearModels, 2.1) -/

section SecondOrder

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
  {Ω : Type*} [MeasurableSpace Ω]

/-- 2.1: the random vector `ε` is square integrable, has mean zero, and has covariance operator
`S`: `E ⟪u, ε⟫ = 0` and `E ⟪u, ε⟫ ⟪v, ε⟫ = ⟪u, S v⟫` for all `u`, `v`. White noise of variance
`σ²` is the case `S = σ ^ 2 • LinearMap.id`. -/
structure IsCenteredWithCovariance (ε : Ω → F) (S : F →ₗ[ℝ] F) (P : Measure Ω) : Prop where
  memLp : MemLp ε 2 P
  integral_inner : ∀ u : F, ∫ ω, ⟪u, ε ω⟫ ∂P = 0
  integral_inner_mul_inner : ∀ u v : F, ∫ ω, ⟪u, ε ω⟫ * ⟪v, ε ω⟫ ∂P = ⟪u, S v⟫

end SecondOrder

/-! ## Layouts of GaussianLinearModels (copied verbatim from GaussianLinearModels, 4.1) -/

section Layouts

variable {ι G : Type*} [Fintype ι] [DecidableEq G]

/-- 4.1: the mean of the observations `y` in group `j` of the one-way layout `g`. -/
def groupMean (g : ι → G) (y : ι → ℝ) (j : G) : ℝ :=
  (∑ i with g i = j, y i) / (Finset.univ.filter fun i ↦ g i = j).card

/-- 4.1: the within-group sum of squares `∑ᵢ (yᵢ - ȳ_{g i})²`. -/
def withinSS (g : ι → G) (y : ι → ℝ) : ℝ :=
  ∑ i, (y i - groupMean g y (g i)) ^ 2

/-- 4.1: the between-group sum of squares `∑ᵢ (ȳ_{g i} - ȳ)²`, with `ȳ` the grand mean. -/
def betweenSS (g : ι → G) (y : ι → ℝ) : ℝ :=
  ∑ i, (groupMean g y (g i) - (∑ l, y l) / Fintype.card ι) ^ 2

end Layouts

/-! ## Factors of TwoWayAnovaAndBalancedDesigns (copied verbatim from
TwoWayAnovaAndBalancedDesigns, 1.1 and 3.1) -/

section Factors

variable {ι A B : Type*} [Fintype ι]

/-- 1.1: the factor space of `f`: the vectors of `EuclideanSpace ℝ ι` of the form
`i ↦ h (f i)`, that is, constant on each level of `f`. For the constant factor
`fun _ ↦ ()` it is the line of constant vectors. -/
def factorSpace (f : ι → A) : Submodule ℝ (EuclideanSpace ℝ ι) :=
  LinearMap.range
    ((WithLp.linearEquiv 2 ℝ (ι → ℝ)).symm.toLinearMap ∘ₗ LinearMap.funLeft ℝ ℝ f)

end Factors

section Interaction

variable {ι A B : Type*} [Fintype ι] [DecidableEq A] [DecidableEq B]

/-- 3.1: the interaction sum of squares: the between-cell sum of squares minus the
between-level sums of squares of `f` and of `g`. -/
def interactionSS (f : ι → A) (g : ι → B) (y : ι → ℝ) : ℝ :=
  betweenSS (Function.prod f g) y - betweenSS f y - betweenSS g y

end Interaction

/-! ## Layer 1: Gaussian vectors with stratified covariance -/

section Strata

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
  [MeasurableSpace F] [BorelSpace F]
  {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 1.1: the strata lemma. Let `Y` have a Gaussian law `ν` with mean `μ` and covariance
`⟪u, ∑ₗ τₗ P_{W l} v⟫`, for pairwise orthogonal subspaces `W l` and positive weights `τ l`. Then
the scaled squared projections `‖P_{W l} Y‖² / τ l` are independent, and the `l`-th has the
noncentral chi-squared law with `dim W l` degrees of freedom and noncentrality
`‖P_{W l} μ‖² / τ l`. -/
theorem hasLaw_pi_norm_sq_starProjection_div {ν : Measure F} [IsGaussian ν] {Y : Ω → F}
    (hY : HasLaw Y ν P) {μ : F} (hμ : ∫ x, x ∂ν = μ) {L : Type*} [Fintype L]
    (W : L → Submodule ℝ F) (hW : Pairwise fun l l' ↦ W l ⟂ W l') {τ : L → ℝ}
    (hτ : ∀ l, 0 < τ l)
    (hcov : ∀ u v, covarianceBilin ν u v = ∑ l, τ l * ⟪u, (W l).starProjection v⟫) :
    HasLaw (fun ω l ↦ ‖(W l).starProjection (Y ω)‖ ^ 2 / τ l)
      (Measure.pi fun l ↦ TauCeti.Probability.noncentralChiSquaredMeasure (finrank ℝ (W l))
        (Real.toNNReal (‖(W l).starProjection μ‖ ^ 2 / τ l))) P := by
  sorry

end Strata

/-! ## Layer 2: the balanced one-way random model -/

section OneWay

variable {ι A : Type*} [Fintype ι] [Fintype A] [DecidableEq A]

/-- 2.1: the one-way random-effects observation `yᵢ = m + σα z_{f i} + σ eᵢ`, where the
coordinate of `z` at `Sum.inl a` is the effect of the level `a` and the coordinate at
`Sum.inr i` is the error of the observation `i`. -/
def oneWayRandom (f : ι → A) (m σα σ : ℝ) (z : EuclideanSpace ℝ (A ⊕ ι)) :
    EuclideanSpace ℝ ι :=
  WithLp.toLp 2 fun i ↦ m + σα * z (Sum.inl (f i)) + σ * z (Sum.inr i)

/-- 2.1: the mean square between levels, `betweenSS f y / (a - 1)` with `a` the number of
levels. -/
def msBetween (f : ι → A) (y : ι → ℝ) : ℝ :=
  betweenSS f y / ((Fintype.card A : ℝ) - 1)

/-- 2.1: the mean square within levels, `withinSS f y / (N - a)` with `N` the number of
observations and `a` the number of levels. -/
def msWithin (f : ι → A) (y : ι → ℝ) : ℝ :=
  withinSS f y / ((Fintype.card ι : ℝ) - Fintype.card A)

/-- 2.1: the analysis-of-variance estimate `(MSA - MSE) / n` of the variance of the effects,
for levels of size `n`. -/
def varianceComponentEstimate (f : ι → A) (n : ℕ) (y : ι → ℝ) : ℝ :=
  (msBetween f y - msWithin f y) / n

/-- 2.4: the intraclass correlation `σα² / (σα² + σ²)`; it is `0` when `σα = σ = 0`, by the
convention `x / 0 = 0`. -/
def icc (σα σ : ℝ) : ℝ :=
  σα ^ 2 / (σα ^ 2 + σ ^ 2)

/-- 2.4: the end point `((MSA / MSE) / q_u - 1) / n` of the interval for the variance ratio,
with `q_u` the quantile at level `u` of the Fisher–Snedecor law with degrees `a - 1` and
`N - a`. -/
def varianceRatioBound (f : ι → A) (n : ℕ) (u : ℝ) (y : ι → ℝ) : ℝ :=
  (msBetween f y / msWithin f y /
      (TauCeti.Probability.fisherSnedecorMeasure ((Fintype.card A : ℝ) - 1)
        ((Fintype.card ι : ℝ) - Fintype.card A)).quantile u - 1) / n

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 2.1: second-order structure and expected mean squares. Let the levels of `f` all have `n ≥ 1`
observations and let `Z` be white noise of variance `1`. The centred observation has covariance
operator `σ² · id + n σα² · P_V`, with `V` the factor space of `f`; the between-level sum of
squares has mean `(a - 1)(σ² + n σα²)` and the within-level sum of squares has mean
`a (n - 1) σ²`; for `a, n ≥ 2` the analysis-of-variance estimates of `σα²` and `σ²` are
unbiased. -/
theorem isCenteredWithCovariance_oneWayRandom [IsProbabilityMeasure P] [Nonempty A]
    {Z : Ω → EuclideanSpace ℝ (A ⊕ ι)} (hZ : IsCenteredWithCovariance Z LinearMap.id P)
    (f : ι → A) {n : ℕ} (hn : 0 < n) (hf : ∀ a, (Finset.univ.filter fun i ↦ f i = a).card = n)
    (m σα σ : ℝ) :
    IsCenteredWithCovariance (fun ω ↦ oneWayRandom f 0 σα σ (Z ω))
        (σ ^ 2 • LinearMap.id + ((n : ℝ) * σα ^ 2) •
          ((factorSpace f).starProjection :
            EuclideanSpace ℝ ι →ₗ[ℝ] EuclideanSpace ℝ ι)) P ∧
      ∫ ω, betweenSS f (oneWayRandom f m σα σ (Z ω)) ∂P =
        ((Fintype.card A : ℝ) - 1) * (σ ^ 2 + n * σα ^ 2) ∧
      ∫ ω, withinSS f (oneWayRandom f m σα σ (Z ω)) ∂P =
        (Fintype.card A : ℝ) * ((n : ℝ) - 1) * σ ^ 2 ∧
      (2 ≤ Fintype.card A → 2 ≤ n →
        ∫ ω, varianceComponentEstimate f n (oneWayRandom f m σα σ (Z ω)) ∂P = σα ^ 2 ∧
          ∫ ω, msWithin f (oneWayRandom f m σα σ (Z ω)) ∂P = σ ^ 2) := by
  sorry

/-- 2.2: exact laws. Let the levels of `f` all have `n ≥ 1` observations, let `Z` be standard
Gaussian and `σ ≠ 0`. Then `betweenSS / (σ² + n σα²)` and `withinSS / σ²` are independent with
the chi-squared laws of degrees `a - 1` and `N - a`. -/
theorem hasLaw_betweenSS_withinSS_oneWayRandom [Nonempty A] {Z : Ω → EuclideanSpace ℝ (A ⊕ ι)}
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ (A ⊕ ι))) P) (f : ι → A) {n : ℕ}
    (hn : 0 < n) (hf : ∀ a, (Finset.univ.filter fun i ↦ f i = a).card = n) (m σα : ℝ) {σ : ℝ}
    (hσ : σ ≠ 0) :
    HasLaw
      (fun ω ↦ (betweenSS f (oneWayRandom f m σα σ (Z ω)) / (σ ^ 2 + n * σα ^ 2),
        withinSS f (oneWayRandom f m σα σ (Z ω)) / σ ^ 2))
      ((TauCeti.Probability.chiSquaredMeasure ((Fintype.card A : ℝ) - 1)).prod
        (TauCeti.Probability.chiSquaredMeasure ((Fintype.card ι : ℝ) - Fintype.card A))) P := by
  sorry

/-- 2.3: the scaled `F` law and its consequences. Under the hypotheses of 2.2 with `a, n ≥ 2`
and `θ = σα² / σ²`: `(MSA / MSE) / (1 + n θ)` has the Fisher–Snedecor law with degrees `a - 1`
and `N - a`; the analysis-of-variance estimate of `σα²` is negative with probability
`G (1 / (1 + n θ))`, `G` the cumulative distribution function of that law; and the test that
rejects when `MSA / MSE > c` rejects with probability `1 - G (c / (1 + n θ))`. -/
theorem hasLaw_fisherSnedecor_oneWayRandom [Nonempty A] {Z : Ω → EuclideanSpace ℝ (A ⊕ ι)}
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ (A ⊕ ι))) P) (f : ι → A) {n : ℕ}
    (ha : 2 ≤ Fintype.card A) (hn : 2 ≤ n)
    (hf : ∀ a, (Finset.univ.filter fun i ↦ f i = a).card = n) (m σα : ℝ) {σ : ℝ}
    (hσ : σ ≠ 0) :
    HasLaw
        (fun ω ↦ msBetween f (oneWayRandom f m σα σ (Z ω)) /
          msWithin f (oneWayRandom f m σα σ (Z ω)) / (1 + n * (σα ^ 2 / σ ^ 2)))
        (TauCeti.Probability.fisherSnedecorMeasure ((Fintype.card A : ℝ) - 1)
          ((Fintype.card ι : ℝ) - Fintype.card A)) P ∧
      P.real {ω | varianceComponentEstimate f n (oneWayRandom f m σα σ (Z ω)) < 0} =
        cdf (TauCeti.Probability.fisherSnedecorMeasure ((Fintype.card A : ℝ) - 1)
          ((Fintype.card ι : ℝ) - Fintype.card A)) (1 / (1 + n * (σα ^ 2 / σ ^ 2))) ∧
      ∀ c : ℝ, P.real {ω | c < msBetween f (oneWayRandom f m σα σ (Z ω)) /
          msWithin f (oneWayRandom f m σα σ (Z ω))} =
        1 - cdf (TauCeti.Probability.fisherSnedecorMeasure ((Fintype.card A : ℝ) - 1)
          ((Fintype.card ι : ℝ) - Fintype.card A)) (c / (1 + n * (σα ^ 2 / σ ^ 2))) := by
  sorry

/-- 2.4: exact intervals for the variance ratio and the intraclass correlation. Under the
hypotheses of 2.3, for levels `α₁, α₂ > 0` with `α₁ + α₂ < 1`, the interval from
`varianceRatioBound f n (1 - α₂) Y` to `varianceRatioBound f n α₁ Y` covers `σα² / σ²` with
probability exactly `1 - α₁ - α₂`, and the interval with end points `x / (1 + x)` at these two
bounds covers the intraclass correlation with the same probability. -/
theorem measureReal_varianceRatio_and_icc_mem [Nonempty A]
    {Z : Ω → EuclideanSpace ℝ (A ⊕ ι)}
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ (A ⊕ ι))) P) (f : ι → A) {n : ℕ}
    (ha : 2 ≤ Fintype.card A) (hn : 2 ≤ n)
    (hf : ∀ a, (Finset.univ.filter fun i ↦ f i = a).card = n) (m σα : ℝ) {σ : ℝ}
    (hσ : σ ≠ 0) {α₁ α₂ : ℝ} (hα₁ : 0 < α₁) (hα₂ : 0 < α₂) (hα : α₁ + α₂ < 1) :
    P.real {ω | varianceRatioBound f n (1 - α₂) (oneWayRandom f m σα σ (Z ω)) ≤ σα ^ 2 / σ ^ 2 ∧
        σα ^ 2 / σ ^ 2 ≤ varianceRatioBound f n α₁ (oneWayRandom f m σα σ (Z ω))} =
        1 - α₁ - α₂ ∧
      P.real {ω | varianceRatioBound f n (1 - α₂) (oneWayRandom f m σα σ (Z ω)) /
            (1 + varianceRatioBound f n (1 - α₂) (oneWayRandom f m σα σ (Z ω))) ≤ icc σα σ ∧
          icc σα σ ≤ varianceRatioBound f n α₁ (oneWayRandom f m σα σ (Z ω)) /
            (1 + varianceRatioBound f n α₁ (oneWayRandom f m σα σ (Z ω)))} =
        1 - α₁ - α₂ := by
  sorry

end OneWay

/-! ## Layer 3: Williams' interval for a variance component -/

section Williams

/-- 3.1: an end point of Williams' interval,
`s₁ (1 - f_u / F_O) / (k c_v)` with `F_O = (s₁ / ν₁) / (s₂ / ν₂)`, `f_u` the quantile at level
`u` of the Fisher–Snedecor law with degrees `ν₁`, `ν₂` and `c_v` the quantile at level `v` of
the chi-squared law with `ν₁` degrees. -/
def williamsBound (ν₁ ν₂ k u v s₁ s₂ : ℝ) : ℝ :=
  s₁ * (1 - (TauCeti.Probability.fisherSnedecorMeasure ν₁ ν₂).quantile u /
      (s₁ / ν₁ / (s₂ / ν₂))) /
    (k * (TauCeti.Probability.chiSquaredMeasure ν₁).quantile v)

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 3.1: Williams' interval. Let `τ, k > 0`, `η ≥ 0`, and let `S₁ / (τ + k η)` and `S₂ / τ` be
independent chi-squared variables with `ν₁, ν₂ > 0` degrees. For levels `a₁, a₂, b₁, b₂` in
`(0, 1)`, the interval from `williamsBound ν₁ ν₂ k (1 - a₂) (1 - b₂) S₁ S₂` to
`williamsBound ν₁ ν₂ k a₁ b₁ S₁ S₂` covers `η` with probability at least
`1 - (a₁ + a₂ + b₁ + b₂)`. -/
theorem le_measureReal_williamsBound {S₁ S₂ : Ω → ℝ} {ν₁ ν₂ τ k η : ℝ} (hν₁ : 0 < ν₁)
    (hν₂ : 0 < ν₂) (hτ : 0 < τ) (hk : 0 < k) (hη : 0 ≤ η)
    (hS : HasLaw (fun ω ↦ (S₁ ω / (τ + k * η), S₂ ω / τ))
      ((TauCeti.Probability.chiSquaredMeasure ν₁).prod
        (TauCeti.Probability.chiSquaredMeasure ν₂)) P)
    {a₁ a₂ b₁ b₂ : ℝ} (ha₁ : a₁ ∈ Set.Ioo 0 1) (ha₂ : a₂ ∈ Set.Ioo 0 1)
    (hb₁ : b₁ ∈ Set.Ioo 0 1) (hb₂ : b₂ ∈ Set.Ioo 0 1) :
    1 - (a₁ + a₂ + b₁ + b₂) ≤
      P.real {ω | williamsBound ν₁ ν₂ k (1 - a₂) (1 - b₂) (S₁ ω) (S₂ ω) ≤ η ∧
        η ≤ williamsBound ν₁ ν₂ k a₁ b₁ (S₁ ω) (S₂ ω)} := by
  sorry

end Williams

/-! ## Layer 4: balanced two-way random and mixed models -/

section TwoWay

variable {ι A B : Type*} [Fintype ι] [Fintype A] [Fintype B] [DecidableEq A] [DecidableEq B]

/-- 4.1: the two-way random-effects observation
`yᵢ = m + σA z_{f i} + σB z_{g i} + σAB z_{(f i, g i)} + σ eᵢ`, with the effects of the levels of
`f`, of the levels of `g`, of the cells and the errors as the coordinates of `z`. -/
def twoWayRandom (f : ι → A) (g : ι → B) (m σA σB σAB σ : ℝ)
    (z : EuclideanSpace ℝ (A ⊕ B ⊕ A × B ⊕ ι)) : EuclideanSpace ℝ ι :=
  WithLp.toLp 2 fun i ↦ m + σA * z (Sum.inl (f i)) + σB * z (Sum.inr (Sum.inl (g i))) +
    σAB * z (Sum.inr (Sum.inr (Sum.inl (f i, g i)))) + σ * z (Sum.inr (Sum.inr (Sum.inr i)))

/-- 4.2: the mixed observation with fixed effects of `f`, unrestricted:
`yᵢ = μA (f i) + σB z_{g i} + σAB z_{(f i, g i)} + σ eᵢ`. -/
def twoWayMixed (f : ι → A) (g : ι → B) (μA : A → ℝ) (σB σAB σ : ℝ)
    (z : EuclideanSpace ℝ (B ⊕ A × B ⊕ ι)) : EuclideanSpace ℝ ι :=
  WithLp.toLp 2 fun i ↦ μA (f i) + σB * z (Sum.inl (g i)) +
    σAB * z (Sum.inr (Sum.inl (f i, g i))) + σ * z (Sum.inr (Sum.inr i))

/-- 4.3: the mixed observation with fixed effects of `f`, restricted: the interaction effects
`z_{(a, b)} - (1/a) ∑_{a'} z_{(a', b)}` sum to zero over the levels of `f`. -/
def twoWayMixedRestricted (f : ι → A) (g : ι → B) (μA : A → ℝ) (σB σAB σ : ℝ)
    (z : EuclideanSpace ℝ (B ⊕ A × B ⊕ ι)) : EuclideanSpace ℝ ι :=
  WithLp.toLp 2 fun i ↦ μA (f i) + σB * z (Sum.inl (g i)) +
    σAB * (z (Sum.inr (Sum.inl (f i, g i))) -
      (∑ a, z (Sum.inr (Sum.inl (a, g i)))) / Fintype.card A) + σ * z (Sum.inr (Sum.inr i))

variable [Nonempty A] [Nonempty B] {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 4.1: the balanced two-way random model. Let every cell `(a, b)` have `r ≥ 1` observations,
`Z` be standard Gaussian and `σ ≠ 0`. The sums of squares of `f`, of `g`, of the interaction
and within cells, divided by `σ² + r σAB² + b r σA²`, `σ² + r σAB² + a r σB²`, `σ² + r σAB²` and
`σ²`, are independent with the chi-squared laws of degrees `a - 1`, `b - 1`, `(a - 1)(b - 1)` and
`N - a b`. -/
theorem hasLaw_pi_sumsOfSquares_twoWayRandom
    {Z : Ω → EuclideanSpace ℝ (A ⊕ B ⊕ A × B ⊕ ι)}
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ (A ⊕ B ⊕ A × B ⊕ ι))) P) (f : ι → A)
    (g : ι → B) {r : ℕ} (hr : 0 < r)
    (hfg : ∀ a b, (Finset.univ.filter fun i ↦ f i = a ∧ g i = b).card = r)
    (m σA σB σAB : ℝ) {σ : ℝ} (hσ : σ ≠ 0) :
    HasLaw
      (fun ω ↦ (fun (y : EuclideanSpace ℝ ι) (j : Fin 4) ↦
          ![betweenSS f y / (σ ^ 2 + r * σAB ^ 2 + Fintype.card B * r * σA ^ 2),
            betweenSS g y / (σ ^ 2 + r * σAB ^ 2 + Fintype.card A * r * σB ^ 2),
            interactionSS f g y / (σ ^ 2 + r * σAB ^ 2),
            withinSS (Function.prod f g) y / σ ^ 2] j)
        (twoWayRandom f g m σA σB σAB σ (Z ω)))
      (Measure.pi fun j : Fin 4 ↦ TauCeti.Probability.chiSquaredMeasure
        (![(Fintype.card A : ℝ) - 1, (Fintype.card B : ℝ) - 1,
          ((Fintype.card A : ℝ) - 1) * ((Fintype.card B : ℝ) - 1),
          (Fintype.card ι : ℝ) - Fintype.card A * Fintype.card B] j)) P := by
  sorry

/-- 4.2: the balanced mixed model, unrestricted. Let every cell have `r ≥ 1` observations, `Z` be
standard Gaussian and `σ ≠ 0`, and write `μ` for the vector `i ↦ μA (f i)`. The four sums of
squares divided by `σ² + r σAB²`, `σ² + r σAB² + a r σB²`, `σ² + r σAB²` and `σ²` are independent;
the first has the noncentral chi-squared law of degree `a - 1` and noncentrality
`betweenSS f μ / (σ² + r σAB²)`, and the others the chi-squared laws of degrees `b - 1`,
`(a - 1)(b - 1)` and `N - a b`. -/
theorem hasLaw_pi_sumsOfSquares_twoWayMixed {Z : Ω → EuclideanSpace ℝ (B ⊕ A × B ⊕ ι)}
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ (B ⊕ A × B ⊕ ι))) P) (f : ι → A)
    (g : ι → B) {r : ℕ} (hr : 0 < r)
    (hfg : ∀ a b, (Finset.univ.filter fun i ↦ f i = a ∧ g i = b).card = r)
    (μA : A → ℝ) (σB σAB : ℝ) {σ : ℝ} (hσ : σ ≠ 0) :
    HasLaw
      (fun ω ↦ (fun (y : EuclideanSpace ℝ ι) (j : Fin 4) ↦
          ![betweenSS f y / (σ ^ 2 + r * σAB ^ 2),
            betweenSS g y / (σ ^ 2 + r * σAB ^ 2 + Fintype.card A * r * σB ^ 2),
            interactionSS f g y / (σ ^ 2 + r * σAB ^ 2),
            withinSS (Function.prod f g) y / σ ^ 2] j)
        (twoWayMixed f g μA σB σAB σ (Z ω)))
      (Measure.pi fun j : Fin 4 ↦ TauCeti.Probability.noncentralChiSquaredMeasure
        (![(Fintype.card A : ℝ) - 1, (Fintype.card B : ℝ) - 1,
          ((Fintype.card A : ℝ) - 1) * ((Fintype.card B : ℝ) - 1),
          (Fintype.card ι : ℝ) - Fintype.card A * Fintype.card B] j)
        (![Real.toNNReal (betweenSS f (fun i ↦ μA (f i)) / (σ ^ 2 + r * σAB ^ 2)), 0, 0, 0] j))
      P := by
  sorry

/-- 4.3: the balanced mixed model, restricted. Under the hypotheses of 4.2 for the restricted
observation, the four sums of squares divided by `σ² + r σAB²`, `σ² + a r σB²`, `σ² + r σAB²`
and `σ²` are independent, with the laws of 4.2: noncentral for the first with noncentrality
`betweenSS f μ / (σ² + r σAB²)`, central for the others. -/
theorem hasLaw_pi_sumsOfSquares_twoWayMixedRestricted
    {Z : Ω → EuclideanSpace ℝ (B ⊕ A × B ⊕ ι)}
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ (B ⊕ A × B ⊕ ι))) P) (f : ι → A)
    (g : ι → B) {r : ℕ} (hr : 0 < r)
    (hfg : ∀ a b, (Finset.univ.filter fun i ↦ f i = a ∧ g i = b).card = r)
    (μA : A → ℝ) (σB σAB : ℝ) {σ : ℝ} (hσ : σ ≠ 0) :
    HasLaw
      (fun ω ↦ (fun (y : EuclideanSpace ℝ ι) (j : Fin 4) ↦
          ![betweenSS f y / (σ ^ 2 + r * σAB ^ 2),
            betweenSS g y / (σ ^ 2 + Fintype.card A * r * σB ^ 2),
            interactionSS f g y / (σ ^ 2 + r * σAB ^ 2),
            withinSS (Function.prod f g) y / σ ^ 2] j)
        (twoWayMixedRestricted f g μA σB σAB σ (Z ω)))
      (Measure.pi fun j : Fin 4 ↦ TauCeti.Probability.noncentralChiSquaredMeasure
        (![(Fintype.card A : ℝ) - 1, (Fintype.card B : ℝ) - 1,
          ((Fintype.card A : ℝ) - 1) * ((Fintype.card B : ℝ) - 1),
          (Fintype.card ι : ℝ) - Fintype.card A * Fintype.card B] j)
        (![Real.toNNReal (betweenSS f (fun i ↦ μA (f i)) / (σ ^ 2 + r * σAB ^ 2)), 0, 0, 0] j))
      P := by
  sorry

end TwoWay

/-! ## Layer 5: random blocks and the completely randomized design -/

section Blocks

variable {ι T R : Type*} [Fintype ι] [Fintype T] [Fintype R] [DecidableEq T] [DecidableEq R]

/-- 5.1: the complete-block observation with random blocks,
`yᵢ = μ (trt i) + σb z_{blk i} + σ eᵢ`. -/
def randomBlocks (trt : ι → T) (blk : ι → R) (μ : T → ℝ) (σb σ : ℝ)
    (z : EuclideanSpace ℝ (R ⊕ ι)) : EuclideanSpace ℝ ι :=
  WithLp.toLp 2 fun i ↦ μ (trt i) + σb * z (Sum.inl (blk i)) + σ * z (Sum.inr i)

/-- 5.1: the estimate of the error variance of a completely randomized design from a complete
block design with `g` treatments and `r` blocks,
`((r - 1) MS_Blocks + ((g - 1) + (r - 1)(g - 1)) MSE) / (g r - 1)`, with
`MS_Blocks = betweenSS blk y / (r - 1)` and `MSE = interactionSS trt blk y / ((g - 1)(r - 1))`. -/
def crdVarianceEstimate (trt : ι → T) (blk : ι → R) (y : ι → ℝ) : ℝ :=
  (((Fintype.card R : ℝ) - 1) * (betweenSS blk y / ((Fintype.card R : ℝ) - 1)) +
      (((Fintype.card T : ℝ) - 1) + ((Fintype.card R : ℝ) - 1) * ((Fintype.card T : ℝ) - 1)) *
        (interactionSS trt blk y / (((Fintype.card T : ℝ) - 1) * ((Fintype.card R : ℝ) - 1)))) /
    ((Fintype.card T : ℝ) * Fintype.card R - 1)

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 5.1: the relative-efficiency identity. In a complete block design (each treatment once in
each block) with `r ≥ 2` blocks, fixed treatment effects and white noise `Z` of variance `1`,
the estimate `crdVarianceEstimate` has mean `σ² + σb² g (r - 1) / (g r - 1)`, and so has the
sum of squared deviations of the block-plus-error terms `σb z_{blk i} + σ eᵢ` from their mean,
divided by `g r - 1`. -/
theorem integral_crdVarianceEstimate [IsProbabilityMeasure P] [Nonempty T]
    {Z : Ω → EuclideanSpace ℝ (R ⊕ ι)} (hZ : IsCenteredWithCovariance Z LinearMap.id P)
    (trt : ι → T) (blk : ι → R)
    (hcomplete : ∀ t b, (Finset.univ.filter fun i ↦ trt i = t ∧ blk i = b).card = 1)
    (hR : 2 ≤ Fintype.card R) (μ : T → ℝ) (σb σ : ℝ) :
    ∫ ω, crdVarianceEstimate trt blk (randomBlocks trt blk μ σb σ (Z ω)) ∂P =
        σ ^ 2 + σb ^ 2 * Fintype.card T * ((Fintype.card R : ℝ) - 1) /
          ((Fintype.card T : ℝ) * Fintype.card R - 1) ∧
      ∫ ω, (∑ i, (randomBlocks trt blk 0 σb σ (Z ω) i -
          (∑ l, randomBlocks trt blk 0 σb σ (Z ω) l) / Fintype.card ι) ^ 2) /
          ((Fintype.card T : ℝ) * Fintype.card R - 1) ∂P =
        σ ^ 2 + σb ^ 2 * Fintype.card T * ((Fintype.card R : ℝ) - 1) /
          ((Fintype.card T : ℝ) * Fintype.card R - 1) := by
  sorry

end Blocks

end TauCetiRoadmap.RandomEffectsAndVarianceComponents
