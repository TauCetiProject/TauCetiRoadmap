<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsNonparametric","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"chi-squared divergence (1.2) and its 1.4 bound; Hellinger products, data processing and Gaussian affinity (1.1)","state":"partial"},{"id":"Layer 2","remaining":"Hellinger forms of Le Cam (2.2) and Assouad (2.5), and Le Cam's n-sample version","state":"partial"},{"id":"Layer 3","remaining":"location/scale scores and locally most powerful rank tests (3.2); sections 3.3 to 3.6","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Sobolev ellipsoids, Pinsker's theorem, soft thresholding, the chi-bar-squared law and the detection boundary (6.2 to 6.6)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"d6a141a121df2dc5f467a48b594164e6d5ddaa2b52412d5e5e2cf81c0819c05d","roadmap":"MathematicalStatisticsNonparametric","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: MathematicalStatisticsNonparametric

This file documents the status of the MathematicalStatisticsNonparametric roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Le Cam's method, Fano's method and Assouad's lemma are all in place, each with its `minimaxRisk` corollary, so the lower-bound machinery is done apart from its Hellinger forms. The divergence layer still lacks the chi-squared divergence and the Hellinger product and data-processing results. Exact rank theory has started with the law of the ranks and the moments of linear rank statistics. The Gaussian sequence model is defined but has no theorems yet. Rank asymptotics, smoothing, shape constraints and functional data have not begun.

### Named results

- **Assouad's lemma**: over a cube of laws indexed by `ι → Bool`, every estimator has worst expected Hamming loss at least `(card ι / 2)` times the smallest testing affinity `1 - tvDist/2` between neighbouring vertices. It also has a Kullback–Leibler form and a metric form for squared-distance risk ([`assouad`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Assouad.html#TauCeti.assouad), [`assouad_metric`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Assouad.html#TauCeti.assouad_metric)).
- **Le Cam's two-point bound**: if two parameters are `2s` apart, every estimator misses one of them by `s` with probability at least `(1 - tvDist/2)/2`. A Kullback–Leibler form follows through Pinsker and Bretagnolle–Huber ([`max_measure_ge_of_tvDist`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/LeCam.html#TauCeti.max_measure_ge_of_tvDist), [`max_measure_ge_of_klDiv`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/LeCam.html#TauCeti.max_measure_ge_of_klDiv)).
- **Fano's method**: a test that guesses which of `M ≥ 2` laws produced the data errs with probability at least `1 - (I + log 2)/log M`. With Varshamov–Gilbert packings this becomes a lower bound on Mathlib's minimax risk ([`fano`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Fano.html#TauCeti.fano), [`minimaxRisk_ge_of_fano`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Fano.html#TauCeti.minimaxRisk_ge_of_fano)).
- **The law of the ranks**: for an i.i.d. sample whose law has null singletons, the rank vector is uniform on the `n!` permutations and independent of the order statistics. Under a symmetric law, the signs are independent fair coins and are also independent of the absolute ranks ([`measure_rank_eq_perm`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/OrderStatistic/Ranks.html#MeasureTheory.Measure.measure_rank_eq_perm), [`measure_signs_absRank_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/OrderStatistic/Ranks.html#MeasureTheory.Measure.measure_signs_absRank_eq)).
- **Moments of a linear rank statistic**: `∑ c_i a(R_i)` has mean `N c̄ ā` and variance `(N - 1)⁻¹ ∑ (c_i - c̄)² ∑ (a_k - ā)²` (van der Vaart, Lemma 13.1(vi)) ([`integral_linearRankStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/LinearRankStatistic.html#MeasureTheory.Measure.integral_linearRankStatistic), [`variance_linearRankStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/LinearRankStatistic.html#MeasureTheory.Measure.variance_linearRankStatistic)).

### Notable definitions and infrastructure

- **The testing affinity**: the least total error of a test, randomized or given by a Markov kernel, is `1 - tvDist/2`. By Scheffé's identity this equals `∫ min(p, q)`. Le Cam and Assouad both reduce to it ([`iInf_test_eq_one_sub_tvDist`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/Affinity.html#TauCeti.iInf_test_eq_one_sub_tvDist), [`sqHellinger_le_tvDist_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/TotalVariation.html#TauCeti.sqHellinger_le_tvDist_le)).
- **Ranks, absolute ranks and exact scores** ([`rank`](https://taucetiproject.org/docs/TauCeti/Data/Fin/Tuple/Rank.html#TauCeti.rank), [`absRank`](https://taucetiproject.org/docs/TauCeti/Data/Fin/Tuple/Rank.html#TauCeti.absRank), [`exactScore`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/LinearRankStatistic.html#TauCeti.exactScore)) are the vocabulary for every classical rank statistic of 3.3; exact scores are beta-law integrals summing to `N ∫₀¹ φ`.
- **The Gaussian sequence model** ([`gaussSeqMinimax`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/GaussianSequence/Basic.html#TauCeti.gaussSeqMinimax)) comes with minimax and linear minimax risks and the exact risk of diagonal estimators, the inputs to Pinsker's theorem.

### Roadmap coverage

- **Layer 1 (divergences)** is partial.
  - Kullback–Leibler complements (1.3) are done.
  - The comparison inequalities (1.4) are done except the chi-squared bound.
  - Hellinger (1.1) has its definition, range and triangle inequality, but not products, data processing or the Gaussian affinity.
  - The chi-squared divergence (1.2) is untouched.
- **Layer 2 (minimax lower bounds)** is done except the Hellinger forms of Le Cam and Assouad and Le Cam's `n`-sample version.
- **Layer 3 (exact rank theory)** is partial.
  - Section 3.1 is done.
  - In 3.2, linear rank statistics, their moments and exact scores are done. Score functions of location and scale families and locally most powerful rank tests are not.
  - Sections 3.3–3.6 are untouched: sign and signed-rank tests, Mann–Whitney, Kendall, Spearman, Kruskal–Wallis, Hodges–Lehmann and the goodness-of-fit laws.
- **Layer 6 (Gaussian sequence model)** has only 6.1.
- **Layers 4, 5, 7 and 8** are untouched.

## The frontier

- **Classical rank statistics (3.3)**: the Wilcoxon signed-rank null law, and the null moments of Mann–Whitney, Spearman and Kruskal–Wallis. All of them now follow from 3.1 and 3.2. Kendall's tau also needs Foundations' U-statistics.
- **Hellinger forms of Le Cam and Assouad, and samples (2.2, 2.5)**: these need the Hellinger product formula and data processing from 1.1. The Kullback–Leibler sample version needs only finite tensorization, which is available.
- **Hellinger products and data processing (1.1)**: the product formula via densities and Tonelli. Data processing through kernels is harder, since the README's route goes through conditional Cauchy–Schwarz.
- **The chi-squared divergence (1.2)**: products, Gaussian laws and the Gaussian-mixture identity that the detection lower bound of 6.6 uses, plus the chi-squared bound of 1.4.
- **Scores and locally most powerful rank tests (3.2)**: the derivative of rank probabilities under a location family, and then optimality via the Neyman–Pearson lemma of Foundations 6.2.
