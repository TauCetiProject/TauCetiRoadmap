<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsNonparametric","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Hellinger data processing through Markov kernels (1.1); the Gaussian-mixture chi-squared identity (1.2); klDiv ≤ log(1 + χ²) (1.4)","state":"partial"},{"id":"Layer 2","remaining":"Hellinger forms of Le Cam (2.2) and Assouad (2.5), and Le Cam's n-sample version","state":"partial"},{"id":"Layer 3","remaining":"classical rank statistics (3.3), Hodges–Lehmann (3.4), one-sample KS and Gnedenko–Korolyuk (3.5), limit laws (3.6); scores and LMP tests (3.2)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Sobolev ellipsoids (6.2), Pinsker's theorem (6.3), the chi-bar-squared law (6.5) and the detection boundary (6.6)","state":"partial"},{"id":"Layer 7","remaining":"convex-minorant form of the isotonic fit (7.1); isotonic risk (7.2), Grenander, Chernoff's law, log-concave MLE (7.3 to 7.5)","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"f73265c544064d3bedfac1b1bbda41c6a24a27696965001fcf73f2ccb6c9f6a2","roadmap":"MathematicalStatisticsNonparametric","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: MathematicalStatisticsNonparametric

This file documents the status of the MathematicalStatisticsNonparametric roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Le Cam's two-point method, Fano's method and Assouad's lemma are all proved. The lower-bound layer lacks only their Hellinger forms and Le Cam's `n`-sample version. Divergences, exact rank theory, the Gaussian sequence model and shape constraints are each partial. Soft thresholding is complete, and the distribution-free goodness-of-fit statistics have begun. Rank asymptotics, smoothing and functional data have not begun.

### Named results

- **Fano's method**: a test that guesses which of `M ≥ 2` laws produced the data errs with probability at least `1 - (I + log 2)/log M`. With Varshamov–Gilbert packings, this becomes a lower bound on Mathlib's minimax risk ([`fano`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Fano.html#TauCeti.fano), [`minimaxRisk_ge_of_fano`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Fano.html#TauCeti.minimaxRisk_ge_of_fano)).
- **Assouad's lemma**: over a cube of laws indexed by `ι → Bool`, every estimator has worst expected Hamming loss at least `card ι / 2` times the smallest testing affinity between neighbouring vertices. A Kullback–Leibler form and a metric form are also proved ([`assouad`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Assouad.html#TauCeti.assouad), [`assouad_metric`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Assouad.html#TauCeti.assouad_metric)).
- **The law of the ranks**: for an i.i.d. sample from a law with null singletons, the rank vector is uniform on permutations and independent of the order statistics. Under a symmetric law, the signs are fair coins independent of the absolute ranks ([`measure_rank_eq_perm`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/OrderStatistic/Ranks.html#MeasureTheory.Measure.measure_rank_eq_perm), [`measure_signs_absRank_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/OrderStatistic/Ranks.html#MeasureTheory.Measure.measure_signs_absRank_eq)).
- **Distribution-free goodness of fit**: the Cramér–von Mises statistic has the same law under every law with a continuous distribution function. The two-sample Kolmogorov–Smirnov statistic has the same law under every common law without atoms. Both reduce to the uniform case by the quantile transform ([`map_cvmStatistic_pi`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/GoodnessOfFit.html#MeasureTheory.Measure.map_cvmStatistic_pi), [`map_ksTwoSample_pi_eq`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/GoodnessOfFit.html#MeasureTheory.Measure.map_ksTwoSample_pi_eq)).
- **The soft-threshold oracle inequality** (Johnstone, Prop 8.8): in a finite Gaussian sequence model, soft thresholding at `σ √(2 log n)` has risk within a factor `2 log n + 1` of the ideal risk `σ² + ∑ min(θᵢ², σ²)`. It rests on [Johnstone's one-coordinate risk bounds](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/GaussianSequence/SoftThreshold.html#TauCeti.softThresholdRisk_le) ([`soft_threshold_oracle`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/GaussianSequence/SoftThreshold.html#TauCeti.soft_threshold_oracle)).

### Notable definitions and infrastructure

- **The testing affinity**: the least total error of a test, randomized or given by a Markov kernel, is `1 - tvDist/2`. Le Cam's and Assouad's methods both reduce to it ([`iInf_test_eq_one_sub_tvDist`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/Affinity.html#TauCeti.iInf_test_eq_one_sub_tvDist)).
- **Tensorization of divergences**: the Hellinger affinity of products is the product of the affinities, and so is `1 + χ²`. Both have closed forms for normal laws. They feed the `n`-sample lower bounds and the detection boundary ([`hellingerAffinity_pi`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Pi.html#TauCeti.hellingerAffinity_pi), [`one_add_chiSqDiv_pi`](https://taucetiproject.org/docs/TauCeti/InformationTheory/ChiSquaredDivergence/Basic.html#TauCeti.one_add_chiSqDiv_pi)).
- **Linear rank statistics**: the exact mean and variance of `∑ cᵢ a(Rᵢ)` are proved, and exact scores are defined. They feed every classical rank statistic of 3.3 ([`variance_linearRankStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/LinearRankStatistic.html#MeasureTheory.Measure.variance_linearRankStatistic)).

### Roadmap coverage

- **Layer 1 (divergences)** is partial.
  - Kullback–Leibler (1.3) is done.
  - The chi-squared divergence (1.2) is done except the Gaussian-mixture identity.
  - Hellinger (1.1) is done except data processing through Markov kernels.
  - The comparison inequalities (1.4) are done except the bound `klDiv ≤ log(1 + χ²)`.
- **Layer 2** is done except the Hellinger forms of Le Cam and Assouad and Le Cam's `n`-sample version.
- **Layer 3** is partial.
  - Section 3.1 is done.
  - Section 3.2 is done apart from location and scale scores and locally most powerful rank tests.
  - Section 3.5 has distribution-freeness of Cramér–von Mises and of two-sample Kolmogorov–Smirnov. It still lacks the one-sample statistic, the order-statistic formulas and Gnedenko–Korolyuk.
  - Sections 3.3, 3.4 and 3.6 are untouched.
- **Layer 6** is partial: 6.1 and soft thresholding (6.4) are done, and 6.2, 6.3, 6.5 and 6.6 are untouched.
- **Layer 7** is partial: isotonic least squares (7.1) is characterized by [`isMinOn_isotonicRegression`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/Isotonic/Basic.html#TauCeti.isMinOn_isotonicRegression), but its convex-minorant form is missing, and 7.2–7.5 are untouched.
- **Layers 4, 5 and 8** are untouched.

## The frontier

- **Classical rank statistics (3.3)**: the Wilcoxon signed-rank null law and the null moments of Mann–Whitney, Spearman and Kruskal–Wallis. All of them follow from 3.1 and 3.2. Kendall's tau also needs Foundations' U-statistics.
- **The rest of 3.5**: the one-sample Kolmogorov–Smirnov statistic and its distribution-freeness, the Cramér–von Mises formula over order statistics, and the Gnedenko–Korolyuk formula, which 3.6 needs. The one-sample statistic is to come from Foundations, and the tree index holds no declaration for it.
- **Hellinger forms and samples of Le Cam and Assouad (2.2, 2.5)**: all the inputs are in place, namely Le Cam's Hellinger–total-variation inequality and the `n`-sample Hellinger formula.
- **The chi-squared remainder (1.2, 1.4)**: the Gaussian-mixture identity behind the detection boundary of 6.6, and `klDiv ≤ log(1 + χ²)` by Jensen.
- **Isotonic risk and the convex minorant (7.1, 7.2)**: the `n^{-2/3}` lower bound needs only the metric Assouad lemma and 7.1.
