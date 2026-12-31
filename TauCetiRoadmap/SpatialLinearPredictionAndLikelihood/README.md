# Roadmap: spatial linear prediction and likelihood

**Summary.** This roadmap builds the theory of spatial prediction from second-order information
and of likelihood inference for spatially correlated Gaussian data:
- best linear prediction (simple kriging) of a value of a second-order field from finitely many
  observations, with known mean and covariance: the expansion of the mean squared error, the
  existence and almost sure uniqueness of the best predictor for any covariance matrix, the
  closed form `m(x₀) + 𝐤ᵀ𝐊⁻¹(𝐙 − 𝐦)` with kriging variance `k₀ − 𝐤ᵀ𝐊⁻¹𝐤` for a nonsingular one,
  its characterization as an orthogonal projection in `L²`, and, for Gaussian fields, its
  identification with the conditional mean, the best predictor among all square-integrable
  functions of the data;
- best linear unbiased prediction (universal kriging) under a linear trend with unknown
  coefficients: the bordered kriging system, its solvability and the exact criterion for its
  nonsingularity, the closed form through generalized least squares, the fact that the error is
  a contrast, ordinary kriging as the case of a constant mean, and kriging with a variogram for
  intrinsically stationary fields;
- the structural properties of kriging (invariance under scaling and translation, exact
  interpolation), dual kriging and its readings as radial basis interpolation, as the natural
  cubic spline on the line and as minimum-norm interpolation in a reproducing kernel Hilbert
  space; simple cokriging; and the Bayesian reading of universal kriging as the limit of
  Gaussian predictive laws under a flat prior on the trend;
- Gaussian likelihood with covariance `σ²R(τ)`: the profile likelihood, and the restricted
  likelihood of the contrasts, which does not depend on the choice of contrasts and is given
  in closed form up to an explicit constant;
- Matheron's variogram estimator: unbiasedness, its bias under a trend, its law as a weighted
  sum of independent `χ²₁` variables for Gaussian data, and the failure of conditional
  negative definiteness; the variogram of a generalized linear geostatistical model, with its
  automatic nugget;
- a central limit theorem for Gaussian quadratic forms, and the Mardia–Marshall theorem:
  consistency and asymptotic normality of roots of the likelihood equations under
  increasing-domain asymptotics, and its lattice form, under hypotheses that strengthen the
  published ones where the published proof needs more than they give.

The material is the standard graduate content of Stein, Chilès–Delfiner, Cressie,
Gaetan–Guyon, van Lieshout, Diggle–Ribeiro and the Handbook of Spatial Statistics, and of the
paper of Mardia and Marshall (see [References](#references)); the roadmap is a synthesis of
these sources and follows none of them in its organization. Headlines that restate a source
result cite a theorem, definition, section or equation number with its printed page;
corollaries and adaptations carry a proof route.

The roadmap takes its random fields, stationarity notions, semivariograms and conditional
negative definiteness from [SecondOrderRandomFields](../SecondOrderRandomFields/README.md), and
the covariance models of its examples from that roadmap's isotropic, Matérn and variogram
families. Generalized
least squares and Aitken's theorem, and the Gaussian likelihood with covariance `v · I`, come
from [GaussianLinearModels](../GaussianLinearModels/README.md); the representer argument and
natural cubic splines from
[MathematicalStatisticsNonparametric](../MathematicalStatisticsNonparametric/README.md); and
convergence in probability on varying spaces, the Lindeberg–Feller theorem and the laws of
Gaussian quadratic forms from
[MathematicalStatisticsAsymptotic](../MathematicalStatisticsAsymptotic/README.md). Tau Ceti
supplies Gaussian conditioning, Gaussian densities and the range inclusion for positive
semidefinite block matrices. Best linear prediction and the profile likelihood are the starting
point of the theory of prediction under a misspecified covariance and of fixed-domain (infill)
asymptotics.

`Suggested.lean` states, against the pinned Mathlib and Tau Ceti, the headlines below that carry
a Lean name, each with every conclusion the README attaches to it, and the definitions those
statements need. It is not an exhaustive acceptance test: the bullets without a Lean name are
definitions, results supplied by Mathlib, Tau Ceti or other roadmaps, facts about a single
definition, or corollaries that follow in one step from a headline or a supplied result, and
they are targets of the same standing, stated in prose.

Suggested home: `TauCeti/Statistics/Spatial/Kriging/` for Layers 1–4 and
`TauCeti/Statistics/Spatial/Likelihood/` for Layers 5–7.

## How to read the build

Layer 1 is the case of a known mean and covariance. Everything in it is the geometry of `L²(P)`
restricted to the finite-dimensional span of the observations, written in coordinates: the mean
squared error of an affine predictor is a quadratic function of its weights, minimized exactly
at the solutions of `𝐊λ = 𝐤`, which exist for every covariance matrix because the joint
covariance of the predictand and the observations is positive semidefinite. The Gaussian case
adds that linear is best among all predictors. Layer 2 adds an unknown linear trend: the
unbiasedness constraint turns the minimization into a constrained one, whose Lagrange system is
the bordered kriging system. Layer 3 collects what follows from the systems of Layers 1 and 2:
the variogram form of ordinary kriging, invariances, exact interpolation, and dual kriging,
which exchanges the roles of data and predictand and makes kriging an interpolation scheme.
Layer 4 treats several fields at once and the Bayesian reading of Layer 2.

Layers 5–7 are about estimating the covariance. Layer 5 is exact and finite-dimensional: profile
and restricted likelihoods of a Gaussian vector `N(𝐗β, Σ(θ))`. Layer 6 is the moment estimator of
the variogram and the variogram of hierarchical models. Layer 7 is asymptotic: it proves a
central limit theorem for Gaussian quadratic forms and uses it, with the score and information
of Layer 5's likelihood, for the Mardia–Marshall theorem.

The layers are in build order. Layer 3 uses Layers 1 and 2; Layer 4 uses Layers 1–2; Layer 5
uses 2.4; Layer 6 uses only the suppliers; Layer 7 uses Layer 5.

## Conventions

These are fixed for every target. A statement that departs from them is a different target.

- **Namespace.** The implementation is in the namespace `TauCeti`, with Mathlib's
  `ProbabilityTheory` and `MeasureTheory` opened. `Suggested.lean` states the prototypes in the
  namespace `TauCetiRoadmap.SpatialLinearPredictionAndLikelihood`.
- **Fields and observations.** As in SecondOrderRandomFields (§1.1): a random
  field on an index set `T` is `Z : T → Ω → ℝ` on one probability space `(Ω, P)`; it is second
  order (`IsSecondOrderField`) when every `Z t` is in `L²(P)`. Observations are `Z (x i)` for
  sites `x : ι → T` with `ι` a finite type, and the predictand is `Z x₀`. Sites may repeat
  unless a statement says otherwise.
  Means are `P[Z t]`, covariances Mathlib's `cov[·, ·; P]`, variances `Var[·; P]`.
- **Kriging notation.** `𝐊 = obsCov P Z x` is the covariance matrix of the observations,
  `𝐤 = crossCov P Z x x₀` the covariance vector with the predictand, `k₀ = Var Z(x₀)`, and
  `𝐦` the vector of means. Vectors are functions `ι → ℝ`, matrices `Matrix ι ι ℝ` acting by
  `*ᵥ` with dot product `⬝ᵥ`, and `𝟏` the vector of ones.
- **Linear trends.** In Layers 2–4 the field is `Z_β(t) = f(t) ⬝ β + ε(t)` with known regressors
  `f : T → Fin p → ℝ`, unknown `β : Fin p → ℝ` and a centred second-order residual field `ε` with
  known covariance. The design matrix `𝐅 = designMatrix f x` has rows `f(xᵢ)`, and `f₀ = f(x₀)`.
  "For every `β`" is part of both unbiasedness and optimality: a best linear unbiased predictor
  has least mean squared error among unbiased affine predictors at every `β` simultaneously.
- **Inverses.** `K⁻¹` is Mathlib's `Matrix.inv`, which is `0` for a singular matrix. Every closed
  form therefore carries nonsingularity (`IsUnit K.det` or `K.PosDef`) or full column rank
  (`Function.Injective F.mulVec`) as a hypothesis; the existence and characterization theorems
  do not.
- **Stationarity and variograms.** For fields on an additive commutative group `G`, second-order
  stationarity (`IsSecondOrderStationary`), intrinsic stationarity
  (`IsIntrinsicallyStationary`: square-integrable centred increments whose variance depends only
  on the lag), the semivariogram `semivariogram Z P h = Var(Z h − Z 0)/2` and conditional
  negative definiteness (`IsCondNegDef`) are those of SecondOrderRandomFields (§§1.3, 5.1). The
  variogram is `2γ`.
- **Gaussian laws.** Gaussian fields are Mathlib's `IsGaussianProcess`. Gaussian laws on `ℝ^ι` are
  Mathlib's `multivariateGaussian` on `EuclideanSpace ℝ ι`, entered and left through
  `WithLp.toLp 2` and `WithLp.ofLp`; it returns a fallback law for a matrix that is not
  positive semidefinite, so every statement about it carries positive semidefiniteness or
  positive definiteness. Densities are Tau Ceti's `multivariateGaussianPDFReal`, used only for
  positive definite covariance, where its logarithm is not a junk value.
- **Conditioning.** Conditional expectations and variances are Mathlib's `P[X | m]` and
  `Var[X; P | m]` for a sub-σ-algebra `m`; conditioning on observations `Y` uses
  `MeasurableSpace.comap Y`. Conditional laws are Mathlib's `condDistrib`.
- **Convergence.** Convergence in law is Mathlib's `TendstoInDistribution`, on probability spaces
  that may vary with `n`. Convergence in probability on varying spaces is `TendstoInProbability`
  of MathematicalStatisticsAsymptotic (§1.1).
- **Matrix norms.** In Layer 7, `‖M‖` for a matrix is the operator norm for the Euclidean norm
  (the scope `Matrix.Norms.L2Operator`), its largest singular value; for a symmetric matrix it is
  the largest absolute eigenvalue. Derivatives of matrix-valued functions of `θ` are Mathlib's
  `iteratedFDeriv` for that norm. The Frobenius norm is written out as `‖M‖_F² = tr(MᵀM)`.
- **Integrals.** Integrals are Bochner integrals, and every theorem carries the square
  integrability that excludes the junk value `0` of a nonintegrable integrand. Real suprema and
  infima are not used; optimality is stated as `≤` against every competitor or with `IsMinOn`.
- **Locators** are `(Author, number, printed page)` in the editions listed under
  [References](#references). The sign of the Lagrange multiplier in the kriging systems differs
  between the sources; the systems below fix it as written.

## Layer 1: best linear prediction

### 1.1 Simple kriging

- `affineMSE P Y ψ c w = E(ψ − c − ∑ wᵢ Yᵢ)²` is the mean squared error of the affine predictor
  `c + ∑ wᵢ Yᵢ`; `IsBestAffinePredictor P Y ψ c w` says it is least among all affine
  predictors. `bestAffineWeights P Y ψ` is a chosen minimizer (Mathlib's `Classical.epsilon`)
  and `predictionError P Y ψ` its error `ψ − c − ∑ wᵢ Yᵢ`.
- `obsCov P Z x` and `crossCov P Z x x₀` are `𝐊` and `𝐤` (Conventions). `𝐊` is positive
  semidefinite, since `wᵀ𝐊w = Var(∑ wᵢ Z(xᵢ))`.
- **Expansion** (`affineMSE_eq`): for a second-order field,
  `E(Z(x₀) − c − wᵀ𝐙)² = (m(x₀) − c − wᵀ𝐦)² + k₀ − 2wᵀ𝐤 + wᵀ𝐊w` (Stein, §1.2, p. 2).
  Route: expand the square and use bilinearity of covariance.
- **Column space** (`exists_obsCov_mulVec_eq_crossCov`): `𝐤` lies in the column space of `𝐊`
  (Stein, §1.2, p. 3). Route: the joint covariance matrix of `(Z(x₀), 𝐙)` is positive
  semidefinite by Tau Ceti's `TauCeti.posSemidef_covMatrix`, and Tau Ceti's
  `Matrix.PosSemidef.range_toEuclideanLin_toBlocks₂₁_le` puts its off-diagonal block in the range
  of the diagonal block.
- **Minimizers** (`isBestAffinePredictor_iff`): `(c, w)` is best if and only if `𝐊w = 𝐤` and
  `c = m(x₀) − wᵀ𝐦` (Stein, §1.2, (1)–(2), pp. 2–3; Gaetan–Guyon, Proposition 1.9, p. 43, for
  a centred field and invertible `𝐊`). Route: the expansion is a convex quadratic in `(c, w)`
  whose gradient vanishes exactly there.
- **Existence** (`exists_isBestAffinePredictor`) and **uniqueness**
  (`IsBestAffinePredictor.ae_eq`): a best affine predictor always exists, and any two agree
  almost surely, for every covariance matrix (Stein, §1.2, p. 3). Route: the column-space
  theorem gives a solution; two solutions differ by `v` with `𝐊v = 0`, so
  `Var(vᵀ𝐙) = 0`.
- **The chosen predictor** (`isBestAffinePredictor_bestAffineWeights`): for square-integrable
  `Yᵢ` and `ψ`, `bestAffineWeights P Y ψ` is a best affine predictor. Route: the existence
  theorem, applied to the field on `ι ⊕ Unit` that is `Y` on `ι` and `ψ` at the extra point, and
  `Classical.epsilon_spec`.
- **Simple kriging** (`isBestAffinePredictor_simpleKriging`): for nonsingular `𝐊` the best
  affine predictor is `m(x₀) + 𝐤ᵀ𝐊⁻¹(𝐙 − 𝐦)` and its mean squared error, the simple kriging
  variance, is `k₀ − 𝐤ᵀ𝐊⁻¹𝐤 ≤ k₀` (Stein, §1.2, (2), p. 3; Gaetan–Guyon, Proposition 1.9,
  (1.35), p. 43; van Lieshout, Theorem 2.2, (2.9)–(2.10), p. 27; Chilès–Delfiner, (3.2)–(3.3),
  pp. 152–153).

**Checks.**

- Exponential covariance `e^{−|s−t|}` at sites `0, 0.3, 0.7, 1.2` and `x₀ = 0.5`: the simple
  kriging variance is `0.19738 ≤ 1`.
- One observation at `x₁` with `Var Z(x₁) = 0` (`𝐊 = (0)`): `𝐤 = 0` by Cauchy–Schwarz, and every
  `w` with `c = m(x₀) − w m(x₁)` is best; these predictors agree almost surely, since
  `Z(x₁) = m(x₁)` almost surely, so the weights are not unique but the predictor is.
- In that case the closed form with `Matrix.inv`, whose value at `(0)` is `(0)`, gives `w = 0`,
  which is one of the best weights.
- Negative control: dropping the intercept condition, the predictor `𝐤ᵀ𝐊⁻¹𝐙` of a field with
  constant mean `m ≠ 0` has mean squared error larger by `m²(1 − 𝟏ᵀ𝐊⁻¹𝐤)²`, which is
  `0.00039 m²` in the first Check; best affine prediction needs the intercept.
- Two observations at one site (`x₁ = x₂`) with `Var Z(x₁) = 1` and `Cov(Z(x₁), Z(x₀)) = ρ`: `𝐊`
  is the all-ones `2 × 2` matrix, singular, and the best weights are all `w` with `w₁ + w₂ = ρ`.
- In that case, with `Var Z(x₀) = 1` and `ρ = 0.6`, the weights `(0.6, 0)`, `(0.3, 0.3)` and
  `(1.6, −1)` all have mean squared error `k₀ − ρ² = 1 − ρ² = 0.64` and give the same predictor.
- `affineMSE` with no observations (`ι` empty) is `E(ψ − c)² = Var ψ + (Eψ − c)²`, least exactly
  at `c = Eψ`; so `IsBestAffinePredictor` with `ι` empty says `c = Eψ`.
- `affineMSE` vanishes at `c = 0` and `w = eᵢ` when `ψ = Yᵢ`: an observation predicts itself
  exactly.
- Negative control for `affineMSE`: with no observations (`ι` empty) and `ψ` a Cauchy variable,
  `(ψ − c)²` is not integrable for any `c`, the Bochner integral is the junk value `0`, and every
  `c` satisfies `IsBestAffinePredictor`; every theorem above assumes square integrability.
- `bestAffineWeights` with `ι` empty is `(Eψ, 0)`: the best predictor is unique, so the choice is
  forced.
- `bestAffineWeights` with one observation `Y₁ = ψ` of positive variance is `(0, 1)`.
- `predictionError` with `ι` empty is `ψ − Eψ`.
- `predictionError` with one observation `Y₁ = ψ` of positive variance is `0`.
- `predictionError` in the first Check has second moment `0.19738`, the simple kriging variance.
- Negative control for `predictionError`: it is the error of the best affine predictor, not of
  the conditional mean. For `X` standard normal, `Y₁ = X` and `ψ = X² − 1`, `Cov(Y₁, ψ) = 0`, so
  `predictionError` is `X² − 1`, with second moment `2`, while `ψ − E(ψ | Y₁) = 0`.
- Negative control for `bestAffineWeights`: with one observation of variance `0` (the second
  Check) the choice is some `(m(x₀) − w m(x₁), w)` that the definition does not determine, while
  `predictionError` is determined almost surely; statements about the chosen predictor are
  statements up to `P`-null sets.
- `obsCov` of the exponential covariance at sites `0, 0.3` is `[[1, e^{−0.3}], [e^{−0.3}, 1]]`,
  `e^{−0.3} = 0.74082`.
- `obsCov` at repeated sites has equal rows.
- `crossCov` in the first Check is `(e^{−0.5}, e^{−0.2}, e^{−0.2}, e^{−0.7})`
  `= (0.60653, 0.81873, 0.81873, 0.49659)`, and `crossCov P Z x (x i)` is column `i` of `obsCov`.
- Negative control for `obsCov` and `crossCov`: they are covariances, not second moments; adding
  a constant `a ≠ 0` to the field changes `E Z(xᵢ)Z(xⱼ)` but neither matrix, which is why the
  intercept in 1.1 carries the means.

### 1.2 Projection

- **Orthogonality** (`isBestAffinePredictor_iff_cov_eq_zero`): `(c, w)` is best if and only if
  the error `Z(x₀) − c − wᵀ𝐙` is uncorrelated with every `Z(xᵢ)` and `c = m(x₀) − wᵀ𝐦` (Stein,
  §1.3, pp. 4–5). Route: `Cov(Z(xᵢ), error) = (𝐤 − 𝐊w)ᵢ`.
- **Pythagoras** (`IsBestAffinePredictor.variance_eq_add`): `Var Z(x₀) = Var Ẑ + E(Z(x₀) − Ẑ)²`
  for a best `Ẑ`. Route: the error `Z(x₀) − Ẑ` has mean `0` and, by orthogonality, is
  uncorrelated with `Ẑ`, so the variance of `Z(x₀) = Ẑ + (Z(x₀) − Ẑ)` splits.
- **Linearity in the predictand** (`IsBestAffinePredictor.add_smul`): best affine predictors of
  `ψ` and `ψ'` from the same observations combine linearly into the best affine predictor of
  `aψ + bψ'`. Route: orthogonality is preserved by linear combinations.
- **Projection in `L²`** (`starProjection_span_eq_of_isBestAffinePredictor`): the orthogonal
  projection, Mathlib's `Submodule.starProjection`, of the centred predictand onto the span of the
  centred observations in `L²(P)` is the centred best affine predictor `∑ wᵢ (Z(xᵢ) − m(xᵢ))`
  (Stein, §1.3, pp. 4–5). The span is written as the range of Mathlib's
  `Fintype.linearCombination`, which `Fintype.range_linearCombination` identifies with
  `Submodule.span`; that range is finite-dimensional by instance, so the projection exists
  without a local instance.
- For an arbitrary, possibly infinite, set of observed sites `S ⊆ T`, the best linear predictor
  is defined as the mean plus the projection of the centred predictand onto the closed linear
  span of the centred `Z(s)`, `s ∈ S`; its existence, minimality and orthogonality
  characterization are Mathlib's `Submodule.starProjection_minimal` and
  `Submodule.norm_eq_iInf_iff_real_inner_eq_zero` applied to that closed subspace. For finite
  `S` the previous bullet identifies it with simple kriging.

**Checks.**

- In the first Check of 1.1, the error is uncorrelated with each of the four observations to
  rounding, and `Var Ẑ = 1 − 0.19738 = 0.80262`.
- Negative control: the weights `w = 𝐤` (correlations as weights) give error covariances
  `𝐤 − 𝐊𝐤`, between `−1.20` and `−1.01`, in that Check, and mean squared error `2.178`.

### 1.3 The best predictor and Gaussian conditioning

- **Conditional mean** (`integral_sq_sub_eq_integral_condVar_add`): for `X ∈ L²` and a
  sub-σ-algebra `m`, every square-integrable `m`-measurable `t` satisfies
  `E(X − t)² = E Var(X | m) + E(E(X | m) − t)²`, and `t` minimizes the mean squared error among
  such predictors if and only if `t = E(X | m)` almost surely (Diggle–Ribeiro, Theorem 6.1,
  p. 135; van Lieshout, Theorem 2.3, p. 28). For `m = σ(Y)` the `m`-measurable predictors are
  the `t(Y)` with `t` measurable. Diggle–Ribeiro omit `E X² < ∞`. Route: Mathlib's
  `integral_condVar_add_variance_condExp` is the case of a constant `t`; the general case is
  orthogonality of `X − E(X | m)` to `L²(m)`.
- Gaussian conditioning is supplied: for `(X₁, X₂)` Gaussian with positive semidefinite
  covariance, the conditional law of `X₁` given `X₂` is Gaussian with the pseudoinverse
  regression mean and the generalized Schur complement, and with the classical forms
  `μ₁ + Σ₁₂Σ₂₂⁻¹(x₂ − μ₂)` and `Σ₁₁ − Σ₁₂Σ₂₂⁻¹Σ₂₁` when `Σ₂₂` is positive definite (Tau Ceti's
  `TauCeti.Probability.condDistrib_multivariateGaussian`,
  `EuclideanSpace.gaussianCondMean_of_posDef`, `Matrix.gaussianCondCov_of_posDef`;
  Diggle–Ribeiro, Theorem 6.2, p. 136, which omits the nonsingularity of `Σ₂₂`).
- **Gaussian fields** (`condExp_eq_simpleKriging`): for a Gaussian field with measurable
  coordinates and nonsingular `𝐊`, `E(Z(x₀) | 𝐙)` is the simple kriging predictor and
  `Var(Z(x₀) | 𝐙)` is the constant `k₀ − 𝐤ᵀ𝐊⁻¹𝐤` (Stein, §1.2, p. 3; Gaetan–Guyon, p. 44;
  Diggle–Ribeiro, (6.6)–(6.8), pp. 136–137). Route: the supplied conditional law.
- With the first bullet, for a Gaussian field simple kriging is the best predictor among all
  square-integrable functions of the data.

**Checks.**

- `T = Fin 2`, `Z` bivariate normal with unit variances and correlation `ρ`: `E(Z₀ | Z₁) = ρZ₁`
  and `Var(Z₀ | Z₁) = 1 − ρ²`.
- Negative control: `T = Fin 2`, `Z₁ = X` standard normal and `Z₀ = X² − 1`, a non-Gaussian
  field with nonsingular `𝐊 = (1)`. `Cov(Z₀, Z₁) = E X³ = 0`, so simple kriging predicts `0` with
  mean squared error `Var(X² − 1) = 2`, while `E(Z₀ | Z₁) = Z₁² − 1` predicts exactly; the
  Gaussian hypothesis of the last bullet cannot be dropped.

### Dependencies

SecondOrderRandomFields §1.1; Mathlib's covariance, `L²` projection and
conditional variance; Tau Ceti's Gaussian conditioning, covariance matrices and block range
inclusion.

## Layer 2: universal and ordinary kriging

### 2.1 Unbiased prediction

- `designMatrix f x` is `𝐅`; `ukMSE P ε f x x₀ β c w` is the mean squared error at parameter `β`
  of `c + ∑ wᵢ Z_β(xᵢ)` as a predictor of `Z_β(x₀)`; `IsUnbiasedPredictor` says that its error
  has mean zero for every `β`; `IsBLUP P ε f x x₀ w` says that `∑ wᵢ Z_β(xᵢ)` is unbiased and has
  least mean squared error among unbiased affine predictors for every `β`.
- **Unbiasedness** (`isUnbiasedPredictor_iff`): `c + wᵀ𝐙` is unbiased if and only if `c = 0` and
  `𝐅ᵀw = f₀` (Stein, §1.5, (8), p. 7; Gaetan–Guyon, Proposition 1.10, p. 44).
- Hence an unbiased affine predictor exists if and only if `f₀` lies in the column space of `𝐅ᵀ`
  (Stein, §1.5, p. 7): the previous bullet with `c = 0`.

**Checks.**

- `f ≡ 1` (`p = 1`): unbiased weights are those summing to `1`.
- Negative control: `f(t) = (1, t)` with all sites equal to `0` and `x₀ = 1`: `f₀ = (1, 1)` is not
  in the column space of `𝐅ᵀ`, whose columns are all `(1, 0)`, and no unbiased predictor
  exists.
- `designMatrix` of `f ≡ 1` is the column `𝟏`, and of `f(t) = (1, t)` at the sites of the first
  Check of 1.1 it has rows `(1, 0)`, `(1, 0.3)`, `(1, 0.7)`, `(1, 1.2)`.
- With `p = 0` (no trend) `designMatrix` is the empty `ι × Fin 0` matrix, `ukMSE` is the
  `affineMSE` of the field `ε`, and `IsUnbiasedPredictor` says only `c = 0`.
- Negative control for `designMatrix`: with `f(t) = (1, t)` and all sites at `0` it has rank `1`,
  so `Function.Injective (designMatrix f x).mulVec` fails and the closed form of 2.4 is not
  available.
- For an unbiased predictor `ukMSE` does not depend on `β`: it is `Var(ε(x₀) − ∑ wᵢ ε(xᵢ))`.
- Negative control for `ukMSE` and `IsUnbiasedPredictor`: for `f ≡ 1` the predictor `0`
  (`c = 0`, `w = 0`) has `ukMSE = β² + k₀`, unbounded in `β`; and `c + ∑ wᵢ Z_β(xᵢ)` with `c ≠ 0`
  is never unbiased, even when `∑ wᵢ = 1`.

### 2.2 The kriging system

- `blupWeights P ε f x x₀` is a chosen best linear unbiased predictor (its weights, Mathlib's
  `Classical.epsilon`).
- **The chosen weights** (`isBLUP_blupWeights`): whenever an unbiased predictor exists,
  `blupWeights P ε f x x₀` gives a best linear unbiased predictor. Route: solvability and the
  system below, and `Classical.epsilon_spec`.
- **The system** (`isBLUP_iff`): `w` gives a best linear unbiased predictor if and only if there
  is `μ` with `𝐊w + 𝐅μ = 𝐤` and `𝐅ᵀw = f₀` (Stein, §1.5, (9), p. 8; Chilès–Delfiner,
  (3.17), p. 164, for `f ≡ 1`; Gaetan–Guyon, Proposition 1.10, p. 44). Route: under
  unbiasedness the mean squared error is `Var(ε(x₀) − wᵀε)`, a convex quadratic in `w` on the
  affine set `𝐅ᵀw = f₀`; the system is its first-order condition.
- **Solvability** (`exists_krigingSystem`): the system has a solution whenever an unbiased
  predictor exists, whatever the rank of `𝐊` and `𝐅`. Route: as in 1.1, with the column-space
  theorem applied to the projected problem.
- **Uniqueness** (`IsBLUP.ae_eq`): two best linear unbiased predictors agree almost surely for
  every `β`. Route: the difference `(v, δ)` of two solutions of the system satisfies
  `𝐊v + 𝐅δ = 0` and `𝐅ᵀv = 0`, so `vᵀ𝐊v = −vᵀ𝐅δ = 0` and `Var(∑ vᵢ ε(xᵢ)) = 0`; the trend terms
  `vᵀ𝐅β` vanish.

**Checks.**

- In the first Check of 1.1 with `f(t) = (1, t)`, the solution of the bordered system gives
  weights `(0.00869, 0.49239, 0.49284, 0.00608)`; these are `blupWeights`, since `𝐊` is
  nonsingular and `𝐅` has full column rank, so the best weights are unique.
- At a data site `x₀ = xᵢ` with nonsingular `𝐊`, `blupWeights` is `eᵢ` (3.2).
- `IsBLUP` with `f ≡ 1` and one site holds exactly at `w = 1`: unbiasedness forces it.
- `IsBLUP` with `p = 0` and centred `ε` says that `(0, w)` is a best affine predictor of `ε(x₀)`
  with intercept `0`, that is, simple kriging.
- Negative control for `IsBLUP`: with `f ≡ 1`, the simple kriging weights of the first Check of
  1.1, `(0, 0.49016, 0.49016, 0)`, sum to `0.98033 ≠ 1`, so they are not unbiased and `IsBLUP`
  fails for them.
- Negative control for `blupWeights`: in the negative control of 2.1 no unbiased predictor exists,
  `IsBLUP` holds for no `w`, and `blupWeights` is an arbitrary vector; `isBLUP_blupWeights` assumes
  the existence.
- Negative control: minimizing `ukMSE` at one fixed `β` over unbiased predictors gives the same
  weights, but minimizing it over all affine predictors at that `β` gives the simple kriging
  predictor with known mean `f(t)ᵀβ`, which is biased at other `β`; "best for every `β`" and
  unbiasedness are both needed.

### 2.3 The bordered matrix

- **Nonsingularity** (`det_borderedMatrix_ne_zero_iff`): for positive semidefinite `𝐊`, the
  bordered matrix `[[𝐊, 𝐅], [𝐅ᵀ, 0]]` (Mathlib's `Matrix.fromBlocks`) is nonsingular if and only
  if `𝐅` has full column rank and `ker 𝐊 ∩ ker 𝐅ᵀ = 0`. Route: elementary linear algebra on a
  kernel vector `(v, μ)`: `vᵀ𝐊v = −vᵀ𝐅μ = 0` forces `𝐊v = 0`.
- In particular the bordered matrix is nonsingular for positive definite `𝐊` and `𝐅` of full
  column rank (Chilès–Delfiner, p. 170, for the system (3.22)): then `ker 𝐊 = 0`.

**Checks.**

- `𝐊 = diag(1, 0)`, `𝐅 = 𝟏`: the bordered determinant is `−1`, so it is nonsingular although `𝐊`
  is singular. Chilès–Delfiner, p. 164, state that the ordinary kriging system has a unique
  solution if and only if the covariance is strictly positive definite; only the "if" holds.
- Negative control: `𝐊 = diag(1, 0)` and `𝐅 = (1, 0)ᵀ`: `e₂ ∈ ker 𝐊 ∩ ker 𝐅ᵀ`, and the bordered
  matrix is singular.

### 2.4 Universal kriging in closed form

- `glsMatrix K F = (𝐅ᵀ𝐊⁻¹𝐅)⁻¹𝐅ᵀ𝐊⁻¹`, so that `β̂ = glsMatrix K F *ᵥ 𝐙` is the generalized
  least-squares estimate.
- **Universal kriging** (`isBLUP_universalKriging`): for nonsingular `𝐊` and `𝐅` of full column
  rank, the weights `𝐊⁻¹𝐤 + 𝐊⁻¹𝐅(𝐅ᵀ𝐊⁻¹𝐅)⁻¹g` with `g = f₀ − 𝐅ᵀ𝐊⁻¹𝐤` give the best linear
  unbiased predictor, which equals `f₀ᵀβ̂ + 𝐤ᵀ𝐊⁻¹(𝐙 − 𝐅β̂)`, and its mean squared error is
  `k₀ − 𝐤ᵀ𝐊⁻¹𝐤 + gᵀ(𝐅ᵀ𝐊⁻¹𝐅)⁻¹g` (Stein, §1.5, (10)–(11), p. 8; Gaetan–Guyon,
  Proposition 1.10, (1.36)–(1.37), p. 44, and pp. 44–45; van Lieshout, §2.10, (2.14)–(2.15),
  pp. 32–33).
- The estimator `β̂` is Aitken's generalized least-squares estimator of
  [GaussianLinearModels](../GaussianLinearModels/README.md), §2.4, read in coordinates
  (`F = EuclideanSpace ℝ ι`, `S = toEuclideanLin 𝐊`): it is unbiased with covariance
  `(𝐅ᵀ𝐊⁻¹𝐅)⁻¹`, it is the best unbiased affine estimator of every `⟪c, β⟫`, and `𝐅β̂` is the
  unique minimizer of `(𝐳 − 𝐅b)ᵀ𝐊⁻¹(𝐳 − 𝐅b)`, hence the maximum-likelihood estimate of `β` for
  Gaussian `𝐙`. These are §2.4's, not targets here.

**Checks.**

- In the Check of 2.2, the closed form and the bordered system agree, and the mean squared error
  is `0.197622`, larger than the simple kriging variance `0.197375` by `gᵀ(𝐅ᵀ𝐊⁻¹𝐅)⁻¹g`.
- `glsMatrix` with `𝐊 = I₄` and `𝐅 = 𝟏` is `(1/4, 1/4, 1/4, 1/4)`: `β̂` is the sample mean.
- `glsMatrix` with the exponential `𝐊` of the first Check of 1.1 and `𝐅 = 𝟏` is
  `(0.36102, 0.10881, 0.13898, 0.39119)`, summing to `1`; the end sites get the larger weights.
- For nonsingular `𝐊` and `𝐅` of full column rank, `glsMatrix K F * F = 1`: with `f(t) = (1, t)` in
  the first Check of 1.1 the product is the identity to rounding.
- Negative control: with `𝐅 = (𝟏, 𝟏)` (two equal regressors) `𝐅ᵀ𝐊⁻¹𝐅` is singular, its
  `Matrix.inv` is `0`, and the closed form returns the simple kriging weights `𝐊⁻¹𝐤`, which are
  not unbiased; the full-rank hypothesis is needed, although a best linear unbiased predictor
  still exists by 2.2.

### 2.5 Contrasts

- **The error is a contrast** (`IsBLUP.error_contrast`): the error of a best linear unbiased
  predictor has mean zero for every `β` and is uncorrelated with every contrast `cᵀ𝐙`,
  `𝐅ᵀc = 0` (Stein, §1.5, pp. 8–9; Handbook, ch. 6, p. 82).
- **Dependence on contrasts only** (`isBLUP_iff_of_contrastVariance_eq`): two residual fields
  whose contrasts of `(Z(x₀), 𝐙)` have equal variances have the same best linear unbiased
  predictors with the same mean squared errors (Stein, §1.5, pp. 8–9). This is what makes kriging
  with a variogram (3.1) possible.

**Checks.**

- For `f ≡ 1`, `ε` and `ε + Y` with `Y` independent of `ε`, `E Y = 0` and `Var Y = 1` (a centred
  random constant)
  have equal contrast variances, and in the first Check of 1.1 they have the same ordinary kriging
  weights `(0.00710, 0.49230, 0.49290, 0.00770)`, although their covariance matrices differ by
  `𝟏𝟏ᵀ`.
- Negative control: with no trend (`p = 0`), every coefficient vector is a contrast because
  the transposed design matrix takes values in the zero-dimensional trend space. With one
  observation, take independent centred `ε₀`, `ε₁` and `Y`, each of variance `1`, where `ε₀`
  is the target and `ε₁` is observed. Adding the same `Y` to both coordinates changes the
  variance of the contrast `(0, 1)` from `1` to `2`, so the equal-variance hypothesis fails.
  The mean squared prediction error changes from `1 + w²` to `2 − 2w + 2w²`, and the best
  weight changes from `0` to `1/2`.

### 2.6 Ordinary kriging

- **Ordinary kriging** (`isBLUP_ordinaryKriging`): for `p = 1`, `f ≡ 1` and nonsingular `𝐊`, the
  weights `𝐊⁻¹𝐤 + ((1 − 𝟏ᵀ𝐊⁻¹𝐤)/(𝟏ᵀ𝐊⁻¹𝟏)) 𝐊⁻¹𝟏` give the best linear unbiased predictor, they
  sum to `1`, and its mean squared error is `k₀ − 𝐤ᵀ𝐊⁻¹𝐤 + (1 − 𝟏ᵀ𝐊⁻¹𝐤)²/(𝟏ᵀ𝐊⁻¹𝟏)` (van Lieshout,
  Theorem 2.4, (2.12)–(2.13), p. 31; Chilès–Delfiner, (3.17)–(3.18), p. 164). Route: 2.4 with
  `𝐅 = 𝟏`; `𝟏ᵀ𝐊⁻¹𝟏 > 0` because `𝐊` is positive definite and `ι` is nonempty.

**Checks.**

- In the first Check of 1.1: weights `(0.00710, 0.49230, 0.49290, 0.00770)`, summing to `1`, and
  mean squared error `0.197619`, between the simple and the universal kriging values.
- Negative control: with `ι` empty there is no unbiased predictor (`𝐅ᵀw = 0 ≠ 1`), and the formula
  divides by `𝟏ᵀ𝐊⁻¹𝟏 = 0`; nonemptiness is a hypothesis.

### Dependencies

Layer 1 (1.1 for the column-space argument); GaussianLinearModels §2.4; Mathlib's block
determinants.

## Layer 3: variograms, invariances and dual kriging

### 3.1 Kriging with a variogram

- `variogramMSE γ x x₀ λ = 2 ∑ λᵢ γ(x₀ − xᵢ) − ∑ λᵢλⱼ γ(xᵢ − xⱼ)`.
- **Mean squared error** (`integral_sq_sub_eq_variogramMSE`): for an intrinsically stationary
  field on an additive group and weights summing to `1`, the error `Z(x₀) − ∑ λᵢ Z(xᵢ)` is a
  contrast and `E(Z(x₀) − ∑ λᵢ Z(xᵢ))² = variogramMSE γ x x₀ λ` with `γ` the semivariogram
  (Cressie, §3.2, (3.2.4)–(3.2.7), p. 120; Chilès–Delfiner, (3.19), p. 164). No mean or
  variance of `Z(t)` itself enters. Route: the error is `∑ λᵢ (Z(x₀) − Z(xᵢ))`, centred, and the
  variance identity for contrasts of SecondOrderRandomFields (§5.1).
- **The variogram system** (`isMinOn_variogramMSE_iff`): for an even conditionally negative
  definite `γ` and nonempty `ι`, a minimizer over the weights summing to `1` exists; `λ` is one
  if and only if `∑ⱼ λⱼ γ(xᵢ − xⱼ) + μ = γ(x₀ − xᵢ)` for all `i` and some `μ`; and the minimum is
  then `∑ λᵢ γ(x₀ − xᵢ) + μ` (Cressie, §3.2, (3.2.8)–(3.2.12), p. 121; Chilès–Delfiner, (3.19),
  p. 164, with the opposite sign of `μ`). Route: for weights summing to `1`, the coefficients
  `1` at `x₀` and `−λᵢ` at `xᵢ` sum to `0`, and conditional negative definiteness with evenness
  gives `variogramMSE γ x x₀ λ ≥ γ(0)`; on the directions `d` with `∑ dᵢ = 0` the quadratic part
  is `−∑ dᵢdⱼ γ(xᵢ − xⱼ) ≥ 0`, so the function is convex there. A convex quadratic bounded below
  on an affine set attains its minimum, and the system is its Lagrange condition.
- **Closed form** (`variogramMSE_closedForm`): for `γ` even and conditionally negative definite,
  as in the previous bullet, if `Γ = (γ(xᵢ − xⱼ))` is nonsingular and `𝟏ᵀΓ⁻¹𝟏 ≠ 0`, the minimum
  is `𝛄ᵀΓ⁻¹𝛄 − (𝟏ᵀΓ⁻¹𝛄 − 1)²/(𝟏ᵀΓ⁻¹𝟏)`, `𝛄 = (γ(x₀ − xᵢ))ᵢ`, attained at `Γ⁻¹(𝛄 − μ𝟏)` with
  `μ = (𝟏ᵀΓ⁻¹𝛄 − 1)/(𝟏ᵀΓ⁻¹𝟏)` (Cressie, §3.2, p. 122, who states neither the nonsingularity of
  `Γ` nor `𝟏ᵀΓ⁻¹𝟏 ≠ 0`). Without conditional negative definiteness the formula gives a
  stationary point that need not be a minimum.
- The system and its solutions are unchanged when `γ` is replaced by `γ + c`, and the minimum
  value shifts by `c`: under `∑ λⱼ = 1` the added terms are `c𝟏` on both sides.
- **Agreement with ordinary kriging** (`isMinOn_variogramMSE_iff_isBLUP`): for a second-order
  stationary field, the minimizers of `variogramMSE` of its semivariogram among weights summing
  to `1` are exactly the ordinary kriging weights of 2.6 for the centred field, with `μ` of
  opposite sign (Chilès–Delfiner, p. 164; Gaetan–Guyon, p. 45). Route: `γ(h) = C(0) − C(h)`
  (SecondOrderRandomFields, §1.3), and the first bullet equates `variogramMSE` with the ordinary
  kriging mean squared error on that affine set.

**Checks.**

- With `γ = 1 − e^{−|h|}` in the first Check of 1.1: the variogram system gives the ordinary
  kriging weights of 2.6 with `μ = 0.012363`, the opposite of the ordinary kriging multiplier,
  and the minimum `0.197619` equals the closed form.
- Brownian motion on `ℝ` (intrinsically stationary, not second-order stationary), with
  `γ(h) = |h|/2`, sites `0` and `1`, `x₀ = 1/2`: the system gives `λ = (1/2, 1/2)` and `μ = 0`,
  and the minimum is `2γ(1/2) − γ(1)/2 = 1/4`, which is `Var(B(1/2) − B(1)/2)`.
- `γ + c`: with `c = 0.7` the solution `(λ, μ)` is unchanged to rounding.
- Negative control: `γ(h) = h²/2`, the semivariogram of `Z(t) = tX` with `Var X = 1`, at sites
  `0, 1, 3`: `Γ` is nonsingular (`det Γ = 9`) but `𝟏ᵀΓ⁻¹𝟏 = 0`, so the closed form divides by
  zero, while the minimum exists (it is `0`, attained on a line of weights, since `Z(x₀)` is a
  multiple of `Z(1)`); the hypothesis `𝟏ᵀΓ⁻¹𝟏 ≠ 0` cannot be dropped from Cressie's formula.
- Negative control: `γ(h) = −|h|/2`, which is even but not conditionally negative definite, at
  sites `0, 1` and `x₀ = 1/2`: `Γ` is nonsingular and `𝟏ᵀΓ⁻¹𝟏 = −4`, but on `λ = (t, 1 − t)`
  the function is `−1/2 + t(1 − t)`, unbounded below; the closed form gives the stationary value
  `−1/4` at `t = 1/2`, which is no minimum.
- `variogramMSE` at a data site, `x₀ = xᵢ` with `λ = eᵢ`, is `2γ(0) − γ(0) = γ(0)`, which is `0`
  for a semivariogram.
- Negative control for `variogramMSE`: it is a mean squared error only for weights summing to `1`.
  For the Brownian motion of the second Check (two-sided, `B(0) = 0`), `λ = (1, 1)` at sites `0`
  and `1` and `x₀ = 1/2` give `variogramMSE = 2(γ(1/2) + γ(1/2)) − 2γ(1) = 0`, while
  `E(B(1/2) − B(0) − B(1))² = 1/2`.

### 3.2 Invariances and exact interpolation

- Kriging weights and kriging variances do not depend on the observed values: they are
  functions of `𝐊`, `𝐤`, `k₀`, `𝐅` and `f₀` only.
- **Scaling** (`isBLUP_const_mul_iff`): replacing `ε` by `cε`, `c ≠ 0` (the covariance by
  `c² > 0`), leaves the best linear unbiased predictors unchanged and multiplies the mean
  squared error of every unbiased predictor by `c²` (Chilès–Delfiner, p. 153). For simple kriging
  the same holds for `𝐊w = 𝐤` by 1.1.
- **Translation** (`isBLUP_add_iff`): on an additive group, if the covariance of `ε` is
  invariant under translation by `h` and `f(t + h) = M f(t)` with `M` invertible, translating
  every site by `h` changes neither the best linear unbiased predictors nor their mean squared
  errors (Chilès–Delfiner, p. 153, for simple kriging). The condition on `f` says that the span
  of the regressors is translation invariant, as for polynomials of bounded degree; for simple
  kriging, translation invariance of the covariance suffices, by 1.1.
- **Exact interpolation** (`isBestAffinePredictor_single`, `isBLUP_single`): at a data site
  `x₀ = xᵢ` the observation `Z(xᵢ)` is a best affine and a best linear unbiased predictor with
  mean squared error `0`; for nonsingular `𝐊` it is the only one (Gaetan–Guyon, p. 45).
  With singular `𝐊` other weights give the same predictor almost surely.

**Checks.**

- Scaling the exponential covariance of 2.2 by `3` leaves the weights unchanged to rounding.
- Translation by `2` of the configuration of 2.2: with `f(t) = (1, t)` the weights agree to
  `2 × 10⁻¹⁶`.
- Negative control: with `f(t) = (1, t²)` or `(1, sin t)`, for which no `M` exists, the weights
  change by `0.028` and `0.025` in maximum norm; the condition on the span cannot be dropped.
- At `x₀ = 0.7` (the third site) with `f(t) = (1, t)` the weights are `e₃` to rounding.

### 3.3 Dual kriging

- **Dual kriging** (`dualKriging`): for a symmetric kernel `K` on `T`, regressors `f` and sites
  with nonsingular bordered matrix, let `(b, c)` solve `[[𝐊, 𝐅], [𝐅ᵀ, 0]](b, c) = (z, 0)`. Then
  `𝐅ᵀb = 0`, `z*(t) = ∑ bᵢ K(xᵢ, t) + f(t) ⬝ c` interpolates the data, and at every `x₀` the
  kriging prediction `∑ wᵢ zᵢ` from the solution `(w, μ)` of the kriging system at `x₀` equals
  `z*(x₀)` (Chilès–Delfiner, §3.4.9, (3.44)–(3.49), pp. 186–187). `(b, c)` does not depend on
  `x₀`. Route: symmetry of the bordered matrix.
- When `K` is the covariance of `ε`, the kriging system of the previous bullet is that of 2.2,
  so `z*` is the universal kriging prediction at every point.
- For a stationary isotropic `K(s, t) = φ(‖s − t‖)` and polynomial `f`, `z*` is a radial basis
  function interpolant with polynomial side conditions `𝐅ᵀb = 0` (Chilès–Delfiner, p. 187).
- **The cubic spline** (`dualKriging_cube_isNaturalCubicSpline`): on `ℝ`, the kernel `|s − t|³`
  with `f(t) = (1, t)` and at least two sites, pairwise distinct, has a nonsingular bordered
  matrix, and the
  interpolant `z*` is `C²`, cubic between consecutive sites and affine outside the hull of the
  sites: it is the natural cubic spline interpolating the data, in the sense of
  MathematicalStatisticsNonparametric, §5.8 (cf. Gaetan–Guyon, p. 45, where simple kriging with
  the compactly supported cubic covariance (1.8) gives a cubic spline; here the kernel is `|h|³`
  with linear drift, and the route is this roadmap's own). `|h|³` is not positive
  semidefinite; 3.3 needs only symmetry. Route: for nonsingularity, a kernel vector `(b, c)`
  gives an interpolant `g` of the data `0` with `𝐅ᵀb = 0`, which is `C²`, cubic between sites and
  affine outside the hull; integrating `(g'')²` by parts on each piece leaves only products of
  `g'''` and values of `g` at the sites, which vanish, so `g'' = 0`, `g` is affine and vanishes at
  two sites, hence `g = 0`; then the jumps `12bᵢ` of `g'''` at the sites and `c` vanish.
  `𝐅ᵀb = 0` kills the cubic and quadratic terms of `∑ bᵢ (t − xᵢ)³` outside the hull.
- **Minimum-norm interpolation** (`dualKriging_isMinOn_norm`): in a real reproducing kernel
  Hilbert space `H` on `T` (Mathlib's `RKHS`), with kernel matrix at the sites positive
  definite, `g = ∑ (𝐊⁻¹z)ᵢ k_{xᵢ}` (`kₓ` is `RKHS.kerFun H x 1`) interpolates `z`, its value at `t`
  is the dual kriging form `∑ (𝐊⁻¹z)ᵢ K(xᵢ, t)`, and it is the unique interpolant of least norm.
  This is dual kriging with `p = 0`, and the simple kriging predictor of a centred field with
  covariance the kernel of `H`. Route: the argument of the representer theorem of
  MathematicalStatisticsNonparametric, §5.8: an interpolant minus `g` vanishes at every site,
  hence is orthogonal to every `k_{xᵢ}`.

**Checks.**

- Dual kriging with the exponential covariance and `f(t) = (1, t)` on the sites of 2.2 and data
  `(1, −0.5, 2, 0.3)`: `∑ wᵢzᵢ = z*(x₀) = 0.75000` at `x₀ = 0.5` and `−0.02577` at `x₀ = 2`.
- The cubic kernel with `f(t) = (1, t)` at the sites `0.4, 1.3, 2.1, 3.6, 4.7` and data
  `(1, −0.5, 2, 0.3, 1.1)`: `z*` agrees with the natural cubic spline interpolant of the data to
  `4 × 10⁻¹⁴` on the hull `[0.4, 4.7]`.
- In that Check `z*` is affine outside the hull, and agrees there with the affine extension of
  the natural spline to `10⁻¹³`.
- Negative control: at those sites and data, the cubic kernel without the drift (`p = 0`) gives
  an interpolant with cubic coefficient `∑ bᵢ = 0.348` beyond the hull, so it is not a natural
  spline.
- Negative control: with `f ≡ 1` alone the bordered system is nonsingular and interpolates, but
  `z*'' = 6 ∑ bᵢ |t − xᵢ|` is `0.446` at `t = 0.4` and `−0.446` at `t = 4.7`, not `0`; both
  regressors are needed for the natural spline.

### Dependencies

Layers 1 and 2; SecondOrderRandomFields §§1.3, 5.1; MathematicalStatisticsNonparametric §5.8;
Mathlib's `RKHS`.

## Layer 4: cokriging and the Bayesian reading

### 4.1 Simple cokriging

- **More observations predict better** (`IsBestAffinePredictor.affineMSE_le_comp`): a best
  affine predictor from a family of observations `Y` has mean squared error at most that of
  every affine predictor from `Y ∘ e`, for any map `e` of finite types; for injective `e` that
  is any subfamily. Route: an affine predictor from `Y ∘ e` is one from `Y`, with weight
  `∑_{e(j) = i} w'ⱼ` at `i` (the subfamily's weights extended by `0` when `e` is injective), and
  the optimality of the best predictor applies to it.
- Simple cokriging is simple kriging (1.1) of the field `(k, t) ↦ Z_k(t)` on `Fin q × T`: for a
  centred second-order vector field `(Z₁, …, Z_q)` with `Zₖ` observed at finitely many sites,
  the weights give the best linear predictor of `Z_{k₀}(x₀)` if and only if the intercept is
  `0` and they solve the block system `∑ⱼ 𝐂ᵢⱼ λⱼ = 𝐜ᵢ₀`, with `𝐂ᵢⱼ` the cross-covariance
  matrices of the observation vectors and `𝐜ᵢ₀` their covariances with the target
  (Chilès–Delfiner, §5.3.1, (5.1)–(5.2), p. 303).
- By 1.2 the cokriging predictor is the orthogonal projection of the target on the span of all
  observations (Chilès–Delfiner, §5.3.2, (5.3), p. 304), and by the first bullet its mean squared
  error is at most that of simple kriging from `Z_{k₀}` alone.

**Checks.**

- Two components, two sites each, the covariance matrix of the four observations
  `[[2, .5, .8, .3], [.5, 1, .2, .6], [.8, .2, 1.5, .1], [.3, .6, .1, 1]]` with the first two
  from `Z₁`, cross-covariances with the target `(.9, .4, .7, .2)` and `k₀ = 1.2`: cokriging
  variance `0.6602` against `0.7600` from `Z₁` alone.
- Negative control: if `Z₂` is uncorrelated with `Z₁` at every pair of points, the cokriging
  weights on `Z₂` are `0` and the two variances agree.

### 4.2 The Bayesian reading of universal kriging

- **Bayesian kriging** (`condDistrib_bayesKriging`): let `ε` be a centred Gaussian field with
  measurable coordinates and positive definite `𝐊`, and let the trend coefficient be random,
  `β ∼ N(μ, a²V)` with `V` positive definite, independent of `ε`. The conditional law of
  `Z(x₀) = f₀ᵀβ + ε(x₀)` given the observations is Gaussian with mean
  `f₀ᵀμ + 𝐤ₐᵀ𝐊ₐ⁻¹(𝐳 − 𝐅μ)` and variance `k₀ₐ − 𝐤ₐᵀ𝐊ₐ⁻¹𝐤ₐ`, where `𝐊ₐ = 𝐊 + a²𝐅V𝐅ᵀ`,
  `𝐤ₐ = 𝐤 + a²𝐅Vf₀` and `k₀ₐ = k₀ + a²f₀ᵀVf₀` (Stein, §1.5, (12)–(13), p. 9). Route: `(Z(x₀), 𝐙)`
  is Gaussian with these covariances, and the supplied Gaussian conditioning.
- **The flat-prior limit** (`tendsto_bayesKriging`): as `a → ∞`, for `𝐅` of full column rank, the
  predictive mean converges at every data vector to the universal kriging predictor of 2.4 and
  the predictive variance to its mean squared error (Stein, §1.5, p. 9; Diggle–Ribeiro,
  pp. 137–138). Route: the Woodbury identity for `𝐊ₐ⁻¹ = (𝐊 + 𝐅(a²V)𝐅ᵀ)⁻¹`, `a ≠ 0` (Mathlib's
  `Matrix.add_mul_mul_inv_eq_sub`).

**Checks.**

- In the Check of 2.2 with `V = [[2, .3], [.3, 1]]`, `μ = (.5, −1)` and the data
  `(1, −0.5, 2, 0.3)` of 3.3: the predictive mean at `a = 1, 10, 100, 10⁴` is
  `0.74795, 0.74999, 0.75000, 0.75000`, tending to the universal kriging prediction `0.750000`.
- In that Check the predictive variance at `a = 1, 10, 100` is `0.197561, 0.197621, 0.197622`,
  tending to the universal kriging mean squared error `0.197622`.
- `a = 0`: `β = μ` almost surely and the predictive law is the simple kriging law with known mean
  `f(t)ᵀμ`.
- Negative control: with `𝐅 = (𝟏, 𝟏)`, `V = I` and `f₀ = (1, 1)` (rank `1`), the predictive variance
  tends to the ordinary kriging value `0.197619`, while the expression of 2.4, whose
  `(𝐅ᵀ𝐊⁻¹𝐅)⁻¹` is the junk `0`, gives the simple kriging value `0.197375`; the full-rank
  hypothesis is needed.

### Dependencies

Layers 1 and 2; Tau Ceti's Gaussian conditioning and affine images of Gaussian laws; Mathlib's
Woodbury identity.

## Layer 5: Gaussian likelihood with a spatial covariance

### 5.1 The profile likelihood

- **Profile likelihood** (`isMaxOn_gaussianLikelihood_profile`): for `𝐘 ∼ N(𝐗β, σ²R)` with `𝐗` of
  full column rank, `R` positive definite and data `y` outside the column space of `𝐗`, the
  density is maximized over `β` and `σ² > 0` exactly at the generalized least-squares estimate
  `β̂ = glsMatrix R X *ᵥ y` and `σ̂² = n⁻¹(y − 𝐗β̂)ᵀR⁻¹(y − 𝐗β̂) > 0`, and the profile
  log-likelihood is `−½{n log 2π + n log σ̂² + log det R + n}` (Diggle–Ribeiro, (5.14)–(5.16),
  p. 113, and §5.4.3, p. 114; Gaetan–Guyon, (5.19)–(5.21), pp. 182–183). Route: whitening by
  `R^{−1/2}` reduces to the maximum-likelihood theorem of
  [GaussianLinearModels](../GaussianLinearModels/README.md), §3.7, for covariance `σ² I` and mean
  space the range of `R^{−1/2}𝐗`. The sources do not state `y ∉ range 𝐗`.

**Checks.**

- Five sites, `𝐗 = (𝟏, t)`, `R = (e^{−|i−j|/2})`: numerical maximization of the density agrees with
  `(β̂, σ̂²)` to `10⁻⁸`, and the maximum log-likelihood with the profile formula.
- Negative control: `n = 1`, `𝐗 = (1)`: every `y` is in the range, `σ̂² = 0`, and the density at
  `β = y` is unbounded as `σ² ↓ 0`; the hypothesis on `y` cannot be dropped (GaussianLinearModels
  §3.7 records the same).

### 5.2 Restricted maximum likelihood

- `remlLogLik S X y = −½{log det S + log det(𝐗ᵀS⁻¹𝐗) + (y − 𝐗β̃)ᵀS⁻¹(y − 𝐗β̃)}`, `β̃` the
  generalized least-squares estimate for `S`.
- The law of the contrasts is supplied: if `Aᵀ𝐗 = 0` and `S` is positive semidefinite, the law
  of `Aᵀ𝐘` under `N(𝐗β, S)` is `N(0, AᵀSA)` for every `β`, by Tau Ceti's
  `TauCeti.Probability.map_affine_multivariateGaussian` with linear part `Aᵀ` and translation
  `0`.
- **The restricted likelihood** (`log_pdf_contrast_eq_remlLogLik`): for `𝐗` of full column rank
  `q < n` and `n − q` independent contrasts (`Aᵀ𝐗 = 0`, `A` injective), the log-density of `Aᵀy`
  under `N(0, AᵀSA)` is `remlLogLik S 𝐗 y − ((n − q)/2) log 2π − ½ log det(AᵀA) + ½ log det(𝐗ᵀ𝐗)`
  for every positive definite `S` (Diggle–Ribeiro, §5.4.5, pp. 116–117; Gaetan–Guyon do not treat
  it). Route: `det(AᵀSA) = det(AᵀA) det S det(𝐗ᵀS⁻¹𝐗)/det(𝐗ᵀ𝐗)` and
  `A(AᵀSA)⁻¹Aᵀ = S⁻¹ − S⁻¹𝐗(𝐗ᵀS⁻¹𝐗)⁻¹𝐗ᵀS⁻¹`.
- Hence two admissible contrast matrices give log-densities that differ by a constant
  independent of `S`, and the restricted maximum-likelihood estimate of a covariance parameter
  does not depend on the choice of contrasts. Diggle–Ribeiro's example
  `A = I − 𝐗(𝐗ᵀ𝐗)⁻¹𝐗ᵀ` is square and singular, and is not admissible here.
- **The independent case** (`remlLogLik_iid_lt`, `tendsto_remlLogLik_iid_const`): for `S = sI`,
  `𝐗 = 𝟏` and `n ≥ 2`, the restricted log-likelihood has, for data not all equal, the unique
  maximizer `s = (n − 1)⁻¹ ∑ (yᵢ − ȳ)²` on `s > 0`; for equal data it tends to `+∞` as `s ↓ 0`.
  Route: here `remlLogLik = −½{(n − 1) log s + log n + R/s}` with `R = ∑ (yᵢ − ȳ)²`, whose
  derivative in `s` vanishes only at `R/(n − 1)` when `R > 0`, and which is
  `−½{(n − 1) log s + log n}` when `R = 0`.

**Checks.**

- `n = 5`, `q = 2`, `𝐗` with rows `(1, i)` for `i = 0, …, 4`, `S = (e^{−|i−j|/2})ᵢⱼ + ½I` and
  `y = (0.3, −0.8, 1.1, 0.2, −0.5)`, with `A` an orthonormal basis of `ker 𝐗ᵀ` and with `AG` for
  `G = [[2, 1, 0], [0, 1, 1], [1, 0, 3]]`: the log-density minus the right side is `0` to
  `3 × 10⁻¹⁵` in both cases.
- The independent case with the same `y` (`n = 5`, `R = ∑ (yᵢ − ȳ)² = 2.212`): the maximizer on a
  grid of step `10⁻⁵` is `0.55300 = R/(n − 1)`; the maximum-likelihood value `R/n = 0.4424` is
  smaller, which is the bias that restricted likelihood removes (GaussianLinearModels §2.2).
- Negative control: Diggle–Ribeiro's square `A = I − 𝐗(𝐗ᵀ𝐗)⁻¹𝐗ᵀ` makes `AᵀSA` singular, so
  `N(0, AᵀSA)` has no density and the logarithm of the density formula is a junk value; the
  hypotheses that `A` be injective with `card κ + q = card ι` exclude it.
- `remlLogLik` with `S = I₂`, `𝐗 = 𝟏` and `y = (0, 2)` is `−½(0 + log 2 + 2) = −1.34657`.
- `remlLogLik` with `S = 2I₂`, `𝐗 = 𝟏` and `y = (0, 2)` is `−1.19315`, larger:
  `2 = ∑ (yᵢ − ȳ)²/(n − 1)` is the maximizer of the independent case.
- Negative control for `remlLogLik`: for singular `S`, `Real.log S.det` is the junk value
  `log 0 = 0` and `S⁻¹ = 0`, so the expression is defined but means nothing; every theorem above
  takes `S` positive definite.

### Dependencies

2.4 (`glsMatrix`); GaussianLinearModels §3.7; Tau Ceti's Gaussian density and affine images.

## Layer 6: variogram estimation and generalized linear models

### 6.1 Matheron's estimator

- `lagPairs s h` is `N(h) = {(i, j) : sᵢ − sⱼ = h}` for sites in an additive group with decidable
  equality; `matheronEstimator s h z = (2|N(h)|)⁻¹ ∑_{N(h)} (zᵢ − zⱼ)²`, which is `0` when `N(h)`
  is empty; `matheronMatrix s h` is its matrix `A(h)`.
- **Unbiasedness** (`integral_matheronEstimator`): for an intrinsically stationary field and an
  observed lag, `E 2γ̂(h) = 2γ(h)` (Cressie, (2.4.1)–(2.4.3), p. 69, and p. 71; Gaetan–Guyon, (5.1),
  p. 151, with lag classes).
- **Bias under a trend** (`integral_sq_sub_of_trend`): for `Z = μ + ε` with deterministic `μ` and
  intrinsically stationary `ε`, `E(Z(x) − Z(y))² = 2γ_ε(x − y) + (μ(x) − μ(y))²` (Cressie, p. 71).
- **The quadratic form** (`matheronMatrix_properties`): `A(h)` is positive semidefinite,
  `A(h)𝟏 = 0` and `γ̂(h) = 𝐳ᵀA(h)𝐳`. Route: `(eᵢ − eⱼ)ᵀ𝐳 = zᵢ − zⱼ`, and each summand
  `(eᵢ − eⱼ)(eᵢ − eⱼ)ᵀ` is positive semidefinite and annihilates `𝟏`.
- **The Gaussian law** (`map_matheronEstimator_multivariateGaussian`): under `N(μ𝟏, S)` with `S`
  positive semidefinite, `γ̂(h)` has the law of `∑ λᵢ uᵢ²` with `u` standard Gaussian and `λᵢ` the
  eigenvalues of `S^{1/2}A(h)S^{1/2}` (Mathlib's `Matrix.IsHermitian.eigenvalues`), whose
  characteristic polynomial is that of `A(h)S`; so the nonzero `λᵢ` are the nonzero eigenvalues of
  `A(h)S` (Gaetan–Guyon, Proposition 5.1, p. 153, for mean `0`). The Lean statement takes a proof
  that `S^{1/2}A(h)S^{1/2}` is Hermitian (`Matrix.IsHermitian`) only to name its eigenvalues;
  such a proof always exists, since `S^{1/2}` and `A(h)` are symmetric, so it adds no hypothesis.
  Route: `A(h)𝟏 = 0` removes the
  mean; the law of a Gaussian quadratic form of MathematicalStatisticsAsymptotic, §1.3, applied
  to `A(h)^{1/2}(𝐙 − μ𝟏)`. The eigenvalues of the nonsymmetric `A(h)S` would not give a statement
  about a symmetric matrix, which is why `S^{1/2}A(h)S^{1/2}` is used.
- **Moments** (`moments_matheronEstimator_multivariateGaussian`): mean `tr(A(h)S)` and variance
  `2 tr((A(h)S)²)` (Gaetan–Guyon, Proposition 5.1, p. 153). Route: Tau Ceti's
  `TauCeti.integral_inner_toEuclideanLin_sub_integral_eq_trace_mul_covMatrix` for the mean; for
  the variance, the law of the previous bullet, the moment generating function of `∑ λᵢuᵢ²`
  (Tau Ceti's `TauCeti.Probability.mgf_sum_mul_sq_pi_gaussianReal`), and `∑ λᵢ² = tr((A(h)S)²)`.
- The function `h ↦ γ̂(h)` on observed lags need not be conditionally negative definite
  (Cressie, p. 70; the second Check below is an instance), which is why a valid model is fitted
  to it.

**Checks.**

- Sites `0, 1, 2, 3, 5` on `ℝ`, `h = 1`: `|N(1)| = 3`, `A(1)𝟏 = 0`, and under
  `N(3𝟏, (e^{−|sᵢ−sⱼ|}))` Monte Carlo with `4 × 10⁵` draws gives mean `0.6309` and variance
  `0.3045` against
  `tr(A S) = 0.6321` and `2 tr((A S)²) = 0.3043`; the eigenvalues of `S^{1/2}AS^{1/2}` and of `AS`
  agree (`0, 0, 0.1035, 0.2352, 0.2934`).
- Not conditionally negative definite: sites `0, 1, 2, 3, 4`, data `(2, 1, 0, 2, 2)`:
  `γ̂(1) = 0.75`, `γ̂(2) = 1.5`, `γ̂(3) = 0.25`, and at the points `0, 1, 2, 3` with coefficients
  `(−1, 1, −1, 1)` the sum `∑ cₖcₗ γ̂(xₖ − xₗ) = −6 · 0.75 + 4 · 1.5 − 2 · 0.25 = 1 > 0`.
- Negative control: at an unobserved lag the estimator is the junk value `0`, which is why
  unbiasedness assumes `N(h) ≠ ∅` and the counterexample requires every difference to be an
  observed lag.
- Negative control for `matheronMatrix`: at an unobserved lag it is the zero matrix, which is
  positive semidefinite but carries no information; the Gaussian law of `γ̂(h)` there is `δ₀`.
- `lagPairs` at the sites `0, 1, 2, 3, 5` is `{(1, 0), (2, 1), (3, 2)}` for `h = 1` (pairs of
  indices), its reversal for `h = −1`, and the five pairs `(i, i)` for `h = 0`, so `γ̂(0) = 0`.
- `matheronEstimator` at those sites with data `(2, 1, 0, 2, 2)` is `(1 + 1 + 4)/6 = 1` at `h = 1`
  and `(4 + 1 + 0)/6 = 0.83333` at `h = 2`, and it takes the same values at `−1` and `−2`.
- `matheronMatrix` of two sites `0, 1` at `h = 1` is `½[[1, −1], [−1, 1]]`, so
  `γ̂(1) = (z₂ − z₁)²/2`.
- `matheronMatrix` at the sites `0, 1, 2, 3, 5` and `h = 1` has trace `1`: each of the three
  pairs contributes `2/(2 · 3)`.
- Negative control for `lagPairs`: lags are matched exactly, not in tolerance classes as in
  Gaetan–Guyon (5.1); at the sites `0, 1.01, 2` no pair has lag exactly `1`, so `γ̂(1)` is the junk
  value `0`.

### 6.2 Generalized linear geostatistical models

- **Conditionally specified models** (`half_integral_sq_sub_of_condExp`): if, given a
  sub-σ-algebra `m`, square-integrable observations `Yᵢ` have conditional means `μᵢ` and
  conditional variances `v(μᵢ)`, and `Yᵢ` and `Yⱼ` are conditionally uncorrelated, then
  `½E(Yᵢ − Yⱼ)² = ½E(μᵢ − μⱼ)² + ½(E v(μᵢ) + E v(μⱼ))`. Route: condition on `m` and expand.
- **The generalized linear geostatistical model** (`half_integral_sq_sub_glgm`): let `S` be a
  stationary Gaussian field on an additive group and, given `S`, let `Y₁, …, Yₙ` be conditionally
  uncorrelated with means `g(α + S(xᵢ))` and variances `v(g(α + S(xᵢ)))`, for a measurable inverse
  link `g`, variance function `v`, `E g(α + S(0))² < ∞` and `E v(g(α + S(0))) < ∞`. Then for
  `i ≠ j`, `½E(Yᵢ − Yⱼ)²` is the semivariogram of the field `g(α + S)` at `xᵢ − xⱼ` plus the
  constant `E v(g(α + S(0)))`, which is positive when `v > 0`: a nugget effect appears
  automatically (Diggle–Ribeiro, §1.4, (1.1), p. 13, §4.1, pp. 79–80, and §4.2, (4.1), p. 81,
  where the formula is approximate). Conditional independence given `S`, the model of
  Diggle–Ribeiro, implies the conditional uncorrelatedness used here. Route: the previous
  bullet, and strict stationarity of the Gaussian field `S` (SecondOrderRandomFields, §1.3),
  which makes `g(α + S)` intrinsically stationary and `E v(g(α + S(xᵢ)))` free of
  `i`.

**Checks.**

- The Gaussian model: identity link and `Yᵢ = S(xᵢ) + εᵢ` with `εᵢ` independent `N(0, τ²)`:
  `½E(Yᵢ − Yⱼ)² = γ_S(xᵢ − xⱼ) + τ²` (Diggle–Ribeiro, §2.2, p. 29); Monte Carlo at
  `γ_S = 0.5(1 − e^{−1})`, `τ² = 0.3` gives `0.6157` against `0.6161`.
- Poisson log-linear model, `g = exp`, `v(μ) = μ`, `α = 1`, `S` of variance `0.5` and correlation
  `e^{−1}` between the two sites: the formula gives
  `e^{2α+2v} − e^{2α+v(1+ρ)} + e^{α+v/2} = 8.933`, and Monte Carlo with `4 × 10⁵` draws `8.95`.
- Negative control: for `i = j` the left side is `0` while the right side is
  `E v(g(α + S(0))) > 0`; the conditional uncorrelatedness hypothesis fails for `i = j`, and the
  theorem assumes `i ≠ j`.

### Dependencies

SecondOrderRandomFields §1.3 (intrinsic and strict stationarity, the semivariogram);
MathematicalStatisticsAsymptotic §1.3; Tau Ceti's quadratic-form mean and the moment generating
function of weighted sums of squared Gaussians.

## Layer 7: increasing-domain asymptotics of maximum likelihood

Throughout, observation sets of sizes `n → ∞` are finite types `κ n`, `𝐘ₙ ∼ N(𝐗ₙβ, Vₙ(θ))` with
`𝐗ₙ` of full column rank `q`, and `Vₙ` positive definite and three times continuously
differentiable on an open parameter set `Θ ⊆ ℝᵖ`. `matrixPartial V i θ` is the entrywise
derivative `Vᵢ = ∂V/∂θᵢ`, and `Vᵢⱼ` the second derivatives; `gaussianLogLik` is the Gaussian
log-likelihood of `(β, θ)`, and `gaussianFisherInformation X V θ = diag(𝐗ᵀV⁻¹𝐗, (½ tᵢⱼ)ᵢⱼ)`,
`tᵢⱼ = tr(V⁻¹VᵢV⁻¹Vⱼ)`, the Fisher information (Mardia–Marshall, (2.1)–(2.5), p. 136;
Gaetan–Guyon, Theorem 5.2, p. 183).

### 7.1 The Mardia–Marshall theorem

- **Gaussian quadratic forms** (`tendstoInDistribution_quadForm_multivariateGaussian`): for
  `𝐘ₙ ∼ N(0, Vₙ)` with `Vₙ` positive definite and symmetric `Aₙ` with `tr((AₙVₙ)²) > 0` for all
  large `n` and `‖Vₙ^{1/2}AₙVₙ^{1/2}‖²/tr((AₙVₙ)²) → 0` in operator norm,
  `(𝐘ₙᵀAₙ𝐘ₙ − tr(AₙVₙ))/(2 tr((AₙVₙ)²))^{1/2}` converges in law to `N(0, 1)`. Route: write
  `𝐘ₙ = Vₙ^{1/2}U` with `U` standard and `Vₙ^{1/2}AₙVₙ^{1/2} = QΛQᵀ` with `Q` orthogonal; by the
  rotation invariance of `stdGaussian` (Mathlib's `ProbabilityTheory.stdGaussian_map`), the form
  has the law of `∑ λⱼ Zⱼ²`, with `λⱼ` the eigenvalues, of either sign
  (MathematicalStatisticsAsymptotic, §1.3, states the case `Aₙ ≥ 0` by this diagonalization,
  which is a lemma here). Then `∑ λⱼ² = tr((AₙVₙ)²)` and `maxⱼ λⱼ²` is
  the square of the operator norm. The independent summands `Yⱼ = λⱼ(Zⱼ² − 1)/(2 ∑ λₖ²)^{1/2}` have
  variances summing to `1`, and their Lindeberg sum at level `ε` is at most
  `ε⁻² ∑ E Yⱼ⁴ ≤ C maxⱼ λⱼ²/∑ₖ λₖ²`, which tends to `0`; MathematicalStatisticsAsymptotic, §1.2,
  applies.
- `HasConsistentNormalRoots X V Θ β θ`: there are measurable estimators `φ̂ₙ` that are roots of
  the likelihood equations in `ℝ^q × Θ` (`HasFDerivAt` of `gaussianLogLik` with derivative `0`)
  with probability tending to one, that converge to `(β, θ)` in probability, and with
  `Bₙ^{1/2}(φ̂ₙ − (β, θ))` converging in law to the standard Gaussian on `ℝ^{q+p}`, where `Bₙ` is
  the Fisher information and `Bₙ^{1/2}` Mathlib's `CFC.sqrt`. Mardia–Marshall write the
  conclusion as `φ̂ₙ ∼ N(φ, Bₙ⁻¹)`; this is the normalized form.
- **The Mardia–Marshall theorem** (`mardia_marshall`): suppose that, as `n → ∞`, (i) there are a
  ball `U` around `θ` in `Θ` and constants `m > 0` and `M` such that, for every `n` and every
  `θ' ∈ U`, the eigenvalues of `Vₙ(θ')` are at least `m` and the derivatives of order at most `3`
  of `Vₙ` at `θ'` have operator norm at most `M`; (ii) `‖Vᵢ(θ)‖_F⁻² = O(n⁻¹)` for every `i`;
  (iii) the limits `aᵢⱼ = lim tᵢⱼ/(tᵢᵢtⱼⱼ)^{1/2}` at `θ` exist and form a nonsingular matrix; and
  (iv) `(𝐗ᵀ𝐗)⁻¹ → 0`. Then `HasConsistentNormalRoots` holds. This is Mardia–Marshall,
  Theorems 1–2, pp. 138–139 (Gaetan–Guyon, Theorem 5.2, p. 183), under stronger hypotheses, for
  reasons in their proof:
  - Their (i) asks only that the largest absolute eigenvalues of `V`, `Vᵢ` and `Vᵢⱼ` at `θ` have
    finite limits. Their proof of the convergence of the normalized information (p. 139) bounds
    the spectral norm of `V^{−1/2}(VₖV⁻¹Vⱼ + VⱼV⁻¹Vₖ − Vₖⱼ)V^{−1/2}`, which needs the smallest
    eigenvalue of `V` bounded away from `0`; (i) here assumes it.
  - They take the continuity condition of Sweeting's theorem (the normalized observed information
    varies little over neighbourhoods of `(β, θ)` that shrink at the rate `Bₙ^{−1/2}`, uniformly
    in `n`) to follow from twice continuous differentiability of the covariance (p. 138). For each
    `n` separately it does not: the second derivatives of `Vₙ` may oscillate on scales that shrink
    with `n`. Here the bounds hold uniformly on `U` and extend to the third derivatives, which
    bound the change of the observed information there.
  - Their (ii) is `O(n^{−1/2−δ})` for some `δ > 0`. With the rate `n⁻¹` (their `δ = ½`, the rate
    their lattice theorem establishes), the neighbourhoods have radius `O(n^{−1/2})` in `θ`, the
    third derivatives of the log-likelihood are `O(n)` in probability, and the normalized change
    of the observed information is `O(n · n^{−1/2}/n) = O(n^{−1/2})`.

  Route: the normalized score is asymptotically normal: its `β`-part is exactly Gaussian, and
  its `θ`-part a vector of Gaussian quadratic forms, whose linear combinations satisfy the
  previous bullet's condition by (i) and (ii) (the eigenvalues are bounded by (i), and their
  squares sum to at least a constant times `n` by (ii) and (iii)), so the Cramér–Wold device
  applies (Mathlib's `tendstoInDistribution_iff_tendstoInDistribution_inner`, stated for random
  vectors on one probability space: the scores of the different `n` are carried to the product
  space `Measure.infinitePi` of the data laws, which changes none of their laws). The
  normalized observed information at `(β, θ)` converges in probability to the identity by
  (i)–(iv) and Chebyshev's inequality (Mathlib's
  `ProbabilityTheory.meas_ge_le_variance_div_sq`) for the variances `2 tr((AV)²)` of the quadratic
  forms (Mardia–Marshall, p. 139), and uniformly on the shrinking neighbourhoods by
  the continuity estimate above. A Brouwer fixed-point argument for the score on the
  neighbourhood (Tau Ceti's `TauCeti.brouwerFixedPoint_compactConvex_continuousOn`, applied to a
  Newton-type map on a closed ball) then gives a root there with probability tending to one
  (Sweeting's argument).
  A measurable choice is a maximizer of the log-likelihood over the closed neighbourhood, which
  is compact; the log-likelihood is jointly continuous in the parameter and the data, so a
  measurable maximizer exists (measurable selection, for instance through a countable dense
  subset). On the event, of probability tending to one, where the observed information is
  positive definite on the neighbourhood and the score has a root in its interior, the maximizer
  is that root.
- **The lattice form** (`mardia_marshall_lattice`): for a stationary Gaussian field on `ℤ^d`,
  `d ≥ 1`, observed on boxes whose side lengths all tend to infinity, with covariance `c(θ', h)`
  whose derivatives of order at most `3` in `θ'` are bounded, for `θ'` in a ball around `θ`, by a
  summable function `g(h)` of the lag, and with the eigenvalues of the covariance matrices on the
  boxes at least `m > 0` for `θ'` in that ball and every `n`, conditions (iii) and (iv) give
  `HasConsistentNormalRoots` (Mardia–Marshall, Theorem 3, p. 140, and Gaetan–Guyon,
  Corollary 5.1, p. 184, under the same strengthening). Route: (i) of the general theorem from
  the row-sum bound on the operator norm of a symmetric matrix (the largest absolute row sum,
  here at most `∑ₕ g(h)`), a step to be proved as a lemma; and (ii) from
  `n⁻¹‖Vᵢ‖_F² → ∑ₕ cᵢ(θ, h)²` (Mardia–Marshall, p. 140), whose limit is positive because by
  (iii) no `Vᵢ` vanishes identically. A spectral density bounded below by a positive constant
  gives the eigenvalue bound. `d ≥ 1` is needed: for `d = 0` every box is a single site.

**Checks.**

- Quadratic forms: `Aₙ = Vₙ = Iₙ` gives `(χ²ₙ − n)/√(2n) ⇒ N(0, 1)`, with ratio `1/n → 0`.
- Negative control: `Aₙ = e₁e₁ᵀ`, `Vₙ = Iₙ` has ratio `1`, and the standardized form is
  `(Z₁² − 1)/√2` for every `n`, which is not Gaussian; the eigenvalue condition is needed.
- Negative control: `Aₙ = 0`, `Vₙ = Iₙ` has `tr((AₙVₙ)²) = 0`, the ratio is `0/0 = 0` in Lean and
  tends to `0`, and the standardized form is `0/√0 = 0`, whose law `δ₀` is not `N(0, 1)`; the
  positivity of `tr((AₙVₙ)²)` is needed.
- Mardia–Marshall with `p = 1`, `Vₙ(θ) = θIₙ` on `Θ = (0, ∞)` and `𝐗ₙ = 𝟏`: `V₁ = Iₙ`, the second
  and third derivatives vanish, the eigenvalues are at least `θ/2` on the ball of radius `θ/2`,
  `‖V₁‖_F⁻² = n⁻¹`, `a₁₁ = 1`, `(𝐗ᵀ𝐗)⁻¹ = n⁻¹`, and the roots are `(ȳ, n⁻¹∑(yᵢ − ȳ)²)`, with
  information `diag(n/θ, n/(2θ²))`: the classical normal limits of the sample mean and variance.
- Negative control for (iv): `𝐗ₙ = e₁` (a mean shift at one site only) has `(𝐗ᵀ𝐗)⁻¹ = 1`, the
  estimator of `β` is `Y₁` for every `n`, and it is not consistent.
- `matrixPartial` of `θ ↦ θIₙ` is `Iₙ`.
- `matrixPartial` of `θ ↦ (e^{−θ|i−j|})ᵢⱼ` is `(−|i − j|e^{−θ|i−j|})ᵢⱼ` (agreeing with a central
  difference to `3 × 10⁻¹¹` at `θ = 0.7`, three sites).
- Negative control for `matrixPartial`: it is built from `fderiv`, whose junk value at a point of
  nondifferentiability is `0`; for `θ ↦ |θ|Iₙ` it is `0` at `θ = 0`, which is why the theorems
  assume differentiability on the open set `Θ`.
- `gaussianLogLik` with one observation, `𝐗 = (1)`, `V(θ) = (θ)`, at `β = 0`, `θ = 1` and `y = 0` is
  `−½ log 2π = −0.91894`.
- `gaussianLogLik` with two observations, `𝐗 = 𝟏`, `V(θ) = θI₂`, at `β = 1`, `θ = 1` and
  `y = (0, 2)` is `−log 2π − 1 = −2.83788`.
- `gaussianLogLik` is the logarithm of a density: at a parameter where `V(θ)` is not positive
  definite it is a junk value, and the roots of `HasConsistentNormalRoots` are required to lie in
  `ℝ^q × Θ`, where `V` is positive definite.
- `gaussianFisherInformation` for `Vₙ(θ) = θIₙ`, `𝐗ₙ = 𝟏`, `n = 5`, `θ = 2` is `diag(2.5, 0.625)`.
- Negative control for `gaussianFisherInformation`: it is the expected information, a function of
  `θ` alone; the observed information `−∇² gaussianLogLik` depends on the data, and the two agree
  only in expectation.
- `HasConsistentNormalRoots` holds in the Mardia–Marshall Check above.
- Negative control for `HasConsistentNormalRoots`: for a model that does not grow (`κ n = Fin 1`,
  `V(θ) = (θ)`, `𝐗 = (1)`), no estimator of `θ` from one observation is consistent, and the
  property fails; the hypotheses `card κₙ → ∞` and (ii) exclude it.
- `latticeBox` with sides `(2, 3)` has `6` points.
- `latticeBox` with a side `0` is empty.
- Negative control for `latticeBox`: for `d = 0` it is the single point of `ℕ⁰` for every `n`, so
  the boxes do not grow; this is why the lattice form assumes `d ≥ 1`.

### Dependencies

Layer 5 (the Gaussian likelihood); MathematicalStatisticsAsymptotic §§1.1–1.3; Mathlib's
`TendstoInDistribution`, the Cramér–Wold theorem, Chebyshev's inequality, infinite product
measures, the rotation invariance of `stdGaussian`, `fderiv`, `iteratedFDeriv` and the operator
norm on matrices; Tau Ceti's Brouwer fixed-point theorem.

## Downstream consumers

By subject, the consumers of this roadmap are:
- prediction under a misspecified covariance, Stein's asymptotic optimality of kriging and the
  fixed-domain (infill) asymptotics of Gaussian likelihood, which take best affine prediction
  and its error (1.1, `predictionError` and `isBestAffinePredictor_bestAffineWeights`), unbiased
  prediction and the best linear unbiased weights (2.1–2.2, `blupWeights` and
  `isBLUP_blupWeights`), and the profile likelihood (5.1);
- Gaussian Markov random fields and their likelihoods, for which kriging with a sparse precision
  matrix and the Gaussian likelihood of Layer 5 are the dense-covariance counterparts.

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Best linear prediction.** The expansion of the mean squared error, the column-space theorem,
   the characterization, existence and almost sure uniqueness of best affine predictors, simple
   kriging; orthogonality, Pythagoras, linearity and the `L²` projection; the conditional mean as
   best predictor and the Gaussian identification.
2. **Universal and ordinary kriging.** Unbiasedness and its existence criterion; the kriging
   system, its solvability and uniqueness; the bordered-matrix criterion; universal kriging in
   closed form; the contrast properties; ordinary kriging.
3. **Variograms, invariances, dual kriging.** The variogram mean squared error, system and
   closed form, and agreement with ordinary kriging; scaling, translation and exact
   interpolation; dual kriging, the cubic spline and minimum-norm interpolation.
4. **Cokriging and the Bayesian reading.** Monotonicity in the observations, simple cokriging;
   Bayesian kriging and its flat-prior limit.
5. **Likelihood.** The profile likelihood; the restricted likelihood with its constant, and the
   independent case.
6. **Variogram estimation.** Matheron's estimator: unbiasedness, trend bias, quadratic form,
   Gaussian law and moments, failure of conditional negative definiteness; the variogram of
   conditionally specified and generalized linear geostatistical models.
7. **Increasing-domain asymptotics.** The central limit theorem for Gaussian quadratic forms; the
   Mardia–Marshall theorem under the hypotheses of 7.1, with the root-finding argument of its
   route; the lattice form with its row-sum lemma.

The numbers are those of the layers above, and `k.n` names subsection `n` of Layer `k`.

**Not owned here.** The following are used, not built:
- second-order fields, second-order and intrinsic stationarity, the semivariogram, conditional
  negative definiteness, the variance identity for contrasts, and the equivalence of strict and
  second-order stationarity for Gaussian fields:
  [SecondOrderRandomFields](../SecondOrderRandomFields/README.md), §§1.1, 1.3, 5.1; its
  covariance models (Layers 3–5 there) serve the examples;
- Aitken's theorem and generalized least squares (unbiasedness, covariance, best unbiased
  estimation and the minimization of the generalized residual sum of squares), and the Gaussian
  likelihood with covariance `v · I`: [GaussianLinearModels](../GaussianLinearModels/README.md),
  §§2.4 and 3.7;
- the representer theorem and natural cubic splines:
  [MathematicalStatisticsNonparametric](../MathematicalStatisticsNonparametric/README.md), §5.8;
- convergence in probability on varying spaces, the Lindeberg–Feller theorem and the laws of
  Gaussian quadratic forms:
  [MathematicalStatisticsAsymptotic](../MathematicalStatisticsAsymptotic/README.md), §§1.1–1.3;
- Gaussian conditioning, Gaussian densities, affine images of Gaussian laws, covariance matrices,
  the quadratic-form mean and the block range inclusion: Tau Ceti.

**Neighbouring roadmaps.**
- [KalmanFiltering](../KalmanFiltering/README.md) §§5.2–5.3 states, for the filtered mean of a
  linear state-space model, that it is the best affine estimator in the second-order model and
  the best measurable one in the Gaussian model. 1.1 and 1.3 here are the same facts for one
  observation vector and any second-order field; the filter's statements are about its
  recursion, which this roadmap does not treat, and neither is derived from the other.
- [MathematicalStatisticsFoundations](../MathematicalStatisticsFoundations/README.md) §4.3 owns
  the Fisher information of a one-parameter model through its score, and
  MathematicalStatisticsAsymptotic §7.3 its matrix form for models differentiable in quadratic
  mean. `gaussianFisherInformation` here is the closed form for the Gaussian model
  `N(𝐗β, V(θ))`, under its own name; that it agrees with theirs for this model is not used.
- MathematicalStatisticsAsymptotic §5.3 owns maximum likelihood for i.i.d. samples; Layer 7 is its
  dependent, increasing-domain counterpart, with its own root-finding argument.
- The roadmap StationaryTimeSeriesAndLinearPrediction (its 1.1) characterizes the best linear
  predictor of a stationary series in an inner product space from its last `n` values by the
  Yule–Walker equations. For a centred stationary series on `ℤ` in `L²(P)` that is the case of
  1.1 here with sites `t − 1, …, t − n`; each is proved in its own generality, and neither
  roadmap consumes the other.
- The roadmap ScatteredDataKernelInterpolation treats deterministic interpolation with
  conditionally positive definite kernels: the power kernels (its 3.3), unique solvability with
  polynomial augmentation (3.4), the interpolant (4.1), the power function (4.2) and the
  minimal-norm property in the native space (4.3). It states, for kernel interpolation, facts
  that this roadmap proves itself in kriging form: the nonsingularity of the bordered matrix of
  the cubic kernel `|s − t|³` with linear drift (in `dualKriging_cube_isNaturalCubicSpline`), and
  the minimum-norm property of the interpolant (`dualKriging_isMinOn_norm`, in any reproducing
  kernel Hilbert space of Mathlib's `RKHS`, there in the native space of a positive semidefinite
  kernel). Dual kriging (3.3 here) is its interpolant for a symmetric kernel with nonsingular
  bordered matrix, with the added equality with the kriging predictor, and its power function
  is the simple kriging error in kernel form. Neither roadmap consumes the other.
- The roadmap SplinesAndMultiresolution (its 4.1–4.2) treats cubic spline interpolation on an
  interval and its minimum-curvature property. 3.3 here proves itself, in kriging form, that the
  interpolant of the kernel `|s − t|³` with linear drift is the natural cubic spline on the whole
  line, with the nonsingularity it needs; SplinesAndMultiresolution states existence and
  uniqueness of the interpolating spline in its own setting. Neither roadmap consumes the other.

**Boundaries with the family.** Covariance and variogram models, spectral theory and
mean-square calculus belong to SecondOrderRandomFields. Prediction under a misspecified
covariance, equivalence and orthogonality of Gaussian measures, Stein's asymptotic optimality and
fixed-domain (infill) asymptotics, and Gaussian Markov random fields, conditional autoregressions
and sparse precision matrices, are outside this roadmap.

Every result that is not listed in a layer belongs to the
[boundary list](#beyond-this-roadmap-a-roadmap-for-a-roadmap-do-not-implement).

## Exact supplier contracts

### From Mathlib

- **Probability:** `IsGaussianProcess`, `multivariateGaussian`, `stdGaussian`, `condDistrib`,
  `cov[·, ·; ·]`, `Var[·; ·]`, conditional expectation
  `P[X | m]` and conditional variance `Var[X; P | m]` with
  `integral_condVar_add_variance_condExp`, `TendstoInDistribution`;
  `tendstoInDistribution_iff_tendstoInDistribution_inner` (the Cramér–Wold theorem, for random
  vectors on one probability space), `ProbabilityTheory.meas_ge_le_variance_div_sq` (Chebyshev's
  inequality), `Measure.infinitePi` (products of probability measures) and
  `ProbabilityTheory.stdGaussian_map` (invariance of `stdGaussian` under linear isometries), for
  7.1.
- **Analysis:** `Fintype.linearCombination` with `Fintype.range_linearCombination`,
  `Submodule.starProjection`, `Submodule.starProjection_minimal`,
  `Submodule.norm_eq_iInf_iff_real_inner_eq_zero`; `RKHS` and `RKHS.kerFun`; `fderiv`,
  `iteratedFDeriv`, `HasFDerivAt`.
- **Logic:** `Classical.epsilon` and `Classical.epsilon_spec`, for the chosen predictors.
- **Matrices:** `Matrix.fromBlocks`, `Matrix.IsHermitian.eigenvalues`, `CFC.sqrt`, the operator
  norm in the scope `Matrix.Norms.L2Operator`; `Matrix.add_mul_mul_inv_eq_sub` (the Woodbury
  identity), for 4.2.
- The statements also use Mathlib's basic vocabulary, as it stands: laws and independence of
  random variables, real Gaussian laws, square-integrable functions, balls, smoothness on a set,
  big-O, matrix inverses, positive (semi)definite matrices, characteristic polynomials and the
  Euclidean linear map of a matrix.

### From Tau Ceti

- `TauCeti.Probability.condDistrib_multivariateGaussian`,
  `EuclideanSpace.gaussianCondMean_of_posDef`, `Matrix.gaussianCondCov_of_posDef`
  (`TauCeti/Probability/Distributions/Gaussian/Conditional/Basic.lean`): the conditional law of
  one block of a Gaussian vector given the other, with positive semidefinite covariance, and its
  classical forms.
- `TauCeti.Probability.multivariateGaussianPDFReal` and
  `TauCeti.Probability.multivariateGaussian_eq_withDensity`
  (`TauCeti/Probability/Distributions/Gaussian/Density.lean`): the density of `N(m, S)` for
  positive definite `S`.
- `TauCeti.Probability.map_affine_multivariateGaussian`
  (`TauCeti/Probability/Distributions/Gaussian/Affine.lean`): affine images.
- `TauCeti.posSemidef_covMatrix` and
  `TauCeti.integral_inner_toEuclideanLin_sub_integral_eq_trace_mul_covMatrix`
  (`TauCeti/Probability/Moments/Covariance/Basic.lean`): covariance matrices are positive
  semidefinite, and `E⟨B(X − m), X − m⟩ = tr(BΣ)`.
- `Matrix.PosSemidef.range_toEuclideanLin_toBlocks₂₁_le`
  (`TauCeti/Analysis/Matrix/PosSemidef/Block.lean`): range inclusion in positive semidefinite
  block matrices.
- `TauCeti.brouwerFixedPoint_compactConvex_continuousOn`
  (`TauCeti/AlgebraicTopology/Singular/BrouwerFixedPoint.lean`): a function continuous on a
  nonempty compact convex subset of a finite-dimensional real normed space and mapping it into
  itself has a fixed point there; for the root-finding step of 7.1.
- `TauCeti.Probability.mgf_sum_mul_sq_pi_gaussianReal`
  (`TauCeti/Probability/Distributions/Gaussian/ChiSquared.lean`): the moment generating function
  of a weighted sum of squared independent standard Gaussians.

### From SecondOrderRandomFields

- §1.1: second-order fields, local copy `IsSecondOrderField`.
- §1.3: second-order and intrinsic stationarity and the semivariogram, local copies
  `IsSecondOrderStationary`, `IsIntrinsicallyStationary`, `semivariogram`; that a second-order
  stationary field is intrinsically stationary with `γ(h) = C(0) − C(h)`; that a Gaussian field
  is strictly stationary if and only if it is second-order stationary, and that a strictly
  stationary square-integrable field is second-order stationary.
- §5.1: conditional negative definiteness, local copy `IsCondNegDef`; the properties of the
  semivariogram, in particular `Var(∑ aᵢZ(sᵢ)) = −∑ aᵢaⱼ γ(sᵢ − sⱼ)` for `∑ aᵢ = 0`.

### From GaussianLinearModels

- §2.4: for errors with an invertible covariance operator `S` and an injective design `X`, the
  estimator `(X†S⁻¹X)⁻¹X†S⁻¹Y` is unbiased with covariance `(X†S⁻¹X)⁻¹` and is the best unbiased
  affine estimator of every `⟪c, β⟫`, and the projection onto the mean space along `S(Lᗮ)`
  minimizes `⟪y − m, S⁻¹(y − m)⟫` uniquely.
- §3.7: for `y` outside a subspace `L`, the Gaussian likelihood with mean in `L` and covariance
  `v · id`, `v > 0`, is uniquely maximized at `(P_L y, RSS(y)/n)` with maximum
  `(2πe · RSS(y)/n)^{−n/2}`.

### From MathematicalStatisticsNonparametric

- §5.8: the representer theorem, whose orthogonality
  argument 3.3 uses, and the natural cubic splines, whose definition (continuous, piecewise
  affine second derivative vanishing outside the knots) 3.3 matches.

### From MathematicalStatisticsAsymptotic

- §1.1: convergence in probability on varying spaces, local copy `TendstoInProbability`.
- §1.2: the multivariate Lindeberg–Feller theorem.
- §1.3: under `N(0, S)`, `‖X‖²` has the law of `∑ λⱼ Zⱼ²` with `λⱼ` the eigenvalues of `S`
  (consumed in 6.1; 7.1 uses its diagonalization route for forms of either sign).

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **Prediction beyond second order:** indicator, disjunctive and lognormal kriging; trans-Gaussian
  kriging; conditional simulation.
- **Change of support:** block kriging, regularization of covariances over blocks, and the
  dispersion variance.
- **Intrinsic random functions of order `k`** and generalized covariances in general, beyond the
  single kernel `|h|³` of 3.3; universal kriging with an estimated drift by iterated generalized
  least squares.
- **Plug-in prediction:** kriging with an estimated covariance, the inflation of the mean squared
  error it causes, and the Harville–Jeske and Zimmerman–Cressie corrections.
- **Asymptotics of variogram estimation:** asymptotic normality of Matheron's estimator under
  increasing-domain mixing conditions (Gaetan–Guyon, Proposition 5.3, p. 157), robust
  estimators (Cressie–Hawkins), and least-squares and composite-likelihood fitting of variogram
  models.
- **Likelihood beyond Layer 7:** asymptotics of restricted maximum likelihood, the nugget extension
  of Mardia–Marshall (p. 140), tapering and composite likelihood, and inference for generalized
  linear geostatistical models (Laplace approximation, Markov chain Monte Carlo).
- **Space–time and multivariate models** beyond simple cokriging: universal and ordinary
  cokriging, the linear model of coregionalization.

## Prior formalization

Parts of Layers 1, 2, 5, 6 and 7 are in `MSSS/Geostatistics/` of
[lean-MSSS](https://github.com/bjbraams/lean-MSSS) (commit `6826ba2`, Apache-2.0), by the author
of this roadmap:
- `MSSS/Geostatistics/Kriging.lean` proves without `sorry` the targets of 1.1 (the expansion, the
  column-space theorem, the characterization, existence and uniqueness of best affine predictors,
  and simple kriging, split there into a predictor and a variance statement), 2.1, 2.2, 2.3, 2.4
  and 2.5, and the coordinate form of GaussianLinearModels §2.4 for the generalized
  least-squares estimator. Its lemmas on the chosen predictors (1.1 and 2.2) assume the existence
  of a best predictor, which its existence and solvability theorems supply.
- `MSSS/Geostatistics/Likelihood.lean` proves the law of contrasts (5.2, for positive definite `S`),
  the restricted likelihood with an unspecified constant (`∃ c`), the comparison of two contrast
  matrices and the strict maximality of the independent case; the divergence for constant data is
  not there. It states the Mardia–Marshall theorem and its lattice form with `sorry`, under the
  published hypotheses, with convergence in law tested on bounded continuous functions and roots
  defined through `fderiv`.
- `MSSS/Geostatistics/VariogramEstimation.lean` proves all targets of 6.1, with unbiasedness and the
  trend bias stated through second moments of increments rather than intrinsic stationarity.
- Subsections 1.2, 1.3, 2.6, 5.1 and 6.2, Layers 3 and 4, and the quadratic-form theorem of 7.1
  are not there.

The design differs in four places. lean-MSSS defines a Gaussian law on `ι → ℝ` as an image of
Mathlib's law on `EuclideanSpace`; this roadmap uses Mathlib's law directly. Its roots of the
likelihood equations are points where `fderiv` vanishes, which a nondifferentiable point satisfies
by Mathlib's junk value; 7.1 asks for `HasFDerivAt` with derivative `0` inside `ℝ^q × Θ`. Its
restricted likelihood carries an existential constant; 5.2 gives the constant. Its
Mardia–Marshall statements carry the published hypotheses; 7.1 strengthens them as explained
there.

## References

The locators refer to these editions; page numbers are printed page numbers.

- J.-P. Chilès and P. Delfiner, *Geostatistics: Modeling Spatial Uncertainty*, 2nd ed., Wiley
  Series in Probability and Statistics, Wiley, 2012.
- N. A. C. Cressie, *Statistics for Spatial Data*, revised ed., Wiley, 1993.
- P. J. Diggle and P. J. Ribeiro Jr., *Model-based Geostatistics*, Springer Series in
  Statistics, Springer, 2007.
- C. Gaetan and X. Guyon, *Spatial Statistics and Modeling*, Springer Series in Statistics,
  Springer, 2010.
- A. E. Gelfand, P. J. Diggle, M. Fuentes and P. Guttorp (eds.), *Handbook of Spatial
  Statistics*, Chapman & Hall/CRC, 2010; ch. 6, M. L. Stein, "Asymptotics for spatial processes".
- K. V. Mardia and R. J. Marshall, Maximum likelihood estimation of models for residual
  covariance in spatial regression, *Biometrika* 71 (1984), 135–146.
- M. L. Stein, *Interpolation of Spatial Data: Some Theory for Kriging*, Springer Series in
  Statistics, Springer, 1999.
- M. N. M. van Lieshout, *Theory of Spatial Statistics: A Concise Introduction*, Chapman &
  Hall/CRC Texts in Statistical Science, 2019.
