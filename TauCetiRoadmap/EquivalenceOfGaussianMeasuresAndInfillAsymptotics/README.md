# Roadmap: equivalence of Gaussian measures and infill asymptotics

**Summary.** This roadmap builds the theory of what can and cannot be learned about a Gaussian
random field from ever denser observations in a bounded region, and of how much a wrong
covariance model costs in prediction. Its main theorems are these.
- Finitely many centred square-integrable observations and a predictand, under a true law `P₀`
  and a presumed law `P₁` whose second moments on their span are within the factors `0 < a ≤ b`
  of the true ones: the extra mean squared error of the predictor computed under `P₁` is the
  squared distance between the two predictors, Cleveland's bound limits the relative loss by
  `(b − a)²/(4ab)`, and the presumed error is off by a factor in `[a, b]`; when the presumed
  second moments are the smaller, the four errors are ordered, and when the two laws have the
  same null combinations, one law predicts perfectly exactly when the other does.
- Gaussian laws on the path space `D → ℝ`, for an arbitrary index set `D`: the Hellinger affinity of
  two normal laws of positive variance; the Feldman–Hájek dichotomy (two Gaussian field laws are
  either equivalent or orthogonal); the separation of mean and covariance; the Hilbert–Schmidt
  criterion in the coordinates of an orthonormal basis of the Gaussian space; and, for a positive
  semidefinite covariance with reproducing kernel Hilbert space `H`, equivalence of the shift by `m`
  exactly when `m ∈ H`.
- Microergodicity: if one law of a family is absolutely continuous with respect to another, no
  estimator converges in probability at both to a function of the parameter that differs
  between them. For a stationary Gaussian process with `K(t) = C − D|t| + o(|t|)` the
  quadratic variation on `[0, 1]` tends to `D` in `L²`, with rates `O(1/n)` for the mean and
  `2D²/n + O(1/n²)` for the variance under a bounded second derivative, so laws with different
  `D` are orthogonal.
- Spectral criteria: in dimension `d ≥ 1`, two stationary Gaussian laws whose spectral densities
  are comparable to `‖ω‖^{−α}` at infinity, `α > d`, with relative difference square integrable
  at infinity, are equivalent on every bounded set; the exponential covariances `σ²e^{−α|t|}` on
  an interval of positive length are equivalent when `σ²α` agrees and orthogonal otherwise.
- Stein's asymptotic optimality: under two equivalent Gaussian laws of a sequence, the
  predictors computed with the wrong law are asymptotically as good as the best ones and their
  presumed errors are asymptotically right, uniformly over predictands in the closed span of
  the observations; the same for universal kriging when the true error tends to `0`; and, for
  absolutely continuous laws, the conditional laws of the future merge in total variation
  (Blackwell and Dubins).
- Prediction from a fine lattice in the spectral domain: if two comparable spectral densities
  have a ratio tending to `c > 0` at infinity, the first is bounded away from `0` on bounded sets
  and its aliased mass on bounded sets vanishes as the lattice refines, the misspecified
  predictor is asymptotically optimal and its presumed error is off by the factor `c`, with no
  equivalence of laws.
- The Matérn family in dimension `1 ≤ d ≤ 3` on a bounded infinite set: Zhang's theorem that
  the laws are equivalent when `σ²/θ^{2ν}` agrees and orthogonal otherwise, so that neither the
  variance nor the scale has an estimator consistent at every parameter, while the maximum
  likelihood estimate of `σ²` at a fixed, possibly wrong, scale recovers `σ²/θ^{2ν}` almost
  surely, and conditional laws merge.

The material is the standard graduate content of Stein's monograph and his chapter in the
Handbook of Spatial Statistics, of Zhang's paper on Matérn models, and of the infill sections of
Cressie and Gaetan–Guyon (see [References](#references)); the roadmap is a synthesis of these
sources and follows none of them in its organization. Headlines that restate a source result
cite a theorem, definition, section or equation number with its printed page; corollaries and
adaptations carry a proof route.

These other roadmaps are nearest.
- [SecondOrderRandomFields](../SecondOrderRandomFields/README.md) supplies random fields,
  Gaussian fields with given mean and covariance, stationarity, spectral densities and the
  Matérn family. This roadmap compares two such models for one field.
- SpatialLinearPredictionAndLikelihood (a roadmap of the spatial-statistics family) supplies best
  affine and best linear unbiased prediction and the profile likelihood used in 7.4. It treats
  a known covariance; this roadmap treats a misspecified one and fixed-domain asymptotics.
- BayesianInverseProblemsAndGaussianPriors (a roadmap of the numerical-analysis family) owns
  Kakutani's dichotomy, the criterion for diagonal covariances and the Feldman–Hájek dichotomy and
  criterion for Gaussian measures on a separable Hilbert space. Their finite-dimensional and
  sequence instances are recorded in 2.2 and 2.3 as worked cases, not as targets, and 2.4–2.6
  consume them. Gaussian field laws on `D → ℝ` with the product σ-algebra are not measures on a
  Hilbert space; this roadmap transfers the theorem to them and states its path-space forms.
- [MathematicalStatisticsNonparametric](../MathematicalStatisticsNonparametric/README.md)
  supplies the Hellinger affinity, and
  [MeansMajorizationAndDiscreteInequalities](../MeansMajorizationAndDiscreteInequalities/README.md)
  the Kantorovich inequality behind Cleveland's bound.
- [StochasticCalculus](../StochasticCalculus/README.md) holds, in §8.1, the Cameron–Martin
  space and translation theorem of a Gaussian measure on a separable Banach space, and in Layer 8
  their form for Brownian motion on continuous paths. 2.6 is the analogue for Gaussian field laws
  on `D → ℝ` with the product σ-algebra, with no topology on `D` and no Banach carrier.

Mathlib supplies Gaussian processes, reproducing kernel Hilbert spaces, conditional laws, the
total variation distance and martingale convergence; Tau Ceti supplies the supports, densities
and fourth moments of Gaussian vectors and Hilbert–Schmidt operators.

`Suggested.lean` states, against the pinned Mathlib and Tau Ceti, the headlines below that carry
a Lean name, each with every conclusion the README attaches to it, the definitions those
statements need, and `IsMicroergodic` of 3.1, an owned definition that only the prose of 7.1
uses. It is not an exhaustive acceptance test: the headlines without a Lean name are
targets of the same standing, stated in prose, and the module docstring of `Suggested.lean`
gives the reason for each.

Suggested home: `TauCeti/Statistics/Spatial/Infill/`, with Layer 2 in
`TauCeti/Probability/Gaussian/Equivalence/`.

## How to read the build

Each layer has numbered subsections. Each subsection lists its targets as bold headlines with
their Lean names, a source locator for a headline that restates a source result and a proof
route for a corollary or adaptation, a *Needs:* line, and Checks, which are sanity checks of the
key definitions and theorems.

Layer 1 is finite-dimensional linear algebra in `L²`: two inner products on the span of the
observations and the predictand, and the error of a projection computed with one of them and
measured with the other. Layers 2–5 and 7 make the same comparison in infinite dimensions,
where it works when the two Gaussian laws are equivalent; Layer 6 makes it on a lattice.

Layer 2 is the measure theory. The finite-dimensional criterion is the Hilbert-space theorem of
BayesianInverseProblemsAndGaussianPriors in finite dimension; the Hellinger affinity of two
normal laws is an exact computation, and Kakutani's dichotomy turns it into the criterion for
Gaussian sequences. A weighted embedding into `ℓ²` carries a Gaussian field law on a countable
index set to a Gaussian measure on a Hilbert space, which gives the Feldman–Hájek dichotomy on
path space; the Hilbert–Schmidt criterion and the admissible mean shifts are its forms in the
coordinates of the Gaussian space. Layer 3 is the first use of orthogonality: a statistic that
converges to different constants under two laws separates them, and absolute continuity forbids
consistent estimation. The quadratic variation is the basic separating statistic. Layer 4 gives
the criteria in spectral terms that the applications use, and settles the exponential
covariance on an interval with Layers 2 and 3.

Layer 5 is the payoff for prediction: Stein's theorem, its universal kriging form, and the
merging of conditional laws. Layer 6 is a parallel route through the spectral domain for
observations on a whole lattice, which needs only the high-frequency ratio of the spectral
densities and not equivalence. Layer 7 applies Layers 2–5 to the Matérn family.

The layers are in build order. Layer 2 uses only the suppliers; Layer 3 uses 2.1; Layer 4 uses
Layers 2 and 3; Layer 5 uses Layers 1 and 2; Layer 6 uses Cleveland's bound of 1.1 and the
suppliers; Layer 7 uses Layers 2–5.

## Conventions

These are fixed for every target. A statement that departs from them is a different target.

- **Namespace.** The implementation is in the namespace `TauCeti`, with Mathlib's
  `ProbabilityTheory` and `MeasureTheory` opened. `Suggested.lean` states the prototypes in the
  namespace `TauCetiRoadmap.EquivalenceOfGaussianMeasuresAndInfillAsymptotics`.
- **Path space.** The law of a field indexed by a type `D` is a probability measure on `D → ℝ`
  with the product σ-algebra; `D` carries no topology and need not be countable. Every event
  depends on countably many coordinates, so statements for arbitrary `D` reduce to countable
  `D`. Stein works with a closed set `R` and continuous mean and covariance; on the product
  σ-algebra neither hypothesis is needed.
- **Gaussian field laws.** `IsGaussianFieldLaw m K μ` says that under the probability measure `μ`
  the coordinates form a Gaussian process in the sense of Mathlib's `IsGaussianProcess`, with mean
  `m` and covariance `K`. `gaussianFieldLaw m K`, written `G_D(m, K)` in prose, is such a law when
  one exists, that is when `(Matrix.of K).PosSemidef` (2.1), and the Dirac mass at `m` otherwise.
  The Dirac mass at `m` is the Gaussian field law with mean `m` and covariance `0`, so
  `gaussianFieldLaw m K` is a Gaussian field law for every `m` and `K`, and for `K` not positive
  semidefinite it equals `gaussianFieldLaw m 0` (2.1). Theorems that hold for every pair of Gaussian
  field laws (2.4, 2.5, 5.2) carry no hypothesis on `K`; theorems that speak of the law with
  covariance `K` carry `(Matrix.of K).PosSemidef` or a hypothesis that implies it. Gaussian laws on
  `ℝ^ι` are Mathlib's `multivariateGaussian` on `EuclideanSpace ℝ ι` and `gaussianReal` on `ℝ`,
  whose variance is in `ℝ≥0`.
- **Equivalence and orthogonality.** Equivalence of `μ` and `ν` is `μ ≪ ν ∧ ν ≪ μ`, written
  `μ ≡ ν` in prose; orthogonality is Mathlib's `μ ⟂ₘ ν`.
- **Prediction errors.** For finitely many observations `Y` and a predictand `ψ`,
  `predictionError P Y ψ` is the error of the best affine predictor under `P`, and under a
  linear trend `blupWeights` are the best linear unbiased weights
  (SpatialLinearPredictionAndLikelihood, §§1.1, 2.1, 2.2). Writing `eⱼ` for the error computed
  under `Pⱼ`, the quantity `Eᵢ eⱼ²` is its mean square under `Pᵢ`: `E₀ e₀²` is the true error of
  the true best predictor, `E₀ e₁²` the true error of the misspecified one, and `E₁ e₁²` its
  presumed error.
- **Ratios.** A ratio of mean squared errors is stated only where its denominator is shown to be
  positive, by a hypothesis or by the theorem itself; uniform statements over predictands are
  written multiplicatively or guarded by positivity, never through Mathlib's `x / 0 = 0`.
- **Spectral densities** use angular frequency, as in SecondOrderRandomFields:
  `spectralCov f h = ∫ cos⟪h, ω⟫ f(ω) dω`, so that `e^{−α|t|}` on `ℝ` has density
  `α/(π(α² + ω²))`. The criteria in Layers 4 and 6 involve only ratios of densities and do not
  depend on the normalization.
- **Matérn parameters.** `maternCorrelation ν θ t` is the correlation `φ_{ν,θ}` with scale `θ`
  of SecondOrderRandomFields (§4.1). Zhang writes the inverse scale `α = 1/θ` and the
  microergodic quantity `σ²α^{2ν}`; here it is `σ²/θ^{2ν}`.
- **Convergence.** Consistency is Mathlib's `TendstoInMeasure`; almost sure statements use
  `∀ᵐ`. Conditional laws are Mathlib's `condDistrib` and their distance Mathlib's `tvDist`, with
  values in `[0, 2]`.
- **Integrals.** Integrals are Bochner integrals. Every theorem carries the measurability and
  square integrability that exclude the junk value `0` of a nonintegrable integrand, or derives
  them.
- **Locators** are (Author, number, printed page) in the editions listed under
  [References](#references). Stein (1999) is cited as Stein and his Handbook chapter as
  Handbook.

## Layer 1: misspecified prediction from finitely many observations

### 1.1 Cleveland's bound

- **Misspecified prediction** (`misspecified_prediction_bounds`): let the observations `Y` and
  the predictand `ψ` be centred and square integrable under the true law `P₀` and the presumed
  law `P₁`, and let `a E₀h² ≤ E₁h² ≤ b E₀h²`, with `0 < a`, for every `h` in their linear span
  with `E₀h² > 0`. If `E₀e₀² > 0`, then
  - `E₀e₁²/E₀e₀² = 1 + E₀(e₁ − e₀)²/E₀e₀² ≥ 1` (Stein, §3.2, (1), p. 58);
  - `E₀e₁²/E₀e₀² ≤ 1 + (b − a)²/(4ab)`, Cleveland's bound (Stein, §3.2, Theorem 1, (5), p. 60,
    stated there for `m₀ = m₁ = 0`);
  - `a ≤ E₁e₁²/E₀e₁² ≤ b` (Stein, §3.2, (3)–(4), p. 59).

  Route: `e₁ − e₀` lies in the span of `Y` and `e₀` is `P₀`-orthogonal to it
  (SpatialLinearPredictionAndLikelihood §1.2), which gives the identity; the presumed-error bounds
  are the comparability applied to `e₁`; Cleveland's bound is the matrix Kantorovich inequality
  below applied in the two-dimensional span of `e₀` and `e₁ − e₀`, as in Stein's proof (pp. 60–61).
  The error `e₁` is `P₀`-almost surely unique: two best predictors under `P₁` differ by a
  combination `h` with `E₁h² = 0`, hence `E₀h² = 0` by the lower bound.
- **The matrix Kantorovich inequality**: for a positive definite `A` with eigenvalues in
  `[a, b]`, `0 < a`, `(xᵀAx)(xᵀA⁻¹x) ≤ (a + b)²/(4ab) · (xᵀx)²` (Stein, proof of Theorem 1,
  p. 61, citing Rao). It is the finite form of
  [MeansMajorizationAndDiscreteInequalities](../MeansMajorizationAndDiscreteInequalities/README.md)
  §2.4 for the weights `(uᵢ ⬝ x)²/‖x‖²` at the eigenvalues `λᵢ` of an orthonormal eigenbasis
  `uᵢ` of `A`, given by Mathlib's `Matrix.IsHermitian.spectral_theorem`.

*Needs:* SpatialLinearPredictionAndLikelihood §1.1 (`predictionError`, the chosen best affine
predictor for square-integrable variables and the almost sure uniqueness of its error) and §1.2
(the orthogonality characterization of the best predictor); MeansMajorizationAndDiscreteInequalities
§2.4 (finite form); Mathlib's `Matrix.IsHermitian.spectral_theorem`.

**Checks.**

- 2000 pairs of covariance matrices `AAᵀ + 0.1 I` and `BBᵀ + 0.1 I` of `(ψ, Y₁, …, Y₄)`, with
  `A, B` `5 × 5` standard normal from NumPy's `default_rng(1)`, and `a, b` the extreme
  generalized eigenvalues: every ratio `E₀e₁²/E₀e₀²` lies in `[1, 1 + (b − a)²/(4ab)]`.
- On the same pairs the Pythagorean identity holds to `10⁻⁸`, and the largest
  `(ratio − 1)/(bound − 1)` is `0.893`.
- One observation, correlation `0.8` under `P₀` and `0.5` under `P₁`, unit variances:
  `E₀e₀² = 0.36`, `E₀e₁² = 0.45`, ratio `1.25 ≤ 4/3`, with `a = 0.833`, `b = 2.5`, and
  `E₁e₁²/E₀e₁² = 1.667 ∈ [a, b]`.
- Kantorovich on the two eigenvalues `1, 4` with equal weights: `2.5 · 0.625 = 1.5625 = 25/16`,
  the bound; the bound is attained.
- The matrix inequality holds for 1000 matrices `Q diag(λ) Qᵀ`, `Q` orthogonal from a QR
  factorization and `λᵢ` uniform on `[0.5, 3]`, continuing the same generator.
- Negative control: at `a = 0` the bound `(b − a)²/(4ab)` is Lean's `x / 0 = 0` and would claim
  `E₀e₁² ≤ E₀e₀²`; `0 < a` is a hypothesis.

### 1.2 Ordered misspecification

- **Ordered comparison** (`misspecified_prediction_chain`): under the centring and integrability
  hypotheses of 1.1, if `E₁h² ≤ E₀h²` for every `h` in the span of `ψ` and `Y`, then
  `E₁e₁² ≤ E₁e₀² ≤ E₀e₀² ≤ E₀e₁²` (Stein, §3.2, p. 61, the chain before (6); (6) is its ratio
  form). Route: the outer inequalities are optimality of `eⱼ` under `Pⱼ`;
  the middle one is the hypothesis at `h = e₀`, which lies in the span since its constant is
  `E₀ψ − ∑ wᵢE₀Yᵢ = 0`.
- **Perfect prediction** (`misspecified_prediction_eq_zero_iff`): under the centring and
  integrability hypotheses of 1.1, if `E₀h² = 0` exactly when `E₁h² = 0` for `h` in the span of
  `ψ` and `Y`, then `E₀e₀² = 0` if and only if `E₀e₁²`, `E₁e₀²` and `E₁e₁²` all vanish (Stein,
  §3.2, Exercise 1, p. 61, under his comparability (3), p. 59, which gives the hypothesis).
  Route: if `E₀e₀² = 0` then `E₁e₀² = 0`, so `E₁e₁² ≤ E₁e₀² = 0` and `E₀e₁² = 0`; conversely
  `E₀e₀² ≤ E₀e₁²`.

*Needs:* 1.1; SpatialLinearPredictionAndLikelihood §§1.1–1.2.

**Checks.**

- `Σ₀ = (0.6^{|i−j|})` on `(ψ, Y₁, …, Y₄)`, with `λ_min(Σ₀) = 0.272104`, and
  `Σ₁ = Σ₀ − λ_min(Σ₀)/2 · I`: the chain reads `0.4398 ≤ 0.4550 ≤ 0.6400 ≤ 0.6628`.
- Negative control: `Σ₁ = Σ₀ + 3 e₁e₁ᵀ` (variance of `Y₁` raised by `3`), which is not below
  `Σ₀`, gives `E₁e₀² = 1.7200 > E₀e₀² = 0.6400`, since `e₀ = ψ − 0.6 Y₁`; the order hypothesis
  is needed for the middle inequality.
- Negative control for the null-space hypothesis: `ψ = Y₁ = 0` under `P₀`, while under `P₁` they
  are independent standard normal. Then `E₀e₀² = 0` and `E₁e₁² = 1`. The comparability of 1.1,
  asked only where `E₀h² > 0`, holds vacuously; the hypothesis of the headline fails at `h = ψ`.

## Layer 2: equivalence and orthogonality of Gaussian measures

### 2.1 Gaussian field laws

- `IsGaussianFieldLaw m K μ` and `gaussianFieldLaw m K` (Conventions); `gaussianFieldLaw m K`
  is a probability measure for every `m` and `K`.
- **Existence and uniqueness** (`isGaussianFieldLaw_iff_eq_gaussianFieldLaw`): for positive
  semidefinite `K`, a measure on `D → ℝ` is a Gaussian field law with mean `m` and covariance
  `K` if and only if it is `gaussianFieldLaw m K`. Route: existence and uniqueness of the law
  are SecondOrderRandomFields §1.2, stated there for a process on a probability space; read for
  the coordinate process on `D → ℝ`, existence makes the choice in the definition succeed and
  uniqueness identifies any other such law with the chosen one. It is the specification of
  `gaussianFieldLaw` through which the statements of Layers 2–7 use the definition.
- The covariance of a Gaussian field law is positive semidefinite, since `∑ cₛcₜK(s, t)` is the
  variance of `∑ cₜxₜ`. So for `K` not positive semidefinite, `gaussianFieldLaw m K` is the
  Dirac mass at `m`, which by the uniqueness theorem is `gaussianFieldLaw m 0`. A statement in
  which each covariance enters only through laws `gaussianFieldLaw m K` therefore holds for every
  `K` once it holds for positive semidefinite `K`; this is why 2.4, 2.5 and 5.2 carry no
  hypothesis on the covariances.

*Needs:* SecondOrderRandomFields §1.2 (existence for every positive semidefinite kernel and
uniqueness of the law); Mathlib's `IsGaussianProcess`.

**Checks.**

- `D = Fin 1`, `K = (v)` with `v ≥ 0`: the law is `gaussianReal (m 0) v` transported to
  `Fin 1 → ℝ`; at `v = 0` it is the Dirac mass at `m`, which is also the fallback value.
- `D = Fin 2`, `m = 0`, `K = [[1, ρ], [ρ, 1]]` with `|ρ| ≤ 1`: the law is the bivariate normal
  with correlation `ρ`; at `ρ = 1` it is carried by the diagonal.
- Negative control for `gaussianFieldLaw`: `D = Fin 1`, `K = (−1)`: no law has negative
  variance, so the definition returns the Dirac mass at `m`, whose covariance is `0`, not `−1`;
  the uniqueness theorem carries positive semidefiniteness.
- Negative control for `IsGaussianFieldLaw`: on `Fin 1 → ℝ` the uniform law on `[−√3, √3]` has
  mean `0` and variance `1` but is not a Gaussian field law with `m = 0`, `K = (1)`; the
  Gaussian clause of the definition is needed.

### 2.2 Finite dimension

This subsection states no target. Its two facts are BayesianInverseProblemsAndGaussianPriors
§1.2 at the Hilbert space `EuclideanSpace ℝ ι`, of which they are instances; they are recorded
here as the finite-dimensional cases that Layers 2 and 7 use, with Stein's locators.

- Two Gaussian laws `N(m₀, S₀)` and `N(m₁, S₁)` on `ℝ^ι`, `S₀, S₁` positive semidefinite, are
  equivalent if and only if `S₀` and `S₁` have the same range and `m₁ − m₀` lies in it (Stein,
  §4.2, p. 111). This is the Feldman–Hájek criterion of BayesianInverseProblemsAndGaussianPriors
  §1.2, since in finite dimension the range of `S^{1/2}` is the range of `S` and every operator is
  Hilbert–Schmidt. A direct route: Tau Ceti's `TauCeti.Probability.support_multivariateGaussian`
  identifies the supports as the affine subspaces `m + range S`, and on its support each law has
  a positive density with respect to Lebesgue measure of that subspace.
- Two Gaussian laws on `ℝ^ι` are equivalent or orthogonal (Stein, §4.2, p. 111); this is the
  dichotomy of BayesianInverseProblemsAndGaussianPriors §1.2. Directly: if the supports differ,
  the smaller-dimensional or transverse one is a null set for the other law, as in Tau Ceti's
  `TauCeti.Probability.mutuallySingular_multivariateGaussian_volume`.

*Needs:* BayesianInverseProblemsAndGaussianPriors §1.2 (dichotomy and criterion); Mathlib's
`multivariateGaussian`; for the direct route, Tau Ceti's supports of Gaussian vectors.

**Checks.**

- `N(0, diag(1, 0))` and `N(0, I₂)`: ranges differ, the first law lives on a line, which is null
  for the second, so they are orthogonal.
- `N(0, diag(1, 0))` and `N((3, 0), diag(5, 0))`: same range, mean difference in it, equivalent.
- Negative control: `N(0, diag(1, 0))` and `N((0, 1), diag(1, 0))` have the same covariance but
  disjoint supports, so equal ranges alone do not give equivalence.

### 2.3 Gaussian sequences

- `hellingerAffinity P Q` is the real-valued Hellinger affinity `∫ √(p q) dν` of
  MathematicalStatisticsNonparametric, §1.1, with densities `p`, `q` relative to `ν = P + Q`; it
  lies in `[0, 1]` for probability measures.
- **Hellinger affinity of normal laws** (`hellingerAffinity_gaussianReal_gaussianReal`): for
  variances `v, w > 0`, the Hellinger affinity of `N(a, v)` and `N(b, w)` is the real number
  `√(2√(vw)/(v + w)) · exp(−(a − b)²/(4(v + w)))`; for equal means it is `√(2√(vw)/(v + w))`.
  Route: by the independence of the dominating measure (MathematicalStatisticsNonparametric
  §1.1) the affinity is `∫ √(φ_{a,v} φ_{b,w}) dx` for the Lebesgue densities; complete the
  square. The equal-variance case `exp(−(a − b)²/(8v))` is the Gaussian bullet of that §1.1.
  BayesianInverseProblemsAndGaussianPriors uses the same formula inside the route of its §1.2
  without stating it.
- Kakutani's criterion for Gaussian sequences is not a target here. For variances
  `vᵢ, wᵢ > 0`, the product laws `⊗ N(aᵢ, vᵢ)` and `⊗ N(bᵢ, wᵢ)` on `ℕ → ℝ` (Mathlib's
  `Measure.infinitePi`) are equivalent if and only if `∑ (wᵢ/vᵢ − 1)² < ∞` and
  `∑ (aᵢ − bᵢ)²/vᵢ < ∞`, and they are always either equivalent or orthogonal. This is the
  criterion for covariances diagonal in a common basis of BayesianInverseProblemsAndGaussianPriors
  §1.3, in the same normalization, with the dichotomy of its §1.2, read on `ℕ → ℝ` instead of a
  Hilbert space. Route: choose `cᵢ > 0` with `∑ cᵢ² (vᵢ + wᵢ + aᵢ² + bᵢ²) < ∞`; the map
  `x ↦ (cᵢ xᵢ)ᵢ` carries both laws to Gaussian measures on `ℓ²(ℕ)` with eigenvalues `cᵢ²vᵢ`,
  `cᵢ²wᵢ` in the standard basis and is injective with measurable inverse on a set of full
  measure for both, as in 2.4; the ratios `wᵢ/vᵢ` and the terms `(aᵢ − bᵢ)²/vᵢ` do not change.
  Alternatively, Kakutani's dichotomy of its §1.2 applies directly, with the squared Hellinger
  distance `2(1 − ρᵢ)` of the `i`-th factors from the previous headline: normal laws of positive
  variance are equivalent, so the absolutely continuous half applies in both directions when
  `∑ (1 − ρᵢ) < ∞`, and the singular half otherwise. Once `wᵢ/vᵢ → 1`, `1 − ρᵢ` is comparable
  to `(wᵢ/vᵢ − 1)²/16 + (aᵢ − bᵢ)²/(8vᵢ)`, while a ratio that does not tend to `1` keeps
  `1 − ρᵢ` away from `0` along a subsequence. The Checks below test it as a worked instance.

*Needs:* BayesianInverseProblemsAndGaussianPriors §§1.2–1.3 (Kakutani's dichotomy, the
Feldman–Hájek dichotomy, diagonal covariances);
MathematicalStatisticsNonparametric §1.1 (independence of the dominating measure, the squared
Hellinger distance, the equal-variance Gaussian affinity); Mathlib's `Measure.infinitePi` and
`gaussianReal`.

**Checks.**

- By quadrature, the affinity of `N(0, 1)` and `N(1, 1)` is `0.882497 = e^{−1/8}`, the
  equal-variance formula.
- By quadrature, the affinity of `N(0.3, 2)` and `N(−1, 0.5)` is `0.755352`, as the formula gives.
- By quadrature, the affinity of `N(0, 1)` and `N(0, 4)` is `0.894427` and that of `N(0, 2)` and
  `N(0, 3)` is `0.989846`, both equal to `√(2√(vw)/(v + w))`.
- Negative control: dropping the outer square root gives `2√(vw)/(v + w) = 0.8` for
  `N(0, 1)` against `N(0, 4)`, which is not the quadrature value `0.894427`.
- For `N(0, 1)` against `N(0, 1 + ε)`, `(1 − ρ)/(ε²/16)` is `0.9078`, `0.9901`, `0.9990` at
  `ε = 10⁻¹, 10⁻², 10⁻³`.
- For `N(0, 1)` against `N(h, 1)`, `(1 − ρ)/(h²/8)` is `0.99938` and `0.99999` at
  `h = 10⁻¹, 10⁻²`.
- `vᵢ = 1`, `wᵢ = 1 + 1/i`: `∑ (wᵢ − 1)² = π²/6`, and the product of the affinities is
  `0.941455` after `10³` factors and `0.941397` after `2 · 10⁵`, so the laws are equivalent.
- `vᵢ = 1`, `wᵢ = 1 + i^{−1/2}`: the product falls from `0.696` to `0.502` over the same range
  and tends to `0`, so the laws are orthogonal.
- `vᵢ = 1`, `wᵢ = 2`: the product is `1.6 · 10⁻¹³` after `10³` factors.
- Negative control: the i.i.d. laws `⊗ N(0, 1)` and `⊗ N(0, 2)` agree on every finite set of
  coordinates up to equivalence, but the law of large numbers for `n⁻¹ ∑ Yᵢ²` separates them,
  as the criterion predicts (Zhang, p. 252).

### 2.4 The Feldman–Hájek dichotomy on path space

BayesianInverseProblemsAndGaussianPriors §1.2 owns the Feldman–Hájek theorem for Gaussian
measures on a separable Hilbert space. This subsection states it for Gaussian field laws on
`D → ℝ` with the product σ-algebra, for an arbitrary index set `D`, which that roadmap does not
state, and consumes that section.

- **Dichotomy** (`gaussianFieldLaw_equiv_or_mutuallySingular`): for any means and covariances,
  `G_D(m₀, K₀)` and `G_D(m₁, K₁)` are either equivalent or orthogonal (Stein, §4.2, Theorem 4,
  p. 117). Route: by Conventions both are Gaussian field laws. Reduce to countable `D`: an event
  depends on countably many coordinates, so the laws are equivalent if their restrictions to
  every countable `D' ⊆ D` are, and orthogonal if the restrictions to one countable `D'` are.
  For countable `D` choose `cₜ > 0` with `∑ cₜ² (K₀(t, t) + K₁(t, t) + m₀(t)² + m₁(t)²) < ∞`.
  The map `x ↦ (cₜ xₜ)ₜ` sends both laws to Gaussian measures on the Hilbert space `ℓ²(D)`,
  which they charge fully, and is injective with measurable inverse there, so equivalence and
  orthogonality transfer and the dichotomy of BayesianInverseProblemsAndGaussianPriors §1.2
  applies. Stein's own route goes through his entropy distance `rₙ` (10), pp. 115–116, and his
  Lemmas 2–3, pp. 116–117.
- **Mean and covariance separate** (`gaussianFieldLaw_equiv_iff`): `G_D(m₀, K₀) ≡ G_D(m₁, K₁)` if
  and only if `G_D(m₀, K₀) ≡ G_D(m₁, K₀)` and `G_D(m₀, K₀) ≡ G_D(m₀, K₁)` (Stein, §4.2,
  Corollary 5, pp. 117–118, for `m₀ = 0`). Route: through the same embedding, the three
  conditions of the Feldman–Hájek criterion of BayesianInverseProblemsAndGaussianPriors §1.2
  split into two on the covariances (equal ranges of the square roots, the Hilbert–Schmidt
  condition) and one on the difference of the means. Stein's route: `rₙ` splits into a
  covariance part and a mean part, both nonnegative.

*Needs:* 2.1; BayesianInverseProblemsAndGaussianPriors §1.2 (dichotomy and criterion); Mathlib's
sequence space `ℓ²`.

**Checks.**

- `D = Fin 2`, `m = 0`, `K₀ = I`, `K₁ = diag(1, 0)`: the second law lives on a line, which is
  null for the first, so the laws are orthogonal, not merely inequivalent.
- `D = ℕ` with diagonal covariances and positive variances: the dichotomy is that of the
  Gaussian sequences in 2.3.
- Separation on `D = Fin 1`: `G(0, (1))` and `G(1, (0))`, the Dirac mass at `1`, are orthogonal.
- In the same case `G(0, (1)) ≡ G(1, (1))` holds and `G(0, (1)) ≡ G(0, (0))` fails, so the right
  side of the separation fails too.
- Negative control: `K = (−1)` on `Fin 1` gives the Dirac mass at `m`, which is the Gaussian
  field law with covariance `0`; the dichotomy holds for it, which is why 2.4 carries no
  positive semidefiniteness, while the uniqueness theorem of 2.1 fails without it.

### 2.5 The Hilbert–Schmidt criterion

- **Hilbert–Schmidt criterion** (`gaussianFieldLaw_equiv_iff_summable`): let the variances of
  finite linear combinations of coordinates be comparable under the two laws, let `ψⱼ` be an
  orthonormal basis of the Gaussian space of `G_D(m₀, K₀)` made of finite combinations of
  centred coordinates, whose finite combinations approximate every centred coordinate
  `xₜ − m₀(t)` in `L²` of both laws, and set `b_{jk} = Cov₁(ψⱼ, ψₖ) − δ_{jk}` and
  `μⱼ = E₁ψⱼ − E₀ψⱼ`. Then `G_D(m₀, K₀) ≡ G_D(m₁, K₁)` if and only if `∑ b_{jk}² < ∞` and
  `∑ μⱼ² < ∞` (Stein, §4.3, (30)–(32) and Theorem 7, pp. 129–130). Route: Stein's proof,
  (33)–(34), p. 130: the first `n` partial sums are the covariance and mean parts of `rₙ` up to
  bounded factors. The approximation under the second law identifies the coordinates as
  functions of the `ψⱼ` under both laws, so that equivalence of the laws of `(ψⱼ)` is
  equivalence of the field laws. It is the path-space form of the criterion of
  BayesianInverseProblemsAndGaussianPriors §1.2, in the coordinates of the Gaussian space.
- In operator form, `∑ b_{jk}²` is the squared Hilbert–Schmidt norm of `B − I`, where `B` is the
  covariance operator of the second law on the Gaussian space of the first; Tau Ceti's
  `ContinuousLinearMap.hilbertSchmidtEnergy` computes it in any Hilbert basis.

*Needs:* 2.1, 2.4; Tau Ceti's `ContinuousLinearMap.hilbertSchmidtEnergy` for the operator form.

**Checks.**

- Diagonal case `D = ℕ`, `K₀ = I`, `K₁ = diag(wᵢ)` with `wᵢ > 0`, means `0` and `aᵢ`:
  `b_{jk} = (wⱼ − 1)δ_{jk}` and `μⱼ = aⱼ`, and the criterion is that of 2.3 with `vᵢ = 1`.
- Negative control: the basis must be orthonormal under the first law. With `K₀ = K₁ = 2I` and
  `ψⱼ = xⱼ`, of variance `2`, every `b_{jj}` would be `1` and `∑ b_{jk}² = ∞`, although the laws
  are equal; `hon` excludes this basis.
- Negative control for the approximation under the second law: `D = Fin 2`,
  `K₀ = K₁ = diag(1, 0)`, `m₀ = (0, 0)`, `m₁ = (0, 1)`, `ψ₁ = x₀`. Variances are comparable with
  `a = b = 1`, `ψ₁` is an orthonormal basis, and it approximates `x₁ − m₀(1) = 0` in `L²` of the
  first law; both series vanish. The laws are `N(0, 1) ⊗ δ₀` and `N(0, 1) ⊗ δ₁`, orthogonal. The
  approximation fails under the second law: `∫ (x₁ − c x₀)² dG₁ = 1 + c² ≥ 1`.

### 2.6 Admissible mean shifts

- **Mean shifts** (`gaussianFieldLaw_equiv_zero_iff_exists_rkhs`): for a Hilbert space `H` of
  functions on `D` with reproducing kernel `K` (Mathlib's `RKHS`, with `RKHS.kernel` equal to
  `K`, which makes `K` positive semidefinite), `G_D(m, K) ≡ G_D(0, K)` if and only if `m` is a
  function of `H`. Route: 2.5 with `K₁ = K₀`, so that all `b_{jk}` vanish, for countable `D`
  with a Gram–Schmidt basis of the coordinates; `∑ μⱼ² < ∞` says that `h ↦ E_m h` is bounded on
  the Gaussian space, and by the Riesz representation and the isometry between the Gaussian
  space and `H` (Loève) this is `m ∈ H`. The approximation under the second law holds in both
  directions: if `m ∈ H`, the mean functional is bounded; if the laws are equivalent, the
  criterion of BayesianInverseProblemsAndGaussianPriors §1.2 makes the two `L²` norms on the
  Gaussian space comparable. For uncountable `D`, the norms in `H` of the restrictions of `m` to
  countable subsets are bounded, since an increasing sequence of such sets with unbounded norms
  has a countable union on which `m` would not be in the space; a bound for the restrictions to
  all finite subsets gives `m ∈ H`. The Hilbert-space form is the shift theorem of
  BayesianInverseProblemsAndGaussianPriors §1.3, and the Banach-space form the translation
  theorem of StochasticCalculus §8.1; 2.6 needs neither a topology on `D` nor a Banach carrier.

*Needs:* 2.5; BayesianInverseProblemsAndGaussianPriors §1.2; Mathlib's `RKHS`.

**Checks.**

- `D = [0, 1]`, `K(s, t) = min(s, t)`: `H` is the space of `h` with `h(0) = 0` and `h' ∈ L²`, and
  the criterion is the Cameron–Martin theorem for Brownian motion of
  [StochasticCalculus](../StochasticCalculus/README.md), Layer 8, there for the law on
  continuous paths.
- Negative control: with the same `K`, the constant shift `m = 1` is not in `H` (`h(0) ≠ 0`),
  and the laws are orthogonal: the coordinate at `0` is `0` under one law and `1` under the
  other.
- `D = Fin 1`, `K = (1)`: `H` is all of `ℝ`, and `N(m, 1) ≡ N(0, 1)` for every `m`.

## Layer 3: microergodicity and quadratic variation

### 3.1 Microergodic parameters

- `IsMicroergodic P h`: for a family of laws `P θ`, a function `h` of the parameter is
  microergodic when `h θ ≠ h θ'` implies `P θ ⟂ₘ P θ'` (Stein, §6.2, p. 163, which makes
  Matheron's notion precise in this way).
- **No consistency under absolute continuity** (`not_consistent_of_absolutelyContinuous`): if
  `P θ₁ ≪ P θ₀` and `h θ₀ ≠ h θ₁`, no sequence of estimators converges in probability to `h`
  under both `P θ₀` and `P θ₁` (Zhang, p. 252, and Appendix, p. 260; Stein, §6.2, p. 163, both
  for equivalent laws). Route: a subsequence converges almost surely under `P θ₀`, by Mathlib's
  `TendstoInMeasure.exists_seq_tendsto_ae`, and a further one under `P θ₁`; absolute continuity
  transfers the first limit to `P θ₁`, and the limits differ. Exchanging `θ₀` and `θ₁` covers
  `P θ₀ ≪ P θ₁`.

*Needs:* Mathlib's `TendstoInMeasure` and `TendstoInMeasure.exists_seq_tendsto_ae`.

**Checks.**

- Exponential covariances `θ₁e^{−θ₂|t|}` on `[0, 1]` (Stein, §6.2, p. 163): by 4.2, `θ₁θ₂` is
  microergodic and neither `θ₁` nor `θ₂` is.
- A constant `h` is microergodic for every family, vacuously; the identity of the parameter is
  microergodic exactly when distinct parameters give orthogonal laws.
- Negative control: for the i.i.d. family `⊗ N(0, σ²)` on `ℕ → ℝ`, distinct `σ²` give orthogonal
  laws (2.3), so `σ²` is microergodic and `n⁻¹ ∑ Yᵢ²` is consistent; absolute continuity is
  what forbids consistency.
- One-sided case: on `{0, 1}`, `P θ₀ = ½(δ₀ + δ₁)` and `P θ₁ = δ₀` have `P θ₁ ≪ P θ₀` only. An
  estimator consistent under `P θ₁` converges to `h θ₁` at the point `0`, which carries
  probability `½` under `P θ₀`, so it is not consistent under `P θ₀`.

### 3.2 Quadratic variation

- `halfQuadraticVariation Z n = U_n = ½ ∑_{j<n} (Z((j + 1)/n) − Z(j/n))²` (Stein, §4.2, (4),
  p. 113).
- **Mean** (`integral_halfQuadraticVariation`): for a second-order stationary process,
  `E U_n = n(K(0) − K(1/n))` (Stein, p. 113, for mean `0`). Route: the increments have mean `0`
  and variance `2(K(0) − K(1/n))`, since the mean is constant.
- **Rates** (`halfQuadraticVariation_rates`): for a stationary Gaussian process with
  `K(t) = C − D|t| + o(|t|)` and `K` with bounded second derivative on `(0, 1]`,
  `E U_n = D + O(1/n)` and `Var U_n = 2D²/n + O(1/n²)` (Stein, p. 113, with Exercise 3, p. 126,
  both for mean `0` and `D > 0`). Route: the bound on `K''` makes `K'` Lipschitz on `(0, 1]`,
  with limit `−D` at `0`, so `K(h) = C − Dh + O(h²)`. Isserlis' theorem gives Stein's (5),
  p. 113,

      Var U_n = 2n(K(0) − K(1/n))² + ∑_{j=1}^{n−1} (n − j)(2K(j/n) − K((j+1)/n) − K((j−1)/n))²

  The second differences are `O(n⁻²)`, at `j = 1` by the expansion of `K` at `0` and for
  `j ≥ 2` by the bound on `K''`, so the sum is `O(n⁻²)`.
- **Lévy–Baxter convergence** (`tendsto_quadraticVariation`): for a stationary Gaussian process
  with `K(t) = C − D|t| + o(|t|)`, `U_n → D` in `L²`, with no condition on the second derivative
  (Stein, §4.2, Theorem 1, p. 114, for mean `0` and `D > 0`). Route: `E U_n → D` from the mean;
  for `D > 0`, `Var U_n → 0` by Stein's spectral proof, pp. 123–126, or the time-domain argument
  of his Exercise 25, p. 128. The case `D = 0` is elementary: Isserlis' theorem gives
  `Var U_n ≤ 2(E U_n)² → 0`. No other case occurs: `|K(t)| ≤ K(0)` forces `D ≥ 0`.

*Needs:* SecondOrderRandomFields §§1.3–1.4 (stationarity, the stationary covariance and
`|K(t)| ≤ K(0)`); Tau Ceti's `TauCeti.Probability.integral_mul_mul_mul_multivariateGaussian`
(fourth moments, StandardDistributions §5.3).

**Checks.**

- `K(t) = e^{−|t|}` (`D = 1`): `n(E U_n − 1)` is `−0.4837`, `−0.4983`, `−0.4998`, `−0.49998` at
  `n = 10, 10², 10³, 10⁴`.
- For the same `K`, `n Var U_n` is `1.835`, `1.983`, `1.998`, `1.9998` at the same `n`.
- For the same `K`, `n²(Var U_n − 2/n)` is `−1.652`, `−1.710`, `−1.716`, `−1.716`.
- For the same `K`, a Monte Carlo run with `2 · 10⁵` paths at `n = 20` (NumPy's
  `default_rng(0)`) gives mean `0.9750` and variance `0.09596`, against `0.9754` and `0.09579`
  from the formulas.
- `K(t) = ½e^{−|t|} + ½e^{−2|t|}` (`D = 3/2`): `n(E U_n − D) → −1.25` and
  `n²(Var U_n − 2D²/n) → −6.22`.
- `K(t) = e^{−|t|}(1 + |t|)` has `D = 0`: `E U_n` is `4.68 · 10⁻²`, `4.97 · 10⁻³`, `5.00 · 10⁻⁴`
  and `E U_n²` is `3.9 · 10⁻³`, `4.2 · 10⁻⁵`, `4.3 · 10⁻⁷` at `n = 10, 10², 10³`, so `U_n → 0`
  in `L²`, as the headline says at `D = 0`.
- Negative control for the rates: `K(t) = e^{−|t|} + e^{−|t|^{3/2}}` has `D = 1` and
  `K''(t) ~ −(3/4)t^{−1/2}`, unbounded near `0`. Then `√n(E U_n − 1)` is `0.950`, `0.984`,
  `0.995` at `n = 10², 10³, 10⁴`, so `E U_n − D` is of order `n^{−1/2}`, not `O(1/n)`; the bound
  on the second derivative is needed for the rates.

### 3.3 Orthogonality from different slopes

- **Slopes separate** (`gaussianFieldLaw_mutuallySingular_of_slope_ne`): for stationary
  covariances on `ℝ` with `Kⱼ(t) = Cⱼ − Dⱼ|t| + o(|t|)` and `D₀ ≠ D₁`, the centred Gaussian laws
  on `[0, 1]` are orthogonal (Stein, §4.2, pp. 113–114, with a bounded second derivative, and
  Exercise 4, p. 126, without it, both for `D₀, D₁ > 0`). Route: by 3.2, `U_n → Dⱼ` in `L²`
  under the `j`-th law, hence almost surely along a subsequence, and `U_n` is a function of the
  coordinates on `[0, 1]`. Both `Dⱼ ≥ 0` hold automatically, and `Dⱼ = 0` is allowed.

*Needs:* 2.1, 3.2; SecondOrderRandomFields §1.4.

**Checks.**

- `σ₀²e^{−α₀|t|}` against `σ₁²e^{−α₁|t|}`: `Dⱼ = σⱼ²αⱼ`, so the laws are orthogonal unless
  `σ₀²α₀ = σ₁²α₁`, the orthogonality half of 4.2.
- `e^{−|t|}` (`D = 1`) against `e^{−|t|}(1 + |t|)` (`D = 0`): orthogonal, `U_n` tending to `1`
  and to `0`.
- Negative control: `e^{−|t|}` and `(1 − |t|)₊` both have `D = 1`, so 3.3 says nothing; their
  laws on `[0, T]` are equivalent exactly when `T ≤ 1` (Stein, p. 122, and Exercise 19,
  p. 127).

## Layer 4: spectral criteria

### 4.1 Equivalence from spectral densities

- `spectralCov f h = ∫ cos⟪h, ω⟫ f(ω) dω`, the stationary covariance with spectral density `f`
  (Conventions); for integrable even `f ≥ 0` it is the characteristic function of the spectral
  measure `f dω` of SecondOrderRandomFields, §2.1.
- **Spectral criterion** (`gaussianFieldLaw_equiv_of_spectralDensity`): let `d ≥ 1`, let
  `f₀, f₁ ≥ 0` be integrable on `ℝ^d`, let `f₀(ω)‖ω‖^α` be bounded away from `0` and `∞` for large
  `‖ω‖`, with `α > d`, and let `∫_{‖ω‖>C} ((f₁ − f₀)/f₀)² dω < ∞` for some `C`. Then the centred
  Gaussian laws with covariances `spectralCov f₀` and `spectralCov f₁` are equivalent on every
  bounded `D ⊆ ℝ^d` (Stein, §4.2, (19)–(20), p. 120, for `f₀` in the class of densities defined
  by (19); Zhang, (4)–(5), p. 252; Handbook, (6.1)–(6.2), p. 82). Zhang states `α > 0`;
  integrability of `f₀` forces `α > d`. Route: Stein's result is a minor extension of a theorem
  of Yadrenko, through the Hilbert–Schmidt criterion 2.5. For `d = 1`, a density comparable to
  `‖ω‖^{−α}` with `α > 1` satisfies (19) (Stein, Exercise 16, p. 127), which gives the headline.
  For `d ≥ 2` the headline rests on the statements of Zhang and the Handbook; Zhang, p. 252,
  credits this form to Stein (2004), Theorem A.1, whose proof the implementation follows. A
  radial density comparable to `‖ω‖^{−α}` is not obviously of the form `|φ|²` required by (19)
  when `d ≥ 2`.

*Needs:* 2.1, 2.5; SecondOrderRandomFields §2.1 (spectral densities).

**Checks.**

- `e^{−α|t|}` with `σ² = 2`, `α = 1.5`: `∫ cos(0.7ω) σ²α/(π(α² + ω²)) dω = 0.699875 = 2e^{−1.05}`.
- `spectralCov` of `½ 1_{[−1, 1]}` at `h = 0.7` is `sin(0.7)/0.7 = 0.920311`, by quadrature.
- Negative control for `spectralCov`: the ordinary-frequency density `2/(1 + 4π²ξ²)` of
  `e^{−|t|}`, used as an angular density, gives `0.894573 = e^{−0.7/(2π)}` at `h = 0.7`, not
  `e^{−0.7} = 0.496585`, which the angular density `1/(π(1 + ω²))` gives.
- Matérn densities `σ²` times the density of SecondOrderRandomFields, §4.1, with `ν = 1.5`,
  `d = 2`, `(σ², θ) = (1, 0.5)` and `(4.096, 0.8)`, which share `σ²/θ^{2ν}`: the ratio `f₁/f₀`
  is `1.061`, `1.0006`, `1.000006` at `‖ω‖ = 10, 10², 10³`, and the integral of the criterion,
  in polar form `∫ u^{d−1}((f₁ − f₀)/f₀)² du`, adds `0.184`, `0.0018`, `1.8 · 10⁻⁵` over
  successive decades: finite.
- Negative control: the same pair in `d = 4` adds `168` per decade, so the integral diverges;
  this is why Layer 7 needs `d ≤ 3`.
- Negative control for `d ≥ 1`: on `ℝ⁰`, a single point, the condition at large `‖ω‖` is
  vacuous and the region `‖ω‖ > C ≥ 0` is empty, so `f₀ = 0` and `f₁ = 1` satisfy every other
  hypothesis while the laws are the Dirac mass at `0` and `N(0, 1)`, which are orthogonal.

### 4.2 Exponential covariances on an interval

- **Exponential covariances** (`gaussianFieldLaw_exponential`): on `[0, L]`, `L > 0`, the centred
  Gaussian laws with covariances `σⱼ²e^{−αⱼ|t|}`, `σⱼ², αⱼ > 0`, are equivalent if
  `σ₀²α₀ = σ₁²α₁` and orthogonal otherwise (Stein, §6.2, p. 163, from §4.2, (24), p. 122;
  Handbook, p. 80; Zhang, p. 252). Route: equivalence by 4.1 with `d = 1` and `α = 2`, after
  extending `[0, L]` to a bounded set; orthogonality by 3.3, on `[0, 1]` when `L ≥ 1` and after
  rescaling `[0, L]` to `[0, 1]`, which multiplies both slopes by `L`, when `L < 1`.

*Needs:* 3.3, 4.1.

**Checks.**

- `σ₀² = 1`, `α₀ = 1` against `σ₁² = 0.5`, `α₁ = 2`: equivalent; the spectral densities are
  `1/(π(1 + ω²))` and `1/(π(4 + ω²))`, so `(f₁ − f₀)/f₀ = −3/(4 + ω²)` and its square is
  `O(ω⁻⁴)`.
- Negative control: `σ₁² = 1`, `α₁ = 2`: orthogonal, by `D₀ = 1 ≠ 2 = D₁`, although every finite
  set of coordinates has equivalent laws.
- Negative control for `L > 0`: at `L = 0` the index set is `{0}`, and `N(0, σ₀²)` and
  `N(0, σ₁²)` are equivalent whatever the products `σⱼ²αⱼ`.

## Layer 5: asymptotic optimality of misspecified predictors

### 5.1 Stein's theorem

- **Asymptotic efficiency** (`stein_asymptotic_efficiency`): let the coordinates of `ℕ → ℝ` be
  Gaussian under two equivalent laws `μ₀` and `μ₁`, and let `eⱼ(ψ, n)` be the error of the best
  affine predictor of `ψ` from the first `n` coordinates computed under `μⱼ`. Then for every
  `ε > 0`, for all large `n` and every predictand `ψ` in the closed affine span of the
  coordinates in `L²(μ₀)` with `E₀e₀(ψ, n)² > 0`:
  - `|E₁e₀² − E₀e₀²| ≤ ε E₀e₀²` (Stein, §4.3, Theorem 8, (35), p. 130);
  - `|E₀e₁² − E₁e₁²| ≤ ε E₁e₁²` ((36));
  - `E₀e₁² − E₀e₀² ≤ ε E₀e₀²` ((37)): the misspecified predictor is asymptotically optimal;
  - `E₁e₀² − E₁e₁² ≤ ε E₁e₁²` ((38)).

  Route: Stein's proof, pp. 130–131, through the simultaneous diagonalization of the two
  covariances and the summability of 2.5; or the merging theorem 5.3, as Stein shows on
  pp. 134–135. Under equivalence, `E₁e₁² = 0` would force `e₁ = 0` under both laws and
  `E₀e₀² ≤ E₀e₁² = 0`, so the right sides are positive.

*Needs:* 2.4, 2.5; SpatialLinearPredictionAndLikelihood §1.1.

**Checks.**

The Checks use the true covariance `e^{−|t|}`, observations at the dyadic points of `[0, 1]`
taken level by level, so that the first `n = 2^k + 1` coordinates are the points `j/2^k`, and the
predictand `Z(1/3)`, at `n = 5, 33, 513`.

- Against `0.5e^{−2|t|}` (equivalent by 4.2), `E₀e₁²/E₀e₀²` is `1.00328`, `1.000008`,
  `1.000000`.
- Against `0.5e^{−2|t|}`, `E₀e₁²/E₁e₁²` is `1.0171`, `1.0002`, `1.0000`.
- Against `0.5e^{−2|t|}`, `E₁e₀²/E₀e₀²` is `0.9879`, `0.9998`, `1.0000`.
- Negative control: against `e^{−2|t|}` (orthogonal by 4.2) the presumed error is wrong:
  `E₀e₁²/E₁e₁²` is `0.5085`, `0.5001`, `0.5000`.

### 5.2 Universal kriging

- **Universal kriging** (`stein_asymptotic_efficiency_universalKriging`): let `G_T(0, K₀)` and
  `G_T(0, K₁)` be equivalent, let unbiased predictors of `Z(x₀)` from `x₁, …, x_n` exist for all
  large `n`, and let `eⱼ(n)` be the error of the best linear unbiased predictor computed under
  `Kⱼ`. If `E₀e₀(n)² > 0` for all large `n` and `E₀e₀(n)² → 0`, then `E₀e₁²/E₀e₀² → 1` and
  `E₀e₁²/E₁e₁² → 1` (Handbook, Theorem 1, (6.3)–(6.4), p. 83). Route: errors of unbiased
  predictors do not involve the trend, and they lie in the Gaussian space of the residual
  field; the unbiased errors from the first `n` sites form increasing affine sets whose errors
  tend to `0` at `x₀`, which is the setting of Stein's Theorem 10 of §4.3, p. 132, proved like
  5.1. As in 5.1, `E₁e₁² > 0` follows from `E₀e₀² > 0` and equivalence, and the error of
  `blupWeights` is almost surely unique under either law. The hypotheses force `G_T(0, K₀)` to
  be nondegenerate and hence both covariances to be positive semidefinite, so the theorem
  carries no such hypothesis.

*Needs:* 5.1; SpatialLinearPredictionAndLikelihood §§2.1–2.2 (unbiasedness, `IsBLUP`,
`blupWeights`, the chosen weights and their almost sure uniqueness).

**Checks.**

- The pair and design of 5.1 with ordinary kriging (`f = 1`): `E₀e₁²/E₀e₀²` is `1.00060`,
  `1.000002`, `1.000000` at `n = 5, 33, 513`.
- In the same setting `E₀e₁²/E₁e₁²` is `1.0129`, `1.0002`, `1.0000`.
- Negative control: against `e^{−2|t|}` the second ratio is `0.5065`, `0.5001`, `0.5000`.

### 5.3 Merging of conditional laws

- **Merging** (`tendsto_tvDist_condDistrib_of_absolutelyContinuous`): if `μ₁ ≪ μ₀` on `ℕ → ℝ`,
  then `μ₁`-almost surely the conditional laws of the future coordinates `(x_{n+k})_k` given
  `x₀, …, x_{n−1}`, under `μ₀` and under `μ₁`, are at total variation distance tending to `0`
  (Stein, §4.3, pp. 134–135, citing the main theorem of Blackwell and Dubins; Zhang, (3),
  p. 252). Route: Lévy's upward theorem (Mathlib's `tendsto_ae_condExp`) for the density
  `dμ₁/dμ₀` restricted to the first `n` coordinates, which converges `μ₁`-almost surely to the
  full density; the total variation distance is bounded by the `L¹` distance of the ratio of
  conditional densities from `1`.

*Needs:* Mathlib's `condDistrib`, `tvDist` and `tendsto_ae_condExp`.

**Checks.**

- `μ₁ = μ₀`: the distance is `0` for every `n`.
- Negative control: `μ₀ = ⊗ N(0, 1)` and `μ₁ = ⊗ N(0, 2)` are orthogonal; the conditional laws
  of the future are the unconditional ones, `⊗ N(0, 1)` against `⊗ N(0, 2)`, again orthogonal,
  so their distance is `2` for every `n` by Mathlib's `tvDist_of_mutuallySingular`; absolute
  continuity is the hypothesis that makes the distance small.

## Layer 6: observations on a lattice

### 6.1 The best predictor from a lattice

- `latticePoint j` is the point `j ∈ ℤ^d` of `ℝ^d`, and `latticeError f δ H` the transfer
  function of the prediction error: for a predictand with spectral transfer function `H`
  (`H(ω) = e^{i⟨ω, x⟩}` for `Z(x)`), observed at `δℤ^d` under spectral density `f`,
  `latticeError f δ H (ω) = H(ω) − ∑ⱼ f(ω_j) H(ω_j)/∑ⱼ f(ω_j)` with `ω_j = ω + 2πj/δ`
  (Stein, §3.8, (48), p. 99, and the proof of Theorem 10, p. 102).
- **Lattice prediction** (`latticeError_isMinimal`): for integrable `f ≥ 0`, `δ > 0` and
  measurable `H` with `∫ |H|² f < ∞`, the predictor `H − latticeError f δ H` is `2π/δ`-periodic
  in every coordinate, `∫ |latticeError f δ H|² f < ∞`, and it minimizes `∫ |H − G|² f` over all
  measurable such periodic `G` with `∫ |G|² f < ∞` (Stein, §3.8, (47)–(48), pp. 98–99). The
  periodic functions in `L²(f)` are the closed span of the observed `e^{iδ⟨ω, j⟩}`, so this is
  the best linear predictor. Route: fold `ℝ^d` onto the cell `[−π/δ, π/δ)^d`; pointwise in the
  cell, the minimization is a weighted least-squares problem over constants, solved by the
  weighted mean.

*Needs:* SecondOrderRandomFields §2.1; Mathlib's infinite sums over `ℤ^d` and Lebesgue
integration on `ℝ^d`.

**Checks.**

- `latticePoint` at `d = 2`, `j = (1, −2)` is the point `(1, −2)` of norm `√5`; the observation
  sites are `δ • latticePoint j`, and the aliases are `ω + (2π/δ) • latticePoint j`.
- `latticePoint 0 = 0`, and `latticePoint (j + k) = latticePoint j + latticePoint k`, for example
  `(1, −2) + (0, 3) = (1, 1)`.
- Negative control for the scaling of the aliases: with ordinary-frequency aliases
  `ω + (1/δ) • latticePoint j` in place of `(2π/δ) • latticePoint j`, the error at the observed
  site `x = δ = 0.5` is no longer `0`: its modulus is `0.375` at `ω = 0.3` and `0.610` at
  `ω = 1.1`, for `f(ω) = 1/(π(1 + ω²))`.
- `f(ω) = 1/(π(1 + ω²))` (`K = e^{−|t|}`), `x = δ/2`: the exact error is that of the Markov
  predictor from the two neighbours, `tanh(δ/2)`, which is `0.244919`, `0.049958`, `0.010000` at
  `δ = 0.5, 0.1, 0.02`. The spectral formula with the alias series truncated at `|j| ≤ 4000`
  gives `0.244900`, `0.049955`, `0.009999`; the differences, `1.9 · 10⁻⁵`, `3.8 · 10⁻⁶`,
  `7.6 · 10⁻⁷`, are the truncation error.
- At an observed site `x = δ` the aliases leave `H` unchanged, so `latticeError f δ H = 0`; the
  truncated series give `|latticeError| < 10⁻¹⁵` at `ω = 0.3` and `1.1`, `δ = 0.5`.
- Negative control: the periodic `G` that agrees with `H` on the cell `[−π/δ, π/δ)` (ignoring the
  aliases) has error `0.3150` at `δ = 0.5`, against `0.2449` for the weighted mean.
- Negative control for measurability: take `f(ω) = 1/(π(1 + ω²))`, `x = δ/2` and
  `H(ω) = e^{iωx}`, and a periodic `G` whose values on the cell are a nonmeasurable choice of
  signs `±1`. Then `∫ |G|² f = ∫ f < ∞`, but `|H − G|² f = (2 − 2G(ω) cos(ωx)) f(ω)` is not
  measurable, since `cos(ωx) f(ω) ≠ 0` almost everywhere; its Bochner integral is Lean's junk
  value `0`, below the minimal error `tanh(δ/2) > 0` of the Check above, so minimality would
  fail. `G` and `H` are assumed measurable. (For `H = 1` the predictor is `1` and both sides are
  `0`: a periodic predictand does not test the hypothesis.)

### 6.2 Stein's lattice theorem

- **Lattice asymptotics** (`lattice_misspecified_asymptotics`): let `f₀, f₁ ≥ 0` be integrable on
  `ℝ^d`, let `f₁/f₀ → c > 0` at infinity, `A f₀ ≤ f₁ ≤ B f₀` on all of `ℝ^d` with `A > 0`,
  `f₁` bounded away from `0` on bounded sets, and, for every `R`, the alias sums
  `∑_{j ≠ 0} f₁(ω + (2π/δ) • latticePoint j)` tending to `0` as `δ ↓ 0` uniformly in `‖ω‖ ≤ R`
  (in `ℝ≥0∞`). Write
  `eⱼ = latticeError fⱼ δ H` and `Eᵢeⱼ² = ∫ |eⱼ|² fᵢ`. Then for every `ε > 0`, for all small
  `δ > 0` and every measurable `H` with `∫ |H|² f₁ < ∞`:
  - `|E₁e₁²/E₀e₁² − c| ≤ ε` when `E₁e₁² > 0` (Stein, §3.8, Theorem 10, (54), p. 102);
  - `|E₀e₀²/E₁e₀² − 1/c| ≤ ε` when `E₀e₀² > 0` ((55));
  - `E₀(e₀ − e₁)² ≤ ε E₀e₀²` when `E₀e₀² > 0` ((56)).

  Route: Stein's proof, pp. 102–103, through his Theorem 9, (49), p. 99: the fraction of the
  error of a lattice predictor carried by a bounded set B of frequencies is at most
  `M_δ(F₁, B)`, the supremum over B of the alias sum divided by the full sum, which tends to `0`
  as `δ ↓ 0` by the alias hypothesis and the lower bound on B (for `f₀` as well, by `f₀ ≍ f₁`);
  (56) uses Cleveland's bound in the spectral domain, (59), p. 103, the bound of 1.1 for the
  closed span of the lattice observations, a limit of 1.1 over finite sublattices.

  Stein's Theorem 10 assumes `f₁ → 0` at infinity in place of the alias hypothesis, and his proof
  asserts that `M_δ(F₁, B) → 0` follows; it does not (Checks). The alias hypothesis holds when
  `f₁ ≤ C(1 + ‖ω‖)^{−α}` with `α > d`, in particular for the exponential and Matérn densities
  (compare Stein, (52)–(53), p. 101). The route does not use `f₁ → 0`.

*Needs:* 1.1, 6.1; SecondOrderRandomFields §2.1.

**Checks.**

- `f₀ = 1/(π(1 + ω²))`, `f₁ = 2/(π(4 + ω²))` (`K₁ = e^{−2|t|}`, `c = 2`), predictand `Z(δ/2)`:
  `E₁e₁²/E₀e₁²` is `1.845`, `1.9945`, `1.9998`; `E₀e₀²/E₁e₀²` is `0.5247`, `0.5012`, `0.5000`;
  and `E₀(e₀ − e₁)²/E₀e₀²` is `2.2 · 10⁻²`, `2.7 · 10⁻⁴`, `2.2 · 10⁻⁶` at `δ = 0.5, 0.1, 0.02`.
- Negative control: `f₁ = 2/(π(1 + ω²)²)` (`K₁ = e^{−|t|}(1 + |t|)`), with `f₁/f₀ → 0`:
  `E₀(e₀ − e₁)²/E₀e₀²` stays at `0.087` for `δ = 0.1` and `0.02`; the misspecified predictor is
  not asymptotically optimal.
- Negative control for the alias hypothesis, `d = 1`: let `f₁` be the maximum of `1/(1 + ω²)`
  and, for each `i ≥ 1`, the value `1/i` on the intervals of width `wᵢ = 2^{−i}/i` centred at
  `2πk4^i`, `k = 1, …, i`, and `f₀ = f₁/(1 + 1/(1 + ω²))`, so that `c = 1` and `f₁ → 0` at
  infinity, with every other hypothesis true. At `δᵢ = 4^{−i}` and `ω` within `wᵢ/2` of `0`
  the aliases `k = 1, …, i` add at least `1`, so the alias hypothesis fails; with `H` the
  indicator of `(−wᵢ/2, wᵢ/2)` the ratio `E₁e₁²/E₀e₁²` is `2/(1 + π₀)` up to `1 + O(wᵢ²)`, with
  `π₀ ≤ ½` the weight of `ω` in its alias sum, hence at least `4/3 − o(1)`, not `c = 1`; it is
  `1.397`, `1.416`, `1.425`, `1.422`, `1.429` at `i = 1, …, 5` (aliases `|j| ≤ 10⁶`).

## Layer 7: the Matérn family under infill sampling

### 7.1 Zhang's theorem

- `maternLaw ν σ² θ T = G_T(0, σ² φ_{ν,θ}(‖s − t‖))`, the centred Matérn law on `T ⊆ ℝ^d`; it is a
  probability measure.
- **Zhang's theorem** (`maternLaw_equiv_iff`): for `1 ≤ d ≤ 3`, `ν > 0` and a bounded infinite
  `T ⊆ ℝ^d`, the Matérn laws with positive parameters `(σ₁², θ₁)` and `(σ₂², θ₂)` are equivalent
  on `T` if `σ₁²/θ₁^{2ν} = σ₂²/θ₂^{2ν}` and orthogonal otherwise (Zhang, Theorem 2, p. 252;
  Handbook, p. 86). Route: equivalence by 4.1 with `α = 2ν + d`: the densities of
  SecondOrderRandomFields, §4.1, are `σ²/θ^{2ν}` times `‖ω‖^{−2ν−d}` up to a factor
  `1 + O(‖ω‖⁻²)`, so `((f₁ − f₀)/f₀)² = O(‖ω‖⁻⁴)`, integrable at infinity exactly when `d ≤ 3`.
  Orthogonality as in Zhang's proof (Appendix, p. 260): by the first half, `(σ₂², θ₂)` is
  equivalent to `(σ₂²θ₁^{2ν}/θ₂^{2ν}, θ₁)`, which has the correlation of `(σ₁², θ₁)` and a
  different variance. Two laws whose covariances differ by a factor `κ ≠ 1` have `b_{jj} = κ − 1`
  for every element of an orthonormal basis of the Gaussian space, which is infinite-dimensional
  on an infinite `T` since the Matérn spectral density is positive everywhere, so that the
  correlation matrix of distinct points is positive definite; so they are not equivalent by 2.5,
  and orthogonal by 2.4. This step is the path-space form of the dilation theorem of
  BayesianInverseProblemsAndGaussianPriors §1.3.
- **Microergodicity**: on the positive parameters, `σ²/θ^{2ν}` is microergodic in the sense of
  `IsMicroergodic` and neither `σ²` nor `θ` is (Zhang, p. 253; Stein, §6.5, p. 177, for the
  scale). It is one step from Zhang's theorem and is not a separate Lean target: different
  values of `σ²/θ^{2ν}` give orthogonal laws, and `(σ², θ)` and `(κ^{2ν}σ², κθ)` share
  `σ²/θ^{2ν}` for every `κ > 0`, so they give equivalent probability measures, which are not
  orthogonal.

*Needs:* 2.4, 2.5, 4.1; SecondOrderRandomFields §4.1 (the Matérn correlation and spectral
density, and the characteristic-function identity).

**Checks.**

- `maternLaw ν σ² θ T` has variance `σ²` at every site, since `φ_{ν,θ}(0) = 1`.
- `ν = 1/2`: `φ_{1/2,θ}(t) = e^{−t/θ}`, checked at `θ = 1.3`, `t = 0.7` as `0.583645`, so
  `maternLaw (1/2) σ² θ T` is the exponential law of 4.2 with `α = 1/θ`, and the criterion is
  `σ²/θ`, that of 4.2.
- Negative control for `maternLaw`: at `θ = 0`, `|t|/θ` is Lean's `|t|/0 = 0`, and both
  `0^ν = 0` and the nonintegrable integral defining `K_ν(0)` make the correlation `0` off the
  diagonal; `maternLaw ν σ² 0 T` is the white-noise law of independent `N(0, σ²)` values, not a
  Matérn law, so every theorem of Layer 7 assumes `θ > 0`.
- The ratio `f₁/f₀` at `‖ω‖ = 10³` is `0.244142` for `(1, 0.5)` against `(1, 0.8)` with
  `ν = 1.5`, `d = 2`, equal to `(1/0.8³)/(1/0.5³) = 0.244141`.
- Negative control: `T` finite gives equivalent laws for all parameters (2.2), since the
  correlation matrices are positive definite; "infinite" is a hypothesis of the orthogonality.

### 7.2 Non-consistency

- **Variance** (`not_consistent_maternVariance`) and **scale** (`not_consistent_maternRange`):
  for `1 ≤ d ≤ 3`, `ν > 0` and a bounded `T`, no estimator converges in probability to `σ²` at
  every parameter, and none to `θ` (Zhang, Corollary 1, p. 253). Route: 3.1 with two parameters
  on the same level set of `σ²/θ^{2ν}` and different `σ²` (or different `θ`), equivalent by 7.1
  when `T` is infinite; when `T` is finite all parameters give equivalent laws, since both are
  nondegenerate Gaussian vectors (2.2), the Matérn correlation matrix of distinct points being
  positive definite.

*Needs:* 3.1, 7.1; SecondOrderRandomFields §4.1 (the Matérn spectral density).

**Checks.**

- `(σ², θ) = (1, 0.5)` and `(2, 0.5 · 2^{1/(2ν)})` are equivalent, so an estimator of `σ²`
  consistent at the first fails at the second.
- Negative control: in `d = 4` the argument of 7.1 fails for infinite `T` (4.1, Checks), and
  the corollary is not claimed.

### 7.3 Merging of predictions

- **Matérn merging** (`tendsto_tvDist_condDistrib_maternLaw`): for `1 ≤ d ≤ 3`, `ν > 0`, a
  bounded `T ⊆ ℝ^d` and positive parameters, if `σ₁²/θ₁^{2ν} = σ₂²/θ₂^{2ν}`, then for any
  sequence of sites in `T`, almost surely under the first law, the conditional
  laws of the future observations given the first `n` merge in total variation (Zhang,
  Corollary 2, (6), p. 253, where the almost sure qualifier is implicit). Route: 5.3 for the
  image laws on `ℕ → ℝ`, equivalent by 7.1 when `T` is infinite and, as in 7.2, for every pair
  of parameters when `T` is finite.

*Needs:* 5.3, 7.1.

**Checks.**

- Exponential case `ν = 1/2`: the second-moment shadow of the merging is 5.1, Checks.
- Negative control: `e^{−|t|}` and `e^{−2|t|}` are the Matérn laws `ν = 1/2` with
  `(σ², θ) = (1, 1)` and `(1, 1/2)`, whose values of `σ²/θ` differ. On the dyadic design of 5.1
  the conditional variances of `Z(1/3)` are `E₀e₀²` and `E₁e₁²`, and `E₁e₁²/E₀e₀²` is
  `1.9729`, `1.9996`, `2.0000` at `n = 5, 33, 513`, tending to `2`, so the conditional laws do
  not merge.

### 7.4 Consistency of the microergodic parameter

- **Strong consistency** (`tendsto_maternMLE_microergodic`): let `1 ≤ d ≤ 3`, `ν > 0` known,
  `Dₙ` an increasing sequence of finite sets with bounded infinite union, and `θ₁ > 0` fixed.
  If `σ̂ₙ²` maximizes over `σ² > 0` the Gaussian likelihood of the data on `Dₙ` under
  `σ² φ_{ν,θ₁}` (for nonzero data), then `σ̂ₙ²/θ₁^{2ν} → σ₀²/θ₀^{2ν}` almost surely under the
  true parameters `(σ₀², θ₀)` (Zhang, Theorem 3, p. 253). Route: by the profile likelihood of
  SpatialLinearPredictionAndLikelihood §5.1 with no trend, `σ̂ₙ² = |Dₙ|⁻¹ zᵀR₁⁻¹z`. Enumerate
  the union of the `Dₙ` as `s₁, s₂, …` so that every `Dₙ` is an initial segment. Under the law
  with parameters `(σ₀²θ₁^{2ν}/θ₀^{2ν}, θ₁)`, equivalent to the truth on the union by 7.1, the
  innovations of `Z(s_k)` given `Z(s₁), …, Z(s_{k−1})`, divided by their conditional standard
  deviations under `φ_{ν,θ₁}`, are independent `N(0, σ₀²θ₁^{2ν}/θ₀^{2ν})`, and `zᵀR₁⁻¹z` on `Dₙ`
  is the sum of the first `|Dₙ|` of their squares. The strong law along `|Dₙ| → ∞` gives the
  limit almost surely, and equivalence transfers it. Zhang's own proof, p. 260, uses the
  concavity of the log-likelihood in `1/σ²` and the orthogonality of 7.1.

*Needs:* 7.1; SpatialLinearPredictionAndLikelihood §5.1; Tau Ceti's
`TauCeti.Probability.multivariateGaussianPDFReal`.

**Checks.**

- `ν = 1/2`, `d = 1`, `(σ₀², θ₀) = (1, 0.5)`, `θ₁ = 1`, `n` equally spaced points in `[0, 1]`
  including the endpoints: the mean of `σ̂ₙ²/θ₁` is exactly `tr(R₁⁻¹Σ₀)/n`, which is `1.9504`,
  `1.9875`, `1.9975` at `n = 50, 200, 1000`, approaching `σ₀²/θ₀ = 2` at rate `1/n`.
- In the same setting the standard deviation is exactly `√(2 tr((R₁⁻¹Σ₀)²))/n`, which is `0.392`,
  `0.199`, `0.089`.
- `d = 2`, the same parameters on `k × k` grids of `[0, 1]²` including the boundary: the means
  are `1.9249`, `1.9781`, `1.9895` at `n = 100, 400, 900`.
- Negative control: `σ̂ₙ²` itself tends to `2`, not to `σ₀² = 1`; the variance is not
  recovered with a wrong scale, as 7.2 predicts.

## Downstream consumers

No roadmap on main and no other roadmap of the spatial-statistics family consumes this one.

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Misspecified prediction.** Pythagoras, Cleveland's bound, the presumed-error bounds, the
   matrix Kantorovich inequality; the ordered comparison and perfect prediction.
2. **Equivalence and orthogonality.** Gaussian field laws; the Hellinger affinity of normal
   laws; the Feldman–Hájek dichotomy on path space and the separation of mean and
   covariance; the Hilbert–Schmidt criterion; admissible mean shifts.
3. **Microergodicity and quadratic variation.** Microergodicity and non-consistency; the mean,
   rates and `L²` limit of the quadratic variation; orthogonality from different slopes.
4. **Spectral criteria.** The spectral criterion for equivalence; exponential covariances.
5. **Asymptotic optimality.** Stein's theorem with its four conclusions; universal kriging;
   merging of conditional laws.
6. **Lattices.** The best lattice predictor in the spectral domain; Stein's lattice theorem.
7. **Matérn.** Zhang's theorem and microergodicity; non-consistency of variance and scale;
   merging; strong consistency of the microergodic estimate.

The numbers are those of the layers above, and `k.n` names subsection `n` of Layer `k`.

**Not owned here.** The following are used, not built:
- second-order and stationary fields, the existence and uniqueness of Gaussian fields with given
  mean and covariance, spectral measures, and the Matérn correlation and spectral density:
  [SecondOrderRandomFields](../SecondOrderRandomFields/README.md), §§1.1–1.4, 2.1, 4.1;
- best affine prediction, best linear unbiased prediction and the profile likelihood:
  SpatialLinearPredictionAndLikelihood, §§1.1, 2.1, 2.2, 5.1;
- Kakutani's dichotomy for infinite products, and the Feldman–Hájek dichotomy and criterion,
  shifts and diagonal covariances for Gaussian measures on a separable Hilbert space:
  BayesianInverseProblemsAndGaussianPriors, §§1.2–1.3;
- the Hellinger affinity, its range and its independence of the dominating measure:
  [MathematicalStatisticsNonparametric](../MathematicalStatisticsNonparametric/README.md), §1.1;
- the Kantorovich inequality:
  [MeansMajorizationAndDiscreteInequalities](../MeansMajorizationAndDiscreteInequalities/README.md),
  §2.4;
- the Cameron–Martin space and translation theorem on a separable Banach space and for Brownian
  motion on continuous paths: [StochasticCalculus](../StochasticCalculus/README.md), §8.1 and
  Layer 8;
- the fourth moments of Gaussian vectors:
  [StandardDistributions](../StandardDistributions/README.md), §5.3, through its Tau Ceti lemma;
- Gaussian processes and vectors, reproducing kernel Hilbert spaces, conditional laws, total
  variation, convergence in measure and martingale convergence: Mathlib; supports, densities and
  moments of Gaussian vectors and Hilbert–Schmidt operators: Tau Ceti.

**Boundaries.** Covariance models, spectral theory and mean-square calculus belong to
SecondOrderRandomFields; kriging and likelihood with a known covariance family to
SpatialLinearPredictionAndLikelihood; the equivalence of Poisson laws to PointProcessLikelihood;
Gaussian measures on a Hilbert space, with Kakutani's and the Feldman–Hájek theorem there, to
BayesianInverseProblemsAndGaussianPriors. This roadmap owns everything that compares two
covariance models for one field: misspecification, equivalence and orthogonality of Gaussian
laws on path space, microergodicity and fixed-domain (infill) asymptotics. Increasing-domain
asymptotics of maximum likelihood belong to SpatialLinearPredictionAndLikelihood (its Layer 7).

Every result that is not listed in a layer belongs to the
[boundary list](#beyond-this-roadmap-a-roadmap-for-a-roadmap-do-not-implement).

## Exact supplier contracts

### From Mathlib

- **Probability:** `IsGaussianProcess`, `multivariateGaussian`, `gaussianReal`,
  `Measure.infinitePi`, `condDistrib`, `tvDist` with `tvDist_of_mutuallySingular`,
  `TendstoInMeasure` with `TendstoInMeasure.exists_seq_tendsto_ae`, `cov`, `Var`, mutual
  singularity `⟂ₘ` and absolute continuity `≪`, Lévy's upward theorem `tendsto_ae_condExp`.
- **Analysis:** `RKHS` and `RKHS.kernel`; `(Matrix.of K).PosSemidef`,
  `Matrix.IsHermitian.spectral_theorem`; `ContDiffOn` and `iteratedDerivWithin`; infinite sums
  and the space `ℓ²`; the `=O[ ]` and `=o[ ]` notations.

### From Tau Ceti

- `TauCeti.Probability.support_multivariateGaussian` and
  `TauCeti.Probability.mutuallySingular_multivariateGaussian_volume`
  (`TauCeti/Probability/Distributions/Gaussian/Density.lean`): the support of `N(m, S)` is the
  affine subspace `m + range S`, and a degenerate Gaussian law is singular to Lebesgue measure,
  for the direct route of 2.2.
- `TauCeti.Probability.multivariateGaussianPDFReal` (same file): the density of `N(m, S)` for
  positive definite `S`, used for the likelihood in 7.4.
- `TauCeti.Probability.integral_mul_mul_mul_multivariateGaussian`
  (`TauCeti/Probability/Distributions/Gaussian/MixedMoments.lean`): the fourth moments of a
  centred Gaussian vector, for the variance of the quadratic variation in 3.2.
- `ContinuousLinearMap.hilbertSchmidtEnergy`
  (`TauCeti/Analysis/InnerProductSpace/HilbertSchmidt/Basic.lean`): the squared Hilbert–Schmidt
  norm in a Hilbert basis, with values in `ℝ≥0∞`, for the operator form of 2.5.

### From SecondOrderRandomFields

- §1.1: second-order fields, local copy `IsSecondOrderField`.
- §1.2: existence of a Gaussian law on `T → ℝ` for every mean and positive semidefinite
  covariance, and uniqueness of the law of a Gaussian field with given mean and covariance.
- §1.3: second-order stationarity and the stationary covariance, local copies
  `IsSecondOrderStationary` and `stationaryCov`.
- §1.4: `C(0) ≥ 0`, `C(−h) = C(h)` and `|C(h)| ≤ C(0)` for a stationary covariance.
- §2.1: the spectral measure and spectral density of a stationary covariance.
- §4.1: the Matérn correlation, local copies `positiveAxisBesselK` and `maternCorrelation`, and
  the Matérn spectral measure with characteristic function `φ_{ν,θ}(‖h‖)` for `ν, θ > 0`,
  `d ≥ 1`.

### From SpatialLinearPredictionAndLikelihood

- §1.1: best affine prediction, local copies `affineMSE`, `IsBestAffinePredictor`,
  `bestAffineWeights`, `predictionError`; existence of a best affine predictor, the chosen
  predictor for square-integrable variables, and almost sure uniqueness of its error.
- §§2.1–2.2: unbiased prediction and the kriging weights, local copies `designMatrix`, `ukMSE`,
  `IsUnbiasedPredictor`, `IsBLUP` (§2.1) and `blupWeights` (§2.2); the chosen weights give a
  best linear unbiased predictor whenever an unbiased predictor exists, and two best linear
  unbiased predictors agree almost surely.
- §5.1: for `𝐘 ∼ N(𝐗β, σ²R)` with positive definite `R` and data outside the range of `𝐗`, the
  likelihood is maximized at `σ̂² = n⁻¹(y − 𝐗β̂)ᵀR⁻¹(y − 𝐗β̂)`; with no trend, `σ̂² = n⁻¹yᵀR⁻¹y` for
  `y ≠ 0`.

### From BayesianInverseProblemsAndGaussianPriors

- §1.2: Kakutani's dichotomy for products of probability measures μₙ, νₙ: if νₙ ≪ μₙ for every
  n and the series of squared Hellinger distances converges, the product of the νₙ is
  absolutely continuous with respect to that of the μₙ; if it diverges, the products are
  mutually singular. For equivalent factors the first half, applied in both directions, gives
  equivalent products.
- §1.2: two Gaussian measures on a separable Hilbert space are equivalent or mutually singular,
  and the Feldman–Hájek criterion: equal ranges of the square roots of the covariances, the
  difference of the means in that range, and a Hilbert–Schmidt condition.
- §1.3: covariances diagonal in a common basis, shifts and dilations, cited in 2.3, 2.6 and 7.1.

### From MathematicalStatisticsNonparametric

- §1.1: `hellingerAffinity`, as a local copy: for measures P, Q on a measurable space X,
  `hellingerAffinity P Q : ℝ` is
  `∫ x, √((P.rnDeriv (P + Q) x).toReal * (Q.rnDeriv (P + Q) x).toReal) ∂(P + Q)`.
- §1.1: its range `[0, 1]` for probability measures, its independence of the dominating measure,
  the squared Hellinger distance `2(1 − affinity)`, and the equal-variance Gaussian affinity
  `exp(−(a − b)²/(8v))`, for 2.3.

### From MeansMajorizationAndDiscreteInequalities

- §2.4: for a probability measure and `m ≤ f ≤ M` with `0 < m`,
  `(∫ f)(∫ f⁻¹) ≤ (M + m)²/(4Mm)`, in its finite form for 1.1.

## Beyond this roadmap

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **Further equivalence criteria:** the periodic case (Stein, §4.2, (14)–(18), pp. 118–119); the
  orthogonality of distinct laws with an analytic covariance (pp. 120–121); Yadrenko's spectral
  criterion for a misspecified mean (p. 121); the time-domain criteria (22)–(24) of Ibragimov
  and Rozanov (pp. 121–122); sufficient conditions for orthogonality when (20) fails.
- **Measurement error:** equivalence with a nugget (Stein, §4.2, Theorem 6, p. 123) and the
  corresponding prediction results (§4.3, Corollary 9, p. 132), and the consistency of the
  nugget variance (§6.2, pp. 164–165).
- **Prediction without equivalence:** Stein's Theorems 10–12 of §4.3 (pp. 132–137) in their
  general forms, the rates in Stein's §3.6 and the bound of Theorem 9 of §3.8 beyond its use in
  6.2, and the effect of misspecified smoothness `ν`.
- **Estimation beyond 7.4:** asymptotic normality of the microergodic estimate, joint estimation
  of `σ²` and `θ`, Ying's results for the exponential covariance in one dimension, tapering,
  restricted likelihood under infill sampling, and estimation of `ν`; the Gaussian covariance,
  whose parameters are all microergodic (Stein, §6.2, p. 164).
- **Infill estimation of a mean and of an invariant law** (Cressie, §5.8, pp. 350–356) and mixed
  increasing-domain and infill designs (Gaetan–Guyon, p. 149).
- **Equivalence for non-Gaussian and multivariate fields**, and Matérn models in `d ≥ 4`.

## Prior formalization

Parts of Layers 1–3 and statements of the rest are in `MSSS/Geostatistics/` of
[lean-MSSS](https://github.com/bjbraams/lean-MSSS) (commit `6826ba2`, Apache-2.0), by the author
of this roadmap:
- `MSSS/Geostatistics/Equivalence.lean` proves without `sorry` the target of 1.1 under the same
  name, the finite-dimensional criterion recorded in 2.2, the defining property of
  `gaussianFieldLaw` for positive semidefinite `K`, the definition of 3.1 and its
  non-consistency theorem under mutual absolute continuity for measurable estimators, the mean of
  3.2 for a centred Gaussian process, the `L²` limit of 3.2 for a centred process under the
  additional hypotheses `D > 0` and a bounded second derivative on `(0, 1]`, and the
  orthogonality of 3.3 under the same additional hypotheses.
- The same file states with `sorry` the dichotomy and the separation of 2.4 and the criterion of
  2.5, all three with positive semidefinite covariances and the last without the approximation
  under the second law, and 4.1, 4.2, 5.1 and 5.2 in earlier forms;
  `MSSS/Geostatistics/MaternInference.lean` states Layer 7 with `sorry`, in Zhang's inverse scale
  `α = 1/θ`.
- The matrix Kantorovich inequality and 1.2, the Hellinger affinity of 2.3, 2.6, the rates of 3.2,
  5.3 in general form, Layer 6 and the microergodicity statement of 7.1 are not there.

No open Mathlib pull request concerns the equivalence of Gaussian measures on path space or
infill asymptotics.

Related library: [Statlib](https://github.com/stat-lib/statlib) (Apache-2.0) proves, at commit
8c95743, that for probability measures the Rényi divergence of order `a > 0` of two countable
products is the sum of the divergences of the factors
(`Statlib/Divergence/Renyi/ProdCountable.lean`), and that the order `1/2` is `−2 log` of the
Hellinger affinity, infinite exactly for mutually singular measures
(`Statlib/Divergence/Hellinger/Renyi.lean`). Together they give the singular half of Kakutani's
dichotomy, which 2.3 cites from BayesianInverseProblemsAndGaussianPriors §1.2. Statlib has no
Gaussian divergences and no Gaussian measures on path space. No Statlib code is copied.

## References

The locators refer to these editions; page numbers are printed page numbers.

- N. A. C. Cressie, *Statistics for Spatial Data*, revised ed., Wiley, 1993.
- C. Gaetan and X. Guyon, *Spatial Statistics and Modeling*, Springer Series in Statistics,
  Springer, 2010.
- A. E. Gelfand, P. J. Diggle, M. Fuentes and P. Guttorp (eds.), *Handbook of Spatial
  Statistics*, Chapman & Hall/CRC, 2010; ch. 6, M. L. Stein, "Asymptotics for spatial processes",
  pp. 79–88.
- M. L. Stein, Equivalence of Gaussian measures for some nonstationary random fields, *Journal
  of Statistical Planning and Inference* (2004), doi:10.1016/S0378-3758(03)00144-7; its
  Theorem A.1 is cited for the form of 4.1 by Zhang, p. 252.
- M. L. Stein, *Interpolation of Spatial Data: Some Theory for Kriging*, Springer Series in
  Statistics, Springer, 1999.
- H. Zhang, Inconsistent estimation and asymptotically equal interpolations in model-based
  geostatistics, *Journal of the American Statistical Association* 99 (2004), 250–261.
