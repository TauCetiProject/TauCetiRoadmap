<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsNonparametric","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"chi-squared divergence (1.2) and its 1.4 bound; Hellinger data processing through Markov kernels (1.1)","state":"partial"},{"id":"Layer 2","remaining":"Hellinger forms of Le Cam (2.2) and Assouad (2.5), and Le Cam's n-sample version","state":"partial"},{"id":"Layer 3","remaining":"location/scale scores and locally most powerful rank tests (3.2); sections 3.3 to 3.6","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Sobolev ellipsoids, Pinsker's theorem, soft thresholding, the chi-bar-squared law and the detection boundary (6.2 to 6.6)","state":"partial"},{"id":"Layer 7","remaining":"convex-minorant form of the isotonic fit (7.1); isotonic risk (7.2), Grenander, Chernoff's law, log-concave MLE (7.3 to 7.5)","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"2a50e8b820762dec09e5b5cbe237f8362fb462e81aa790eb18f9f745c032a149","roadmap":"MathematicalStatisticsNonparametric","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: MathematicalStatisticsNonparametric

This file documents the status of the MathematicalStatisticsNonparametric roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Le Cam's two-point method, Fano's method and Assouad's lemma are all in place, so the minimax lower-bound layer lacks only its Hellinger forms, and their inputs now exist. The Hellinger theory is complete except data processing, the chi-squared divergence is untouched, exact rank theory has its foundations but no classical statistics, and shape constraints have begun with isotonic least squares. Rank asymptotics, smoothing and functional data have not begun, and the Gaussian sequence model is only defined.

### Named results

- **Le Cam's two-point bound**: if two parameters are `2s` apart, every estimator misses one of them by `s` with probability at least `(1 - tvDist/2)/2`. A Kullback–Leibler form follows ([`max_measure_ge_of_tvDist`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/LeCam.html#TauCeti.max_measure_ge_of_tvDist), [`max_measure_ge_of_klDiv`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/LeCam.html#TauCeti.max_measure_ge_of_klDiv)).
- **Fano's method**: a test that guesses which of `M ≥ 2` laws produced the data errs with probability at least `1 - (I + log 2)/log M`. With Varshamov–Gilbert packings this becomes a lower bound on Mathlib's minimax risk ([`fano`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Fano.html#TauCeti.fano), [`minimaxRisk_ge_of_fano`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Fano.html#TauCeti.minimaxRisk_ge_of_fano)).
- **Assouad's lemma**: over a cube of laws indexed by `ι → Bool`, every estimator has worst expected Hamming loss at least `card ι / 2` times the smallest testing affinity between neighbouring vertices. It also has a metric form ([`assouad`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Assouad.html#TauCeti.assouad), [`assouad_metric`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Assouad.html#TauCeti.assouad_metric)).
- **The law of the ranks**: for an i.i.d. sample whose law has null singletons, the rank vector is uniform on permutations and independent of the order statistics. Under a symmetric law, the signs are fair coins independent of the absolute ranks ([`measure_rank_eq_perm`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/OrderStatistic/Ranks.html#MeasureTheory.Measure.measure_rank_eq_perm), [`measure_signs_absRank_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/OrderStatistic/Ranks.html#MeasureTheory.Measure.measure_signs_absRank_eq)).
- **The characterization of isotonic regression** (Robertson–Wright–Dykstra, Theorem 1.4.4): for positive weights on a finite linear order, the max–min formula over weighted block averages is the unique monotone weighted least-squares fit, and it equals the min–max formula ([`isMinOn_isotonicRegression`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/Isotonic/Basic.html#TauCeti.isMinOn_isotonicRegression)).

### Notable definitions and infrastructure

- **The testing affinity**: the least total error of a test, randomized or given by a Markov kernel, is `1 - tvDist/2`, and by Scheffé's identity this equals `∫ min(p, q)`. Le Cam and Assouad both reduce to it, and Le Cam's inequalities compare it with Hellinger distance ([`iInf_test_eq_one_sub_tvDist`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/Affinity.html#TauCeti.iInf_test_eq_one_sub_tvDist), [`sqHellinger_le_tvDist_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/TotalVariation.html#TauCeti.sqHellinger_le_tvDist_le)).
- **Tensorization of the Hellinger affinity**: the affinity of products is the product of the affinities. As a result, `n` i.i.d. observations are at squared distance `2 (1 - (1 - H²/2)^n)`, and Gaussian sequence laws have affinity `exp(-‖θ - θ'‖²/(8ε²))`. These are the inputs to the sample and Hellinger forms of Le Cam and Assouad ([`sqHellinger_pi_const`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Pi.html#TauCeti.sqHellinger_pi_const), [`hellingerAffinity_infinitePi_gaussianReal`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Gaussian.html#TauCeti.hellingerAffinity_infinitePi_gaussianReal)).
- **Ranks, linear rank statistics and exact scores**: the rank vocabulary comes with the exact mean and variance of `∑ cᵢ a(Rᵢ)`, which are the inputs to every classical rank statistic of 3.3 ([`rank`](https://taucetiproject.org/docs/TauCeti/Data/Fin/Tuple/Rank.html#TauCeti.rank), [`variance_linearRankStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/LinearRankStatistic.html#MeasureTheory.Measure.variance_linearRankStatistic), [`exactScore`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/LinearRankStatistic.html#TauCeti.exactScore)).

### Roadmap coverage

- **Layer 1 (divergences)** is partial.
  - The Kullback–Leibler complements (1.3) are done.
  - The comparison inequalities (1.4) are done except the chi-squared bound.
  - Hellinger (1.1) is done except data processing through Markov kernels. Only invariance under measurable embeddings exists.
  - The chi-squared divergence (1.2) is untouched.
- **Layer 2 (minimax lower bounds)** is done except the Hellinger forms of Le Cam and Assouad and Le Cam's `n`-sample version.
- **Layer 3 (exact rank theory)** is partial.
  - Section 3.1 is done.
  - Section 3.2 is done apart from the scores of location and scale families and locally most powerful rank tests.
  - Sections 3.3–3.6 are untouched.
- **Layer 6** has only its set-up (6.1).
- **Layer 7 (shape constraints)** is partial: 7.1 is done except the convex-minorant description of the fit, and 7.2–7.5 are untouched.
- **Layers 4, 5 and 8** are untouched.

## The frontier

- **Hellinger forms and samples of Le Cam and Assouad (2.2, 2.5)**: all the inputs are now present, namely Le Cam's Hellinger–total-variation inequality and the `n`-sample Hellinger formula. The Kullback–Leibler sample version needs only the existing finite tensorization.
- **Classical rank statistics (3.3)**: this covers the Wilcoxon signed-rank null law and the null moments of Mann–Whitney, Spearman and Kruskal–Wallis, all of which follow from 3.1 and 3.2. Kendall's tau also needs Foundations' U-statistics.
- **The risk of isotonic regression (7.2), and the convex minorant (7.1)**: the `n^{-2/3}` minimax lower bound needs only the metric Assouad lemma and 7.1, both of which are in place. The upper bound goes through Kolmogorov's maximal inequality.
- **Hellinger data processing (1.1)**: monotonicity of the affinity under Markov kernels. The README's route uses conditional Cauchy–Schwarz.
- **The chi-squared divergence (1.2)**: this covers products, Gaussian laws, the Gaussian-mixture identity used by the detection boundary of 6.6, and the chi-squared bound of 1.4.
