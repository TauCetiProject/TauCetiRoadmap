import Mathlib
import TauCeti.Probability.Distributions.NoncentralF.Basic
import TauCeti.Probability.Distributions.StudentT.Basic

/-!
# Nested and split-plot designs: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
targets against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body.

The headlines are: nesting of factors as inclusion of factor spaces, with the nested sum of
squares and its dimension for any group sizes (`factorSpace_le_iff_and_nestedSpace`); the
balanced two-stage nested model with fixed or random top stage, its expected mean squares and
its exact `F` laws with the stage-by-stage denominators (`isCenteredWithCovariance_nestedModel`,
`hasLaw_pi_sumsOfSquares_nestedModel`); the six strata of the split-plot design
(`splitPlotStrata_isOrtho_and_finrank`), its covariance and expected mean squares
(`isCenteredWithCovariance_splitPlotModel`), the exact laws of its five sums of squares and its
three `F` tests (`hasLaw_pi_sumsOfSquares_splitPlot`), the variances of its comparisons of
treatment means (`variance_splitPlotComparisons`) and its exact Student `t` laws
(`hasLaw_studentT_splitPlotContrast`); and the exact repeated-measures tests, between subjects
for every within-subject covariance and within subjects under the Huynh–Feldt condition
(`hasLaw_repeatedMeasures`).

Observations are indexed by a finite type and live in `EuclideanSpace ℝ ι`; a split-plot layout
is indexed by `W × B`, whole plots `W` and levels `B` of the subplot factor. Random effects and
errors are the coordinates of one random vector `Z` on a sum type, of law `stdGaussian` for the
exact laws and white noise (`IsCenteredWithCovariance Z id`) for the second-order statements.
The laws are Tau Ceti's `noncentralChiSquaredMeasure`, `noncentralFMeasure`,
`fisherSnedecorMeasure` and `studentTMeasure`, with real degrees of freedom.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Module
open scoped RealInnerProductSpace

namespace TauCetiRoadmap.NestedAndSplitPlotDesigns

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

/-- 1.1: the effect space of `f`: the vectors of the factor space of `f` with sum zero, that is,
orthogonal to the constant vectors. -/
def effectSpace (f : ι → A) : Submodule ℝ (EuclideanSpace ℝ ι) :=
  factorSpace f ⊓ (factorSpace fun _ : ι ↦ ())ᗮ

end Factors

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

end Interaction

/-! ## Mean squares of RandomEffectsAndVarianceComponents (copied verbatim from
RandomEffectsAndVarianceComponents, 2.1) -/

section MeanSquares

variable {ι A : Type*} [Fintype ι] [Fintype A] [DecidableEq A]

/-- 2.1: the mean square between levels, `betweenSS f y / (a - 1)` with `a` the number of
levels. -/
def msBetween (f : ι → A) (y : ι → ℝ) : ℝ :=
  betweenSS f y / ((Fintype.card A : ℝ) - 1)

/-- 2.1: the mean square within levels, `withinSS f y / (N - a)` with `N` the number of
observations and `a` the number of levels. -/
def msWithin (f : ι → A) (y : ι → ℝ) : ℝ :=
  withinSS f y / ((Fintype.card ι : ℝ) - Fintype.card A)

end MeanSquares

/-! ## Layer 1: nested factors -/

section Nesting

variable {ι A B : Type*} [Fintype ι] [DecidableEq A] [DecidableEq B]

/-- 1.1: the factor `g` is nested in the factor `f`: two observations at the same level of `g`
are at the same level of `f`, so every level of `g` lies within one level of `f`. -/
def IsNestedIn (g : ι → B) (f : ι → A) : Prop :=
  ∀ i j, g i = g j → f i = f j

/-- 1.1: the nested space of `g` within `f`: the vectors of the factor space of `g` orthogonal
to the factor space of `f`. -/
def nestedSpace (f : ι → A) (g : ι → B) : Submodule ℝ (EuclideanSpace ℝ ι) :=
  factorSpace g ⊓ (factorSpace f)ᗮ

/-- 1.1: the nested sum of squares `∑ᵢ (ȳ_{g i} - ȳ_{f i})²` of `g` within `f`. -/
def nestedSS (f : ι → A) (g : ι → B) (y : ι → ℝ) : ℝ :=
  ∑ i, (groupMean g y (g i) - groupMean f y (f i)) ^ 2

/-- 1.1: nesting is refinement. The factor space of `f` lies in that of `g` exactly when `g` is
nested in `f`. Then, for any group sizes, the nested space has dimension `m_g - m_f` (the
numbers of levels that occur), and for every `y` the squared length of the projection of `y`
onto it is `nestedSS f g y`, which equals `betweenSS g y - betweenSS f y`. -/
theorem factorSpace_le_iff_and_nestedSpace (f : ι → A) (g : ι → B) :
    (factorSpace f ≤ factorSpace g ↔ IsNestedIn g f) ∧
      (IsNestedIn g f →
        finrank ℝ (nestedSpace f g) =
            (Finset.univ.image g).card - (Finset.univ.image f).card ∧
          ∀ y : EuclideanSpace ℝ ι,
            ‖(nestedSpace f g).starProjection y‖ ^ 2 = nestedSS f g y ∧
              nestedSS f g y = betweenSS g y - betweenSS f y) := by
  sorry

end Nesting

/-! ## Layer 2: the balanced two-stage nested model -/

section TwoStage

variable {ι A B : Type*} [Fintype ι] [Fintype A] [Fintype B] [DecidableEq A] [DecidableEq B]

/-- 2.1: the two-stage nested observation
`yᵢ = μA (f i) + σA z_{f i} + σB z_{g i} + σ eᵢ`: fixed means `μA` of the levels of `f`, random
effects of the levels of `f` and of `g`, and errors, as the coordinates of `z` at `Sum.inl a`,
`Sum.inr (Sum.inl b)` and `Sum.inr (Sum.inr i)`. -/
def nestedModel (f : ι → A) (g : ι → B) (μA : A → ℝ) (σA σB σ : ℝ)
    (z : EuclideanSpace ℝ (A ⊕ B ⊕ ι)) : EuclideanSpace ℝ ι :=
  WithLp.toLp 2 fun i ↦ μA (f i) + σA * z (Sum.inl (f i)) +
    σB * z (Sum.inr (Sum.inl (g i))) + σ * z (Sum.inr (Sum.inr i))

/-- 2.1: the nested mean square `nestedSS f g y / (|B| - a)`, with `|B|` and `a` the numbers of
levels of `g` and of `f`. -/
def msNested (f : ι → A) (g : ι → B) (y : ι → ℝ) : ℝ :=
  nestedSS f g y / ((Fintype.card B : ℝ) - Fintype.card A)

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 2.1: second-order structure and expected mean squares. Let `g` be nested in `f`, every level
of `g` have `n ≥ 1` observations and every level of `f` have `c n` observations, `c ≥ 1`, and
let `Z` be white noise of variance `1`. The centred observation has covariance operator
`σ² id + n σB² P_{V_g} + c n σA² P_{V_f}`. The sums of squares of `f`, of `g` within `f` and
within `g` have means `(a - 1)(σ² + n σB² + c n σA²) + betweenSS f μ`, `(|B| - a)(σ² + n σB²)`
and `(N - |B|) σ²`, with `μᵢ = μA (f i)`. For `c, n ≥ 2` the estimates
`(MS_{B(A)} - MS_E) / n` and `MS_E` are unbiased for `σB²` and `σ²`; for `a, c ≥ 2` and `μA`
constant, `(MS_A - MS_{B(A)}) / (c n)` is unbiased for `σA²`. -/
theorem isCenteredWithCovariance_nestedModel [IsProbabilityMeasure P] [Nonempty A]
    {Z : Ω → EuclideanSpace ℝ (A ⊕ B ⊕ ι)} (hZ : IsCenteredWithCovariance Z LinearMap.id P)
    (f : ι → A) (g : ι → B) (hgf : IsNestedIn g f) {c n : ℕ} (hc : 0 < c) (hn : 0 < n)
    (hg : ∀ b, (Finset.univ.filter fun i ↦ g i = b).card = n)
    (hf : ∀ a, (Finset.univ.filter fun i ↦ f i = a).card = c * n) (μA : A → ℝ)
    (σA σB σ : ℝ) :
    IsCenteredWithCovariance (fun ω ↦ nestedModel f g (fun _ ↦ 0) σA σB σ (Z ω))
        (σ ^ 2 • LinearMap.id +
          ((n : ℝ) * σB ^ 2) •
            ((factorSpace g).starProjection : EuclideanSpace ℝ ι →ₗ[ℝ] EuclideanSpace ℝ ι) +
          ((c : ℝ) * n * σA ^ 2) •
            ((factorSpace f).starProjection : EuclideanSpace ℝ ι →ₗ[ℝ] EuclideanSpace ℝ ι)) P ∧
      ∫ ω, betweenSS f (nestedModel f g μA σA σB σ (Z ω)) ∂P =
        ((Fintype.card A : ℝ) - 1) * (σ ^ 2 + n * σB ^ 2 + c * n * σA ^ 2) +
          betweenSS f (fun i ↦ μA (f i)) ∧
      ∫ ω, nestedSS f g (nestedModel f g μA σA σB σ (Z ω)) ∂P =
        ((Fintype.card B : ℝ) - Fintype.card A) * (σ ^ 2 + n * σB ^ 2) ∧
      ∫ ω, withinSS g (nestedModel f g μA σA σB σ (Z ω)) ∂P =
        ((Fintype.card ι : ℝ) - Fintype.card B) * σ ^ 2 ∧
      (2 ≤ c → 2 ≤ n →
        ∫ ω, (msNested f g (nestedModel f g μA σA σB σ (Z ω)) -
            msWithin g (nestedModel f g μA σA σB σ (Z ω))) / n ∂P = σB ^ 2 ∧
          ∫ ω, msWithin g (nestedModel f g μA σA σB σ (Z ω)) ∂P = σ ^ 2) ∧
      (2 ≤ Fintype.card A → 2 ≤ c → (∀ a a', μA a = μA a') →
        ∫ ω, (msBetween f (nestedModel f g μA σA σB σ (Z ω)) -
            msNested f g (nestedModel f g μA σA σB σ (Z ω))) / (c * n) ∂P = σA ^ 2) := by
  sorry

/-- 2.2: exact laws. Under the balance hypotheses of 2.1, with `Z` standard Gaussian and
`σ ≠ 0`, put `τA = σ² + n σB² + c n σA²` and `τB = σ² + n σB²`. The sums of squares of `f`, of
`g` within `f` and within `g`, divided by `τA`, `τB` and `σ²`, are independent; the first has
the noncentral chi-squared law of degree `a - 1` and noncentrality `betweenSS f μ / τA`, the
others the chi-squared laws of degrees `|B| - a` and `N - |B|`. For `a, c ≥ 2`,
`(MS_A / MS_{B(A)}) / (τA / τB)` has the noncentral `F` law with degrees `a - 1` and `|B| - a`
and that noncentrality; for `c, n ≥ 2`, `(MS_{B(A)} / MS_E) / (τB / σ²)` has the `F` law with
degrees `|B| - a` and `N - |B|`. -/
theorem hasLaw_pi_sumsOfSquares_nestedModel [Nonempty A]
    {Z : Ω → EuclideanSpace ℝ (A ⊕ B ⊕ ι)}
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ (A ⊕ B ⊕ ι))) P)
    (f : ι → A) (g : ι → B) (hgf : IsNestedIn g f) {c n : ℕ} (hc : 0 < c) (hn : 0 < n)
    (hg : ∀ b, (Finset.univ.filter fun i ↦ g i = b).card = n)
    (hf : ∀ a, (Finset.univ.filter fun i ↦ f i = a).card = c * n) (μA : A → ℝ)
    (σA σB : ℝ) {σ : ℝ} (hσ : σ ≠ 0) :
    HasLaw
        (fun ω ↦ (fun (y : EuclideanSpace ℝ ι) (j : Fin 3) ↦
            ![betweenSS f y / (σ ^ 2 + n * σB ^ 2 + c * n * σA ^ 2),
              nestedSS f g y / (σ ^ 2 + n * σB ^ 2), withinSS g y / σ ^ 2] j)
          (nestedModel f g μA σA σB σ (Z ω)))
        (Measure.pi fun j : Fin 3 ↦ TauCeti.Probability.noncentralChiSquaredMeasure
          (![(Fintype.card A : ℝ) - 1, (Fintype.card B : ℝ) - Fintype.card A,
            (Fintype.card ι : ℝ) - Fintype.card B] j)
          (![Real.toNNReal (betweenSS f (fun i ↦ μA (f i)) /
              (σ ^ 2 + n * σB ^ 2 + c * n * σA ^ 2)), 0, 0] j)) P ∧
      (2 ≤ Fintype.card A → 2 ≤ c →
        HasLaw
          (fun ω ↦ msBetween f (nestedModel f g μA σA σB σ (Z ω)) /
              msNested f g (nestedModel f g μA σA σB σ (Z ω)) /
            ((σ ^ 2 + n * σB ^ 2 + c * n * σA ^ 2) / (σ ^ 2 + n * σB ^ 2)))
          (TauCeti.Probability.noncentralFMeasure ((Fintype.card A : ℝ) - 1)
            ((Fintype.card B : ℝ) - Fintype.card A)
            (Real.toNNReal (betweenSS f (fun i ↦ μA (f i)) /
              (σ ^ 2 + n * σB ^ 2 + c * n * σA ^ 2)))) P) ∧
      (2 ≤ c → 2 ≤ n →
        HasLaw
          (fun ω ↦ msNested f g (nestedModel f g μA σA σB σ (Z ω)) /
              msWithin g (nestedModel f g μA σA σB σ (Z ω)) /
            ((σ ^ 2 + n * σB ^ 2) / σ ^ 2))
          (TauCeti.Probability.fisherSnedecorMeasure ((Fintype.card B : ℝ) - Fintype.card A)
            ((Fintype.card ι : ℝ) - Fintype.card B)) P) := by
  sorry

end TwoStage

/-! ## Layer 3: the split-plot design -/

section SplitPlot

variable {W A B : Type*} [Fintype W] [Fintype A] [Fintype B] [DecidableEq W] [DecidableEq A]
  [DecidableEq B]

/-- 3.1: the six strata of the split-plot layout on `W × B`, whole plots `W` with whole-plot
treatments `t : W → A` and subplots indexed by the levels `B` of the subplot factor: the
constants, the effect space of the whole-plot factor, the whole-plot error space (whole plots
within whole-plot treatments), the effect space of the subplot factor, the interaction space,
and the subplot error space (the orthogonal complement of the whole-plot and cell spaces). -/
def splitPlotStrata (t : W → A) (B : Type*) [Fintype B] [DecidableEq B] :
    Fin 6 → Submodule ℝ (EuclideanSpace ℝ (W × B)) :=
  ![factorSpace fun _ : W × B ↦ (),
    effectSpace fun x : W × B ↦ t x.1,
    nestedSpace (fun x : W × B ↦ t x.1) Prod.fst,
    effectSpace (Prod.snd : W × B → B),
    interactionSpace (fun x : W × B ↦ t x.1) Prod.snd,
    (factorSpace (Prod.fst : W × B → W) ⊔
      factorSpace (Function.prod (fun x : W × B ↦ t x.1) Prod.snd))ᗮ]

/-- 3.1: the subplot error sum of squares
`∑ (y_{p j} - ȳ_{p ·} - ȳ_{t p, j} + ȳ_{t p})²`, with the means over the whole plot `p`, over the
cell `(t p, j)` and over the whole-plot treatment `t p`. -/
def subplotErrorSS (t : W → A) (y : W × B → ℝ) : ℝ :=
  ∑ x, (y x - groupMean Prod.fst y x.1 -
    groupMean (Function.prod (fun x : W × B ↦ t x.1) Prod.snd) y (t x.1, x.2) +
    groupMean (fun x : W × B ↦ t x.1) y (t x.1)) ^ 2

/-- 3.1: the split-plot strata, whole plots completely randomized (no blocks). Let every
whole-plot treatment be given to `n ≥ 1` whole plots.
The six strata are pairwise orthogonal and span `ℝ^{W × B}`; the first three span the factor
space of the whole plots and strata `0`, `1`, `3`, `4` that of the cells; their dimensions are
`1`, `a - 1`, `a (n - 1)`, `b - 1`, `(a - 1)(b - 1)` and `a (n - 1)(b - 1)`; and the squared
lengths of the projections of `y` onto them are `(∑ y)² / N`, `betweenSS` of the whole-plot
factor, `nestedSS` of the whole plots within it, `betweenSS` of the subplot factor,
`interactionSS` and `subplotErrorSS`. -/
theorem splitPlotStrata_isOrtho_and_finrank [Nonempty A] [Nonempty B] (t : W → A) {n : ℕ}
    (hn : 0 < n) (ht : ∀ a, (Finset.univ.filter fun p ↦ t p = a).card = n) :
    Pairwise (fun k l ↦ splitPlotStrata t B k ⟂ splitPlotStrata t B l) ∧
      (⨆ k, splitPlotStrata t B k) = ⊤ ∧
      factorSpace (Prod.fst : W × B → W) =
        splitPlotStrata t B 0 ⊔ splitPlotStrata t B 1 ⊔ splitPlotStrata t B 2 ∧
      factorSpace (Function.prod (fun x : W × B ↦ t x.1) Prod.snd) =
        splitPlotStrata t B 0 ⊔ splitPlotStrata t B 1 ⊔ splitPlotStrata t B 3 ⊔
          splitPlotStrata t B 4 ∧
      (fun k ↦ finrank ℝ (splitPlotStrata t B k)) =
        ![1, Fintype.card A - 1, Fintype.card A * (n - 1), Fintype.card B - 1,
          (Fintype.card A - 1) * (Fintype.card B - 1),
          Fintype.card A * (n - 1) * (Fintype.card B - 1)] ∧
      ∀ y : EuclideanSpace ℝ (W × B),
        (fun k ↦ ‖(splitPlotStrata t B k).starProjection y‖ ^ 2) =
          ![(∑ x, y x) ^ 2 / Fintype.card (W × B), betweenSS (fun x : W × B ↦ t x.1) y,
            nestedSS (fun x : W × B ↦ t x.1) Prod.fst y, betweenSS Prod.snd y,
            interactionSS (fun x : W × B ↦ t x.1) Prod.snd y, subplotErrorSS t y] := by
  sorry

/-- 3.2: the split-plot observation `y_{p j} = m (t p, j) + ση z_p + σ e_{p j}`, with the
whole-plot errors at `Sum.inl p` and the subplot errors at `Sum.inr (p, j)`. -/
def splitPlotModel (t : W → A) (m : A × B → ℝ) (ση σ : ℝ)
    (z : EuclideanSpace ℝ (W ⊕ W × B)) : EuclideanSpace ℝ (W × B) :=
  WithLp.toLp 2 fun x ↦ m (t x.1, x.2) + ση * z (Sum.inl x.1) + σ * z (Sum.inr x)

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 3.2: covariance and expected mean squares. Let every whole-plot treatment be given to
`n ≥ 1` whole plots and let `Z` be white noise of variance `1`. The centred observation has
covariance operator `σ² id + b ση² P_{V_W}`, which is `∑ₖ τₖ P_{Sₖ}` over the six strata with
`τ = (σ² + b ση², σ² + b ση², σ² + b ση², σ², σ², σ²)`. With `μ_{p j} = m (t p, j)`, the means of
the sums of squares of the whole-plot factor, the whole-plot error, the subplot factor, the
interaction and the subplot error are `(a - 1)(σ² + b ση²) + betweenSS μ`,
`a (n - 1)(σ² + b ση²)`, `(b - 1) σ² + betweenSS μ`, `(a - 1)(b - 1) σ² + interactionSS μ` and
`a (n - 1)(b - 1) σ²`. -/
theorem isCenteredWithCovariance_splitPlotModel [IsProbabilityMeasure P] [Nonempty A]
    [Nonempty B] {Z : Ω → EuclideanSpace ℝ (W ⊕ W × B)}
    (hZ : IsCenteredWithCovariance Z LinearMap.id P) (t : W → A) {n : ℕ} (hn : 0 < n)
    (ht : ∀ a, (Finset.univ.filter fun p ↦ t p = a).card = n) (m : A × B → ℝ) (ση σ : ℝ) :
    IsCenteredWithCovariance (fun ω ↦ splitPlotModel t (fun _ ↦ 0) ση σ (Z ω))
        (σ ^ 2 • LinearMap.id + ((Fintype.card B : ℝ) * ση ^ 2) •
          ((factorSpace (Prod.fst : W × B → W)).starProjection :
            EuclideanSpace ℝ (W × B) →ₗ[ℝ] EuclideanSpace ℝ (W × B))) P ∧
      σ ^ 2 • LinearMap.id + ((Fintype.card B : ℝ) * ση ^ 2) •
          ((factorSpace (Prod.fst : W × B → W)).starProjection :
            EuclideanSpace ℝ (W × B) →ₗ[ℝ] EuclideanSpace ℝ (W × B)) =
        ∑ k, ![σ ^ 2 + Fintype.card B * ση ^ 2, σ ^ 2 + Fintype.card B * ση ^ 2,
            σ ^ 2 + Fintype.card B * ση ^ 2, σ ^ 2, σ ^ 2, σ ^ 2] k •
          ((splitPlotStrata t B k).starProjection :
            EuclideanSpace ℝ (W × B) →ₗ[ℝ] EuclideanSpace ℝ (W × B)) ∧
      ∫ ω, betweenSS (fun x : W × B ↦ t x.1) (splitPlotModel t m ση σ (Z ω)) ∂P =
        ((Fintype.card A : ℝ) - 1) * (σ ^ 2 + Fintype.card B * ση ^ 2) +
          betweenSS (fun x : W × B ↦ t x.1) (fun x ↦ m (t x.1, x.2)) ∧
      ∫ ω, nestedSS (fun x : W × B ↦ t x.1) Prod.fst (splitPlotModel t m ση σ (Z ω)) ∂P =
        (Fintype.card A : ℝ) * ((n : ℝ) - 1) * (σ ^ 2 + Fintype.card B * ση ^ 2) ∧
      ∫ ω, betweenSS Prod.snd (splitPlotModel t m ση σ (Z ω)) ∂P =
        ((Fintype.card B : ℝ) - 1) * σ ^ 2 + betweenSS Prod.snd (fun x : W × B ↦ m (t x.1, x.2)) ∧
      ∫ ω, interactionSS (fun x : W × B ↦ t x.1) Prod.snd (splitPlotModel t m ση σ (Z ω)) ∂P =
        ((Fintype.card A : ℝ) - 1) * ((Fintype.card B : ℝ) - 1) * σ ^ 2 +
          interactionSS (fun x : W × B ↦ t x.1) Prod.snd (fun x ↦ m (t x.1, x.2)) ∧
      ∫ ω, subplotErrorSS t (splitPlotModel t m ση σ (Z ω)) ∂P =
        (Fintype.card A : ℝ) * ((n : ℝ) - 1) * ((Fintype.card B : ℝ) - 1) * σ ^ 2 := by
  sorry

/-- 3.3: exact laws and the three `F` tests. Under the hypotheses of 3.2 with `Z` standard
Gaussian and `σ ≠ 0`, put `τ₁ = σ² + b ση²`. The sums of squares of the whole-plot factor and
the whole-plot error divided by `τ₁`, and those of the subplot factor, the interaction and the
subplot error divided by `σ²`, are independent with the noncentral chi-squared laws of degrees
`a - 1`, `a (n - 1)`, `b - 1`, `(a - 1)(b - 1)`, `a (n - 1)(b - 1)` and noncentralities
`betweenSS μ / τ₁`, `0`, `betweenSS μ / σ²`, `interactionSS μ / σ²`, `0`. For `n ≥ 2`: if
`a ≥ 2`, the whole-plot factor over the whole-plot error has the noncentral `F` law with degrees
`a - 1`, `a (n - 1)`; if `b ≥ 2`, the subplot factor over the subplot error has the noncentral
`F` law with degrees `b - 1`, `a (n - 1)(b - 1)`; if `a, b ≥ 2`, so has the interaction, with
degrees `(a - 1)(b - 1)`, `a (n - 1)(b - 1)`. -/
theorem hasLaw_pi_sumsOfSquares_splitPlot [Nonempty A] [Nonempty B]
    {Z : Ω → EuclideanSpace ℝ (W ⊕ W × B)}
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ (W ⊕ W × B))) P) (t : W → A) {n : ℕ}
    (hn : 0 < n) (ht : ∀ a, (Finset.univ.filter fun p ↦ t p = a).card = n)
    (m : A × B → ℝ) (ση : ℝ) {σ : ℝ} (hσ : σ ≠ 0) :
    HasLaw
        (fun ω ↦ (fun (y : EuclideanSpace ℝ (W × B)) (j : Fin 5) ↦
            ![betweenSS (fun x : W × B ↦ t x.1) y / (σ ^ 2 + Fintype.card B * ση ^ 2),
              nestedSS (fun x : W × B ↦ t x.1) Prod.fst y /
                (σ ^ 2 + Fintype.card B * ση ^ 2),
              betweenSS Prod.snd y / σ ^ 2,
              interactionSS (fun x : W × B ↦ t x.1) Prod.snd y / σ ^ 2,
              subplotErrorSS t y / σ ^ 2] j)
          (splitPlotModel t m ση σ (Z ω)))
        (Measure.pi fun j : Fin 5 ↦ TauCeti.Probability.noncentralChiSquaredMeasure
          (![(Fintype.card A : ℝ) - 1, (Fintype.card A : ℝ) * ((n : ℝ) - 1),
            (Fintype.card B : ℝ) - 1, ((Fintype.card A : ℝ) - 1) * ((Fintype.card B : ℝ) - 1),
            (Fintype.card A : ℝ) * ((n : ℝ) - 1) * ((Fintype.card B : ℝ) - 1)] j)
          (![Real.toNNReal (betweenSS (fun x : W × B ↦ t x.1) (fun x ↦ m (t x.1, x.2)) /
                (σ ^ 2 + Fintype.card B * ση ^ 2)), 0,
            Real.toNNReal (betweenSS Prod.snd (fun x : W × B ↦ m (t x.1, x.2)) / σ ^ 2),
            Real.toNNReal (interactionSS (fun x : W × B ↦ t x.1) Prod.snd
              (fun x ↦ m (t x.1, x.2)) / σ ^ 2), 0] j)) P ∧
      (2 ≤ n → 2 ≤ Fintype.card A →
        HasLaw
          (fun ω ↦ betweenSS (fun x : W × B ↦ t x.1) (splitPlotModel t m ση σ (Z ω)) /
              ((Fintype.card A : ℝ) - 1) /
            (nestedSS (fun x : W × B ↦ t x.1) Prod.fst (splitPlotModel t m ση σ (Z ω)) /
              ((Fintype.card A : ℝ) * ((n : ℝ) - 1))))
          (TauCeti.Probability.noncentralFMeasure ((Fintype.card A : ℝ) - 1)
            ((Fintype.card A : ℝ) * ((n : ℝ) - 1))
            (Real.toNNReal (betweenSS (fun x : W × B ↦ t x.1) (fun x ↦ m (t x.1, x.2)) /
              (σ ^ 2 + Fintype.card B * ση ^ 2)))) P) ∧
      (2 ≤ n → 2 ≤ Fintype.card B →
        HasLaw
          (fun ω ↦ betweenSS Prod.snd (splitPlotModel t m ση σ (Z ω)) /
              ((Fintype.card B : ℝ) - 1) /
            (subplotErrorSS t (splitPlotModel t m ση σ (Z ω)) /
              ((Fintype.card A : ℝ) * ((n : ℝ) - 1) * ((Fintype.card B : ℝ) - 1))))
          (TauCeti.Probability.noncentralFMeasure ((Fintype.card B : ℝ) - 1)
            ((Fintype.card A : ℝ) * ((n : ℝ) - 1) * ((Fintype.card B : ℝ) - 1))
            (Real.toNNReal (betweenSS Prod.snd (fun x : W × B ↦ m (t x.1, x.2)) / σ ^ 2))) P) ∧
      (2 ≤ n → 2 ≤ Fintype.card A → 2 ≤ Fintype.card B →
        HasLaw
          (fun ω ↦ interactionSS (fun x : W × B ↦ t x.1) Prod.snd
                (splitPlotModel t m ση σ (Z ω)) /
              (((Fintype.card A : ℝ) - 1) * ((Fintype.card B : ℝ) - 1)) /
            (subplotErrorSS t (splitPlotModel t m ση σ (Z ω)) /
              ((Fintype.card A : ℝ) * ((n : ℝ) - 1) * ((Fintype.card B : ℝ) - 1))))
          (TauCeti.Probability.noncentralFMeasure
            (((Fintype.card A : ℝ) - 1) * ((Fintype.card B : ℝ) - 1))
            ((Fintype.card A : ℝ) * ((n : ℝ) - 1) * ((Fintype.card B : ℝ) - 1))
            (Real.toNNReal (interactionSS (fun x : W × B ↦ t x.1) Prod.snd
              (fun x ↦ m (t x.1, x.2)) / σ ^ 2))) P) := by
  sorry

/-- 3.4: comparisons of treatment means. Under the hypotheses of 3.2, for coefficients `c` on
the whole-plot treatments and `d` on the subplot levels, the comparisons of whole-plot treatment
means `∑ c_a ȳ_{a}`, of subplot means `∑ d_j ȳ_{j}`, of whole-plot treatment means at a fixed
subplot level `j₀` and of subplot means at a fixed whole-plot treatment `a₀` have the variances
`(σ² + b ση²) ∑ c² / (b n)`, `(σ² ∑ d² + ση² (∑ d)²) / (a n)`, `(σ² + ση²) ∑ c² / n` and
`(σ² ∑ d² + ση² (∑ d)²) / n`. The within-cell sum of squares is the sum of the whole-plot and
subplot error sums of squares, and it has mean `a b (n - 1)(σ² + ση²)`. -/
theorem variance_splitPlotComparisons [IsProbabilityMeasure P] [Nonempty A] [Nonempty B]
    {Z : Ω → EuclideanSpace ℝ (W ⊕ W × B)} (hZ : IsCenteredWithCovariance Z LinearMap.id P)
    (t : W → A) {n : ℕ} (hn : 0 < n)
    (ht : ∀ a, (Finset.univ.filter fun p ↦ t p = a).card = n) (m : A × B → ℝ) (ση σ : ℝ)
    (c : A → ℝ) (d : B → ℝ) (a₀ : A) (j₀ : B) :
    Var[fun ω ↦ ∑ a, c a * groupMean (fun x : W × B ↦ t x.1)
        (splitPlotModel t m ση σ (Z ω)) a; P] =
        (σ ^ 2 + Fintype.card B * ση ^ 2) * (∑ a, c a ^ 2) / (Fintype.card B * n) ∧
      Var[fun ω ↦ ∑ j, d j * groupMean Prod.snd (splitPlotModel t m ση σ (Z ω)) j; P] =
        (σ ^ 2 * (∑ j, d j ^ 2) + ση ^ 2 * (∑ j, d j) ^ 2) / (Fintype.card A * n) ∧
      Var[fun ω ↦ ∑ a, c a * groupMean (Function.prod (fun x : W × B ↦ t x.1) Prod.snd)
          (splitPlotModel t m ση σ (Z ω)) (a, j₀); P] =
        (σ ^ 2 + ση ^ 2) * (∑ a, c a ^ 2) / n ∧
      Var[fun ω ↦ ∑ j, d j * groupMean (Function.prod (fun x : W × B ↦ t x.1) Prod.snd)
          (splitPlotModel t m ση σ (Z ω)) (a₀, j); P] =
        (σ ^ 2 * (∑ j, d j ^ 2) + ση ^ 2 * (∑ j, d j) ^ 2) / n ∧
      (∀ y : W × B → ℝ, withinSS (Function.prod (fun x : W × B ↦ t x.1) Prod.snd) y =
        nestedSS (fun x : W × B ↦ t x.1) Prod.fst y + subplotErrorSS t y) ∧
      ∫ ω, withinSS (Function.prod (fun x : W × B ↦ t x.1) Prod.snd)
          (splitPlotModel t m ση σ (Z ω)) ∂P =
        (Fintype.card A : ℝ) * Fintype.card B * ((n : ℝ) - 1) * (σ ^ 2 + ση ^ 2) := by
  sorry

/-- 3.5: exact Student `t` laws. Under the hypotheses of 3.3 with `n ≥ 2`, write `μ` for the mean
`(p, j) ↦ m (t p, j)`. For a nonzero `v` in the effect space of the whole-plot factor,
`(⟪v, Y⟫ - ⟪v, μ⟫) / (‖v‖ √(MS_WPE))` has the Student law with `a (n - 1)` degrees, where
`MS_WPE` is the whole-plot error sum of squares over `a (n - 1)`. If `b ≥ 2`, for a nonzero `v`
in the cell space orthogonal to the whole-plot space,
`(⟪v, Y⟫ - ⟪v, μ⟫) / (‖v‖ √(MS_SPE))` has the Student law with `a (n - 1)(b - 1)` degrees. -/
theorem hasLaw_studentT_splitPlotContrast [Nonempty A] [Nonempty B]
    {Z : Ω → EuclideanSpace ℝ (W ⊕ W × B)}
    (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ (W ⊕ W × B))) P) (t : W → A) {n : ℕ}
    (hn : 2 ≤ n) (ht : ∀ a, (Finset.univ.filter fun p ↦ t p = a).card = n)
    (m : A × B → ℝ) (ση : ℝ) {σ : ℝ} (hσ : σ ≠ 0) :
    (∀ v ∈ effectSpace (fun x : W × B ↦ t x.1), v ≠ 0 →
      HasLaw
        (fun ω ↦ (⟪v, splitPlotModel t m ση σ (Z ω)⟫ -
            ⟪v, WithLp.toLp 2 fun x : W × B ↦ m (t x.1, x.2)⟫) /
          (‖v‖ * √(nestedSS (fun x : W × B ↦ t x.1) Prod.fst (splitPlotModel t m ση σ (Z ω)) /
            ((Fintype.card A : ℝ) * ((n : ℝ) - 1)))))
        (TauCeti.Probability.studentTMeasure ((Fintype.card A : ℝ) * ((n : ℝ) - 1))) P) ∧
    (2 ≤ Fintype.card B →
      ∀ v ∈ factorSpace (Function.prod (fun x : W × B ↦ t x.1) Prod.snd) ⊓
          (factorSpace (Prod.fst : W × B → W))ᗮ, v ≠ 0 →
      HasLaw
        (fun ω ↦ (⟪v, splitPlotModel t m ση σ (Z ω)⟫ -
            ⟪v, WithLp.toLp 2 fun x : W × B ↦ m (t x.1, x.2)⟫) /
          (‖v‖ * √(subplotErrorSS t (splitPlotModel t m ση σ (Z ω)) /
            ((Fintype.card A : ℝ) * ((n : ℝ) - 1) * ((Fintype.card B : ℝ) - 1)))))
        (TauCeti.Probability.studentTMeasure
          ((Fintype.card A : ℝ) * ((n : ℝ) - 1) * ((Fintype.card B : ℝ) - 1))) P) := by
  sorry

end SplitPlot

/-! ## Layer 4: repeated measures -/

section RepeatedMeasures

variable {W A B : Type*} [Fintype W] [Fintype A] [Fintype B] [DecidableEq W] [DecidableEq A]
  [DecidableEq B] {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

/-- 4.1: repeated measures. Let `Y` on `W × B` have a Gaussian law `ν` with mean
`(p, j) ↦ m (t p, j)` and covariance `∑ₚ ∑ⱼ ∑ⱼ' u_{p j} S_{j j'} v_{p j'}`: independent subjects
`p`, each with the within-subject covariance matrix `S`, and every whole-plot treatment given to
`n ≥ 2` subjects. Between subjects, for every `S` with `s = ∑ⱼ ∑ⱼ' S_{j j'} > 0` and `a ≥ 2`, the
whole-plot factor over the whole-plot error has the noncentral `F` law with degrees `a - 1`,
`a (n - 1)` and noncentrality `betweenSS μ / (s / b)`. Within subjects, if `b ≥ 2` and
`S_{j j} + S_{j' j'} - 2 S_{j j'} = 2 κ` for all `j ≠ j'` with `κ > 0` (the Huynh–Feldt
condition), the subplot factor and, for `a ≥ 2`, the interaction over the subplot error have the
noncentral `F` laws of 3.3 with `σ²` replaced by `κ`. -/
theorem hasLaw_repeatedMeasures [Nonempty A] [Nonempty B]
    {ν : Measure (EuclideanSpace ℝ (W × B))} [IsGaussian ν]
    {Y : Ω → EuclideanSpace ℝ (W × B)} (hY : HasLaw Y ν P) (t : W → A) {n : ℕ} (hn : 2 ≤ n)
    (ht : ∀ a, (Finset.univ.filter fun p ↦ t p = a).card = n) (m : A × B → ℝ)
    (hμ : ∫ x, x ∂ν = WithLp.toLp 2 fun x : W × B ↦ m (t x.1, x.2)) (S : Matrix B B ℝ)
    (hcov : ∀ u v, covarianceBilin ν u v = ∑ p, ∑ j, ∑ j', u (p, j) * S j j' * v (p, j')) :
    (2 ≤ Fintype.card A → 0 < ∑ j, ∑ j', S j j' →
      HasLaw
        (fun ω ↦ betweenSS (fun x : W × B ↦ t x.1) (Y ω) / ((Fintype.card A : ℝ) - 1) /
          (nestedSS (fun x : W × B ↦ t x.1) Prod.fst (Y ω) /
            ((Fintype.card A : ℝ) * ((n : ℝ) - 1))))
        (TauCeti.Probability.noncentralFMeasure ((Fintype.card A : ℝ) - 1)
          ((Fintype.card A : ℝ) * ((n : ℝ) - 1))
          (Real.toNNReal (betweenSS (fun x : W × B ↦ t x.1) (fun x ↦ m (t x.1, x.2)) /
            ((∑ j, ∑ j', S j j') / Fintype.card B)))) P) ∧
    (∀ κ : ℝ, 0 < κ → (∀ j j', j ≠ j' → S j j + S j' j' - 2 * S j j' = 2 * κ) →
      2 ≤ Fintype.card B →
      HasLaw
          (fun ω ↦ betweenSS Prod.snd (Y ω) / ((Fintype.card B : ℝ) - 1) /
            (subplotErrorSS t (Y ω) /
              ((Fintype.card A : ℝ) * ((n : ℝ) - 1) * ((Fintype.card B : ℝ) - 1))))
          (TauCeti.Probability.noncentralFMeasure ((Fintype.card B : ℝ) - 1)
            ((Fintype.card A : ℝ) * ((n : ℝ) - 1) * ((Fintype.card B : ℝ) - 1))
            (Real.toNNReal (betweenSS Prod.snd (fun x : W × B ↦ m (t x.1, x.2)) / κ))) P ∧
        (2 ≤ Fintype.card A →
          HasLaw
            (fun ω ↦ interactionSS (fun x : W × B ↦ t x.1) Prod.snd (Y ω) /
                (((Fintype.card A : ℝ) - 1) * ((Fintype.card B : ℝ) - 1)) /
              (subplotErrorSS t (Y ω) /
                ((Fintype.card A : ℝ) * ((n : ℝ) - 1) * ((Fintype.card B : ℝ) - 1))))
            (TauCeti.Probability.noncentralFMeasure
              (((Fintype.card A : ℝ) - 1) * ((Fintype.card B : ℝ) - 1))
              ((Fintype.card A : ℝ) * ((n : ℝ) - 1) * ((Fintype.card B : ℝ) - 1))
              (Real.toNNReal (interactionSS (fun x : W × B ↦ t x.1) Prod.snd
                (fun x ↦ m (t x.1, x.2)) / κ))) P)) := by
  sorry

end RepeatedMeasures

end TauCetiRoadmap.NestedAndSplitPlotDesigns
