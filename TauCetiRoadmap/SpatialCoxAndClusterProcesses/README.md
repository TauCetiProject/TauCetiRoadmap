# Roadmap: spatial Cox and cluster processes

**Summary.** A Cox process is a Poisson process whose intensity is itself random. Conditionally
on a random measure Λ, its points form a Poisson process with intensity Λ. When Λ has a random
density Z, the moments of Z become the product densities of the process. This roadmap builds the
second-order theory of the Cox and cluster models of spatial statistics on that observation:
- Cox processes in a finite-window form, tied to the joint-law form through the Poisson kernel,
  with the Laplace functional, construction from any director, identifiability, void
  probabilities, product densities, mixed second moments of counts, the variance of linear
  statistics, thinning, stationarity, mixing and Palm distributions;
- Cox processes directed by random fields: reweighted stationary fields, χ² fields, two-phase
  fields and mixed Poisson processes;
- log-Gaussian Cox processes: product densities of every order, the stationary form,
  identifiability of the law, stationarity, the lower bound for isotropic
  pair correlations, the tilted field behind the Palm distributions, and ergodicity;
- shot-noise Cox processes: the moments of every order of the shot-noise field, local
  integrability, product densities, the Laplace functional and the stationary case;
- Poisson cluster processes with their existence criterion, Laplace functional and second
  factorial moment measure, Neyman–Scott processes with the Thomas and Matérn cluster kernels,
  the planar lens area, and the pair correlation of cluster processes with random cluster sizes.

Three of its theorems show the kind of statement it proves. Two Cox processes on a locally compact
Polish space have the same law if and only if their directing random measures do. A
log-Gaussian Cox process on ℝᵈ, directed by exp(Y) times Lebesgue measure for a Gaussian field Y
with continuous paths, is stationary if and only if Y is second-order stationary. For d ≥ 1, if
the field Y is jointly measurable and second-order stationary and its stationary covariance tends
to 0 at infinity, the log-Gaussian Cox process is mixing and ergodic under translations.

The roadmap is a synthesis of several sources: the books of Møller and Waagepetersen, Last and
Penrose, Daley and Vere-Jones, Kallenberg, van Lieshout, Chiu, Stoyan, Kendall and Mecke, Illian,
Penttinen, Stoyan and Stoyan, and Diggle, and the papers of Møller, Syversveen and Waagepetersen
on log-Gaussian Cox processes and of Møller and Waagepetersen on modern spatial point process
modelling (see [References](#references)).

Three other roadmaps are nearest.
- [SpatialPointProcessFoundations](../SpatialPointProcessFoundations/README.md) supplies the
  configuration space, counts, intensities, Laplace functionals and the determination of laws, Palm
  kernels, factorial moment measures and product densities, the Poisson random measure with its law,
  Laplace functional and Mecke equations, mapping, marking and thinning, and translation and
  stationarity on Euclidean space, and lists Cox and Poisson cluster processes as outside its
  scope. This roadmap builds them on those carriers, in the window form and in the joint-law form
  with the Poisson kernel.
- [SecondOrderRandomFields](../SecondOrderRandomFields/README.md) supplies Gaussian fields with
  given mean and covariance, strict and second-order stationarity, and the lower bound for
  isotropic correlations.
- [ClassicalErgodicTheory](../ClassicalErgodicTheory/README.md) supplies the passage from mixing
  to ergodicity.

Headlines that restate a source result cite a theorem, definition, section or equation number
with its printed page; corollaries and adaptations carry a proof route.

`Suggested.lean` states the headlines below that carry a Lean name, against the pinned Mathlib
and Tau Ceti. Each is stated with every conclusion the README attaches to it, together with the
definitions those statements need. It is not an exhaustive acceptance test. The other headlines
are targets of the same standing, stated in prose.

Suggested home: `TauCeti/Probability/PointProcess/Cox/`.

## How to read the build

Layer 1 states the Cox property on finite families of bounded windows, jointly with the
director, and identifies it with the joint-law form through the Poisson kernel λ ↦ Π_λ. From
that it derives the facts that Layers 2–5 use: the Laplace functional, the construction of a Cox
process from any locally finite director, identifiability of the law, the void probabilities,
and the product densities `𝔼 ∏ᵢ Z(xᵢ)` when the director has a density Z. Two count identities
follow: the mixed second moment of counts and the variance of a linear statistic. Thinning
follows, and the layer ends on `E` d with the Laplace-functional criterion for mixing and the
transfer of stationarity, mixing and Palm distributions between a Cox process and its director.

Each model of Layers 2–5 is then a computation of the moments of its directing field, inserted
into Layer 1. For fields built from Gaussian fields (Layers 2 and 3) the moments are Gaussian
moment formulas. For shot-noise fields (Layers 4 and 5) they are the moment formulas of a Poisson
random measure, through the Campbell formula and the Mecke equations of
SpatialPointProcessFoundations. Layer 3 also needs a stationarity argument. Stationarity of a
log-Gaussian Cox process is equivalent to second-order stationarity of its field for fields with
continuous paths; without continuity the equivalence can fail (3.3), since product densities are
determined only almost everywhere. Layer 5
also defines Poisson cluster processes, and identifies the Neyman–Scott Cox process of 5.1 with
one of them.

The layers are in build order. Layers 2, 3 and 4 need only Layer 1 and the suppliers, and
Layer 5 needs Layer 4.

## Conventions

These are fixed for every target. A statement that departs from them is a different target.

- **Namespace.** The implementation is in the namespace TauCeti, with `MeasureTheory` and
  `ProbabilityTheory` opened. `Suggested.lean` states the prototypes in the namespace
  `TauCetiRoadmap.SpatialCoxAndClusterProcesses`, with its local copies of supplier definitions
  in the same namespace.
- **Space.** S is a locally compact Polish space with its Borel σ-algebra, and the stationary
  theory is on `E` d, Euclidean d-space with Lebesgue measure. A bounded window is a measurable
  set with compact closure, as in SpatialPointProcessFoundations.
- **Carriers.** A point process is a measurable map N from a probability space into
  SpatialPointProcessFoundations' `PointMeasure` (§1.1), and a directing random measure is a
  measurable map Λ into its `LocallyFiniteMeasure`. Counts are `PointMeasure.count`, in `ℕ∞`.
  Random measures that need not be locally finite, such as the Poisson measure Φ of centres and
  weights of a shot-noise field, are maps into `Measure`.
- **Poisson random measures** are `IsPoissonRandomMeasure` P N Λ (SpatialPointProcessFoundations
  §5.1): independent Poisson counts on disjoint sets of finite intensity and almost surely
  infinite counts on sets of infinite intensity; `IsPoissonPointProcess` is the same property on
  the point-measure carrier. Laplace functionals are `laplaceFunctional` P N f, the mean of
  `expNeg (∫ f dN)`, where `expNeg` x is `e^(−x)` with `expNeg ∞ = 0` (§§2.2 and 5.2 there).
- **Cox processes.** `IsCoxOnWindows` P Λ N asks that Λ and N be measurable and that for every
  finite family of pairwise disjoint bounded windows A₁, …, Aₙ, all counts k, and every
  measurable set C of locally finite measures, P(Λ ∈ C, N(Aᵢ) = kᵢ for all i) is the integral
  over {Λ ∈ C} of ∏ᵢ Poisson(Λ(Aᵢ))({kᵢ}). This is the finite-dimensional form of Last–Penrose
  (13.4), p. 129. By 1.1 it is the joint-law form `P.map (Λ, N) = P.map Λ ⊗ₘ κ` for the Poisson
  kernel κ.
- **Directing densities.** A director with density is stated as the almost sure identity Λ =
  μ.withDensity Z for a σ-finite reference measure μ and a jointly measurable Z : S → Ω → `ℝ≥0∞`;
  every statement with a directing density assumes μ σ-finite. A real field enters through
  `ENNReal.ofReal`, for instance Z = `ENNReal.ofReal` ∘ exp ∘ Y for a log-Gaussian Cox process. The
  hypothesis says that Λ is locally finite, so it includes the local integrability of Z.
- **Product densities.** `IsProductDensity` P N μ n ρ (SpatialPointProcessFoundations §4.2)
  asks that ρ be measurable and that the nth factorial moment measure `factorialMomentMeasure`
  P N n be ρ · μⁿ. For ρ with finite integrals over compact sets this is equivalent to the count
  form `𝔼 ∏ⱼ N(Bⱼ)^(nⱼ) = ∫ ρ dμⁿ` over the product of the windows, for pairwise disjoint bounded
  windows Bⱼ with nⱼ indices assigned to Bⱼ (the window form of §4.2 there; MW Definition 4.3 for
  n = 2).
- **No junk values.** Moments and densities are in `ℝ≥0∞`, and integrals of nonnegative
  functions are lower Lebesgue integrals, so they hold without integrability hypotheses. The pair
  correlation `pairCorrelationOf` uses the convention a/0 = 0, that is, g = 0 where ρ(x)ρ(y) = 0,
  as MW Definition 4.4 does. The bare quotient in `ℝ≥0∞` agrees with it except where
  ρ₂ ≠ 0 = ρ(x)ρ(y), where it is ∞; for a product density that set is μ²-null, and the convention
  makes the value there independent of the representative of ρ₂. Where ρ(x)ρ(y) = ∞ both give 0,
  since a/∞ = 0 in `ℝ≥0∞` even for a = ∞; so a statement g = 1 + … or g ≥ 1 assumes
  0 < ρ(x)ρ(y) < ∞. A Bochner integral, a variance
  or a covariance appears only where a hypothesis makes the integrand integrable: a Gaussian,
  second-order or {0, 1}-valued field, or square integrability in 1.3.
- **Gaussian fields.** A Gaussian field is Mathlib's `IsGaussianProcess`. Its mean and covariance
  are P[Y x] and cov[Y x, Y y; P], which are finite. Stationarity is SecondOrderRandomFields'
  `IsSecondOrderStationary` and `IsStrictlyStationary`, with `stationaryCov` Y P h = Cov(Y(h),
  Y(0)).
- **Stationarity of point processes.** `IsStationary` P N (SpatialPointProcessFoundations §7.1)
  asks that the law of N be invariant under the translations x +ᵥ ξ, with (x +ᵥ ξ)(B) = ξ(B + x);
  for a directing measure, stationarity is `VAddInvariantMeasure` of the law of Λ under the same
  action on `LocallyFiniteMeasure`. Mixing is the limit P(N ∈ A, x +ᵥ N ∈ B) → P(N ∈ A)P(N ∈ B)
  as x leaves compact sets, the mixing of
  [ClassicalErgodicTheory](../ClassicalErgodicTheory/README.md) §1.3. For d = 0 the filter
  `cocompact` is trivial and every action is mixing, so statements that pass from mixing to
  ergodicity assume d ≥ 1.
- **Poisson cluster processes.** `IsPoissonClusterProcess` P N Λ K asks for a Poisson random measure
  M on pairs (centre, cluster) in S × `PointMeasure` S with intensity Λ ⊗ K, for a kernel K of
  cluster laws, such that N is the superposition of the clusters of M, the bind of M along the
  projection to the cluster. By the marking theorem of SpatialPointProcessFoundations §6.2 this is
  a Poisson process of centres with intensity Λ whose points carry independent clusters with laws
  K(c, ·).
- **Locators** are (source, item, printed page) in the editions under
  [References](#references). MW is Møller–Waagepetersen (2004), MW07 is Møller–Waagepetersen
  (2007), MSW is Møller–Syversveen–Waagepetersen, LP is Last–Penrose, DVJ1 and DVJ2 are the two
  volumes of Daley–Vere-Jones, K is Kallenberg, vL is van Lieshout, CSKM is
  Chiu–Stoyan–Kendall–Mecke, IPSS is Illian–Penttinen–Stoyan–Stoyan and D is Diggle. The
  edition of MW used here has no printed page numbers, so MW is cited by item number alone.

## Layer 1: Cox processes on bounded windows

### 1.1 The Cox property on windows

- `IsCoxOnWindows` P Λ N is the definition of the Conventions (LP Definition 13.5 and (13.4),
  p. 129; MW Definition 5.1; CSKM (5.25), p. 166).
- **The Poisson kernel** (`exists_poissonPointKernel`): there is a kernel κ from
  `LocallyFiniteMeasure` S to `PointMeasure` S such that κ(λ) is the law of a Poisson process
  with intensity λ for every λ, and any two such kernels are equal (LP Lemma 13.4, p. 129). Each
  κ(λ) is then a probability measure. Route: the fibres are the Poisson laws of
  SpatialPointProcessFoundations §5.1, unique by the uniqueness of Poisson laws there and the
  determination of laws by joint count laws (§2.2 there). Measurability in λ: the count events
  {ξ(A₁) = k₁, …, ξ(Aₙ) = kₙ} over bounded windows A₁, …, Aₙ, not necessarily disjoint, form a
  π-system that generates the σ-algebra of point measures (§1.2 there). Each is the finite
  disjoint union, described in the next bullet, of count events over pairwise disjoint cells, on
  which κ(λ) is a product of Poisson probabilities; so λ ↦ κ(λ)(·) is measurable on the π-system,
  and the π–λ theorem extends measurability to every event.
- **The joint-law form** (`isCoxOnWindows_iff_map_eq_compProd`): for measurable Λ and N and the
  Poisson kernel κ, `IsCoxOnWindows` P Λ N holds iff `P.map (Λ, N) = P.map Λ ⊗ₘ κ`, the
  finite-window form of LP (13.3)–(13.5), p. 129. Route: both sides of each window identity are
  the masses of the two joint laws on {Λ ∈ C} × {N(A₁) = k₁, …, N(Aₙ) = kₙ}. For the converse,
  take the same sets with bounded windows A₁, …, Aₙ that need not be disjoint. They form a
  π-system containing the whole space, and it generates the product σ-algebra, because the counts
  on bounded windows generate that of point measures (SpatialPointProcessFoundations §1.2). Let
  B₁, …, Bₘ be the nonempty cells of the partition of A₁ ∪ … ∪ Aₙ generated by the windows;
  they are pairwise disjoint bounded windows, and each lies in some Aᵢ. The event
  {N(Aᵢ) = kᵢ for all i} is the disjoint union, over the vectors l ∈ ℕᵐ with
  ∑ over Bⱼ ⊆ Aᵢ of lⱼ = kᵢ for every i, of {N(Bⱼ) = lⱼ for all j}. There are finitely many such
  l, since lⱼ ≤ kᵢ whenever Bⱼ ⊆ Aᵢ. Summing the window identities for the cells over these l
  gives equal masses on the π-system, and two finite measures that agree on a generating
  π-system containing the whole space are equal.
- **Laplace functional** (`laplaceFunctional_of_isCoxOnWindows`): for measurable f ≥ 0, the
  Laplace functional of N at f is that of Λ at `1 − expNeg ∘ f`, that is,
  `𝔼 exp(−∫ f dN) = 𝔼 exp(−∫ (1 − e^(−f)) dΛ)` (LP (13.11) in the proof of Theorem 13.7, p. 131;
  DVJ1 Proposition 6.2.II, (6.2.3), p. 170). Route: by the joint-law form, given Λ = λ the law of
  N is κ(λ), whose Laplace functional is the Poisson one (SpatialPointProcessFoundations §5.2);
  integrate over the law of Λ.
- **Construction** (`exists_isCoxOnWindows`): for every law ν on `LocallyFiniteMeasure` S there
  is a Cox pair on `LocallyFiniteMeasure` S × `PointMeasure` S whose director has law ν (LP,
  p. 130, after (13.5)). Route: the law ν ⊗ κ, with the two projections, and the joint-law form.
- **Identifiability** (`map_eq_iff_of_isCoxOnWindows`): two Cox processes have the same law iff
  their directors do (LP Theorem 13.7, p. 131). Route: by the joint-law form the law of N is the
  mixture of κ over the law of Λ, which gives one direction. Conversely, the Laplace functional at
  f = −log(1 − v) gives that of Λ at every measurable v with values in [0, 1); then t v for
  t ∈ [0, 1] determines the law of ∫ v dΛ, as in the proof of LP Theorem 13.7, monotone
  convergence extends this to every v ≥ 0, and the Laplace functional determines the law
  (SpatialPointProcessFoundations §2.2).
- **Void probabilities** (`measure_count_eq_zero_of_isCoxOnWindows`): for every measurable B,
  bounded or not, P(N(B) = 0) is the mean of `expNeg (Λ(B))`, which is 0 where Λ(B) = ∞
  (MW §5.2). Route: the Laplace functional at f equal to ∞ on B and 0 elsewhere, where
  `expNeg (∫ f dN)` is the indicator of {N(B) = 0} and `1 − expNeg ∘ f` is the indicator of B.

*Needs:* SpatialPointProcessFoundations §§1.1–1.2, 2.2 and 5.1–5.2.

**Checks.**

- Λ deterministic: `IsCoxOnWindows` is the Poisson property of SpatialPointProcessFoundations
  §5.1 restricted to bounded windows.
- Λ deterministic: the void probability is `expNeg (Λ(B))`, the Poisson void probability of
  SpatialPointProcessFoundations §5.2.
- Λ = X · Lebesgue on [0, 1] with X ~ Gamma(a, scale b): P(N[0, 1] = 0) = `𝔼 e^(−X)` =
  `(1 + b)^(−a)`, which is 0.16 for a = 2, b = 1.5.
- The same director at f = t on [0, 1] and 0 elsewhere: the Laplace functional is
  `(1 + b(1 − e^(−t)))^(−a)` = 0.32463 at t = 0.7 (Monte Carlo: 0.32482).
- Negative control for identifiability: the director (𝔼X) · Lebesgue has the same intensity 3 as
  X · Lebesgue, but Var N[0, 1] is 3 for it and 7.5 for X · Lebesgue; equal intensities do not
  give equal laws.
- Negative control for the joint clause {Λ ∈ C}: let N′ have the Cox law of N but be independent
  of Λ. Every window identity with C = all measures holds for (Λ, N′), but at C = {X ≤ 1},
  A₁ = [0, 1] and k₁ = 0 the left side is P(X ≤ 1) `𝔼 e^(−X)` = 0.0231 and the right side is
  `𝔼[e^(−X); X ≤ 1]` = 0.0794 (a = 2, b = 1.5).
- Negative control: B with Λ(B) = ∞ almost surely. The void probability is 0, which the formula
  gives only because `expNeg ∞ = 0`; the real expression exp(−toReal ∞) = 1 would be wrong.

### 1.2 Product densities

- Product densities are `IsProductDensity` of the Conventions. For σ-finite μ two nth product
  densities agree μⁿ-almost everywhere, by the uniqueness of densities
  (`MeasureTheory.withDensity_eq_iff_of_sigmaFinite`).
- `pairCorrelationOf` ρ ρ₂ x y is ρ₂(x, y)/(ρ(x)ρ(y)) where ρ(x)ρ(y) ≠ 0, and 0 elsewhere (MW
  Definition 4.4). Where ρ(x)ρ(y) = ∞ the quotient is 0 in `ℝ≥0∞`, whatever ρ₂(x, y) is.
- **Product densities of a Cox process** (`isProductDensity_of_isCoxOnWindows`): if Λ has
  density Z with respect to a σ-finite μ, then for every n the function x ↦ 𝔼 ∏ᵢ Z(xᵢ) is an nth
  product density of N (MW (5.3) for n = 1 and (5.4) for n = 2; CSKM (5.33), p. 169, and LP
  (13.10), p. 131, for every n in the form αₙ = 𝔼 Λⁿ). Route: given Λ = λ the factorial moment
  measures are those of the Poisson law κ(λ), namely λⁿ (SpatialPointProcessFoundations §5.3), so
  αₙ = 𝔼 Λⁿ; and Λⁿ = (∏ᵢ Z(xᵢ)) μⁿ, so Tonelli gives αₙ = (𝔼 ∏ᵢ Z(xᵢ)) μⁿ.

*Needs:* 1.1; SpatialPointProcessFoundations §§4.2 and 5.3.

**Checks.**

- n = 0: α₀ is the unit mass on the empty tuple, and ρ₀ = 𝔼 1 = 1.
- Poisson process with intensity function ρ: ρ₂(x, y) = ρ(x)ρ(y), so `pairCorrelationOf` gives
  g = 1 where 0 < ρ(x)ρ(y) < ∞.
- Negative control for the finiteness clause: at a point with ρ(x) = ∞ the Poisson value
  ρ₂(x, y) = ρ(x)ρ(y) is ∞ for ρ(y) > 0, and `pairCorrelationOf` gives ∞/∞ = 0, not 1.
- Mixed Poisson, Z = X constant in space: ρ = 𝔼X, ρ₂ = 𝔼X², and g = 𝔼X²/(𝔼X)². For X ~ Gamma(a, b),
  g = 1 + 1/a = 1.5 at a = 2 (Monte Carlo: 1.4994).
- Negative control for the normalisation: an inhomogeneous Poisson process with ρ(x) = 1 and
  ρ(y) = 2 has ρ₂(x, y) = 2 and g(x, y) = 1; dividing by ρ(x)² instead of ρ(x)ρ(y) would give 2.
- Negative control for the convention a/0 = 0, on a representative: at a point with ρ(x) = 0 and
  ρ₂(x, x) = 1, `pairCorrelationOf` gives 0, the bare quotient in `ℝ≥0∞` gives ∞ and the Poisson
  convention g = 1 gives 1. Where ρ₂(x, y) = 0 as well, the bare quotient is 0/0 = 0 in `ℝ≥0∞`
  too.

### 1.3 Second moments of counts

- **Mixed second moments** (`lintegral_count_mul_count_of_isCoxOnWindows`): for measurable A and
  B, bounded or not, 𝔼[N(A)N(B)] = ∫ over A ∩ B of 𝔼Z dμ plus ∫ over A × B of 𝔼[Z(x)Z(y)], in
  `ℝ≥0∞`. Route: N(A)N(B) = N⁽²⁾(A × B) + N(A ∩ B), the measure identity N ⊗ N = N⁽²⁾ plus the
  diagonal image of N; then 1.2 with n = 1 and n = 2.
- **Variance of linear statistics** (`variance_integral_of_isCoxOnWindows`): let ν be the
  intensity of Λ and u ∈ L¹(ν). Then the linear statistic ∫ u dN is square integrable iff ∫ u dΛ is
  and u ∈ L²(ν), and then Var ∫ u dN = ∫ u² dν + Var ∫ u dΛ (LP Proposition 13.6, (13.8), p. 130).
  For u the indicator of a measurable set B with ν(B) < ∞ and 𝔼Λ(B)² < ∞ it gives the count
  variance Var N(B) = ν(B) + Var Λ(B).

*Needs:* 1.2; the Campbell formula of SpatialPointProcessFoundations §2.1.

**Checks.**

- Mixed Poisson with X ~ Gamma(2, scale 1.5) on [0, 1]: Var N[0, 1] = 𝔼X + Var X = 3 + 4.5 = 7.5
  (Monte Carlo: 7.480).
- The same process with u(x) = x: Var ∫ u dN = 𝔼X/3 + Var X/4 = 2.125 (Monte Carlo: 2.111).
- A = B gives 𝔼N(A)² = 𝔼Λ(A) + 𝔼Λ(A)², the second moment of a mixed Poisson variable.
- Negative control: the square-integrability of ∫ u dΛ cannot be dropped. With X of infinite
  variance and u = 1 on [0, 1], 𝔼X < ∞ but ∫ u dN is not square integrable, and the formula has
  no finite right side.

### 1.4 Thinning

- **Pair correlation of an independent thinning.** Let N have σ-finite intensity, first and
  second product densities ρ and ρ₂, and be thinned independently with retention probabilities
  p(x). The pair correlation of the thinned process equals that of N where p(x)p(y) > 0 and is 0
  elsewhere (MW Proposition 4.2; CSKM (5.2), p. 159, and (5.5)–(5.6), p. 160). Route: by
  SpatialPointProcessFoundations §6.3 the product densities of the thinning are ∏ᵢ p(xᵢ) ρₙ(x);
  then the convention a/0 = 0.
- **Random-field thinning of a Cox process.** Let (Λ, N) be a Cox pair, U a random element of a
  measurable space E independent of (Λ, N), and p : S × E → [0, 1] jointly measurable, and put
  Π(x) = p(x, U). Thin N with fresh marks: conditionally on (Λ, U) = (λ, u), the marked process
  is a Boolean marking of N with retention probability p(·, u), in the sense of
  SpatialPointProcessFoundations §6.2. The retained points form a Cox process directed by Π · Λ,
  so with directing density ΠZ when Λ = Zμ (MW Example 5.2; LP Exercise 13.8, pp. 134–135, for
  deterministic Π). For N Poisson its intensity and second product density are those of CSKM
  (5.5) and (5.7)–(5.9), p. 160, the second product density being (k(r) + p̄²) times that of N by
  (5.8) for stationary Π with mean p̄ and covariance k, and (5.10)–(5.11), p. 162, for Π the
  indicator of a random closed set U, with p(x, F) the indicator of {x ∈ F}. Route: condition on
  (Λ, U). Since U is independent of (Λ, N), given (Λ, U) = (λ, u) the process N is Poisson with
  intensity λ, by the joint-law form of 1.1, and the thinning theorem of
  SpatialPointProcessFoundations §6.3 makes the retained points Poisson with intensity p(·, u) λ.
  The director Π · Λ is a measurable function of (Λ, U), so this is the joint-law form of 1.1 for
  it.

*Needs:* 1.1–1.2; SpatialPointProcessFoundations §§6.2–6.3.

**Checks.**

- p = 1/2 everywhere: the intensity halves and g is unchanged.
- Negative control for the independence clause: let N be Poisson with Lebesgue intensity on
  [0, 1], Z = 1, and Π(x) the indicator that N has a point at x. Each Π(x) is almost surely 0, so
  Π is independent of N as a random element of [0, 1]^[0, 1] with the product σ-algebra; yet the
  thinning keeps every point, so the thinned process is N, while ΠZ = 0 almost everywhere directs
  the empty process. This Π is not p(·, U) for any U independent of (Λ, N).
- Negative control: a source statement that g is invariant under thinning needs the qualifier
  p(x)p(y) > 0. With p = 0 on a set D, the thinned g is 0 on D × D, not g.

### 1.5 Stationarity, mixing and Palm distributions

- **Stationarity** (`isStationary_iff_of_isCoxOnWindows`): a Cox process on `E` d is stationary
  iff the law of its director is translation invariant (DVJ2 Example 12.1(c), pp. 181–182, and
  Exercise 12.1.4, p. 192). Route: (x +ᵥ Λ, x +ᵥ N) is again a Cox pair, so identifiability (1.1)
  gives P.map (x +ᵥ N) = P.map N iff P.map (x +ᵥ Λ) = P.map Λ.
- **Laplace-functional criterion for mixing** (`mixing_iff_tendsto_laplaceFunctional`): a
  random measure Λ on `E` d whose law is translation invariant is mixing iff
  `𝔼 exp(−∫ g₁ dΛ − ∫ g₂ d(x +ᵥ Λ)) → L[g₁] L[g₂]` as x leaves compact sets, for all measurable
  bounded g₁, g₂ ≥ 0 vanishing off a compact set, where L is the Laplace functional of Λ (DVJ2
  Proposition 12.3.VI(a)(iii), (12.3.8), p. 210). Route: mixing gives the limit, since
  exp(−∫ g dΛ) is a bounded measurable function of Λ. Conversely, the limit at t₁g₁ and t₂g₂,
  t₁, t₂ ≥ 0, gives the convergence of the joint Laplace transforms of the masses
  (Λ(Aⱼ))ⱼ, (Λ(Bₖ + x))ₖ on bounded windows, hence of their joint laws, to the product laws;
  the cylinder events of finitely many masses generate the σ-algebra
  (SpatialPointProcessFoundations §1.2), and translation invariance extends the limit from them to
  all events, by approximation in the law of Λ uniformly in x.
- **The criterion for point processes.** A point process N on `E` d whose law is translation
  invariant is mixing iff `G[h₁ S_x h₂] → G[h₁] G[h₂]` as x leaves compact sets, for measurable
  h₁, h₂ with values in [0, 1] and 1 − hᵢ vanishing off a compact set, where
  `G[h] = 𝔼 exp(∫ log h dN)` is the probability generating functional and S_x h is the
  translate of h matching x +ᵥ N (DVJ2 Proposition 12.3.VI(b)(iii), (12.3.11), p. 210). Here
  log 0 = −∞ and exp(−∞) = 0, so G[h] is the Laplace functional of N at the `ℝ≥0∞`-valued
  function −log h, which is ∞ where h = 0 and may be unbounded near such points, and a point of N
  where h = 0 makes exp(∫ log h dN) vanish. Route: if N is mixing, ξ ↦ exp(∫ log h dξ) is a
  measurable function of ξ with values in [0, 1], and mixing passes from events to bounded
  measurable functions by uniform approximation with simple functions, which gives the limit for
  every such h. Conversely, the limit at h = e^(−g), for measurable g ≥ 0 bounded and vanishing
  off a compact set, is the criterion of the previous bullet for N as a random measure through
  `PointMeasure.toLocallyFinite`, which carries the topology and the Borel structure of point
  measures (SpatialPointProcessFoundations §1.2).
- **Mixing** (`mixing_iff_of_isCoxOnWindows`): a stationary Cox process on `E` d is mixing iff
  the law of its director is (DVJ2 Proposition 12.3.VII, p. 212; MSW, proof of Theorem 3, p. 459,
  for ergodicity). Route: by the two criteria above, mixing of N is the factorisation of its
  generating functional and mixing of Λ that of its Laplace functional. Here `G[h] = L_Λ[1 − h]`
  by 1.1, and `1 − h₁ S_x h₂` is `(1 − h₁) + S_x(1 − h₂)` minus a product that vanishes once the
  supports are disjoint. This gives the criterion for Λ at all g with values in [0, 1], and
  scaling g ↦ tg with t ∈ (0, 1] together with the continuity theorem for Laplace transforms of
  the finitely many masses involved extends it to all bounded g, as in DVJ2's proof of
  12.3.VI(a).
- **Palm distributions of a Cox process.** Suppose that the intensity ν of Λ is σ-finite, and
  let Q be a Palm kernel of Λ (SpatialPointProcessFoundations §3.2). For ν-almost every x, Q(x, ·)
  is carried by locally finite measures, and the law ∫ κ(λ) Q(x, dλ), the Cox law directed by the
  Palm distribution of Λ at x, is the reduced Palm distribution of N at x; both kernels are
  determined ν-almost everywhere (§3.2 there) (K Theorem 6.27(iv), p. 243, for every order).
  Route: N and Λ have the same intensity ν (LP (13.7), p. 130). Given Λ, the Mecke equation
  (SpatialPointProcessFoundations §5.3) turns `𝔼 ∫ g(x, N − δₓ) N(dx)` into
  `𝔼 ∫ 𝔼[g(x, N) | Λ] Λ(dx)`, and the Campbell–Little–Mecke formula for Λ (§3.2 there)
  disintegrates it over Q.

*Needs:* 1.1–1.2; SpatialPointProcessFoundations §§1.2, 2.2, 3.2, 5.3 and 7.1.

**Checks.**

- Λ = γ · Lebesgue deterministic: N is the stationary Poisson process, the director's law is a
  unit mass invariant under translation, and both are mixing (SpatialPointProcessFoundations §7.4).
- The value log 0 = −∞ in the generating functional: for the stationary Poisson process with
  γ = 1 and h equal to 0 on a unit window A and 1 elsewhere, G[h] = P(N(A) = 0) = e^(−1) = 0.36788.
  Reading log as the real logarithm with log 0 = 0 would give exp(∫ 0 dN) = 1 instead.
- Negative control for mixing: the mixed Poisson process with Λ = X · Lebesgue, X ~ Gamma(2, scale
  1.5), is stationary but not mixing. For a unit window A and a translate A + x disjoint from it,
  P(N(A) = 0, N(A + x) = 0) = `𝔼 e^(−2X)` = 0.0625, while P(N(A) = 0)² = 0.0256.
- The criterion for the same director at g₁ = g₂ the indicator of [0, 1] and x ≥ 1: the left side
  is `𝔼 e^(−2X)` = 0.0625 for every such x and L[g₁]L[g₂] = `(𝔼 e^(−X))²` = 0.0256, so the
  director is not mixing either, as the Mixing bullet requires.
- Palm of the mixed Poisson process: the Palm distribution of X · Lebesgue is the law of
  X′ · Lebesgue with X′ size-biased, `P(X′ ∈ dy) = y P(X ∈ dy)/𝔼X`, so the reduced Palm process
  is the mixed Poisson process directed by X′ · Lebesgue. Its intensity 𝔼X²/𝔼X = 4.5 is ρ g, as
  1.2 gives (Monte Carlo: 4.4948).

## Layer 2: Cox processes directed by random fields

### 2.1 Reweighted stationary fields

- **Reweighted stationary directing fields** (`isProductDensity_two_of_isSecondOrderStationary`): if
  Λ has density ρ(x)R(x) with ρ ≥ 0 deterministic and finite and R ≥ 0 second-order stationary with
  mean 1 and stationary covariance C, then ρ is a first and ρ(x)ρ(y)(1 + C(x − y)) a second product
  density, and `pairCorrelationOf` gives g(x, y) = 1 + C(x − y) where ρ(x)ρ(y) > 0 (MW07 (12)–(13),
  p. 652). Route: 1.2 with 𝔼[R(x)R(y)] = 1 + Cov(R(x), R(y)).
- **Deterministic reweighting.** If N is a Cox process with directing density Z and f is measurable
  with values in [0, ∞), the Cox process with directing density fZ has product densities ∏ᵢ f(xᵢ)
  𝔼∏ᵢ Z(xᵢ) and the same pair correlation as N where f(x)f(y) > 0. This is the inhomogeneous Thomas
  and log-Gaussian construction of MW07 §4, pp. 650–652. Route: 1.2.

*Needs:* 1.2; SecondOrderRandomFields §§1.1 and 1.3.

**Checks.**

- R = exp(Y − σ²/2) for a centred stationary Gaussian Y with variance σ² and covariance c:
  𝔼R = 1 and 1 + C = exp(c); at c = 0.45 both give 1.5683.
- Negative control for the centring: the constant field Y = 1 is stationary Gaussian with σ² = 0,
  and R = e has mean e, not 1.
- R ≡ 1: N is Poisson with intensity ρ and g = 1.

### 2.2 χ² Cox processes

- **χ² Cox processes** (`isProductDensity_chiSquaredCox`): if Λ has density ∑ᵢ Yᵢ(x)² for
  jointly Gaussian fields Y₁, …, Yₖ with pairwise uncorrelated components, means mᵢ and
  covariances cᵢ, then ρ(x) = ∑ᵢ (mᵢ(x)² + cᵢ(x, x)) and
  ρ₂(x, y) = ρ(x)ρ(y) + ∑ᵢ (2cᵢ(x, y)² + 4mᵢ(x)mᵢ(y)cᵢ(x, y)). This unifies MW Proposition 5.5
  (centred fields), MSW §3, p. 457 (one centred field), and D (6.9)–(6.11), p. 109 (one field
  with constant mean). Route: 1.2 with 𝔼[U²V²] = 𝔼U² 𝔼V² + 2c² + 4mᵤmᵥc for a Gaussian pair
  (U, V) = (Yᵢ(x), Yᵢ(y)) with means mᵤ, mᵥ and covariance c. Expanding about the means, this is
  the fourth centred moment σᵤ²σᵥ² + 2c² of the Isserlis formula (Tau Ceti
  `ProbabilityTheory.HasLaw.integral_mul_mul_mul_sub_multivariateGaussian`) plus the second
  moments, the odd centred moments vanishing; all three are in StandardDistributions §5.3. For
  i ≠ j, uncorrelated jointly Gaussian components are independent (§5.3 there), so
  𝔼[Yᵢ(x)²Yⱼ(y)²] = 𝔼Yᵢ(x)² 𝔼Yⱼ(y)².

*Needs:* 1.2; Mathlib `IsGaussianProcess`;
[StandardDistributions](../StandardDistributions/README.md) §5.3.

**Checks.**

- The Gaussian identity, computed symbolically: 𝔼[U²V²] − 𝔼U² 𝔼V² = 2c(c + 2mᵤmᵥ); Monte Carlo
  at m = (0.7, −0.4), σ = (1.1, 0.9), correlation 0.6: 0.0390 against 0.0404.
- Centred case, where ρ(x)ρ(y) > 0: g = 1 + 2∑ᵢ cᵢ²/(ρρ), unchanged when c is replaced by −c,
  so the sign of the correlation is not identified (MW Proposition 5.5).
- Negative control: D (6.11) prints g as a quotient whose numerator is 2σ⁴r² + 4μ²σ²r + 1; at
  μ = 0.5, σ² = 1, r = 0.4 it gives 1.1008, while ρ₂/ρ² is 1.4608.

### 2.3 Two-phase Cox processes

- **Two-phase Cox processes** (`isProductDensity_twoPhaseCox`): if Λ has density
  λ₁I(x) + λ₂(1 − I(x)), with λ₁, λ₂ ≥ 0, for a jointly measurable {0, 1}-valued field I with
  P(I(x) = 1) = p and P(I(x) = I(y) = 1) = C(x − y), then the intensity is pλ₁ + (1 − p)λ₂ and
  the second product density is C(x − y)(λ₁ − λ₂)² + 2p(λ₁ − λ₂)λ₂ + λ₂² (CSKM Example 5.4,
  (5.39)–(5.40), pp. 170–171, with the sign corrected). Route: 1.2.

*Needs:* 1.2.

**Checks.**

- Decorrelation, C = p²: the second product density is (pλ₁ + (1 − p)λ₂)², so g = 1 where the
  intensity is positive. At p = 0.3,
  λ₁ = 5, λ₂ = 1 the corrected formula gives 1.0000.
- Negative control: the sign printed in CSKM (5.40) gives 0.0083 at the same values, so g would
  not tend to 1 under decorrelation.
- C(0) = p: g(0) = 𝔼Z²/(𝔼Z)² = 1.6942 at the same values, by both routes.

### 2.4 Mixed Poisson processes

- **Pair correlation of a mixed Poisson process.** If Λ = Xμ for a random variable X ≥ 0 with
  0 < 𝔼X and 𝔼X² < ∞, then g is the constant 𝔼X²/(𝔼X)² ≥ 1, with equality iff X is almost
  surely constant (MSW §3, p. 457, for X log-normal). Route: 1.2 and Jensen.

*Needs:* 1.2.

**Checks.**

- X ~ Gamma(a, b): g = 1 + 1/a (Monte Carlo at a = 2: 1.4994).
- X log-normal with log-variance σ²: g = exp(σ²), the log-Gaussian value of 3.2 with r ≡ 1.

## Layer 3: log-Gaussian Cox processes

### 3.1 Product densities

- **Product densities of a log-Gaussian Cox process** (`isProductDensity_logGaussianCox`): for a
  jointly measurable Gaussian field Y with Λ = exp(Y) μ, the nth product density is
  exp(∑ᵢ m(xᵢ) + ½ ∑ᵢ ∑ⱼ c(xᵢ, xⱼ)) (MSW Theorem 1 and its proof, pp. 456–457; MW
  Proposition 5.4, (5.24), and vL Theorem 4.7, p. 120, for n ≤ 2; CSKM (5.38), p. 170, for
  every n in the stationary case). Route: 1.2
  and the Laplace transform of the Gaussian variable ∑ᵢ Y(xᵢ).
- **Existence.** A jointly measurable Gaussian field Y with exp ∘ Y almost surely locally integrable
  directs a Cox process. Almost surely continuous paths suffice: then a version Ỹ of Y, with the
  same finite-dimensional laws, is jointly measurable, and for μ locally finite exp ∘ Ỹ is almost
  surely locally bounded, hence locally integrable (MW §5.6.1, after (5.21); vL §4.10.2, p. 120).
  `IsGaussianProcess` makes each Y(x) only almost everywhere measurable, so Ỹ is built in two steps.
  First replace Y(x), for x in a countable dense set D, by a measurable function equal to it almost
  surely. Then let Ỹ(·, ω) be the continuous extension of the modified field from D, on the event
  that it is uniformly continuous on D ∩ Kₙ for every n, where K₁ ⊆ K₂ ⊆ … are compact sets
  exhausting S with each Kₙ in the interior of Kₙ₊₁, an event defined by countably many conditions
  on measurable functions; and let Ỹ = 0 off that event. Ỹ is continuous in x and measurable in ω,
  hence jointly measurable, since S is separable metric, and it equals Y on an event of probability
  one. When every path is continuous and every Y(x) is measurable, Y itself is jointly measurable.
  Route: the construction of 1.1 applied to the law of the locally finite random measure exp(Ỹ) μ.

*Needs:* 1.1–1.2; Mathlib `IsGaussianProcess`.

**Checks.**

- n = 1: ρ = exp(m + σ²/2); at m = 0.3, σ² = 0.8, ρ = 2.0138.
- n = 3, three points with covariance matrix [[0.8, 0.5, 0.2], [0.5, 0.8, 0.35],
  [0.2, 0.35, 0.8]] and m = 0.3: the formula gives 23.336 (Monte Carlo: 23.276).
- The same points: the third-order ratio ρ₃/(ρ³ g₁₂ g₁₃ g₂₃) is 1, the value z = 1 of MSW
  (5)–(6), p. 457.
- Negative control: the exponent is ½ ∑ᵢ ∑ⱼ c, over ordered pairs including i = j. Summing over
  i < j only drops the factor exp(nσ²/2) of the intensities, 3.3201 at n = 3, σ² = 0.8.
- Negative control for the measurable coordinates in the last clause of Existence: take a set A
  that is not measurable but lies in a measurable null set, and Y(x, ω) the indicator of {ω ∈ A}
  for every x. Every path is constant, hence continuous, and every finite-dimensional law is the
  unit mass at 0, so Y is a Gaussian field; but Y(x) is not measurable, so Y is not jointly
  measurable. Its version Ỹ = 0 is.

### 3.2 The stationary form and identifiability

- **The stationary form** (`isProductDensity_logGaussianCox_stationary`): if Y is moreover
  second-order stationary with mean m and stationary covariance C, the nth product density is
  ρⁿ ∏ over i < j of g(xᵢ − xⱼ), with ρ = exp(m + C(0)/2) and g = exp ∘ C (MSW (2)–(4), p. 456;
  CSKM Example 5.3, (5.38), p. 170).
- **The law is determined by (ρ, g)** (`map_eq_of_logGaussianCox`): two log-Gaussian Cox
  processes on the same space whose fields have the same exp(m(x) + c(x, x)/2) and exp(c(x, y))
  have the same law (MSW, p. 457). Route: (ρ, g) determine m and c, hence the finite-dimensional
  laws of Y (SecondOrderRandomFields §1.2). For jointly measurable fields the finite-dimensional
  laws determine the joint laws of the integrals (∫ over Aᵢ of exp ∘ Y dμ)ᵢ: these integrals are
  almost sure limits of Riemann sums at random grid points independent of the field, whose laws
  are mixtures of finite-dimensional laws. Hence the law of Λ is determined
  (SpatialPointProcessFoundations §1.2), and identifiability (1.1) concludes.
- **Lower bound for isotropic pair correlations.** For d ≥ 1, if C(h) = σ² φ(‖h‖) with φ an
  isotropic correlation on ℝᵈ, then g ≥ exp(−σ²/d) (MW §5.6.2, with the variance corrected).
  Route: SecondOrderRandomFields §3.2 gives φ ≥ −1/d.

*Needs:* 1.1 and 3.1; SecondOrderRandomFields §§1.2–1.3 and 3.2; SpatialPointProcessFoundations
§1.2.

**Checks.**

- The stationary form at n = 3 agrees with 3.1 to 14 digits (23.336064580943).
- The parametrisation is identifiable (MSW, p. 457): the map from the mean μ, variance σ² > 0 and
  correlation r with r(0) = 1 to (ρ, g) = (exp(μ + σ²/2), exp(σ² r)) is injective. Positivity is
  assumed of the first variance only: the second variance equals the first by the values at 0.
  This is algebra on reals, a check of the parametrisation rather than a target; it is proved in
  `Suggested.lean` as `logGaussianCox_parameters_injective`.
- MW §5.6.2 prints the bound exp(−1/d). Negative control at σ² = 2, d = 3: the sinc correlation
  sin t/t, an isotropic correlation on ℝ³ with minimum −0.2172, gives inf g = exp(2 · (−0.2172)) =
  0.6476, below exp(−1/3) = 0.7165 and above exp(−2/3) = 0.5134.
- Negative control for identifiability: without r(0) = 1 the pairs (μ, σ², r) and
  (μ − 1/2, σ² + 1, σ²r/(σ² + 1)) give the same (ρ, g).

### 3.3 Stationarity

- Stationarity is `IsStationary` of the Conventions.
- **Stationary directing fields** (`isStationary_of_isStrictlyStationary`): if Λ has density
  Z ≥ 0 for a jointly measurable strictly stationary field Z, then N is stationary (MSW, end of
  the proof of Theorem 1, p. 457). Route: x +ᵥ Λ has density Z(· + x), whose finite-dimensional
  laws are those of Z; by the Riemann-sum step of 3.2 the law of x +ᵥ Λ is that of Λ, and 1.5
  transfers stationarity to N.
- **Stationarity of a log-Gaussian Cox process** (`isStationary_logGaussianCox_iff`): when Y has
  almost surely continuous paths, N is stationary iff Y is second-order stationary (MSW
  Theorem 1, p. 456; proof p. 457). Route: a second-order stationary Gaussian field is strictly
  stationary (SecondOrderRandomFields §1.3), which gives one direction by the previous bullet.
  Conversely, stationarity of N gives stationarity of the law of Λ (1.5). The continuous density
  exp ∘ Y is a measurable function of Λ (its values are limits of the masses of small balls
  divided by their volumes), so the law of the field is translation invariant, and so are the
  mean and covariance of Y.

*Needs:* 1.5 and 3.2; SecondOrderRandomFields §1.3; SpatialPointProcessFoundations §7.1.

**Checks.**

- Y ≡ m deterministic: N is Poisson with intensity exp(m), stationary, and Y is second-order
  stationary.
- Negative control for continuity: let Y be the stationary field plus a deterministic function
  that is nonzero only on a Lebesgue-null set. Then Λ, and so N, is unchanged and stationary, but
  Y is not second-order stationary. The source proof reads ρ and g pointwise, which is legitimate
  only for a version determined by continuity.

### 3.4 Palm distributions

- **Exponential tilting of a Gaussian field** (`isGaussianProcess_withDensity_exp`): under P
  reweighted by exp(Y(x₀))/𝔼 exp(Y(x₀)), the field Y is Gaussian with mean m + c(·, x₀) and
  covariance c. Route: the moment generating function of the finite-dimensional Gaussian laws.
- **Reduced Palm distributions of a log-Gaussian Cox process.** For σ-finite μ and μ-almost
  every x₀, the reduced Palm distribution of N at x₀ is the law of a log-Gaussian Cox process with
  mean m + c(·, x₀) and covariance c, so its intensity is ρ(x)g(x, x₀). Route: the intensity ρμ
  of Λ is σ-finite, since ρ = exp(m + c(x, x)/2) is finite and positive, so μ-almost every and
  ρμ-almost every agree. The Palm distributions of a Cox process (1.5) give the Cox process
  directed by the Palm distribution of Λ at x₀, which is the law of Λ under the tilting by
  Z(x₀)/ρ(x₀); then the previous bullet.

*Needs:* 1.5 and 3.1; SpatialPointProcessFoundations §3.2.

**Checks.**

- Covariance c = 0: the tilted field has mean m, and the Palm distribution of the Poisson process
  is its own law (Slivnyak).
- The intensity of the Palm process is ρ(x)g(x, x₀) = ρ₂(x, x₀)/ρ(x₀), consistent with 3.1 at
  n = 2.

### 3.5 Ergodicity

- **Mixing of Gaussian fields** (`mixing_of_isGaussianProcess`): a strictly stationary Gaussian
  field Y on `E` d with measurable coordinates whose stationary covariance tends to 0 at infinity is
  mixing: P(Y ∈ A, Y(· + h) ∈ B) → P(Y ∈ A)P(Y ∈ B) as h leaves compact sets, for all events A, B of
  the product σ-algebra on paths; for d = 0 the filter `cocompact` is trivial and the statement
  holds trivially (Maruyama's theorem; used for ergodicity in MSW, proof of Theorem 3, p. 460,
  citing Adler (1981), Theorem 6.5.4). Route: Y has a constant mean m. For cylinder events on
  coordinates t₁, …, tₖ, centre the two coordinate vectors, (Y(tᵢ) − m)ᵢ and (Y(tᵢ + h) − m)ᵢ.
  Their joint Gaussian law has fixed marginal covariance Σ and cross-covariance tending to 0, and
  is carried by range Σ × range Σ, on which the product law is nondegenerate; so the joint laws of
  the centred vectors, and hence of the vectors, converge in total variation to the product law.
  Every event of the product σ-algebra is approximated in probability by cylinder events, which
  extends the limit to all events.
- **Ergodicity** (`mixing_and_ergodic_of_logGaussianCox`): for d ≥ 1, a log-Gaussian Cox process on
  `E` d, with Λ = exp(Y) · Lebesgue for a jointly measurable second-order stationary Gaussian field
  Y whose stationary covariance tends to 0 at infinity, is mixing, in the form of
  `mixing_iff_of_isCoxOnWindows`, and ergodic under translations (`ErgodicVAdd`) (MSW Theorem 3(b),
  p. 459, and its proof, p. 460, in ℝ² for ergodicity). Route: Y is strictly stationary
  (SecondOrderRandomFields §1.3), so N is stationary (3.3), and Y is mixing by the previous bullet.
  By the Riemann-sum step of 3.2, `exp(−∫ g₁ dΛ − ∫ g₂ d(x +ᵥ Λ))` is almost surely a bounded
  function of the paths Y and Y(· + x), measurable for the product σ-algebras, since x +ᵥ Λ has
  density exp ∘ Y(· + x). The mixing of Y therefore gives the limit in the Laplace-functional
  criterion of 1.5 (`mixing_iff_tendsto_laplaceFunctional`), so Λ is mixing. Then 1.5 transfers
  mixing from the director to N, and mixing implies ergodicity for the noncompact group ℝᵈ
  ([ClassicalErgodicTheory](../ClassicalErgodicTheory/README.md) §1.3).

*Needs:* 1.5, 3.2 and 3.3; SecondOrderRandomFields §1.3; ClassicalErgodicTheory §1.3.

**Checks.**

- Orthant events for the mixing of Y: with A = B = {Y(0) > 0} and a centred Y with correlation
  r(h), P(Y(0) > 0, Y(h) > 0) = 1/4 + arcsin(r(h))/(2π), which is 0.25793 at r(h) = `e^(−3)` and
  tends to 1/4 = P(Y(0) > 0)² as r(h) → 0.
- Negative control for the decay of the covariance: for r ≡ 1 the same probability is 1/2 for
  every h, not 1/4.
- c ≡ σ² > 0 (a mixed Poisson process with log-normal intensity): g ≡ exp(σ²) does not tend to
  1, and the process is not ergodic, since `N([0, n]^d)/n^d` tends to the random intensity.
- Negative control for d ≥ 1: on `E` 0 every stationary process is mixing along the trivial
  filter `cocompact`, and the mixed Poisson process on the one-point space is not ergodic.

## Layer 4: shot-noise Cox processes

### 4.1 The shot-noise field

- `shotNoiseField` Φ k x ω is ∫ γ k(c, x) Φ(d(c, γ)), the sum of γ k(c, x) over the points
  (c, γ) of Φ (MW Definition 5.2, (5.11)).
- **First moment** (`lintegral_shotNoiseField`): for Φ Poisson with intensity ζ,
  𝔼Z(x) = ρ(x) = ∫ γ k(c, x) dζ (MW (5.12)). Route: the Campbell formula and the intensity of a
  Poisson random measure (SpatialPointProcessFoundations §§2.1 and 5.1).
- **Second moment** (`lintegral_shotNoiseField_mul`): for σ-finite ζ,
  𝔼[Z(x)Z(y)] = ρ(x)ρ(y) + β(x, y) with β(x, y) = ∫ γ² k(c, x) k(c, y) dζ (MW, proof of
  Proposition 5.1). Route: split the double sum into the diagonal, by the Campbell formula, and
  the pairs of distinct points, by the multivariate Mecke equation with n = 2
  (SpatialPointProcessFoundations §§2.1 and 5.3).
- **Moments of every order** (`lintegral_prod_shotNoiseField`): for σ-finite ζ, 𝔼∏ᵢ Z(xᵢ) is the
  sum over the partitions π of the index set of the products over the blocks B ∈ π of
  `∫ γ^|B| ∏_{i ∈ B} k(c, xᵢ) dζ` (LP Proposition 12.6, (12.15), p. 116, with every nᵢ = 1).
  Route: the multivariate Mecke formula.
- **Local integrability** (`ae_lintegral_shotNoiseField_lt_top`): for σ-finite μ, if ρ has finite
  μ-integral over every bounded window, then almost surely Z does (MW Remark 5.1 and after
  (5.12)). Route: the first moment and Tonelli give 𝔼 ∫ over W of Z dμ = ∫ over W of ρ dμ < ∞;
  every bounded window lies in one of countably many compact sets exhausting S.

*Needs:* SpatialPointProcessFoundations §§2.1, 5.1 and 5.3.

**Checks.**

- One dimension, centres Poisson with rate 3, weights Exp(1), Gaussian k with σ = 0.4: Monte Carlo
  gives 𝔼Z(0) = 2.998 against 3.
- The same field: 𝔼[Z(0)Z(0.3)] = 12.670 by Monte Carlo against 12.676.
- The same field: the three-point moment at (0, 0.3, −0.2) is 65.77 by Monte Carlo against the
  partition formula 65.50.
- n = 0: the sum has the single empty partition, and both sides are 1.
- Negative control: the sum over set partitions is not over integer partitions. For n = 3 it has
  five terms, three of the shape ρ(xᵢ)β(xⱼ, xₖ).

### 4.2 Shot-noise Cox processes

- **Product densities** (`isProductDensity_shotNoiseCox`): for σ-finite ζ and μ, the intensity of a
  shot-noise Cox process is ρ and its second product density is ρ(x)ρ(y) + β(x, y) (MW
  Proposition 5.1, (5.17)). Route: 1.2 and 4.1.
- **Pair correlation at least one.** Where 0 < ρ(x)ρ(y) < ∞, g = 1 + β/(ρρ) ≥ 1, so shot-noise
  Cox processes are clustered (MW Proposition 5.1). Route: the previous bullet, and
  (ρρ + β)/(ρρ) = 1 + β/(ρρ) in `ℝ≥0∞` for ρρ ≠ 0, ∞.
- **Laplace functional** (`laplaceFunctional_shotNoiseCox`): for σ-finite ζ and μ, the Laplace
  functional of N at f is `exp(−∫ (1 − exp(−γ ∫ (1 − e^(−f)) k(c, ·) dμ)) dζ)` (MW (5.13)).
  Route: the Laplace functional of a Cox process (1.1), and that of the Poisson measure Φ
  (SpatialPointProcessFoundations §5.2) at `h(c, γ) = γ ∫ (1 − e^(−f)) k(c, ·) dμ`.

*Needs:* 1.1–1.2 and 4.1; SpatialPointProcessFoundations §5.2.

**Checks.**

- Neyman–Scott clusters in one dimension (rate 4, mean cluster size 3, Gaussian scatter 0.15):
  the void probability of [0, 1] from the Laplace functional is 0.00946, Monte Carlo 0.00957.
- The same process: the count variance of [0, 1] from 1.3 is 41.907, Monte Carlo 41.973.
- The same process: the mean count of [0, 1] is 12 (Monte Carlo 11.987).
- Negative control: dropping the term β gives g = 1, the Poisson value, which the Monte Carlo
  variance 41.97 rejects against the Poisson variance 12.
- Negative control for the clause ρ(x)ρ(y) < ∞: on ℝ let ζ = Lebesgue ⊗ χ with χ(dγ) = ½γ^(−3/2) dγ
  on [1, ∞), a probability law with P(γ > t) = t^(−1/2) and ∫ γ dχ = ∞, and let k(c, ·) be the
  standard Gaussian density centred at c. The points (c, γ) of Φ with γ > e^|c| have the finite mean
  number ∫ e^(−|c|/2) dc = 4, and the others give each bounded window a finite mean mass, so Λ is
  almost surely locally finite. Here ρ ≡ ∞ and β ≡ ∞, so ρ₂ ≡ ∞ and `pairCorrelationOf` gives
  g ≡ ∞/∞ = 0, not a value at least 1.

### 4.3 The stationary case

- **Stationary shot-noise Cox processes** (`isProductDensity_stationaryShotNoiseCox`): for
  ζ = Lebesgue ⊗ χ with σ-finite χ and k(c, x) = k₀(x − c) with ∫ k₀ = 1, the intensity is
  ∫ γ dχ and the second product density is (∫ γ dχ)² + (∫ γ² dχ) ∫ k₀(z) k₀(z + x − y) dz (MW
  Examples 5.5 and 5.7). Route: 4.2 and a change of variables.

*Needs:* 4.2.

**Checks.**

- Shot-noise G Cox process, `χ(dγ) = κ γ^(−α−1) e^(−τγ)/Γ(1 − α) dγ`: the factor β/ρ² is
  `(1 − α)/(κ τ^α)`, computed by quadrature at κ = 2, τ = 1.5 and α = −0.5 (0.91856), as in
  MW (5.18).
- The same at α = 0.4: 0.25508.
- The Neyman–Scott process with parent intensity κ′ = `κ τ^α/(1 − α)` has the same pair correlation,
  so (ρ, g) do not distinguish the two models (MW Example 5.7).

## Layer 5: Neyman–Scott, Thomas and Matérn cluster processes

### 5.1 Neyman–Scott processes

- **Neyman–Scott Cox processes** (`isProductDensity_neymanScott`): parents form a Poisson process Φ
  with intensity κ · Lebesgue, κ ≥ 0, and Λ has density α ∫ k(x − c) Φ(dc) for a probability density
  k. The intensity is ακ and the second product density is (ακ)²(1 + κ⁻¹ ∫ k(x − z)k(y − z) dz) (vL
  Theorem 4.6, p. 118; MW §5.3, (5.6)–(5.8), and Example 5.4; CSKM (5.41), p. 171, and
  (5.47)–(5.48), p. 172). At κ = 0 both product densities are 0, in `ℝ≥0∞`. Route: the image of
  Φ under c ↦ (c, α) is a Poisson random measure of centres and weights with intensity
  ζ = (κ · Lebesgue) ⊗ δ_α, by the mapping theorem of SpatialPointProcessFoundations §6.1, and its
  shot-noise field with k(c, x) = k(x − c) is the density of Λ. Then 4.3 applies with
  ζ = Lebesgue ⊗ χ for χ = κ δ_α, so ∫ γ dχ = ακ and ∫ γ² dχ = α²κ.

*Needs:* 4.3; SpatialPointProcessFoundations §6.1.

**Checks.**

- One dimension, κ = 4, α = 3, Gaussian k with σ = 0.15: 𝔼N[0, 1] = 12 (Monte Carlo 11.987).
- The same process: Var N[0, 1] = 41.907 (Monte Carlo 41.973).
- κ → ∞ with ακ fixed: g → 1, the Poisson limit.

### 5.2 Poisson cluster processes and random cluster sizes

- `IsPoissonClusterProcess` P N Λ K is the definition of the Conventions (DVJ1 Definition 6.3.I,
  p. 176, with a Poisson centre process; CSKM (5.13), p. 164, for homogeneous clusters).
- **Existence** (`exists_isPoissonClusterProcess`): for σ-finite Λ and a Markov kernel K, if ∫ K(c,
  {ξ : ξ(A) > 0}) Λ(dc) < ∞ for every bounded window A, then a Poisson cluster process with centre
  intensity Λ and cluster kernel K exists (DVJ1 Proposition 6.3.III(i), (6.3.8), p. 179). Route: let
  M be Poisson with intensity Λ ⊗ K (SpatialPointProcessFoundations §5.1). The number of clusters
  that meet A is Poisson with the finite mean of the hypothesis, so almost surely finitely many
  clusters meet each A of a countable family of compact sets exhausting S, and the superposition is
  a point measure. On the null set where it is not, replace M by a single cluster.
- **Laplace functional** (`laplaceFunctional_of_isPoissonClusterProcess`): for s-finite Λ,
  measurable f ≥ 0 and a Markov kernel K, `𝔼 exp(−∫ f dN) = exp(−∫ (1 − L_K(c, f)) Λ(dc))` with
  `L_K(c, f) = ∫ exp(−∫ f dξ) K(c, dξ)` (DVJ1 Proposition 6.3.III(ii), (6.3.9), p. 179; CSKM
  (5.15)–(5.16), p. 164). Route: ∫ f dN = ∫ h dM with h(c, ξ) = ∫ f dξ, the Poisson Laplace
  functional of M (SpatialPointProcessFoundations §5.2), and Tonelli for Λ ⊗ K.
- **Second factorial moment measure** (`factorialMomentMeasure_two_of_isPoissonClusterProcess`): for
  σ-finite Λ, a Markov kernel K and σ-finite intensity ν of N, α₂ = ∫ α₂(K(c, ·)) Λ(dc) + ν ⊗ ν, the
  pairs within one cluster and the pairs from two clusters (DVJ1 Proposition 6.3.III(iii), (6.3.11),
  p. 179). Route: N⁽²⁾ is the sum of the ξ⁽²⁾ over the clusters and of ξ ⊗ ξ′ over ordered pairs of
  distinct clusters; the first by the Campbell formula and the second by the multivariate Mecke
  equation with n = 2, both for M (SpatialPointProcessFoundations §§2.1 and 5.3).
- **Neyman–Scott processes as Poisson cluster processes.** The Neyman–Scott Cox process of 5.1
  has the law of the Poisson cluster process with centre intensity κ · Lebesgue whose cluster at
  c is a Poisson process with intensity α k(· − c) (vL Definition 4.13 and §4.10.1, p. 118; MW
  Example 5.4). Route: the Laplace functional of 4.2 with ζ = (κ · Lebesgue) ⊗ δ_α, as in 5.1,
  equals that of the previous bullets, since the inner integral is the Poisson Laplace functional
  of the cluster; the Laplace functional determines the law (SpatialPointProcessFoundations
  §2.2).
- **Pair correlation of a general Neyman–Scott process.** For parents with intensity κ, i.i.d.
  cluster sizes S with 𝔼S² < ∞, and daughters i.i.d. with density k around the parent, the second
  product density is (κ𝔼S)² + κ𝔼[S(S − 1)] ∫ k(x − z)k(y − z) dz (D (6.3), p. 102; CSKM (5.47)–
  (5.48), p. 172; IPSS (6.3.2), p. 375). Route: the second factorial moment measure above, with
  α₂(K(c, ·)) = 𝔼[S(S − 1)] k(· − c) ⊗ k(· − c). For S ~ Poisson(α), 𝔼[S(S − 1)] = α², recovering
  5.1.

*Needs:* 5.1 and 4.2; SpatialPointProcessFoundations §§2.1, 2.2, 5.1–5.3 and 6.1–6.2.

**Checks.**

- Clusters consisting of the centre alone, K(c, ·) the unit mass at the point measure δ(c): N is the
  Poisson process of centres, and the Laplace functional is `exp(−∫ (1 − e^(−f)) dΛ)`.
- The same clusters: α₂ = Λ ⊗ Λ, since α₂ of a one-point cluster is 0.
- Double-point clusters, K(c, ·) the unit mass at 2δ(c): N = 2Φ, and α₂(B × B) = 2Λ(B) + 4Λ(B)²
  = 14.96 at Λ(B) = 1.7 (Monte Carlo 14.980); the cluster term is not negligible.
- One dimension, κ = 4, binomial sizes S ~ Bin(4, 1/2), Gaussian scatter 0.15: Var N[0, 1] from
  α₂ is 17.969 (Monte Carlo 17.957).
- The same process: the Laplace functional at f = 0.7 on [0, 1] and 0 elsewhere is 0.05269
  (Monte Carlo 0.05283).
- For Poisson(3) cluster sizes the cluster Laplace functional and the shot-noise Cox Laplace
  functional of 4.2 agree (0.030128 at the same values).
- S ≡ 1 and κ > 0: g = 1, since each parent has one daughter and the daughters form a Poisson
  process.
- Negative control: 𝔼S² in place of 𝔼[S(S − 1)] gives g − 1 = (α² + α)h/(α²κ) for Poisson sizes,
  not h/κ; the extra term is the self-pair count. For the binomial sizes above it gives
  Var N[0, 1] = 24.615 against 17.969.
- Negative control for the existence criterion: on ℝ with Λ Lebesgue measure and every cluster the
  unit mass at δ(0), one point at the origin, the integral of the criterion is ∞ for every window
  containing 0, and the superposition puts infinitely many points at 0.

### 5.3 The Thomas process

- `thomasKernel` d σ is the density of N(0, σ² I) on ℝᵈ for σ ≠ 0 (MW Example 5.3; vL
  Example 4.16, pp. 119–120 for d = 2).
- **Convolution of Thomas kernels** (`lintegral_thomasKernel_mul`): ∫ k(x − z)k(y − z) dz is the
  density of N(0, 2σ² I) at x − y. Route: the convolution of Gaussian densities. At σ = 0 both
  sides are 0 for d ≥ 1 and 1 for d = 0, by Mathlib's conventions that 0 to a nonzero real power
  is 0 and that t/0 = 0, so the identity holds for every σ.
- **The Thomas process** (`isProductDensity_two_thomas`): for σ ≠ 0, the Neyman–Scott Cox process
  with the Thomas kernel has second product density
  `(ακ)² (1 + exp(−‖x − y‖²/(4σ²))/(κ (4πσ²)^(d/2)))` (MW Example 5.3; CSKM (5.52), p. 173; IPSS
  §6.3.2, p. 377; MW07 (11), p. 651). Route: 5.1 and the convolution.

*Needs:* 5.1.

**Checks.**

- d = 2, σ = 0.1, h = 0.07: quadrature of the convolution 7.0403, closed form 7.0403.
- The same values with κ = 5: g = 2.4081.
- d = 3: the closed form 19.8602 agrees with the product of the two-dimensional value and the
  one-dimensional factor.
- d = 0: both kernels are the constant 1 on the one-point space, and the convolution is 1.
- Negative control: the density of N(0, σ² I) in place of N(0, 2σ² I) gives 12.457 at the values
  above and g = 3.4914, not 2.4081.

### 5.4 The Matérn cluster process

- `maternClusterKernel` d R is the uniform density on the ball of radius R, for R > 0.
- **Convolution of Matérn cluster kernels** (`lintegral_maternClusterKernel_mul`):
  ∫ k(x − z)k(y − z) dz is |B(x, R) ∩ B(y, R)|/|B(0, R)|². Route: the product of indicators is
  the indicator of the lens. For R ≤ 0 the ball is empty and both sides are 0, so the identity
  holds for every R.
- **The planar lens** (`volume_ball_inter_ball_two`): for ‖x − y‖ = r < 2R in the plane,
  |B(x, R) ∩ B(y, R)| = 2R² arccos(r/(2R)) − (r/2)√(4R² − r²), and the lens is empty for r ≥ 2R,
  including R ≤ 0 (CSKM Example 5.5, (5.50)–(5.51), p. 173; IPSS (6.3.6), p. 376). Route: two
  circular segments.
- **The Matérn cluster pair correlation.** For ακ > 0 and R > 0, by 5.1,
  g(h) = 1 + |B(0, R) ∩ B(h, R)|/(κ|B(0, R)|²); so g(0) = 1 + 1/(κ|B(0, R)|) and g(h) = 1 for
  ‖h‖ ≥ 2R (MW Example 5.3; IPSS §6.3.2, p. 376). At α = 0 or κ = 0 the intensity ακ is 0 and
  `pairCorrelationOf` gives g = 0.

*Needs:* 5.1; Mathlib `Real.arccos`.

**Checks.**

- R = 0.5, r = 0.6: the lens formula gives 0.22365, Monte Carlo 0.22342.
- The density 2πr · lens(r)/(πR²)² of the distance between two independent uniform points in a
  disc integrates to 1 and agrees with CSKM (5.51), p. 173, at r = 0.6 (1.36683).
- r = 0 gives πR², the whole disc; at κ = 5, g(0) = 1 + 1/(5π/4) = 1.25465.
- r = 2R: the formula gives 0, matching the empty lens.
- Negative control: the normalisation is |B(0, R)|², not |B(0, R)|. With the latter, g(0) would be
  1 + 1/κ = 1.2 at κ = 5 for every R.

## Downstream consumers

By subject, its consumers are the summary statistics of point patterns and minimum contrast
estimation. Their inputs from this roadmap are the Cox property on windows (1.1), the product
densities of a Cox process with a directing density (1.2) and the pair correlations of the
reweighted (2.1), log-Gaussian (3.2) and Thomas (5.3) processes.

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Cox processes.** The window form; the Poisson kernel and the joint-law form; the Laplace
   functional, construction from any director and identifiability; void probabilities; the
   product densities of a Cox process with a directing density; mixed second moments of counts
   and the variance of linear statistics; deterministic and random-field thinning; on `E` d, the
   Laplace-functional criteria for mixing of random measures and point processes, the transfer
   of stationarity and mixing between a Cox process and its director, and the Palm
   distributions of Cox processes.
2. **Random-field directors.** Reweighted stationary fields and deterministic reweighting; χ²
   Cox processes; two-phase Cox processes; the pair correlation of mixed Poisson processes.
3. **Log-Gaussian Cox processes.** Product densities and existence; the stationary form;
   identifiability of the law; the isotropic lower bound; stationary directors; the stationarity
   criterion; tilting and the Palm distributions; ergodicity and mixing.
4. **Shot-noise Cox processes.** Moments of every order of the shot-noise field, local
   integrability, product densities, the pair correlation bound, the Laplace functional and the
   stationary case.
5. **Cluster processes.** Neyman–Scott product densities; Poisson cluster processes with their
   existence criterion, Laplace functional and second factorial moment measure, the cluster
   representation of Neyman–Scott processes and random cluster sizes; the Thomas kernel and
   process; the Matérn cluster kernel, the planar lens and the Matérn cluster pair correlation.

The numbers are those of the layers above, and k.n names subsection n of Layer k.

**Not owned here.** The following are used, not built:
- the configuration space with its counts, vague topology and Borel structure, the intensity
  and Campbell formula, Laplace functionals and the determination of laws, Palm kernels,
  factorial moment measures and product densities, the Poisson random measure with its law,
  uniqueness, Laplace functional, factorial moments and Mecke equations, mapping, marking and
  thinning, and the translation action, stationarity and the mixing of the stationary Poisson
  process: [SpatialPointProcessFoundations](../SpatialPointProcessFoundations/README.md) §§1.1–1.2,
  2.1–2.2, 3.2, 4.1–4.2, 5.1–5.3, 6.1–6.3, 7.1 and 7.4;
- Gaussian fields with given mean and covariance, strict and second-order stationarity, the
  equivalence of the two for Gaussian fields, and the simplex bound for isotropic correlations:
  [SecondOrderRandomFields](../SecondOrderRandomFields/README.md) §§1.1–1.3 and 3.2;
- mixing of group actions along `cocompact` and its implication of ergodicity:
  [ClassicalErgodicTheory](../ClassicalErgodicTheory/README.md) §1.3;
- the fourth centred moment of a Gaussian vector, the vanishing of its odd centred moments and
  the independence of uncorrelated jointly Gaussian coordinates:
  [StandardDistributions](../StandardDistributions/README.md) §5.3;
- Gaussian laws, `IsGaussianProcess`, the Poisson law `poissonMeasure`, kernels and their
  composition products, product measures and Lebesgue measure on Euclidean space: Mathlib.

**Scope boundaries.**
- Cox processes and Poisson cluster processes are outside SpatialPointProcessFoundations, which
  supplies their carriers. This roadmap owns, on those carriers, the window form of the Cox
  property, the joint-law form with the Poisson kernel `exists_poissonPointKernel` (1.1), the
  general Cox facts that its models consume (Layer 1), and Poisson cluster processes with
  point-measure clusters (5.2). Cox processes on general measurable or standard Borel spaces and
  Poisson cluster processes with clusters given by a kernel into measures are not covered here.
- Second-order intensity-reweighted stationarity, the K-, L-, F-, G- and J-functions, their
  estimators, minimum contrast estimation and space-time K-functions are outside this roadmap.
  This roadmap supplies the pair correlations they are fitted to.
- Likelihood, Markov chain Monte Carlo and composite-likelihood inference for Cox and cluster
  models are outside this roadmap.
- Determinantal processes, Gibbs point processes and Markov point processes are outside this
  roadmap.

## Exact supplier contracts

### From [SpatialPointProcessFoundations](../SpatialPointProcessFoundations/README.md)

Consumed by name, from the pinned Tau Ceti, which has them with the bodies specified there:
- §1.1: `IsIntegerValued`, as `MeasureTheory.Measure.IsIntegerValued`;
- §2.1: `intensity`, as `MeasureTheory.Measure.intensity`;
- §2.2: `laplaceFunctional`, as `MeasureTheory.Measure.laplaceFunctional`;
- §5.1: `IsPoissonRandomMeasure`, as `TauCeti.Probability.IsPoissonRandomMeasure`;
- §5.2: `expNeg`, as `ENNReal.expNeg`.

Consumed by name, as local copies in `Suggested.lean`:
- §1.1: `LocallyFiniteMeasure`, `PointMeasure`, `PointMeasure.toLocallyFinite` and
  `PointMeasure.count`;
- §1.2: the vague topology and the Borel structures;
- §4.1: `factorialMeasure`;
- §4.2: `factorialMomentMeasure` and `IsProductDensity`;
- §5.1: `IsPoissonPointProcess`;
- §7.1: `E`, the translation actions on `PointMeasure` and `LocallyFiniteMeasure` with their
  supporting lemma `map_sub_add_eq_map_map_sub`, and `IsStationary`.

Consumed in prose, as stated there:
- §1.2: the generation of the σ-algebras of point measures and locally finite measures by counts
  and masses on bounded windows, and the subspace structure of point measures (1.1, 1.5, 3.2,
  3.3);
- §2.1: the Campbell formula (1.3, 4.1, 5.2);
- §2.2: the determination of laws by joint count laws and by Laplace functionals (1.1, 1.5, 5.2);
- §3.2: Palm kernels, reduced Palm kernels, their uniqueness and the Campbell–Little–Mecke
  formula, for σ-finite intensity (1.5, 3.4);
- §4.2: the window form of product densities (Conventions);
- §5.1: the Poisson law on point measures for a locally finite intensity, the uniqueness of
  Poisson laws, and the intensity of a Poisson random measure (1.1, 4.1, 5.2);
- §5.2: the Poisson Laplace functional (1.1, 4.2, 5.2);
- §5.3: the Poisson factorial moments and the Mecke equations (1.2, 1.5, 4.1, 5.2);
- §6.1: the mapping theorem (5.1, 5.2);
- §6.2: markings and the marking theorem (Conventions, 1.4, 5.2);
- §6.3: the thinning theorem and the factorial moment measures of thinnings (1.4);
- §7.1: translation and stationarity (1.5, 3.3);
- §7.4: mixing of the stationary Poisson process (1.5, Checks).

### From [SecondOrderRandomFields](../SecondOrderRandomFields/README.md)

- §1.1, from the pinned Tau Ceti: `IsSecondOrderField`, as `TauCeti.IsSecondOrderField`.
- §1.3, as local copies: `IsStrictlyStationary`, `IsSecondOrderStationary` and `stationaryCov`.
- §1.2, in prose: the existence of a Gaussian field with given mean and positive semidefinite
  covariance, and the determination of its finite-dimensional laws by them (3.2).
- §1.3, in prose: a second-order stationary Gaussian field with measurable coordinates is
  strictly stationary (3.3, 3.5).
- §3.2, in prose: the simplex bound φ ≥ −1/d for isotropic correlations on ℝᵈ, d ≥ 1 (3.2).

### From [ClassicalErgodicTheory](../ClassicalErgodicTheory/README.md)

- §1.3, in prose: the mixing class of a group action along `cocompact`, and the implications from
  mixing to weak mixing for noncompact groups and from weak mixing to ergodicity (3.5).

### From [StandardDistributions](../StandardDistributions/README.md)

- §5.3, in prose: the fourth centred moment of a Gaussian vector,
  E[(Zᵢ − mᵢ)(Zⱼ − mⱼ)(Zₖ − mₖ)(Zₗ − mₗ)] = SᵢⱼSₖₗ + SᵢₖSⱼₗ + SᵢₗSⱼₖ for S positive
  semidefinite, in the random-variable form of Tau Ceti
  `ProbabilityTheory.HasLaw.integral_mul_mul_mul_sub_multivariateGaussian`; the vanishing of the
  odd centred moments; and the independence of jointly Gaussian coordinates with zero
  cross-covariance (2.2).

### From Tau Ceti and Mathlib

- Mathlib `IsGaussianProcess`, Gaussian laws and the Gaussian moment generating function;
  `poissonMeasure`; `Kernel`, `Measure.pi`, `Measure.withDensity`, `Measure.bind`,
  `Measure.compProd` and `Finpartition`; `MeasureTheory.withDensity_eq_iff_of_sigmaFinite`;
  `VAddInvariantMeasure` and `Filter.cocompact`; `Real.arccos`.
- Tau Ceti `ProbabilityTheory.HasLaw.integral_mul_mul_mul_sub_multivariateGaussian` (module
  `TauCeti.Probability.Distributions.Gaussian.MixedMoments`, imported by `Suggested.lean` for
  this declaration only), and the definitions of SpatialPointProcessFoundations and
  SecondOrderRandomFields listed above.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

- Multivariate log-Gaussian and shot-noise Cox processes (MW §5.8).
- The J-function of shot-noise Cox processes (MW Proposition 5.2) and the F- and G-functions of
  Neyman–Scott processes (CSKM (5.49)), which need the summary statistics of point patterns.
- Third-order characteristics of log-Gaussian Cox processes beyond z = 1 (MSW Theorem 2), and
  isotropy.
- Space-time Cox processes and the spatio-temporal log-Gaussian Cox process.
- Simulation of Gaussian fields and of log-Gaussian and shot-noise Cox processes, and edge
  effects (MW §5.7).
- Further general theory of Cox processes: the Mecke characterisation (LP Theorem 13.8, p. 131),
  the determination of diffuse directors by one-dimensional marginals (LP Theorem 13.11, p. 133),
  marking, mapping and superposition of Cox processes (LP Exercise 13.8, pp. 134–135), the negative
  binomial counts of Gamma-mixed Poisson processes (LP Exercise 13.4, p. 134), and the mixing of
  stationary Poisson cluster processes (DVJ2 Proposition 12.3.IX, p. 213).

## Prior formalization

The [lean-MSSS](https://github.com/bjbraams/lean-MSSS) repository (commit 6826ba2) has a module
`MSSS/PointProcesses/Cox.lean`. Its Cox processes are random measures on a measurable space in
count form, rather than point measures. Proved there without `sorry`, each checked with
print-axioms to depend only on propext, Classical.choice and Quot.sound:
- 1.1: the void probability of a Cox process (MSSS IsCoxProcess.measure_eq_zero_apply);
- 1.2: the intensity, second factorial moment and void probability of a Cox process with a
  directing density on ℝᵈ (MSSS moments_cox_density), and the steps behind it: the mean measure
  under a deterministic cover (MSSS IsCoxProcess.bind_eq_of_cover), mixed factorial moments of
  counts on disjoint sets (MSSS IsCoxProcess.lintegral_eval_pi_eq_of_descFactorial), and the
  second factorial moment on rectangles and under a cover (MSSS
  lintegral_factorialPointSum_two_apply_prod_cox and bind_factorialPointSum_two_cox_of_cover);
- 3.2: the injectivity of the log-Gaussian parametrisation, a Check of 3.2 (MSSS
  logGaussianCox_parameters_injective), proved again in `Suggested.lean`.

Stated there with `sorry`: the factorial moments and variance of a Cox process, identifiability
of the law, the Mecke characterization, simplicity, the product densities of a log-Gaussian Cox
process, and its stationarity criterion, in a form with continuous paths.

Related libraries: Mathlib has Gaussian processes and the Poisson law, and the pinned Tau Ceti has
the Poisson random measures, Laplace functionals and intensities named in the supplier contracts;
neither has a file on Cox processes, shot-noise fields or cluster processes.

## References

The locators refer to these editions; page numbers are printed page numbers.

- S. N. Chiu, D. Stoyan, W. S. Kendall and J. Mecke, *Stochastic Geometry and its Applications*,
  3rd ed., Wiley, 2013.
- D. J. Daley and D. Vere-Jones, *An Introduction to the Theory of Point Processes*, Vol. I,
  2nd ed., Springer, 2003.
- D. J. Daley and D. Vere-Jones, *An Introduction to the Theory of Point Processes*, Vol. II,
  2nd ed., Springer, 2008.
- P. J. Diggle, *Statistical Analysis of Spatial and Spatio-Temporal Point Patterns*, 3rd ed.,
  CRC Press, 2014.
- J. Illian, A. Penttinen, H. Stoyan and D. Stoyan, *Statistical Analysis and Modelling of
  Spatial Point Patterns*, Wiley, 2008.
- O. Kallenberg, *Random Measures, Theory and Applications*, Springer, 2017.
- G. Last and M. Penrose, *Lectures on the Poisson Process*, Cambridge University Press, 2018.
- M. N. M. van Lieshout, *Theory of Spatial Statistics*, CRC Press, 2019.
- J. Møller, A. R. Syversveen and R. P. Waagepetersen, Log Gaussian Cox processes, *Scand. J.
  Statist.* 25 (1998), 451–482.
- J. Møller and R. P. Waagepetersen, *Statistical Inference and Simulation for Spatial Point
  Processes*, Chapman & Hall/CRC, 2004.
- J. Møller and R. P. Waagepetersen, Modern statistics for spatial point processes, *Scand. J.
  Statist.* 34 (2007), 643–684.
