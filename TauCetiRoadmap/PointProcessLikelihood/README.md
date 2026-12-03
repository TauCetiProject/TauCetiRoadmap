# Roadmap: Spatial Statistics: Point-Process Likelihood

**Summary.** A point process observed on a window or up to a time has a likelihood against a
Poisson reference law. This roadmap builds that likelihood and the asymptotic theory of the
estimators it defines. Its main theorems are these.
- On a locally compact Polish space, for a σ-finite reference measure μ that is atomless on a
  window W, and intensities ρ₀, ρ₁ with
  finite integrals over W and ρ₀ > 0 on W, the Poisson law with intensity ρ₁ · μ on W has the
  density `exp(∫_W (ρ₀ − ρ₁) dμ) · ∏_{u ∈ x} ρ₁(u)/ρ₀(u)` against the one with intensity ρ₀ · μ;
  their Hellinger affinity is `exp(−½ ∫_W (√ρ₁ − √ρ₀)² dμ)` and their Kullback–Leibler divergence
  is `∫_W (ρ₁ log(ρ₁/ρ₀) − ρ₁ + ρ₀) dμ`.
- The Poisson dichotomy, from Kakutani's dichotomy for infinite products: for a σ-finite ν and a
  measurable h ≥ 0, the Poisson law with intensity h · ν is absolutely continuous with respect to
  the one with intensity ν iff `∫ (√h − 1)² dν < ∞`, and singular to it otherwise.
- Under Kutoyants' conditions A1–A3 the parametric Poisson experiments, localized by the
  normalizing matrices of the score, are locally asymptotically normal, which gives the
  Hájek–Le Cam bound and the convolution theorem; under his conditions B1–B5 on an open bounded
  convex parameter set, with the log-likelihood continuous on its closure, the maximum-likelihood
  estimator is consistent, `Iₙ(ϑ)^{1/2}` times its error converges in law to the standard
  Gaussian, and all its absolute moments converge.
- For temporal marked point processes on the half-line with standard Borel marks, two
  compensators in the same history agree almost surely, two stochastic intensities agree almost
  everywhere, compensated integrals with integrable compensator integrals are martingales, and
  the unit-rate marked Poisson law has intensity 1 in its internal history.
- Under the unit-rate Poisson law, the counting-process likelihood of a positive predictable
  intensity with finite integrals is a supermartingale, and a martingale of mean one when the
  intensity has a deterministic locally integrable bound; when it has mean one at time T, the
  tilted law has the given intensity up to T (Girsanov). A time-simple law with a positive
  internal intensity has that likelihood as its density (Jacod), a time-simple law is determined
  by its internal intensity, and the only time-simple law with internal intensity 1 is the
  unit-rate Poisson law (Watanabe).
- The integrated linear Hawkes intensity has a closed form, which gives the Hawkes likelihood.

The roadmap is a synthesis of several sources: Kutoyants for the Poisson experiments and their
asymptotics; Brémaud, Daley and Vere-Jones, and Karr for compensators, intensities and
counting-process likelihoods; Reiss for Poisson densities and distances; Ibragimov and
Has'minskii through Kutoyants' appendix (see [References](#references)).

These other roadmaps are nearest.
- [SpatialPointProcessFoundations](../SpatialPointProcessFoundations/README.md) supplies the
  marked carriers, the negative exponential and the Poisson random measure with its existence,
  simplicity and restriction theorems. It places temporal point processes outside its scope;
  this roadmap builds their compensators and intensities and the change of measure.
- [FiniteGibbsPointProcesses](../FiniteGibbsPointProcesses/README.md) supplies the
  finite-configuration carrier, the Poisson reference law with its Poisson sums, and the Poisson
  densities. Its Poisson likelihood is the log-linear case; the asymptotic theory is here.
- [MathematicalStatisticsAsymptotic](../MathematicalStatisticsAsymptotic/README.md) supplies
  local asymptotic normality, Anderson's lemma, the convolution theorem and the local asymptotic
  minimax theorem. This roadmap verifies its hypotheses for Poisson experiments.
- [MathematicalStatisticsNonparametric](../MathematicalStatisticsNonparametric/README.md)
  supplies the Hellinger affinity and distance, and BayesianInverseProblemsAndGaussianPriors (a
  roadmap of the numerical analysis family) supplies Kakutani's dichotomy for infinite products
  of absolutely continuous factors, which Layer 1 applies to Poisson laws.
- [StochasticCalculus](../StochasticCalculus/README.md) supplies Lebesgue measure on the
  half-line, the filtered Poisson process, the counting-process/Stieltjes dictionary, density
  martingales and the Bayes formula, and the Brownian Girsanov theorem whose point-process
  counterpart is Layer 4.

Headlines that restate a source result cite a theorem, definition, section or equation number
with its printed page; corollaries and adaptations carry a proof route.

`Suggested.lean` states the headlines below that carry a Lean name, against the pinned Mathlib and
Tau Ceti. Each is stated with every conclusion the README attaches to it, together with the
definitions those statements need. It is not an exhaustive acceptance test. The other headlines are
targets of the same standing, stated in prose: the Hájek–Le Cam bound and the convolution theorem of
2.3 and the uniformity and efficiency of 2.4 are corollaries of a stated theorem and a supplier's;
the uniform LAN of 2.2 and the Ibragimov–Has'minskii theorem of 2.4 need a LAN uniform in the
parameter and likelihood-ratio processes indexed by the local parameter, carriers nothing else here
uses; the examples of 2.5, the Doléans-Dade identity of 4.1, the converse of 4.4, the other
constructions of 4.5 and the Hawkes log-likelihood and score of 5.1 are instances or one-step
corollaries of stated theorems; the events of 3.1, the hazard compensator and Poisson embedding of
3.4 and the filtered likelihood of 4.5 need carriers that are not built here (enumerations of
events, regular conditional laws of the successive intervals and marks, Poisson random measures on
an extended space, and a history larger than the internal one); and the generation of the σ-algebra
in 3.1 is a measurability lemma.

Suggested home: `TauCeti/Probability/PointProcess/Likelihood/`.

## How to read the build

Layer 1 is the exact theory of a Poisson law on a window: its density against another Poisson
law, when such a density exists, and the distances between two Poisson laws. Everything is a
computation with Poisson sums over tuples of points, so the layer needs no asymptotics. Its last
headline leaves the window: Kakutani's dichotomy for infinite products decides absolute
continuity for Poisson laws whose intensities have infinite mass.

Layer 2 lets the intensity depend on a parameter in ℝᵖ and lets the window and the reference
measure change with n. Kutoyants' conditions on the intensities give local asymptotic
normality in the sense of MathematicalStatisticsAsymptotic 7.3, so the Hájek–Le Cam bound and
the convolution theorem follow from that roadmap. His stronger conditions B1–B5 give the
large-deviation bounds of Ibragimov and Has'minskii and thereby the theorem on the
maximum-likelihood estimator. The normalizing matrix is `Iₙ(ϑ)^{−1/2}`, where Iₙ is the Fisher
information; on a fixed window with n repetitions it is `(nI)^{−1/2}`, and on growing windows it
can have any rate.

Layer 3 moves to time. A marked point process on (0, ∞) is a random element of the temporal
carrier, observed through its internal history. Its compensator is the predictable random
measure that has the same integrals against predictable integrands; when the compensator has a
density λ(t, z) against ds Q(dz), λ is the stochastic intensity. Compensators and intensities
are unique almost everywhere, compensated integrals are martingales, the compensator of a
time-simple process in its internal history is built from the hazards of the successive
intervals and marks, and the unit-rate marked Poisson law has intensity 1.

Layer 4 builds the likelihood. A marked point process with a positive predictable intensity λ
has, up to time T, the likelihood `L(T) = ∏ λ(Tₖ, Zₖ) · exp(−∫∫ (λ − 1) ds Q(dz))` against the
unit-rate marked Poisson law. Under the Poisson law L is a supermartingale; when it has mean one
it defines the law with intensity λ (Girsanov), and every time-simple law with intensity λ has
this density (Jacod). Layer 5 applies Layer 4 to the linear Hawkes intensity.

Layers 1 and 2 use only the finite-configuration carrier and do not depend on Layers 3–5.
Layer 3 uses only the temporal carrier and the Poisson theory of SpatialPointProcessFoundations.
Layer 4 needs Layer 3, and Layer 5 needs Layer 4.

## Conventions

These are fixed for every target. A statement that departs from them is a different target.

- **Namespace.** The implementation is in the namespace TauCeti, with `MeasureTheory` and
  `ProbabilityTheory` opened. `Suggested.lean` states the prototypes in the namespace
  `TauCetiRoadmap.PointProcessLikelihood`, with the local copies at their short names there.
- **State space.** In Layers 1 and 2, S is a locally compact Polish metric space with its Borel
  σ-algebra, the standing assumption of FiniteGibbsPointProcesses:
  `[MetricSpace S] [PolishSpace S] [LocallyCompactSpace S] [MeasurableSpace S] [BorelSpace S]`.
  Every theorem on configurations of S assumes it except the criterion of 1.2 and the sanity
  check of 2.1, which hold on any measurable space. Without it the window theorems fail: on an
  uncountable S with the countable–cocountable σ-algebra the diagonal of S × S is not
  measurable, so neither is the number of points of a configuration (Checks of 1.1).
  The Poisson dichotomy (1.7) is stated on an arbitrary measurable space.
- **Spatial carrier.** On a window W a configuration is a `Finset S` with the σ-algebra
  `configMeasurableSpace`, the final σ-algebra of the maps `toConfig`, and `poissonConfigLaw Λ W`
  is the Poisson law with intensity Λ restricted to W (FiniteGibbsPointProcesses 1.1–1.2). As
  there, `configMeasurableSpace` is a scoped instance and every target is stated with it in
  scope, never with Mathlib's global `Finset.instMeasurableSpace`, which is generated by the
  membership tests and is strictly coarser on an uncountable Polish space. Statements that
  compare laws ask the reference measure to be atomless on the window (`NullSingletonClass` of
  its restriction to W); with the measurable diagonal of a Polish S, a configuration then loses
  no multiplicity.
- **Parametric intensities.** An intensity is ρ : 𝔼ₚ → S → ℝ≥0 against a σ-finite reference measure
  μ, where 𝔼ₚ is `EuclideanSpace ℝ (Fin p)`. The family is defined on all of 𝔼ₚ; the hypotheses
  restrict attention to an open bounded set Θ, convex in 2.4, so local parameters `ϑ + φₙ u` never
  leave the domain of the family. `poissonExperiment μ W ρ ϑ` is the Poisson law with intensity ρ ϑ
  · μ on W, and `intensityOn μ W ρ ϑ` is that intensity measure. Statements about the laws of
  Poisson experiments take their being probability measures, which FiniteGibbsPointProcesses 1.2
  proves for intensities of finite mass, as an instance argument.
- **Values.** Likelihoods, likelihood ratios, divergences and integrals of nonnegative
  functions are in ℝ≥0∞. Log-likelihoods are real and
  are used only with positive intensities and finite total intensity; their Bochner integrals
  then converge. `expNeg` is exp(−t) with value 0 at ∞, so Jacod's likelihood is 0 on a path
  whose integrated intensity is infinite.
- **Local asymptotic normality.** `IsLocallyAsymptoticallyNormal` is the fixed-local-parameter
  form of MathematicalStatisticsAsymptotic 7.3. A Poisson family is localized at ϑ through a
  normalizing matrix φₙ, as `u ↦ ϑ + φₙ u`, so its information is the identity. Matrices act on
  𝔼ₚ by `mulVecE`, and φₙ is formed with Mathlib's `CFC.sqrt` of the inverse of a positive
  definite matrix. `opNormₑ` is the operator norm, in ℝ≥0∞.
- **Kutoyants' Ψ.** `psiDot ρ v ϑ x` is the gradient in v of `Ψ(v, ϑ, x) = 2 √(ρ v x / ρ ϑ x)`.
  At v = ϑ it is the score `∇ log ρ ϑ x`, and `poissonFisherInformation` is `∫_W Ψ̇ Ψ̇ᵀ ρ ϑ dμ`,
  which is `∫_W ∇ρ ∇ρᵀ / ρ dμ`.
- **Temporal carrier.** A marked point process in time is a law on `TemporalPointMeasure E`
  (3.1), the marked point measures on ℝ≥0 × E of SpatialPointProcessFoundations §1.1 that have
  no mass at time 0; they are integer-valued and finite on [0, t] × E. In Layers 4 and 5 the
  process is the identity. The marks have a reference probability Q on a standard Borel space
  E. Lebesgue measure on ℝ≥0 is `nnvolume`, the definition of StochasticCalculus (Conventions).
  An intensity is a function of (t, ω, z) with values in ℝ≥0∞, predictable in the sense of
  `IsPredictableIntegrand`; the likelihoods of Layer 4 take finite positive intensities
  lam : ℝ≥0 × TemporalPointMeasure E × E → ℝ≥0. Integrals against the path and the compensator
  are pathwise Lebesgue integrals; no stochastic integral in Itô's sense is used.
- **Reference law and history.** The unit-rate marked Poisson law P₀ is fixed by the hypothesis
  that the identity is a Poisson random measure (`IsPoissonRandomMeasure`, the definition of
  SpatialPointProcessFoundations §5.1, with the law explicit) with intensity `nnvolume` ⊗ Q. Such
  a law exists: the Poisson law of §5.1 is carried by the temporal carrier, since its counts on
  [0, t] × E are finite and its count on {0} × E vanishes almost surely. The internal history
  𝓕 is given by the predicate `IsInternalHistory`: 𝓕ₜ is generated by the restriction of the
  path to [0, t] × E (`pastRestrict`).
- **Locators** are (source, item, printed page) in the editions under
  [References](#references). DVJ I and DVJ II are the two volumes of Daley and Vere-Jones.

## Layer 1: Poisson likelihoods and the absolute-continuity dichotomy

### 1.1 The Poisson likelihood ratio

- `poissonLikelihoodRatio μ W ρ₀ ρ₁ x` is `exp(∫_W (ρ₀ − ρ₁) dμ) · ∏_{u ∈ x} ρ₁(u)/ρ₀(u)`, in
  ℝ≥0∞.
- **Poisson likelihood ratio**
  (`poissonConfigLaw_withDensity_eq_withDensity_poissonLikelihoodRatio`; Kutoyants Thm 1.3,
  (1.27), p. 28; Reiss Thm 3.1.1, p. 78; Brémaud Thm 3.5.2, p. 92). Let μ be σ-finite and
  atomless on a measurable window W, and ρ₀, ρ₁ measurable with finite integrals over W and
  ρ₀ > 0 on W. The Poisson law with intensity ρ₁ · μ on W has density
  `poissonLikelihoodRatio μ W ρ₀ ρ₁` against the one with intensity ρ₀ · μ. Route:
  FiniteGibbsPointProcesses 1.3 with base measure ρ₀ · μ and density ρ₁/ρ₀; the measure
  ρ₀ · μ with density ρ₁/ρ₀ is ρ₁ · μ on W, since ρ₀ > 0 there.

*Needs:* FiniteGibbsPointProcesses 1.2–1.3; SpatialPointProcessFoundations §5.2.

**Checks.**

- μ Lebesgue on W = [0, 1], ρ₀ = 1, ρ₁ = 2: the ratio is `e⁻¹ 2ⁿ` on configurations with n
  points.
- With the same data, the mean of the ratio under the reference law is
  `∑ e⁻¹ 2ⁿ · e⁻¹/n! = 1`.
- With the same data, the ratio turns P₀(N = 3) into `e⁻¹ · 2³ · e⁻¹/3! = 0.180447`, which is
  P(Poisson(2) = 3).
- Dropping the exponential factor (negative control) gives the mean `E 2ᴺ = e` under
  Poisson(1), not 1.
- μ the Dirac mass of weight 1 at a point a, ρ₀ = 1, ρ₁ = 2 (negative control for the atomless
  hypothesis): the configuration {a} has probability `1 − e⁻²` under the second law and
  `1 − e⁻¹` under the first, a ratio of 1.367879, while `poissonLikelihoodRatio` gives
  `2e⁻¹ = 0.735759` there.
- S uncountable with the countable–cocountable σ-algebra, μ the probability that is 0 on
  countable sets and 1 on cocountable ones, W = S, ρ₀ = 1, ρ₁ = 2 (negative control for the
  standing assumption on S): μ is atomless, but a measurable set of n-tuples, n ≥ 1, meets Cⁿ
  in ∅ or in Cⁿ for some cocountable C, so the number of points is not measurable. A
  measurable function below the ratio is at most `2e⁻¹` on almost every n-tuple, n ≥ 1, and the
  right side has total mass `e⁻² (1 + 2(e − 1)) = 0.600424`, not 1.

### 1.2 Absolute continuity on a window

- **Absolute continuity of Poisson laws** (`poissonConfigLaw_absolutelyContinuous_iff`). For
  intensity measures ν₀, ν₁ finite on a measurable window W, atoms allowed, the Poisson law of
  ν₁ on W is absolutely continuous with respect to that of ν₀ iff ν₁|W ≪ ν₀|W. Route: both laws
  are images under the maps `toConfig` of the Poisson sums of the product measures on the
  spaces of n-tuples in W (FiniteGibbsPointProcesses 1.2); if ν₁|W ≪ ν₀|W, each product of
  ν₁|W is absolutely continuous with respect to the product of ν₀|W, so the sums are, and images
  preserve absolute continuity. Otherwise a set A ⊆ W with ν₀(A) = 0 < ν₁(A) gives the
  measurable event that some point lies in A, null under the first law and of positive
  probability `1 − exp(−ν₁(A))` under the second.

*Needs:* FiniteGibbsPointProcesses 1.1–1.2.

**Checks.**

- ν₀ = 0 and ν₁ = Lebesgue on [0, 1]: the first law is the Dirac mass at the empty
  configuration, which the second law gives probability `e⁻¹ < 1`; the second law is not
  absolutely continuous with respect to the first, and ν₁ ≪ ν₀ fails.
- ν₁ = 0 and ν₀ = Lebesgue on [0, 1]: the second law is the Dirac mass at the empty
  configuration, which the first law charges with `e⁻¹ > 0`, so it is absolutely continuous, as
  0 ≪ ν₀.

### 1.3 The Hellinger affinity

- **Hellinger affinity of Poisson laws** (`lintegral_sqrt_poissonConfigDensity_mul`; Kutoyants
  Lemma 1.5, (1.31), p. 29; Reiss Thm 3.2.1, p. 86). For μ σ-finite with μ(W) < ∞ and atomless
  on the measurable window W, and ρ₀, ρ₁ measurable with ∫_W ρ₀ dμ < ∞,
  `∫ √(f₀ f₁) dπ = exp(−½ ∫_W (√ρ₁ − √ρ₀)² dμ)`, where π is `poissonConfigLaw μ W` and fᵢ is
  `poissonConfigDensity μ W ρᵢ`. When ∫_W ρ₁ dμ = ∞ both sides are 0: f₁ vanishes, and
  √ρ₁ − √ρ₀ is not square-integrable on W. Route: expand the integral as a Poisson sum over
  tuples (FiniteGibbsPointProcesses 1.2); the n-th term is
  `exp(μ(W) − ½∫_W (ρ₀ + ρ₁) dμ) (∫_W √(ρ₀ρ₁) dμ)ⁿ e^{−μ(W)}/n!`.

*Needs:* FiniteGibbsPointProcesses 1.2–1.3; SpatialPointProcessFoundations §5.2.

**Checks.**

- μ(W) = 1, ρ₀ = 1, ρ₁ = 4: the Poisson series gives 0.606531 = `e^{−1/2}`.
- Without the square root (negative control) the same series is E₀[f₁] = 1, the total mass,
  not the affinity.
- μ the Dirac mass of weight 1 at a point a, ρ₀ = 1, ρ₁ = 4 (negative control for the atomless
  hypothesis): `poissonConfigLaw μ W` gives ∅ the mass `e⁻¹` and {a} the mass `1 − e⁻¹`, and
  `√(f₀ f₁)` is `e^{−3/2}` and `2e^{−3/2}` there, so the left side is 0.364175, not
  `e^{−1/2} = 0.606531`.
- ρ₀ = ρ₁ = 1/u on W = (0, 1] with μ Lebesgue (negative control for the integrability of ρ₀):
  both densities vanish, so the left side is 0, while the right side is `exp(0) = 1`.

### 1.4 The Kullback–Leibler divergence

- **Kullback–Leibler divergence of Poisson laws** (`klDiv_poissonConfigLaw`). For μ σ-finite and
  atomless on the measurable window W, and ρ₀, ρ₁ measurable with ρ₀ > 0 on W and
  ∫_W ρ₁ dμ < ∞, the divergence of P₁ from P₀, the Poisson laws on W with intensities ρ₁ · μ and
  ρ₀ · μ, is `∫_W (ρ₁ log(ρ₁/ρ₀) − ρ₁ + ρ₀) dμ`, in ℝ≥0∞, with Mathlib's `klDiv`. When
  ∫_W ρ₀ dμ = ∞, P₀ is the zero measure and both sides are ∞. Route: for ∫_W ρ₀ dμ < ∞ the
  logarithm of the ratio of 1.1 is `∑_{u ∈ x} log(ρ₁/ρ₀)(u) + ∫_W (ρ₀ − ρ₁) dμ`; integrate it
  under P₁. For measurable g ≥ 0, `E₁ ∑_{u ∈ X} g(u) = ∫_W g ρ₁ dμ` by the Poisson sums of
  FiniteGibbsPointProcesses 1.2 for the intensity ρ₁ · μ, since almost every tuple has distinct
  entries: the n-th term is `n e^{−a} aⁿ⁻¹/n! · ∫_W g ρ₁ dμ` with `a = ∫_W ρ₁ dμ`. Apply it to
  the positive and negative parts of log(ρ₁/ρ₀); the negative part is integrable, since
  `ρ₁ log(ρ₀/ρ₁) ≤ ρ₀ − ρ₁ ≤ ρ₀`. For ∫_W ρ₀ dμ = ∞ the
  integrand is at least `ρ₀/2 − 3ρ₁/2`, since `ρ₁ log(ρ₀/ρ₁) ≤ √(ρ₀ρ₁) ≤ (ρ₀ + ρ₁)/2`.

*Needs:* 1.1; FiniteGibbsPointProcesses 1.2.

**Checks.**

- ρ₀ = 1, ρ₁ = 2 on a window of mass 1: the Poisson series and the formula both give
  `2 log 2 − 1 = 0.386294`. Omitting −ρ₁ + ρ₀ (negative control) gives 1.386294.
- ρ₁ = 0 with ρ₀ = 1: P₁ is the Dirac mass at the empty configuration, whose P₀-probability is
  `e⁻¹`, so the divergence is 1, the integral of ρ₀; the formula reads 0 · log 0 as 0.
- ρ₀ = 1/u and ρ₁ = 1 on W = (0, 1] with μ Lebesgue: P₀ is the zero measure, so the divergence
  is ∞, and the integral of `log u − 1 + 1/u` is ∞.

### 1.5 The central limit theorem for Poisson integrals

- `poissonIntegral Λ W g x` is `∑_{u ∈ x} g(u) − ∫_W g dΛ`, the Poisson integral of g against
  the centred configuration.
- **Central limit theorem for Poisson integrals** (`tendstoInDistribution_poissonIntegral`;
  Kutoyants Thm 1.2 with the Lindeberg condition (1.21), p. 26). For σ-finite Λₙ, measurable
  windows Wₙ of finite Λₙ-mass on which Λₙ is atomless, and measurable fₙ : S → 𝔼ₚ with
  `∫_{Wₙ} ⟪v, fₙ⟫² dΛₙ = ‖v‖²` for every v (which puts fₙ in L²(Λₙ|Wₙ)), the Lindeberg
  condition `∫_{Wₙ ∩ {‖fₙ‖ > ε}} ‖fₙ‖² dΛₙ → 0` gives convergence in law of the Poisson integrals
  under `poissonConfigLaw` Λₙ Wₙ to the standard Gaussian `multivariateGaussian` 0 1. Kutoyants
  normalizes by the covariance; the identity covariance here is that normalization done. The
  laws `poissonConfigLaw` Λₙ Wₙ are probability measures by FiniteGibbsPointProcesses 1.2; the
  Lean statement takes this as an instance argument.

*Needs:* 1.1; FiniteGibbsPointProcesses 1.2–1.3; Mathlib `TendstoInDistribution` and
`multivariateGaussian`.

**Checks.**

- Λₙ Lebesgue on [0, n] and `fₙ = n^{−1/2}`: the integral is `(N − n)/√n`, whose variance is 1
  at n = 10, 100 and 1000; the Lindeberg integral vanishes once `ε > n^{−1/2}`.
- Λₙ = n δ_a, an atom, and `fₙ = n^{−1/2}` (negative control for the atomless hypothesis): the
  covariance and Lindeberg conditions hold, but the configuration is {a} with probability
  `1 − e^{−n}`, so the Poisson integral is `n^{−1/2} − √n` there and tends to −∞.
- Λ Lebesgue on W = [0, 2] and g(u) = u, with p = 1: under `poissonConfigLaw` Λ W the Poisson
  integral has mean `∫_0^2 u du − 2 = 0`; without the centring term (negative control) the mean
  is 2.
- With the same data, the Poisson integral has variance `∫_0^2 u² du = 8/3 = 2.666667`.

### 1.6 Kakutani's dichotomy

Kakutani's dichotomy is not a target here: it is BayesianInverseProblemsAndGaussianPriors 1.2,
consumed by 1.7. For probability measures μᵢ, νᵢ, i ∈ ℕ, with νᵢ ≪ μᵢ and a finite sum of
squared Hellinger distances (MathematicalStatisticsNonparametric §1.1), the product of the νᵢ is
absolutely continuous with respect to the product of the μᵢ (`Measure.infinitePi`); when the sum
is infinite the products are mutually singular. The factors need not be equivalent.

### 1.7 The Poisson dichotomy

- **Equivalence or singularity of Poisson laws**
  (`absolutelyContinuous_iff_of_isPoissonRandomMeasure`; Brémaud Thm 3.5.4, p. 95; Kutoyants
  Thm 1.4, (1.28)–(1.29), p. 28). Let ν be σ-finite on any measurable space, atoms allowed, and
  h ≥ 0 measurable. If L and L' are laws on `Measure X` under which the identity is a Poisson
  random measure with intensities ν and h · ν, then L' ≪ L iff `∫ (√h − 1)² dν < ∞`, and L' and
  L are mutually singular when the integral is infinite. Route: split X into countably many
  pieces of finite ν-mass and finite (h · ν)-mass, which is possible since h is finite-valued
  and ν is σ-finite; the restrictions of the identity to the pieces are independent
  Poisson random measures (SpatialPointProcessFoundations §6.1), so L and L' are infinite
  products. On a piece B of finite mass the Poisson law is the image of the Poisson sum of the
  product measures on tuples in B, and the tuple likelihood ratio `∏ h(xᵢ) · exp(∫_B (1 − h) dν)`
  is a function of the image measure `∑ δ_{xᵢ}`, so the image has the same Hellinger affinity,
  `exp(−½ ∫_B (√h − 1)² dν)` by the Poisson sum of 1.3's route; this holds with atoms, where the
  image keeps multiplicities. Since both intensities are finite on each piece, each piece law
  of h · ν is absolutely continuous with respect to that of ν (as in 1.2), though not
  conversely where h vanishes. With `cₖ = ∫_{Bₖ} (√h − 1)² dν`, the squared Hellinger distance of
  the k-th piece laws is `2 (1 − exp(−cₖ/2))`, and `∑ (1 − exp(−cₖ/2)) < ∞` iff `∑ cₖ < ∞`. So
  Kakutani's dichotomy (BayesianInverseProblemsAndGaussianPriors 1.2) gives L' ≪ L when the
  integral is finite and L' ⟂ L when it is infinite; then L' ≪ L fails, since L' is a
  probability.

*Needs:* BayesianInverseProblemsAndGaussianPriors 1.2; MathematicalStatisticsNonparametric §1.1;
SpatialPointProcessFoundations §§5.1 and 6.1.

**Checks.**

- `h = 1 + e^{−x}` against Lebesgue measure on [0, ∞): `∫ (√h − 1)² dx = 0.096051 < ∞`, so the
  laws are equivalent although h ≠ 1 everywhere.
- h = 4 against Lebesgue measure on [0, ∞) (negative control for a finite-window intuition):
  the integral is infinite, so the two homogeneous Poisson laws are singular, though their
  restrictions to every bounded window are equivalent.
- h = 0 against a finite ν: L' is the Dirac mass at the zero measure, which L charges with
  `exp(−ν(X)) > 0`, so L' ≪ L, and the integral is ν(X) < ∞. Against Lebesgue measure on
  [0, ∞) the integral is infinite and L has infinitely many points almost surely, so the laws
  are singular.
- One atom of ν-mass 1 and h = 4: the counts at the atom are Poisson(1) and Poisson(4), with
  affinity `exp(−½ (√4 − 1)²) = 0.606531`; the laws of the configurations of
  FiniteGibbsPointProcesses, which forget multiplicities, have affinity 0.869830 (negative
  control: 1.3 does not apply on that carrier when ν has atoms).

## Layer 2: local asymptotic normality and the maximum-likelihood estimator

### 2.1 Poisson experiments and their information

- `poissonExperiment μ W ρ ϑ` is the Poisson law on W with intensity ρ ϑ · μ.
- `poissonLogLikelihood μ W ρ ϑ x` is `∑_{u ∈ x} log ρ(ϑ, u) − ∫_W (ρ(ϑ, ·) − 1) dμ`.
- `psiDot` and `poissonFisherInformation` are as in the Conventions (Kutoyants B2, p. 50).
*Needs:* FiniteGibbsPointProcesses 1.3 and 6.1; Mathlib `gradient`.

**Checks.**

- `poissonConfigDensity_eq_exp_poissonLogLikelihood`, a sanity check of `poissonLogLikelihood`
  on any measurable space: for μ(W) < ∞ and ρ ϑ measurable, positive everywhere and integrable
  on W, `poissonConfigDensity μ W (ρ ϑ) x` is exp(`poissonLogLikelihood μ W ρ ϑ x`), by taking
  logarithms in the density of FiniteGibbsPointProcesses 1.3 and converting the lower integral
  of ρ ϑ into a Bochner integral; it generalizes the log-linear case of its 6.1.
- ρ(ϑ, x) = ϑ, p = 1, at ϑ = 3: `psiDot` is 1/3, the score `d/dϑ log ϑ`.
- With the same ρ, taking `Ψ = √(ρ v/ρ ϑ)` without the factor 2 (negative control) gives 1/6,
  half the score.
- `ρ(ϑ, x) = e^{ϑx}`, p = 1: `psiDot` at v = ϑ is x, the score of the log-linear intensity.
- ρ ≡ ϑ on a window of μ-mass 2 at ϑ = 3: the information is `2 · (1/3)² · 3 = 2/3 = μ(W)/ϑ`.
- With the same data, `∫_W ∇ρ ∇ρᵀ dμ` without the division by ρ (negative control) gives 2.
- `ρ(ϑ, x) = e^{ϑx}` on W = [0, 1] with μ Lebesgue, at ϑ = 0: the information is
  `∫_0^1 x² dx = 1/3`.
- `mulVecE` of the matrix with rows (0, 1) and (1, 0) sends (1, 2) to (2, 1).
- `mulVecE` of the identity matrix is the identity of 𝔼ₚ.
- `mulVecE` of the matrix A with rows (1, 1) and (0, 1) sends (0, 1) to (1, 1); the transpose
  (negative control) would send it to (0, 1).
- ρ ≡ 3 against Lebesgue measure on ℝ with W = [0, 2]: `poissonExperiment` gives the empty
  configuration the mass `e⁻⁶ = 0.002479`.
- With the same data, the expected number of points under `poissonExperiment` is 6.
- With the same ρ and W = ℝ (negative control for the finite intensity mass): the intensity
  mass is infinite, `expNeg ∞ = 0`, and `poissonExperiment` is the zero measure.
- ρ ≡ ϑ on a window of μ-mass 2 at ϑ = 3: the log-likelihood of the empty configuration is
  `−2(3 − 1) = −4`, the logarithm of its density `e² e⁻⁶`.
- Two points with ρ = 1.5 and 0.7, μ(W) = 2 and ∫_W ρ dμ = 3: the density and the exponential of
  the log-likelihood are both 0.386273.
- μ Lebesgue on W = ℝ and `ρ(u) = e^{−|u|}`, so that ∫_W ρ dμ = 2 (negative control for
  μ(W) < ∞): the density is `e⁻² ∏_{u ∈ x} ρ(u)`, since the real part of μ(W) = ∞ is read as 0,
  while ρ − 1 is not integrable, so the log-likelihood reads its integral as 0 and its
  exponential is `∏_{u ∈ x} ρ(u)`.

### 2.2 Local asymptotic normality

- `scoreCovariance Λ q` is the matrix `∫ q qᵀ dΛ`. `KutoyantsLANConditions μ W ρ ϑ q` collects
  Kutoyants' A1–A3 (p. 46) at ϑ with Qₙ = `scoreCovariance` of qₙ under the intensity at ϑ
  and `φₙ = Qₙ^{−1/2}`: positive intensities with finite total mass (A1); qₙ measurable and in
  L², hence in L¹ for the finite intensity measure, Qₙ positive definite, and the Lindeberg
  condition (2.5) (A2); and (2.6) and (2.7) for every u (A3), with the integrand of (2.7)
  integrable.
- **Kutoyants' LAN theorem** (`isLocallyAsymptoticallyNormal_poissonExperiment`; Kutoyants
  Def 2.1, p. 45, and Thm 2.1, p. 47). Under A1–A3 at ϑ, for σ-finite μₙ atomless on Wₙ, the
  experiments `u ↦ poissonExperiment μₙ Wₙ ρₙ (ϑ + φₙ u)` are locally asymptotically normal in
  the sense of `IsLocallyAsymptoticallyNormal`, with identity information and central sequence
  `Δₙ = φₙ ∫ qₙ d(X − Λ_ϑ)`, the `poissonIntegral` of φₙ qₙ. Route: the log likelihood ratio is
  `∑ log Sₙ − ∫ (Sₙ − 1) dΛ_ϑ` with `Sₙ = ρₙ(ϑ_u)/ρₙ(ϑ)`; (2.6) and (2.7) reduce it to
  `⟪u, Δₙ⟫ − ½‖u‖²` plus a term whose variance tends to 0, and 1.5 gives the asymptotic
  normality of Δₙ.
- **Uniform LAN** (Kutoyants Lemma 2.1, p. 51). Under B1–B3 of 2.4 the expansion holds with
  `qₙ = Ψ̇ₙ(ϑ, ϑ, ·) = ∇ log ρₙ(ϑ, ·)` and `φₙ = Iₙ(ϑ)^{−1/2}`, uniformly in ϑ in compact subsets
  of Θ and in bounded u.

*Needs:* 1.1, 1.5, 2.1; MathematicalStatisticsAsymptotic 1.1 and 7.3; Mathlib `CFC.sqrt` and
`Matrix.PosDef`.

**Checks.**

- Constant intensity ϑ = 2 on [0, n], q = 1/ϑ, `φₙ = √(ϑ/n)`, u = 1: in 2000 simulated draws
  (seed 1) the remainder `log Zₙ − (uΔₙ − ½u²)` has mean 0.067, 0.022, 0.007, 0.0023 and
  standard deviation 0.100, 0.033, 0.011, 0.0033 at n = 10, 10², 10³, 10⁴; both decay like
  `n^{−1/2}`.
- A2 without the normalization (negative control): with φₙ = 1, the central sequence
  `∫ q d(X − Λ)` has variance n/ϑ, which does not converge.
- Constant intensity ϑ = 2 on [0, n], as ρ(θ, x) = max(θ, 1) so that A1's positivity holds for
  every θ, with q = 1/ϑ: the integral in (2.6) at u = 1 is 0.001141 at n = 100 and 0.000121 at
  n = 1000, close to `1/(4nϑ)`, so A3's (2.6) holds.
- With the same data, the integral in (2.7) at u = 1 is −0.022387 at n = 100 and −0.007331 at
  n = 1000, tending to 0 like `−1/(3√(nϑ))`.
- With the same data, `φₙ qₙ = 1/√(nϑ)` is constant, so the Lindeberg integral of A2 vanishes
  once `nϑε² > 1`.
- `scoreCovariance` of q = 1/ϑ under `intensityOn` of ϑ · Lebesgue on [0, n] is `n/ϑ`.
- `scoreCovariance` of q(x) = (1, x) under Lebesgue measure on [0, 1] is the matrix with rows
  (1, ½) and (½, ⅓), of determinant 1/12 > 0.
- `scoreCovariance` is not centred (negative control): q ≡ 1 under Lebesgue measure on [0, 1]
  gives 1, while the variance of q is 0.
- `intensityOn μ W ρ ϑ` with ρ(ϑ, x) = x and μ Lebesgue on W = [0, 2] gives W the mass 2.
- `intensityOn μ W ρ ϑ` gives the mass 0 to every set disjoint from W.
- `intensityOn` weights μ by ρ ϑ (negative control): with ρ ≡ 3 and μ(W) = 2 it gives W the
  mass 6, not μ(W) = 2.

### 2.3 The Hájek–Le Cam bound and the convolution theorem

- **Hájek–Le Cam bound for Poisson experiments** (Kutoyants Thm 2.2, (2.9), p. 48; route). Under
  A1–A3 at ϑ, for σ-finite μₙ atomless on Wₙ, every measurable estimator sequence Tₙ and every
  lower semicontinuous loss ℓ : 𝔼ₚ → ℝ≥0∞ that is symmetric with convex sublevel sets,
  `∫ ℓ dN(0, 1)` is at most the supremum over finite sets H of local parameters of
  `lim inf_n max_{h ∈ H} E_{ϑ + φₙ h} ℓ(φₙ⁻¹(Tₙ − ϑ) − h)`. Route: 2.2 and the local asymptotic
  minimax theorem of MathematicalStatisticsAsymptotic 7.6, with information 1, A = 1,
  `cₙ(h) = h` and `Zₙ = φₙ⁻¹(Tₙ − ϑ)`, measurable since Tₙ is.
- **Kutoyants' form of the bound** (Kutoyants Thm 2.2, (2.9), p. 48; route). When ‖φₙ‖ → 0, the
  bound implies Kutoyants' form (2.9), with the supremum over `|ϑ' − ϑ| < δ` and δ → 0. Route:
  every finite set of local parameters lies eventually in each ball around ϑ.
- **Convolution theorem** (Kutoyants Def 2.3 and Thm 2.3, (2.13), p. 49). Under A1–A3 at ϑ the
  limit law of a regular estimator sequence, normalized by φₙ⁻¹, is N(0, 1) convolved with a
  probability law. Route: 2.2 and MathematicalStatisticsAsymptotic 7.5.

*Needs:* 2.2; MathematicalStatisticsAsymptotic 7.5–7.6.

**Checks.**

- Constant intensity ϑ on [0, n] with squared loss and `φₙ = √(ϑ/n)`: the estimator N/n has
  `E(φₙ⁻¹(N/n − ϑ))² = (n/ϑ)(ϑ/n) = 1 = ∫ |z|² dN(0, 1)`, so it attains the bound.
- The constant estimator Tₙ = ϑ with squared loss (negative control for dropping the supremum
  over local parameters): its risk at h = 0 is 0, below the bound 1, but its risk at h is ‖h‖²,
  so the supremum over finite sets is ∞.

### 2.4 The maximum-likelihood estimator

- `IsPoissonMLE μ W ρ Θ T` says that T is measurable and maximizes `poissonLogLikelihood` over
  the closure of Θ at every configuration. `kutoyantsRate μ W ρ ϑ` is `φ(ϑ) = I(ϑ)^{−1/2}`.
- `KutoyantsMLEConditions μ W ρ Θ` collects Kutoyants' B1–B5 (pp. 49–50) on an open bounded convex
  Θ, with `‖g‖²_ϑ = ∫_W |g|² ρ(ϑ, ·) dμ`: positive intensities with finite total mass (B1); C¹
  dependence on the parameter, Ψ̇ ∈ L³, positive definite information, (2.14) and (2.15), and
  continuity of θ ↦ `poissonLogLikelihood` on the closure of Θ at every configuration (B2); (2.16)
  and (2.17) with a sequence λₙ → ∞ (B3); (2.18) with the same λₙ (B4); and (2.19) for an integer m
  > p/2 (B5). Kutoyants asks B1–B5 on Θ only and takes the estimator (2.21), p. 51, in the closure
  of Θ, where it attains the supremum of the likelihood over Θ; the continuity on the closure makes
  that supremum the supremum over the closure, which `IsPoissonMLE` maximizes. Without it the
  intensity at a boundary point is unconstrained (Checks). Kutoyants asks Θ open and bounded (B1, p.
  50); his proof of Lemma 2.2, p. 55, writes the log-likelihood ratio of two parameters as the
  integral of Ψ̇ along the segment joining them, so the segment must lie in Θ, and convexity is the
  hypothesis that makes it do so. Without it B1–B5 do not give consistency (Checks).
- **Kutoyants' theorem on the maximum-likelihood estimator** (`poissonMLE_asymptotics`;
  Kutoyants Thm 2.4, (2.22)–(2.24), p. 51). Under B1–B5, for σ-finite μₙ atomless on Wₙ and
  maximum-likelihood estimators Tₙ, at every ϑ ∈ Θ: Tₙ → ϑ in probability;
  `Iₙ(ϑ)^{1/2}(Tₙ − ϑ)` converges in law to N(0, 1); and for every r > 0 its r-th absolute moment
  converges to that of N(0, 1). Route: Lemma 2.1 gives uniform LAN; B4 and B5 give the
  Hellinger-distance bounds of Ibragimov and Has'minskii (Kutoyants Thm A.1, p. 252), which give
  the three conclusions.
- **Uniformity and efficiency** (Kutoyants Thm 2.4, p. 51, and Prop 2.1, p. 58). Under the
  hypotheses of the previous headline, the three conclusions hold uniformly in ϑ on compact
  subsets of Θ, and the estimator is asymptotically efficient in the sense of Kutoyants Def 2.2
  for losses with polynomial majorants.
- **The Ibragimov–Has'minskii theorem** (Kutoyants Thm A.1, (A.1)–(A.4), p. 252). Let the
  normalized likelihood ratios Zₙ(u) be continuous in u, uniformly in ϑ on compacts satisfy
  the moment bound (A.1) on `|Zₙ(u₂)^{1/m} − Zₙ(u₁)^{1/m}|^m` with an exponent α greater than the
  dimension and the tail bound `E Zₙ(u)^{1/2} ≤ exp(−g(|u|))` (A.2), have finite-dimensional laws
  converging to those of a limit Z whose maximum is attained at a unique point û. Then the
  maximizer of Zₙ is consistent, its normalized error converges in law to û, and its moments
  converge (A.3)–(A.4). Under uniform LAN the limit Z is the Gaussian shift and û is N(0, 1).

*Needs:* 2.1–2.2; MathematicalStatisticsAsymptotic 1.1; Mathlib `TendstoInDistribution`,
`multivariateGaussian` and `CFC.sqrt`.

**Checks.**

- Constant intensity ϑ = 2 on [0, n]: Tₙ = N/n and Iₙ = n/ϑ, so `Iₙ^{1/2}(Tₙ − ϑ)` has second
  moment 1 and fourth moment `3 + 1/(nϑ)`, which is 3.05 at n = 10 and 3.0005 at n = 1000, tending
  to the Gaussian value 3.
- Normalizing by Iₙ instead of `Iₙ^{1/2}` (negative control): the second moment of
  `Iₙ(Tₙ − ϑ)` is Iₙ = n/ϑ, which diverges.
- Constant intensity on Wₙ = [0, n] with Θ = (a, b), 0 < a < b, as ρ(θ, x) = max(θ, a/2), so
  that B1 holds: B2 holds, since the supremum in (2.14) is b/n and the ratio in (2.15) is
  `√(θ₁/θ₂) ≤ √(b/a)`.
- With the same data, B3 and B4 hold with `λₙ = n^{1/4}` and the exponent ½ in (2.18): the term
  of (2.16) is `n^{1/4} · θ^{5/2} θ₁^{−3} n^{−1/2}` and that of (2.17) is at most
  `b n^{−1/2}/a²`, both tending to 0, and the term of (2.18) is at least `a^{3/4}/√b`.
- With the same data, B5 holds with m = 1: the supremum in (2.19) is `θ²/θ₁² ≤ b²/a²`.
- The same family on Θ = (0, b) (negative control for B2): the ratio `√(θ₁/θ₂)` in (2.15) is
  unbounded, so `KutoyantsMLEConditions` fails.
- `opNormₑ` of the diagonal matrix with entries 2 and 3 is 3.
- `opNormₑ` of the identity matrix is 1.
- `opNormₑ` of the matrix with rows (1, 1) and (0, 1) is the golden ratio 1.618034 (negative
  control: the Frobenius norm would give `√3 = 1.732051`).
- `kutoyantsRate` of ρ ≡ ϑ on a window of μ-mass n is `√(ϑ/n)`, which is 0.141421 at ϑ = 2 and
  n = 100.
- `kutoyantsRate` of the diagonal information with entries 4 and 9 is the diagonal matrix with
  entries ½ and ⅓.
- With ρ ≡ ϑ = 2 and n = 100, the square root of the information instead of the inverse square
  root (negative control) gives 7.071068, not 0.141421.
- Θ = (1, 5), ρ(θ, x) = max(θ, ½) on a window of μ-mass 10: the log-likelihood is
  `N log θ − 10(θ − 1)`, and a configuration with N = 30 points has the maximum-likelihood
  value 3.
- With the same data, N = 80 gives the value 5 on the boundary of Θ; over the open set Θ the
  log-likelihood has no maximizer (negative control for the closure in `IsPoissonMLE`).
- With the same data, the empty configuration gives the value 1, where `−10(θ − 1)` is largest.
- Θ = (1, π), Wₙ = [0, n + 1] with μ Lebesgue, ρₙ(θ, x) = max(θ, ½) for θ ≠ π, and
  ρₙ(π, ·) equal to `2(1 + εₙ)` on the first half of Wₙ and `2(1 − εₙ)` on the second, with
  `εₙ = (2(n + 1))^{−1/2}` (negative control for the continuity on the closure): every other
  field holds, as for Θ = (1, 5) above, since none mentions the boundary point π. At ϑ = 2 the
  log-likelihood at π exceeds its supremum over [1, π) with a probability tending to
  `P(Z₁ > ½ + ½ Z₀²) = 0.200662`, for independent standard normals Z₀, Z₁; on that event every
  maximizer over the closure is π, so it is not consistent.
- p = 1, Wₙ = [0, n′] with n′ = n + 1 and μ Lebesgue, and Θ the union of (1, 2) and the
  intervals `(aⱼ, aⱼ + 4^{−j})`, `aⱼ = 3 + 2^{−j}`, j ≥ 1 (negative control for convexity).
  Put `Hₙ = e^{10n′} − 1`, `wₙ = √n′/Hₙ`, `A_{n,j} = [(j − 1)wₙ, j wₙ)`, `h_{n,j} = Hₙ` for
  `j ≤ ⌈n′/wₙ⌉` and 0 otherwise, and ρₙ(θ, x) = θ on [1, 2],
  `5(1 + θ − aⱼ)(1 + h_{n,j} 1_{A_{n,j}}(x))` on the closure of the j-th interval, and 5
  elsewhere. The score on each component is free of x, and B1–B5 and the continuity on the
  closure hold, with `λₙ = n^{1/4}`, exponent ½ in (2.18) and m = 1, as for the constant family
  above; a compact K ⊆ Θ meets finitely many components. At ϑ = 3/2 a configuration with between
  1 and 3n′ points (probability tending to 1) has log-likelihood at least `6n′ − 5√n′` at the
  left end of the interval whose set `A_{n,j}` holds a point, and at most `N log 2 ≤ 2.08 n′` on
  [1, 2] (23.75 against 12.48 at n = 5): every maximizer is at least 3.

### 2.5 Fixed and growing windows

- **Repeated observation on a fixed window** (route). The Fisher information of the intensity
  n · μ is n times that of μ, since Ψ̇ does not depend on μ and the integral against n · μ is n
  times the integral against μ. Hence on a fixed window with n independent copies, whose
  superposition is the Poisson law with intensity n ρ ϑ · μ, the normalization of 2.4 is
  `(nI)^{−1/2}`, and the classical √n-rate follows from 2.4 when B1–B5 hold for the intensities
  n ρ(ϑ, ·) · μ.
- **Periodic intensities** (Kutoyants (2.67)–(2.68), p. 78, Example 2.1 and Prop 2.3,
  pp. 79–80). Let ω > 0 and the amplitude a range over a bounded interval Θ = (α, β), observed
  on [0, n] with Lebesgue reference measure. In model A, `S(a, x) = (a/2)(1 + cos ωx) + λ₀` with
  λ₀ > 0 and α > 0; in model B, `S(a, x) = b exp(a cos ωx)` with b > 0. In both models the
  maximum-likelihood estimator of a is consistent, uniformly on compact subsets of Θ, and
  `√n(âₙ − a)` converges in law to N(0, σ²), with
  `σ² = 2a / (1 − 2q + 2q^{3/2}(1 + q)^{−1/2})`, q = λ₀/a, in model A, and
  `σ² = 1/(b I₀''(a))` in model B, where `I₀(a) = (2π)⁻¹ ∫_0^{2π} e^{a cos y} dy`. Route: both
  families are smooth in a, B1–B5 hold (Kutoyants checks B4 on p. 80), and σ⁻² is the average
  over a period of the Fisher information density `(∂ₐS)²/S`; then 2.4.

*Needs:* 2.1, 2.4.

**Checks.**

- n = 5 copies of a window of mass 2 with ρ ≡ ϑ = 3: the information is `10/3 = 5 · 2/3`.
- `tendsto_poissonFisherInformation_linearTrend`, a sanity check of `poissonFisherInformation`
  on growing windows (adaptation of Kutoyants Example 2.5, p. 84): for ρ(ϑ, x) = ϑx + a with
  a > 0 and ϑ > 0 on Wₙ = [0, n], `Iₙ(ϑ)/n² → 1/(2ϑ)`, from
  `Iₙ = ∫_0^n x²/(ϑx + a) dx = n²/(2ϑ) − an/ϑ² + (a²/ϑ³) log(1 + ϑn/a)`.
- ϑ = 2, a = 1: `Iₙ/n²` is 0.228806, 0.247566, 0.249751, 0.249975 at n = 10, 10², 10³, 10⁴,
  tending to 0.25.
- With the same data, quadrature of the integral at n = 100 agrees with the closed form
  2475.662913.
- With the same data, the normalization of the fixed-window case (negative control) fails:
  `Iₙ/n` is 24.756629 at n = 100 and tends to ∞.
- Model A with a = 2, λ₀ = 0.7: the closed form of σ² and the inverse of the period average of
  `(1 + cos y)²/(4((a/2)(1 + cos y) + λ₀))` are both 6.093636.
- Model B with a = ½, b = 1.3: `1/(b I₀''(a))` and the inverse of the period average of
  `b cos²y e^{a cos y}` are both 1.404488.

## Layer 3: temporal point processes and their compensators

### 3.1 The temporal carrier and the internal history

- `TemporalPointMeasure E` is the type of marked point measures on ℝ≥0 × E with no mass on
  {0} × E, with the subtype σ-algebra and the coercion to measures.
  `TemporalPointMeasure.IsTimeSimple` says that the ground measure, the image on ℝ≥0, has mass at
  most 1 at every time (Brémaud §A.4, p. 535; DVJ II Def 14.2.III, p. 379, for the ground
  process).
- `pastRestrict t ω` is ω restricted to [0, t] × E, and `IsInternalHistory 𝓕` says that 𝓕ₜ is
  generated by `pastRestrict t`.
- **Events and the internal history** (Brémaud Thm A.4.1, p. 535). A time-simple path is
  `∑ₖ δ_{(Tₖ, Zₖ)}` with strictly increasing event times Tₖ, finitely many in each bounded
  interval; the event times are stopping times of the internal history, and `𝓕_{Tₙ}` is
  generated by the first n events (T₁, Z₁), …, (Tₙ, Zₙ). Route for the decomposition: a
  σ-finite integer-valued measure on a countably separated space is the sum of its atoms, the
  argument of the atomic decomposition of SpatialPointProcessFoundations §1.1.
- **The internal history generates the σ-algebra** (route). For an internal history 𝓕, the
  supremum of the 𝓕ₜ over t is the σ-algebra of `TemporalPointMeasure E`. Route: that σ-algebra
  is generated by the evaluations ω ↦ ω(A), and ω(A) is the increasing limit of
  `pastRestrict t ω (A)` as t → ∞.

*Needs:* SpatialPointProcessFoundations §1.1; StochasticCalculus §0.4 (stopping times).

**Checks.**

- `δ_{(1, a)} + δ_{(2, b)}` is a time-simple temporal point measure.
- `2 δ_{(1, a)}`, a double event, is a temporal point measure that is not time-simple.
- With a ≠ b, `δ_{(1, a)} + δ_{(1, b)}` is a temporal point measure that is simple as a measure
  on ℝ≥0 × E but not time-simple (negative control: simplicity of the marked measure is weaker).
- `δ_{(0, a)}` is a marked point measure but not a temporal one.
- `∑_{k ≥ 1} δ_{(1/k, a)}` has infinite mass on [0, 1] × E and is not a marked point measure.
- For `ω = δ_{(1, a)} + δ_{(3, b)}`, `pastRestrict` 2 ω is `δ_{(1, a)}`.
- For an internal history 𝓕, `𝓕 0` is trivial: `pastRestrict 0 ω` is the zero measure for every
  temporal ω, which has no mass at time 0.
- For an internal history 𝓕, the count ω ↦ ω((0, 1] × E) is `𝓕 1`-measurable.
- For an internal history 𝓕, the first event time is a stopping time: `{T₁ ≤ t}` is the event
  that `pastRestrict t ω` has mass at least 1.
- The count ω ↦ ω((0, 2] × E) is not `𝓕 1`-measurable for an internal history (negative control
  for adaptedness): the paths 0 and `δ_{(3/2, a)}` have the same past at time 1 and different
  counts.

### 3.2 Compensators and stochastic intensities

- `IsPredictableIntegrand 𝓕 H` says that H is measurable for the product of the predictable
  σ-algebra of 𝓕 on ℝ≥0 × Ω with the σ-algebra of E.
- `IsCompensator P 𝓕 N A` says that N is adapted to 𝓕, that A is a random element of
  `MarkedLocallyFiniteMeasure` ℝ≥0 E with `(t, ω) ↦ A(ω)((0, t] × B)` predictable for every
  measurable B, and that `E ∫ H dN = E ∫ H dA` for every nonnegative predictable H (DVJ II
  Def 14.1.I, p. 358, Def 14.2.III, p. 379, and Prop 14.2.V, p. 382; Brémaud Thm 5.1.20,
  p. 173). Existence of compensators in a general history is not a target.
- `HasStochasticIntensity P 𝓕 N Q lam` says that lam is predictable and that
  (`nnvolume` ⊗ Q) with density `lam(·, ω, ·)` is a compensator of N (DVJ II Def 14.3.I(b),
  p. 390; Brémaud Def 5.1.23, p. 174).
- **Uniqueness of compensators** (`IsCompensator.ae_eq`; DVJ II Thm 14.1.VII, p. 367, and
  Prop 14.2.V, p. 382). For E standard Borel and P a probability, two compensators of N in 𝓕
  agree almost surely as measures. Route: the measures `P(dω) A(ω)(dt dz)` and
  `P(dω) A'(ω)(dt dz)` agree on the product of the predictable σ-algebra with that of E, by the
  compensator identity, and are σ-finite there: the predictable sets
  `Gₙ = {(t, ω) : t ≤ n, A(ω)((0, t] × E) + A'(ω)((0, t] × E) ≤ n}` increase to
  (0, ∞) × Ω, since A(ω) and A'(ω) are finite on [0, t] × E, and carry mass at most n. Both
  charge {0} × E with mean E N({0} × E) = 0. For B in a countable generating algebra of E, the
  difference of the predictable finite-variation processes `A((0, t] × B)` and
  `A'((0, t] × B)` stopped on Gₙ has a Doléans measure that vanishes on predictable sets, so the
  difference is indistinguishable from 0 (the uniqueness part of DVJ II Thm 14.1.VII); a
  countable union of null sets and the π-λ theorem give `A(ω) = A'(ω)` almost surely. The
  Doléans-measure uniqueness of StochasticCalculus 2.5 is stated on a usual basis; it applies
  here because the predictable σ-algebras of 𝓕 and of its usual augmentation agree
  on (0, ∞) × Ω up to evanescent sets, and neither N nor A charges time 0.
- **Uniqueness of intensities** (`HasStochasticIntensity.ae_eq`; DVJ II Prop 14.3.II(b),
  p. 391; Brémaud Thm 5.1.38(a), p. 182). For E standard Borel, P a probability and Q σ-finite,
  two stochastic intensities of N relative to Q agree dt P(dω) Q(dz)-almost everywhere. Route:
  uniqueness of compensators, and densities of equal σ-finite measures agree almost everywhere.

*Needs:* 3.1; SpatialPointProcessFoundations §1.1; StochasticCalculus §2.5 (dual predictable
projections); Mathlib `Filtration.predictable`.

**Checks.**

- One event at a deterministic time s > 0 with mark law κ: in the internal history the
  compensator is δ_s ⊗ κ, a fixed atom, so no stochastic intensity exists (negative control:
  compensators need not have densities).
- Changing an intensity at one fixed time t₀ gives another predictable intensity with the same
  compensator: uniqueness holds almost everywhere, not pointwise.
- A deterministic measurable H(t, ω, z) = f(t) g(z) is a predictable integrand.
- t ↦ ω((0, t) × E), the count strictly before t, is left-continuous and adapted, hence a
  predictable integrand.
- t ↦ ω((0, t] × E) is adapted but not a predictable integrand under P₀ (negative control):
  otherwise N would be a compensator of itself, and uniqueness would make it equal to the
  compensator `nnvolume` ⊗ Q of 3.4, which has no atoms.
- One event at X ~ Exp(γ) and no marks: `γ · 1{t ≤ X}` is a stochastic intensity in the internal
  history, with compensator `γ (t ∧ X)`.

### 3.3 Compensated integrals

- **Compensated integrals are martingales** (`martingale_compensated_integral`; Brémaud
  Thm 5.1.31, (5.11)–(5.12), pp. 177–178; DVJ II Def 14.1.I, p. 358, for indicator
  integrands). For P a probability, a compensator A of N in 𝓕 and a predictable real H with
  `E ∫_{(0,t] × E} |H| dA < ∞` for every t, the process
  `t ↦ ∫_{(0,t] × E} H dN − ∫_{(0,t] × E} H dA` is a martingale. Brémaud states it for an
  intensity kernel; the proof uses only the compensator identity. Route: apply that identity to
  H⁺ and H⁻ times the predictable indicator of (s, t] × F, F ∈ 𝓕ₛ.

*Needs:* 3.2; Mathlib `Martingale`.

**Checks.**

- Unit-rate Poisson process and H = 1: the martingale is `Nₜ − t`, of mean 0.
- H(t) = 1{t = T₁} (negative control for predictability): H sees the event at T₁ itself and
  is not predictable; `∫_{(0,1]} H dN = 1{T₁ ≤ 1}` has mean `1 − e⁻¹ = 0.632121` and
  ∫ H dt = 0, so the compensated integral is not centred.

### 3.4 The hazard compensator and the Poisson intensity

- **Hazard compensator** (DVJ II Thm 14.1.IV, (14.1.13), p. 364, and Thm 14.2.IV(b), (14.2.9),
  p. 381; Brémaud Thms 5.2.2–5.2.3, pp. 187–188). Let N be time-simple, in its internal
  history, and let `G_{n+1}` be a regular conditional law of the next interval and mark
  (Tₙ₊₁ − Tₙ, Zₙ₊₁) given `𝓕_{Tₙ}`, with mass at ∞ when there is no further event. On
  (Tₙ, Tₙ₊₁] the compensator is `G_{n+1}(d(u − Tₙ) × L) / G_{n+1}([u − Tₙ, ∞] × E)`, the ratio
  read as 0 where the survival function vanishes (DVJ assume that it does not). When `G_{n+1}`
  has a density `g_{n+1}(·, z)` against ds Q(dz), the intensity on (Tₙ, Tₙ₊₁] is
  `g_{n+1}(t − Tₙ, z) / G_{n+1}([t − Tₙ, ∞] × E)`. Conversely the intensity determines each
  `G_{n+1}`: its survival function is `exp(−∫ λ)` over the interval, and
  `G_{n+1}(du × dz) = λ exp(−∫ λ) du Q(dz)`.
- **Intensity of the Poisson process** (`hasStochasticIntensity_one_of_isPoissonRandomMeasure`;
  route). Under P₀ the canonical process has intensity 1 relative to Q in its internal history.
  Route: by the restriction theorem of SpatialPointProcessFoundations §6.1 the path on
  (s, ∞) × E is independent of 𝓕ₛ, which gives `E[1_F N((s, t] × B)] = P₀(F)(t − s)Q(B)` for
  F ∈ 𝓕ₛ; predictable rectangles generate the predictable σ-algebra, and the identity extends
  by monotone classes. The unmarked case is the filtered Poisson process of StochasticCalculus
  §§0.6 and 2.1.
- **Poisson embedding** (route). Let Π be a Poisson random measure on ℝ≥0 × E × ℝ≥0 with
  intensity `nnvolume` ⊗ Q ⊗ `nnvolume`, adapted to 𝓕, whose restriction to (t, ∞) × E × ℝ≥0
  is independent of 𝓕ₜ for every t, and let f ≥ 0 be predictable with `∫_0^T ∫ f dQ dt < ∞`
  almost surely for every T. Then `N(dt × dz) = Π(dt × dz × [0, f(t, z)])` is a temporal point
  process with stochastic intensity f relative to Q in 𝓕. Route: the argument of the previous
  headline gives Π the compensator `nnvolume` ⊗ Q ⊗ `nnvolume` against predictable integrands
  of (t, z, u); integrate H(t, z) 1{u ≤ f(t, z)}.

*Needs:* 3.1–3.3; SpatialPointProcessFoundations §§5.1 and 6.1; StochasticCalculus §§0.6 and
2.1.

**Checks.**

- One event at X ~ Exp(γ): the hazard g/(1 − G) is γ, and the compensator is γ (t ∧ X).
- Renewal intervals with the Gamma(2, 2) law, of mean 1: the intensity at time u after the last
  event is 4u/(1 + 2u), which is 4/3 at u = 1 and tends to 2. The mean rate is 1 but the
  intensity is not constant, so the process is not Poisson (negative control for 4.4's
  Watanabe characterization).
- One event at a deterministic time s: `G₁ = δ_s` and the formula gives the atom A({s}) = 1 of
  3.2.
- Under P₀ with Q uniform on [0, 1]: `E N((1, 3] × [0, ½]) = 2 · ½ = 1`.
- A history that knows N₁ at time 0 (negative control for the history): `E[N₁ | 𝓕₀] = N₁`, so
  1 is not an intensity there.
- Constant f = γ embeds the Poisson process of rate γ; its count on (0, 1] × E has mean γ.

## Layer 4: counting-process likelihood, Girsanov and Jacod

### 4.1 Jacod's likelihood

- `jacodLikelihood Q lam T ω`, written L(T), is, in ℝ≥0∞, the product of
  `exp(∫_{(0,T] × E} log λ dω)`, of `expNeg(∫_{(0,T] × E} λ ds Q(dz))` and of
  `exp(∫_{(0,T] × E} 1 ds Q(dz))`. For a time-simple path with events (Tₖ, Zₖ) and
  `∫_0^T ∫ λ Q(dz) ds < ∞` it is `∏_{Tₖ ≤ T} λ(Tₖ, Zₖ) · exp(−∫_0^T ∫ (λ − 1) Q(dz) ds)` (Brémaud
  (5.33), p. 198, with μh = λ and unit reference rate; DVJ I Prop 7.3.III, (7.3.5)–(7.3.6),
  p. 251), and its logarithm is the log-likelihood
  `∫_{(0,T] × E} log λ dω − ∫_{(0,T] × E} (λ − 1) ds Q(dz)`. Where the integral of λ is infinite,
  L(T) is 0.
- `stoppedIntensity lam T` is λ on (0, T] and 1 afterwards.
- *Remark.* The product form also makes sense for an intensity that vanishes, with the factor 0
  at an event where λ = 0. `jacodLikelihood` takes λ > 0, and that extension is not a separate
  target.
- **The Doléans-Dade identity** (route). On a time-simple path with finitely many events in
  (0, t] and `∫_0^t ∫ λ Q(dz) ds < ∞`,
  `L(t) = 1 + ∫_{(0,t] × E} L(s−)(λ(s, z) − 1) (N(ds × dz) − ds Q(dz))`, a pathwise identity of
  Lebesgue–Stieltjes integrals. Route: between events L solves
  `dL = −L ∫ (λ − 1) dQ ds`, and at an event (Tₖ, Zₖ) it is multiplied by λ(Tₖ, Zₖ).

*Needs:* 3.1; SpatialPointProcessFoundations §5.2; StochasticCalculus (Conventions) for
`nnvolume`.

**Checks.**

- λ ≡ c with c > 0: the likelihood is `c^{N_T} e^{−(c−1)T}`; its mean under the unit Poisson
  law is `∑ e^{−T} Tᵏ/k! · cᵏ e^{−(c−1)T} = 1`.
- Writing exp(−∫ λ) without the +1 (negative control) gives the likelihood `c^{N_T} e^{−cT}`,
  whose mean under the unit Poisson law is `e^{−T}`, not 1 (0.272532 at T = 1.3): the reference
  law has rate 1, and its own compensator enters the ratio.
- λ ≡ c on a path without events: the Doléans-Dade identity reads
  `e^{−(c−1)t} = 1 − (c − 1)∫_0^t e^{−(c−1)s} ds`, which holds.
- λ ≡ 2 and T = 1: `stoppedIntensity lam T` is 2 at time 1 and 1 at time 1.5.
- λ ≡ 1: `stoppedIntensity lam T` is 1 at every time, the intensity of P₀.
- `stoppedIntensity` continues with 1 after T, not 0 (negative control): the tilt by L(T)
  leaves the law of the path after T unchanged, a unit-rate Poisson process, which has events
  after T almost surely.

### 4.2 The likelihood process

- **The likelihood process is a supermartingale** (`supermartingale_jacodLikelihood`; Brémaud
  Thm 5.5.1, p. 198; DVJ II Cor 14.4.II, p. 403). Under the unit-rate Poisson law, for a
  positive predictable λ with `∫_{(0,t] × E} λ ds dQ < ∞` for every path and every t, t ↦ L(t) is
  a supermartingale in the internal history. Route: by the Doléans-Dade identity of 4.1, L is
  a nonnegative local martingale by the compensated-integral martingale of 3.3, with the
  compensator ds Q(dz) of P₀ (3.4). Localize at the first time σₙ at which L or
  `∫_{(0,t] × E} λ ds dQ` reaches n: before σₙ, L(s−) ≤ n, so the integrand `L(s−)(λ − 1)` has
  `E ∫_{(0,t ∧ σₙ] × E} |L(s−)(λ − 1)| ds dQ ≤ n(n + t)`, and σₙ → ∞ since both are finite on
  bounded intervals. A nonnegative local martingale is a supermartingale by Fatou's lemma.
- **Mean one under a deterministic bound** (`martingale_jacodLikelihood`; Brémaud, p. 204, the bound
  after (5.38)–(5.39), and Example 5.5.3, pp. 200–201, for a bounded intensity). If λ(t, ω, z) ≤
  K(t) with K locally integrable, then L is a martingale and E L(T) = 1 for every T. Route: λ ≥ 0
  and Q is a probability, so for s ≤ t, `0 ≤ L(s) ≤ eᵗ ∏_{Tₖ ≤ t} max(1, K(Tₖ))`. By the exponential
  formula for the Poisson law P₀, the right side has mean `eᵗ exp(∫_0^t (max(1, K) − 1) ds) < ∞`. So
  the nonnegative local martingale of the previous headline is dominated on [0, t] by an integrable
  variable, and dominated convergence along the localizing times σₙ makes it a martingale.

*Needs:* 3.3–3.4, 4.1; Mathlib `Supermartingale` and `Martingale`.

**Checks.**

- Pure birth intensity `λ = (N_{t−} + 1)²` (negative control for dropping the bound): the
  tilted law is the pure birth process with rates k², which explodes, and on the locally finite
  canonical space E L(T) = P(S > T) for the explosion time S, with
  `P(S > t) = 2 ∑_{k ≥ 1} (−1)^{k+1} e^{−k² t}`. This is 0.963945, 0.699374, 0.270000 at
  T = 0.5, 1, 2 (Monte Carlo at T = 1: 0.6999). The supermartingale is strict.
- λ ≡ 2 at T = 1.3: E L(T) = 1.
- λ ≡ K ≡ 4 at t = 1: the dominating variable `e · 4^{N₁}` has mean `e · e³ = e⁴ = 54.598150`.
- λ ≡ K ≡ 4 at t = 1 (negative control for a second-moment route under the stated bound):
  `E L(1)² = E 16^{N₁} e⁻⁶ = e⁹ = 8103.083928`, larger than `exp(∫_0^1 K) = e⁴`, so a bound of
  the second moment by `exp(∫ K)` fails and only local integrability of K is used.

### 4.3 The Girsanov theorem for point processes

- **Girsanov's theorem for point processes**
  (`hasStochasticIntensity_withDensity_jacodLikelihood`; Brémaud Thm 5.5.1, pp. 198–199; DVJ II
  Prop 14.4.III, (14.4.5), p. 405). Under the hypotheses of 4.2, if E L(T) = 1, then under
  P₀ with density L(T) the canonical process has intensity `stoppedIntensity lam T` relative to Q
  in the internal history. Route: by the Bayes formula (StochasticCalculus 7.3) a process M is a
  martingale under the tilted law iff L M is one under P₀; apply this to the compensated
  integrals of predictable integrands (3.3, with the compensator of P₀ from 3.4) and the product
  rule for the Doléans-Dade identity of 4.1.

*Needs:* 3.2–3.4, 4.1–4.2; StochasticCalculus 7.3.

**Checks.**

- λ ≡ 2 at T = 1.3: the tilted law of N(T) is Poisson(2.6), with `P(N(T) = 3) = 0.217572` from
  both the tilted series and the Poisson formula.
- After T the intensity is 1, not λ (negative control for the stopped form): the tilt by L(T)
  leaves the conditional law of the path after T unchanged.

### 4.4 Jacod's formula and uniqueness

- **Jacod's formula** (`eq_setLIntegral_jacodLikelihood`; DVJ I Prop 7.2.III, (7.2.4)–(7.2.5),
  p. 232, and Prop 7.3.III, p. 251; DVJ II Prop 14.4.I, (14.4.2)–(14.4.3), pp. 401–402; Karr
  Thm 2.31, (2.34), p. 71). Let P be a probability law on the canonical space, time-simple almost
  surely, with positive intensity λ relative to Q in the internal history. Then
  `P(A) = ∫_A L(T) dP₀` for every A in `𝓕_T`. Route: the hazard compensator of 3.4 writes the
  internal intensity through the conditional laws of the successive intervals and marks; these
  give the Janossy densities of P on (0, T], and the product of the hazards with the survival
  factors is L(T) times the Poisson Janossy density. On paths where the integral of λ over
  (0, T] is infinite, the survival factor and L(T) are both 0.
- **Uniqueness of the law** (`eq_of_hasStochasticIntensity`; DVJ I Prop 7.2.IV, p. 233, and
  Prop 7.3.IV, p. 251). Two time-simple probability laws with the same internal intensity, which
  may vanish, are equal. Route: by the converse half of the hazard compensator of 3.4 the
  intensity determines the conditional laws of the successive intervals and marks, hence the law
  on each `𝓕_T`; the internal history generates the σ-algebra of the canonical space (3.1).
- **Converse** (Karr Thm 2.31, p. 71, proof pp. 75–76): if P restricted to `𝓕_T` has density
  L(T) against P₀ restricted to `𝓕_T`, then P has intensity λ on (0, T]; this is 4.3 applied to
  P.
- **Watanabe's characterization** (`eq_of_hasStochasticIntensity_one`; DVJ II Prop 14.1.VI and
  Example 14.1(d), p. 365). A time-simple probability law under which the canonical process has
  intensity 1 relative to Q in its internal history is P₀. Route: P₀ has intensity 1 (3.4) and
  is time-simple almost surely, since its ground process is Poisson with the diffuse intensity
  `nnvolume` (SpatialPointProcessFoundations §§5.4 and 6.1); then uniqueness of the law. DVJ
  treat the unmarked case.

*Needs:* 3.1–3.4, 4.1, 4.3; SpatialPointProcessFoundations §§5.1, 5.4 and 6.1.

**Checks.**

- Two-point configuration on (0, 1] with λ ≡ c and no marks: `L(1) = c² e^{−(c−1)}`, the
  Janossy density `c² e^{−c}` divided by the Poisson Janossy density `e⁻¹`.
- A doubled Poisson process 2N (negative control for time-simplicity in Jacod's formula): its
  compensator 2t has intensity 2, but its events come in pairs, which the Poisson law never
  shows; it is not absolutely continuous with respect to P₀, so the formula needs
  time-simplicity.
- The process `2 N(t/2)` for a unit-rate Poisson process N, without marks (negative control for
  time-simplicity in Watanabe's characterization): its compensator in its internal history is
  `2 · t/2 = t`, so it has intensity 1, but its jumps have size 2 and its law is not P₀.

### 4.5 Point processes from bounded intensities

- **Bounded intensities define a unique law** (`existsUnique_law_of_bounded_intensity`; route
  from 4.2–4.4). For a predictable λ with c ≤ λ ≤ C, c > 0: `E_{P₀} L(T) = 1`; under P₀ with
  density L(T) the canonical process has intensity `stoppedIntensity lam T`; and every
  time-simple probability law with that intensity equals P₀ with density L(T).
- **Other constructions** (Brémaud Thm 5.4.1, p. 197). The same law is the Poisson embedding
  of 3.4 with f = λ, and, without marks, the time change of a unit-rate Poisson process by the
  cumulative intensity (Brémaud's construction); the constructions agree by uniqueness.
- **Filtered likelihood** (Brémaud Thm 5.5.7, (5.40), p. 204). Let (Ω, R) be a probability space
  with a history 𝓖 that contains the internal history 𝓕 of a marked point process X, and let X be,
  under R and in 𝓖, the unit-rate marked Poisson process with mark law Q (intensity 1 relative to Q
  in 𝓖). Let λ > 0 be 𝓖-predictable with `∫_0^T ∫ λ Q(dz) ds < ∞` R-almost surely, let L(T) be the
  product formula of 4.1 with this λ, suppose that L(T) has mean 1 under R, and put P = L(T) · R.
  Let λ̂ be the 𝓕-predictable projection of λ under P: an 𝓕-predictable process with the same P-mean
  of `∫ H λ ds Q(dz)` and of `∫ H λ̂ ds Q(dz)` for every 𝓕-predictable H ≥ 0, a version of
  `E_P[λ(t, z) | 𝓕_{t−}]`, chosen positive, as λ > 0 allows. Then for every t ≤ T the product
  formula with λ̂ in place of λ is a version of `E_R[L(t) | 𝓕ₜ]`, the density of P against R on 𝓕ₜ.
  Brémaud assumes in addition that L(T) is square-integrable under R, which his martingale route
  uses and this route does not. Route: the route of 4.3 runs in 𝓖 (3.3 holds in any history), so λ
  is the 𝓖-intensity of X under P on (0, T]; for 𝓕-predictable H the defining identity of λ̂ makes
  λ̂ the 𝓕-intensity of X under P; the law of X under P is absolutely continuous with respect to P₀,
  the law of X under R, hence time-simple; Jacod's formula of 4.4 for that law gives the density on
  𝓕ₜ.

*Needs:* 3.3–3.4, 4.2–4.4; StochasticCalculus 7.3.

**Checks.**

- λ ≡ 2, T = 1.3: E L(T) = 1 and `P(N(T) = 3) = 0.217572 = P(Poisson(2.6) = 3)`.
- c = 0 (negative control for the lower bound): λ = 0 on a set of paths makes log λ undefined,
  and `jacodLikelihood` reads `Real.log 0` as 0 there, giving the factor 1 at an event where the
  product form gives 0.

## Layer 5: self-exciting intensities

### 5.1 The Hawkes likelihood

- `temporalHawkesIntensity ν h ω t` is `ν + ∫_{[0,t) × E} h(t − s) ω(ds × dz)` on the canonical
  temporal space, in ℝ≥0∞ (DVJ I Example 7.2(b), (7.2.6), p. 234).
- **Hawkes compensator in closed form** (`lintegral_temporalHawkesIntensity`; route: Tonelli).
  For measurable h ≥ 0 and every path ω, `∫_0^T λ(t) dt = νT + ∫_{(0,T] × E} H(T − s) ω(ds × dz)`
  with `H(r) = ∫_0^r h`. This is a pathwise identity; it does not construct a Hawkes process.
- **Hawkes log-likelihood** (route). For a time-simple law under which the canonical process
  has intensity `temporalHawkesIntensity`, finite and positive, the log-likelihood against P₀ up
  to T is `∑_{Tₖ ≤ T} log λ(Tₖ) − νT − ∑_{Tₖ ≤ T} H(T − Tₖ) + T`. Route: Jacod's formula of 4.4
  and the closed form of the previous headline.
- **Score and information** (route). For a parametric intensity λ_θ the derivative of the
  log-likelihood of 4.1 is the compensated integral `∫ ∇ log λ_θ d(N − λ_θ ds Q)`, a martingale
  under P_θ by the compensated-integral martingale of 3.3, with predictable
  variation `∫ ∇λ_θ ∇λ_θᵀ / λ_θ ds Q(dz)`, the counterpart of 2.1's Fisher information.

*Needs:* 3.3, 4.1, 4.4.

**Checks.**

- ν = 1, `h(s) = e^{−s}`, events at 0.5 and 1.2, T = 2: quadrature of `∫_0^2 λ` gives 3.327541
  and the closed form `2 + (1 − e^{−1.5}) + (1 − e^{−0.8})` gives 3.327541.
- Counting events with s ≤ t instead of s < t (negative control) adds h(0) at every event to the
  intensity there, so the log-likelihood would use λ(Tₖ) + h(0) at each event.
- On the path without events the intensity is ν at every time.
- ν = 1, `h(s) = e^{−s}`, events at 0.5 and 1.2: the intensity at t = 1.2 is
  `1 + e^{−0.7} = 1.496585`; the event at 1.2 itself does not count.

## Downstream consumers

No roadmap on main consumes this one. By subject, its consumers are likelihood inference for
Cox and cluster processes, listed
under [Beyond this roadmap](#beyond-this-roadmap-a-roadmap-for-a-roadmap-do-not-implement),
whose tools are the likelihood ratios of 1.1 and the counting-process likelihood of Layer 4.

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Poisson likelihoods.** The likelihood ratio of two Poisson laws on a window and the
   criterion for absolute continuity; the Hellinger affinity and the Kullback–Leibler divergence
   of Poisson laws; the central limit theorem for Poisson integrals; the
   equivalence-or-singularity theorem for Poisson laws with σ-finite intensities.
2. **Poisson experiments.** The log-likelihood and the Fisher information of a parametric
   intensity; local asymptotic normality under Kutoyants' A1–A3; uniform local asymptotic
   normality; the Hájek–Le Cam bound and the convolution theorem; the Ibragimov–Has'minskii
   theorem; Kutoyants' theorem on the maximum-likelihood estimator with its uniform and
   efficiency forms; the fixed-window information identity and the periodic example.
3. **Temporal point processes.** The temporal carrier, time-simplicity and the internal
   history with its event times and the σ-algebra it generates; predictable integrands,
   compensators and stochastic intensities with their almost-sure uniqueness; the martingale
   property of compensated integrals; the hazard compensator and its converse; the intensity of
   the marked Poisson process; Poisson embedding.
4. **Counting-process likelihood.** Jacod's likelihood and the Doléans-Dade identity; the
   supermartingale property and the mean-one criterion under a deterministic bound; the
   Girsanov theorem for point processes; Jacod's formula, its converse and the uniqueness of the
   law given the internal intensity; Watanabe's characterization; existence and uniqueness of
   the law of a bounded intensity; the filtered likelihood.
5. **Self-exciting intensities.** The Hawkes compensator in closed form and the Hawkes
   log-likelihood; the score martingale and its predictable variation.

The numbers are those of the layers above, and k.n names subsection n of Layer k.

**Not owned here.** The following are used, not built:
- the marked carriers, integer-valued measures and the negative exponential:
  SpatialPointProcessFoundations §§1.1 and 5.2; the Poisson random measure and the existence of
  its law: its §5.1; simplicity of Poisson processes with diffuse intensity: its §5.4; the
  mapping and restriction theorems: its §6.1;
- the finite-configuration carrier, the Poisson reference law with its Poisson sums, and Poisson
  densities: [FiniteGibbsPointProcesses](../FiniteGibbsPointProcesses/README.md) 1.1–1.3; the
  log-linear Poisson likelihood: its 6.1;
- local asymptotic normality, the asymptotic representation theorem, the convolution theorem,
  Anderson's lemma and the local asymptotic minimax theorem:
  [MathematicalStatisticsAsymptotic](../MathematicalStatisticsAsymptotic/README.md) 7.3–7.6;
  convergence in probability on varying spaces: its 1.1;
- Lebesgue measure on the half-line, stopping times, the filtered Poisson process, compensated
  Poisson martingales, the counting-process/Stieltjes dictionary, density martingales and the
  Bayes formula: [StochasticCalculus](../StochasticCalculus/README.md) Conventions, 0.4, 0.6,
  2.1, 2.5 and 7.3;
- the Hellinger affinity and the squared Hellinger distance with their ranges for probability
  measures: [MathematicalStatisticsNonparametric](../MathematicalStatisticsNonparametric/README.md)
  §1.1;
- Kakutani's dichotomy for infinite products of absolutely continuous factors, in both halves:
  BayesianInverseProblemsAndGaussianPriors 1.2;
- Kullback–Leibler divergence, infinite product measures, Radon–Nikodym derivatives,
  multivariate Gaussian laws, martingales and the continuous functional calculus for matrices:
  Mathlib.

**Scope boundaries.**
- The summary statistics K, L, g, F, G and J and their estimators, and composite-likelihood and
  minimum contrast estimation for point patterns, are outside this roadmap.
- The log-linear Poisson likelihood with its concavity and score and the pseudolikelihood of
  finite Gibbs point processes are FiniteGibbsPointProcesses'; Takacs–Fiksel estimation and
  infinite-volume Gibbs point processes are outside this roadmap.
- The Brownian Girsanov theorem and Novikov's criterion are StochasticCalculus 7.3–7.4; Layer 4 is
  the point-process analogue and uses only the Bayes formula of 7.3.
- The general theory of random measures and Poisson processes on a space is
  SpatialPointProcessFoundations', which places temporal point processes outside its scope.
- Temporal point processes are owned here in the form Layer 4 uses: the canonical marked
  process in its internal history, against the reference law P₀, with compensators and
  intensities in a general history only as far as 3.2–3.3 state them. The one change of history
  owned is the projection onto the internal history in the filtered likelihood of 4.5. Existence
  of compensators in a general history, other changes and enlargements of the history, and
  random time change are outside this roadmap (Beyond this roadmap).
- Existence, stationarity and the branching structure of Hawkes processes are outside this
  roadmap and outside the spatial statistics family, which owns only their likelihood (Layer 5).

## Exact supplier contracts

### From [SpatialPointProcessFoundations](../SpatialPointProcessFoundations/README.md)

Consumed by name, as local copies in `Suggested.lean`:
- §1.1: `IsIntegerValued`, `MarkedLocallyFiniteMeasure` and `MarkedPointMeasure`;
- §5.1: `IsPoissonRandomMeasure`, with the law explicit and the clause of almost surely infinite
  counts on sets of infinite intensity;
- §5.2: `expNeg`.

Consumed in prose, as stated there:
- §1.1: the atomic decomposition, whose argument gives the event times of 3.1;
- §5.1: the existence of the Poisson law with a σ-finite intensity, for P₀;
- §5.4: almost sure simplicity of a Poisson process with diffuse intensity, for 4.4;
- §6.1: the mapping theorem and the restriction theorem, for 1.7, 3.4 and 4.4.

### From [FiniteGibbsPointProcesses](../FiniteGibbsPointProcesses/README.md)

Consumed by name, as local copies in `Suggested.lean`: 1.1 `toConfig` and
`configMeasurableSpace`; 1.2 `poissonConfigLaw`; 1.3 `poissonConfigDensity`. Consumed in prose:
1.2 the Poisson sums and the probability-measure property, and its standing assumption on S
(Conventions); 1.3 the Poisson density theorem; 6.1 the log-linear Poisson likelihood, for 2.1.

### From MathematicalStatisticsAsymptotic

- 1.1: `TendstoInProbability`, as a local copy.
- 7.3: `IsLocallyAsymptoticallyNormal`, as a local copy.
- 7.5: the convolution theorem, for 2.3.
- 7.6: the local asymptotic minimax theorem, for 2.3.

### From MathematicalStatisticsNonparametric

- §1.1: the Hellinger affinity and the squared Hellinger distance `2 (1 − affinity)`, in prose,
  for the piece laws in the route of 1.7.

### From BayesianInverseProblemsAndGaussianPriors

- 1.2, Kakutani's dichotomy, in prose, for 1.7: for probability measures μᵢ, νᵢ on measurable
  spaces indexed by ℕ with νᵢ ≪ μᵢ and a finite sum of squared Hellinger distances, the product
  of the νᵢ is absolutely continuous with respect to that of the μᵢ; when the sum is infinite,
  with no hypothesis on the factors, the products are mutually singular.

### From StochasticCalculus

- Conventions: `nnvolume`, Lebesgue measure on ℝ≥0, as a local copy.
- 0.4: stopping times, for the event times of 3.1.
- 0.6 and 2.1: the filtered Poisson process and its compensated martingales, the unmarked case
  of the Poisson intensity of 3.4.
- 2.5: the counting-process/Stieltjes dictionary and the dual predictable projection identity,
  for 3.2.
- 7.3: the density process and the Bayes formula, for 4.3 and 4.5.

### From Mathlib

- `Measure.infinitePi`, `klDiv`, `multivariateGaussian`, `TendstoInDistribution`, `gradient`,
  `CFC.sqrt`, `Matrix.PosDef`, `Martingale`, `Supermartingale`, `Filtration.predictable`,
  `Measure.rnDeriv`, `Measure.MutuallySingular`, `poissonMeasure` and `NullSingletonClass`;
  `Finset.instMeasurableSpace` is named only to exclude it (Conventions).

## Beyond this roadmap

- Bayes estimators for Poisson experiments (Kutoyants Thm 2.5, p. 57) and minimum distance
  estimators (Kutoyants Thm 2.6, p. 60).
- Nonregular Poisson experiments: discontinuous intensities and change-point problems, with
  rate n and non-Gaussian limits.
- Likelihood inference for Cox and cluster processes by Monte Carlo and latent-variable methods,
  and the filtered likelihood beyond the formula of 4.5.
- Asymptotics of the maximum-likelihood estimator for Hawkes and other self-exciting models
  (Ogata's theorem), which need the ergodic theory of the intensity.
- Likelihood ratio tests for point processes and their asymptotic chi-squared laws.
- The general theory of temporal compensators beyond what Layers 3 and 4 use: existence of the
  compensator in a general history (Doob–Meyer, DVJ II Thm 14.1.VII, p. 367) and of the
  intensity through the predictable Campbell measure (DVJ II Prop 14.3.II(a), p. 391), change
  and initial enlargement of the history, total activity, and the isometry of square-integrable
  compensated integrals.
- Random time change by the compensator and residual diagnostics (DVJ II Prop 14.6.III,
  p. 421), the Cox clock (DVJ II Thm 14.6.I, p. 419), and existence and pathwise uniqueness for
  Lipschitz intensity functionals by Poisson embedding and Picard iteration.

## Prior formalization

The [lean-MSSS](https://github.com/bjbraams/lean-MSSS) spatial statistics project has, at commit
6826ba2, a module `MSSS/GibbsPointProcesses/PoissonLikelihood.lean`. Its carrier is a finite
configuration in ℝᵈ with Lebesgue reference measure and real-valued densities. Proved there
without `sorry` (neither the declaration nor a lemma it uses contains `sorry`), under its
lean-MSSS name in the namespace MSSS:
- 2.1: the logarithm of the Poisson density, for a positive intensity against Lebesgue measure
  (log_poissonDensity).

Stated there with `sorry`: local asymptotic normality, the Hájek–Le Cam bound and the
maximum-likelihood asymptotics, for a fixed window with n independent copies (poisson_lan,
poisson_hajek_leCam, poisson_mle_asymptotics). These are the fixed-window case of 2.2–2.5. No
lean-MSSS file concerns compensators, Jacod's formula or the Girsanov theorem for point
processes.

| Layer | lean-MSSS files |
|---|---|
| 2 | GibbsPointProcesses/PoissonLikelihood |

Mathlib has no likelihood theory for point processes and no Kakutani dichotomy for infinite
products.

Eight declarations of 3.1–3.3 are copied, with unchanged bodies and statements, from the
`Suggested.lean` of the PointProcesses roadmap proposal by another contributor:
`TemporalPointMeasure` with the σ-algebras and coercions of the carriers,
`TemporalPointMeasure.IsTimeSimple`,
`IsPredictableIntegrand`, `IsCompensator`, `HasStochasticIntensity`, `IsCompensator.ae_eq`,
`HasStochasticIntensity.ae_eq` and `martingale_compensated_integral`; only the binders of the
three theorems differ.

Related library: [Statlib](https://github.com/stat-lib/statlib) (Apache-2.0) proves, at commit
8c95743, that for probability measures the Rényi divergence of order `a > 0` of two countable
products is the sum of the divergences of the factors
(`Statlib/Divergence/Renyi/ProdCountable.lean`); that the order `1/2` is `−2 log (1 − H²)` for its
squared Hellinger distance H², infinite exactly for mutually singular measures
(`Statlib/Divergence/Hellinger/Renyi.lean`); and that `1 − H²` is the Hellinger affinity, as
one_sub_toReal_sqHellinger in `Statlib/Divergence/Hellinger/Basic.lean`. Together they give the
singular half of Kakutani's dichotomy, which 1.7 consumes from
BayesianInverseProblemsAndGaussianPriors 1.2: when the partial products of the affinities tend to
0, the sum is infinite and the products are mutually singular. In Tau Ceti every step of that
argument except the countable tensorization belongs to
[RenyiDivergenceAndPrivacy](../RenyiDivergenceAndPrivacy/README.md): the Rényi divergence and its
order `1/2` as `−2 log` of the affinity (1.2), its value ∞ exactly for mutually singular laws below
order 1 (1.3), and its additivity over finite products (3.2). Statlib also proves that, for
probability measures μ ≪ ν, the restriction of the countable product of copies of μ to the first n +
1 coordinates has the density `∏ dμ/dν` against that of ν (`Statlib/Testing/Sequential/Basic.lean`),
the identically distributed case of the product martingale in the route of
BayesianInverseProblemsAndGaussianPriors 1.2. Statlib's squared
Hellinger distance is `½ ∫ (√p − √q)²`, one minus the affinity for probability measures, and half
the squared Hellinger distance of MathematicalStatisticsNonparametric §1.1. No Statlib code is
copied.

## References

The locators refer to these editions; page numbers are printed page numbers.

- P. Brémaud, *Point Process Calculus in Time and Space: An Introduction with Applications*,
  Probability Theory and Stochastic Modelling 98, Springer, 2020.
- D. J. Daley and D. Vere-Jones, *An Introduction to the Theory of Point Processes*, Vol. I:
  *Elementary Theory and Methods*, 2nd ed., Springer, 2003 (DVJ I).
- D. J. Daley and D. Vere-Jones, *An Introduction to the Theory of Point Processes*, Vol. II:
  *General Theory and Structure*, 2nd ed., Springer, 2008 (DVJ II).
- A. F. Karr, *Point Processes and Their Statistical Inference*, 2nd ed., Marcel Dekker, 1991.
- Yu. A. Kutoyants, *Statistical Inference for Spatial Poisson Processes*, Lecture Notes in
  Statistics 134, Springer, 1998.
- R.-D. Reiss, *A Course on Point Processes*, Springer Series in Statistics, Springer, 1993.
- I. A. Ibragimov and R. Z. Has'minskii, *Statistical Estimation: Asymptotic Theory*, Springer,
  1981 (cited through Kutoyants, Appendix, p. 251).
