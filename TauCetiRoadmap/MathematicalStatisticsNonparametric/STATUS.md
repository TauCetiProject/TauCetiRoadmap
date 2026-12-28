<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsNonparametric","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Hellinger affinity data processing through Markov kernels (1.1); the Gaussian-mixture chi-squared identity (1.2); klDiv ≤ log(1 + χ²) (1.4)","state":"partial"},{"id":"Layer 2","remaining":"Hellinger forms of Le Cam (2.2) and Assouad (2.5), and Le Cam's n-sample version","state":"partial"},{"id":"Layer 3","remaining":"Mann–Whitney, Kendall, Spearman, Kruskal–Wallis (3.3); Hodges–Lehmann (3.4); one-sample KS, Gnedenko–Korolyuk (3.5); limit laws (3.6); scores, LMP tests (3.2)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"local polynomial leave-one-out and equivalent kernel (5.4); all theorems of 5.1–5.3 and 5.5–5.9","state":"partial"},{"id":"Layer 6","remaining":"Sobolev ellipsoids (6.2), Pinsker's theorem (6.3), the chi-bar-squared law (6.5) and the detection boundary (6.6)","state":"partial"},{"id":"Layer 7","remaining":"convex-minorant form of the isotonic fit (7.1); isotonic risk (7.2), Grenander, Chernoff's law, log-concave MLE (7.3 to 7.5)","state":"partial"},{"id":"Layer 8","remaining":"eigen-expansions and trace norm (8.2), Karhunen–Loève (8.3), Hilbert Gaussian measures and CLT (8.4, 8.5), FPCA (8.6), functional regression (8.7)","state":"partial"}],"readme_sha":"f73265c544064d3bedfac1b1bbda41c6a24a27696965001fcf73f2ccb6c9f6a2","roadmap":"MathematicalStatisticsNonparametric","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: MathematicalStatisticsNonparametric

This file documents the status of the MathematicalStatisticsNonparametric roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The minimax lower-bound layer is done apart from its Hellinger and `n`-sample forms: Le Cam's two-point method, Fano's method and Assouad's lemma are all proved. Divergences, exact rank theory, smoothing, the Gaussian sequence model, shape constraints and functional data are each partial. Rank and goodness-of-fit asymptotics (Layer 4) have not begun.

### Named results

- **Fano's method**: a test that guesses which of `M ≥ 2` laws produced the data errs with probability at least `1 - (I + log 2)/log M`. With Varshamov–Gilbert packings this becomes a lower bound on Mathlib's minimax risk ([`minimaxRisk_ge_of_fano`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Fano.html#TauCeti.minimaxRisk_ge_of_fano)).
- **Assouad's lemma**: over a cube of laws, every estimator's worst expected Hamming loss is at least `card ι / 2` times the smallest testing affinity between neighbours. Kullback–Leibler and metric forms are also proved ([`assouad`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Assouad.html#TauCeti.assouad)).
- **The law of the ranks**: for an i.i.d. sample from a law with null singletons, the rank vector is uniform on permutations and independent of the order statistics ([`measure_rank_eq_perm`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/OrderStatistic/Ranks.html#MeasureTheory.Measure.measure_rank_eq_perm)).
- **The null law of the Wilcoxon signed-rank statistic**: under a symmetric atomless law, `W⁺` is distributed as `∑ j B_j` with independent fair coins, so its mean is `n(n + 1)/4` and its variance `n(n + 1)(2n + 1)/24` ([`map_signedRankStatistic_pi`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/SignedRank.html#MeasureTheory.Measure.map_signedRankStatistic_pi)).
- **The soft-threshold oracle inequality** (Johnstone, Prop 8.8): in a finite Gaussian sequence model, soft thresholding at `σ√(2 log n)` has risk within a factor `2 log n + 1` of the ideal risk `σ² + ∑ min(θᵢ², σ²)` ([`soft_threshold_oracle`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/GaussianSequence/SoftThreshold.html#TauCeti.soft_threshold_oracle)).

### Notable definitions and infrastructure

- **The testing affinity**: the least total error of a test is `1 - tvDist/2`. Both Le Cam's method and Assouad's method reduce to this identity ([`iInf_test_eq_one_sub_tvDist`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/Affinity.html#TauCeti.iInf_test_eq_one_sub_tvDist)).
- **Local polynomial regression**: the coefficients `(XᵀWX)⁻¹XᵀWY` are characterized by the normal equations and reproduce polynomials, with Nadaraya–Watson as degree zero. They are the base for the asymptotics of 5.5 and the cross-validation of 5.7 ([`localPolynomialCoeff`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/Smoothing/LinearSmoother.html#TauCeti.localPolynomialCoeff)).
- **The centered covariance operator** of a Hilbert-valued random element is positive and compact, has trace `E‖X - m‖²`, and carries `X - m` almost surely in the closure of its range. It feeds the eigen-expansions of Layer 8 ([`centeredCovariance_trace`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/CenteredCovariance.html#TauCeti.centeredCovariance_trace)).

### Roadmap coverage

- **Layer 1** is partial.
  - Kullback–Leibler is done.
  - Chi-squared lacks only the Gaussian-mixture identity.
  - The comparisons lack only `klDiv ≤ log(1 + χ²)`.
  - Hellinger lacks only data processing for the affinity through Markov kernels. A map form exists for the Hellinger integral ([`hellingerIntegral_le_hellingerIntegral_map`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/DataProcessing.html#TauCeti.hellingerIntegral_le_hellingerIntegral_map)).
- **Layer 2** is done except the Hellinger forms of Le Cam and Assouad and Le Cam's `n`-sample version.
- **Layer 3** is partial.
  - 3.1 is done.
  - 3.2 lacks location and scale scores and locally most powerful rank tests.
  - 3.3 has the sign test and the signed-rank statistic, but not Mann–Whitney, Kendall, Spearman or Kruskal–Wallis.
  - 3.5 has the full Cramér–von Mises target and a distribution-free two-sample Kolmogorov–Smirnov statistic. It lacks the one-sample statistic and Gnedenko–Korolyuk.
  - 3.4 and 3.6 are untouched.
- **Layer 5** is partial. In 5.4, Nadaraya–Watson, local polynomials and both leave-one-out results are done, while the local polynomial leave-one-out fit and the equivalent kernel are missing. A [kernel density estimator](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/KernelDensity.html#TauCeti.finiteKernelDensityEstimator) is defined, but none of the theorems of 5.1–5.3 or 5.5–5.9 is in the tree.
- **Layer 6** is partial: 6.1 and 6.4 are done, while 6.2, 6.3, 6.5 and 6.6 are untouched.
- **Layer 7** is partial: the isotonic fit is characterized, but its convex-minorant form and 7.2–7.5 are missing.
- **Layer 8** is partial: 8.1 is done, and 8.2–8.7 are untouched, including the trace-norm form that the roadmap places in 8.2.
- **Layer 4** is untouched.

## The frontier

- **The remaining classical rank statistics (3.3)**: the null moments of Mann–Whitney, Spearman and Kruskal–Wallis follow from 3.1 and 3.2. Kendall's tau also needs U-statistics, and [`uStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Samples/UStatistic.html#TauCeti.uStatistic) is now in the tree.
- **Hodges–Lehmann (3.4)**: Tukey's identity and the crossing characterization need only the signed-rank statistic, which is now in place.
- **The rest of 3.5**: the one-sample Kolmogorov–Smirnov statistic, its order-statistic formula and distribution-freeness, and the Gnedenko–Korolyuk formula that 3.6 needs. The roadmap expects `ksStatistic` from Foundations, and the tree index has no such declaration.
- **Finishing 5.4, then 5.5**: the local polynomial leave-one-out fit and the equivalent kernel, then the bias–variance expansions.
- **Eigen-expansions (8.2)**: the spectral expansion of a compact positive operator and the trace-norm form of the covariance operator, the gateway to Karhunen–Loève.
