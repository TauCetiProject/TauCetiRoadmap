# Roadmap: nested and split-plot designs

**Summary.** This roadmap builds the exact analysis of variance of two classical designs in
which the units come in two sizes. In a nested (hierarchical) design every level of a factor
`B` lies inside one level of a factor `A`, as jars inside brands. In a
split-plot design the levels of a whole-plot factor `A` are given to whole plots, each whole
plot is split into `b` subplots, and the levels of a subplot factor `B` are given to the
subplots of every whole plot, one each. The observations are Gaussian; random effects are
independent of each other and of the errors.

The headline theorems are these.

- *Nesting is refinement.* For any group sizes, `B` is nested in `A` exactly when the factor
  space of `A` lies in that of `B`; the sum of squares of `B` within `A` is then the squared
  length of a projection, of dimension `m_B − m_A` (the numbers of levels that occur), and equal
  to the difference of the between-level sums of squares of `B` and of `A`.
- *The balanced two-stage nested model.* With `a ≥ 1` levels of `A`, `n ≥ 1` observations in every
  level of `B` and `c ≥ 1` levels of `B` in every level of `A`, and either fixed or random effects
  of `A`: the expected mean squares `σ² + nσB² + cnσA²` (plus the fixed part), `σ² + nσB²` and
  `σ²`; for `σ ≠ 0`, independent scaled chi-squared laws; and exact `F` laws for `A` over `B(A)`
  (for `a, c ≥ 2`) and for `B(A)` over the error (for `c, n ≥ 2`), each mean square tested against
  the one immediately below it.
- *The split plot.* With completely randomized whole plots, `a` whole-plot treatments, each on
  `n ≥ 1` whole plots, and `b` subplot levels: six orthogonal strata of dimensions `1`, `a − 1`,
  `a(n − 1)`, `b − 1`, `(a − 1)(b − 1)`, `a(n − 1)(b − 1)`, two error terms with expectations
  `σ² + bση²` and `σ²`, and for `σ ≠ 0` and `n ≥ 2` exact noncentral `F` laws for `A` against
  the whole-plot error (`a ≥ 2`) and for `B` (`b ≥ 2`) and the interaction (`a, b ≥ 2`) against
  the subplot error. The variances of four kinds of comparisons of treatment means are
  explicit; whole-plot contrasts and subplot contrasts (overall or within one whole-plot
  treatment) have exact Student laws. Whole-plot comparisons at one subplot level mix the two
  error terms; no exact law is stated for them.
- *Repeated measures.* When `n ≥ 2` subjects receive each of `a` treatments and the `b`
  measurements on a subject have an arbitrary covariance matrix `S`, the between-subject `F`
  test (`a ≥ 2`) is exact for every `S` whose entries have a positive sum, and the
  within-subject `F` tests (`b ≥ 2`) are exact whenever all differences of two measurements
  have the same positive variance `2κ` (the Huynh–Feldt condition).

The exact laws rest on the strata lemma of RandomEffectsAndVarianceComponents, on the factor
spaces and the interaction space of TwoWayAnovaAndBalancedDesigns, and on GaussianLinearModels.

## How to read the build

Layer 1 is nesting for arbitrary group sizes (1.1), with the fixed-effects laws as an Example.
Layer 2 is the balanced two-stage nested model with random effects: second-order structure
(2.1) and exact laws (2.2). Layer 3 is the split plot: its strata (3.1), covariance and expected
mean squares (3.2), exact laws and `F` tests (3.3), comparisons of means (3.4, 3.5). Layer 4
replaces the whole-plot error of 3.3 by an arbitrary within-subject covariance.

## Conventions

- **Namespace.** `Suggested.lean` states the targets in the namespace
  `TauCetiRoadmap.NestedAndSplitPlotDesigns`.
- **Observations and factors.** `ι` is a finite type of observations, `N` its cardinality, and
  `F = EuclideanSpace ℝ ι`. A factor is a map `f : ι → A`; `m_f` is the number of its levels
  that occur. `groupMean`, `withinSS` and `betweenSS` are the definitions of GaussianLinearModels,
  4.1; `factorSpace`, `effectSpace`, `interactionSpace` and `interactionSS` those of
  TwoWayAnovaAndBalancedDesigns, 1.1 and 3.1; `IsCenteredWithCovariance` that of
  GaussianLinearModels, 2.1; `msBetween f y = betweenSS f y/(|A| − 1)` and
  `msWithin f y = withinSS f y/(N − |A|)` those of RandomEffectsAndVarianceComponents, 2.1. All
  are copied verbatim. `V_f` is `factorSpace f`, `E_f` is `effectSpace f`, `𝟙` the line of
  constant vectors, `P_K` the orthogonal projection onto `K` (`K.starProjection`), `⟂`
  orthogonality of subspaces, `ȳ` the grand mean and `ȳ_ℓ` the mean over a level `ℓ`.
- **Nesting.** `IsNestedIn g f` means that `g i = g j` implies `f i = f j`: every level of `g`
  lies inside one level of `f` ("`g` is nested in `f`"). `nestedSpace f g = V_g ⊓ V_fᗮ` and
  `nestedSS f g y = ∑ᵢ (ȳ_{g i} − ȳ_{f i})²`.
- **Split-plot layout.** Observations are indexed by `W × B`: whole plots `W` and subplot
  levels `B`, with `|B| = b`. `t : W → A` gives each whole plot its whole-plot treatment, and
  every treatment is given to `n` whole plots, so `|W| = an` and `N = abn`. The whole-plot
  factor is `(p, j) ↦ t p`, the whole plots `Prod.fst`, the subplot factor `Prod.snd`, and the
  cells `(p, j) ↦ (t p, j)` (`Function.prod`). The strata `S₀, …, S₅`
  (`splitPlotStrata t B`) are `𝟙`, the effect space of the whole-plot factor, the whole-plot
  error space `nestedSpace` of the whole plots within the whole-plot factor, the effect space of
  the subplot factor, the interaction space, and the subplot error space, the orthogonal
  complement of `V_W ⊔ V_cells`.
- **Random effects as coordinates.** The effects and errors of a model are the coordinates of one
  random vector `Z` on a sum type: `A ⊕ B ⊕ ι` for the nested model, `W ⊕ W × B` for the split
  plot. For the exact laws `Z` has law `stdGaussian`; for the second-order statements `Z` is white
  noise of variance `1` (`IsCenteredWithCovariance Z id`), whose coordinates are uncorrelated with
  variance `1` but need not be independent. Standard deviations are real numbers of any sign;
  only their squares enter. `σ ≠ 0` is assumed wherever the error is divided by `σ²`.
- **Laws.** `χ²(k; λ)`, `F(k, ν; λ)`, `F(k, ν)` and `t(ν)` are Tau Ceti's
  `noncentralChiSquaredMeasure`, `noncentralFMeasure`, `fisherSnedecorMeasure` and
  `studentTMeasure`, with real degrees; `χ²(0; 0)` is the Dirac mass at `0`, and the `F` and `t`
  measures are the zero measure when a degree is not positive, so every `F` or `t` statement
  assumes positive degrees.
- **Degrees of freedom** enter the laws as real numbers (`(a : ℝ) * ((n : ℝ) − 1)`), so no
  natural-number subtraction enters a law. Dimensions are natural numbers; their formulas are
  stated where every level occurs, so `a − 1`, `n − 1`, `b − 1` do not truncate. A mean square
  divides by its real degrees, and is `0` when they vanish (`x/0 = 0`).
- **Projection sums.** If `U ⟂ V` then `P_{U ⊔ V} = P_U + P_V`: the vector `P_U x + P_V x` lies in
  `U ⊔ V`, and `x − P_U x − P_V x` is orthogonal to `U` and to `V` because `P_U P_V = 0`
  (`Submodule.IsOrtho.starProjection_comp_starProjection`), so it is the projection by
  `Submodule.eq_starProjection_of_mem_of_inner_eq_zero`. Routes use this without comment.

## Layer 1: nested factors

### 1.1 Nesting is refinement

Definitions: `IsNestedIn`, `nestedSpace`, `nestedSS` (see the Conventions).

- **Refinement** (`factorSpace_le_iff_and_nestedSpace`). For factors `f : ι → A` and
  `g : ι → B` on any finite `ι`: `V_f ≤ V_g` if and only if `g` is nested in `f`. In that case,
  for any group sizes, `dim nestedSpace f g = m_g − m_f`, and for every `y`,
  `‖P_{nestedSpace f g} y‖² = nestedSS f g y = betweenSS g y − betweenSS f y`.

(Proved here; Oehlert, §12.1, pp. 279–282, defines nesting, counts the degrees of freedom of a
nested term as its number of effects minus the degrees of freedom above it, p. 281, and computes
the nested sum of squares by subtracting the sum of squares of `A` from that of the groups
`j(i)`, p. 282, for balanced data.)
Route. If `g` is nested in `f`, a vector `i ↦ h (f i)` equals `i ↦ h' (g i)` with
`h' (g i) = h (f i)`, well defined by nesting; so `V_f ≤ V_g`. Conversely, if `V_f ≤ V_g` and
`g i = g j`, the indicator vector of the level `f i` of `f` lies in `V_g`, so it takes the same
value `1` at `i` and at `j`, and `f j = f i`. For the rest, if `ι` is empty every term is `0`.
Otherwise TwoWayAnovaAndBalancedDesigns, 1.2, for the family made of `f` alone (pairwise
proportional, having one member) gives `(P_{𝟙 ⊔ V_f} y)ᵢ = ȳ_{f i}` and
`dim (𝟙 ⊔ V_f) = 1 + (m_f − 1) = m_f`; since `𝟙 ≤ V_f`, this is `P_{V_f}` and `dim V_f`. The
same holds for `g`. As `V_f ≤ V_g`, `V_g` is the orthogonal sum of `V_f` and
`nestedSpace f g` (`Submodule.sup_orthogonal_inf_of_hasOrthogonalProjection`), so
`dim nestedSpace f g = m_g − m_f` (`Submodule.finrank_add_inf_finrank_orthogonal`) and
`P_{nestedSpace f g} = P_{V_g} − P_{V_f}`, whose coordinates are `ȳ_{g i} − ȳ_{f i}`; its squared
length is `nestedSS f g y`. Finally `P_{V_g} y − ȳ 1` is the orthogonal sum of
`P_{nestedSpace f g} y` and `P_{V_f} y − ȳ 1 ∈ V_f`, and `‖P_{V_g} y − ȳ 1‖² = betweenSS g y`,
`‖P_{V_f} y − ȳ 1‖² = betweenSS f y` from the coordinates; Pythagoras gives the last identity.

*Needs:* TwoWayAnovaAndBalancedDesigns 1.2; Mathlib
`Submodule.sup_orthogonal_inf_of_hasOrthogonalProjection`,
`Submodule.finrank_add_inf_finrank_orthogonal`, `Submodule.norm_sq_eq_add_norm_sq_starProjection`.

**Checks.**

- Six observations, groups of `g` `{1, 3}`, `{5}`, `{2, 4, 9}`, the first two inside one level of
  `f` and the third inside another: `ȳ_g = 2, 5, 5`, `ȳ_f = 3, 5`, `ȳ = 4`;
  `nestedSS = 2 · 1 + 1 · 4 + 3 · 0 = 6`, `betweenSS g = 12`, `betweenSS f = 6`, dimension
  `3 − 2 = 1`; with `withinSS g = 28` the total `∑ (yᵢ − ȳ)² = 40 = 6 + 6 + 28`.
- Exact rational checks of the dimension and of both identities on 25 random unbalanced nested
  layouts with up to nine observations, and of the failure of `V_f ≤ V_g` for a non-nested pair.

### Examples

- `f` constant: `V_f = 𝟙` and `nestedSS f g = betweenSS g`, the one-way layout of
  GaussianLinearModels, 4.1.
- Fixed effects, any group sizes: for `ι` nonempty, `Yᵢ = m (g i) + σ Zᵢ` with `Z` standard
  Gaussian and `σ ≠ 0`, the effect space `E_f`, the nested space and `V_gᗮ` are pairwise
  orthogonal of dimensions `m_f − 1`, `m_g − m_f` and `N − m_g`, with squared projections
  `betweenSS f y`, `nestedSS f g y` (1.1) and `withinSS g y`. GaussianLinearModels 3.2 applied to
  `Y/σ` then makes `betweenSS f Y/σ²`, `nestedSS f g Y/σ²`, `withinSS g Y/σ²` independent
  noncentral chi-squared variables, the last central since the mean lies in `V_g`, and
  GaussianLinearModels 3.6 gives the exact `F` laws of the nested term and of `f` against the
  within-`g` error whenever their degrees are positive. No balance is needed; the random model
  needs it (see Layer 2).

### Dependencies

1.1 uses TwoWayAnovaAndBalancedDesigns 1.2.

## Layer 2: the balanced two-stage nested model

In this layer `g : ι → B` is nested in `f : ι → A`, every level of `g` has `n ≥ 1` observations,
every level of `f` has `cn` observations with `c ≥ 1`, and `A` is nonempty. Then every level
occurs, each level of `f` contains exactly `c` levels of `g` (its count `cn` is a sum of counts
`n`), `|B| = ac` and `N = acn`; so `|B| − a = a(c − 1)` and `N − |B| = ac(n − 1)`. The
observation is `Y = nestedModel f g μA σA σB σ Z`, that is
`Yᵢ = μA (f i) + σA Z_{f i} + σB Z_{g i} + σ Zᵢ`; `μA` constant is the random model, `σA = 0` the
mixed model with fixed `A` and random `B(A)`. Write `μᵢ = μA (f i)`, `τA = σ² + nσB² + cnσA²`,
`τB = σ² + nσB²`, and `N_{fg}` for `nestedSpace f g`.

### 2.1 Second-order structure and expected mean squares

Definitions: `nestedModel`; `msNested f g y = nestedSS f g y/(|B| − a)`.

- **Expected mean squares** (`isCenteredWithCovariance_nestedModel`). For white noise `Z` of
  variance `1`: the centred observation `nestedModel f g 0 σA σB σ Z` has covariance operator
  `σ² id + nσB² P_{V_g} + cnσA² P_{V_f}`; `E betweenSS f Y = (a − 1)τA + betweenSS f μ`,
  `E nestedSS f g Y = (|B| − a)τB` and `E withinSS g Y = (N − |B|)σ²`. For `c, n ≥ 2`,
  `E[(MS_{B(A)} − MS_E)/n] = σB²` and `E MS_E = σ²`, with `MS_E = msWithin g Y`. For `a, c ≥ 2` and
  `μA` constant, `E[(MS_A − MS_{B(A)})/(cn)] = σA²`, with `MS_A = msBetween f Y`.

(Proved here; Oehlert, §12.1, Display 12.1, p. 281, states the expected mean squares of a
fully nested random design, and Display 12.2, p. 282, the estimates.) Route. Let `L` be the
linear map `z ↦ nestedModel f g 0 σA σB σ z` and `1_ℓ` the indicator vector of a level `ℓ`. Its
adjoint has coordinates `σA ⟪u, 1_a⟫` at `Sum.inl a`, `σB ⟪u, 1_b⟫` at `Sum.inr (Sum.inl b)` and
`σ uᵢ` at `Sum.inr (Sum.inr i)`. The vector `LZ` is square integrable
(`MemLp.continuousLinearMap_comp`), `E ⟪u, LZ⟫ = E ⟪L†u, Z⟫ = 0` and
`E ⟪u, LZ⟫⟪v, LZ⟫ = ⟪L†u, L†v⟫ = σA² ∑_a ⟪u, 1_a⟫⟪v, 1_a⟫ + σB² ∑_b ⟪u, 1_b⟫⟪v, 1_b⟫ + σ² ⟪u, v⟫`.
The `1_a` are pairwise orthogonal, span `V_f` and have squared length `cn`, so the first sum is
`cn ⟪u, P_{V_f} v⟫`; likewise the second is `n ⟪u, P_{V_g} v⟫`. This is the covariance. With
`V_f = 𝟙 ⊕ E_f` and `V_g = V_f ⊕ N_{fg}` (1.1) the covariance operator is
`S = τA (P_𝟙 + P_{E_f}) + τB P_{N_{fg}} + σ² P_{V_gᗮ}`. By GaussianLinearModels, 2.2, with the
mean `μ`, `E ‖P_K Y‖² = trace (P_K S) + ‖P_K μ‖²`, and `trace (P_K S) = τ_K dim K` for each of
these four orthogonal pieces (`LinearMap.IsProj.trace`). The dimensions are `a − 1`, `|B| − a`
(1.1) and `N − |B|`; the squared projections are `betweenSS f y` (the coordinates of
`P_{E_f} y` are `ȳ_{f i} − ȳ`), `nestedSS f g y` (1.1) and `withinSS g y` (the coordinates of
`y − P_{V_g} y` are `yᵢ − ȳ_{g i}`); `μ ∈ V_f` gives `P_{N_{fg}} μ = P_{V_gᗮ} μ = 0` and
`‖P_{E_f} μ‖² = betweenSS f μ`. The sums of squares are quadratic in the square-integrable `Y`,
so integrable; the estimates divide by `n`, `|B| − a = a(c − 1) > 0`, `N − |B| = ac(n − 1) > 0`
and `a − 1 > 0` where assumed. For the last one, `betweenSS f μ = 0` when `μA` is constant, and
`(τA − τB)/(cn) = σA²`.

*Needs:* 1.1; GaussianLinearModels 2.1 (definition), 2.2; TwoWayAnovaAndBalancedDesigns 1.2;
Mathlib `LinearMap.IsProj.trace`, `MemLp.continuousLinearMap_comp`.

**Checks.**

- Exact rational checks of the covariance, of its form `∑ τ P` over the four strata and of the
  three expectations (symbolic in `σA`, `σB`, `σ`, with a nonconstant `μA`), and of the
  unbiasedness, on layouts `(a, c, n)` = `(1, 1, 1)`, `(1, 2, 3)`, `(2, 1, 2)`, `(2, 2, 1)`,
  `(2, 3, 2)`, `(3, 2, 2)` with observations in shuffled order.
- `c = 1`: each level of `f` is one level of `g`, `nestedSS = 0` and `|B| − a = 0`. `n = 1`:
  `withinSS g = 0` and `N − |B| = 0`. A nonempty `A` is needed: with `A` empty, `ι` and `B` are
  empty and `E betweenSS = 0` while `(a − 1)τA = −τA`.
- Balance is needed for the strata form: three observations, one level of `f`, levels of `g` of
  sizes `1` and `2`, `σA = 0`, `σB = σ = 1`: the covariance `[[2, 0, 0], [0, 2, 1], [0, 1, 2]]` is not a
  combination of `P_𝟙`, `P_{V_g} − P_𝟙` and `P_{V_gᗮ}` (the linear system has no solution).

### 2.2 Exact laws and the nested `F` tests

- **Laws** (`hasLaw_pi_sumsOfSquares_nestedModel`). For `Z` standard Gaussian and `σ ≠ 0`,
  `(betweenSS f Y/τA, nestedSS f g Y/τB, withinSS g Y/σ²)` has the product law of
  `χ²(a − 1; betweenSS f μ/τA)`, `χ²(|B| − a)` and `χ²(N − |B|)`. For `a, c ≥ 2`,
  `(MS_A/MS_{B(A)})/(τA/τB)` has the law `F(a − 1, |B| − a; betweenSS f μ/τA)`; for `c, n ≥ 2`,
  `(MS_{B(A)}/MS_E)/(τB/σ²)` has the law `F(|B| − a, N − |B|)`.

(Proved here; Oehlert, §12.1, p. 281: "The denominator for any term is the term immediately
below it.") Route. `Y` is the image of `Z` under an affine continuous map, so its law `ν` is
Gaussian (`isGaussian_map` and the translation instance), with mean `μ`
(`integral_id_stdGaussian`). A standard Gaussian vector is white noise of variance `1`: it is
square integrable (`IsGaussian.memLp_two_id`), centred, and
`E ⟪u, Z⟫⟪v, Z⟫ = ⟪u, v⟫` (`covarianceBilin_stdGaussian` with `covarianceBilin_apply`). So 2.1
applies, and `covarianceBilin ν u v = E ⟪u, Y − μ⟫⟪v, Y − μ⟫ = ⟪u, S v⟫` with `S` the sum over
the four strata `𝟙`, `E_f`, `N_{fg}`, `V_gᗮ` found in its route, with weights `τA`, `τA`, `τB`,
`σ²`, all positive because `σ ≠ 0`. The strata lemma, RandomEffectsAndVarianceComponents 1.1,
gives independent `‖P_K Y‖²/τ_K` with laws `χ²(dim K; ‖P_K μ‖²/τ_K)`. The last three coordinates
are the statement: the image of a product of probability measures under restriction to some
coordinates is their product (`Measure.pi_eq` on boxes), the norms and dimensions are those of
2.1, and the noncentralities on `N_{fg}` and `V_gᗮ` vanish
(`noncentralChiSquaredMeasure_zero_noncentrality`). For the `F` laws, coordinates of a product
law are independent, and Tau Ceti's `hasLaw_noncentralF_of_noncentralChiSquared` (degrees
`a − 1` and `a(c − 1)` positive) gives the law of
`(SS_A/τA/(a − 1))/(SS_{B(A)}/τB/(|B| − a))`, which equals `(MS_A/MS_{B(A)})/(τA/τB)` everywhere
(both vanish when `SS_{B(A)} = 0`); likewise `hasLaw_fisherSnedecor_of_chiSquared` for the second.

*Needs:* 2.1; RandomEffectsAndVarianceComponents 1.1; Tau Ceti
`noncentralChiSquaredMeasure_zero_noncentrality`, `hasLaw_noncentralF_of_noncentralChiSquared`,
`hasLaw_fisherSnedecor_of_chiSquared`; Mathlib `isGaussian_map`, `integral_id_stdGaussian`,
`IsGaussian.memLp_two_id`, `covarianceBilin_stdGaussian`, `covarianceBilin_apply`,
`Measure.pi_eq`, `indepFun_iff_map_prod_eq_prod_map_map`.

**Checks.**

- Simulated (`2·10⁴` draws) for `a = 3`, `c = 4`, `n = 2`, `μA = (0, 0.8, −0.4)`, `σA = 0.9`,
  `σB = 1.1`, `σ = 1`: `SS_A/τA` and the scaled `F` ratio of `A` over `B(A)` pass
  Kolmogorov–Smirnov tests against their noncentral laws; the scaled ratio of `B(A)` over the
  error, simulated again with `10⁵` draws for three seeds, gives `p = 0.09`, `0.46`, `0.15`.
- Testing `A` against the error instead of `B(A)` is wrong whenever `σB ≠ 0`: the expectation
  of `MS_{B(A)}` is `τB > σ²`.

### Examples

- Oehlert's baby carrots, §12.1, p. 279: three brands, four jars per brand, two samples per jar:
  `a = 3`, `c = 4`, `n = 2`, degrees `2`, `9`, `12`, and expected mean squares
  `σ² + 2σB² + 8σA²`, `σ² + 2σB²`, `σ²`; the test of `σA² = 0` is `MS_A/MS_{B(A)}` on `2` and `9`
  degrees, and the test of `σB² = 0` is `MS_{B(A)}/MS_E` on `9` and `12`.
- `σA = 0` and `μA` not constant: brand fixed, jars random; the test of equal brand means still
  uses `MS_{B(A)}`, with noncentrality `betweenSS f μ/(σ² + nσB²)`.

### Dependencies

2.1 uses 1.1, GaussianLinearModels 2.2 and TwoWayAnovaAndBalancedDesigns 1.2; 2.2 uses 2.1 and
RandomEffectsAndVarianceComponents 1.1.

## Layer 3: the split-plot design

In this layer `A` and `B` are nonempty, the whole plots are completely randomized (no blocks):
`t : W → A` gives every whole-plot treatment to `n ≥ 1` whole plots, and the observation is `Y = splitPlotModel t m ση σ Z`, that is
`Y_{p j} = m (t p, j) + ση Z_p + σ Z_{p j}`, with any cell means `m : A × B → ℝ`. Write
`μ_{p j} = m (t p, j)`, `τ₁ = σ² + bση²` and `S₀, …, S₅` for the strata.

### 3.1 The strata

Definitions: `splitPlotStrata`; `subplotErrorSS t y = ∑ (y_{p j} − ȳ_p − ȳ_{(t p, j)} + ȳ_{t p})²`.

- **Strata** (`splitPlotStrata_isOrtho_and_finrank`). The six strata are pairwise orthogonal and
  their supremum is the whole space; `V_W = S₀ ⊔ S₁ ⊔ S₂` and `V_cells = S₀ ⊔ S₁ ⊔ S₃ ⊔ S₄`; their
  dimensions are `1`, `a − 1`, `a(n − 1)`, `b − 1`, `(a − 1)(b − 1)` and `a(n − 1)(b − 1)`; and
  for every `y` the squared projections are `(∑ y)²/N`, `betweenSS` of the whole-plot factor,
  `nestedSS` of the whole plots within it, `betweenSS` of the subplot factor, `interactionSS`
  and `subplotErrorSS t y`.

(Proved here; Oehlert, §16.3, Example 16.1, p. 421, gives the strata as a Hasse diagram with these
degrees of freedom, and pp. 424–425 the split into variation between and within whole plots.)
Route. Every level of the whole-plot factor has `bn` observations, every whole plot `b`, every
subplot level `an` and every cell `n`. The whole-plot factor is a function of the whole plot, so
`V_A ≤ V_W` (1.1). The whole-plot and subplot factors have proportional frequencies
(`n · abn = bn · an`), and so do the whole plots and the subplot factor (`1 · abn = b · an`); so
`E_A ⟂ E_B` and `E_W ⟂ E_B` (TwoWayAnovaAndBalancedDesigns 1.1). Dimensions:
`dim V_A = a`, `dim V_W = an`, `dim V_B = b`, `dim V_cells = ab` (one-factor case of
TwoWayAnovaAndBalancedDesigns 1.2, as in 1.1), so `dim S₁ = a − 1`, `dim S₃ = b − 1`,
`dim S₂ = an − a` (1.1) and `dim S₄ = (a − 1)(b − 1)` (TwoWayAnovaAndBalancedDesigns 3.1).
Orthogonality: the effect spaces lie in `𝟙ᗮ`; `S₂ ⟂ V_A ⊇ 𝟙 + S₁`; `S₄ ⟂ V_A + V_B ⊇ 𝟙 + S₁ + S₃`;
`S₃ ⟂ V_W` because `E_B ⟂ 𝟙` and `E_B ⟂ E_W`; `S₄ ⟂ V_W` because a vector `v` of `S₄` depends only
on the cell and is orthogonal to `V_A`, so `n ∑_j v(a, j) = 0` for each `a`, and then
`⟪v, u⟫ = ∑_p u_p ∑_j v(t p, j) = 0` for `u ∈ V_W`; and `S₅` is orthogonal to `V_W ⊔ V_cells`,
which contains the others. Spans: `V_A = 𝟙 ⊕ S₁` and `V_W = V_A ⊕ S₂`; the additive space of the
two treatment factors is `𝟙 ⊕ S₁ ⊕ S₃` (TwoWayAnovaAndBalancedDesigns 1.2) and
`V_cells` is its orthogonal sum with `S₄`
(`Submodule.sup_orthogonal_inf_of_hasOrthogonalProjection`).
Hence `V_W ⊔ V_cells = S₀ ⊕ ⋯ ⊕ S₄`, of dimension `an + (b − 1) + (a − 1)(b − 1) = a(n + b − 1)`,
and `S₅` is its orthogonal complement, so the six span and `dim S₅ = abn − a(n + b − 1) =
a(n − 1)(b − 1)` (`Submodule.finrank_add_finrank_orthogonal`). Squared projections:
`P_{S₀} y = ȳ 1`; `‖P_{S₁} y‖² = betweenSS` (coordinates `ȳ_{t p} − ȳ`); `‖P_{S₂} y‖² = nestedSS`
(1.1); `‖P_{S₃} y‖² = betweenSS` of `B`; `‖P_{S₄} y‖² = interactionSS`
(TwoWayAnovaAndBalancedDesigns 3.1). For `S₅`: `P_{S₄} = P_{V_cells} − P_{V_A ⊔ V_B}` has
coordinates `ȳ_{(a, j)} − ȳ_a − ȳ_j + ȳ` (TwoWayAnovaAndBalancedDesigns 1.2 for the pair and for
the cells), so `(P_{V_W} + P_{S₃} + P_{S₄}) y` has coordinates `ȳ_p + ȳ_{(t p, j)} − ȳ_{t p}`, and
`y` minus it is `P_{S₅} y`, of squared length `subplotErrorSS t y`.

*Needs:* 1.1; TwoWayAnovaAndBalancedDesigns 1.1, 1.2, 3.1; Mathlib
`Submodule.sup_orthogonal_inf_of_hasOrthogonalProjection`,
`Submodule.finrank_add_finrank_orthogonal`, `Submodule.isOrtho_iff_inner_eq`.

**Checks.**

- Exact rational checks of orthogonality, spanning, the two sums of strata, the dimensions and
  the six squared projections, on layouts `(a, n, b)` = `(1, 1, 1)`, `(1, 2, 1)`, `(2, 1, 2)`,
  `(2, 2, 1)`, `(1, 1, 3)`, `(2, 2, 3)`, `(3, 2, 2)`, `(2, 3, 2)`, with the treatments given to
  the whole plots in shuffled order.
- Oehlert's Example 16.1, p. 421: `a = 2`, `b = 3`, `an = 10`, so `n = 5`: dimensions `1`, `1`,
  `8`, `2`, `2`, `16`, total `30 = abn`.
- `n = 1`: the whole-plot error space is `0`; `b = 1`: the subplot factor, interaction and
  subplot error spaces are `0`.

### 3.2 Covariance and expected mean squares

Definition: `splitPlotModel`.

- **Expected mean squares** (`isCenteredWithCovariance_splitPlotModel`). For white noise `Z` of
  variance `1`: the centred observation has covariance operator `σ² id + bση² P_{V_W}`, which
  equals `∑ₖ τₖ P_{Sₖ}` with `τ = (τ₁, τ₁, τ₁, σ², σ², σ²)`. The sums of squares of the whole-plot
  factor, the whole-plot error, the subplot factor, the interaction and the subplot error have
  means `(a − 1)τ₁ + betweenSS μ`, `a(n − 1)τ₁`, `(b − 1)σ² + betweenSS μ`,
  `(a − 1)(b − 1)σ² + interactionSS μ` and `a(n − 1)(b − 1)σ²`.

(Proved here; Oehlert, §16.3, pp. 420–421, gives the model and the two error terms.) Route. As
in 2.1 with `L z = splitPlotModel t 0 ση σ z`, whose adjoint has coordinates `ση ⟪u, 1_p⟫` at
`Sum.inl p` and `σ u_x` at `Sum.inr x`: the covariance is
`ση² ∑_p ⟪u, 1_p⟫⟪v, 1_p⟫ + σ² ⟪u, v⟫ = bση² ⟪u, P_{V_W} v⟫ + σ² ⟪u, v⟫`, the `1_p` being orthogonal
of squared length `b` and spanning `V_W`. By 3.1, `id = ∑ₖ P_{Sₖ}` and
`P_{V_W} = P_{S₀} + P_{S₁} + P_{S₂}`, which gives the strata form. Then GaussianLinearModels, 2.2,
with the mean `μ` gives `E ‖P_{Sₖ} Y‖² = τₖ dim Sₖ + ‖P_{Sₖ} μ‖²`; `μ ∈ V_cells`, which is
orthogonal to `S₂` and `S₅` (3.1), and the squared projections are those of 3.1.

*Needs:* 3.1; GaussianLinearModels 2.1 (definition), 2.2; Mathlib `LinearMap.IsProj.trace`,
`MemLp.continuousLinearMap_comp`.

**Checks.**

- Exact symbolic checks (in `σ`, `ση`) of the covariance, its strata form and the five
  expectations, with random rational cell means, on the eight layouts of 3.1.
- Oehlert, p. 419: split-plot comparisons are more precise than whole-plot comparisons; here
  exactly `σ² ≤ σ² + bση²`, with equality only when `ση = 0`.

### 3.3 Exact laws and the three `F` tests

- **Laws** (`hasLaw_pi_sumsOfSquares_splitPlot`). For `Z` standard Gaussian and `σ ≠ 0`: the
  sums of squares of the whole-plot factor and the whole-plot error divided by `τ₁`, and those of
  the subplot factor, the interaction and the subplot error divided by `σ²`, are independent with
  laws `χ²(a − 1; betweenSS μ/τ₁)`, `χ²(a(n − 1))`, `χ²(b − 1; betweenSS μ/σ²)`,
  `χ²((a − 1)(b − 1); interactionSS μ/σ²)` and `χ²(a(n − 1)(b − 1))`. For `n ≥ 2`: if `a ≥ 2`, the
  ratio of the mean squares of the whole-plot factor and the whole-plot error has the law
  `F(a − 1, a(n − 1); betweenSS μ/τ₁)`; if `b ≥ 2`, the ratio of the mean squares of the subplot
  factor and the subplot error has the law `F(b − 1, a(n − 1)(b − 1); betweenSS μ/σ²)`; if
  `a, b ≥ 2`, the interaction over the subplot error has the law
  `F((a − 1)(b − 1), a(n − 1)(b − 1); interactionSS μ/σ²)`.

(Proved here; Oehlert, §16.3, Example 16.1, p. 421, names the whole-plot error as the
denominator for `A` and the split-plot error as the denominator for `B` and the interaction;
Bilodeau, §4, Comment 3, p. 6, names the split-plot model as treatable by the same method,
without carrying it out.) Route. As in 2.2: `Y` has a Gaussian law `ν` with mean
`μ`, and by 3.2 (a standard Gaussian vector being white noise of variance `1`) its covariance is
`∑ₖ τₖ ⟪u, P_{Sₖ} v⟫`, with `τₖ > 0` since `σ ≠ 0`. RandomEffectsAndVarianceComponents 1.1
gives the product law of `χ²(dim Sₖ; ‖P_{Sₖ} μ‖²/τₖ)` for `(‖P_{Sₖ} Y‖²/τₖ)ₖ`; restricting to
`k = 1, …, 5` and using the dimensions and squared projections of 3.1 and `P_{S₂} μ = P_{S₅} μ = 0`
gives the first statement. For each `F` law the numerator and the denominator are independent
coordinates with the same divisor (`τ₁` for the whole-plot pair, `σ²` for the subplot pairs), so
the divisor cancels in the ratio of mean squares, and Tau Ceti's
`hasLaw_noncentralF_of_noncentralChiSquared` applies with the degrees positive by hypothesis.

*Needs:* 3.1, 3.2; RandomEffectsAndVarianceComponents 1.1; Tau Ceti
`noncentralChiSquaredMeasure_zero_noncentrality`, `hasLaw_noncentralF_of_noncentralChiSquared`;
Mathlib as in 2.2.

**Checks.**

- Simulated (`2·10⁴` draws) for `a = 3`, `n = 4`, `b = 4`, `σ = 1`, `ση = 1.3` and random cell
  means: the two error laws and the three noncentral `F` laws pass Kolmogorov–Smirnov tests
  (`p` from `0.15` to `0.75`).
- Testing the whole-plot factor against the subplot error is wrong when `ση ≠ 0`: by the first
  statement that ratio is `(τ₁/σ²) F(a − 1, a(n − 1)(b − 1))` under the null hypothesis; for
  `a = 3`, `n = 4`, `b = 4`, `ση/σ = 1.3`, `τ₁/σ² = 7.76`, and the nominal 5% test rejects with
  probability `0.653` (simulated `0.655`).
- `n = 1`: no whole-plot error; the whole-plot `F` law is excluded, and the subplot error has
  degree `0`.

### 3.4 Comparisons of treatment means

- **Variances** (`variance_splitPlotComparisons`). For white noise `Z` of variance `1`,
  coefficients `c` on the whole-plot treatments and `d` on the subplot levels, a treatment `a₀`
  and a subplot level `j₀`:
  `Var ∑_a c_a ȳ_a = τ₁ ∑ c²/(bn)`, `Var ∑_j d_j ȳ_j = (σ² ∑ d² + ση² (∑ d)²)/(an)`,
  `Var ∑_a c_a ȳ_{(a, j₀)} = (σ² + ση²) ∑ c²/n` and
  `Var ∑_j d_j ȳ_{(a₀, j)} = (σ² ∑ d² + ση² (∑ d)²)/n`. The within-cell sum of squares is
  `nestedSS + subplotErrorSS`, and its mean is `ab(n − 1)(σ² + ση²)`.

(Proved here; Oehlert, §12.7, Displays 12.6 and 12.7 and Table 12.1, model (c), pp. 299–303,
gives the rules for variances of means in mixed models, and §16.3, Example 16.5, p. 427, uses the
whole-plot and split-plot errors for standard errors.) Route. Each comparison is `⟪w, Y⟫` with
`w = ∑_a c_a 1_a/(bn)`, `∑_j d_j 1_j/(an)`, `∑_a c_a 1_{(a, j₀)}/n` and `∑_j d_j 1_{(a₀, j)}/n`
(indicator vectors of the levels, whose counts are `bn`, `an`, `n`, `n`). Its variance is
`E ⟪w, Y − μ⟫² = σ² ‖w‖² + bση² ‖P_{V_W} w‖²` by 3.2 (`variance_add_const`,
`variance_eq_integral`, the centred part having mean `0`). The plot averages of the four `w`
are `c_{t p}/(bn)`, `(∑ d)/(abn)`, `c_{t p}/(bn)` and
`(∑ d)/(bn)` on the plots of `a₀` (and `0` elsewhere), so `‖P_{V_W} w‖²` is `∑ c²/(bn)`,
`(∑ d)²/(abn)`, `∑ c²/(bn)` and `(∑ d)²/(bn)`, while `‖w‖²` is `∑ c²/(bn)`, `∑ d²/(an)`,
`∑ c²/n`, `∑ d²/n`. For the last part, the within-cell sum of squares is `‖P_{V_cellsᗮ} y‖²`
(one-factor case of TwoWayAnovaAndBalancedDesigns 1.3) and `V_cellsᗮ = S₂ ⊕ S₅` by 3.1; its mean
is `a(n − 1)τ₁ + a(n − 1)(b − 1)σ² = ab(n − 1)(σ² + ση²)` by 3.2.

*Needs:* 3.1, 3.2; TwoWayAnovaAndBalancedDesigns 1.3; Mathlib `variance_add_const`,
`variance_eq_integral`.

**Checks.**

- Exact symbolic checks of the four variances with random integer `c`, `d`, `a₀`, `j₀`, of the
  within-cell identity and of its mean, on the eight layouts of 3.1 (`n = 1` included, where both
  sides of the mean are `0`).
- The comparison at a fixed subplot level mixes the strata: its variance `(σ² + ση²) ∑ c²/n` lies
  between `σ² ∑ c²/n` and `τ₁ ∑ c²/n`. For `n ≥ 2` the within-cell mean square
  `withinSS/(ab(n − 1))`, which equals `(MS_WPE + (b − 1) MS_SPE)/b`, is unbiased for
  `σ² + ση²`.
- Oehlert, Example 16.5, pp. 426–427: whole plots are twelve subjects, `a = 4` anxiety–tension
  combinations with `n = 3` subjects each, `b = 4` memory types; `MS_WPE = 82.5/8 = 10.3125` and
  `MS_SPE = 52.167/24 = 2.1736`. The standard error of a difference of two type means
  (`d = (1, −1, 0, 0)`, `an = 12`) is `√(2.1736 · 2/12) = 0.602`, and of two whole-plot treatment
  means (`bn = 12`) `√(10.3125 · 2/12) = 1.311`, as printed.

### 3.5 Exact Student laws

- **Student laws** (`hasLaw_studentT_splitPlotContrast`). For `Z` standard Gaussian, `σ ≠ 0`
  and `n ≥ 2`: for every nonzero `v` in the effect space of the whole-plot factor,
  `(⟪v, Y⟫ − ⟪v, μ⟫)/(‖v‖ √(nestedSS Y/(a(n − 1))))` has the law `t(a(n − 1))`; if `b ≥ 2`, for
  every nonzero `v` in `V_cells ⊓ V_Wᗮ`,
  `(⟪v, Y⟫ − ⟪v, μ⟫)/(‖v‖ √(subplotErrorSS Y/(a(n − 1)(b − 1))))` has the law
  `t(a(n − 1)(b − 1))`.

(Proved here; Oehlert, §12.7, p. 299, and §16.3, p. 426: contrasts at the whole-plot level use
the whole-plot error with its degrees of freedom, those at the split-plot level the split-plot
error.) Route. Let `T = ∑ₖ √τₖ P_{Sₖ}`, a self-adjoint continuous linear map, and `ν'` the image
of `stdGaussian` under `z ↦ μ + T z`: it is Gaussian with mean `μ` and covariance
`⟪T u, T v⟫ = ∑ₖ τₖ ⟪u, P_{Sₖ} v⟫` (`covarianceBilin_map_const_add`, `covarianceBilin_map`,
`covarianceBilin_stdGaussian`; the `P_{Sₖ}` are orthogonal idempotents by 3.1). By 3.2, as in
3.3, the law `ν` of `Y` has the same mean and covariance, so `ν = ν'` (`IsGaussian.ext`) and
the statistic has the law of its value at `μ + T Z'`, `Z'` standard Gaussian (`HasLaw.comp`).
For `v ∈ S₁` and the stratum `S₂` (both of weight `τ₁`): `⟪v, T Z'⟫ = √τ₁ ⟪v, Z'⟫`, and
`P_{S₂}(μ + T Z') = √τ₁ P_{S₂} Z'` since `P_{S₂} μ = 0`; so the statistic equals
`⟪v, Z'⟫/(‖v‖ √(‖P_{S₂} Z'‖²/dim S₂))` (`τ₁ > 0`, `‖P_{S₂} ·‖²` is `nestedSS` by 3.1 and
`dim S₂ = a(n − 1) ≥ 1`). GaussianLinearModels, 3.5, with mean `0`, `σ = 1`, `M = S₂`, `a = v`
(orthogonal to `S₂`) and `t₀ = 0` gives the noncentral `t` law with noncentrality `0`, which is
`t(a(n − 1))` (`noncentralTMeasure_zero_noncentrality`). For the second statement,
`V_cells ⊓ V_Wᗮ = S₃ ⊕ S₄` by 3.1, of weight `σ²`, and the same argument runs with `S₅`, of
dimension `a(n − 1)(b − 1) ≥ 1`.

*Needs:* 3.1, 3.2; GaussianLinearModels 3.5; Tau Ceti `noncentralTMeasure_zero_noncentrality`;
Mathlib `IsGaussian.ext`, `covarianceBilin_map`, `covarianceBilin_map_const_add`,
`covarianceBilin_stdGaussian`, `integral_id_stdGaussian`, `HasLaw.comp`.

**Checks.**

- Simulated (`2·10⁴` draws, the layout and parameters of the 3.3 Check): the whole-plot contrast
  `c = (1, −2, 1)` and the subplot contrast `d = (1, 0, −1, 0)` inside one whole-plot treatment
  pass Kolmogorov–Smirnov tests against `t(9)` and `t(27)` (`p = 0.97`, `0.17`).
- For `b ≥ 2`, a comparison of whole-plot treatments at a fixed subplot level with `∑ c = 0`
  and `c ≠ 0` has nonzero components in `S₁` and in `S₄`, of weights `τ₁` and `σ²`, so its
  coefficient vector lies in neither space of 3.5.

### Examples

- The comparisons of 3.4 with `∑ c = 0` are `⟪w, Y⟫` with `w ∈ S₁`; those of subplot levels with
  `∑ d = 0`, overall or inside one whole-plot treatment, have `w ∈ S₃ ⊕ S₄ = V_cells ⊓ V_Wᗮ`; 3.5
  gives their exact `t` intervals with the standard errors of 3.4 estimated by `MS_WPE` and
  `MS_SPE`.
- With several whole-plot or subplot factors (Oehlert, Examples 16.2, 16.3), taking `A` or `B`
  to be the product of their level types gives the combined tests of 3.3, as for the four
  anxiety–tension combinations of 3.4; their split into main effects and interactions is not
  stated here.

### Dependencies

3.1 uses 1.1 and TwoWayAnovaAndBalancedDesigns 1.1, 1.2, 3.1; 3.2 uses 3.1 and
GaussianLinearModels 2.2; 3.3 uses 3.1, 3.2 and RandomEffectsAndVarianceComponents 1.1; 3.4 uses
3.1, 3.2 and TwoWayAnovaAndBalancedDesigns 1.3; 3.5 uses 3.1, 3.2 and GaussianLinearModels 3.5.

## Layer 4: repeated measures

In this layer the layout is that of Layer 3 with `n ≥ 2`, and `Y` has a Gaussian law `ν` with
mean `μ_{p j} = m (t p, j)` and covariance `⟪u, C v⟫ = ∑_p ∑_{j, j'} u_{p j} S_{j j'} v_{p j'}`:
the subjects `p` are independent and the measurements of one subject have covariance matrix
`S`. Write `s = ∑_{j, j'} S_{j j'}`.

### 4.1 Between and within subjects

- **Laws** (`hasLaw_repeatedMeasures`). If `a ≥ 2` and `s > 0`, the ratio of the mean squares
  of the whole-plot factor and the whole-plot error has the law
  `F(a − 1, a(n − 1); betweenSS μ/(s/b))`, for every `S`. If `b ≥ 2` and, for some `κ > 0`,
  `S_{j j} + S_{j' j'} − 2 S_{j j'} = 2κ` for all `j ≠ j'` (the Huynh–Feldt condition), the ratio
  of the mean squares of the subplot factor and the subplot error has the law
  `F(b − 1, a(n − 1)(b − 1); betweenSS μ/κ)`, and if moreover `a ≥ 2` the interaction over the
  subplot error has the law `F((a − 1)(b − 1), a(n − 1)(b − 1); interactionSS μ/κ)`.

(Proved here. Oehlert, §16.6, pp. 439–440, states that under the Huynh–Feldt condition the
split-plot analysis of repeated measures is appropriate, that compound symmetry implies it,
and that two repeated measures always satisfy it.) Route. *Between.* Let `Q = P_{V_W}`, with
`(Q u)_{p j} = ū_p`, the mean of `u` over the subject `p`. The law `ν.map Q` of `Q Y` is Gaussian
with mean `Q μ` and covariance `C(Q u, Q v) = s ∑_p ū_p v̄_p = (s/b) ⟪u, Q v⟫`
(`covarianceBilin_map`, `IsGaussian.memLp_two_id`, `Q` self-adjoint), and
`Q = P_{S₀} + P_{S₁} + P_{S₂}` by 3.1. The strata lemma, RandomEffectsAndVarianceComponents 1.1,
with these three strata and the weight `s/b > 0`, gives independent
`‖P_{Sₖ} Q Y‖²/(s/b)` with laws `χ²(dim Sₖ; ‖P_{Sₖ} Q μ‖²/(s/b))`. Since `P_{Sₖ} Q = P_{Sₖ}` for
`k ≤ 2` and `P_{S₂} μ = 0`, 3.1 identifies `betweenSS` and `nestedSS` with noncentralities
`betweenSS μ/(s/b)` and `0`, and Tau Ceti's `hasLaw_noncentralF_of_noncentralChiSquared` gives
the `F` law, the divisor cancelling. *Within.* Put `k_j = (S_{j j} − κ)/2`. For `j ≠ j'` the
hypothesis gives `S_{j j'} = k_j + k_{j'}`, and `S_{j j} = κ + 2k_j`, so
`S = κ I + k 1ᵀ + 1 kᵀ` with `k = (k_j)_j`. Let `R = P_{V_Wᗮ} = id − Q`; for every `u`, `R u`
sums to `0` over each subject. So
`C(R u, R v) = ∑_p (R u)_pᵀ S (R v)_p = κ ⟪R u, R v⟫ = κ ⟪u, R v⟫`, the terms in
`k 1ᵀ + 1 kᵀ` vanishing, and `R = P_{S₃} + P_{S₄} + P_{S₅}` by 3.1. So the law `ν.map R` of
`R Y` is Gaussian with mean `R μ` and covariance `κ ∑_{k = 3, 4, 5} ⟪u, P_{Sₖ} v⟫`
(`covarianceBilin_map`, `R` self-adjoint), although the covariance of `Y` itself is in general
not a combination of strata projections. The strata lemma, applied to `R Y` with these three
strata and the weight `κ`, gives independent `‖P_{Sₖ} R Y‖²/κ = ‖P_{Sₖ} Y‖²/κ`, `k = 3, 4, 5`
(`P_{Sₖ} R = P_{Sₖ}` for `k ≥ 3`), with noncentralities `‖P_{Sₖ} R μ‖²/κ = ‖P_{Sₖ} μ‖²/κ`, of which
the last is `0`; 3.1 identifies them, and `hasLaw_noncentralF_of_noncentralChiSquared` gives the two `F` laws.

*Needs:* 3.1; RandomEffectsAndVarianceComponents 1.1; Tau Ceti
`hasLaw_noncentralF_of_noncentralChiSquared`, `noncentralChiSquaredMeasure_zero_noncentrality`;
Mathlib `isGaussian_map`, `covarianceBilin_map`, `IsGaussian.memLp_two_id`,
`ContinuousLinearMap.integral_comp_comm`, `HasLaw.comp`.

**Checks.**

- Compound symmetry `S = ση² 11ᵀ + σ² I` is the model of 3.3:
  `S_{j j} + S_{j' j'} − 2 S_{j j'} = 2σ²`, so `κ = σ²`, and `s/b = σ² + bση² = τ₁`; the laws are
  those of 3.3.
- `b = 2`: the condition is the single equation `S₁₁ + S₂₂ − 2S₁₂ = 2κ`, so it holds for every
  `S` with `S₁₁ + S₂₂ − 2S₁₂ > 0`, with that value of `κ`.
- The condition is weaker than compound symmetry: `S = 6I + k 1ᵀ + 1 kᵀ` with `k = (0, 1, 2, 3)`
  has unequal variances `6, 8, 10, 12` and satisfies it with `κ = 6`. Simulated (`2·10⁴` draws,
  `a = 3`, `n = 4`, `b = 4`): the between and the two within `F` laws pass Kolmogorov–Smirnov
  tests (`p = 0.36`, `0.61`, `0.96`).
- Without the condition the within test is not exact: for `S_{j j'} = ρ^{|j − j'|}` with
  `ρ = 1/2`, `b = 3`, the variances of differences of measurements `(1, 2)`, `(1, 3)`, `(2, 3)`
  are `1`, `3/2`, `1`. With `ρ = 0.9`, `b = 4`, the nominal 5% test of the subplot factor
  rejected `7.0%` of `2·10⁴` simulated null samples, while the between test still passed
  (`p = 0.50`).

### Examples

- Oehlert, §16.6, p. 439: thirty infants (subjects) given one of three formulas (whole-plot
  treatment) and weighed at several ages (subplot levels); 4.1 says the formula test needs
  nothing about the covariance of the weighings, and the time tests are exact under the
  Huynh–Feldt condition.

### Dependencies

4.1 uses 3.1 and RandomEffectsAndVarianceComponents 1.1.

## Scope and ownership

**Owned here.** Nesting as refinement of factor spaces and the nested sum of squares for any
group sizes (Layer 1); the balanced two-stage nested model with
fixed or random top stage, its expected mean squares, estimates and exact laws (Layer 2); the
strata, covariance, expected mean squares, exact laws and `F` tests, comparison variances and
Student laws of the split-plot design (Layer 3); the between-subject and Huynh–Feldt
within-subject laws of repeated measures (Layer 4). The definitions `IsNestedIn`, `nestedSpace`,
`nestedSS`, `nestedModel`, `msNested`, `splitPlotStrata`, `subplotErrorSS` and `splitPlotModel`
are owned here.

**Taken from other roadmaps and not restated.** From GaussianLinearModels:
`IsCenteredWithCovariance` (2.1) and `groupMean`, `withinSS`, `betweenSS` (4.1), copied verbatim;
means of quadratic forms (2.2) and the studentized linear functional (3.5); Cochran's theorem
with a mean (3.2) and the variance ratio (3.6) give the fixed-effects Example of Layer 1. Its scope leaves random effects and variance
components out. From TwoWayAnovaAndBalancedDesigns: `factorSpace`, `effectSpace` (1.1),
`interactionSpace`, `interactionSS` (3.1), copied verbatim; the orthogonality criterion (1.1),
the additive decomposition and its sums of squares (1.2, 1.3) and the interaction space (3.1).
From RandomEffectsAndVarianceComponents: `msBetween`, `msWithin` (2.1), copied verbatim, and the
strata lemma (1.1). Its two-way random and mixed models (Layer 4 there) cross two factors; the
nested and split-plot layouts are not treated there.

**Not treated.** Fully nested designs with three or more random stages, whose expected mean
squares Oehlert gives in Display 12.1: the strata are the successive nested spaces and the same
route applies, but no statement is made here. Unbalanced random nested models and staggered
nested designs (Oehlert, §12.8–12.9), where the covariance leaves the span of the strata
projections (Check of 2.1) and no exact laws are stated. Blocked whole plots, split-split plots,
other generalizations and crossover designs (Oehlert, Example 16.4, §16.4, §16.5, §16.7).
Satterthwaite tests and
degrees of freedom for comparisons that mix strata, and the Greenhouse–Geisser and Huynh–Feldt
corrections, which are approximations; 3.4 gives the exact variance and an unbiased estimate
only. The converse of 4.1 (that the within-subject `F` tests are exact only under the Huynh–Feldt
condition), whose proof is not given here. Testing the Huynh–Feldt condition (Mauchly's test).
The fixed-effects laws of nested factors are an Example of Layer 1, not a target: they are
GaussianLinearModels 3.2 and 3.6 on the subspaces of 1.1.

**Prior formal work.** Pinned Mathlib and Tau Ceti and Tau Ceti's current main state no nested
factor, split plot or repeated-measures analysis, and no roadmap on main mentions nested designs,
split plots, whole plots or repeated measures. Public Lean libraries, none of them a dependency
of Tau Ceti, contain the following related statements.

- facebookresearch/atlas-lean (commit `9b10bd321`),
  `MathlibExt/Probability/Statistics/ANOVA/NestedProjector.lean`: `sum_sq_split_nested`,
  `hasLaw_increment_chiSq`, `hasLaw_residual_chiSq`, `indepFun_increment_residual`, the
  Pythagorean split and the independent chi-squared laws for one pair of nested subspaces with
  identity covariance; and `MathlibExt/Probability/Statistics/LinearModel/NestedF.lean`:
  `hasLaw_nestedFStatistic`, the `F` law of a restriction to a nested sub-model. These are the
  subspace forms of the fixed-effects Example of Layer 1; the factor-space criterion of 1.1,
  random effects, split plots and repeated measures are not there.
- JakobPeterlin/exact_LMM_GOF (commit `6345d5d47`), `lean/ResidualProcesses/`:
  `BalancedIncidenceProjection.lean` (balanced group-mean projections) and
  `OPExactCalibration.lean` (`blockConstant_of_nested`, residual calibration for nested random
  intercepts); JakobPeterlin/multi_level_LMM_GOF (commit `0080199e1`),
  `lean/Paper0/BalancedRanks.lean` (`nested_rank`, the rank of a nested intercept-and-slope
  design). Matrix algebra for residual tests; no laws of nested sums of squares.

## Exact supplier contracts

### From Mathlib

- `Submodule.sup_orthogonal_inf_of_hasOrthogonalProjection` (`K₁ ≤ K₂` gives
  `K₁ ⊔ (K₁ᗮ ⊓ K₂) = K₂`) (`Mathlib/Analysis/InnerProductSpace/Projection/Submodule.lean`);
  `Submodule.finrank_add_inf_finrank_orthogonal`, `Submodule.finrank_add_finrank_orthogonal`
  (`Projection/FiniteDimensional.lean`); `Submodule.norm_sq_eq_add_norm_sq_starProjection`,
  `Submodule.IsOrtho.starProjection_comp_starProjection`,
  `Submodule.eq_starProjection_of_mem_of_inner_eq_zero` (`Projection/Basic.lean`);
  `Submodule.isOrtho_iff_inner_eq` (`Mathlib/Analysis/InnerProductSpace/Orthogonal.lean`).
- `LinearMap.IsProj.trace` (`Mathlib/LinearAlgebra/Trace.lean`);
  `MeasureTheory.MemLp.continuousLinearMap_comp`; `ContinuousLinearMap.integral_comp_comm`.
- `ProbabilityTheory.IsGaussian.ext` (`Gaussian/CharFun.lean`); `ProbabilityTheory.isGaussian_map`
  (`Gaussian/Basic.lean`); `ProbabilityTheory.IsGaussian.memLp_two_id` (`Gaussian/Fernique.lean`);
  `ProbabilityTheory.covarianceBilin_stdGaussian`, `ProbabilityTheory.integral_id_stdGaussian`
  (`Gaussian/Multivariate.lean`); `ProbabilityTheory.covarianceBilin_apply`,
  `ProbabilityTheory.covarianceBilin_map` (for `μ.map L`, the covariance at `L† u`, `L† v`, when
  `id` is in `L²`), `ProbabilityTheory.covarianceBilin_map_const_add`
  (`Mathlib/Probability/Moments/CovarianceBilin.lean`).
- `ProbabilityTheory.HasLaw.comp` (`Mathlib/Probability/HasLaw.lean`);
  `ProbabilityTheory.indepFun_iff_map_prod_eq_prod_map_map`; `MeasureTheory.Measure.pi_eq`
  (`Mathlib/MeasureTheory/Constructions/Pi.lean`); `ProbabilityTheory.variance_add_const`,
  `ProbabilityTheory.variance_eq_integral` (`Mathlib/Probability/Moments/Variance.lean`).

### From Tau Ceti

All in `TauCeti/Probability/Distributions/`.

- `TauCeti.Probability.noncentralChiSquaredMeasure` and
  `noncentralChiSquaredMeasure_zero_noncentrality` (`NoncentralChiSquared/Basic.lean`).
- `TauCeti.Probability.noncentralFMeasure` and `hasLaw_noncentralF_of_noncentralChiSquared`
  (for independent `X ~ χ²(m; l)` and `Y ~ χ²(n)` with `m, n > 0`, `(X/m)/(Y/n) ~ F(m, n; l)`)
  (`NoncentralF/Basic.lean`).
- `TauCeti.Probability.fisherSnedecorMeasure` and `hasLaw_fisherSnedecor_of_chiSquared`
  (`FisherSnedecor/ChiSquared.lean`).
- `TauCeti.Probability.studentTMeasure` (`StudentT/Basic.lean`) and
  `noncentralTMeasure_zero_noncentrality` (`noncentralTMeasure ν 0 = studentTMeasure ν`)
  (`NoncentralT/Basic.lean`).

### From TauCetiRoadmap.GaussianLinearModels

- `IsCenteredWithCovariance` (2.1) and `groupMean`, `withinSS`, `betweenSS` (4.1), copied verbatim.
- 2.2, `integral_inner_apply_add`: for `ε` centred with covariance operator `S`, any linear `A`
  and any `μ`, `E ⟪μ + ε, A(μ + ε)⟫ = trace(A S) + ⟪μ, A μ⟫`.
- 3.2, `hasLaw_pi_norm_sq_starProjection_add_stdGaussian`: for `Z` standard Gaussian, a vector `v`
  and pairwise orthogonal subspaces `K i`, `(‖P_{K i}(v + Z)‖²)ᵢ` has the product law of
  `χ²(dim K i; ‖P_{K i} v‖²)`.
- 3.5, `hasLaw_noncentralT_studentized`: for `Y = μ + σZ`, `σ ≠ 0`, a subspace `M` of positive
  dimension `ν` with `μ ⟂ M` and `a ≠ 0` orthogonal to `M`,
  `(⟪a, Y⟫ − t₀)/(‖a‖ √(‖P_M Y‖²/ν))` has the law `t(ν; (⟪a, μ⟫ − t₀)/(|σ| ‖a‖))`.
- 3.6, `hasLaw_noncentralF_variance_ratio`: for orthogonal `K`, `M` of positive dimensions `k`,
  `ν` and `μ ⟂ M`, `(‖P_K (Y − m₀)‖²/k)/(‖P_M Y‖²/ν)` has the law
  `F(k, ν; ‖P_K (μ − m₀)‖²/σ²)`.

### From TauCetiRoadmap.TwoWayAnovaAndBalancedDesigns

- `factorSpace`, `effectSpace` (1.1) and `interactionSpace`, `interactionSS` (3.1), copied
  verbatim.
- 1.1, `TwoWayAnovaAndBalancedDesigns.effectSpace_isOrtho_iff`: the effect spaces of two
  factors are orthogonal if and only if they have proportional frequencies.
- 1.2, `additiveSpace_starProjection_apply_and_finrank`: for `N ≥ 1` and a pairwise proportional
  family, `(P_L y)ᵢ = ȳ + ∑ₖ (ȳ_{f k i} − ȳ)` and `dim L = 1 + ∑ₖ (m_k − 1)` for the additive
  space `L`.
- 1.3, `norm_sq_sub_starProjection_additiveSpace`: `‖y − P_L y‖² = residualSS f y` and the total
  sum of squares is `∑ₖ betweenSS (f k) y + residualSS f y`.
- 3.1, `TwoWayAnovaAndBalancedDesigns.interactionSpace_finrank_and_norm_sq`: for two
  proportional factors with `a` and `b` levels that occur, `dim = (a − 1)(b − 1)` and
  `‖P_I y‖² = interactionSS f g y`.

### From TauCetiRoadmap.RandomEffectsAndVarianceComponents

- `msBetween`, `msWithin` (2.1), copied verbatim.
- 1.1, `hasLaw_pi_norm_sq_starProjection_div`: if `Y` has a Gaussian law `ν` with mean `μ` and
  covariance `∑ₗ τₗ ⟪u, P_{Wₗ} v⟫` for pairwise orthogonal `Wₗ` and `τₗ > 0`, then
  `(‖P_{Wₗ} Y‖²/τₗ)ₗ` has the product law of `χ²(dim Wₗ; ‖P_{Wₗ} μ‖²/τₗ)`.

## References

- G. W. Oehlert, *A First Course in Design and Analysis of Experiments*, W. H. Freeman, 2000;
  the author's edition at
  [users.stat.umn.edu/~gary/book/fcdae.pdf](http://users.stat.umn.edu/~gary/book/fcdae.pdf).
  Locators give the section and the printed page: §12.1 (pp. 279–283), §12.7 (pp. 298–303),
  §16.1–16.3 (pp. 417–427), §16.6 (pp. 439–440).
- M. Bilodeau, *Anova of balanced variance component models*, arXiv:2103.13202v1, 2021,
  [arxiv.org/abs/2103.13202](https://arxiv.org/abs/2103.13202). §4, Comment 3 (p. 6).
