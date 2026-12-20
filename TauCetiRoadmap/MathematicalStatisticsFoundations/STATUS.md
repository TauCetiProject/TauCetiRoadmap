<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsFoundations","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"conditional UMPU tests with a nuisance parameter (6.7)","state":"partial"},{"id":"Layer 7","remaining":"Strassen's dilation theorem and Blackwell's comparison of experiments (7.5)","state":"partial"},{"id":"Layer 8","remaining":"tightness characterization of 8.2; confirm Slutsky without second countability (8.4)","state":"partial"},{"id":"Layer 9","remaining":"stationarity, i.i.d. noise, Kaplan–Meier and Nelson–Aalen (9.6); one-sample Kolmogorov–Smirnov statistic (9.2); Latin squares (9.5)","state":"partial"}],"readme_sha":"b2853bdec2aec8918e68dad6b3e80fbaf2f4b3bbcdf3e6b3d7b7caa2619e2967","roadmap":"MathematicalStatisticsFoundations","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: MathematicalStatisticsFoundations

This file documents the status of the MathematicalStatisticsFoundations roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the four headlines are proved: Lehmann–Scheffé, Neyman–Pearson and maximum likelihood in exponential families. Layers 1–5 are done. Layer 6 lacks only the conditional tests, and Layer 8 is nearly complete. Blackwell's comparison of experiments has not started, and neither has Strassen's dilation theorem, which it needs. Layer 9 is partial.

### Named results

- **Maximum likelihood in natural exponential families**: take a nonzero minimal family whose natural parameter space is nonempty. The log likelihood of `t` attains its maximum exactly when `t` lies in the interior of the convex hull of the support, and the maximizer is then unique ([`exists_isMaxOn_logLikelihood_iff_mem_interior_convexHull_support`](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/MaximumLikelihood.html#TauCeti.exists_isMaxOn_logLikelihood_iff_mem_interior_convexHull_support)).
- **The Lehmann–Scheffé theorem**: if `T` is complete and sufficient, a square-integrable unbiased estimator of the form `r(T)` is UMVU ([`isMinimumVarianceUnbiasedEstimator_of_isCompleteStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Estimation/RaoBlackwell.html#TauCeti.isMinimumVarianceUnbiasedEstimator_of_isCompleteStatistic)).
- **The Neyman–Pearson lemma**: some likelihood-ratio test of size exactly `α` is most powerful at level `α`, and every most powerful test agrees with it off the boundary `{f₁ = k f₀}` ([`exists_neyman_pearson_test`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/NeymanPearson.html#TauCeti.exists_neyman_pearson_test)).
- **The uniformly most powerful interval test**: in a one-parameter exponential family, take `η₁ < η₂`. Some interval test has size exactly `α` at both, and it is UMP for `η ≤ η₁` or `η ≥ η₂` against `η₁ < η < η₂` ([`exists_ump_interval_test`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/Interval.html#TauCeti.exists_ump_interval_test)).
- **The delta method**: if `√n (Tₙ - θ) → Z` in law and `g` has derivative `D` at `θ`, then `√n (g(Tₙ) - g(θ)) → D Z` in law ([`tendstoInDistribution_delta_method`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/Euclidean/DeltaMethod.html#TauCeti.tendstoInDistribution_delta_method)). A general form works along any filter, with any rates and with varying sample spaces.

### Notable definitions and infrastructure

- **Sufficient statistics in kernel form** ([`IsSufficientStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Sufficiency/Basic.html#TauCeti.IsSufficientStatistic)): one parameter-free Markov kernel disintegrates every joint law of `(T, X)`. Rao–Blackwell, Basu and Neyman structure all go through it.
- **Natural exponential families** ([`exponentialFamilyMeasure`](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/Basic.html#TauCeti.exponentialFamilyMeasure)): the log partition function is analytic and strictly convex, and the natural statistic is complete. Every test in Layer 6 is sized against these families.
- **i.i.d. families** ([`IsIndependentIdenticallyDistributed`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/IdenticallyDistributed.html#TauCeti.IsIndependentIdenticallyDistributed)): the predicate holds for any index type and is stable under statistics and subfamilies. The weak law is stated for it, and the noise processes of 9.6 can now be stated with it.

### Roadmap coverage

- **Done:** Layers 1–5, including James–Stein, [U-statistics as UMVU estimators](https://taucetiproject.org/docs/TauCeti/Statistics/Estimation/Symmetric.html#TauCeti.isMinimumVarianceUnbiasedEstimator_uStatistic), and the mean parametrization and Pitman–Koopman–Darmois results of Layer 3.
- **Layer 6:** everything except 6.7. That includes Neyman structure, the two-sided UMPU test, and now the interval weights and UMP interval tests of 6.5. The conditional UMPU tests with a nuisance parameter (6.7) are not in the index.
- **Layer 7:** 7.1–7.4 are done. Neither Strassen's theorem nor Blackwell's comparison of experiments (7.5) is in the index.
- **Layer 8:** these are in:
  - boundedness in probability and its algebra (8.2–8.3);
  - [Slutsky's lemma on varying spaces](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConvergenceInMeasure/Slutsky.html#MeasureTheory.TendstoInDistribution.of_tendstoInProbability_dist) and the delta method (8.4);
  - the i.i.d. predicate with the [weak law](https://taucetiproject.org/docs/TauCeti/Probability/StrongLaw.html#TauCeti.tendstoInMeasure_sampleMean_of_iid) and the Chebyshev–Borel–Cantelli criterion (8.5);
  - contiguity (8.6).

  Not found: the tightness characterization of 8.2. From the index alone it is unclear whether the Slutsky lemma drops second countability, as 8.4 asks.
- **Layer 9:** partial. These are in:
  - empirical objects;
  - total-variation bounds and the Huber score;
  - sparsity and the restricted isometry property;
  - the Bayesian objects;
  - the scatter matrix and the Gaussian maximum likelihood estimator;
  - simple random sampling;
  - now the [sample autocovariance](https://taucetiproject.org/docs/TauCeti/Statistics/Samples/Autocovariance.html#TauCeti.posSemidef_sampleAutocovariance), with a positive semidefinite Toeplitz matrix.

  Not found: second-order stationarity, i.i.d. noise, Kaplan–Meier and Nelson–Aalen (9.6), the one-sample Kolmogorov–Smirnov statistic (9.2) and Latin squares (9.5).

## The frontier

- **Conditional UMPU tests (6.7)**: conditional exponential families, completeness, Neyman structure and the one-parameter UMPU test are all in place. What remains is applying them fibrewise in `S` and integrating the conditional optimality.
- **Dependent-data and survival vocabulary (9.6)**: second-order stationarity and its autocovariance function, and i.i.d. noise. The i.i.d. predicate is now available for the noise. Also the at-risk counts and the Kaplan–Meier and Nelson–Aalen estimators.
- **Remaining Layer 8 adapters**: the equivalence of boundedness in probability with tightness of the laws in proper spaces. Also, if the existing Slutsky lemma still assumes it, a version without second countability.
- **Small Layer 9 items**: the one-sample Kolmogorov–Smirnov statistic and its rational-supremum identity (a two-sample statistic exists elsewhere in the tree), and Latin squares over `ZMod s`.
- **Blackwell's comparison of experiments (7.5)**: factorization, garblings and minimal sufficiency of the likelihood ratio are in. Strassen's dilation theorem is the real prerequisite, and it has not started.
