import Mathlib
import TauCeti.Probability.Distributions.NoncentralF.Basic

/-!
# Two-way analysis of variance and balanced designs: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
targets against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body.

The headlines are: the orthogonality criterion for two factors (proportional frequencies,
`effectSpace_isOrtho_iff`); the additive decomposition for pairwise proportional factors and its
exact `F` laws (`hasLaw_noncentralF_additive`); the two-way layout with interaction and its
exact `F` laws (`hasLaw_noncentralF_interaction`, `hasLaw_noncentralF_mainEffect`); the exact
law of Tukey's one-degree-of-freedom statistic for nonadditivity (`hasLaw_fisherSnedecor_tukey`);
and the exact `F` laws of Latin and Graeco-Latin squares and of sets of mutually orthogonal Latin
squares (`hasLaw_noncentralF_latinSquares`).

Observations are indexed by a finite type `ι` and live in `EuclideanSpace ℝ ι`; a factor is a
map `f : ι → A` to a type of levels with decidable equality. Gaussian observations are
`Yᵢ = μᵢ + σ Zᵢ` with `Z` of law `stdGaussian (EuclideanSpace ℝ ι)` and `σ ≠ 0`. The laws are
Tau Ceti's `noncentralChiSquaredMeasure`, `noncentralFMeasure` and `fisherSnedecorMeasure`, with
real degrees of freedom.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Module
open scoped RealInnerProductSpace

namespace TauCetiRoadmap.TwoWayAnovaAndBalancedDesigns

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

/-! ## Layer 1: factors, orthogonality and the additive decomposition -/

section Factors

variable {ι A B : Type*} [Fintype ι]

/-- 1.1: the factor space of `f`: the vectors of `EuclideanSpace ℝ ι` of the form
`i ↦ h (f i)`, that is, constant on each level of `f`. For the constant factor
`fun _ ↦ ()` it is the line of constant vectors. -/
def factorSpace (f : ι → A) : Submodule ℝ (EuclideanSpace ℝ ι) :=
  LinearMap.range
    ((WithLp.linearEquiv 2 ℝ (ι → ℝ)).symm.toLinearMap ∘ₗ LinearMap.funLeft ℝ ℝ f)

/-- 1.1: the effect space of `f`: the vectors of the factor space of `f` with sum zero, that is,
orthogonal to the constant vectors. -/
def effectSpace (f : ι → A) : Submodule ℝ (EuclideanSpace ℝ ι) :=
  factorSpace f ⊓ (factorSpace fun _ : ι ↦ ())ᗮ

/-- 1.1: the factors `f` and `g` have proportional frequencies: for all levels `a`, `b`, the
number `n_{ab}` of observations with `f i = a` and `g i = b` satisfies
`n_{ab} · n = n_a · n_b`, where `n_a`, `n_b` are the level counts and `n` the number of
observations. -/
def IsProportional [DecidableEq A] [DecidableEq B] (f : ι → A) (g : ι → B) : Prop :=
  ∀ a b, (Finset.univ.filter fun i ↦ f i = a ∧ g i = b).card * Fintype.card ι =
    (Finset.univ.filter fun i ↦ f i = a).card * (Finset.univ.filter fun i ↦ g i = b).card

/-- 1.1: orthogonality of factors. The effect spaces of two factors are orthogonal if and only if
the factors have proportional frequencies. -/
theorem effectSpace_isOrtho_iff [DecidableEq A] [DecidableEq B] (f : ι → A) (g : ι → B) :
    effectSpace f ⟂ effectSpace g ↔ IsProportional f g := by
  sorry

variable {K : Type*} [Fintype K] {C : K → Type*} [∀ k, DecidableEq (C k)]

/-- 1.2: the additive space of a family of factors: the sum of the line of constant vectors and
the factor spaces of the factors. -/
def additiveSpace (f : ∀ k, ι → C k) : Submodule ℝ (EuclideanSpace ℝ ι) :=
  factorSpace (fun _ : ι ↦ ()) ⊔ ⨆ k, factorSpace (f k)

/-- 1.3: the residual sum of squares of the additive fit
`ȳ + ∑ₖ (ȳ_{f k i} - ȳ)` to `y`. -/
def residualSS (f : ∀ k, ι → C k) (y : ι → ℝ) : ℝ :=
  ∑ i, (y i - (∑ l, y l) / Fintype.card ι -
    ∑ k, (groupMean (f k) y (f k i) - (∑ l, y l) / Fintype.card ι)) ^ 2

/-- 1.2: the additive decomposition. For a nonempty set of observations and pairwise
proportional factors, the projection onto the additive space is the additive fit
`ȳ + ∑ₖ (ȳ_{f k i} - ȳ)`, and the additive space has dimension `1 + ∑ₖ (mₖ - 1)`, with `mₖ` the
number of levels of `f k` that occur. -/
theorem additiveSpace_starProjection_apply_and_finrank [Nonempty ι] (f : ∀ k, ι → C k)
    (hf : Pairwise fun k l ↦ IsProportional (f k) (f l)) :
    (∀ (y : EuclideanSpace ℝ ι) (i : ι), (additiveSpace f).starProjection y i =
      (∑ l, y l) / Fintype.card ι +
        ∑ k, (groupMean (f k) y (f k i) - (∑ l, y l) / Fintype.card ι)) ∧
    finrank ℝ (additiveSpace f) = 1 + ∑ k, ((Finset.univ.image (f k)).card - 1) := by
  sorry

/-- 1.3: the sums of squares of the additive layout. For pairwise proportional factors, the
squared distance from `y` to the additive space is `residualSS f y`, and the total sum of squares
is the sum of the between-level sums of squares of the factors and of `residualSS f y`. -/
theorem norm_sq_sub_starProjection_additiveSpace (f : ∀ k, ι → C k)
    (hf : Pairwise fun k l ↦ IsProportional (f k) (f l)) (y : EuclideanSpace ℝ ι) :
    ‖y - (additiveSpace f).starProjection y‖ ^ 2 = residualSS f y ∧
      ∑ i, (y i - (∑ l, y l) / Fintype.card ι) ^ 2 =
        ∑ k, betweenSS (f k) y + residualSS f y := by
  sorry

end Factors

/-! ## Layer 2: exact laws in the additive layout -/

section AdditiveLaws

variable {ι K : Type*} [Fintype ι] [Fintype K] {C : K → Type*}
  [∀ k, DecidableEq (C k)]
  {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {Z : Ω → EuclideanSpace ℝ ι}

/-- 2.1: independent sums of squares. In the Gaussian additive model
`μᵢ = m + ∑ₖ αₖ (f k i)` with pairwise proportional factors, the scaled sums of squares
`betweenSS (f k) Y / σ²` and `residualSS f Y / σ²` (the latter at the index `none`) are
independent, with the noncentral chi-squared laws of degrees `mₖ - 1` and
`ν = n - 1 - ∑ₖ (mₖ - 1)` and noncentralities `betweenSS (f k) μ / σ²` and `0`. -/
theorem hasLaw_pi_sumsOfSquares_additive [Nonempty ι]
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ ι)) P) (f : ∀ k, ι → C k)
    (hf : Pairwise fun k l ↦ IsProportional (f k) (f l)) {μ : ι → ℝ} (m : ℝ)
    (α : ∀ k, C k → ℝ) (hμ : ∀ i, μ i = m + ∑ k, α k (f k i)) {σ : ℝ} (hσ : σ ≠ 0) :
    HasLaw
      (fun ω (j : Option K) ↦
        j.elim (residualSS f fun i ↦ μ i + σ * Z ω i)
          (fun k ↦ betweenSS (f k) fun i ↦ μ i + σ * Z ω i) / σ ^ 2)
      (Measure.pi fun j : Option K ↦ TauCeti.Probability.noncentralChiSquaredMeasure
        (j.elim ((Fintype.card ι : ℝ) - 1 -
            ∑ k, ((Finset.univ.image (f k)).card - 1 : ℝ))
          (fun k ↦ ((Finset.univ.image (f k)).card - 1 : ℝ)))
        (j.elim 0 (fun k ↦ Real.toNNReal (betweenSS (f k) μ / σ ^ 2)))) P := by
  sorry

/-- 2.2: the `F` test of one factor in the additive layout. Under the hypotheses of 2.1, if the
factor `f k` has at least two levels that occur and `ν ≥ 1`, then
`(betweenSS (f k) Y / (mₖ - 1)) / (residualSS f Y / ν)` has the noncentral `F` law with degrees
`mₖ - 1` and `ν` and noncentrality `betweenSS (f k) μ / σ²`. -/
theorem hasLaw_noncentralF_additive
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ ι)) P) (f : ∀ k, ι → C k)
    (hf : Pairwise fun k l ↦ IsProportional (f k) (f l)) {μ : ι → ℝ} (m : ℝ)
    (α : ∀ k, C k → ℝ) (hμ : ∀ i, μ i = m + ∑ k, α k (f k i)) {σ : ℝ} (hσ : σ ≠ 0) (k : K)
    (hk : 2 ≤ (Finset.univ.image (f k)).card)
    (hν : 1 ≤ (Fintype.card ι : ℝ) - 1 - ∑ l, ((Finset.univ.image (f l)).card - 1 : ℝ)) :
    HasLaw
      (fun ω ↦ betweenSS (f k) (fun i ↦ μ i + σ * Z ω i) /
          ((Finset.univ.image (f k)).card - 1 : ℝ) /
        (residualSS f (fun i ↦ μ i + σ * Z ω i) /
          ((Fintype.card ι : ℝ) - 1 - ∑ l, ((Finset.univ.image (f l)).card - 1 : ℝ))))
      (TauCeti.Probability.noncentralFMeasure ((Finset.univ.image (f k)).card - 1 : ℝ)
        ((Fintype.card ι : ℝ) - 1 - ∑ l, ((Finset.univ.image (f l)).card - 1 : ℝ))
        (Real.toNNReal (betweenSS (f k) μ / σ ^ 2))) P := by
  sorry

end AdditiveLaws

/-! ## Layer 3: the two-way layout with interaction -/

section Interaction

variable {ι A B : Type*} [Fintype ι] [DecidableEq A] [DecidableEq B]

/-- 3.1: the interaction space of `f` and `g`: the vectors that are constant on each cell
`(f i, g i)` and orthogonal to the factor spaces of `f` and of `g`. -/
def interactionSpace (f : ι → A) (g : ι → B) : Submodule ℝ (EuclideanSpace ℝ ι) :=
  factorSpace (Function.prod f g) ⊓ (factorSpace f ⊔ factorSpace g)ᗮ

/-- 3.1: the interaction sum of squares: the between-cell sum of squares minus the
between-level sums of squares of `f` and of `g`. -/
def interactionSS (f : ι → A) (g : ι → B) (y : ι → ℝ) : ℝ :=
  betweenSS (Function.prod f g) y - betweenSS f y - betweenSS g y

/-- 3.1: the interaction decomposition. For a nonempty set of observations and factors `f`, `g`
with proportional frequencies, with `a` and `b` levels that occur, the interaction space has
dimension `(a - 1)(b - 1)`, the squared length of the projection of `y` onto it is
`interactionSS f g y`, and `interactionSS f g y = ∑ᵢ (ȳ_{(f i, g i)} - ȳ_{f i} - ȳ_{g i} + ȳ)²`. -/
theorem interactionSpace_finrank_and_norm_sq [Nonempty ι] (f : ι → A) (g : ι → B)
    (hfg : IsProportional f g) :
    finrank ℝ (interactionSpace f g) =
        ((Finset.univ.image f).card - 1) * ((Finset.univ.image g).card - 1) ∧
      ∀ y : EuclideanSpace ℝ ι,
        ‖(interactionSpace f g).starProjection y‖ ^ 2 = interactionSS f g y ∧
        interactionSS f g y = ∑ i, (groupMean (Function.prod f g) y (f i, g i) -
          groupMean f y (f i) - groupMean g y (g i) + (∑ l, y l) / Fintype.card ι) ^ 2 := by
  sorry

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {Z : Ω → EuclideanSpace ℝ ι}

/-- 3.2: independent sums of squares in the two-way layout. For `Yᵢ = m (f i, g i) + σ Zᵢ`
with `σ ≠ 0` and proportional frequencies, the four sums of squares of the rows, the columns,
the interaction and the error, divided by `σ²`, are independent, with the noncentral
chi-squared laws of degrees `a - 1`, `b - 1`, `(a - 1)(b - 1)` and `n - ab` and noncentralities
`betweenSS f μ / σ²`, `betweenSS g μ / σ²`, `interactionSS f g μ / σ²` and `0`. -/
theorem hasLaw_pi_sumsOfSquares_interaction [Nonempty ι]
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ ι)) P) (f : ι → A) (g : ι → B)
    (hfg : IsProportional f g) (m : A × B → ℝ) {σ : ℝ} (hσ : σ ≠ 0) :
    HasLaw
      (fun ω ↦ (fun (y : ι → ℝ) (j : Fin 4) ↦ ![betweenSS f y, betweenSS g y,
          interactionSS f g y, withinSS (Function.prod f g) y] j / σ ^ 2)
        fun i ↦ m (f i, g i) + σ * Z ω i)
      (Measure.pi fun j : Fin 4 ↦ TauCeti.Probability.noncentralChiSquaredMeasure
        (![((Finset.univ.image f).card - 1 : ℝ), ((Finset.univ.image g).card - 1 : ℝ),
          ((Finset.univ.image f).card - 1 : ℝ) * ((Finset.univ.image g).card - 1 : ℝ),
          (Fintype.card ι : ℝ) - (Finset.univ.image f).card * (Finset.univ.image g).card] j)
        (![Real.toNNReal (betweenSS f (fun i ↦ m (f i, g i)) / σ ^ 2),
          Real.toNNReal (betweenSS g (fun i ↦ m (f i, g i)) / σ ^ 2),
          Real.toNNReal (interactionSS f g (fun i ↦ m (f i, g i)) / σ ^ 2), 0] j)) P := by
  sorry

/-- 3.3: the `F` test of interaction. Under the hypotheses of 3.2, with `a, b ≥ 2` levels that
occur and `n > ab` observations, `(interactionSS f g Y / ((a - 1)(b - 1))) /
(withinSS Y / (n - ab))`, with `withinSS` over the cells, has the noncentral `F` law with degrees
`(a - 1)(b - 1)` and `n - ab` and noncentrality `interactionSS f g μ / σ²`. -/
theorem hasLaw_noncentralF_interaction
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ ι)) P) (f : ι → A) (g : ι → B)
    (hfg : IsProportional f g) (m : A × B → ℝ) {σ : ℝ} (hσ : σ ≠ 0)
    (ha : 2 ≤ (Finset.univ.image f).card) (hb : 2 ≤ (Finset.univ.image g).card)
    (hn : (Finset.univ.image f).card * (Finset.univ.image g).card < Fintype.card ι) :
    HasLaw
      (fun ω ↦ interactionSS f g (fun i ↦ m (f i, g i) + σ * Z ω i) /
          (((Finset.univ.image f).card - 1 : ℝ) * ((Finset.univ.image g).card - 1 : ℝ)) /
        (withinSS (Function.prod f g) (fun i ↦ m (f i, g i) + σ * Z ω i) /
          ((Fintype.card ι : ℝ) - (Finset.univ.image f).card * (Finset.univ.image g).card)))
      (TauCeti.Probability.noncentralFMeasure
        (((Finset.univ.image f).card - 1 : ℝ) * ((Finset.univ.image g).card - 1 : ℝ))
        ((Fintype.card ι : ℝ) - (Finset.univ.image f).card * (Finset.univ.image g).card)
        (Real.toNNReal (interactionSS f g (fun i ↦ m (f i, g i)) / σ ^ 2))) P := by
  sorry

/-- 3.4: the `F` test of a main effect in the presence of interaction. Under the hypotheses of
3.2, with `a ≥ 2` levels of `f` that occur and `n > ab` observations,
`(betweenSS f Y / (a - 1)) / (withinSS Y / (n - ab))` has the noncentral `F` law with degrees
`a - 1` and `n - ab` and noncentrality `betweenSS f μ / σ²`. -/
theorem hasLaw_noncentralF_mainEffect
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ ι)) P) (f : ι → A) (g : ι → B)
    (hfg : IsProportional f g) (m : A × B → ℝ) {σ : ℝ} (hσ : σ ≠ 0)
    (ha : 2 ≤ (Finset.univ.image f).card)
    (hn : (Finset.univ.image f).card * (Finset.univ.image g).card < Fintype.card ι) :
    HasLaw
      (fun ω ↦ betweenSS f (fun i ↦ m (f i, g i) + σ * Z ω i) /
          ((Finset.univ.image f).card - 1 : ℝ) /
        (withinSS (Function.prod f g) (fun i ↦ m (f i, g i) + σ * Z ω i) /
          ((Fintype.card ι : ℝ) - (Finset.univ.image f).card * (Finset.univ.image g).card)))
      (TauCeti.Probability.noncentralFMeasure ((Finset.univ.image f).card - 1 : ℝ)
        ((Fintype.card ι : ℝ) - (Finset.univ.image f).card * (Finset.univ.image g).card)
        (Real.toNNReal (betweenSS f (fun i ↦ m (f i, g i)) / σ ^ 2))) P := by
  sorry

end Interaction

/-! ## Layer 4: Tukey's one degree of freedom for nonadditivity -/

section Tukey

variable {ι A B : Type*} [Fintype ι] [DecidableEq A] [DecidableEq B]

/-- 4.1: Tukey's sum of squares for nonadditivity,
`(∑ᵢ âᵢ b̂ᵢ yᵢ)² / ∑ᵢ (âᵢ b̂ᵢ)²` with `âᵢ = ȳ_{f i} - ȳ` and `b̂ᵢ = ȳ_{g i} - ȳ`; it is `0` when the
denominator vanishes. -/
def tukeySS (f : ι → A) (g : ι → B) (y : ι → ℝ) : ℝ :=
  (∑ i, (groupMean f y (f i) - (∑ l, y l) / Fintype.card ι) *
      (groupMean g y (g i) - (∑ l, y l) / Fintype.card ι) * y i) ^ 2 /
    ∑ i, ((groupMean f y (f i) - (∑ l, y l) / Fintype.card ι) *
      (groupMean g y (g i) - (∑ l, y l) / Fintype.card ι)) ^ 2

/-- 4.1: Tukey's sum of squares is the regression sum of squares of the squared fitted values.
For factors with proportional frequencies, with `L` the additive space of `f` and `g` and `q` the
vector of squared fitted values `(P_L y)ᵢ²`, adding `q` to the additive model reduces the
residual sum of squares by exactly `tukeySS f g y`. -/
theorem norm_sq_starProjection_sup_span_sub (f : ι → A) (g : ι → B) (hfg : IsProportional f g)
    (y : EuclideanSpace ℝ ι) :
    ‖(factorSpace (fun _ : ι ↦ ()) ⊔ factorSpace f ⊔ factorSpace g ⊔
        Submodule.span ℝ {WithLp.toLp 2 fun i ↦
          ((factorSpace (fun _ : ι ↦ ()) ⊔ factorSpace f ⊔ factorSpace g).starProjection y i) ^ 2}
        ).starProjection y‖ ^ 2 -
      ‖(factorSpace (fun _ : ι ↦ ()) ⊔ factorSpace f ⊔ factorSpace g).starProjection y‖ ^ 2 =
      tukeySS f g y := by
  sorry

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {Z : Ω → EuclideanSpace ℝ ι}

/-- 4.2: Tukey's test is exact. Let `f`, `g` have proportional frequencies, with `a, b ≥ 2`
levels that occur, and let `ν = n - a - b + 1 ≥ 2`. In the additive Gaussian model
`Yᵢ = m + α (f i) + β (g i) + σ Zᵢ` with `σ ≠ 0`, the statistic
`tukeySS f g Y / ((R - tukeySS f g Y) / (ν - 1))`, with `R = ∑ᵢ (Yᵢ - Ȳ_{f i} - Ȳ_{g i} + Ȳ)²`,
has the Fisher–Snedecor law with degrees `1` and `ν - 1`, whatever `m`, `α`, `β` and `σ`. -/
theorem hasLaw_fisherSnedecor_tukey (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ ι)) P)
    (f : ι → A) (g : ι → B) (hfg : IsProportional f g) (m : ℝ) (α : A → ℝ) (β : B → ℝ)
    {σ : ℝ} (hσ : σ ≠ 0) (ha : 2 ≤ (Finset.univ.image f).card)
    (hb : 2 ≤ (Finset.univ.image g).card)
    (hν : 2 ≤ (Fintype.card ι : ℝ) - (Finset.univ.image f).card - (Finset.univ.image g).card + 1) :
    HasLaw
      (fun ω ↦ (fun y : ι → ℝ ↦ tukeySS f g y /
          ((∑ i, (y i - groupMean f y (f i) - groupMean g y (g i) +
              (∑ l, y l) / Fintype.card ι) ^ 2 - tukeySS f g y) /
            ((Fintype.card ι : ℝ) - (Finset.univ.image f).card -
              (Finset.univ.image g).card)))
        fun i ↦ m + α (f i) + β (g i) + σ * Z ω i)
      (TauCeti.Probability.fisherSnedecorMeasure 1
        ((Fintype.card ι : ℝ) - (Finset.univ.image f).card - (Finset.univ.image g).card)) P := by
  sorry

end Tukey

/-! ## Layer 5: Latin squares and mutually orthogonal Latin squares -/

section LatinSquares

variable {R C T T' : Type*}

/-- 5.1: `L : R × C → T` is a Latin square: every row `c ↦ L (r, c)` and every column
`r ↦ L (r, c)` is a bijection onto the symbols `T`. -/
def IsLatinSquare (L : R × C → T) : Prop :=
  (∀ r, Function.Bijective fun c ↦ L (r, c)) ∧ ∀ c, Function.Bijective fun r ↦ L (r, c)

/-- 5.1: the arrays `L` and `M` on the same cells are orthogonal: every pair of symbols
occurs in exactly one cell, that is, `x ↦ (L x, M x)` is a bijection. -/
def AreOrthogonalSquares (L : R × C → T) (M : R × C → T') : Prop :=
  Function.Bijective fun x ↦ (L x, M x)

variable [Fintype R] [Fintype C] [DecidableEq R] [DecidableEq C] [DecidableEq T]
  {K : Type*} [Fintype K]

/-- 5.1: the residual sum of squares of the additive fit with rows, columns and the symbols of
each square `L k`. -/
def squaresResidualSS (L : K → R × C → T) (y : R × C → ℝ) : ℝ :=
  ∑ x, (y x - (∑ z, y z) / Fintype.card (R × C) -
    (groupMean Prod.fst y x.1 - (∑ z, y z) / Fintype.card (R × C)) -
    (groupMean Prod.snd y x.2 - (∑ z, y z) / Fintype.card (R × C)) -
    ∑ k, (groupMean (L k) y (L k x) - (∑ z, y z) / Fintype.card (R × C))) ^ 2

variable [Fintype T] [Nonempty R] {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {Z : Ω → EuclideanSpace ℝ (R × C)}

/-- 5.1: Latin, Graeco-Latin and hyper-Graeco-Latin squares. Let the rows `R` be nonempty and
let `L k`, for `k` in a finite type of cardinality `κ`, be Latin squares with symbols in `T` of
cardinality `s`, pairwise orthogonal, with `κ + 2 ≤ s`. In the additive Gaussian model
`Y (r, c) = m + ρ r + γ c + ∑ₖ τₖ (L k (r, c)) + σ Z (r, c)` with `σ ≠ 0`, for each `k` the
statistic `(betweenSS (L k) Y / (s - 1)) / (squaresResidualSS L Y / ((s - 1)(s - 1 - κ)))` has
the noncentral `F` law with degrees `s - 1` and `(s - 1)(s - 1 - κ)` and noncentrality
`betweenSS (L k) μ / σ²`. -/
theorem hasLaw_noncentralF_latinSquares
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ (R × C))) P) (L : K → R × C → T)
    (hL : ∀ k, IsLatinSquare (L k)) (hLL : Pairwise fun k l ↦ AreOrthogonalSquares (L k) (L l))
    (hK : Fintype.card K + 2 ≤ Fintype.card T) {μ : R × C → ℝ} (m : ℝ) (ρ : R → ℝ)
    (γ : C → ℝ) (τ : K → T → ℝ) (hμ : ∀ x, μ x = m + ρ x.1 + γ x.2 + ∑ k, τ k (L k x))
    {σ : ℝ} (hσ : σ ≠ 0) (k : K) :
    HasLaw
      (fun ω ↦ betweenSS (L k) (fun x ↦ μ x + σ * Z ω x) / ((Fintype.card T : ℝ) - 1) /
        (squaresResidualSS L (fun x ↦ μ x + σ * Z ω x) /
          (((Fintype.card T : ℝ) - 1) * ((Fintype.card T : ℝ) - 1 - Fintype.card K))))
      (TauCeti.Probability.noncentralFMeasure ((Fintype.card T : ℝ) - 1)
        (((Fintype.card T : ℝ) - 1) * ((Fintype.card T : ℝ) - 1 - Fintype.card K))
        (Real.toNNReal (betweenSS (L k) μ / σ ^ 2))) P := by
  sorry

end LatinSquares

end TauCetiRoadmap.TwoWayAnovaAndBalancedDesigns
