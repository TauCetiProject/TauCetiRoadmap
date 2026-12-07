# Roadmap: random effects and variance components

**Summary.** This roadmap builds the exact theory of balanced analysis of variance when some
factors are random: their levels are a sample, their effects are independent Gaussian variables,
and the parameters of interest are variances. The one-way random model is
`yᵢ = m + σα z_{f i} + σ eᵢ`, with `f` assigning each of `N` observations to one of `a` groups
of `n` and with all `z` and `e` independent standard Gaussian; the variance components are
`σα²` and `σ²`, their ratio is `θ = σα²/σ²` and the intraclass correlation is `σα²/(σα² + σ²)`.

The headline theorems are these.

- *Stratified covariance.* A Gaussian vector whose covariance is `∑ₗ τₗ P_{Wₗ}`, for pairwise
  orthogonal subspaces `Wₗ` and positive `τₗ`, has independent scaled squared projections
  `‖P_{Wₗ} Y‖²/τₗ`, each noncentral chi-squared. Every law below is a case of it.
- *The one-way random model.* For `a` groups of `n ≥ 1`: the expected sums of squares
  `(a − 1)(σ² + nσα²)` and `a(n − 1)σ²`, and for `σ ≠ 0` the independent laws
  `SSA ~ (σ² + nσα²) χ²(a − 1)` and `SSE ~ σ² χ²(a(n − 1))`. For `a, n ≥ 2`: unbiasedness of
  the analysis-of-variance estimates, the exact law
  `MSA/MSE ~ (1 + nθ) F(a − 1, a(n − 1))`, the exact probability `G(1/(1 + nθ))` that the
  estimate of `σα²` is negative (`G` the `F` distribution function), the power of the `F` test,
  and exact confidence intervals for `θ` and for the intraclass correlation, of coverage exactly
  `1 − α₁ − α₂`, with `θ = 0` allowed.
- *Williams' interval.* For independent `S₁ ~ (τ + kη) χ²(ν₁)` and `S₂ ~ τ χ²(ν₂)`, the
  interval of Williams for the variance component `η ≥ 0` has coverage at least
  `1 − (a₁ + a₂ + b₁ + b₂)`; its lower end can be negative, and the proof handles that case.
- *Two-way random and mixed models.* In a balanced `a × b` layout with `r ≥ 1` observations per
  cell, the sums of squares of rows, columns, interaction and error are independent scaled
  chi-squared variables in the random model, in the unrestricted mixed model and in the
  restricted mixed model; the scale factors (the expected mean squares) differ between the two
  mixed models in the column term.
- *Random blocks.* In a complete block design with random blocks, the usual estimate of the error
  variance a completely randomized design would have had is unbiased for
  `σ² + σb² g(r − 1)/(gr − 1)`, the expected sample variance (divisor `gr − 1`) of the
  block-plus-error terms.

The geometry (factor spaces, effect spaces, the interaction space and its sum of squares) is that
of TwoWayAnovaAndBalancedDesigns, which treats the same layouts with fixed effects; the means of
quadratic forms and Cochran's theorem are those of GaussianLinearModels.

## How to read the build

Layer 1 is one theorem: Gaussian vectors with stratified covariance, reduced to Cochran's
theorem of GaussianLinearModels. Layer 2 is the one-way random model: its second-order
structure and expected mean squares (2.1, no Gaussian assumption), its exact laws (2.2, from
Layer 1), and the consequences of the scaled `F` law (2.3, 2.4). Layer 3 is a statement about
two independent chi-squared variables and stands alone; Layer 2 and Layer 4 supply its inputs.
Layer 4 applies Layer 1 to the two-way random and mixed models. Layer 5 is a second-order
identity for random blocks.

## Conventions

- **Namespace.** `Suggested.lean` states the targets in the namespace
  `TauCetiRoadmap.RandomEffectsAndVarianceComponents`.
- **Observations.** `ι` is a finite type of observations, `N` its cardinality, and
  `F = EuclideanSpace ℝ ι`. `𝟙` is the line of constant vectors, `P_K` the orthogonal projection
  onto `K` (Mathlib's `K.starProjection`) and `⟂` orthogonality of subspaces.
- **Factors and sums of squares.** A factor is `f : ι → A` with `A` a finite type of levels;
  `a` is the cardinality of `A`. `groupMean`, `withinSS` and `betweenSS` are the definitions of
  GaussianLinearModels, 4.1, and `factorSpace` and `interactionSS` those of
  TwoWayAnovaAndBalancedDesigns, 1.1 and 3.1, all copied verbatim; `effectSpace f` is
  `factorSpace f ⊓ 𝟙ᗮ` and `interactionSpace` is the interaction space of that roadmap. The
  levels of `f` have `n` observations each when every level `a` has exactly `n` preimages; then
  `N = an`.
- **Random effects as coordinates.** The effects and errors of a model are the coordinates of
  one random vector `Z` on a sum type: `A ⊕ ι` for the one-way model (the effect of level `a` at
  `Sum.inl a`, the error of observation `i` at `Sum.inr i`), `A ⊕ B ⊕ A × B ⊕ ι` for the two-way
  random model, `B ⊕ A × B ⊕ ι` for the mixed models and `R ⊕ ι` for random blocks. For the
  exact laws `Z` has law `stdGaussian`; for the second-order statements (2.1, 5.1) `Z` is white
  noise of variance `1`, `IsCenteredWithCovariance Z id` of GaussianLinearModels, 2.1 (copied
  verbatim), which makes the coordinates uncorrelated with variance `1` but not independent.
- **Variance parameters.** The models take standard deviations `σα`, `σ`, … as real numbers of
  any sign; only their squares enter. `σ ≠ 0` is assumed wherever the error stratum is divided
  by `σ²`; every random-effect variance may be `0`, so `θ = 0` is allowed throughout.
- **Laws.** `χ²(k)`, `χ²(k; λ)` and `F(k, ν)` are Tau Ceti's `chiSquaredMeasure`,
  `noncentralChiSquaredMeasure` and `fisherSnedecorMeasure`, with real degrees; `χ²(0)` is the
  Dirac mass at `0`, and the `F` measure is the zero measure when a degree is not positive, so
  every `F` statement assumes `a ≥ 2` and `n ≥ 2`. `G` is the distribution function `cdf` of
  `F(a − 1, N − a)` and `q_u` its quantile at level `u` (`Measure.quantile` of Tau Ceti).
- **Degrees of freedom** are written in `ℝ`: `a − 1` is `(a : ℝ) − 1` and the within degrees
  `N − a`, which equal `a(n − 1)` under balance; no natural-number subtraction enters a law.
  Mean squares divide by these real numbers, and by `x/0 = 0` a mean square with zero degrees is
  `0`; the statements that use mean squares assume the degrees positive.
- **Intraclass correlation.** `icc σα σ = σα²/(σα² + σ²)`, which is `0` when `σα = σ = 0` by
  `x/0 = 0`; for `σ ≠ 0` it equals `θ/(1 + θ)`.

## Layer 1: Gaussian vectors with stratified covariance

### 1.1 The strata lemma

- **Strata** (`hasLaw_pi_norm_sq_starProjection_div`). Let `F` be a finite-dimensional real
  inner product space, `Y` a random vector of Gaussian law `ν` with mean `μ`, and let the
  covariance of `ν` be `(u, v) ↦ ∑ₗ τₗ ⟪u, P_{Wₗ} v⟫` for finitely many pairwise orthogonal
  subspaces `Wₗ` and weights `τₗ > 0`. Then the vector `(‖P_{Wₗ} Y‖²/τₗ)ₗ` has the product law
  of `χ²(dim Wₗ; ‖P_{Wₗ} μ‖²/τₗ)`.

(Proved here. The quadratic-form route is Bilodeau, §4, Comment 4, p. 7, where it is
mentioned and not carried out; Bilodeau's own route is by conditioning, through his Lemma 1,
p. 3.) Route. Let `T = ∑ₗ √τₗ P_{Wₗ}`, a self-adjoint continuous linear map, and let `ν'` be the
image of `stdGaussian F` under `z ↦ μ + T z`. It is Gaussian (`isGaussian_map` and the
translation instance), its mean is `μ + T 0 = μ` (`integral_id_stdGaussian`), and its
covariance is `⟪Tu, Tv⟫` (`covarianceBilin_map_const_add`, `covarianceBilin_map`,
`covarianceBilin_stdGaussian`), which is `∑ₗ τₗ ⟪u, P_{Wₗ} v⟫` because `P_{Wₗ} P_{Wₘ} = 0` for
`l ≠ m` and `P_{Wₗ}` is a self-adjoint idempotent. So `ν = ν'` by `IsGaussian.ext`, and the
statistic has the law of `z ↦ (‖P_{Wₗ}(μ + T z)‖²/τₗ)ₗ` under `stdGaussian F` (`HasLaw.comp`).
Now `P_{Wₗ}(μ + T z) = P_{Wₗ} μ + √τₗ P_{Wₗ} z`, so `‖P_{Wₗ}(μ + T z)‖²/τₗ = ‖P_{Wₗ}(v + z)‖²`
with `v = ∑ₘ τₘ^(−1/2) P_{Wₘ} μ`, for which `P_{Wₗ} v = τₗ^(−1/2) P_{Wₗ} μ`. GaussianLinearModels,
3.2, applied to the identity of `(F, stdGaussian F)`, the subspaces `Wₗ` and the vector `v`
gives the product law of `χ²(dim Wₗ; ‖P_{Wₗ} v‖²)`, and `‖P_{Wₗ} v‖² = ‖P_{Wₗ} μ‖²/τₗ`.

*Needs:* GaussianLinearModels 3.2; Mathlib `IsGaussian.ext`, `isGaussian_map`,
`covarianceBilin_map`, `covarianceBilin_map_const_add`, `covarianceBilin_stdGaussian`,
`integral_id_stdGaussian`, `HasLaw.comp`.

**Checks.**

- The subspaces need not span `F`: the complement of `⨆ₗ Wₗ` carries no variance and `Y` is
  constant there. Simulated with `F = ℝ⁶`, three random orthogonal blocks of dimensions 2, 1, 2
  spanning five dimensions, weights `0.7, 2.5, 1.3` and a nonzero mean: each statistic passes a
  Kolmogorov–Smirnov test against its noncentral law, and the joint probability that all three
  lie below their medians is `0.126` (`1/8` under independence).
- A weight `τₗ = 0` is excluded: then `P_{Wₗ} Y = P_{Wₗ} μ` almost surely and `‖P_{Wₗ} Y‖²` is a
  constant, not a scaled chi-squared variable.
- Orthogonality is needed: for `Y` in `ℝ²` with covariance `[[3/2, 1/2], [1/2, 1/2]]`, mean `0`,
  and the lines spanned by `(1, 0)` and `(1, 1)`, the squared projections `Y₁²` and
  `(Y₁ + Y₂)²/2` have covariance `2 (2/√2)² = 4`, so they are not independent.

### Examples

- `τ` constant gives GaussianLinearModels, 3.2, for `Y = μ + σZ`.
- The balanced one-way, two-way and block models below have covariances in the span of the
  projections onto their strata; the unbalanced one-way model with `σα ≠ 0` does not (see Scope).

### Dependencies

1.1 uses GaussianLinearModels 3.2 and Mathlib.

## Layer 2: the balanced one-way random model

In this layer `f : ι → A` has `a ≥ 1` levels of `n ≥ 1` observations each, `N = an`,
`V = factorSpace f`, `E = effectSpace f`, and the observation is
`Y = oneWayRandom f m σα σ Z`, that is `Yᵢ = m + σα Z_{f i} + σ Z_i`.

### 2.1 Second-order structure and expected mean squares

Definitions: `oneWayRandom`; `msBetween f y = betweenSS f y/(a − 1)`,
`msWithin f y = withinSS f y/(N − a)`;
`varianceComponentEstimate f n y = (msBetween − msWithin)/n`.

- **Expected mean squares** (`isCenteredWithCovariance_oneWayRandom`). For white noise `Z` of
  variance `1`: the centred observation `oneWayRandom f 0 σα σ Z` has covariance operator
  `σ² id + nσα² P_V`; `E betweenSS = (a − 1)(σ² + nσα²)` and `E withinSS = a(n − 1)σ²`; and for
  `a, n ≥ 2`, `E[(MSA − MSE)/n] = σα²` and `E MSE = σ²`.

(Proved here; Oehlert, §11.3, Display 11.1, pp. 257–258, states the expected mean squares,
§11.5, pp. 264–266, the estimates, and §11.7, pp. 271–272, that they need no normality.) Route.
Write `1_a` for the indicator vector of level `a`. The centred observation is
`σα ∑_a Z_a 1_a + σ e`, with `e` the error coordinates. Since the coordinates of `Z` are
uncorrelated with variance `1`,
`E ⟪u, Y⟫⟪v, Y⟫ = σα² ∑_a ⟪u, 1_a⟫⟪v, 1_a⟫ + σ² ⟪u, v⟫`, and
`∑_a ⟪u, 1_a⟫⟪v, 1_a⟫ = n ⟪u, P_V v⟫` because the `1_a` are orthogonal of squared length `n` and
span `V`. Square integrability and mean zero pass through the linear map
(`MemLp.continuousLinearMap_comp`). Then `V = 𝟙 ⊕ E`, `dim E = a − 1` and `dim Vᗮ = N − a`, and
`betweenSS f y = ‖P_E y‖²`, `withinSS f y = ‖P_{Vᗮ} y‖²`: these are 1.2 and 1.3 of
TwoWayAnovaAndBalancedDesigns for the family made of `f` alone and for the empty family (whose
additive space is `𝟙`), together with `Submodule.finrank_add_finrank_orthogonal`. By
GaussianLinearModels, 2.2, with the mean `m 1`, which `P_E` and `P_{Vᗮ}` send to `0`:
`E ‖P_E Y‖² = trace(P_E (σ² id + nσα² P_V)) = (σ² + nσα²)(a − 1)` since `E ⊆ V`, and
`E ‖P_{Vᗮ} Y‖² = σ² (N − a)` since `P_{Vᗮ} P_V = 0` (`LinearMap.IsProj.trace`). The last part
divides by `a − 1 > 0` and `N − a = a(n − 1) > 0`.

*Needs:* GaussianLinearModels 2.1 (definition), 2.2; TwoWayAnovaAndBalancedDesigns 1.2, 1.3;
Mathlib `LinearMap.IsProj.trace`, `Submodule.finrank_add_finrank_orthogonal`,
`MemLp.continuousLinearMap_comp`.

**Checks.**

- `a = 2`, `n = 2`, `σα = σ = 1`: `E betweenSS = 1 · 3 = 3` and `E withinSS = 2 · 1 · 1 = 2`.
- `a = 1`: `betweenSS = 0` and `(a − 1)(…) = 0`; `n = 1`: `withinSS = 0` and `a · 0 · σ² = 0`.
  The estimates divide by `a − 1` and `N − a`, so their unbiasedness assumes `a, n ≥ 2`.
- `n ≥ 1` and a nonempty `A` are needed: with `A` nonempty and `ι` empty the levels have `0`
  observations, `betweenSS = 0` but `(a − 1)σ² ≠ 0` when `a ≥ 2`; with `A` empty, `a − 1 = −1`.
- Exact rational checks, for `(a, n)` in `(1,1)`, `(1,3)`, `(2,1)`, `(2,2)`, `(3,2)`, `(4,3)` and
  three choices of `(σα, σ)` including zeros, of the covariance, the projections, the
  dimensions and the expected sums of squares.

### 2.2 Exact laws

- **Laws** (`hasLaw_betweenSS_withinSS_oneWayRandom`). For `Z` standard Gaussian and `σ ≠ 0`,
  `betweenSS/(σ² + nσα²)` and `withinSS/σ²` are independent with laws `χ²(a − 1)` and
  `χ²(N − a)`.

(Proved here; Bilodeau, §2, p. 4, by conditioning on the effects; Oehlert, §11.3, p. 258,
states it.) Route. `Y` is the image of `Z` under an affine continuous map, so it is Gaussian,
with mean `m 1` and the covariance of 2.1 (the standard Gaussian is white noise of variance `1`:
`covarianceBilin_stdGaussian`). Split `σ² id + nσα² P_V` along `F = 𝟙 ⊕ E ⊕ Vᗮ`: the weights are
`σ² + nσα²` on `𝟙` and on `E` and `σ²` on `Vᗮ`, all positive because `σ ≠ 0`. By 1.1 the three
scaled squared projections are independent noncentral chi-squared variables, of noncentrality
`0` on `E` and `Vᗮ` (they are orthogonal to `m 1`) and dimensions `a − 1` and `N − a`
(as in 2.1). The coordinates on `E` and `Vᗮ` form the pair, whose law is the image of the product
law, the product of `χ²(a − 1; 0)` and `χ²(N − a; 0)`, which are `χ²(a − 1)` and `χ²(N − a)`
(`noncentralChiSquaredMeasure_zero_noncentrality`).

*Needs:* 1.1, 2.1; TwoWayAnovaAndBalancedDesigns 1.2, 1.3; Tau Ceti
`noncentralChiSquaredMeasure_zero_noncentrality`; Mathlib `isGaussian_map`,
`covarianceBilin_stdGaussian`.

**Checks.**

- Simulated (`6·10⁴` draws) for `(a, n, θ)` = `(5, 3, 2)`, `(4, 2, 0)`, `(1, 3, 2.25)`,
  `(3, 1, 4)`: both laws pass Kolmogorov–Smirnov tests, the joint probability below the two
  medians is `0.249` (`1/4`), and for `a = 1` or `n = 1` the corresponding sum of squares is
  identically `0`, the Dirac law `χ²(0)`.
- `σ = 0` is excluded: then `withinSS = 0`, divided by `0` it is `0`, which is not `χ²(N − a)`
  when `N > a`.

### 2.3 The scaled F law

- **F law, negative estimate and power** (`hasLaw_fisherSnedecor_oneWayRandom`). For `a ≥ 2`,
  `n ≥ 2`, `Z` standard Gaussian and `σ ≠ 0`: `(MSA/MSE)/(1 + nθ)` has law `F(a − 1, N − a)`;
  the estimate `(MSA − MSE)/n` is negative with probability `G(1/(1 + nθ))`; and for every real
  `c`, `P(MSA/MSE > c) = 1 − G(c/(1 + nθ))`.

(Proved here; Oehlert, §11.3, p. 258 for the law, §11.5, p. 265 for negative estimates, and
§11.8, pp. 272–274 for the power.) Route. With `X₁ = SSA/(σ² + nσα²)` and `X₂ = SSE/σ²` of 2.2,
`(X₁/(a − 1))/(X₂/(N − a))` has law `F(a − 1, N − a)`
(`hasLaw_fisherSnedecor_of_chiSquared`), and it equals `(MSA/MSE)/(1 + nθ)` everywhere, because
`(σ² + nσα²)/σ² = 1 + nθ` and both sides vanish when `SSE = 0`. Almost surely `X₂ > 0`
(`ae_pos_chiSquaredMeasure`, `N − a > 0`), and there the estimate is negative exactly when
`MSA/MSE < 1`, that is when the pivot is `< 1/(1 + nθ)`. The `F` law has a density
(`fisherSnedecorMeasure_eq_withDensity`), so it gives no mass to points and
`P(pivot < x) = G(x)` (`cdf_eq_real`); likewise `P(MSA/MSE > c) = P(pivot > c/(1 + nθ))`.

*Needs:* 2.2; Tau Ceti `hasLaw_fisherSnedecor_of_chiSquared`, `ae_pos_chiSquaredMeasure`,
`fisherSnedecorMeasure_eq_withDensity`; Mathlib `cdf_eq_real`,
`withDensity_absolutelyContinuous`.

**Checks.**

- `a = n = 2`: degrees `1` and `2`, `G(x) = √(x/(2 + x))`, so the estimate is negative with
  probability `(3 + 4θ)^(−1/2)`: `1/√3 ≈ 0.577` at `θ = 0` and `1/3` at `θ = 3/2` (simulated
  `0.334`, `4·10⁵` draws). The power at `c = 18` and `θ = 3/2` is `1 − √(18/26) ≈ 0.168`
  (simulated `0.167`).
- `a = 10`, `n = 4` (degrees `9`, `30`): the estimate is negative with probability `0.539` at
  `θ = 0` and `0.137` at `θ = 1/4`.
- Simulated for `(a, n, θ) = (5, 3, 2)` and `(4, 2, 0)`: the pivot passes Kolmogorov–Smirnov
  tests; the negative-estimate frequencies `0.036` and `0.522` match `0.038` and `0.521`; the
  rejection frequencies at the 5% critical value match `0.739` and `0.050`.

### 2.4 Exact intervals for the variance ratio and the intraclass correlation

Definitions: `varianceRatioBound f n u y = ((MSA/MSE)/q_u − 1)/n`; `icc` (see Conventions).

- **Intervals** (`measureReal_varianceRatio_and_icc_mem`). Under the hypotheses of 2.3, for
  `α₁, α₂ > 0` with `α₁ + α₂ < 1`, put `L = varianceRatioBound f n (1 − α₂) Y` and
  `U = varianceRatioBound f n α₁ Y`. Then `P(L ≤ θ ≤ U) = 1 − α₁ − α₂`, and
  `P(L/(1 + L) ≤ icc σα σ ≤ U/(1 + U)) = 1 − α₁ − α₂`.

(Proved here; Oehlert, §11.6, Display 11.6 and p. 269, gives both intervals.) Route. Write
`R = MSA/MSE` and `ρ = R/(1 + nθ)`, of law `F(a − 1, N − a)` by 2.3. The `F` law has no atoms, so
its distribution function is continuous (`continuous_cdf_of_noAtoms`) and `G(q_u) = u` for
`u ∈ (0, 1)` (`cdf_quantile`); and `q_u > 0` since `G(q_u) = u > 0` while `G = 0` on `(−∞, 0]`
(`ae_mem_Ioi_fisherSnedecorMeasure`). Almost surely `R > 0` (both chi-squared variables of 2.2
are positive). There, `L ≤ θ` if and only if `R/q_{1−α₂} ≤ 1 + nθ`, that is `ρ ≤ q_{1−α₂}`, and
`θ ≤ U` if and only if `q_{α₁} ≤ ρ`. So the first event is `{q_{α₁} ≤ ρ ≤ q_{1−α₂}}` up to a
null set, of probability `G(q_{1−α₂}) − G(q_{α₁}) = 1 − α₂ − α₁`. For the second, `σ ≠ 0` gives
`icc σα σ = θ/(1 + θ)`, and `x ↦ x/(1 + x)` is strictly increasing on `(−1, ∞)`. Both `L` and `U`
exceed `−1/n ≥ −1/2` when `R > 0`, and `θ ≥ 0`, so the second event equals the first up to a
null set.

*Needs:* 2.3; Tau Ceti `Measure.cdf_quantile`, `Measure.continuous_cdf_of_noAtoms`,
`ae_mem_Ioi_fisherSnedecorMeasure`.

**Checks.**

- `a = n = 2`, groups `{1, 3}` and `{4, 8}`, `α₁ = α₂ = 1/10`: `SSA = 16`, `SSE = 10`, `MSA = 16`,
  `MSE = 5`, `R = 16/5`; the quantiles of `F(1, 2)` are `q_u = 2u²/(1 − u²)`, so
  `q_{1/10} = 2/99` and `q_{9/10} = 162/19`, `L = −253/810`, `U = 787/10`, and the intraclass
  interval is `[−253/557, 787/797]`. The estimate `11/2` of `σα²` is positive while `L < 0`.
- The lower end can be negative and the intraclass interval can start below `0`; both ends stay
  above `−1`, which is where `x ↦ x/(1 + x)` would fail to be increasing.
- Simulated for `(a, n, θ) = (5, 3, 2)` and `(4, 2, 0)` with `α₁ = 0.03`, `α₂ = 0.05`: coverage
  `0.920` and `0.919` (exact `0.92`), and the two events coincide on every draw.

### Examples

- Oehlert's Example 11.6, p. 270, applies the formula of `varianceRatioBound` to two mean squares
  of a three-factor random model (machine by glue, and the three-way interaction): degrees `9`
  and `81`, multiplier `20`, observed ratio `46.706/20.368` and `α₁ = α₂ = 0.05` give `0.0074`
  and `0.267` (printed `.0074` and `.268`). It is not an instance of 2.4: a one-way layout with
  `a − 1 = 9` and `n = 20` has within degrees `190`, not `81`.
- `θ = 0` (no group effect) is included: then `R` itself has law `F(a − 1, N − a)` and 2.3 is the
  null distribution of the one-way `F` test.

### Dependencies

2.1 uses GaussianLinearModels 2.2 and TwoWayAnovaAndBalancedDesigns 1.2, 1.3; 2.2 uses 1.1 and
2.1; 2.3 uses 2.2; 2.4 uses 2.3.

## Layer 3: Williams' interval for a variance component

### 3.1 Williams' interval

Definition: `williamsBound ν₁ ν₂ k u v s₁ s₂ = s₁ (1 − f_u/F_O)/(k c_v)`, with
`F_O = (s₁/ν₁)/(s₂/ν₂)`, `f_u` the quantile at level `u` of `F(ν₁, ν₂)` and `c_v` the quantile at
level `v` of `χ²(ν₁)`.

- **Coverage** (`le_measureReal_williamsBound`). Let `ν₁, ν₂, τ, k > 0`, `η ≥ 0`, and let
  `S₁/(τ + kη)` and `S₂/τ` be independent with laws `χ²(ν₁)` and `χ²(ν₂)`. For levels
  `a₁, a₂, b₁, b₂ ∈ (0, 1)`, the interval from `williamsBound ν₁ ν₂ k (1 − a₂) (1 − b₂) S₁ S₂` to
  `williamsBound ν₁ ν₂ k a₁ b₁ S₁ S₂` contains `η` with probability at least
  `1 − (a₁ + a₂ + b₁ + b₂)`.

(Proved here, with a patch; Oehlert, §11.6, pp. 270–271, after Williams. There the interval is
justified as the product of an interval for `τ + kη` and an interval for `kη/(τ + kη)`; when
the lower end of the second is negative, the product of the two lower ends is not a lower bound
for the product, so the lower end needs the separate argument below.) Route. Put `X = τ + kη`,
`U₁ = S₁/X`, `U₂ = S₂/τ`, `c_lo = c_{b₁}`, `c_hi = c_{1−b₂}`, `f_lo = f_{a₁}`,
`f_hi = f_{1−a₂}`, and `ρ = (U₁/ν₁)/(U₂/ν₂)`, of law `F(ν₁, ν₂)`
(`hasLaw_fisherSnedecor_of_chiSquared`). Let `A = {c_lo ≤ U₁ ≤ c_hi}` and
`B = {f_lo ≤ ρ ≤ f_hi}`. The chi-squared and `F` laws have no atoms, so
`P(U₁ < c_lo) = b₁`, `P(U₁ > c_hi) = b₂`, `P(ρ < f_lo) = a₁` and `P(ρ > f_hi) = a₂`
(`cdf_quantile`); hence `P(Aᶜ) ≤ b₁ + b₂`, `P(Bᶜ) ≤ a₁ + a₂` and
`P(A ∩ B) ≥ 1 − (a₁ + a₂ + b₁ + b₂)` by the union bound (`measure_union_le`); no independence
of `A` and `B` is used. It remains to show that
`A ∩ B ∩ {U₁ > 0, U₂ > 0}` (a full-measure part of `A ∩ B`) lies in the event. There
`F_O = (S₁/ν₁)/(S₂/ν₂) = ρ X/τ > 0`, the quantiles `c_lo`, `f_lo` are positive (the laws live
on `(0, ∞)`), and with `W = kη/X`: `W = 1 − τ/X = 1 − ρ/F_O`, so
`1 − f_hi/F_O ≤ W ≤ 1 − f_lo/F_O` on `B`, `W ≥ 0` because `η ≥ 0`, and
`S₁/c_hi ≤ X ≤ S₁/c_lo` on `A`. Upper end:
`kη = X W ≤ (S₁/c_lo) W ≤ (S₁/c_lo)(1 − f_lo/F_O)`, using `W ≥ 0` and then `S₁/c_lo > 0`.
Lower end: if `1 − f_hi/F_O ≤ 0`, the lower end `S₁(1 − f_hi/F_O)/(k c_hi)` is `≤ 0 ≤ η`;
otherwise both factors are positive and `kη = X W ≥ (S₁/c_hi)(1 − f_hi/F_O)`. Dividing by
`k > 0` gives both ends.

*Needs:* Tau Ceti `hasLaw_fisherSnedecor_of_chiSquared`, `Measure.cdf_quantile`,
`Measure.continuous_cdf_of_noAtoms`, `chiSquaredMeasure_singleton`,
`fisherSnedecorMeasure_eq_withDensity`, `ae_pos_chiSquaredMeasure`; Mathlib `measure_union_le`.

**Checks.**

- The patch is needed for the product argument: for `X ∈ [1, 2]` and `W ∈ [−1/2, 1]` the smallest
  product is `−1`, below the product `−1/2` of the lower ends; the statement survives only
  because `η ≥ 0` and the lower end is then `≤ 0`.
- At `η = 0`: `W = 0` and `F_O = ρ`, so the lower end is `≤ 0` exactly when `ρ ≤ f_hi` and the
  upper end is `≥ 0` exactly when `ρ ≥ f_lo`; the coverage is exactly `1 − a₁ − a₂`, at least
  the bound with room `b₁ + b₂`. With the levels `(0.025, 0.0245, 0.00025, 0.00025)` it is
  `0.9505` against the bound `0.95`.
- Simulated (`2·10⁶` draws each) with `τ = k = 1` for `(ν₁, ν₂)` in `(1, 2)`, `(2, 3)`,
  `(4, 30)`, `(9, 81)`, `kη/τ` in `0`, `0.05`, `0.3`, `1`, `3`, `10⁴` and the levels
  `(0.025, 0.025, 0.025, 0.025)`, `(0.025, 0.0245, 0.00025, 0.00025)`,
  `(0.1, 0.05, 0.05, 0.1)`: every coverage is above the bound; the smallest margin, `0.0005`,
  is at `η = 0` with the second levels, where the coverage is exactly `0.9505`; the inclusion
  `A ∩ B ⊆ {lower ≤ η ≤ upper}` holds on every draw, and the lower end is negative in up to
  `98%` of the draws.

### Examples

- Oehlert's Example 11.7, p. 271: `ν₁ = 9`, `ν₂ = 81`, `k = 20`, mean squares `46.706` and
  `20.368`, all four levels `1/80`; with the printed points `f_{0.9875} = 2.55`,
  `f_{0.0125} = 0.240`, `c_{0.9875} = 21.0`, `c_{0.0125} = 2.22` and `F_O = 46.706/20.368` the
  ends are `−0.112` and `8.48` (the printed `−0.114` uses `F_O` rounded to `2.29` in the lower
  end); the exact quantiles give `−0.111` and `8.48`. The lower end is negative: this is the
  sign case.
- In the one-way model of Layer 2, `S₁ = SSA`, `S₂ = SSE`, `τ = σ²`, `k = n`, `η = σα²`,
  `ν₁ = a − 1` and `ν₂ = N − a`, by 2.2.

### Dependencies

3.1 uses Tau Ceti only; its inputs come from 2.2 or 4.1.

## Layer 4: balanced two-way random and mixed models

In this layer `f : ι → A` and `g : ι → B` have `a ≥ 1` and `b ≥ 1` levels and every cell
`(a, b)` has `r ≥ 1` observations, so `N = abr` and the two factors are balanced. Write `E_f`,
`E_g` for their effect spaces, `I` for their interaction space and `C = factorSpace (f, g)` for the
cell space; then `F = 𝟙 ⊕ E_f ⊕ E_g ⊕ I ⊕ Cᗮ` with dimensions `1`, `a − 1`, `b − 1`,
`(a − 1)(b − 1)`, `N − ab`, and `betweenSS f y = ‖P_{E_f} y‖²`, `betweenSS g y = ‖P_{E_g} y‖²`,
`interactionSS f g y = ‖P_I y‖²`, `withinSS (f, g) y = ‖P_{Cᗮ} y‖²`, by
TwoWayAnovaAndBalancedDesigns, 1.2, 1.3 and 3.1 (balance gives proportional frequencies:
`r · abr = br · ar`).

### 4.1 The random model

Definition: `twoWayRandom f g m σA σB σAB σ z`, with
`yᵢ = m + σA z_{f i} + σB z_{g i} + σAB z_{(f i, g i)} + σ eᵢ`.

- **Laws** (`hasLaw_pi_sumsOfSquares_twoWayRandom`). For `Z` standard Gaussian and `σ ≠ 0`,
  the four sums of squares divided by `σ² + rσAB² + brσA²`, `σ² + rσAB² + arσB²`, `σ² + rσAB²`
  and `σ²` are independent with laws `χ²(a − 1)`, `χ²(b − 1)`, `χ²((a − 1)(b − 1))`, `χ²(N − ab)`.

(Proved here; Oehlert, §11.3, Display 11.2, p. 258, states the expected mean squares;
Bilodeau, §4, Comment 3, pp. 6–7, the interaction law.) Route. The centred observation is
`σA ∑_a Z_a 1_a + σB ∑_b Z_b 1_b + σAB ∑_{ab} Z_{ab} 1_{ab} + σ e`, so its covariance is
`brσA² P_{V_f} + arσB² P_{V_g} + rσAB² P_C + σ² id`, the indicator vectors having squared lengths
`br`, `ar` and `r`. With `V_f = 𝟙 ⊕ E_f`, `V_g = 𝟙 ⊕ E_g` and `C = 𝟙 ⊕ E_f ⊕ E_g ⊕ I`, this is
`∑ τ P` over the five strata with weights `σ² + rσAB² + brσA² + arσB²` on `𝟙`, the three
divisors of the statement on `E_f`, `E_g`, `I`, and `σ²` on `Cᗮ`, all positive. By 1.1 the five
scaled squared projections are independent, with noncentrality `0` except on `𝟙` (the mean is
`m 1`); the four on `E_f`, `E_g`, `I`, `Cᗮ` are the statement.

*Needs:* 1.1; TwoWayAnovaAndBalancedDesigns 1.2, 1.3, 3.1; Tau Ceti
`noncentralChiSquaredMeasure_zero_noncentrality`.

### 4.2 The mixed model, unrestricted

Definition: `twoWayMixed f g μA σB σAB σ z`, with
`yᵢ = μA(f i) + σB z_{g i} + σAB z_{(f i, g i)} + σ eᵢ`: the effects of `f` are fixed and those
of `g` and of the cells random.

- **Laws** (`hasLaw_pi_sumsOfSquares_twoWayMixed`). For `Z` standard Gaussian and `σ ≠ 0`,
  the four sums of squares divided by `σ² + rσAB²`, `σ² + rσAB² + arσB²`, `σ² + rσAB²` and `σ²`
  are independent; the first has law `χ²(a − 1; betweenSS f μ/(σ² + rσAB²))` with
  `μ = (μA(f i))ᵢ`, the others `χ²(b − 1)`, `χ²((a − 1)(b − 1))`, `χ²(N − ab)`.

(Proved here; Oehlert, §12.4, pp. 285–288, states the expected mean squares; Bilodeau, §3,
pp. 4–5, treats the case `r = 1`, `σAB = 0`, the complete block design with random blocks.)
Route. As in 4.1 with covariance `arσB² P_{V_g} + rσAB² P_C + σ² id`: weights
`σ² + rσAB² + arσB²` on `𝟙`, `σ² + rσAB²` on `E_f`, `σ² + rσAB² + arσB²` on `E_g`,
`σ² + rσAB²` on `I`, `σ²` on `Cᗮ`. The mean `μ` lies in `V_f = 𝟙 ⊕ E_f`, so its projections on
`E_g`, `I`, `Cᗮ` vanish, and `‖P_{E_f} μ‖² = betweenSS f μ`.

*Needs:* as 4.1.

### 4.3 The mixed model, restricted

Definition: `twoWayMixedRestricted`, with the interaction effects `z_{ab} − (1/a) ∑_{a'} z_{a'b}`,
which sum to `0` over the levels of `f`, each of variance `((a − 1)/a) σAB²`.

- **Laws** (`hasLaw_pi_sumsOfSquares_twoWayMixedRestricted`). As 4.2, with the divisor of the
  column sum of squares `σ² + arσB²` in place of `σ² + rσAB² + arσB²`.

(Proved here; Oehlert, §12.4, pp. 285–288, describes the restricted model, its variance factor
`(a − 1)/a` and its expected mean squares.) Route. The interaction part is
`σAB ∑_{ab} Z_{ab}(1_{ab} − 1_b/a)`, whose covariance is
`σAB² (r P_C − 2(1/a) ar P_{V_g} + (1/a²) a · ar P_{V_g})`, that is
`rσAB² (P_C − P_{V_g}) = rσAB² (P_{E_f} + P_I)`. So the weights are `σ² + arσB²` on `𝟙` and
`E_g`, `σ² + rσAB²` on `E_f` and `I`, and `σ²` on `Cᗮ`, and 1.1 applies as in 4.2.

*Needs:* as 4.1.

**Checks.**

- Exact rational checks of the covariance as `∑ τ P`, of the dimensions and of the four
  sums-of-squares identities, for the three models, on layouts `1 × 1 × 1`, `1 × 2 × 1`,
  `2 × 1 × 2`, `2 × 2 × 1`, `2 × 3 × 2`, `3 × 2 × 1` (`a × b × r`); and of the variance
  `(a − 1)/a` of a restricted interaction effect.
- Simulated (`6·10⁴` draws) on `3 × 4 × 2` and `2 × 3 × 1` with `σA = 1.2`, `σB = 0.8`,
  `σAB = 0.9`, `σ = 1` and fixed effects `(0, 1, −0.5)`: every law passes a Kolmogorov–Smirnov
  test, independence holds at the medians (`0.124` to `0.127` against `1/8`), and for `r = 1` the
  within sum of squares is `0`, the law `χ²(0)`. Dividing the restricted column sum of squares by
  the unrestricted divisor is rejected with `p < 10⁻¹⁰`.
- `a = 2`, `b = 3`, `r = 1`, `σ = σB = σAB = 1`: the column sum of squares has mean `6` in the
  restricted model and `8` in the unrestricted one.

### Examples

- `r = 1` and `σAB = 0` in 4.2 is the complete block design with fixed treatments and random
  blocks (Bilodeau, §3); `σA = 0` in 4.1 is a model with one random factor crossed with a random
  interaction.
- The `F` ratio of the rows over the interaction in 4.1 has law
  `(1 + brσA²/(σ² + rσAB²)) F(a − 1, (a − 1)(b − 1))`, which follows from 4.1 as 2.3 follows from
  2.2; it is the test of Oehlert, §11.3, p. 259.

### Dependencies

4.1, 4.2 and 4.3 use 1.1 and TwoWayAnovaAndBalancedDesigns 1.2, 1.3, 3.1.

## Layer 5: random blocks and the completely randomized design

### 5.1 The relative-efficiency identity

Definitions: `randomBlocks trt blk μ σb σ z` with `yᵢ = μ(trt i) + σb z_{blk i} + σ eᵢ`;
`crdVarianceEstimate trt blk y = ((r − 1) MS_Blocks + ((g − 1) + (r − 1)(g − 1)) MSE)/(gr − 1)`,
`MS_Blocks = betweenSS blk y/(r − 1)` and `MSE = interactionSS trt blk y/((g − 1)(r − 1))`, for
`g` treatments and `r` blocks.

- **Identity** (`integral_crdVarianceEstimate`). In a complete block design (each treatment once
  in each block) with `g ≥ 1` treatments, `r ≥ 2` blocks and white noise `Z` of variance `1`,
  `E crdVarianceEstimate = σ² + σb² g(r − 1)/(gr − 1)`, and the same value is the mean of
  `∑ᵢ (wᵢ − w̄)²/(gr − 1)` with `wᵢ = σb Z_{blk i} + σ Zᵢ` the block-plus-error terms.

(Proved here; Oehlert, §13.2.3, pp. 322–324, gives the estimate as the error variance a
completely randomized design would have had and uses it for relative efficiency.) Route. One
observation per cell makes the interaction sum of squares the residual of the additive fit
(TwoWayAnovaAndBalancedDesigns, 3.1, with `r = 1`). The covariance is `σ² id + gσb² P_{V_blk}`.
By GaussianLinearModels, 2.2: `E betweenSS blk = (r − 1)(σ² + gσb²)` and
`E interactionSS = (g − 1)(r − 1)σ²`, the mean `μ` lying in `V_trt`, orthogonal to `E_blk` and
to `I`. Since `((g − 1) + (r − 1)(g − 1)) = (g − 1) r`, the expectation is
`((r − 1)(σ² + gσb²) + r(g − 1)σ²)/(gr − 1) = σ² + σb² g(r − 1)/(gr − 1)`; for `g = 1` the
interaction terms are `0` and the formula still holds. For the second, `∑ᵢ (wᵢ − w̄)² = ‖P_{𝟙ᗮ} w‖²`
has mean `trace(P_{𝟙ᗮ}(σ² id + gσb² P_{V_blk})) = σ²(gr − 1) + gσb²(r − 1)`.

*Needs:* GaussianLinearModels 2.2; TwoWayAnovaAndBalancedDesigns 1.2, 1.3, 3.1; Mathlib
`LinearMap.IsProj.trace`.

**Checks.**

- `g = 3`, `r = 5`: the coefficient of `σb²` is `6/7`; simulated with `σb = 2`, `σ = 1`: mean
  `4.426` against `4 · 6/7 + 1 = 4.429`. `g = 1`, `r = 4`: the coefficient is `1`, the variance of
  one block-plus-error term.
- Exact rational checks of both expectations by polarization for `(g, r)` in `(1, 2)`, `(1, 3)`,
  `(2, 2)`, `(2, 3)`, `(3, 5)`, `(4, 2)`.
- `r = 1` is excluded: `MS_Blocks` and `MSE` divide by `0` and the estimate is `0`. With no
  treatments `gr − 1 = −1` and the identity fails, so `T` is nonempty.

### Examples

- Oehlert's mealybug data, pp. 323–324: `g = 3`, `r = 5`, `MS_Blocks = 171.6`, `MSE = 17.725` give
  `(4 · 171.6 + 10 · 17.725)/14 = 61.69`; the ratio `61.69/17.725 = 3.48`, times Oehlert's
  degrees-of-freedom factor `0.944`, is the relative efficiency `3.29`. The factor is a
  definition, not a target.

### Dependencies

5.1 uses GaussianLinearModels 2.2 and TwoWayAnovaAndBalancedDesigns 1.2, 1.3, 3.1.

## Scope and ownership

**Owned here.** The strata lemma (1.1); the balanced one-way random model: its second-order
structure, expected mean squares, exact laws, scaled `F` law, negative-estimate probability,
power and exact intervals for the variance ratio and the intraclass correlation (Layer 2);
Williams' interval (Layer 3); the exact laws of the balanced two-way random and mixed models
(Layer 4); the relative-efficiency identity under random blocks (Layer 5). The definitions
`oneWayRandom`, `msBetween`, `msWithin`, `varianceComponentEstimate`, `icc`,
`varianceRatioBound`, `williamsBound`, `twoWayRandom`, `twoWayMixed`, `twoWayMixedRestricted`,
`randomBlocks` and `crdVarianceEstimate` are owned here.

**Taken from GaussianLinearModels and not restated.** White noise with a covariance
(`IsCenteredWithCovariance`, 2.1) and `groupMean`, `withinSS`, `betweenSS` (4.1), copied
verbatim; means of quadratic forms (2.2) and Cochran's theorem with a mean (3.2). Its scope
leaves random and mixed effects and variance components out; they are here.

**Taken from TwoWayAnovaAndBalancedDesigns and not restated.** `factorSpace` (1.1) and
`interactionSS` (3.1), copied verbatim; the additive decomposition and its sums of squares
(1.2, 1.3) and the interaction space (3.1). Its scope leaves random and mixed effects on its
subspaces out; they are here.

**Not treated.** Unbalanced random models. With group sizes `n_a ≥ 1` and `σα ≠ 0` the covariance
`C = σ² id + σα² ∑_a 1_a 1_aᵀ` is not in the span of the projections onto the strata (`𝟙` is not
an eigenvector), but it still maps `Vᗮ` to itself as `σ² id`, so for `σ ≠ 0` the variable
`SSE/σ²` has law `χ²(N − a)` and is independent of `SSA`. On `V`, `C` multiplies the coefficient
of `1_a` by `σ² + σα² n_a`, and `SSA` is a sum of independent `w_i χ²(1)`, with `w_i` the
eigenvalues of `P_E C` on `E`. They are all equal exactly when the sizes are equal or there are
at most two groups. For two groups `E` is a line, `w = σ² + σα² · 2n₁n₂/N`, and for `σ ≠ 0` and
`N ≥ 3` the ratio `(MSA/MSE)/(1 + θ · 2n₁n₂/N)` has law `F(1, N − 2)` (sizes `1, 2` with
`σα = σ = 1`: `w = 7/3`). For three or more groups of unequal sizes the weights differ (sizes
`1, 1, 2` with `σα = σ = 1`: `2` and `5/2`), and `SSA` is not a scaled chi-squared variable:
its moment generating function `∏ᵢ (1 − 2w_i t)^(−1/2)` is singular at more than one point.
Satterthwaite's approximation, whose law is approximate. Restricted maximum likelihood, best
linear unbiased prediction and mixed-model equations. Models with three or more random factors,
which have no exact `F` test in general (Oehlert, §11.4, p. 260). Bilodeau's Lemma 1 on mixtures
of noncentral chi-squared laws, which the strata route of 1.1 does not need. Randomization
tests. Criteria
for the chi-squared law and the independence of quadratic forms `⟪x, A x⟫` under a Gaussian law
with an arbitrary covariance `C`: 1.1 is only the case where `C` is a combination of orthogonal
projections and the forms are the squared projections onto them, which has the direct route
above.

**Prior formal work.** Pinned Mathlib and Tau Ceti have no random-effects model, variance
component or intraclass correlation, and no roadmap on main states one. Public Lean libraries,
none of them a dependency of Tau Ceti, contain the following related statements, all different
from the targets here.

- facebookresearch/atlas-lean (commit `9b10bd321`): `Domains/Biology/Omics/Pseudobulk.lean`,
  `icc`, the intraclass correlation in variance parameters, with random-intercept
  covariances; `MathlibExt/Probability/Statistics/Measurement/Generalizability.lean`,
  `variance_absolute_relative_errors`, error variances of generalizability theory;
  `MathlibExt/Probability/Statistics/MixedModelEquations.lean`, `isMMESolution_iff`, the
  mixed-model equations; and `MathlibExt/Probability/Statistics/LinearModel/REML.lean`,
  restricted likelihood. No exact laws or intervals.
- mikaelandblom-coder/credible-lean (commit `6fc26f996`), `Credibility/Estimation.lean`:
  `tauHatBS_unbiased`, unbiasedness of the Bühlmann–Straub estimate of the between-risk variance
  in a weighted second-order model; with unit weights its estimate is `(MSA − MSE)/n`, so it
  overlaps the unbiasedness in 2.1, which is stated here for the balanced one-way model.
- google-deepmind/formal-papers-2022 (commit `8ef8ddd10`),
  `arxiv/2212.13612/.../RandomInterceptEM.lean`: `randomInterceptCorr`, the intraclass
  correlation of a random-intercept model as a parametrisation.
- JakobPeterlin/exact_LMM_GOF (commit `6345d5d47`), in `lean/ResidualProcesses/`:
  `BalancedIncidenceProjection.lean` and `BalancedComponentCovariance.lean` (`contribution`), the
  algebra of balanced group-mean projections and of covariances as sums of incidence products;
  `BalancedCrossedSpectrum.lean`, `covariance_actions` and `actual_diagonalization`: in a
  replicated complete crossing of random intercepts (main effects only, no interaction) the
  covariance acts as a scalar on the constant, centred-factor and complement blocks; and
  `BalancedCrossedSampling.lean`, `residual_block_sampling`: the standardized coordinates of one
  such residual block have the standard Gaussian law, and its squared length is the block's
  eigenvalue times their squared length. These are matrix statements block by block; the joint
  law of several strata, the interaction stratum, the mixed models, the `F` laws and the
  intervals are not stated there.
- StatLean/Stat-Lean (commit `b972a0814`), `StatLean/StatisticalModels/MixedEffects/`:
  `Marginal.lean`, `covMatrix_lmmLaw` and `lmmLaw_multivariateGaussian`, the marginal
  covariance `Z Cov(b) Zᵀ + Cov(ε)` and the Gaussian marginal law of a general linear mixed
  model with matrix design and independent effects and errors; in a different encoding it gives
  the covariance in the first part of 2.1 for independent coordinates (2.1 assumes them only
  uncorrelated). `Henderson.lean` and `BLUP.lean` treat the mixed-model equations and
  best linear unbiased prediction. No laws of sums of squares.
- facebookresearch/atlas-lean (commit `9b10bd321`),
  `MathlibExt/Probability/Statistics/DerSimonianLaird*.lean`: the moment estimator of the
  between-study variance in random-effects meta-analysis (known within-study variances), a
  different model.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.IsGaussian.ext` (two Gaussian measures with the same mean and covariance
  are equal) (`Mathlib/Probability/Distributions/Gaussian/CharFun.lean`);
  `ProbabilityTheory.isGaussian_map` and the instance for `μ.map (fun x ↦ c + x)`
  (`Gaussian/Basic.lean`); `ProbabilityTheory.covarianceBilin_stdGaussian` (the covariance of
  `stdGaussian E` is the inner product) and `ProbabilityTheory.integral_id_stdGaussian`
  (`Gaussian/Multivariate.lean`).
- `ProbabilityTheory.covarianceBilin_map` (covariance of an image by `L` is the covariance at
  `L† u`, `L† v`) and `ProbabilityTheory.covarianceBilin_map_const_add`
  (`Mathlib/Probability/Moments/CovarianceBilin.lean`).
- `ProbabilityTheory.HasLaw.comp` (`Mathlib/Probability/HasLaw.lean`);
  `ProbabilityTheory.cdf_eq_real` (`Mathlib/Probability/CDF.lean`);
  `ProbabilityTheory.indepFun_iff_map_prod_eq_prod_map_map`
  (`Mathlib/Probability/Independence/Basic.lean`); `MeasureTheory.measure_union_le`;
  `MeasureTheory.withDensity_absolutelyContinuous`
  (`Mathlib/MeasureTheory/Measure/WithDensity.lean`);
  `MeasureTheory.MemLp.continuousLinearMap_comp`.
- `LinearMap.IsProj.trace` (the trace of a projection is the dimension of its range)
  (`Mathlib/LinearAlgebra/Trace.lean`); `Submodule.finrank_add_finrank_orthogonal`
  (`Mathlib/Analysis/InnerProductSpace/Projection/FiniteDimensional.lean`);
  `Submodule.starProjection`, `EuclideanSpace`, `Measure.pi`.

### From Tau Ceti

All in `TauCeti/Probability/`.

- `TauCeti.Probability.chiSquaredMeasure`, `chiSquaredMeasure_zero` (`χ²(0)` is the Dirac mass
  at `0`), `chiSquaredMeasure_singleton` (no atoms for positive degree), `ae_pos_chiSquaredMeasure`
  (`Distributions/ChiSquared/Basic.lean`); `quantile_chiSquaredMeasure`
  (`Distributions/ChiSquared/Quantile.lean`).
- `TauCeti.Probability.fisherSnedecorMeasure`, `fisherSnedecorMeasure_eq_withDensity`,
  `ae_mem_Ioi_fisherSnedecorMeasure`, `hasLaw_fisherSnedecor_of_chiSquared` (the ratio of
  independent chi-squared variables over their degrees has the `F` law),
  `map_scaled_div_chiSquaredMeasure` (`Distributions/FisherSnedecor/`), with
  `cdf_fisherSnedecorMeasure_eq` (`Cdf.lean`) and `quantile_fisherSnedecorMeasure`
  (`Quantile.lean`) for the numbers in the Checks.
- `TauCeti.Probability.noncentralChiSquaredMeasure (k : ℝ) (l : ℝ≥0)` and
  `noncentralChiSquaredMeasure_zero_noncentrality` (`l = 0` gives `chiSquaredMeasure k`)
  (`Distributions/NoncentralChiSquared/Basic.lean`); `hasLaw_noncentralF_of_noncentralChiSquared`
  (`Distributions/NoncentralF/Basic.lean`), for the noncentral `F` laws read off 4.2 and 4.3.
- `MeasureTheory.Measure.quantile`, `Measure.cdf_quantile` (`cdf μ (μ.quantile t) = t` for
  `t ∈ (0, 1)` when `cdf μ` is continuous), `Measure.strictMonoOn_quantile`,
  `Measure.lt_quantile_iff` (`Quantile.lean`); `MeasureTheory.Measure.continuous_cdf_of_noAtoms`
  (`Cdf.lean`).
- `ProbabilityTheory.HasLaw.iIndepFun_orthogonalProjectionOnto_stdGaussian`
  (`Distributions/Gaussian/Projection.lean`), through GaussianLinearModels 3.2.

### From TauCetiRoadmap.GaussianLinearModels

- `IsCenteredWithCovariance` (2.1) and `groupMean`, `withinSS`, `betweenSS` (4.1), copied
  verbatim.
- 2.2, `integral_inner_apply_add`: for `ε` centred with covariance operator `S`, any linear `A`
  and any `μ`, `E ⟪μ + ε, A(μ + ε)⟫ = trace(A S) + ⟪μ, A μ⟫`.
- 3.2, `hasLaw_pi_norm_sq_starProjection_add_stdGaussian`: for `Z` of law `stdGaussian F`, a
  vector `v` and pairwise orthogonal subspaces `K i`, the vector `(‖P_{K i}(v + Z)‖²)ᵢ` has the
  product law of `χ²(dim K i; ‖P_{K i} v‖²)`.

### From TauCetiRoadmap.TwoWayAnovaAndBalancedDesigns

- `factorSpace` (1.1) and `interactionSS` (3.1), copied verbatim; `effectSpace` and
  `interactionSpace` are used in routes only.
- 1.2, `additiveSpace_starProjection_apply_and_finrank`: for a pairwise proportional family `f`
  and `N ≥ 1`, `(P_L y)ᵢ = ȳ + ∑ₖ (ȳ_{f k i} − ȳ)` for the additive space `L`, and
  `dim L = 1 + ∑ₖ (m_k − 1)`.
- 1.3, `norm_sq_sub_starProjection_additiveSpace`: `‖y − P_L y‖² = residualSS f y` and the
  total sum of squares is `∑ₖ betweenSS (f k) y + residualSS f y`.
- 3.1, `interactionSpace_finrank_and_norm_sq`: for two proportional factors with `a` and `b`
  levels that occur, the interaction space has dimension `(a − 1)(b − 1)` and
  `‖P_I y‖² = interactionSS f g y`.

## References

- G. W. Oehlert, *A First Course in Design and Analysis of Experiments*, W. H. Freeman, 2000;
  the author's edition at
  [users.stat.umn.edu/~gary/book/fcdae.pdf](http://users.stat.umn.edu/~gary/book/fcdae.pdf).
  Locators give the section and the printed page: §11.1–11.8 (pp. 253–274), §12.4
  (pp. 285–288), §13.2.3 (pp. 322–324).
- M. Bilodeau, *Anova of balanced variance component models*, arXiv:2103.13202v1, 2021,
  [arxiv.org/abs/2103.13202](https://arxiv.org/abs/2103.13202). Lemma 1 (p. 3), §2 (p. 4),
  §3 (pp. 4–5), §4, Comments 3 and 4 (pp. 6–7).
