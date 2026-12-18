# Roadmap: Gaussian fields: suprema, continuity and excursion sets

**Summary.** This roadmap builds the sample-path theory of Gaussian random fields that spatial
statistics uses for maxima, thresholds and excursion sets:
- the canonical pseudometric of a field and its metric entropy, the covering numbers and the
  entropy integral that control everything else;
- Dudley's bound on the expected supremum and on the expected modulus of continuity, and the
  continuity criteria that follow from it: finite entropy, Hölder and logarithmic moduli of the
  increments, and a finite fractional moment of the spectral measure of a stationary field;
- the Borell–TIS inequality, which says that the supremum of an almost surely bounded centred
  Gaussian field is integrable and concentrates around its mean with the Gaussian tail of the
  largest variance, with the Landau–Shepp–Fernique integrability of `exp(α sup²)`;
- lower bounds: Sudakov's minoration in covering-number form, Talagrand's growth lemma, and
  Fernique's theorem that a centred, mean-square continuous, stationary Gaussian field on a
  compact abelian group is continuous exactly when it is bounded and exactly when its entropy
  integral is finite;
- level crossings: Bulinskaya's lemma, Rice's formula for the mean number of upcrossings, Kac's
  counting formula and the Kac–Rice formula for the mean number of solutions of `f(t) = u` in
  a compact set of `ℝⁿ`, in a general and in a Gaussian form;
- excursion sets: the expected determinant of a Gaussian random matrix as a Hermite polynomial,
  the number of components of a one-dimensional excursion set, and the mean Euler characteristic,
  as a Morse count, of the excursion set of a stationary Gaussian field over a box, in the
  general, the isotropic and the cube form, the isotropic form written in intrinsic volumes.

The material is the first two chapters and Chapter 11 of Adler–Taylor, with the continuity
criteria of Gaetan–Guyon and van Lieshout (see [References](#references)); the roadmap is a
synthesis of these sources and follows none of them in its organization. Headlines that restate
a source result cite a theorem, definition, section or equation number with its printed page;
corollaries and adaptations carry a proof route.

The nearest roadmaps are [SecondOrderRandomFields](../SecondOrderRandomFields/README.md), which
supplies stationarity, spectral measures and second spectral moments;
IntegralGeometryOfConvexBodies, which supplies the intrinsic volumes of boxes;
[GaussianIsoperimetryAndClusters](../GaussianIsoperimetryAndClusters/README.md), whose
concentration of Gaussian maxima is the median form of Borell–TIS;
[GaussianComparisonInequalities](../GaussianComparisonInequalities/README.md), whose Sudakov
minoration for finite families is lifted here to covering numbers; and
[MathematicalStatisticsAsymptotic](../MathematicalStatisticsAsymptotic/README.md), whose chaining
inequality for sub-Gaussian processes is the engine of Dudley's bound.

`Suggested.lean` states, against the pinned Mathlib and Tau Ceti, the headlines below that carry
a Lean name, each with every conclusion the README attaches to it, and the definitions those
statements need. It is not an exhaustive acceptance test: the bullets without a Lean name are
definitions, results supplied by Mathlib, Tau Ceti or other roadmaps, or facts about a single
definition, and they are targets of the same standing, stated in prose.

Suggested home: `TauCeti/Probability/RandomField/Gaussian/` for Layers 1–4 and
`TauCeti/Probability/RandomField/Excursion/` for Layers 5 and 6.

## How to read the build

Layers 1–4 are about suprema, and need no smoothness. Layer 1 replaces the parameter space by
the pseudometric space it becomes under the canonical distance of the field, and measures its
size by covering numbers. Layer 2 is the upper bound: Dudley's bound is the chaining inequality
of MathematicalStatisticsAsymptotic applied to Gaussian increments, which are sub-Gaussian with
parameter the squared canonical distance, and the continuity criteria are corollaries for
particular covariance classes. Layer 3 is concentration: Borell–TIS reduces to finitely many
coordinates, where it is the Gaussian concentration of a Lipschitz function. Layer 4 is the
matching lower bound, which needs stationarity: Sudakov's minoration and the growth lemma show
that a bounded stationary field has a finite entropy integral, so that on a compact abelian group
the upper bound of Layer 2 is sharp.

Layers 5 and 6 are about smooth fields and count points. Layer 5 counts solutions of `f(t) = u`:
a deterministic counting formula (Kac), its expectation under a density hypothesis (the
metatheorem), and the Gaussian case, where every hypothesis reduces to nondegeneracy and a modulus
of continuity. Layer 6 applies Layer 5 to the gradient of a stationary field on the faces of a
box: the Morse count of an excursion set is an alternating count of critical points, and
its mean is computed through the expected determinant of a Gaussian Hessian, which is a Hermite
polynomial.

The layers are in build order: each needs only earlier layers and the suppliers. Layers 5 and 6 use
Layer 2 through 2.1 and 2.3 and Layer 3 through 3.2, for the continuity and the moduli of continuity
of derivative fields in 5.4, and do not use Layer 4.

## Conventions

These are fixed for every target. A statement that departs from them is a different target.

- **Namespace.** The implementation is in the namespace `TauCeti`, with Mathlib's
  `ProbabilityTheory` and `MeasureTheory` opened. `Suggested.lean` states the prototypes in the
  namespace `TauCetiRoadmap.GaussianFieldsSupremaAndExcursions`.
- **Random fields.** A field on `T` is `f : T → Ω → ℝ` on one probability space `(Ω, P)`; a
  Gaussian field is one with Mathlib's `ProbabilityTheory.IsGaussianProcess`, and it is centred when
  `P[f t] = 0` for every `t`. Vector fields `ℝⁿ → ℝⁿ` take values in `EuclideanSpace ℝ (Fin n)`,
  abbreviated in `Suggested.lean` as in the Conventions of IntegralGeometryOfConvexBodies.
  Stationarity is second-order
  stationarity on an additive group (SecondOrderRandomFields §1.3), and for a Gaussian field it is
  strict stationarity.
- **Suprema over uncountable sets.** Expected suprema over an index set that need not be
  countable are suprema of expected maxima over finite subsets, written with `Finset.sup'`.
  Pathwise suprema `⨆ t, f t ω` appear only for countable or separable index sets, and only
  together with a `BddAbove` hypothesis or conclusion: Mathlib's real `⨆` is `0` on an
  unbounded family.
- **Entropy.** Covering numbers take values in `ℕ∞` (`⊤` when no finite cover exists) and use
  closed balls of the canonical pseudometric centred in `T`; `sqrtEntropy` is `⊤` exactly where
  the covering number is, so that `toNat` is never applied to `⊤`. The entropy integral and the
  diameter take values in `ℝ≥0∞`, and the entropy integral is a lower Lebesgue integral.
- **Counts.** Numbers of points are `Set.encard` in `ℕ∞`, and their means are lower integrals
  `∫⁻`, finite or not. Excursion sets over a box are measured by the Morse count
  `morseEulerCount` of 6.3, an integer built from finite critical-point counts, and not by a
  topological Euler characteristic (see the boundary list); where a
  count is infinite its `toNat` is `0`, which every theorem rules out almost surely.
- **Derivatives.** `coordDeriv i g t` is the derivative of `g` at `t` along the `i`th basis
  vector, and `derivMatrix F t` the matrix of partial derivatives of `F : ℝⁿ → ℝⁿ`; both are
  Mathlib's `fderiv` evaluated on basis vectors, `0` where `fderiv` does not exist, which the
  `ContDiff` hypotheses rule out.
- **Hermite polynomials** are Mathlib's probabilists' `Polynomial.hermite`, with
  `H₀ = 1`, `H₁ = x`, `H₂ = x² − 1`; Adler–Taylor (11.6.9), p. 288, uses the same polynomials.
  `Ψ = 1 − Φ` is the standard Gaussian tail `(gaussianReal 0 1).real (Ici x)`, written
  separately where Adler–Taylor write `H_{−1}`.
- **Junk values.** Bochner integrals are used only of integrable functions or of finite maxima
  of Gaussian variables; `Real.log 0 = 0` and `Real.rpow 0 (−1 − α) = 0` occur only at `s = t`
  in the logarithmic moduli, where both sides vanish, which is why those moduli are imposed only
  below a distance `η ≤ 1`.
- **Locators** are `(Author, number, printed page)` in the editions listed under
  [References](#references).

## Layer 1: the canonical metric and metric entropy

### 1.1 The canonical pseudometric

- `canonicalDist f P s t`: `d(s, t) = (E(f s − f t)²)^{1/2}` (Adler–Taylor, (1.3.1), p. 12).
- **The canonical pseudometric** (`canonicalDist_properties`): for a second-order field `d` is
  nonnegative, vanishes on the diagonal, is symmetric and satisfies the triangle inequality,
  and for a centred field `d(s, t)² = C(s, s) + C(t, t) − 2C(s, t)`. Route: `d(s, t)` is the
  `L²(P)` distance of `f s` and `f t`, and Mathlib's `eLpNorm_add_le` gives the triangle
  inequality.
- For a centred second-order stationary field on an additive group,
  `d(s, t)² = 2(C(0) − C(s − t))` with `C` the stationary covariance: SecondOrderRandomFields §1.5.

**Checks.**

- Brownian motion on `[0, 1]`: `C(s, t) = min(s, t)` and `d(s, t) = |s − t|^{1/2}`.
- Two independent standard normal variables: `d = √2`.
- Negative control: the covariance form needs equal means: the deterministic field `f t = t`
  on `ℝ` has `d(s, t) = |s − t|` and all covariances `0`.

### 1.2 Covering numbers and the entropy integral

- `canonicalCoveringNumber f P ε`: the least number of closed `d`-balls of radius `ε` centred in
  `T` that cover `T`, `⊤` if there is no finite cover (Adler–Taylor, Definition 1.3.2, p. 13,
  with the log-entropy `H(ε) = ln N(ε)`). `sqrtEntropy f P ε`:
  `H(ε)^{1/2}`, `⊤` where `N(ε) = ⊤`. `canonicalDiam f P`: the diameter `sup d(s, t)` in `ℝ≥0∞`
  (Adler–Taylor, (1.3.4), p. 14). `entropyIntegral f P δ`: `∫_0^δ H(ε)^{1/2} dε` in `ℝ≥0∞`.
- **Covering numbers and the entropy integral** (`canonicalCoveringNumber_properties`): `N` is
  antitone; `N(ε) = 1` for nonempty `T` and `ε ≥ diam T`; for a second-order field, a finite
  entropy integral up to `diam T / 2` forces a finite diameter and `N(ε) < ∞` for every `ε > 0`;
  and the entropy integral does not grow beyond the diameter (Adler–Taylor, p. 14, for the
  second statement). Route: if `N(ε₀) = ⊤` then `H = ∞` on `(0, ε₀)`; if `diam T = ∞` then,
  by the triangle inequality of 1.1, no single ball of radius `ε` covers `T`, so `N(ε) ≥ 2`
  for every `ε` and `H ≥ (ln 2)^{1/2}` on an infinite interval. The other three statements hold
  for every field.
- For a second-order field and `ε ≥ 0`, `canonicalCoveringNumber f P ε` is Mathlib's
  `Metric.coveringNumber` of the whole space for the pseudometric `d`, so
  `Metric.coveringNumber_le_packingNumber`,
  `Metric.packingNumber_two_mul_le_externalCoveringNumber` and
  `Metric.externalCoveringNumber_le_coveringNumber` give `D(2ε) ≤ N(ε) ≤ D(ε)` with `D`
  Mathlib's `Metric.packingNumber`; packing numbers are monotone in the set, covering numbers
  with centres in the set are not. For `ε < 0` no closed ball is nonempty, so `N(ε) = ⊤` for
  nonempty `T`, where Mathlib's covering number at `ε.toNNReal = 0` is finite for a finite `T`.

**Checks.**

- Two independent standard normal variables: `N(ε) = 2` for `ε < √2` and `1` for `ε ≥ √2`;
  `diam T = √2` and the entropy integral up to `√2/2` is `(√2/2)(ln 2)^{1/2} = 0.58871`.
- Brownian motion on `[0, 1]`: a ball of radius `ε` is an interval of length up to `2ε²`, so
  `N(ε) = ⌈1/(2ε²)⌉` for `ε < 1/√2`, and `∫_0^{1/2} H^{1/2} = 0.794` (numerically).
- Negative control: independent standard normal variables indexed by `ℕ` have `d(s, t) = √2`
  for `s ≠ t`, so `N(ε) = ⊤` for `ε < √2`, `sqrtEntropy = ⊤` there, and the entropy integral is
  `⊤`; a convention with `toNat ⊤ = 0` would give `0` instead.
- Negative control: the third statement needs a second-order field. On `Ω = (0, 1)` with
  Lebesgue measure, `T = Option ℝ`, `f none ω = ω^{−1/2}` and `f (some x) ω = x`, the square
  `(f none − f (some x))²` is not integrable, so its Bochner integral is `0` and
  `d(none, some x) = 0`, while `d(some x, some y) = |x − y|`. The centre `none` gives
  `N(ε) = 1` for every `ε ≥ 0` and entropy integral `0`, but `diam T = ∞`.

### Dependencies

Mathlib's `IsGaussianProcess`, `cov[·, ·; ·]`, `MeasureTheory.eLpNorm_add_le`,
`Metric.coveringNumber`, `Metric.packingNumber` and the comparisons above;
SecondOrderRandomFields §§1.1, 1.3, 1.5.

## Layer 2: Dudley's bound and sample continuity

### 2.1 Dudley's bound

- **Dudley's entropy bound** (`dudley_entropy_bound`): there is a universal `K > 0` such that
  for every centred Gaussian field and every finite nonempty `F ⊆ T`,
  `E max_F f ≤ K ∫_0^{diam(T)/2} H(ε)^{1/2} dε`, and for every `δ > 0` and every finite nonempty
  set of pairs at canonical distance at most `δ`, `E max |f t − f s| ≤ K ∫_0^δ H(ε)^{1/2} dε`
  (Adler–Taylor, Theorem 1.3.3, (1.3.5), p. 14, and Corollary 1.3.4, (1.3.8), p. 14, for
  `d`-compact `T` and with the modulus `ω_{f,d}(δ)` of (1.3.6), p. 14). Adaptation: suprema over
  finite subsets, so that no separability or compactness is assumed; the bounds are vacuous when
  the integral is infinite. Route: increments `f s − f t` are centred Gaussian with variance
  `d(s, t)²`, so they have a sub-Gaussian moment generating function with parameter `d(s, t)²`
  (Mathlib's `mgf_gaussianReal`, giving `HasSubgaussianMGF`). On a finite `F` with the induced
  pseudometric, the chaining inequality of MathematicalStatisticsAsymptotic §3.3 gives
  `E max_{d(s,t) ≤ δ} |f t − f s| ≤ K₀ ∫_0^δ (ln D_F(ε))^{1/2} dε`, and
  `D_F(ε) ≤ D_T(ε) ≤ N(ε/2)` (1.2) turns it into `2K₀ ∫_0^{δ/2} H^{1/2}`. For the supremum,
  `E max_F f = E max_F (f − f t₀)` for any `t₀ ∈ F` by centring, and take `δ = diam T`.

**Checks.**

- Two independent standard normal variables: `E max = 1/√π = 0.56419` and the integral is
  `0.58871` (1.2), so the universal constant satisfies `K ≥ 0.95836`.
- Brownian motion on `[0, 1]`: `E sup = (2/π)^{1/2} = 0.79788` against the integral `0.794`, so
  `K ≥ 1.005` approximately.
- Negative control: centring is needed: `f t = 1` for all `t` has `d = 0`, entropy integral `0`
  and `E max = 1`.

### 2.2 Continuity from finite entropy

- **Continuity from finite entropy** (`exists_continuous_modification_of_entropyIntegral`): a
  Gaussian field with finite entropy integral has a modification whose paths are bounded
  and uniformly continuous for `d` (Adler–Taylor, Theorem 1.3.5, (1.3.9), p. 15, for a centred
  field, a `d`-compact `T` and a separable version). Adaptation: the mean is split off. Write
  `f = m + g` with `m t = E f t` and `g` centred Gaussian; then `d_f² = d_g² + (m s − m t)²`, so
  `g` has smaller covering numbers and diameter, the diameter of `d_f` is finite (1.2), and `m`
  is `1`-Lipschitz for `d_f`, hence bounded; the modification is `m` plus that of `g`, which is
  uniformly continuous for `d_g` and so for `d_f ≥ d_g`. Route for a centred field: `T` is
  totally bounded for `d` (1.2), so it has a countable `d`-dense subset `S`; on `S`, 2.1 and
  monotone convergence give `E sup_{d(s,t) ≤ δ, s,t ∈ S} |f t − f s| ≤ K J(δ) → 0`, so almost
  every path is uniformly continuous on `S`, and bounded since `S` is covered by finitely many
  `δ`-balls; extend each such path uniformly continuously to `T` and set the others to `0`. The
  extension equals `f t` almost surely because `f` is continuous in `L²` for `d`.

**Checks.**

- Brownian motion on `[0, 1]` has finite entropy integral (1.2), and the theorem gives the
  continuous version.
- Negative control: the independent family of 1.2 has infinite entropy integral, and its paths
  on `ℕ` are almost surely unbounded, so it has no bounded modification.
- Negative control: the deterministic field `f t = t` on `ℕ`, whose only modification is itself
  and unbounded, has `d(s, t) = |s − t|`, so `N(ε) = ⊤` for `ε < 1` and the entropy integral is
  `⊤`: the theorem does not apply. A distance built from the covariance alone would give `d = 0`
  and entropy integral `0` for this field, and the conclusion would fail.

### 2.3 Hölder, logarithmic and spectral criteria

- **Hölder continuity** (`exists_holder_modification`): a centred Gaussian field on `ℝ^N` with
  `d(s, t) ≤ C ‖s − t‖^α`, `α > 0`, has a modification whose paths are `γ`-Hölder on every ball for
  every `γ < α`. Route: Gaussian moments give
  `E|f s − f t|^p = c_p d(s, t)^p ≤ c_p C^p ‖s − t‖^{αp}` with `c_p = 2^{p/2} Γ((p + 1)/2)/√π`; the
  Kolmogorov–Chentsov theorem of StochasticCalculus §1.1, with `N(ε) ≤ C' ε^{−N}` on balls, gives
  every exponent `γ < (αp − N)/p`, which tends to `α` as `p → ∞`; a countable intersection over
  rational `γ` and radii gives one modification. For `α > 1` the field is constant in `L²` and the
  constant path `f 0` is a modification.
- **The logarithmic modulus criterion** (`exists_continuous_modification_of_logModulus`): a centred
  Gaussian field on a compact `T ⊆ ℝ^N` with `E|f s − f t|² ≤ C |ln ‖s − t‖|^{−1−α}` for
  `‖s − t‖ < η`, where `C > 0`, `α > 0` and `0 < η ≤ 1`, has a modification with continuous paths on
  `T` (Adler–Taylor, Theorem 1.4.1, (1.4.4), pp. 20–21; Gaetan–Guyon, §1.4, p. 16). The bound
  `η ≤ 1` keeps the logarithm negative; at distance `1`, `|ln 1|^{−1−α}` would be Mathlib's
  `0 ^ (−1 − α) = 0`. Route: the hypothesis gives `d(s, t) ≤ C^{1/2} |ln ‖s − t‖|^{−(1+α)/2}`, so a
  `d`-ball of radius `ε` contains a Euclidean ball of radius `exp(−(C/ε²)^{1/(1+α)})`; hence
  `H(ε) ≤ c + N (C/ε²)^{1/(1+α)}` and `H^{1/2} ≤ c' + c'' ε^{−1/(1+α)}`, which is integrable at `0`,
  and 2.2 applies.
- **The spectral criterion** (`exists_holder_modification_of_spectralMoment`): a centred
  second-order stationary Gaussian field on `ℝ^d` whose spectral measure `F`
  (its characteristic function is the stationary covariance, SecondOrderRandomFields §2.1) has
  `∫ ‖ω‖^ε dF < ∞` for some `ε ∈ (0, 2]` has a modification that is `γ`-Hölder on every ball for
  every `γ < ε/2` (van Lieshout, p. 19, for `ε ∈ (0, 1)` and a continuous version). Route:
  `d(0, h)² = 2 ∫ (1 − cos⟪h, ω⟫) dF(ω)` and `1 − cos x ≤ 2|x|^ε` for `ε ∈ (0, 2]` give
  `d(0, h)² ≤ 4 ‖h‖^ε ∫ ‖ω‖^ε dF`; apply the Hölder criterion with `α = ε/2`.

**Checks.**

- Brownian motion: `d(s, t) = |s − t|^{1/2}`, so every `γ < 1/2`; by Lévy's modulus `γ = 1/2`
  fails, so the strict inequality `γ < α` cannot be dropped.
- The stationary Ornstein–Uhlenbeck covariance `e^{−|h|}` has Cauchy spectral density
  `1/(π(1 + ω²))`, with `∫ |ω|^ε dF < ∞` exactly for `ε < 1`; the spectral criterion gives every
  `γ < 1/2`, the Hölder exponents of the Ornstein–Uhlenbeck process.
- `1 − cos x ≤ 2|x|^ε` holds on `[−50, 50]` for `ε = 0.1, 0.5, 1, 2` (numerically); negative
  control: for `ε = 3` it fails at `x = 0.1`, where `1 − cos x = 0.0049958 > 0.002`, which is
  why `ε ≤ 2`.

### Dependencies

1.1, 1.2; MathematicalStatisticsAsymptotic §3.3 (chaining); StochasticCalculus §1.1
(Kolmogorov–Chentsov on metric parameter spaces); SecondOrderRandomFields §§1.3, 2.1; Mathlib's
`mgf_gaussianReal`, `HasSubgaussianMGF`, `HolderOnWith`, `charFun`.

## Layer 3: the Borell–TIS inequality

### 3.1 Gaussian vectors

- **Borell–TIS for Gaussian vectors** (`borell_tis_finite`): for a centred Gaussian vector with
  positive semidefinite covariance `S` and `u > 0`,
  `P(max_i X_i − E max_i X_i > u) ≤ exp(−u²/(2 max_i S_ii))` (Adler–Taylor, Lemma 2.1.6,
  (2.1.14), p. 55, for `σ`-Lipschitz functions of a standard vector, and the proof of
  Theorem 2.1.1 on p. 56). Route: `X = K Z` with `K = S^{1/2}` and `Z` standard, and
  `z ↦ max_i (K z)_i` is `σ`-Lipschitz with `σ² = max_i S_ii`, the rows of `K` having norm
  `S_ii^{1/2}`; Herbst's argument of RandomMatrices §2.2 (Gaussian logarithmic Sobolev inequality
  with constant `1`) gives `E exp(λ(F − EF)) ≤ exp(λ²σ²/2)` for this `F`, and Chernoff's bound at
  `λ = u/σ²` gives the tail. When `max_i S_ii = 0` the covariance is `0`, the maximum is `0`
  surely and the bound, which Lean's `x / 0 = 0` makes `exp 0 = 1`, holds trivially.

**Checks.**

- Two independent standard normal variables: `E max = 1/√π`, and
  `P(max − E max > u) = 1 − Φ(1/√π + u)²` is `0.26662, 0.11431, 0.01031` at `u = 0.5, 1, 2`,
  against the bounds `0.88250, 0.60653, 0.13534`.
- Negative control: the centring at the mean is needed: for `100` independent standard normal
  variables, `P(max > 1) = 1 − Φ(1)^{100} = 1 − 3.1 · 10⁻⁸`, far above `e^{−1/2} = 0.60653`.

### 3.2 Countable index sets

- **The Borell–TIS inequality** (`borell_tis`): for a centred Gaussian field on a countable
  nonempty `T` that is almost surely bounded above, `‖f‖ = sup_T f` is integrable, the
  variances are bounded, `P(‖f‖ − E‖f‖ > u) ≤ exp(−u²/(2σ_T²))` for `u > 0` with
  `σ_T² = sup_T E f(t)²`, and for every `m` with `P(‖f‖ ≤ m) ≥ 1/2` and every `r ≥ 0`,
  `P(‖f‖ > m + σ_T r) ≤ 1 − Φ(r)` (Adler–Taylor, Theorem 2.1.1, (2.1.5), p. 50, for the first
  three conclusions; the median form is GaussianIsoperimetryAndClusters §8.5 lifted). Route:
  for finite `F ⊆ T` increasing to `T`, the median form for `max_F` follows from
  GaussianIsoperimetryAndClusters §8.5, since `max_F f ≤ ‖f‖` gives
  `P(max_F f ≤ m) ≥ P(‖f‖ ≤ m) ≥ 1/2`, and `σ_F ≤ σ_T`; the events `{max_F f > m + σ_T r}`
  increase to `{‖f‖ > m + σ_T r}` as `F ↑ T`. Bounded variances: `‖f‖` is almost surely finite,
  so some `m'` has `P(‖f‖ ≤ m') ≥ 3/4`; then `P(f t ≤ m') ≥ 3/4` for every `t`, that is
  `Φ(m'/σ_t) ≥ 3/4`, and `σ_t ≤ m'/Φ⁻¹(3/4)`. Integrability: the median tail bounds the positive
  part of `‖f‖`, and `‖f‖ ≥ f t₀` bounds the negative part. The mean form follows from 3.1 for
  `max_F f` and monotone convergence of `E max_F f` to `E‖f‖`.

**Checks.**

- Two independent standard normal variables: the median of the maximum is
  `Φ⁻¹(2^{−1/2}) = 0.54495`, and `P(max > m + r) = 0.11861, 0.01090` at `r = 1, 2`, against
  `1 − Φ(r) = 0.15866, 0.02275`.
- One variable with variance `σ² > 0`: `P(X ≤ m) ≥ 1/2` exactly for `m ≥ 0`, and at `m = 0` the
  median form is an equality.
- Negative control: without the hypothesis `BddAbove`, Mathlib's `⨆` over independent standard
  normal variables indexed by `ℕ` is `0`, and the conclusions say nothing about the field; the
  hypothesis is what gives them meaning.

### 3.3 Continuous fields and exponential integrability

- **Borell–TIS for continuous fields** (`borell_tis_of_continuous`): on a separable
  topological space, a centred Gaussian field with continuous paths that is almost surely
    bounded above has an integrable supremum, bounded variances and the tail bound of 3.2
  (Adler–Taylor, Theorem 2.1.1, p. 50, whose proof on p. 56 uses separability). Route: by
  continuity of the paths the supremum over `T` equals that over a countable dense set `D`, and 3.2
  applies on `D`. The variances are bounded on all of `T` by the argument of 3.2: continuity gives
  `f t ω ≤ sup_D f(·, ω)` for every `t` and `ω`, so `P(f t ≤ m') ≥ 3/4` for the `m'` chosen on `D`;
  this needs no sequence in `D` converging to `t`, so `T` need not be first countable.
- **Exponential square integrability** (`integrable_exp_sq_iSup_abs`): for a centred Gaussian
  field on a countable set with `sup_T |f|` almost surely finite, `E exp(α sup_T |f|²) < ∞` for
  some `α > 0` (Adler–Taylor, Theorem 2.1.2, (2.1.7), p. 51, for `sup_T f`). Route: `−f` has
  the law of `f`, so `sup |f| = max(sup f, sup(−f))` has the tail of 3.2 twice; any
  `α < 1/(2σ_T²)` works. Mathlib's `ProbabilityTheory.IsGaussian.exists_integrable_exp_sq` is
  the same statement for Gaussian measures on separable Banach spaces.

**Checks.**

- One standard normal `X`: `E exp(α X²) < ∞` exactly for `α < 1/2`, so `α` cannot be arbitrary.
- The Ornstein–Uhlenbeck process on the rationals of `[0, 1]` has continuous paths, so
  `sup |f| < ∞` almost surely and the theorem applies.

### Dependencies

Layer 1; RandomMatrices §2.2 (Herbst's argument); GaussianIsoperimetryAndClusters §8.5 (maxima
of Gaussian vectors); Mathlib's `ProbabilityTheory.multivariateGaussian`,
`ProbabilityTheory.IsGaussian.exists_integrable_exp_sq`.

## Layer 4: lower bounds and Fernique's theorem

### 4.1 Sudakov's minoration in covering form

- **Sudakov's minoration** (`sudakov_minoration_coveringNumber`): there is a universal `c > 0`
  with `c ε H(ε)^{1/2} ≤ sup_F E max_F f` for every centred Gaussian field and every `ε > 0`,
  the supremum over finite nonempty `F ⊆ T`; in particular `N(ε) = ⊤` forces the right side to
  be `⊤`. Route: a maximal `ε`-separated subset of `T` has at least `N(ε)` points (Mathlib's
  `Metric.coveringNumber_le_packingNumber`), and the Sudakov minoration for finite families of
  GaussianComparisonInequalities §4.1, applied to `n` of its points, gives
  `c ε (ln n)^{1/2} ≤ E max`; let `n` run to `N(ε)`.

**Checks.**

- `n` independent standard normal variables: `N(ε) = n` for `ε < √2`, and
  `E max ~ (2 ln n)^{1/2}`, of the order of `ε (ln n)^{1/2}`.
- `T` empty: `N(ε) = 0`, `sqrtEntropy = 0` (since `ln 0 = 0` in Mathlib) and the supremum over
  the empty family is `0`, so the statement holds trivially.

### 4.2 The growth lemma

- **The growth lemma** (`integral_sup'_biUnion_ge`): there are universal `c, C > 0` such that if
  `t₁, …, t_M` are at canonical distance at least `a` from each other and each `H_i` is a finite
  nonempty set within `a/C` of `t_i`, then
  `E max_{⋃ H_i} f ≥ c a (ln M)^{1/2} + min_i E max_{H_i} f`. Route (Talagrand's argument; an
  adaptation with constants of its own): for `M = 1` both sides are `E max_{H_1} f`, since
  `ln 1 = 0`. For `M ≥ 2` let `Z_i = max_{s ∈ H_i} (f s − f t_i)`, so that `E Z_i = E max_{H_i} f`
  by centring and
  `max_{⋃ H_i} f = max_i (f t_i + Z_i) ≥ max_i f t_i + min_i E Z_i − max_i |Z_i − E Z_i|`. Writing
  the finitely many values of `f` as a linear image of a standard Gaussian vector, `Z_i` is
  `max_{s ∈ H_i} d(s, t_i)`-Lipschitz, hence `a/C`-Lipschitz, so Herbst's argument (RandomMatrices
  §2.2) makes each of the `2M` variables `±(Z_i − E Z_i)` sub-Gaussian with parameter `(a/C)²`, and
  the finite sub-Gaussian maximum of MathematicalStatisticsAsymptotic §3.3 gives
  `E max_i |Z_i − E Z_i| ≤ (a/C)(2 ln 2M)^{1/2} ≤ (2a/C)(ln M)^{1/2}`. Sudakov's minoration for
  finite families (GaussianComparisonInequalities §4.1, for the law of `(f t_i)_i`) gives
  `E max_i f t_i ≥ c₀ a (ln M)^{1/2}`; so `c = c₀/2` and `C = 4/c₀` work.

**Checks.**

- `M = 1`: the statement is `E max_{H_1} f ≥ E max_{H_1} f`.
- `H_i = {t_i}`: it is Sudakov's minoration for the `a`-separated points.
- Negative control: the radius condition is needed: `H_i = {s}` for one point `s` and every `i`
  makes both expected maxima `0`, while `c a (ln M)^{1/2} > 0` for `M ≥ 2`.

### 4.3 Fernique's theorem

- **Fernique's theorem** (`fernique_stationary_tfae`): for a centred, mean-square continuous,
  second-order stationary Gaussian field on a compact abelian group, the existence of a
  modification with continuous paths, the existence of a modification with bounded paths, and
  the finiteness of the entropy integral are equivalent (Adler–Taylor, Theorem 1.5.4, p. 47,
  for a compact group, with Theorem 1.5.3, p. 45, for compact abelian groups; the proof on
  p. 47 uses Theorem 1.5.3, so abelian is assumed here). Route: finite entropy gives continuity
  by 2.2, and continuity gives boundedness by compactness, the topology of `d` being coarser
  than that of the group by mean-square continuity. For boundedness ⇒ finite entropy (the route
  of the growth lemma, in place of the majorizing measures of the source): a bounded
  modification makes `S = sup_F E max_F f` finite, since finite sets `F_k` with
  `E max_{F_k} f ≥ k` would make the supremum over the countable set `⋃ F_k` non-integrable,
  against 3.2. The pseudometric `d` is translation invariant, so `ψ(r)`, the supremum of
  `E max_F f` over finite `F` in a closed `d`-ball of radius `r`, and the number `M_n` of points
  of a maximal `r_{n+1}`-separated subset of a ball of radius `r_n` do not depend on the centre;
  with `r_n = D (2C)^{−n}`, `D` the finite diameter and `C` of 4.2, `N(r_{n+1}) ≤ N(r_n) M_n`.
  The growth lemma in a ball of radius `r_n`, with `a = r_{n+1}` and `H_i` in the balls of
  radius `r_{n+1}/C = 2r_{n+2}`, gives `ψ(2r_n) ≥ c r_{n+1} (ln M_n)^{1/2} + ψ(2r_{n+2})`;
  summing along even and odd `n` gives
  `∑_n r_{n+1} (ln M_n)^{1/2} ≤ 2S/c`, and `(x + y)^{1/2} ≤ x^{1/2} + y^{1/2}` turns this into a
  bound on `∑_n r_n H(r_n)^{1/2}`, which dominates the entropy integral up to a constant.

**Checks.**

- A finite cyclic group with the discrete topology: every field is continuous and bounded and
  `N(ε)` is finite, so the three conditions hold together.
- The random Fourier series `∑_k k^{−1}(ξ_k cos 2πkt + η_k sin 2πkt)` on `ℝ/ℤ` has
    `C(0) − C(h) = ∑ k^{−2}(1 − cos 2πkh) = O(h)`, hence finite entropy and continuous
  paths.
- Negative control: stationarity is needed for boundedness to give continuity. On `ℝ/ℤ` let `φ_n`,
  `n ≥ 2`, be continuous bumps of height `1` with disjoint supports near `2^{−n}`, and
  `f = ∑_n (ln n)^{−1/2} ξ_n φ_n` with `ξ_n` independent standard normal. The field is centred,
  Gaussian and mean-square continuous (its variance near `0` is at most `1/ln n`), and bounded,
  since `|ξ_n| ≤ 2 (ln n)^{1/2}` for all large `n` by Borel–Cantelli (`∑ n^{−2} < ∞`). It has no
  continuous modification: almost surely `f(0) = 0` while `limsup_n f(2^{−n}) = 2^{1/2}`.

### Dependencies

Layers 1–3; GaussianComparisonInequalities §4.1 (Sudakov's minoration for finite families);
RandomMatrices §2.2; MathematicalStatisticsAsymptotic §3.3; SecondOrderRandomFields §§1.3, 1.5;
Mathlib's `Metric.coveringNumber_le_packingNumber`.

## Layer 5: level crossings and the Kac–Rice formula

### 5.1 Upcrossings and Bulinskaya's lemma

- `upcrossings g u T`: the points `t ∈ [0, T]` with `g t = u`, `g < u` just before and `g > u`
  just after `t` (Adler–Taylor, §11.1, p. 263, where the definition asks `f'(t) > 0`;
  the two agree for the regular paths of 5.2).
- **Bulinskaya's lemma** (`measure_exists_eq_and_deriv_eq_zero`): a process with `C¹` paths
  whose one-dimensional laws have densities bounded by `M < ∞` almost surely has no `t ∈ [a, b]`
    with `f t = u` and `f'(t) = 0`. The related source result is Adler–Taylor, Lemma 11.2.10,
  p. 277 (with roots in Bulinskaya), which applied to `h = (f, f')` gives a variant under a
  bounded joint density of `(f t, f'(t))`; the form here needs only the densities of `f t`. Route:
  on the event that the modulus of
  continuity of `f'` on `[a, b]` at scale `h` is at most `η`, such a `t` in a cell of a grid of
  mesh `h` forces `|f(t_k) − u| ≤ η h` at the grid point `t_k`; the probability of that is at most
  `2Mηh` per cell, `2Mη(b − a)` in total; let `h → 0` and then `η → 0`.

**Checks.**

- `upcrossings`: `g(t) = u + t − 1` on `[0, 2]` has the single upcrossing `1`; so has
  `g(t) = u + (t − 1)³`, whose derivative vanishes there, a case that the source's `f'(t) > 0`
  excludes.
- `upcrossings`, negative control: the tangency `g(t) = u − (t − 1)²` has the level point `1`,
  which is not an upcrossing, since `g < u` on both sides; a definition by `g t = u` alone counts
  it.
- `f(t) = ξ + t` with `ξ` standard normal: `f' = 1`, and the event is empty.
- Negative control: `f(t) = ξ t²` has `f(0) = 0` and `f'(0) = 0` surely, so at `u = 0` the
  event has probability `1`; the law of `f(0)` is `δ_0`, without a bounded density.

### 5.2 Rice's formula

- **Rice's formula** (`rice_formula`): for a centred stationary Gaussian process on `ℝ` with
  unit variance, `C¹` paths and `λ₂ = Var f'(0)`, the expected number of upcrossings of `u` in
  `[0, T]` is `T λ₂^{1/2} e^{−u²/2}/(2π)`, and the expected number of points of `[0, T]` at
  level `u` is twice that (Adler–Taylor, (11.1.4), p. 265, from (11.1.2)–(11.1.3), pp. 264–265).
  The pathwise derivative `f'(0)` is the almost sure limit of difference quotients, hence equal
  almost surely to the mean-square derivative of SecondOrderRandomFields §2.3, and `λ₂` is the
  second spectral moment `−C''(0)` there. Route (the Cramér–Leadbetter grid count):
  `(f(0), f(h))` is centred Gaussian with correlation `C(h) = 1 − λ₂h²/2 + o(h²)`, so
  `h⁻¹ P(f(0) < u < f(h)) → λ₂^{1/2} e^{−u²/2}/(2π)`. Almost surely no dyadic point is at level
  `u` and, by Bulinskaya (5.1, the density of `f t` being at most `(2π)^{−1/2}`), no level point
  has `f' = 0`; then the number of dyadic intervals of length `2^{−m}` in `[0, T]` with
  `f(left) < u < f(right)` increases with `m` to the number of upcrossings, and monotone
  convergence gives the first formula. Downcrossings have the same mean by `f ↦ −f`, and almost
  surely every level point is an upcrossing or a downcrossing, which gives the second.

**Checks.**

- The random cosine `f(t) = ξ cos t + η sin t` (`λ₂ = 1`) has one upcrossing per period exactly
    when `(ξ² + η²)^{1/2} > |u|`, so on `[0, 2π)` the mean is `P(ξ² + η² > u²) = e^{−u²/2}`, the
  formula's value, `0.6065, 0.8825, 0.3247` at `u = −1, 0.5, 1.5`.
- Negative control: the factor is `1/(2π)` for upcrossings and `1/π` for level points; a formula
  with `1/π` for upcrossings is off by `2` on the random cosine.

### 5.3 Kac's counting formula and the metatheorem

- `derivMatrix F t`: the matrix `(∂_j F_i(t))_{ij}` of `F : ℝⁿ → ℝⁿ`.
- **Kac's counting formula** (`integral_bump_eq_ncard_levelSet`): for `C¹` `F : ℝⁿ → ℝⁿ`, a
  continuous mark `g`, compact `T` and open `B`, if every solution of `F t = u` in `T` is an
  interior point with mark off `∂B` and nonsingular `DF(t)`, the solutions are finitely many
  and, for all small `ε > 0`, their number with mark in `B` equals
  `∫_T δ_ε(F t − u) 1_B(g t) |det DF(t)| dt`, `δ_ε` the normalized indicator of the ball
  `B(0, ε)` (Adler–Taylor, Theorem 11.2.3, (11.2.9), p. 269, with the limit `ε → 0`; the source
  assumes `T` closed, and compactness is needed for finiteness). Route: the inverse function
  theorem around each solution and the change of variables formula.
- **The Kac–Rice upper bound** (`lintegral_encard_levelSet_le`): for a random `C¹` map `F` with a
  continuous mark field `g` and an open set `B` of marks, if almost surely every solution of
  `F t = u` in the compact `T` is interior with nonsingular derivative and mark off `∂B`, if `q t`
  is the kernel with `E[φ(F t) |det DF(t)| 1_B(g t)] = ∫ φ(v) q t v dv` for measurable `φ ≥ 0`, and
  if `v ↦ ∫_T q t v dt` is continuous at `u`, then the mean count with marks in `B` is at most
  `∫_T q t u dt` (Adler–Taylor, Theorem 11.2.6, (11.2.13), p. 271, under conditions (b)–(g) of
  Theorem 11.2.1, which the kernel and continuity hypotheses replace). Route (the source's proof,
  p. 272): by Kac's formula the count equals `N^ε = ∫_T δ_ε(F t − u) 1_B(g t) |det DF(t)| dt` for
  all small `ε`, almost surely; Fatou's lemma gives `E N_u ≤ liminf E N^ε`, and the kernel with
  Tonelli gives `E N^ε = |B(u, ε)|⁻¹ ∫_{B(u,ε)} ∫_T q t v dt dv`, which tends to `∫_T q t u dt` by
  continuity. No majorant is needed.
- **The Kac–Rice metatheorem** (`lintegral_encard_levelSet`): under the same hypotheses, if
  moreover the counts at levels near `u` have an integrable majorant, the mean count with marks in
  `B` is `∫_T q t u dt`. In terms of densities `q t v` is
  `p_t(v) E[|det DF(t)| 1_B(g t) | F t = v]`, the integrand of (11.2.4) (Adler–Taylor, Theorem
  11.2.1, (11.2.3)–(11.2.4), p. 267, under the conditions (a)–(g) there, which are replaced here by
  the domination and continuity hypotheses). The majorant is the consumer's to supply: on an
  interval in one dimension, Rolle's theorem gives `N_v ≤ 1 + #{t : F'(t) = 0}` for every `v`, so a
  finite mean number of critical points supplies it. The Gaussian form 5.4 does not use this
  theorem: it pairs the upper bound with the source's lower bound, which needs no majorant. Route:
  Tau Ceti's weighted area formula `LipschitzWith.lintegral_normDet_fderiv_mul_eq_lintegral_tsum`,
  applied to `χ F` with `χ` a smooth compactly supported function equal to `1` near `T` (a globally
  Lipschitz map equal to `F` near `T`; on `ℝⁿ` the determinant norm of the derivative is `|det DF|`
  and the `n`-dimensional Hausdorff measure is Lebesgue measure), with weight
  `1_B(g) 1_{B(u,ε)}(F)`, gives `∫_{B(u,ε)} N_v dv = ∫_T 1_{B(u,ε)}(F t) |det DF(t)| 1_B(g t) dt`
  pathwise; take expectations with Tonelli and the kernel, divide by `|B(u, ε)|` and let `ε → 0`. On
  the right, continuity of `v ↦ ∫_T q t v`; on the left, `N_v → N_u` almost surely, because the
  solutions are isolated and stable (inverse function theorem, openness of `B` and the frontier
  condition), and dominated convergence with the majorant.

**Checks.**

- `F(t) = t² − 1` on `T = [−2, 2]`, `u = 0`: for every `ε ∈ (0, 1]` the integral is exactly `2`,
  the number of solutions `±1` (each contributes `((1 + ε) − (1 − ε))/(2ε) = 1`).
- Negative control: on `T = [−1, 2]` the solution `−1` is on the boundary and the integral is
  `3/2` for every `ε ∈ (0, 1]`, not `2`; the interior hypothesis is needed.
- `F(t) = t + ξ` on `T = [0, 1]` with `ξ` uniform on `[−1, 1]`, `u = 0`, no marks:
  `q t v = 1_{|v − t| ≤ 1}/2`, so `∫_T q t 0 dt = 1/2 = P(−ξ ∈ [0, 1])`, the mean count; the
  count is at most `1`, so `M = 1` is a majorant and the upper bound is attained.
- For a one-dimensional unit-variance stationary Gaussian process,
  `q t v = φ(v) E|f'(0)| = φ(v)(2λ₂/π)^{1/2}`, and the upper bound is the level count of 5.2.
  The metatheorem returns it with the Rolle majorant when the fourth spectral moment `λ₄` is
  finite, since the mean number of critical points in `[0, T]` is `T (λ₄/λ₂)^{1/2}/π`. For
  `λ₄ = ∞` that mean is infinite, no majorant is at hand, and the equality comes from 5.4.
- `derivMatrix`: for `F(t) = (t₁², t₁t₂)` at `t = (1, 2)` the entries are `∂_j F_i`, row `i` and
  column `j`: `[[2, 0], [2, 1]]`, with determinant `2`.
- `derivMatrix`, negative control: the transposed convention `∂_i F_j` gives `[[2, 2], [0, 1]]`,
  whose entry `(1, 2)` is `2`, not `0`.
- `derivMatrix` is `0` where `F` is not differentiable, by Mathlib's `fderiv`: `F(t) = |t|` on
  `ℝ¹` gives `0` at `0`, which the `C¹` hypotheses rule out.

### 5.4 The Gaussian Kac–Rice formula

- **The Gaussian Kac–Rice formula** (`lintegral_encard_levelSet_gaussian`): let `f` on `ℝⁿ` be
  valued in `ℝⁿ` with `C¹` paths, with derivative matrix `Df(t) = Φ(Y t)` for an injective linear
  `Φ : ℝ^D → ℝ^{n×n}` and a field `Y` valued in `ℝ^D`, and let the mark `g` be valued in `ℝ^K`
  with continuous paths. Suppose that `(f, Y, g)` is a centred Gaussian field with a
  nondegenerate joint law of `(f t, Y t, g t)` for `t ∈ T`, and with `E|Y_d(s) − Y_d(t)|²` and
  `E|g_k(s) − g_k(t)|²` at most `C |ln ‖s − t‖|^{−1−α}` below a distance `η ≤ 1`, where `C > 0`
  and `α > 0`. Let `T` be compact with `H^{n−1}(∂T) < ∞` and `B ⊆ ℝ^D × ℝ^K` open with
  `dim_H ∂B ≤ D + K − 1`. With `p_t` the continuous density of `f t` and `R t` the regression of
  `(Y t, g t)` on `f t`, the mean number of `t ∈ T` with `f t = u` and `(Y t, g t) ∈ B` is
  `∫_T p_t(u) E[|det Φ(A)| 1_B(A, y)] dt`, where `(A, y) = (Y t, g t) − R t (f t − u)` has the
  conditional law of `(Y t, g t)` given `f t = u` (Adler–Taylor, Corollary 11.2.2, p. 269, with
  (11.2.5), p. 268, and the setting of §11.2, p. 266). `Φ` the identity with `D = n²` is the
  general case. For a gradient field the derivative matrix is a Hessian, and the covariance of
  all `n²` entries is singular when `n ≥ 2`; there `Y` is the entries on and above the diagonal
  and `Φ` fills the symmetric matrix, `D = n(n + 1)/2`, as in Adler–Taylor's `D = N(N + 1)/2 + K`
  in (11.2.3) and footnote 6, p. 267. Route. Regularity: almost surely no solution lies on `∂T`
  or has `(Y t, g t) ∈ ∂B`, by a Bulinskaya-type covering argument using the finite Hausdorff
  measures and the bounded conditional densities, in the manner of Adler–Taylor's Lemma 11.2.10,
  p. 277, and no solution has `det Df = 0` (Lemma 11.2.11, p. 278). Kernel: by Gaussian regression
  `q t v = p_t(v) E[|det Φ(A_v)| 1_B(A_v, y_v)]`, continuous in `v` by dominated convergence,
  since the conditional law is a nondegenerate Gaussian law shifted continuously in `v`, under
  which `∂B` is null. The upper bound of 5.3 then gives `≤`, with no majorant. The lower bound is
  Adler–Taylor's Theorem 11.2.7, pp. 272–275: the number of dyadic cubes of side `2^{−m}` inside
  `T` that contain a solution increases with `m` to the count, so monotone convergence needs no
  majorant (11.2.15), and in each cube the linearization at the centre gives the probability of a
  solution up to `o(2^{−mn})`, provided the moduli of continuity `ω(η)` of `f`, `Y` and `g` on `T`
  satisfy `P{ω(η) > ε} = o(ηⁿ)` for every `ε > 0` ((11.2.14), p. 272). That follows from the
  logarithmic modulus as on p. 268, (11.2.6)–(11.2.7): for `h` a coordinate of `Y` or `g`, apply
  Borell–TIS (3.2) to `± (h(t) − h(s))` over the pairs at distance at most `η` in a countable dense
  subset of `T`; the variance is at most `C |ln η|^{−1−α}`, and the mean tends to `0` by Dudley's
  modulus bound (2.1) with the entropy estimate of 2.3, so the tail is at most
  `exp(−c |ln η|^{1+α})`, which is `o(ηⁿ)`; `f` is `C¹`, so its modulus is `O(η)` on a compact
  set. The moment condition (11.2.1) and the bounded, continuous conditional densities that the
  source's proof uses hold for nondegenerate Gaussian laws (p. 268).

**Checks.**

- `n = 1`, `D = 1`, `Φ` the identity, `K = 0` and `B` the whole space, `f` stationary with unit
  variance: `R = 0` because `f(t)` and `f'(t)` are independent, and the formula gives
  `T φ(u)(2λ₂/π)^{1/2} = T λ₂^{1/2} e^{−u²/2}/π`, the level count of 5.2. Nothing here needs
  `λ₄ < ∞`.
- Upcrossings: the same with `B = (0, ∞) × ℝ⁰`, whose frontier `{0}` has dimension
  `0 = D + K − 1`, gives `T φ(u) E[f'(0)⁺] = T φ(u)(λ₂/(2π))^{1/2} = T λ₂^{1/2} e^{−u²/2}/(2π)`, the
  upcrossing count of 5.2.
- Negative control: putting the condition `f' > 0` on a mark `g = f'` instead of on `Y = f'` makes
  `(f, Y, g) = (f, f', f')` degenerate, and the theorem does not apply.
- Negative control: for the gradient `f = ∇h` of a field `h` on `ℝ²`, `Φ` the identity with
  `D = 4` fails nondegeneracy, because `Y₁₂ = Y₂₁`; the symmetric `Φ` with `D = 3` is the one that
  applies, as in 6.4.

### Dependencies

Layer 2 (2.1, 2.3) and Layer 3 (3.2), for the moduli of continuity in 5.4; Tau Ceti's area
formula with multiplicity
(`TauCeti/MeasureTheory/Function/AreaFormula/Multiplicity.lean`); SecondOrderRandomFields
§§1.3, 2.3; Mathlib's `HasLaw`, `IndepFun`, `MeasureTheory.Measure.hausdorffMeasure`, `dimH`,
`Matrix.PosDef`.

## Layer 6: excursion sets and their Morse count

### 6.1 Gaussian matrices and Hermite polynomials

- **The expected determinant** (`integral_det_sub_smul_one`): if the entries of a random `n × n`
  matrix `Δ` are jointly Gaussian and centred with `E Δ_ij Δ_kl = ℰ(i, j, k, l) − δ_ij δ_kl` for a
  symmetric function `ℰ` of four indices, then `det(Δ − x I)` is integrable and
  `E det(Δ − x I) = (−1)ⁿ Hₙ(x)` (Adler–Taylor, Lemma 11.6.2, (11.6.6)–(11.6.8), p. 287, and
  Corollary 11.6.3, p. 289). The source also assumes `Δ` symmetric, which is not a hypothesis here:
  for `i ≠ j` the symmetry of `ℰ` gives `E(Δ_ij − Δ_ji)² = 0`. Route: expand `det(Δ − xI)` in the
  principal minors of `Δ` and evaluate the mean of each product of entries by the Wick–Isserlis
  formula of StandardDistributions §5.3, applied to the joint law of the entries, a centred
  `multivariateGaussian` with covariance `ℰ − δδ`; this is the computation of the source
  ((11.6.6)–(11.6.8)), and the expansion (11.6.13), p. 289, identifies the result.

**Checks.**

- `n = 2`:
  `E det(Δ − xI) = x² + E Δ₁₁Δ₂₂ − E Δ₁₂² = x² + (ℰ(1,1,2,2) − 1) − ℰ(1,2,1,2) = x² − 1 = H₂(x)`.
- Monte Carlo with `ℰ(i, j, k, l) = δ_ij δ_kl + δ_ik δ_jl + δ_il δ_jk`, the fourth moments of the
  standard normal law on `ℝⁿ` and the fourth-derivative tensor at `0` of the covariance
  `e^{−‖t‖²/2}`, that is, the covariance of the Hessian of a field with that covariance, `4 · 10⁵`
  samples: at `x = 1.3`, `−1.299, 0.683, 1.717` against `−1.300, 0.690, 1.703` for `n = 1, 2, 3`.
- Negative control: with physicists' Hermite polynomials `H₂ = 4x² − 2` the identity fails at
  `x = 0`, where the mean is `−1`.

### 6.2 One dimension: components and upcrossings

- `excursionComponents g u L`: the connected components of `{t ∈ [0, L] : g t ≥ u}`, through
  Mathlib's `connectedComponentIn`.
- **Components and upcrossings** (`encard_excursionComponents_eq`): for `C¹` `g` with
  `g 0 ≠ u` and nonzero derivative at every point of `[0, L]` at level `u`, the excursion set
  has `1_{g 0 ≥ u} + #upcrossings` components (Adler–Taylor, (11.1.5), p. 265). Route: the
  level points are finitely many and transversal, every component other than one starting at
  `0` begins at an upcrossing, and an upcrossing at `L` is a one-point component.
- **The mean number of components** (`lintegral_encard_excursionComponents`): for a centred
  stationary Gaussian process with variance `σ² > 0`, `C¹` paths and `λ₂ = Var f'(0)`, the mean
  number of components of the excursion set above `u` in `[0, L]` is
  `Ψ(u/σ) + L λ₂^{1/2} e^{−u²/(2σ²)}/(2πσ)` (Adler–Taylor, (11.1.6), p. 265, and (11.7.13),
  p. 293). Route: the previous bullet, Bulinskaya (5.1) for its hypotheses, and 5.2 applied
  to `f/σ`.

**Checks.**

- Monte Carlo for `C(t) = e^{−t²/2}` (`σ = λ₂ = 1`) on `[0, 10]` with `4000` paths on a grid of
  mesh `0.01`: `2.093 ± 0.012` and `1.125 ± 0.013` against `2.0915` and `1.1240` at `u = 0, 1`.
- Negative control: `g(t) = t` on `[0, 1]` with `u = 0` has the single component `[0, 1]`, but
  `0` is an upcrossing and `g 0 ≥ u`, so the count with `g 0 = u` allowed would be `2`.

### 6.3 The Morse count on a box

- `negIndex H`: the number of negative roots of the characteristic polynomial of `H`, with
  multiplicity, the number of negative eigenvalues when `H` is symmetric. `boxFace L S ε`: the
  open face of `∏_i [0, L_i]` with free coordinates `S`, the others at `L_i` where `ε` holds and
  `0` elsewhere. `criticalCount g u L S ε k`: the number of points of that face with `g ≥ u`,
  vanishing derivatives along `S`, positive derivative at the coordinates fixed at `L_i` and
  negative at those fixed at `0`, and Hessian along `S` of index `k`. `morseEulerCount g u L`:
  `∑_{S, ε} ∑_k (−1)^{|S| − k} criticalCount g u L S ε k` (Adler–Taylor, (9.4.1)–(9.4.5),
  pp. 211–212, where the index is that of `−f` and `ε*_j = 2ε_j − 1`).
  `eulerCharDensity k x`: `ρ₀ = Ψ` and `ρ_k(x) = (2π)^{−(k+1)/2} H_{k−1}(x) e^{−x²/2}`
  (Adler–Taylor, (12.4.2) in Theorem 12.4.1, p. 315, in this normalization).
  `coordDeriv` and `gradientHessian`: the coordinate derivatives, and the gradient with the
  upper-triangular Hessian entries.
- **Regularity of Gaussian excursion sets** (`ae_morse_boxFace`): for a centred stationary
  Gaussian field on `ℝⁿ` with `C²` paths, positive variance, nondegenerate joint law of gradient
  and Hessian entries and the logarithmic modulus bound on the second derivatives, almost surely
  every critical point of the restriction to a face of the box has level `≠ u`, nonsingular
  Hessian along the face and nonzero normal derivatives (Adler–Taylor, Corollary 11.3.2 and
  Theorem 11.3.3, p. 281). Route: Bulinskaya-type arguments as in 5.4, on each face, for the
  pairs `(∇_S f, f − u)`, `(∇_S f, det ∇²_S f)` and `(∇_S f, ∂_i f)`; nondegeneracy of `f` with
  the gradient comes from stationarity, which makes them independent.

**Checks.**

- `n = 1`, `[0, L]`: the count is `1` for an increasing `g` above `u`, from the vertex `L`; `1`
  for `g` above `u` with one interior maximum (index `1`, sign `+`); and `1 + 1 − 1` for `g`
  above `u` with one interior minimum, the two vertices counting and the minimum (index `0`,
  sign `−`) subtracting.
- Negative control: counting at the vertex `0` the points with positive derivative would give
  `2` for an increasing `g` above `u`, whose excursion set `[0, L]` has Euler characteristic `1`.
- `negIndex`: `diag(−1, 2)` has index `1`; `−I₂` has index `2`, the root `−1` counted twice.
- `negIndex`, negative controls: counting distinct roots gives `1` for `−I₂`; the non-symmetric
  `[[0, −1], [1, 0]]` has index `0`, its characteristic polynomial `x² + 1` having no real roots,
  where counting negative entries would give `1`.
- `coordDeriv` and `gradientHessian`: for `g(t) = t₁² t₂` at `(1, 2)` the gradient is `(4, 1)` and
  the Hessian entries on and above the diagonal are `4, 2, 0`, five numbers for `n = 2`; listing
  all `n²` Hessian entries would give six, two of them equal, and a singular covariance.
- `coordDeriv` is `0` where `g` is not differentiable: `g(t) = |t₁|` gives `0` at `0`.
- `eulerCharDensity`: `ρ₀(0) = Ψ(0) = 1/2`, `ρ₁(0) = 1/(2π) = 0.15915`, and
  `ρ₂(x) = x e^{−x²/2}/(2π)^{3/2}`, `0.03851` at `x = 1`.
- `eulerCharDensity`, negative control: the physicists' `H₁ = 2x` would double `ρ₂`, to `0.07702`
  at `x = 1`.

### 6.4 The mean Morse count

- **The interior term** (`lintegral_criticalCount_interior`): under the hypotheses of 6.3, with the
  nondegeneracy of the gradient and the Hessian entries strengthened to that of the value, the
  gradient and the Hessian entries on and above the diagonal, and `Var f(0) = σ²`, the mean numbers
  of interior critical points of index `k` above `u` are finite, and their alternating sum
  `∑_k (−1)^{n−k} E μ_k` is `|T| (det Λ)^{1/2} H_{n−1}(u/σ) e^{−u²/(2σ²)}/((2π)^{(n+1)/2} σⁿ)`, with
  `|T| = ∏ L_i` and `Λ` the covariance matrix of the gradient (Adler–Taylor, Lemma 11.7.1, (11.7.6),
  p. 290, which states `E ∑ (−1)^k μ_k` with the factor `(−1)ⁿ`). Route: `(f t, ∇f t, ∇²f t)` is
  jointly Gaussian and jointly measurable in `(t, ω)`, its entries being pointwise limits of
  difference quotients of `f`, which are finite linear combinations of values of a Gaussian process
  and measurable by the joint measurability of `f`. Apply the Gaussian form 5.4 with `∇f` in place
  of `f`, `Y` the Hessian entries on and above the diagonal (`D = n(n + 1)/2`, `Φ` filling the
  symmetric matrix), the mark `f` (`K = 1`) and
  `B = {(a, y) : y > u, Φ(a) nonsingular with index k}`. Nondegeneracy of `(∇f, Y, f)` is the
  hypothesis; the modulus of `Y` is that of 6.3, and that of `f` follows from
  `E(f s − f t)² ≤ (s − t)ᵀ Λ (s − t) ≤ ‖Λ‖ ‖s − t‖²`: pathwise
  `f s − f t = ∫_0^1 ⟨∇f(t + r(s − t)), s − t⟩ dr`, and Cauchy–Schwarz in `r`, Fubini and
  stationarity, under which `∇f` has covariance `Λ` at every point, give the bound; the left side
  is `2(C(0) − C(s − t))` by SecondOrderRandomFields §1.5. `B` is open
  because the index of a nonsingular symmetric matrix is locally constant, and
  `∂B ⊆ {y = u} ∪ {det Φ(a) = 0}` has dimension at most `D`: `det ∘ Φ` is a nonzero polynomial (it
  is `1` at the identity), and the zero set of a nonzero polynomial on `ℝ^m` lies in the union of
  its regular part, a `C¹` hypersurface, and the zero set of a nonzero partial derivative, of lower
  degree, so it has dimension at most `m − 1` by induction on the degree. The count of 5.4 differs
  from the counted set only by critical points on `∂T` or at level `u`, which 6.3 excludes almost
  surely. Strengthened nondegeneracy is what 5.4 needs for the mark `f`; it is not in Adler–Taylor's
  Corollary 11.3.2, p. 281, and it excludes fields with `f` a combination of second derivatives,
  such as the random cosine of 5.2, where `f'' = −f`. Condition on `∇f = 0` (independent of
  `(f, ∇²f)` by stationarity: `∂_i C(0) = 0` and the third derivatives of the even function `C`
  vanish at `0`), regress `∇²f` on `f`, and sum over `k` to replace `|det| 1{index = k}` by
  `(−1)^k det`; then 6.1 after the change of variables `Λ^{−1/2}` (Adler–Taylor, (11.7.7), p. 290),
  and the Hermite integral (11.6.12), p. 289.
- **The mean Morse count on a box** (`integral_morseEulerCount_box`): under the same
  hypotheses the Morse count is integrable with mean
  `Ψ(u/σ) + e^{−u²/(2σ²)} ∑_{S ≠ ∅} (∏_{i ∈ S} L_i)(det Λ_S)^{1/2} H_{|S|−1}(u/σ)/c_S`, with
  `c_S = (2π)^{(|S|+1)/2} σ^{|S|}` and `Λ_S` the covariance matrix of the derivatives along `S`
  (Adler–Taylor, Theorem 11.7.2, (11.7.11), p. 293, whose faces `J ∈ O_k` are those containing the
  origin, and the proof on pp. 297–298). Route (Adler–Taylor, (11.7.16)–(11.7.21), pp. 297–298):
  group the faces into the `2^{n−|S|}` translates `(S, ε)` of the face `(S, 0)` through the origin.
  By stationarity, translating each of them onto `(S, 0)` does not change the joint law of
  `(f, ∇f, ∇²f)`, so the expected counts of the group are the Kac–Rice integrals over `(S, 0)` with
  the same gradient and Hessian conditions and the normal-derivative condition of sign pattern `ε`.
  The events `{(2ε_i − 1) ∂_i f ≥ 0 for i ∉ S}` over the `2^{n−|S|}` patterns cover the sure event
  and overlap only where some `∂_i f = 0`, which has probability `0`; so the group sums to the
  interior term of `f` restricted to the affine span of `(S, 0)`, given by the previous bullet with
  `Λ_S` in place of `Λ`, and the vertices contribute `P(f(0) ≥ u) = Ψ(u/σ)`. Only translations are
  used: a coordinate reflection `t_i ↦ L_i − t_i` changes the covariance of an anisotropic field, as
  in the third Check below.
- **The isotropic box** (`integral_morseEulerCount_box_isotropic`): for an isotropic field with
  coordinate derivative variance `λ₂`, the Morse count over `R = ∏ [0, L_i]` is integrable
  with mean `∑_{k=0}^{n} V_k(R) λ₂^{k/2} σ^{−k} ρ_k(u/σ)`, with `V_k` the intrinsic volumes of
  IntegralGeometryOfConvexBodies §1.2. Route: isotropy gives `Λ_S = λ₂ I` (Adler–Taylor,
  p. 293), and `V_k(R)` is the `k`th elementary symmetric function of the `L_i` (Adler–Taylor,
  (6.3.6), p. 144): by the orthogonal product formula and the lower-dimensional bodies of
  IntegralGeometryOfConvexBodies §1.4, `R` is the orthogonal sum of the segments `[0, L_i] e_i`,
  each with `V_0 = 1` (§1.3) and `V_1 = L_i` (§1.4).
- **The isotropic cube** (`integral_morseEulerCount_cube`): on `[0, L]ⁿ` the Morse count is
  integrable with mean
  `Ψ(u/σ) + e^{−u²/(2σ²)} ∑_{k=1}^{n} C(n, k) L^k λ₂^{k/2} H_{k−1}(u/σ)/((2π)^{(k+1)/2} σ^k)`
  (Adler–Taylor, Corollary 11.7.3, (11.7.12), p. 293).

**Checks.**

- `n = 1`: the cube formula is `Ψ(u/σ) + L λ₂^{1/2} e^{−u²/(2σ²)}/(2πσ)`, the mean number of
  components of 6.2, since the Morse count on an interval is the number of components.
- Monte Carlo for `n = 2`, `C(t) = e^{−‖t‖²/2}` on `[0, 5]²` with `6000` fields on a grid of
  mesh `0.1`, Euler characteristic `V − E + F` of the grid excursion set: `0.848 ± 0.011`,
  `2.084 ± 0.014`, `2.094 ± 0.013`, `0.687 ± 0.010` against `0.844, 2.092, 2.087, 0.668` at
  `u = −1, 0, 1, 2`.
- Anisotropic box: for `n = 2` and `C(h) = exp(−(h₁² + 2a h₁h₂ + h₂²)/2)` with `a = 1/2`
  (positive definite for `|a| < 1`; `σ = 1`, `Λ = [[1, a], [a, 1]]`, `det Λ = 3/4`) on
  `[0, 5]²`, the box formula gives `0.973, 2.092, 1.958, 0.610` at `u = −1, 0, 1, 2`; Monte
  Carlo with `6000` fields on a grid of mesh `0.1` gives `0.965 ± 0.010`, `2.110 ± 0.014`,
  `1.954 ± 0.012`, `0.618 ± 0.009`. Negative control: `det Λ_S = 1`, the value of the isotropic
  field with the same coordinate variances, gives `0.844` at `u = −1`.
- Box intrinsic volumes: for sides `1, 2, 3` the Steiner polynomial gives
  `V₀, …, V₃ = 1, 6, 11, 6`, the elementary symmetric functions.
- Negative controls at `n = 2`, `L = 5`, `u = 1`: dropping the edge terms gives `1.121`, and the
  physicists' `H₁ = 2x` gives `3.050`, against the formula's `2.087` and the Monte Carlo
  `2.094`.

### Dependencies

Layers 2 and 5; SecondOrderRandomFields §§1.3, 1.5, 2.3; StandardDistributions §5.3
(Wick–Isserlis); IntegralGeometryOfConvexBodies §§1.2, 1.3, 1.4;
Mathlib's `Polynomial.hermite`, `Matrix.charpoly`,
`connectedComponentIn`, `Set.encard`.

## Downstream consumers

No roadmap on main consumes this one. By subject, its intended consumers are log-Gaussian Cox
processes, whose driving Gaussian field needs continuous paths (2.3), and the statistics of
excursion sets and of maxima of Gaussian random fields (Layers 3 and 6).

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Metric entropy.** The canonical pseudometric and its covariance form; covering numbers, their
monotonicity and comparison with packing numbers; the finiteness consequences of a finite entropy
integral. 2. **Upper bounds and continuity.** Dudley's bound for the supremum and the modulus;
continuity from finite entropy; the Hölder, logarithmic and spectral continuity criteria. 3.
**Concentration.** Borell–TIS for Gaussian vectors, for countable index sets with the median form,
and for continuous fields on separable spaces; exponential square integrability. 4. **Lower
bounds.** Sudakov's minoration in covering-number form; the growth lemma; Fernique's theorem on
compact abelian groups. 5. **Level crossings.** Bulinskaya's lemma; Rice's formula for upcrossings
and level points; Kac's counting formula; the Kac–Rice upper bound and metatheorem with marks and
the Gaussian form. 6. **Excursion sets.** The expected determinant of a Gaussian matrix; components
and upcrossings in one dimension and their mean; the Morse count and the almost sure regularity of
Gaussian fields on boxes; the interior term, the box, isotropic box and cube formulas.

The numbers are those of the layers above, and `k.n` names subsection `n` of Layer `k`.

**Not owned here.** The following are used, not built:
- the chaining inequality for sub-Gaussian processes and the finite sub-Gaussian maximum:
  MathematicalStatisticsAsymptotic §3.3;
- the Kolmogorov–Chentsov theorem on metric parameter spaces: StochasticCalculus §1.1;
- the Wick–Isserlis formula for centred Gaussian mixed moments: StandardDistributions §5.3;
- the Gaussian logarithmic Sobolev inequality and Herbst's argument: RandomMatrices §2.2;
- the concentration of Gaussian maxima about a median: GaussianIsoperimetryAndClusters §8.5,
  with §§8.1 and 8.4 behind it;
- Sudakov's minoration for finite families: GaussianComparisonInequalities §4.1;
- second-order fields, stationarity, mean-square continuity, spectral measures and second
  spectral moments: SecondOrderRandomFields §§1.1, 1.3, 1.5, 2.1, 2.3;
- unit-ball volumes, intrinsic volumes, `V_0 = 1` on nonempty bodies, orthogonal products and
  lower-dimensional bodies: IntegralGeometryOfConvexBodies §§1.1–1.4;
- the area formula with multiplicity: Tau Ceti.

**Neighbouring roadmaps.** Slepian, Sudakov–Fernique and Gordon comparison and Sudakov's
minoration for finite families belong to GaussianComparisonInequalities; this roadmap owns the
covering-number form for arbitrary index sets, which that roadmap leaves out. Covariance models,
spectral measures and mean-square differentiability belong to SecondOrderRandomFields, which
leaves sample paths, suprema and excursion sets out; existence of Gaussian fields with given
covariance is its 1.2. Intrinsic volumes, the Steiner formula and kinematic formulas belong to
IntegralGeometryOfConvexBodies; the Gaussian kinematic formula is beyond both (see the boundary
list). MathematicalStatisticsAsymptotic §2.3 shows that a tight centred Gaussian law on `ℓ^∞(T)`
makes `T` totally bounded for the canonical pseudometric and lives on its uniformly continuous
functions; 2.2 here goes the other way, from a finite entropy integral to a continuous
modification, and neither statement is derived from the other. StochasticCalculus §1.1 gives
Brownian motion its Hölder exponents below `1/2` directly; 2.3 is the general criterion, of
which Brownian motion is a Check. GaussianIsoperimetryAndClusters §8.5 and Mathlib's
`ProbabilityTheory.IsGaussian.exists_integrable_exp_sq` are the finite-dimensional and the
Gaussian-measure forms of 3.2 and 3.3, which lift them to fields.

Every result that is not listed in a layer belongs to the
[boundary list](#beyond-this-roadmap-a-roadmap-for-a-roadmap-do-not-implement).

## Exact supplier contracts

### From Mathlib

- **Probability:** `ProbabilityTheory.IsGaussianProcess`, `ProbabilityTheory.multivariateGaussian`,
  `ProbabilityTheory.mgf_gaussianReal`, `ProbabilityTheory.HasSubgaussianMGF`,
  `ProbabilityTheory.IsGaussian.exists_integrable_exp_sq`, `HasLaw`, `IndepFun`, `charFun`,
  `cov[·, ·; ·]`, `Var[·; ·]`.
- **Metric entropy:** `Metric.coveringNumber`, `Metric.packingNumber`,
  `Metric.coveringNumber_le_packingNumber`,
  `Metric.packingNumber_two_mul_le_externalCoveringNumber`,
  `Metric.externalCoveringNumber_le_coveringNumber`.
- **Analysis and geometry:** `HolderOnWith`, `MeasureTheory.Measure.hausdorffMeasure`, `dimH`,
  `MeasureTheory.eLpNorm_add_le`, `Polynomial.hermite`, `Matrix.charpoly`, `Matrix.PosDef`,
  `connectedComponentIn`, `Set.encard`.

### From Tau Ceti

- **Area formula** (`TauCeti/MeasureTheory/Function/AreaFormula/Multiplicity.lean`):
  `LipschitzWith.lintegral_normDet_fderiv_eq_lintegral_encard` and its weighted form
  `LipschitzWith.lintegral_normDet_fderiv_mul_eq_lintegral_tsum`.

### From MathematicalStatisticsAsymptotic

[MathematicalStatisticsAsymptotic](../MathematicalStatisticsAsymptotic/README.md) §3.3: the
finite sub-Gaussian maximum `E max_j Y_j ≤ (2c ln N)^{1/2}` and the chaining inequality
`E* sup_{d(s,t) ≤ δ} |X_s − X_t| ≤ K ∫_0^δ (ln D(ε))^{1/2} dε` for separable processes whose
increments have sub-Gaussian moment generating functions with parameter `d(s, t)²`, with `D`
Mathlib's packing number. Consumed by 2.1 and 4.2.

### From StochasticCalculus

[StochasticCalculus](../StochasticCalculus/README.md) §1.1: Kolmogorov–Chentsov on metric parameter
spaces with `N(ε) ≤ Cε^{−d}` on bounded regions and `E dist(X_s, X_t)^p ≤ C dist(s, t)^q`, `q > d`,
giving every Hölder exponent `γ < (q − d)/p`. Consumed by 2.3.

### From RandomMatrices

[RandomMatrices](../RandomMatrices/README.md) §2.2: the Gaussian logarithmic Sobolev inequality
with constant `1` and Herbst's argument. §2.2 writes down as its conclusion only the two-sided
tail `P(|F − EF| ≥ t) ≤ 2 exp(−t²/(2L²))` for an `L`-Lipschitz `F`; what is consumed here is the
conclusion of the Herbst argument it proves, `E exp(λ(F − EF)) ≤ exp(λ²L²/2)` for an
`L`-Lipschitz `F` of a standard Gaussian vector, read from that argument (the differential
inequality for `λ ↦ λ⁻¹ ln E exp(λ(F − EF))` that the logarithmic Sobolev inequality gives).
Consumed by 3.1 (with Chernoff's bound for the one-sided tail, which the two-sided tail does not
give) and 4.2 (the sub-Gaussian parameter).

### From StandardDistributions

[StandardDistributions](../StandardDistributions/README.md) §5.3: the Wick–Isserlis formula, the
mean of a product of the coordinates of a centred `multivariateGaussian` with covariance `S` as
the sum over the pairings of the positions of the products of the paired entries of `S`, zero
for an odd number of positions. Consumed by 6.1.

### From GaussianIsoperimetryAndClusters

[GaussianIsoperimetryAndClusters](../GaussianIsoperimetryAndClusters/README.md) §8.5: for a
square matrix `S`, `σ = max_i S_ii^{1/2}` and a median-type `m` with
`γ_{0,S}(max_i x_i ≤ m) ≥ 1/2`, `γ_{0,S}(max_i x_i > m + σr) ≤ 1 − Φ(r)` for `r ≥ 0`; it rests
on §8.1 (Borell–Sudakov–Tsirelson) and §8.4 (concentration of Lipschitz functions about a
median). Consumed by 3.2.

### From GaussianComparisonInequalities

[GaussianComparisonInequalities](../GaussianComparisonInequalities/README.md) §4.1: Sudakov's
minoration: a universal `c > 0` with `c ε (ln n)^{1/2} ≤ ∫ max_i x_i dN(0, S)` for `n ≥ 1` and
a positive semidefinite `S` on `Fin n` with `ε² ≤ S_ii + S_jj − 2S_ij` for `i ≠ j`, that is for
a centred Gaussian vector of `n` coordinates at pairwise `L²` distance at least `ε`. Consumed by
4.1 and 4.2.

### From SecondOrderRandomFields

[SecondOrderRandomFields](../SecondOrderRandomFields/README.md) §1.1 second-order fields, §1.3
second-order stationarity and the stationary covariance, §1.5 mean-square continuity and the
identity `E(Z x − Z y)² = 2(C(0) − C(x − y))`, §2.1 the spectral measure, whose characteristic
function is the stationary covariance, §2.3 mean-square derivatives and the derivative covariance,
which identify `Var f'(0)` with the second spectral moment `−C''(0)` for a process on `ℝ`. Verbatim
local copies of the four definitions are in `Suggested.lean`.

### From IntegralGeometryOfConvexBodies

IntegralGeometryOfConvexBodies: the model space of its Conventions, §1.1 the unit-ball volumes, §1.2
the Steiner polynomial and the intrinsic volumes, §1.3 `V_0(K) = 1` for a nonempty convex body, and
§1.4 the orthogonal product formula `V_j(K + M) = ∑_i V_i(K) V_{j−i}(M)` and the intrinsic volumes
of lower-dimensional bodies, from which the box values `V_k = e_k(L)` of 6.4 follow. Verbatim local
copies of the four definitions are in `Suggested.lean`.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **Majorizing measures**: Talagrand's characterization of boundedness and continuity of
  general Gaussian processes (Adler–Taylor, Theorem 1.5.1, p. 41), and its stationary form with
  Haar measure (Theorem 1.5.3, p. 45), which are not needed for Fernique's theorem as stated.
- **The Morse count as the Euler characteristic for `n ≥ 2`**: identifying `morseEulerCount`
  with the Euler characteristic of the excursion set as a finite CW complex needs Morse theory
  on stratified spaces (Adler–Taylor, Theorem 6.2.2, p. 135, and Corollary 9.3.5, p. 208).
  Layer 6 states its formulas for the Morse count, not for a topological invariant; the
  identification would reach Tau Ceti's Euler characteristic of a finite CW type
  (`TauCeti/AlgebraicTopology/Cellular/EulerCharacteristic/FiniteCWType.lean`), which the cube
  theorem of lean-MSSS uses. For `n = 1` the first Check of 6.4 compares the Morse count with the
  component count of 6.2.
- **The Gaussian kinematic formula and Lipschitz–Killing curvatures**: mean intrinsic volumes of
  excursion sets on Whitney stratified manifolds (Adler–Taylor, (11.8.1), p. 299, Theorem 12.4.1,
  p. 315, and Theorems 15.9.4–15.9.5, pp. 424–425), and excursion sets over general convex bodies
  through the kinematic formulas of integral geometry.
- **Non-stationary and non-Gaussian fields**: Rice formulas for non-stationary processes and the
  Euler characteristic of `χ²`, `t` and `F` fields.
- **The expected Euler characteristic heuristic**: the approximation of
  `P(sup f > u)` by `E χ(A_u)` and its error bounds.
- **Higher moments**: factorial moments of level counts and the Kac–Rice formula for products of
  counts (Adler–Taylor, Theorem 11.5.1, p. 284).

## Prior formalization

[lean-MSSS](https://github.com/bjbraams/lean-MSSS) (commit `6826ba2`, Apache-2.0), by the author
of this roadmap, states targets of this roadmap in `MSSS/RandomFields/GaussianSuprema.lean` (the
canonical metric, covering numbers, entropy, Dudley's bound, continuity from entropy and the
logarithmic modulus, Fernique's theorem and Borell–TIS) and `MSSS/RandomFields/Excursion.lean`
(upcrossings, Rice's formula, the Kac–Rice metatheorem, components in one dimension and the mean
Euler characteristic of a cube). It proves no theorem of this roadmap: its definitions of 1.1,
1.2, 5.1, 6.2 and of the coordinate derivatives of 6.3 are complete, with their unfolding
lemmas, and every theorem there is stated with `sorry`. The definitions here follow lean-MSSS.
The design differs in three places: lean-MSSS states Fernique's theorem on a multiplicative
group, where 4.3 uses an additive one with the stationarity of SecondOrderRandomFields; its
logarithmic modulus criterion does not bound `η`, where 2.3 requires `η ≤ 1`; and its cube
formula uses Tau Ceti's Euler characteristic of a finite CW structure, where Layer 6 uses the
Morse count.

## References

The locators refer to these editions; page numbers are printed page numbers.

- R. J. Adler and J. E. Taylor, *Random Fields and Geometry*, Springer Monographs in
  Mathematics, Springer, 2007.
- C. Gaetan and X. Guyon, *Spatial Statistics and Modeling*, Springer Series in Statistics,
  Springer, 2010.
- M. N. M. van Lieshout, *Theory of Spatial Statistics: A Concise Introduction*, Chapman and
  Hall/CRC, 2019.
