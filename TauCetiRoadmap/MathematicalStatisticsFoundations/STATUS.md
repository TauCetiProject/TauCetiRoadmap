<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsFoundations","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the two-sided conditional UMPU test with a nuisance parameter (6.7)","state":"partial"},{"id":"Layer 7","remaining":"Strassen's dilation theorem (7.5); Blackwell's comparison theorem is proved without it","state":"partial"},{"id":"Layer 8","remaining":"confirm or prove Slutsky's lemma without second countability (8.4)","state":"partial"},{"id":"Layer 9","remaining":"the one-sample Kolmogorov–Smirnov statistic and its rational-supremum identity (9.2)","state":"partial"}],"readme_sha":"b2853bdec2aec8918e68dad6b3e80fbaf2f4b3bbcdf3e6b3d7b7caa2619e2967","roadmap":"MathematicalStatisticsFoundations","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: MathematicalStatisticsFoundations

This file documents the status of the MathematicalStatisticsFoundations roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four headlines are proved: Lehmann–Scheffé, maximum likelihood in exponential families, Neyman–Pearson and Blackwell's comparison of experiments. Layers 1–5 are done, and Layers 6–9 each lack one item: the two-sided conditional test, Strassen's dilation theorem, a confirmed Slutsky lemma without second countability, and the one-sample Kolmogorov–Smirnov statistic.

### Named results

- **Blackwell's comparison of experiments** — take a countable parameter set and an experiment `Q` on a standard Borel space. Then `P` is more informative than `Q` exactly when one Markov kernel carries every `P θ` to `Q θ` ([`isMoreInformative_iff_isGarbling`](https://taucetiproject.org/docs/TauCeti/Statistics/Experiments/Comparison.html#TauCeti.isMoreInformative_iff_isGarbling)). This is more general than the finite parameter set the roadmap asks for, and the proof goes through weak compactness of randomizations rather than Strassen's theorem.
- **The Lehmann–Scheffé theorem** — if `T` is complete and sufficient, a square-integrable unbiased estimator of the form `r(T)` is UMVU ([`isMinimumVarianceUnbiasedEstimator_of_isCompleteStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Estimation/RaoBlackwell.html#TauCeti.isMinimumVarianceUnbiasedEstimator_of_isCompleteStatistic)). Its Gaussian instance, with the sample mean as the UMVU estimator, is now proved as well.
- **Maximum likelihood in natural exponential families** — in a nonzero minimal family with a nonempty natural parameter space, the log likelihood of `t` attains its maximum exactly when `t` lies in the interior of the convex hull of the support, and the maximizer is then unique ([`exists_isMaxOn_logLikelihood_iff_mem_interior_convexHull_support`](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/MaximumLikelihood.html#TauCeti.exists_isMaxOn_logLikelihood_iff_mem_interior_convexHull_support)).
- **The Neyman–Pearson lemma** — some likelihood-ratio test of size exactly `α` is most powerful at level `α`, and every most powerful test agrees with it off the boundary `{f₁ = k f₀}` ([`exists_neyman_pearson_test`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/NeymanPearson.html#TauCeti.exists_neyman_pearson_test)).
- **The conditional one-sided UMPU test** — consider a test with a nuisance statistic `S` that rejects for `T > c(S)`, with conditional size `α` on the hyperplane `η = η₀`. It is uniformly most powerful unbiased for `η ≤ η₀` against `η > η₀` ([`isUniformlyMostPowerfulUnbiasedTest_conditional_one_sided`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/Conditional.html#TauCeti.isUniformlyMostPowerfulUnbiasedTest_conditional_one_sided)). The conditional binomial test for two Poisson rates is its worked instance.

### Notable definitions and infrastructure

- **Sufficient statistics in kernel form** ([`IsSufficientStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Sufficiency/Basic.html#TauCeti.IsSufficientStatistic)): one parameter-free Markov kernel disintegrates every joint law of `(T, X)`. Rao–Blackwell, Basu and Neyman structure all go through it.
- **Natural exponential families** ([`exponentialFamilyMeasure`](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/Basic.html#TauCeti.exponentialFamilyMeasure)) have an analytic log partition function and a complete natural statistic. Every test in Layer 6 is sized against these families, and the Gaussian, Poisson and Bernoulli examples are worked out through them.
- **Blackwell's order on experiments** ([`IsMoreInformative`](https://taucetiproject.org/docs/TauCeti/Statistics/Experiments/Comparison.html#TauCeti.IsMoreInformative)) compares experiments by matching risk over finite action sets and bounded losses. It is a preorder, it is stable under restricting the parameter set, and garblings lower it.

### Roadmap coverage

- **Done: Layers 1–5.** These include James–Stein, U-statistics as UMVU estimators, and the Gaussian, Bernoulli and Poisson examples, which are now in.
- **Layer 6** is done except the two-sided conditional UMPU test of 6.7. The one-sided conditional test and the z-test examples are in.
- **Layer 7** is done except Strassen's dilation theorem of 7.5. A search of the index finds no Strassen theorem. Blackwell's theorem no longer depends on it.
- **Layer 8** is done except for one open question. Boundedness in probability, with its [tightness characterization](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConvergenceInMeasure/Tight.html#TauCeti.isBoundedInProbabilityAlong_atTop_iff_isTightMeasureSet), is in, and so are the delta method, the weak law and contiguity. From the index alone it is unclear whether [Slutsky's lemma](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConvergenceInMeasure/Slutsky.html#MeasureTheory.TendstoInDistribution.of_tendstoInProbability_dist) drops second countability, as 8.4 asks.
- **Layer 9** is done except the one-sample Kolmogorov–Smirnov statistic of 9.2. Stationarity, i.i.d. noise, the [Kaplan–Meier and Nelson–Aalen estimators](https://taucetiproject.org/docs/TauCeti/Statistics/Survival/Estimators.html#TauCeti.kaplanMeier_le_exp_neg_nelsonAalen) and orthogonal Latin squares are in.

## The frontier

- **The two-sided conditional UMPU test (6.7)**: the one-sided conditional test is in, along with Neyman structure of unbiased tests on the hyperplane and the conditional comparison of tests. What remains is the two-sided version. It rejects outside `[c₁(S), c₂(S)]` under both side conditions, and it would apply the two-sided test of 6.6 fibrewise.
- **The one-sample Kolmogorov–Smirnov statistic (9.2)**: the two-sample statistic and joint measurability of `F̂ₙ − cdf P` are in. What remains is the statistic `sup_{t ∈ ℚ} |F̂ₙ(t) − cdf P t|` and its identity with the real supremum for `n > 0`.
- **Slutsky without second countability (8.4)**: confirm that the existing lemma meets the target's hypotheses, or prove the opens-measurable version.
- **Strassen's dilation theorem (7.5)**: this is still a stated target, but the proved Blackwell theorem does not need it. It requires Hahn–Banach separation from a weak-* compact convex set of measures.
