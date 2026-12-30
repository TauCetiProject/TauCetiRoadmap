<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsFoundations","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"b2853bdec2aec8918e68dad6b3e80fbaf2f4b3bbcdf3e6b3d7b7caa2619e2967","roadmap":"MathematicalStatisticsFoundations","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: MathematicalStatisticsFoundations

This file documents the status of the MathematicalStatisticsFoundations roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. All four headlines are proved: Lehmann–Scheffé, maximum likelihood in exponential families, Neyman–Pearson and Blackwell's comparison of experiments. So are the last open items, namely the two-sided conditional UMPU test, Strassen's dilation theorem, Slutsky's lemma without second countability and the one-sample Kolmogorov–Smirnov statistic.

### Named results

- **Blackwell's comparison of experiments** — take a countable parameter set and an experiment `Q` on a standard Borel space. Then `P` is more informative than `Q` exactly when one Markov kernel carries every `P θ` to `Q θ` ([`isMoreInformative_iff_isGarbling`](https://taucetiproject.org/docs/TauCeti/Statistics/Experiments/Comparison.html#TauCeti.isMoreInformative_iff_isGarbling)). The roadmap asks only for a finite parameter set. The proof uses weak compactness of randomizations, not Strassen's theorem.
- **The Lehmann–Scheffé theorem** — if `T` is complete and sufficient, a square-integrable unbiased estimator of the form `r(T)` is UMVU ([`isMinimumVarianceUnbiasedEstimator_of_isCompleteStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Estimation/RaoBlackwell.html#TauCeti.isMinimumVarianceUnbiasedEstimator_of_isCompleteStatistic)). Its Gaussian instance makes the sample mean the best unbiased estimator.
- **Maximum likelihood in natural exponential families** — consider a nonzero minimal family. Its log likelihood of `t` attains its maximum exactly when `t` lies in the interior of the convex hull of the support, and the maximizer is then unique ([`exists_isMaxOn_logLikelihood_iff_mem_interior_convexHull_support`](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/MaximumLikelihood.html#TauCeti.exists_isMaxOn_logLikelihood_iff_mem_interior_convexHull_support)).
- **The Neyman–Pearson lemma** — some likelihood-ratio test of size exactly `α` is most powerful at level `α`. Every most powerful test agrees with it off the boundary `{f₁ = k f₀}` ([`exists_neyman_pearson_test`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/NeymanPearson.html#TauCeti.exists_neyman_pearson_test)).
- **Conditional UMPU tests with a nuisance parameter** — take a test that rejects for `T` outside `[c₁(S), c₂(S)]` and meets the conditional size and first-moment conditions on the hyperplane `η = η₀`. It is uniformly most powerful unbiased against `η ≠ η₀` ([`isUniformlyMostPowerfulUnbiasedTest_conditional_two_sided`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/Conditional.html#TauCeti.isUniformlyMostPowerfulUnbiasedTest_conditional_two_sided)). The one-sided version is [proved too](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/Conditional.html#TauCeti.isUniformlyMostPowerfulUnbiasedTest_conditional_one_sided).

### Notable definitions and infrastructure

- **Sufficient statistics in kernel form** ([`IsSufficientStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Sufficiency/Basic.html#TauCeti.IsSufficientStatistic)): one parameter-free Markov kernel disintegrates every joint law of `(T, X)`. Rao–Blackwell, Basu and Neyman structure all go through it.
- **Natural exponential families** ([`exponentialFamilyMeasure`](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/Basic.html#TauCeti.exponentialFamilyMeasure)) carry an analytic log partition function and a [complete natural statistic](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/Completeness.html#TauCeti.isCompleteStatistic_exponentialFamilyMeasure). Every test in Layer 6 is sized against them. The Gaussian, Poisson, Bernoulli and binomial examples, and i.i.d. products of them, are worked out through them.
- **Blackwell's order on experiments** ([`IsMoreInformative`](https://taucetiproject.org/docs/TauCeti/Statistics/Experiments/Comparison.html#TauCeti.IsMoreInformative)) compares experiments by matching risk over finite action sets and bounded losses. It is a preorder, and garblings lower it.

### Roadmap coverage

All nine layers are **done**.
- **Layers 1–5** were already complete.
- **Layer 6** gained its last item, the two-sided conditional test of 6.7.
- **Layer 7** gained [Strassen's dilation theorem](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Strassen.html#TauCeti.exists_dilation_of_convexOrder) under the name the roadmap fixes. It also gained its worked example: the constant-risk rule `(k + √n/2)/(n + √n)` for a Bernoulli proportion is [minimax](https://taucetiproject.org/docs/TauCeti/Statistics/Decision/Bernoulli.html#TauCeti.isMinimaxRule_binomial_sqrt). Beta-prior posterior means are Bayes and admissible.
- **Layer 8** has [Slutsky's lemma for opens-measurable seminormed groups](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConvergenceInMeasure/Slutsky.html#MeasureTheory.tendstoInDistribution_of_tendstoInMeasure_sub_of_measurable), which answers the question the last report left open.
- **Layer 9** was earlier reported to lack the one-sample Kolmogorov–Smirnov statistic. The index holds it as [`ksStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Samples/KolmogorovSmirnov.html#MeasureTheory.Measure.ksStatistic), together with its [identity with the real supremum](https://taucetiproject.org/docs/TauCeti/Statistics/Samples/KolmogorovSmirnov.html#MeasureTheory.Measure.ksStatistic_eq_iSup_cdf) for nonempty samples and [measurability in `ω`](https://taucetiproject.org/docs/TauCeti/Statistics/Samples/KolmogorovSmirnov.html#MeasureTheory.Measure.measurable_ksStatistic_comp).

## The frontier

- **Nothing in the README remains open**: a search of the index finds a realization of every remaining target. The roadmap is ready to be treated as complete.
- **The downstream statistics roadmaps**: Layers 8 and 9 were built as the shared base for the asymptotic, nonparametric, Bayesian, linear-model and dependent-data areas. Those areas are the natural next work.
- **Minimax estimation of a binomial proportion beyond the Layer 7 example**: the README lists this as out of scope. The Bayes, admissibility and randomized-rule results for the Bernoulli proportion already reach into it.
- **The dilation route to Blackwell's theorem**: the README's planned proof through Strassen is now possible. It is no longer needed, because Blackwell's theorem is already proved for countable parameter sets by another route.
