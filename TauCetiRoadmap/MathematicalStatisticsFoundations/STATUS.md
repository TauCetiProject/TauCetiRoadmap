<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsFoundations","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"UMP interval tests and interval weights (6.5), conditional UMPU tests with a nuisance parameter (6.7)","state":"partial"},{"id":"Layer 7","remaining":"Strassen's dilation theorem and Blackwell's comparison of experiments (7.5)","state":"partial"},{"id":"Layer 8","remaining":"Slutsky without separability, first-order delta method, i.i.d. predicate and weak law (8.5), tightness form of 8.2","state":"partial"},{"id":"Layer 9","remaining":"all of 9.6, the one-sample Kolmogorov–Smirnov statistic (9.2), Latin squares (9.5)","state":"partial"}],"readme_sha":"b2853bdec2aec8918e68dad6b3e80fbaf2f4b3bbcdf3e6b3d7b7caa2619e2967","roadmap":"MathematicalStatisticsFoundations","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: MathematicalStatisticsFoundations

This file documents the status of the MathematicalStatisticsFoundations roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the four headlines are proved: Lehmann–Scheffé, Neyman–Pearson and maximum likelihood in exponential families. Layers 1–5 are done. Layers 6, 7, 8 and 9 are partial. The one headline still missing is Blackwell's comparison of experiments, and Strassen's dilation theorem, which it needs, has not started.

### Named results

- **Maximum likelihood in natural exponential families**: in a nonzero minimal family whose natural parameter space is nonempty, the log likelihood of `t` attains its maximum exactly when `t` lies in the interior of the convex hull of the support of the base measure. When it does, the maximizer is unique and solves the likelihood equation ([`exists_isMaxOn_logLikelihood_iff_mem_interior_convexHull_support`](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/MaximumLikelihood.html#TauCeti.exists_isMaxOn_logLikelihood_iff_mem_interior_convexHull_support)).
- **The Lehmann–Scheffé theorem**: if `T` is complete and sufficient, a square-integrable unbiased estimator of the form `r(T)` is UMVU. It is also the Rao–Blackwellization of every other square-integrable unbiased estimator ([`isMinimumVarianceUnbiasedEstimator_of_isCompleteStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Estimation/RaoBlackwell.html#TauCeti.isMinimumVarianceUnbiasedEstimator_of_isCompleteStatistic)).
- **The Neyman–Pearson lemma**: for a probability `P₀`, a finite measure `P₁` and `α ∈ (0, 1]`, some likelihood-ratio test of size exactly `α` is most powerful at level `α` ([`exists_neyman_pearson_test`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/NeymanPearson.html#TauCeti.exists_neyman_pearson_test)). Every most powerful test agrees with it off the boundary `{f₁ = k f₀}`.
- **The two-sided UMPU test**: in a one-parameter exponential family, the test that rejects outside `[c₁, c₂]` and satisfies the size and moment side conditions at `η₀` is uniformly most powerful unbiased for `η = η₀` against `η ≠ η₀` ([`isUniformlyMostPowerfulUnbiasedTest_of_two_tail_moment_constraints`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/Unbiased.html#TauCeti.isUniformlyMostPowerfulUnbiasedTest_of_two_tail_moment_constraints)).
- **The James–Stein theorem**: for `X ~ N(θ, I)` with `p ≥ 3`, shrinking by `1 - (p - 2)/‖X‖²` gives risk strictly below `p` ([`james_stein_risk_eq_and_lt`](https://taucetiproject.org/docs/TauCeti/Statistics/Estimation/JamesStein.html#TauCeti.james_stein_risk_eq_and_lt)).

### Notable definitions and infrastructure

- **Sufficient statistics in kernel form** ([`IsSufficientStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Sufficiency/Basic.html#TauCeti.IsSufficientStatistic)): one parameter-free Markov kernel disintegrates every joint law of `(T, X)`. Rao–Blackwell, Basu and Neyman structure all go through it.
- **Natural exponential families** ([`exponentialFamilyMeasure`](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/Basic.html#TauCeti.exponentialFamilyMeasure)): the log partition function is analytic and strictly convex, and the natural statistic is complete. The [mean parametrization](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/Mean/Parametrization.html#TauCeti.exists_analytic_inverse_exponential_family_mean) identifies an open natural parameter space analytically with the interior of the convex hull of the support.
- **Boundedness in probability along a filter** ([`IsBoundedInProbabilityAlong`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConvergenceInMeasure/InProbability.html#TauCeti.IsBoundedInProbabilityAlong)): it works on varying sample spaces, with [`O_P(1) · o_P(1) = o_P(1)`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConvergenceInMeasure/InProbability.html#TauCeti.IsBoundedInProbabilityAlong.smul_tendstoInProbability_zero) and the algebra of convergence in probability.

### Roadmap coverage

- **Done:**
  - Layers 1, 2 and 5.
  - Layer 3: the mean parametrization (3.5), maximum likelihood (3.6), [conditional exponential families](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/Conditional.html#MeasureTheory.Measure.exists_kernel_conditional_exponential_family) (3.7) and the monotone [Pitman–Koopman–Darmois theorem](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/PitmanKoopmanDarmois.html#TauCeti.exists_exponential_family_of_monotone_sufficient_statistics) (3.8).
  - Layer 4: [U-statistics are UMVU](https://taucetiproject.org/docs/TauCeti/Statistics/Estimation/Symmetric.html#TauCeti.isMinimumVarianceUnbiasedEstimator_uStatistic).
- **Layer 6:** 6.1–6.4, 6.6 and 6.8 are done, including Neyman structure. The interval test is defined, but no UMP interval test or interval weight is in the index (6.5), and the conditional tests with a nuisance parameter (6.7) are open.
- **Layer 7:** 7.1–7.4 are done. The comparison of experiments (7.5) is open.
- **Layer 8:** partial. The previous report called this layer untouched, but the index holds:
  - boundedness in probability and the algebra of convergence in probability (8.2–8.3), stated along filters;
  - the fact that convergence in law depends only on the laws (part of 8.1);
  - [contiguity](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Contiguity.html#TauCeti.IsContiguous) (8.6).

  Not found: Slutsky without separability, the first-order delta method, the i.i.d. predicate with its weak law (8.5), and the tightness characterization of 8.2.
- **Layer 9:** partial. Several earlier "missing" items are in the index:
  - the sample mean ([`finiteMean`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/FiniteMean.html#TauCeti.finiteMean));
  - the total-variation and distribution-function bounds of 9.2, and the Huber score;
  - sparsity and the [restricted isometry property](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/RestrictedIsometry.html#Matrix.HasRIP);
  - the scatter matrix and the [Gaussian maximum likelihood estimator](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/GaussianLikelihood.html#TauCeti.gaussianNegLogLikelihood_finiteMean_le).

  Still missing: all of 9.6 (stationarity, sample autocovariance, Kaplan–Meier and Nelson–Aalen), the one-sample Kolmogorov–Smirnov statistic, and Latin squares.

## The frontier

- **Conditional UMPU tests (6.7)**: conditional exponential families, completeness, Neyman structure and the one-parameter UMPU test are all in place. What remains is applying them fibrewise and integrating conditional optimality.
- **Interval tests (6.5)**: the interval weights built from the quantile, the fact that a two-exponential combination is at most `1` exactly on an interval, and the UMP interval test itself.
- **Slutsky, the delta method and i.i.d. sequences (8.4–8.5)**: boundedness in probability and its algebra are in place. What remains is Slutsky without second countability, the first-order delta method, and the i.i.d. predicate with the weak law from Mathlib's strong law.
- **Blackwell's comparison of experiments (7.5)**: factorization, garblings and sufficiency of the likelihood ratio are in. Strassen's dilation theorem is the real prerequisite and has not started.
- **Dependent-data and survival vocabulary (9.6)**: second-order stationarity, sample autocovariance, and the Kaplan–Meier and Nelson–Aalen estimators. Its noise processes need the i.i.d. predicate of 8.5.
