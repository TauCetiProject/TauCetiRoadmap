# Roadmap: spatial point pattern statistics

**Summary.** A spatial point pattern is a finite set of locations observed in a window, such as
the positions of trees in a plot or of cells in a tissue section. Its statistics compare the
pattern with complete spatial randomness, the Poisson process, through functions of distance.
These are the K-function, which counts neighbours, its variance-stabilised form L, the pair
correlation g, the empty-space function F, the nearest-neighbour function G and their ratio J.
This roadmap builds these functions, their estimators from one window and the inference that
uses them:
- pair sums over distinct points, the second-order Campbell formula, and the reduced second
  moment measure of a process that is stationary after reweighting by its intensity;
- the K-, L- and pair correlation functions, with their values for Poisson, Cox and Thomas
  processes;
- the F-, G- and J-functions, with their Poisson values;
- unbiased estimators of the intensity and of the reduced second moment measure, with the
  translation and isotropic edge corrections, Ripley's conditional mean on the unit square and
  the consistency of the K estimator under spatial ergodic limits;
- mark-weighted and space–time K-functions;
- minimum contrast estimation for Cox and cluster processes: existence, consistency and
  identifiability of the Thomas model.

Three of its theorems show the kind of statement it proves. A Poisson process on ℝᵈ with a
positive measurable intensity function ρ is second-order intensity-reweighted stationary with
reduced second moment measure equal to Lebesgue measure, so its K-function is ω_d r^d for r ≥ 0
and 0 for r < 0, and, for d ≥ 1, its L-function is max(r, 0). For a planar window W of positive
finite area and t > 0 such that every circle of radius r ∈ (0, t) about a point of W meets W in
positive length, Ripley's estimator from n independent uniform points of W has mean
π t² (n − 1)/n. On a compact metric
parameter space, for a family jointly continuous and nonnegative on Θ × [t₀, t₁], t₀ < t₁, and
identifiable there, minimisers of the contrasts of measurable estimates converging uniformly on
[t₀, t₁] to the true summary function converge to the true parameter.

The roadmap is a synthesis of several sources: the books of Møller and Waagepetersen, Illian,
Penttinen, Stoyan and Stoyan, Chiu, Stoyan, Kendall and Mecke, Gaetan and Guyon, van Lieshout
and Diggle, Ripley's 1977 paper that introduced the K-function, and the survey of Møller and
Waagepetersen on modern spatial point process statistics (see [References](#references)).

Five other roadmaps are nearest.
- [SpatialPointProcessFoundations](../SpatialPointProcessFoundations/README.md) supplies the
  configuration space, counts, intensities, factorial powers and product densities, the Poisson
  property with its void probabilities, Mecke formula and binomial form in a window, thinning,
  stationarity, the reduced second factorial moment measure, ergodicity and the stationary Palm
  probability. This roadmap reads its summary statistics off those objects.
- [SpatialCoxAndClusterProcesses](../SpatialCoxAndClusterProcesses/README.md) supplies the Cox
  property on windows and the pair correlations of reweighted, log-Gaussian and Thomas
  processes, to which the K-function and the minimum contrast estimators are applied.
- [SecondOrderRandomFields](../SecondOrderRandomFields/README.md) supplies the second-order
  stationary fields that direct the reweighted and space–time Cox processes.
- [GeometryOfNumbersAndQuadraticArithmetic](../GeometryOfNumbersAndQuadraticArithmetic/README.md)
  supplies the pointwise ergodic theorem along tempered Følner sequences of a locally compact
  group action, which gives the hypotheses of the consistency theorem of 4.5 for ergodic
  processes.
- [MathematicalStatisticsAsymptotic](../MathematicalStatisticsAsymptotic/README.md) supplies the
  consistency theorem for approximate minimisers that the minimum contrast estimator applies.

Headlines that restate a source result cite a theorem, definition, section or equation number
with its printed page; corollaries and adaptations carry a proof route.

`Suggested.lean` states the headlines below that carry a Lean name, against the pinned Mathlib
and Tau Ceti. Each is stated with every conclusion the README attaches to it, together with the
definitions those statements need. It is not an exhaustive acceptance test. The other headlines
are targets of the same standing, stated in prose.

Suggested home: `TauCeti/Probability/PointProcess/SummaryStatistics/`.

## How to read the build

Layer 1 defines the pair sum ∑≠ f(x, y) over ordered pairs of distinct occurrences and the
reduced second moment measure 𝒦 of a process that is stationary at second order once each pair
is weighted by 1/(ρ(x)ρ(y)). Every second-order statement of the roadmap is an evaluation of a
pair sum through the second-order Campbell formula, which turns 𝔼 ∑≠ f into ∫ f ρ₂.

Layer 2 reads the K- and L-functions off 𝒦 and computes them for isotropic pair correlations,
Poisson processes and the Thomas process. Layer 3 defines the first-contact functions F, G and J
and computes them for the Poisson process through its void probabilities and the Mecke formula.

Layer 4 builds the estimators from one window W. Each unbiasedness theorem is one application of
the Campbell formula followed by the cancellation of an edge correction: the overlap
|W ∩ (W + h)| for the translation estimator, the fraction of a circle inside W for Ripley's
estimator. The consistency of the K estimator is reduced to three almost sure spatial averages,
which a spatial ergodic theorem supplies; the reduction is an edge-effect bound for convex
windows and a Glivenko–Cantelli argument for monotone functions.

Layers 5 and 6 repeat the construction for marked processes, with a mark weight w(m, m′), and
for space–time processes on ℝ² × ℝ. Layer 7 fits a parametric K- or g-function by minimising an
integrated squared distance to the estimate. Existence and consistency are deterministic
statements about the contrast, so the almost sure consistency of the estimator follows from
Layer 4.

Layers 2 and 3 need Layer 1. Layer 4 needs Layers 1 and 2. Layer 5 needs Layers 1 and 2 (5.2
uses the K-function of 2.1) and the translation-corrected estimator of 4.2. Layer 6 needs Layer 1
only; it states no estimator. Layer 7 needs Layers 2 and 4.

## Conventions

These are fixed for every target. A statement that departs from them is a different target.

- **Namespace.** The implementation is in the namespace TauCeti, with `MeasureTheory` and
  `ProbabilityTheory` opened. `Suggested.lean` states the prototypes in the namespace
  `TauCetiRoadmap.SpatialPointPatternStatistics`.
- **Space.** The general theory is on a locally compact Polish additive group G with a
  translation-invariant reference measure μ, so that one statement covers `E` d, Euclidean
  d-space with Lebesgue measure, and the space–time product `E` 2 × ℝ. A bounded window is a
  measurable set with compact closure, as in SpatialPointProcessFoundations.
- **Carriers.** A point process is a measurable map N from a probability space into
  SpatialPointProcessFoundations' `PointMeasure` (§1.1). Counts are `PointMeasure.count`, in
  `ℕ∞`, and multiple points are allowed. A marked point process is a random measure
  N : Ω → `Measure` (`E` d × M) on the product with a measurable mark space M, so that the
  markings of SpatialPointProcessFoundations §6.2 are not needed to state the targets.
- **Poisson processes** are `IsPoissonPointProcess` P N Λ, the property
  `IsPoissonRandomMeasure` of SpatialPointProcessFoundations §5.1 on the point-measure carrier
  (in the pinned Tau Ceti as `TauCeti.Probability.IsPoissonRandomMeasure`):
  independent Poisson counts on disjoint sets of finite intensity, and almost surely infinite
  counts on sets of infinite intensity. The property at the empty set forces P to be a
  probability measure, so the Poisson statements carry no separate hypothesis on P.
- **Pair sums.** `pairSum` μ f is ∫ ∫ f(x, y) (μ − δₓ)(dy) μ(dx). For a point measure it is the
  sum over ordered pairs of distinct occurrences, a point of multiplicity k contributing k(k − 1)
  pairs with itself. It is the second factorial power `factorialMeasure` μ 2 of
  SpatialPointProcessFoundations §4.1, written as an iterated integral (1.1).
- **Product densities, stationarity and Palm probabilities.** `IsProductDensity` P N μ n ρ
  (SpatialPointProcessFoundations §4.2) asks that the nth factorial moment measure
  `factorialMomentMeasure` P N n be ρ · μⁿ. `IsStationary` P N (§7.1 there) asks that the law of N
  be invariant under the translations x +ᵥ ξ, with (x +ᵥ ξ)(B) = ξ(B + x). `palmProbability` P N
  (§8.1 there) is P⁰(A) = γ⁻¹ 𝔼 ∫_([0,1)^d) 1{x +ᵥ N ∈ A} N(dx), with γ = `intensityDensity`, the
  mean count of the unit cube `unitCube` d = [0, 1)^d. `IsCoxOnWindows` P Λ N is
  SpatialCoxAndClusterProcesses' Cox property on windows (§1.1 there). Second-order stationary
  fields are SecondOrderRandomFields' `IsSecondOrderStationary`, with `stationaryCov` Z P h =
  Cov(Z(h), Z(0)).
- **No junk values.** Moments, second-order measures, the K-function and the estimators of
  second-order quantities are in `ℝ≥0∞`, and integrals of nonnegative functions are lower
  Lebesgue integrals. The convention a/0 = 0 of the sources (MW Definition 4.5) is made explicit
  in `pairWeight`, `translationWeight` and `ripleyWeight`; the bare inverse in `ℝ≥0∞` would give
  ∞. The real-valued functions F, G and J are probabilities or ratios of finite quantities, and
  J is used only where F < 1. The intensity estimator, its variance and the contrast are real and
  carry the hypotheses that make them finite.
- **Balls.** K, F and G use closed balls, as MW does; Ripley (1977) uses open balls, which
  changes K only at its jumps. Ripley's estimator counts pairs at distance strictly between 0 and
  t, so that its threshold is the largest t with every circle of radius r < t meeting W.
- **Locators** are (source, item, printed page) in the editions under
  [References](#references). MW is Møller–Waagepetersen (2004), MW07 is Møller–Waagepetersen
  (2007), R77 is Ripley (1977), IPSS is Illian–Penttinen–Stoyan–Stoyan, CSKM is
  Chiu–Stoyan–Kendall–Mecke, GG is Gaetan–Guyon, vL is van Lieshout (2019), vL00 is van
  Lieshout (2000) and D is Diggle. The edition of MW used here has no printed page numbers, so
  MW is cited by item number alone.

## Layer 1: pair sums and the reduced second moment measure

### 1.1 Pair sums

- `pairSum` μ f is the definition of the Conventions.
- **Agreement with the second factorial power** (`pairSum_eq_lintegral_factorialMeasure`): for a
  point measure ξ and measurable f ≥ 0, `pairSum` ξ f = ∫ f(x₀, x₁) ξ⁽²⁾(dx), with ξ⁽²⁾ the second
  factorial power of SpatialPointProcessFoundations §4.1. Route: the recursion there gives
  ξ⁽²⁾ = ξ ⊗ ξ − (diagonal image of ξ); on the atoms of ξ this is the measure that gives the pair
  (x, y) the mass ξ{x}(ξ − δₓ){y}, which is the defining integral of `pairSum`.
- **Pair sums over rectangles** (`pairSum_indicator_mul`): for measurable A, B with
  ξ(A ∩ B) < ∞, ∑≠ 1_A(x) 1_B(y) = ξ(A) ξ(B) − ξ(A ∩ B). Route: (ξ − δₓ)(B) = ξ(B) − 1_B(x)
  for an atom x of ξ, then integrate over A; if ξ(A) or ξ(B) is infinite, both sides are 0
  when the other mass is 0 and ∞ otherwise.

*Needs:* SpatialPointProcessFoundations §§1.1 and 4.1.

**Checks.**

- ξ the twelve points 0, 0, 2, 2, 3, 3, 5, 5, 5, 7, 7, 9 of ℝ with their repetitions,
  A = [0, 5] and B = [3, 8]: ξ(A) = 9, ξ(B) = 7, ξ(A ∩ B) = 5, and the pair count is 58, equal to
  ξ(A)ξ(B) − ξ(A ∩ B), against 63 for the naive product.
- A = B, n distinct points in A: n² − n = n(n − 1), the falling factorial.
- Negative control: a point of multiplicity 2 contributes 2 to ∑≠ 1_A ⊗ 1_A. A definition by
  sums over the support set would give 0 and break the rectangle formula.
- Negative control for the finiteness hypothesis: ξ = ∑_(k ∈ ℤ) δ_k and A = B = ℝ. The pair sum
  is ∞, while ξ(A)ξ(B) − ξ(A ∩ B) = ∞ − ∞ is 0 in `ℝ≥0∞`.

### 1.2 The second-order Campbell formula

- **Second-order Campbell formula** (`lintegral_pairSum_of_isProductDensity`): if N has a second
  product density ρ₂, then 𝔼 ∑≠ f(x, y) = ∫ f ρ₂ for every measurable f ≥ 0 (MW
  Proposition 4.1, (4.3); CSKM (4.94), p. 140). Route: 1.1 turns the left side into
  𝔼 ∫ f dN⁽²⁾, which is ∫ f dα₂ by the definition of α₂ as a mixture and the measurability of
  ξ ↦ ξ⁽²⁾ (SpatialPointProcessFoundations §4.1), and α₂ = ρ₂ · μ².

*Needs:* 1.1; SpatialPointProcessFoundations §§4.1–4.2.

**Checks.**

- Poisson process with intensity λ on [0, 1]: ρ₂ = λ², and f = 1 gives 𝔼 N(N − 1) = λ², the
  second factorial moment of a Poisson(λ) count.
- Mixed Poisson with Λ ~ Gamma(2, scale 1.5): ρ₂ = 𝔼Λ² = 13.5, so 𝔼 N(N − 1) on a unit window is
  13.5.
- Negative control: the formula holds for ∑≠, not for ∑ over all ordered pairs, whose mean
  adds the diagonal term ∫ f(x, x) ρ(x) dx.

### 1.3 The reduced second moment measure

- `pairWeight` ρ x y is 1/(ρ(x)ρ(y)), and 0 where ρ(x)ρ(y) = 0.
- `reducedSecondMoment` P N μ ρ A B is 𝒦_A(B) = μ(A)⁻¹ 𝔼 ∑≠ 1[x ∈ A, y − x ∈ B] w(x, y) with
  w = `pairWeight` ρ.
- `IsReweightedStationary` P N μ ρ: 𝒦_A is one σ-finite measure 𝒦 for every measurable A with
  0 < μ(A) < ∞, the second-order intensity-reweighted stationarity of MW Definition 4.5, (4.4).
  The σ-finiteness, which MW leaves implicit, is what lets
  𝔼 ∑≠ f(x, y − x) w(x, y) = ∫ ∫ f(x, h) 𝒦(dh) dx extend from rectangles to every f ≥ 0.
- **Agreement with the reduced second factorial moment measure**
  (`sq_mul_reducedSecondMoment_unitCube`): for a point process on `E` d, λ > 0 and ρ ≡ λ,
  λ² 𝒦_([0,1)^d)(B) = α₂^!(B) for every measurable B, with α₂^! the reduced second factorial
  moment measure of SpatialPointProcessFoundations §7.3. Route: the unit cube has volume 1, and
  by 1.1 both sides are 𝔼 ∑≠ 1[x ∈ [0, 1)^d, y − x ∈ B].
- **Translation-invariant pair correlation** (`isReweightedStationary_of_isProductDensity`): if
  ρ > 0 and the second product density is ρ(x)ρ(y)g(y − x), integrable on bounded W × W, then N is
  second-order intensity-reweighted stationary with 𝒦(B) = ∫_B g (MW (4.5); vL Definition 4.8,
  pp. 100–101, takes this form as the definition). Route: 1.2 and the invariance of μ under
  translation by x.
- **Stationary processes are reweighted stationary**
  (`isReweightedStationary_of_isStationary`): a stationary process on `E` d under a probability
  measure with 𝔼 N(K)² < ∞ for compact K is second-order intensity-reweighted stationary with
  ρ ≡ λ for every constant λ ≥ 0, in particular for its intensity (MW, footnote to
  Definition 4.5). Route: by the disintegration of SpatialPointProcessFoundations §7.3,
  𝔼 ∑≠ 1[x ∈ A, y − x ∈ B] = |A| α₂^!(B), and α₂^! is locally finite, hence σ-finite; so
  𝒦 = λ⁻² α₂^! for λ > 0 and 𝒦 = 0 for λ = 0.

*Needs:* 1.1–1.2; SpatialPointProcessFoundations §§4.2, 7.1 and 7.3.

**Checks.**

- `pairWeight` with ρ ≡ 2 is 1/4 at every pair.
- Negative control for the convention a/0 = 0: with ρ(x) = 0, `pairWeight` is 0 at (x, y),
  where the bare inverse in `ℝ≥0∞` would give ∞.
- Poisson process with intensity ρ > 0: ρ₂ = ρ ⊗ ρ, so g = 1 and 𝒦 is Lebesgue measure (2.3).
- Agreement with α₂^!: for the Poisson process of intensity 3 on the line and B = [−0.4, 0.4],
  the Mecke formula gives α₂^!(B) = 3² · |B| = 7.2, and g = 1 gives λ² 𝒦(B) = 9 · 0.8 = 7.2.
- The value 𝒦(B) does not depend on A: for ρ ≡ 1 and g = 1 + e^(−‖h‖) on ℝ, and A = [0, 1] or
  [5, 7], 𝒦_A of [−1, 1] is 2 + 2(1 − e^(−1)) = 3.2642 in both cases. Negative control for the
  normalisation: without the factor μ(A)⁻¹, A = [5, 7] gives 6.5285.
- Negative control for ρ > 0: with ρ ≡ 0, `pairWeight` vanishes, so 𝒦_A = 0 for every A and
  `IsReweightedStationary` holds with 𝒦 = 0 whatever the process; this is why the statements
  below assume ρ > 0 or λ > 0.
- Negative control for the moment hypothesis: the mixed Poisson process on ℝ directed by
  Λ · Lebesgue, Λ Pareto with shape 3/2 and scale 1/3 (mean 1, infinite second moment), is
  stationary, but with ρ ≡ 1, 𝒦_A(B) = 𝔼Λ² |B| = ∞ for every B of positive length, and
  `IsReweightedStationary` fails: ∞ · Lebesgue is not σ-finite.

### 1.4 Thinning

- **Invariance under independent thinning.** If N is second-order intensity-reweighted stationary
  with intensity ρ and is thinned independently with retention probabilities p(x) > 0, the
  thinned process is second-order intensity-reweighted stationary with intensity pρ and the same
  𝒦 (MW Proposition 4.3; MW07 p. 662, after (40)). Route: the second factorial moment measure of
  an independent thinning is p(x)p(y) α₂(dx, dy) (SpatialPointProcessFoundations §6.3), and the
  weight 1/(p(x)ρ(x)p(y)ρ(y)) cancels the factor.

*Needs:* 1.3; SpatialPointProcessFoundations §6.3.

**Checks.**

- p ≡ 1/2 on a stationary Poisson process: the intensity halves and 𝒦 stays Lebesgue measure.
- Negative control: retention p = 0 on a set D. The thinned process has no pairs in D × D, and
  with the convention a/0 = 0 its 𝒦_A for A ⊆ D is 0, not 𝒦(B); the hypothesis p > 0 cannot be
  dropped.

## Layer 2: the K-, L- and pair correlation functions

### 2.1 Definitions

- `kFunction` P N ρ r is K(r) = 𝒦_A(b(0, r)) with A the unit cube and b(0, r) the closed ball (MW
  Definition 4.6; R77 p. 173 for stationary processes; CSKM (4.95), p. 141; IPSS (4.3.1)–(4.3.3),
  p. 215).
- `lFunction` P N ρ r is L(r) = (K(r)/ω_d)^(1/d), with ω_d the volume of the unit ball (MW
  Definition 4.6; CSKM p. 141).
- **Palm interpretation** (`mul_kFunction_eq_lintegral_palmProbability`): for a point process
  whose unit cube has mean count λ > 0, in particular a stationary process with intensity λ,
  λ K(r) = ∫ (ξ − δ₀)(b(0, r)) P⁰(dξ), the Palm mean number of further occurrences within
  distance r of the typical point (CSKM (4.90), p. 139; MW after Definition 4.6). Route: by the
  definition of P⁰ (SpatialPointProcessFoundations §8.1) the right side is
  λ⁻¹ 𝔼 ∫_([0,1)^d) ((x +ᵥ N) − δ₀)(b(0, r)) N(dx), and (x +ᵥ N) − δ₀ is the translate of N − δₓ.
  The identity needs no stationarity; for a stationary process P⁰ is the Palm probability of
  SpatialPointProcessFoundations §8.1 in its usual sense.

*Needs:* 1.1, 1.3; SpatialPointProcessFoundations §§7.2 and 8.1.

### 2.2 Isotropic pair correlations

- **The isotropic K-function** (`kFunction_eq_of_isotropic`): for d ≥ 1, if ρ > 0 and the second
  product density is ρ(x)ρ(y)g(‖y − x‖), then K(r) = d ω_d ∫₀^r t^(d−1) g(t) dt (MW (4.6);
  CSKM (4.97), p. 141; IPSS (4.3.7)–(4.3.8), p. 219). Route: 1.2 gives
  K(r) = ∫_(b(0, r)) g(‖h‖) dh, the weight cancelling ρ(x)ρ(y); no integrability is needed for
  this single value. Then integration in polar coordinates, the `ℝ≥0∞` form of Mathlib's
  `integral_fun_norm_addHaar`, or `measurePreserving_homeomorphUnitSphereProd` directly.

*Needs:* 1.2, 2.1.

### 2.3 Poisson processes

- **Poisson processes** (`isReweightedStationary_of_isPoissonPointProcess`): a Poisson process
  with a positive measurable intensity function ρ is second-order intensity-reweighted
  stationary with 𝒦 = Lebesgue measure, so K(r) = ω_d r^d for r ≥ 0 and K(r) = 0 for r < 0, and,
  for d ≥ 1, L(r) = max(r, 0) (R77
  p. 174; CSKM (4.101)–(4.104), p. 142; MW after Definition 4.6). Route: the second factorial
  moment measure of a Poisson process is Λ ⊗ Λ (SpatialPointProcessFoundations §5.3), so the
  product density is ρ ⊗ ρ, and 1.3 with g = 1. Λ is locally finite, since Λ(K) = ∞ for a compact
  K would make N(K) = ∞ almost surely, against the local finiteness of N. For r < 0 the ball is
  empty. For constant ρ ≡ λ the measure identity is, through the agreement
  bullet of 1.3, the value α₂^! = λ² · Lebesgue of SpatialPointProcessFoundations §7.3.

*Needs:* 1.3, 2.1; SpatialPointProcessFoundations §§5.1 and 5.3.

### 2.4 Cox processes

- **Reweighted Cox processes.** A Cox process directed by ρ(x)R(x), with ρ > 0 measurable and
  R ≥ 0 jointly measurable and second-order stationary with mean 1 and covariance C, is
  second-order intensity-reweighted stationary with g = 1 + C and 𝒦(B) = ∫_B (1 + C). Route:
  SpatialCoxAndClusterProcesses §2.1 gives the product density ρ(x)ρ(y)(1 + C(y − x)); then 1.2
  and translation invariance as in 1.3. No integrability of ρ is needed: 0 ≤ 1 + C ≤ 1 + C(0),
  so 𝒦 is σ-finite.
- **Log-Gaussian Cox processes.** For the stationary log-Gaussian Cox process with covariance
  function c, g = exp ∘ c and, when c is isotropic, K(r) = 2π ∫₀^r t exp(c(t)) dt in the plane
  (vL Example 4.17, p. 122). Route: SpatialCoxAndClusterProcesses §3.2 and 2.2.

*Needs:* 1.3, 2.2; SpatialCoxAndClusterProcesses §§2.1 and 3.2.

### 2.5 The Thomas process

- `thomasK` κ σ r is π r² + (1 − exp(−r²/(4σ²)))/κ.
- **The K-function of the Thomas process** (`kFunction_thomas`): for κ, α > 0 and any σ, a
  planar process with the second product density of the Thomas process has K = `thomasK` κ σ on
  [0, ∞), with K read off with ρ ≡ ακ (MW Example 5.3, (5.10)). Route:
  SpatialCoxAndClusterProcesses §5.3 gives the product density; apply 2.2 with
  ∫₀^r 2πt e^(−t²/(4σ²)) dt = 4πσ²(1 − e^(−r²/(4σ²))). At σ = 0 the division by 0 in both the
  density and `thomasK` reads as 0, the density is (ακ)² and both sides are π r².
- **Identifiability of the Thomas K-function** (`thomasK_injOn`): for t₀ < t₁, the values of
  `thomasK` κ σ on [t₀, t₁] determine κ > 0 and σ² > 0. Route: r ↦ (1 − e^(−r²/(4σ²)))/κ is real
  analytic, so agreement on an interval is agreement on [0, ∞); the limit at ∞ gives κ and then
  the value at any r > 0 gives σ².

*Needs:* 2.1–2.2; SpatialCoxAndClusterProcesses §5.3.

**Checks.**

- Thomas, κ = 25, σ = 0.05: quadrature of 2πt g(t) and `thomasK` agree to six digits at r = 0.05,
  0.1 and 0.3 (0.016702, 0.056701, 0.322738).
- Polar formula, d = 3, g(t) = e^(−t), r = 1.3: d ω_d ∫ t² e^(−t) dt = 3.5912, and a Cartesian
  quadrature of ∫_(b(0, 1.3)) e^(−‖h‖) dh gives the same 3.5912.
- Gaussian determinantal process (DeterminantalPointProcesses §7.3) with covariance
  ρ exp(−‖x‖²/α²): g = 1 − exp(−2r²/α²) and K(r) = π r² − (πα²/2)(1 − e^(−2r²/α²)) < π r², the
  repulsive side of the Poisson value; at α = 0.1, r = 0.1 quadrature and closed form give
  0.017834 against π r² = 0.031416.
- Negative control: the stationary shifted lattice ℤ + U on the line has K(r) = 2⌊r⌋, which is 0
  against the Poisson value 2r = 0.6 at r = 0.3; its L-function is L(r) = ⌊r⌋, against r.
- Negative control for d ≥ 1 in the L-function: on `E` 0 the exponent 1/d is 1/0 = 0, so
  L ≡ 1 for every process, while the Poisson value r varies.
- Negative control for the Palm interpretation: N = 2δ_U with U uniform on [0, 1) has λ = 2,
  K(r) = 2/λ² = 1/2 for r ≥ 0 and P⁰ the unit mass at 2δ₀, so λ K(r) = 1 = (2δ₀ − δ₀)(b(0, r)),
  while the count of b(0, r) ∖ {0} under P⁰ is 0. For N = 2δ_U + δ_(U+0.3) and r = 0.5, λ = 2.7
  and the two Palm means are exactly 2 and 34/27 = 1.25926; the punctured form needs a simple
  process. N is not stationary, and the identity of 2.1 holds for it with P⁰ the normalised
  measure of SpatialPointProcessFoundations §8.1.
- For a simple stationary process, P⁰-almost every ξ has a simple atom at 0, so
  (ξ − δ₀)(b(0, r)) = ξ(b(0, r) ∖ {0}), the count used by the sources.
- Negative control for d ≥ 1 in the isotropic formula: on `E` 0 every ball of radius r ≥ 0 is the
  whole space and K(r) = g(0), while the factor d makes the right side 0.
- `thomasK` κ σ 0 = 0.
- `thomasK` κ σ r → π r² as κ → ∞, the Poisson value.
- Identifiability needs an interval: (κ, σ) = (25, 0.05) and (30, 0.045) agree at r = 0.05 to
  3.9 × 10⁻⁶, and (30, σ₁) with σ₁ = 0.0450116…, the solution of
  (1 − e^(−r²/(4σ²)))/30 = (1 − e^(−1/4))/25 at r = 0.05, agrees with (25, 0.05) there exactly,
  so one radius does not separate parameters; on [0.02, 0.1] the pairs with σ = 0.045 and with
  σ = σ₁ differ by up to 1.65 × 10⁻³ and 1.66 × 10⁻³.

## Layer 3: the empty-space, nearest-neighbour and J-functions

### 3.1 Definitions

- `emptySpaceFunction` P N r is F(r) = P(N(b(0, r)) ≠ 0) (MW Definition 4.7, (4.8); vL00 p. 37,
  the display before (1.14); IPSS (4.2.30), p. 200).
- `nearestNeighbourFunction` P N r is G(r) = 𝔼 ∑_(x ∈ N ∩ [0,1)^d) 1[N(b(x, r)) ≥ 2] divided by
  𝔼 N([0, 1)^d), the proportion of points with a further point within distance r (MW
  Definition 4.7, (4.9); vL00 (1.13), p. 36; IPSS (4.2.43), p. 206). The count N(b(x, r)) ≥ 2
  includes the occurrence at x.
- `jFunction` P N r is J(r) = (1 − G(r))/(1 − F(r)), used where F(r) < 1 (MW (4.10); vL00 (1.14),
  p. 37; IPSS (4.2.50), p. 213).
- **Palm form of G.** For every point process on `E` d, G(r) = P⁰(ξ(b(0, r)) ≥ 2), the Palm
  probability that the typical point has a further occurrence within distance r (vL00 (1.13),
  p. 36, with the open ball, for stationary processes). Route: by the definition of P⁰
  (SpatialPointProcessFoundations §8.1), both sides are γ⁻¹ 𝔼 ∫_([0,1)^d) 1[N(b(x, r)) ≥ 2] N(dx),
  since the count of b(0, r) under x +ᵥ N is N(b(x, r)).

*Needs:* 1.1; SpatialPointProcessFoundations §§2.1, 7.1 and 8.1.

### 3.2 Poisson processes

- **Empty space of a Poisson process.** For a Poisson process with intensity λ · Lebesgue,
  λ ≥ 0, 1 − F(r) = exp(−λ|b(0, r)|) (MW after Definition 4.7; vL00 Example 1.21, p. 37). Route:
  the void probability of SpatialPointProcessFoundations §5.2 at the closed ball, which is a
  bounded set of finite intensity.
- **Nearest neighbours of a Poisson process**
  (`nearestNeighbourFunction_of_isPoissonPointProcess`): for λ ≥ 0, G = F and J ≡ 1 (MW after
  Definition 4.7; vL00 Example 1.21, p. 37). Route: the Mecke formula of
  SpatialPointProcessFoundations §5.3 turns the numerator of G into
  λ ∫_([0,1)^d) P(N(b(x, r)) + 1 ≥ 2) dx = λ F(r); J is defined because F < 1. At λ = 0 both G
  and F vanish, G by the convention 0/0 = 0 of `ℝ≥0∞`.

*Needs:* 1.1; SpatialPointProcessFoundations §§5.2, 5.3 and 8.1.

**Checks.**

- Planar Poisson, λ = 50: at r = 0.02, 0.05, 0.08, F = G = 1 − e^(−λπr²) = 0.0609, 0.3248,
  0.6341.
- r < 0: the closed ball is empty, so F = G = 0 and the Poisson formula gives e⁰ = 1 = 1 − F.
- `E` 0 is one point of volume 1. For the Poisson process with λ = 1 there and r ≥ 0,
  F(r) = P(N ≠ 0) = 1 − e^(−1) = 0.632121, and G(r) = 𝔼[N 1[N ≥ 2]] = 1 − e^(−1) as well.
- Palm form with a multiple point: for N = 2δ_U, G ≡ 1 on [0, ∞) and P⁰(ξ(b(0, r)) ≥ 2) = 1,
  while P⁰(ξ(b(0, r) ∖ {0}) ≥ 1) = 0.
- Negative control: for the shifted lattice ℤ + U, F(r) = min(2r, 1) and G(r) = 1[r ≥ 1], so
  J(0.1) = 1.25 and J(0.3) = 2.5 > 1, the regular side. From r = 1/2 on F = 1 and the real
  division gives `jFunction` = 0, a junk value; this is why J is used only where F < 1.

## Layer 4: estimators on a window

### 4.1 The intensity

- `intensityEstimator` W ξ is λ̂ = N(W)/|W| (MW (4.11); IPSS (4.2.10), p. 189).
- **Mean and variance of the intensity estimator** (`intensityEstimator_mean_variance`): for
  constant intensity λ, a window W of positive finite volume and second product density λ² g
  with g ≥ 0 integrable on W × W, λ̂ is unbiased and
  Var λ̂ = λ/|W| + λ²/|W|² ∫∫_(W×W) (g − 1) (vL Proposition 4.1, p. 101; IPSS (4.2.11)–(4.2.12),
  p. 190). Route: 𝔼 N(W)² = 𝔼 N(W)(N(W) − 1) + 𝔼 N(W) and 1.2.
- `kernelIntensityEstimator` W k ν x is ρ̂(x) = ∑_(y ∈ ν ∩ W) k(x − y)/c_W(y) with the edge
  correction c_W(y) = ∫_W k(z − y) dz (MW (4.12)).
- **The kernel estimator is unbiased on the window** (`lintegral_kernelIntensityEstimator`):
  𝔼 ∫_W ρ̂ = ∫_W ρ when 0 < c_W(y) < ∞ on W (MW Lemma 4.1). Route: Tonelli and the Campbell
  formula (SpatialPointProcessFoundations §2.1); ∫_W k(x − y) dx = c_W(y) cancels.
- **Unbiased estimation of λ² for a Poisson process.** For a window W with 0 < |W| < ∞,
  N(W)(N(W) − 1)/|W|² is unbiased for λ² when N is a Poisson process with intensity λ · Lebesgue
  (MW (4.17)). Route: α₂ = Λ ⊗ Λ for a Poisson process
  (SpatialPointProcessFoundations §5.3), at W × W.

*Needs:* 1.2; SpatialPointProcessFoundations §§2.1 and 5.3.

**Checks.**

- Mixed Poisson, Λ ~ Gamma(2, scale 1.5), |W| = 4: λ = 𝔼Λ = 3 and g − 1 = Var Λ/λ² = 1/2. The
  law of total variance gives Var(N(W)/|W|) = 𝔼Λ/|W| + Var Λ = 0.75 + 4.5 = 5.25, the value of
  λ/|W| + λ²(g − 1).
- Negative control: the Poisson formula λ/|W| = 0.75 omits the pair-correlation term and is
  wrong by a factor 7 here.
- ξ with three points in W = [0, 2]: `intensityEstimator` W ξ = 3/2.
- Negative control for |W| < ∞: for W = ℝ the volume is ∞, its real value is 0 and λ̂ = 0
  whatever the count.
- Kernel estimator with k = 1[−1/2, 1/2] on W = [0, 1]: c_W(y) = min(y + 1/2, 1) − max(y − 1/2, 0)
  ∈ [1/2, 1], positive on W, so the hypothesis of the lemma holds; an uncorrected kernel loses
  mass 1/8 at each end for a unit intensity.
- One point at 1/2 in W = [0, 1] with the same kernel: c_W(1/2) = 1, ρ̂ = 1 on W and ∫_W ρ̂ = 1,
  the count.
- Negative control for c_W > 0: k = 1[2, 3] on W = [0, 1] has c_W ≡ 0 on W, so ρ̂ = 0 on W, by
  0/0 = 0 in `ℝ≥0∞`, while ∫_W ρ > 0.

### 4.2 The translation-corrected estimator

- `translationWeight` W μ h is 1/μ(W ∩ (W + h)), and 0 where the overlap vanishes.
- `translationEstimator` W μ ρ B ν is
  𝒦̂(B) = ∑≠_(x, y ∈ ν ∩ W) 1[y − x ∈ B]/(ρ(x)ρ(y)|W ∩ (W + y − x)|) (MW (4.14); GG p. 212;
  IPSS (4.3.27), p. 228; CSKM (4.110), p. 148).
- **Unbiasedness of the translation-corrected estimator** (`lintegral_translationEstimator`):
  for a second-order intensity-reweighted stationary process, a window of finite measure and B
  with |W ∩ (W + h)| > 0 for every h ∈ B, 𝔼 𝒦̂(B) = 𝒦(B) (MW Lemma 4.2; GG p. 212). Route:
  the σ-finite disintegration of 1.3 gives ∫_B ∫ 1_W(x)1_W(x + h) dx 𝒦(dh)/|W ∩ (W + h)|, and
  the inner integral is |W ∩ (W − h)| = |W ∩ (W + h)|.
- **The almost-everywhere overlap condition.** When 𝒦 is absolutely continuous, it suffices that
  |{h ∈ B : |W ∩ (W + h)| = 0}| = 0 (MW (4.15)). Route: the exceptional set is 𝒦-null.

*Needs:* 1.1–1.3.

### 4.3 Ratio estimators

- **Ratio-unbiasedness.** For a stationary process under a probability measure with
  𝔼 N(K)² < ∞ for compact K, a window W of finite area and B with |W ∩ (W + h)| > 0 for every
  h ∈ B, replacing ρ(x)ρ(y) in 𝒦̂ by an unbiased
  estimator of λ², for example N(W)(N(W) − 1)/|W|² in the Poisson case, gives an estimator whose
  numerator and denominator are unbiased for λ² 𝒦(B) and λ² (MW (4.16)–(4.17)). Route: 4.1,
  and 4.2 with ρ ≡ 1, which applies by the stationarity bullet of 1.3.

*Needs:* 1.3, 4.1–4.2.

**Checks.**

- W = [0, 1]², h = (0.3, 0.4): |W ∩ (W + h)| = 0.7 · 0.6 = 0.42, so a pair at that offset has
  weight 1/0.42 = 2.381.
- Two points of [0, 1]² at offset (0.3, 0.4), ρ ≡ 1 and B = b(0, 1): both ordered pairs count,
  the offsets ±h have the same overlap, and 𝒦̂(B) = 2/0.42 = 4.762.
- Negative control for the convention a/0 = 0: at h = (1.2, 0), W ∩ (W + h) = ∅ and
  `translationWeight` is 0; the bare inverse would give ∞.
- W = [0, 1]² and B = b(0, r): Lemma 4.2's condition holds iff r < 1, and (4.15) holds iff
  r ≤ 1, the four offsets (±1, 0), (0, ±1) being a null set. For a single rectangle (4.15) gains
  only the boundary; it gains more for windows that are unions of frames (MW Example 4.3).
- Negative control: r = 1.2 on the unit square for a Poisson process. No observed pair has an
  offset of zero overlap, so the mean of 𝒦̂(B) is |B ∩ (−1, 1)²| = 3.8037, not |B| = π · 1.44 =
  4.5239; the overlap condition cannot be dropped.

### 4.4 Ripley's isotropic correction

- `circleFraction` W x r is the fraction of the circle of radius r about x that lies in W ⊆ ℝ².
- `ripleyWeight` W x y is 1/`circleFraction` W x ‖y − x‖, and 0 where the fraction vanishes.
- `ripleyPairSum` W t ν is ∑≠_(x, y ∈ ν ∩ W, 0 < ‖y − x‖ < t) k(x, y), with k = `ripleyWeight`,
  and `ripleyEstimator` W t ν is K̂(t) = |W| ν(W)⁻² times it (R77 §6, p. 180; CSKM p. 149).
- **Unbiasedness of Ripley's estimator of λ²K** (`lintegral_ripleyPairSum`): for a planar process
  that is reweighted stationary with a constant λ > 0 and a rotation-invariant 𝒦, a window W of
  positive finite area, and t > 0 such that every circle of radius r ∈ (0, t) about a point of W
  meets W in positive length, 𝔼 ∑ k(x, y) = λ² |W| 𝒦(b°(0, t) ∖ {0}), with b° the open ball (R77
  §6, p. 180; CSKM p. 149). Route: a rotation-invariant measure on ℝ² ∖ {0} disintegrates into
  uniform laws on circles; against the uniform law on the circle of radius s about x, 1_W(x + h)
  integrates to `circleFraction` W x s, which cancels the weight.
- **Ripley's conditional mean** (`lintegral_ripleyEstimator_uniform`): for n independent uniform
  points in a window W of positive finite area and t as above, 𝔼 K̂(t) = π t² (n − 1)/n (R77 §6,
  p. 180). Route: ν(W) = n almost surely, and the pair sum has n(n − 1) terms of mean
  |W|⁻² ∫_W ∫_(b°(x, t)) 1_W(y)/`circleFraction` W x ‖y − x‖ dy dx, and the inner integral is
  ∫₀^t 2πs ds = π t² in polar coordinates. At n = 0 both sides are 0: on the left |W|/0 = ∞ in
  `ℝ≥0∞` multiplies the empty pair sum and ∞ · 0 = 0; on the right (n − 1)/n is −1/0 = 0 in ℝ.
- **The conditional mean for a Poisson process.** For a stationary Poisson process, a window W
  of positive finite area and t as in the previous bullet, 𝔼[K̂(t) | N(W) = n] = π t² (n − 1)/n
  (R77 §6, p. 180, for t ≤ t₀). Route: given N(W) = n the points are independent
  and uniform, the binomial form of SpatialPointProcessFoundations §5.4; then
  `lintegral_ripleyEstimator_uniform`.
- **Ripley's threshold for the unit square is √2/2** (`circleFraction_unitSquare`): every
  circle of radius r ∈ (0, √2/2) about a point of [0, 1]² meets the square in positive length,
  and every circle of radius r > √2/2 about the centre misses it. Route: the farthest point of
  the square from x is a corner, at distance at least √2/2, and the open segment to it lies in
  the interior.

*Needs:* 1.1, 1.3, 2.1; SpatialPointProcessFoundations §5.4.

**Checks.**

- With D(x) the distance from x to the farthest corner of the unit square, circles about x of
  radius s ∈ (0, D(x)) meet the square in positive length and those of radius s > D(x) miss it,
  so by the route 𝔼 K̂(t) = ((n − 1)/n) ∫ π min(t, D(x))² dx over the square, for every t > 0.
- n = 5, t = 0.2: D ≥ √2/2 > t, so 𝔼 K̂ = π t² (n − 1)/n = 0.1005; n = 3, t = 0.7 < √2/2:
  1.0263.
- Negative control: n = 3, t = 1.0 > √2/2: quadrature gives 𝔼 K̂ = (2/3) · 2.9597 = 1.9731
  against π t² (n − 1)/n = 2.0944. Beyond t₀ the weight is 0 on missed circles and the
  estimator is biased downwards, so the threshold hypothesis cannot be dropped.
- Ripley's t₀ = inf{s : some circle of radius s about a point of W misses W} (R77 p. 180) is
  √2/2 for the unit square, by the two conjuncts of `circleFraction_unitSquare`.
- GG p. 214 prints h* = √2 for the unit square. That is the value of GG's own definition (the
  largest radius of a circle centred in W that meets the boundary of W) but not the threshold
  for unbiasedness, as the negative control at t = 1.0 shows.
- The fraction at the centre of the square is 1 at r = 0.5, 0.0130 at r = 0.7,
  1 − (4/π) arccos(0.5/0.707) = 0.000192 at r = 0.707 and 0 at r = 0.708; at GG's h* = √2 it
  is 0.
- At the corner (0, 0) and r = 0.5 a quarter of the circle lies in the square, so
  `circleFraction` is 1/4 and `ripleyWeight` is 4.
- n = 0 and n = 1: there are no pairs, so the estimator is 0, as is π t² (n − 1)/n, at n = 0 by
  the convention x/0 = 0 of ℝ.
- `unitSquare` is closed: it contains the corner (1, 1), which the half-open `unitCube` 2 does
  not.
- `unitSquare` has area 1, as `unitCube` 2 does.
- Negative control for x ∈ `unitSquare` in `circleFraction_unitSquare`: (1.5, 0.5) is outside
  the square, and the circle of radius 0.4 about it misses the square although 0.4 < √2/2.

### 4.5 Consistency

- `ratioTranslationK` W ν r is
  K̂(r) = (|W|/ν(W))² ∑≠_(x, y ∈ ν ∩ W) 1[‖y − x‖ ≤ r]/|W ∩ (W + y − x)|.
- **Consistency of the ratio translation-corrected estimator**
  (`ae_tendstoUniformlyOn_ratioTranslationK`): let W₀ ⊆ `E` d be compact and convex with 0 in its
  interior, and λ > 0. Suppose that along the dilates a_n W₀ of every increasing sequence
  a_n → ∞ the counts per unit volume tend to λ and the uncorrected pair counts
  ∑≠ 1[x ∈ a_n W₀, y − x ∈ b] per unit volume tend to λ² 𝒦(b), for b the closed ball and for b
  the open ball of each radius, almost surely. Then along such dilates K̂ converges to K almost
  surely, uniformly on [0, r₀] whenever K(r₀) < ∞ (GG Theorem 5.7, p. 214, after Heinrich, for
  ergodic processes). Route: if b(0, ε) ⊆ W₀, the points of a W₀ within distance r of its
  complement lie outside (a − r/ε) W₀, so for ‖h‖ ≤ r₀, |aW₀ ∩ (aW₀ + h)|/|aW₀| → 1 and the
  pair counts are squeezed between those for the dilates (a ± r₀/ε) W₀; this gives convergence at
  each r, and monotonicity in r with the open-ball limits at jumps gives uniformity, as in the
  Glivenko–Cantelli theorem.
- **Ergodic processes** (`ae_tendstoUniformlyOn_ratioTranslationK_of_ergodic`): for d ≥ 1, let N
  be a measurable point process on `E` d under a probability measure whose law is ergodic under
  translations (Mathlib's `ErgodicVAdd`, which includes stationarity), with intensity λ > 0 on the
  unit cube and K(r₀) < ∞, and let W₀ be as above. Then along the dilates a_n W₀ of every
  increasing sequence a_n → ∞, K̂ converges to K almost surely, uniformly on [0, r₀] (GG
  Theorem 5.7, p. 214, after Heinrich). Route: verify the hypotheses of the consistency theorem.
  The dilates A_n = a_n W₀ form a tempered Følner sequence in `E` d: they are
  nested, and if b(0, ε) ⊆ W₀ ⊆ b(0, D) then A_n − A_k ⊆ (2D/ε) A_n for k < n and the
  κ-neighbourhood of A_n differs from A_n by o(|A_n|). Apply the pointwise ergodic theorem along
  tempered Følner sequences of GeometryOfNumbersAndQuadraticArithmetic §4.2 to the translation
  action of `E` d on the law of N, on the Polish space of point measures
  (SpatialPointProcessFoundations §1.2), with the observables f(ξ) = ∫ g(x +ᵥ ξ) h(x) ξ(dx) for a
  continuous h ≥ 0 of integral 1 supported in b(0, 1), and g = 1 for the counts and
  g(ξ) = (ξ − δ₀)(b) for the pair counts. By ergodicity the limit is 𝔼 f, which the refined
  Campbell theorem of SpatialPointProcessFoundations §8.2 identifies with λ 𝔼⁰ g, that is λ for
  g = 1 and λ² 𝒦(b) for the pair counts by the route of 2.1 with b in place of the closed ball.
  The window sums over a_n W₀ lie between the averages of f over (a_n ∓ 1/ε) W₀, whose volume
  ratio to |a_n W₀| tends to 1. Where 𝒦(b) = ∞, monotone truncation of g gives the limit ∞.

*Needs:* 2.1, 4.2; GeometryOfNumbersAndQuadraticArithmetic §4.2; SpatialPointProcessFoundations
§§1.2, 7.4 and 8.2.

**Checks.**

- Stationary Poisson, λ = 50: the process is ergodic (SpatialPointProcessFoundations §7.4), the
  hypotheses hold with 𝒦 = Lebesgue measure by the ergodic case, and the limit is
  π r².
- Two points at distance 0.5 in W = [0, 1]: K̂(r) = (1/2)² · 2 · (1/0.5) = 1 for r ≥ 0.5 and 0
  below.
- Negative control for the open-ball hypothesis: the lattice ℤ + U on the line at r = 1 has
  closed-ball pair counts per unit length tending to 2 and open-ball ones to 0, so the limit of
  K̂ jumps at r = 1, and uniformity near a jump needs both limits.
- Negative control: the mixed Poisson process is stationary but not ergodic. Its count averages
  converge to the random level Λ, not to the constant λ = 𝔼Λ, so the first hypothesis fails and
  the ratio estimator converges to π r², not to K(r) = π r² (1 + Var Λ/λ²).

## Layer 5: mark-weighted K-functions

### 5.1 Definitions

- `typicalMarkLaw` P N is the mark law ζ(L) = 𝔼 N([0, 1)^d × L)/𝔼 N([0, 1)^d × M) of the typical
  point.
- `markPairMean` ζ w is c_w = ∫∫ w(m, n) ζ(dm) ζ(dn), the mean weight of two independent marks;
  for w(m, n) = mn it is the squared mean mark of IPSS p. 350.
- `markWeightedK` λ c_w b_w r is K_w(r) = (λ² c_w)⁻¹ ∫_(b(0, r)) b_w, where b_w is the density of
  the w-weighted second factorial measure 𝔼 ∑≠ f(x, y) w(m_x, m_y) = ∫∫ f(x, y) b_w(y − x).
  It is the test-function-weighted K-function K_t of IPSS (5.3.37), p. 351, and for
  w(m, n) = mn the mark-weighted K_mm of IPSS (5.3.34)–(5.3.36), pp. 350–351.
- **Palm form.** For a stationary marked process with ground intensity λ ∈ (0, ∞) whose
  w-weighted second factorial measure has the density b_w(y − x), λ c_w K_w(r) is the Palm mean of
  ∑_(y ≠ 0, ‖y‖ ≤ r) w(m₀, m_y) (IPSS (5.3.34), p. 350, for w(m, n) = mn). Route: the argument
  of the refined Campbell theorem of SpatialPointProcessFoundations §8.2 for the translations of
  `E` d acting on the first factor of `E` d × M, with the mark weights carried in the integrand.

*Needs:* 1.1; SpatialPointProcessFoundations §§2.1 and 8.2.

### 5.2 Independent marks

- **Independent labelling.** If the ground process has constant intensity λ > 0 and second
  product density λ² g(y − x), and the marks are independent of the locations and of each other
  with law ζ, then K_w = K for every w with 0 < c_w < ∞ (IPSS (5.3.35), p. 350, and (5.3.39),
  p. 351). Route: conditionally on the ground process the mean of w(m_x, m_y) over distinct
  points is c_w, so b_w = c_w λ² g, and K = ∫_(b(0, r)) g by 1.3.
- **Cross-type K-functions.** For a stationary marked process with M = {1, …, k}, type
  probabilities p_i = ζ{i} > 0 and w(m, n) = 1[m = i, n = j], K_w is the cross K-function K_ij,
  and for i ≠ j, when the components i and j are independent, the cross measure 𝒦_ij is Lebesgue
  measure, so K_ij(r) = |b(0, r)| (MW Proposition 4.4, which writes 𝒦_ij(B) = |B|). Route:
  c_w = p_i p_j and λ_i = λ p_i, so λ² c_w K_w = λ_i λ_j K_ij; then MW (4.2) for each component.

*Needs:* 1.3, 2.1, 5.1.

### 5.3 Estimation

- `markTranslationEstimator` W w r ν is
  ∑≠_(x, y ∈ ν ∩ W) w(m_x, m_y) 1[‖y − x‖ ≤ r]/|W ∩ (W + y − x)|; for the indicator weights of
  the cross-type case it is the estimator of λᵢλⱼKᵢⱼ(r) of IPSS (5.3.44), p. 353.
- **Unbiasedness of the mark-weighted translation estimator**
  (`lintegral_markTranslationEstimator`): if the w-weighted second factorial measure has the
  density b_w(y − x), W has finite volume and |W ∩ (W + h)| > 0 for almost every h ∈ b(0, r),
  then the estimator has mean λ² c_w K_w(r), with λ > 0 the ground intensity
  𝔼 N([0, 1)^d × M) and c_w = `markPairMean` (`typicalMarkLaw` P N) w the mean weight of two
  independent marks from the typical mark law, provided 0 < c_w < ∞ (IPSS p. 353 for the
  cross-type and mark-product cases). Route: as for 4.2, with the density b_w in place of 𝒦;
  the normalisation cancels, so the mean is ∫_(b(0, r)) b_w.

*Needs:* 1.1, 4.2, 5.1.

**Checks.**

- Planar Thomas process (κ = 20, α = 5, σ = 0.03) with independent exponential marks of mean 2 and
  w(m, n) = mn, r = 0.06: c_w = 4, and by independent labelling (5.2)
  K_w = K = `thomasK` 20 0.03 0.06 = π · 0.06² + (1 − e^(−1))/20 = 0.042916.
- w ≡ 1: c_w = 1, b_w = λ² g and K_w = K.
- `typicalMarkLaw` of independent exponential marks of mean 2 is the exponential law of mean 2.
- `typicalMarkLaw` of a process of finite positive intensity whose marks all equal m₀ is the
  unit mass at m₀.
- `markPairMean` of the exponential law of mean 2 with w(m, n) = mn is (𝔼 m)² = 4.
- `markPairMean` of a probability ζ with w ≡ 1 is 1.
- `markPairMean` with w(m, n) = 1[m = i, n = j] is ζ{i} ζ{j}, the factor of the cross-type
  bullet.
- Negative control for `markPairMean`: the mean of w(m, m) = m² over one mark is 8, not 4; c_w
  pairs two independent marks.
- Negative control for `typicalMarkLaw`: for the empty process the intensity of the unit cube is
  0, its inverse ∞ and ∞ · 0 = 0, so the typical mark law is the zero measure, not a probability.
- Two points of [0, 1]² at offset (0.3, 0.4) with marks 1 and 3, w(m, n) = mn and r = 1:
  `markTranslationEstimator` is 2 · 3/0.42 = 14.286.
- With w ≡ 1, `markTranslationEstimator` is the `translationEstimator` of the ground pattern with
  ρ ≡ 1 and B the closed ball.
- Negative control for the convention a/0 = 0: two points at offset (1.2, 0) in [0, 1]² with
  r = 2 contribute 0, since the overlap vanishes and `translationWeight` is 0.
- Negative control for independent labelling: the Poisson process of intensity 1 on the line
  with mark m_x = 1 + the number of other points within distance 1/2, w(m, n) = mn and r = 1/2.
  The Mecke formula gives c_w = (𝔼 m)² = 4 and K_w(1/2) = (9 + 3/4)/4 = 2.4375, against
  K(1/2) = 1.

## Layer 6: space–time K-functions

### 6.1 Definition

- `spaceTimeK` P N ρ r v is K(r, v) = 𝒦_A(b(0, r) × (0, v]) on ℝ² × ℝ with A = [0, 1)² × [0, 1),
  the space–time K-function of D (12.5), p. 225, which counts only the points that follow in time.

*Needs:* 1.3.

### 6.2 Cox processes

- **The space–time K-function of a reweighted Cox process** (`spaceTimeK_of_isCoxOnWindows`): a
  Cox process on ℝ² × ℝ directed by ρ(x, t)R(x, t), with ρ > 0 measurable and R ≥ 0
  second-order stationary with mean 1 and covariance C(‖h‖, u), is second-order
  intensity-reweighted stationary and K(r, v) = π r² v + 2π ∫₀^v ∫₀^r C(s, u) s ds du (D (12.2) and
  (12.5), p. 225). Route: SpatialCoxAndClusterProcesses §1.2 gives the product density
  ρ(x)ρ(y) 𝔼[R(x)R(y)] = ρ(x)ρ(y)(1 + C(y − x)), as in its §2.1 on `E` d; then 1.3 on
  G = ℝ² × ℝ and polar coordinates in the spatial factor.
  D (12.5) carries an extra factor λ⁻², which is wrong in that formula: D's σ² r(s, t) is the
  covariance of R, which has mean 1 (D, p. 226, names σ² the variance of R(x, t) and r its
  correlation function), so the pair correlation is 1 + σ² r and no λ⁻² arises (for a
  non-constant λ(x, t) the factor is not even a number). Here C is that covariance.
- **Separable covariances.** If C(s, u) = C₁(s)C₂(u), then
  K(r, v) − π r² v = 2π (∫₀^r C₁(s) s ds)(∫₀^v C₂(u) du) (D (12.6), p. 226, without its factor
  λ⁻²). Route: Fubini.

*Needs:* 1.3; SpatialCoxAndClusterProcesses §§1.1–1.2 and 2.1; SecondOrderRandomFields §1.3.

**Checks.**

- Poisson on ℝ² × ℝ, λ = 30, r = 0.1, v = 0.2: g = 1, so K(r, v) = |b(0, r) × (0, v]| =
  π r² v = 0.00628, for every λ.
- C ≡ 0: R is deterministic in mean square, and K(r, v) = π r² v.
- Negative control: the one-sided window (0, v] matters. A two-sided window [−v, v] doubles the
  Poisson value to 2π r² v, so D's formula is the one-sided K.

## Layer 7: minimum contrast estimation

### 7.1 The contrast

- `contrast` Ŝ S c t₀ t₁ θ is D(θ) = ∫_(t₀)^(t₁) (Ŝ(r)^c − S(r; θ)^c)² dr, for a summary function
  estimate Ŝ ≥ 0, a parametric family S ≥ 0 and a power c > 0 (MW §10.1, (10.1) for g with
  c = 1 and the K-contrast with a power b, recommended between 0.25 and 0.5; GG (5.38), p. 218;
  vL Definition 4.14, p. 121).
- **Existence of a minimum contrast estimate** (`exists_isMinOn_contrast`): on a nonempty
  compact parameter space, for t₀ ≤ t₁, c > 0, a family jointly continuous on Θ × [t₀, t₁] and a
  measurable estimate bounded on [t₀, t₁], the contrast attains its minimum. Route: dominated
  convergence makes D continuous, and `IsCompact.exists_isMinOn`. Signs need no hypothesis:
  for c > 0 the real power x ↦ x^c is continuous on all of ℝ, negative x included.

*Needs:* none beyond Mathlib.

### 7.2 Consistency

- **Consistency of minimum contrast estimates** (`tendsto_minimumContrast`): on a compact metric
  parameter space, for a nonnegative family jointly continuous on Θ × [t₀, t₁] (t₀ < t₁) and
  identifiable on [t₀, t₁], every sequence of minimisers of the contrasts of measurable
  estimates converging uniformly on [t₀, t₁] to S(·; θ₀) converges to θ₀. Route: the
  contrasts converge uniformly in θ to D_∞(θ) = ∫ (S(r; θ₀)^c − S(r; θ)^c)², whose unique zero is
  θ₀ by continuity and identifiability, and on a compact space the minimum is well separated;
  then MathematicalStatisticsAsymptotic §5.1 with Mₙ = −Dₙ, applied to Dirac laws.
- **Strong consistency.** Let the process satisfy the hypotheses of 4.5, and let S be a family
  on a compact metric Θ satisfying the hypotheses of `tendsto_minimumContrast` on
  [t₀, t₁] ⊆ [0, r₀], t₀ < t₁, with c > 0 and K = S(·; θ₀) on [t₀, t₁]. Then minimisers of the
  contrasts of the ratio translation-corrected K̂ along the dilates a_n W₀ converge to θ₀ almost
  surely (GG p. 218, after Heinrich; MW07 §8.2, p. 673). Route: K̂ is monotone in r, hence
  measurable; 4.5 and `tendsto_minimumContrast` pathwise.

*Needs:* 4.5, 7.1; MathematicalStatisticsAsymptotic §5.1.

### 7.3 Parametric families

- **The Thomas model.** Let Θ be a compact subset of (0, ∞)² containing (κ₀, σ₀), and let a
  process satisfy the hypotheses of 4.5 with K = `thomasK` κ₀ σ₀ on [t₀, t₁] ⊆ [0, r₀], t₀ < t₁.
  Then for c > 0 the minimum contrast estimators of (κ, σ) from K̂ converge to (κ₀, σ₀) almost
  surely (MW §10.1). Route: on Θ the family `thomasK` κ σ is jointly continuous, nonnegative for
  r ≥ 0 and, by `thomasK_injOn` and σ > 0, identifiable; then the strong consistency bullet.
- **The profile form of the Thomas g-contrast.** For the pair correlation contrast (10.1) with
  c = 1, the minimiser in κ for fixed σ² is κ̂ = A(σ²)/B(σ²), with A = ∫ e^(−r²/(2σ²))/(4πσ²)²
  and B = ∫ (ĝ − 1) e^(−r²/(4σ²))/(4πσ²), and σ̂² maximises B²/A when B > 0 (MW §10.1). Route: the
  contrast is a quadratic in 1/κ.
- **The log-Gaussian model.** For a planar log-Gaussian Cox process with covariance
  σ² exp(−(r/β)^δ), σ², β > 0 and a fixed δ ∈ (0, 2], fitting log g on [t₀, t₁] with
  0 ≤ t₀ < t₁ identifies (σ², β) (MW (10.2) and the text before it; vL Example 4.17, p. 122).
  Route: g = exp ∘ c (SpatialCoxAndClusterProcesses §3.2), and log c(r) = log σ² − (r/β)^δ at
  two distinct radii of [t₀, t₁], one of them positive, determines σ² and β; then 7.2.

*Needs:* 2.5, 7.2; SpatialCoxAndClusterProcesses §3.2.

**Checks.**

- Thomas, (κ, σ) = (25, 0.05), Ŝ = `thomasK` 25 0.05: D vanishes at the true parameter and
  D(30, 0.045) > 0, since the functions differ by 1.65 × 10⁻³ on [0.02, 0.1].
- Negative control: a family that is not identifiable on [t₀, t₁], such as S(r; θ) = θ₁θ₂ r², has
  a curve of minimisers, and minimisers need not converge.
- Negative control: t₀ = t₁ makes D ≡ 0, and every θ minimises; the hypothesis t₀ < t₁ is needed.
- Ŝ ≡ 1, S(θ, r) = θ, c = 1 on [0, 1]: D(θ) = (1 − θ)², 0.36 at θ = 0.4, minimised at θ = 1.
- Negative control for δ > 0 in the log-Gaussian model: at δ = 0, (r/β)^0 = 1 for r > 0, so
  c ≡ σ² e^(−1) on (0, ∞) and β is not identified.
- Negative control for 0 ≤ t₀ there: on [−1, 0] the only radius at which c is a covariance of
  distances is 0, and log c(0) = log σ² does not involve β.

## Downstream consumers

No roadmap consumes this one. Neighbouring roadmaps leave material to it by subject:
- SpatialCoxAndClusterProcesses names the summary statistics of point patterns and minimum
  contrast estimation as its consumers by subject, and lists the J-function of shot-noise Cox
  processes and the F- and G-functions of Neyman–Scott processes in its Beyond section.
- [InfiniteVolumeGibbsPointProcesses](../InfiniteVolumeGibbsPointProcesses/README.md) states the
  J-function identities of stationary Gibbs processes in product form without the definitions of
  Layer 3, and expects the ergodic consistency theorems of point pattern statistics to take ergodic
  limits as hypotheses, which its Layer 2 discharges; 4.5 is stated in that form.
- [PointProcessLikelihood](../PointProcessLikelihood/README.md) names composite likelihood and
  minimum contrast estimation as outside its scope; this roadmap owns minimum contrast estimation
  (Layer 7).

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Second-order measures.** Pair sums with the rectangle formula and the agreement with
   factorial powers; the second-order Campbell formula; the reduced second moment
   measure, its agreement with α₂^!, the reweighted stationarity of translation-invariant pair
   correlations and of stationary processes; invariance under thinning.
2. **K, L and g.** The definitions and the Palm interpretation; the isotropic formula; Poisson,
   reweighted Cox and log-Gaussian processes; the Thomas K-function and its identifiability.
3. **F, G and J.** The definitions and the Palm form of G; the Poisson values.
4. **Estimators.** The intensity estimator with its variance, the kernel estimator, the estimator
   of λ²; the translation-corrected estimator with both overlap conditions; ratio-unbiasedness;
   Ripley's estimator, its conditional mean and the unit-square threshold; consistency and its
   ergodic case.
5. **Marked K-functions.** The definitions and the Palm form, independent labelling and
   cross-type K, the translation estimator.
6. **Space–time K-functions.** The definition, the Cox formula and the separable case.
7. **Minimum contrast.** Existence, deterministic and strong consistency, the Thomas and
   log-Gaussian models.

The numbers are those of the layers above, and k.n names subsection n of Layer k.

**Not owned here.** The following are used, not built:
- the configuration space with its counts, vague topology and Borel structure, the intensity and
  the Campbell formula, factorial powers, factorial moment measures and product densities, the
  Poisson property with its void probabilities, Mecke formula, factorial moments and binomial
  form, independent thinning, the translation action, stationarity, α₂^! and its
  disintegration, ergodicity of the stationary Poisson process, the stationary Palm probability
  and the refined Campbell theorem: SpatialPointProcessFoundations §§1.1–1.2, 2.1, 4.1–4.2,
  5.1–5.4, 6.3, 7.1–7.4 and 8.1–8.2;
- the Cox property on windows and the product densities of Cox, reweighted, log-Gaussian and
  Thomas processes: SpatialCoxAndClusterProcesses §§1.1–1.2, 2.1, 3.2 and 5.3;
- second-order stationary fields and their covariance: SecondOrderRandomFields §§1.1 and 1.3;
- the determinantal test cases:
  [DeterminantalPointProcesses](../DeterminantalPointProcesses/README.md) §§2.2 and 7.3;
- the pointwise ergodic theorem along tempered Følner sequences:
  [GeometryOfNumbersAndQuadraticArithmetic](../GeometryOfNumbersAndQuadraticArithmetic/README.md)
  §4.2;
- the consistency of approximate maximisers:
  [MathematicalStatisticsAsymptotic](../MathematicalStatisticsAsymptotic/README.md) §5.1;
- Lebesgue measure on Euclidean space, the volume of balls, polar coordinates, product measures
  and variances: Mathlib.

**Scope boundaries.**
- Likelihood and Kutoyants' local asymptotic normality for point processes are
  PointProcessLikelihood's. Composite likelihood is owned by neither roadmap and is listed under
  Beyond.
- The J-function of infinite-volume Gibbs processes and the spatial ergodic theorems for counts
  and Palm sums along cubes are InfiniteVolumeGibbsPointProcesses'. The consistency theorem of
  4.5 takes the ergodic limits as hypotheses. Its ergodic case needs Palm-sum limits along
  dilates of a convex window, which that roadmap does not state; the route of 4.5 derives them,
  with the count limits as the case g = 1, from the tempered pointwise ergodic theorem of
  GeometryOfNumbersAndQuadraticArithmetic §4.2.
- The spherical contact distribution of a Boolean model is
  [RandomClosedSetsAndBooleanModels](../RandomClosedSetsAndBooleanModels/README.md)'; at
  point grains it is the empty-space function F of 3.1.
- The Strauss and area-interaction models are
  [FiniteGibbsPointProcesses](../FiniteGibbsPointProcesses/README.md)' (§§4.1 and 4.3); their
  summary statistics, the J-function included, are not computed here.

## Exact supplier contracts

### From [SpatialPointProcessFoundations](../SpatialPointProcessFoundations/README.md)

Consumed by name, from Tau Ceti (see [From Tau Ceti and Mathlib](#from-tau-ceti-and-mathlib)):
- §1.1: `IsIntegerValued`;
- §2.1: `intensity`;
- §5.1: `IsPoissonRandomMeasure`.

Consumed by name, as local copies in `Suggested.lean`, in this roadmap's namespace:
- §1.1: `LocallyFiniteMeasure`, `PointMeasure`, `PointMeasure.toLocallyFinite` and
  `PointMeasure.count`;
- §1.2: the vague topology and the Borel structures;
- §4.1: `factorialMeasure`;
- §4.2: `factorialMomentMeasure` and `IsProductDensity`;
- §5.1: `IsPoissonPointProcess`;
- §7.1: `E`, `unitCube`, the translation action on `PointMeasure` with its supporting lemma
  `map_sub_add_eq_map_map_sub`, and `IsStationary`;
- §7.2: `intensityDensity`;
- §7.3: `reducedSecondFactorialMomentMeasure`;
- §8.1: `palmProbability`.

Consumed in prose, as stated there:
- §2.1: the Campbell formula (4.1, 5.3);
- §4.1: the measurability of factorial powers (1.2);
- §5.2: the void probabilities of a Poisson process (3.2);
- §5.1: the Poisson property, which forces a probability measure and a locally finite
  intensity (2.3, 3.2);
- §5.3: the Mecke equation and the factorial moment measures Λⁿ of a Poisson process (2.3, 3.2,
  4.1);
- §5.4: the binomial form of a Poisson process given its count in a window (4.4);
- §6.3: the factorial moment measures of an independent thinning (1.4);
- §7.3: the disintegration of α₂ of a stationary, locally square-integrable process (1.3);
- §1.2: the Polish space of point measures (4.5);
- §7.4: ergodicity under translations, Mathlib's `ErgodicVAdd`, and the ergodicity of the
  stationary Poisson process (4.5);
- §8.2: the refined Campbell theorem (4.5, 5.1).

### From [SpatialCoxAndClusterProcesses](../SpatialCoxAndClusterProcesses/README.md)

- §1.1, as a local copy: `IsCoxOnWindows`.
- §1.2, in prose: the product densities of a Cox process with a directing density (6.2).
- §2.1, §3.2 and §5.3, in prose: the pair correlations of reweighted, log-Gaussian and Thomas
  processes (2.4, 2.5, 6.2, 7.3).

### From [SecondOrderRandomFields](../SecondOrderRandomFields/README.md)

- §1.1, from Tau Ceti: `IsSecondOrderField`.
- §1.3, as local copies: `IsSecondOrderStationary` and `stationaryCov`.

### From [DeterminantalPointProcesses](../DeterminantalPointProcesses/README.md)

- §§2.2 and 7.3, in prose: the pair correlation of a determinantal process and the Gaussian
  model, as test cases (2.5).

### From GeometryOfNumbersAndQuadraticArithmetic

- §4.2, in prose: tempered Følner sequences and the pointwise ergodic theorem along them for a
  measure-preserving action of a locally compact second-countable group, with limit the
  conditional expectation on the invariant σ-algebra (4.5).

### From [MathematicalStatisticsAsymptotic](../MathematicalStatisticsAsymptotic/README.md)

- §5.1, in prose: the consistency of approximate maximisers under uniform convergence and a
  well-separated maximum (7.2).

### From Tau Ceti and Mathlib

- Tau Ceti: `MeasureTheory.Measure.IsIntegerValued`
  (`TauCeti/MeasureTheory/Measure/IntegerValued/Basic.lean`), `MeasureTheory.Measure.intensity`
  (`TauCeti/Probability/RandomMeasure/Intensity.lean`), `TauCeti.Probability.IsPoissonRandomMeasure`
  (`TauCeti/Probability/PointProcess/Poisson/Basic.lean`) and `TauCeti.IsSecondOrderField`
  (`TauCeti/Probability/RandomField/Basic.lean`), with the bodies that
  SpatialPointProcessFoundations §§1.1, 2.1 and 5.1 and SecondOrderRandomFields §1.1 give them. The
  pinned Tau Ceti also has carriers `TauCeti.LocallyFiniteMeasure` and `TauCeti.PointMeasure` on the
  same underlying types, with the vague topology and with the σ-algebras generated by
  evaluations, which the library does not identify with the Borel σ-algebras of that topology; this
  roadmap uses the carriers of SpatialPointProcessFoundations §§1.1–1.2, whose measurable
  structures are the Borel structures of the vague topology.
- Mathlib: product measures, densities, `EuclideanSpace.volume_closedBall`,
  `integral_fun_norm_addHaar`, `measurePreserving_homeomorphUnitSphereProd`,
  `IsCompact.exists_isMinOn`, `variance` and uniform convergence on a set.

## Beyond this roadmap

- Variances and central limit theorems for K̂ and for the minimum contrast estimator (Heinrich;
  Guan and Sherman; MW07 §8.2).
- Ohser's isotropic estimator with denominator |W_(r)| (IPSS (4.3.28), p. 229; CSKM (4.111),
  p. 148) and border-corrected estimators of F and G.
- Kernel estimators of the pair correlation function and their bias.
- Inhomogeneous F-, G- and J-functions, and directional K-functions (MW (4.7)).
- Space–time estimators such as the inhomogeneous estimator D (11.7), p. 217, which also counts
  only the points that follow in time, and tests of second-order separability.
- Composite-likelihood and Palm-likelihood estimation of cluster models, which neither this
  roadmap nor PointProcessLikelihood owns.

## Prior formalization

[lean-MSSS](https://github.com/bjbraams/lean-MSSS) (commit 6826ba2) has a module
MSSS/GibbsPointProcesses/SummaryStatistics.lean, on its own carrier of finite point sums rather
than point measures. It proves, checked with print-axioms (propext, Classical.choice and
Quot.sound only):
- 4.1: the mean and variance of the intensity estimator (MSSS intensity_estimator);
- 3.2: the empty-space function of a Poisson process, with G = F and J = 1, for its Palm
  distribution (MSSS emptySpace_poisson).

Stated there with `sorry`: the unbiasedness of the translation-corrected and Ripley estimators,
the uniform consistency of the translation-corrected estimator and the J-function of Gibbs
processes.

Related libraries: Mathlib has Lebesgue measure on Euclidean space, the volume of balls and
polar coordinates for radial functions. No Mathlib file or open Mathlib pull request concerns
summary statistics of point processes.

## References

The locators refer to these editions; page numbers are printed page numbers.

- S. N. Chiu, D. Stoyan, W. S. Kendall and J. Mecke, *Stochastic Geometry and its Applications*,
  3rd ed., Wiley, 2013.
- P. J. Diggle, *Statistical Analysis of Spatial and Spatio-Temporal Point Patterns*, 3rd ed.,
  CRC Press, 2014.
- C. Gaetan and X. Guyon, *Spatial Statistics and Modeling*, Springer, 2010.
- J. Illian, A. Penttinen, H. Stoyan and D. Stoyan, *Statistical Analysis and Modelling of
  Spatial Point Patterns*, Wiley, 2008.
- M. N. M. van Lieshout, *Markov Point Processes and their Applications*, Imperial College Press,
  2000.
- M. N. M. van Lieshout, *Theory of Spatial Statistics*, CRC Press, 2019.
- J. Møller and R. P. Waagepetersen, *Statistical Inference and Simulation for Spatial Point
  Processes*, Chapman & Hall/CRC, 2004.
- J. Møller and R. P. Waagepetersen, Modern statistics for spatial point processes, *Scand. J.
  Statist.* 34 (2007), 643–684.
- B. D. Ripley, Modelling spatial patterns, *J. R. Statist. Soc. B* 39 (1977), 172–212.
