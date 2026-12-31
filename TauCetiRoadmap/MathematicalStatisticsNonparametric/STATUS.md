<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsNonparametric","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Hellinger affinity data processing through Markov kernels (1.1); the Gaussian-mixture chi-squared identity (1.2)","state":"partial"},{"id":"Layer 2","remaining":"Hellinger forms of Le Cam (2.2) and Assouad (2.5), and Le Cam's n-sample version","state":"partial"},{"id":"Layer 3","remaining":"Mann–Whitney, Kendall, Spearman, Kruskal–Wallis (3.3); one-sample KS formula and law, Gnedenko–Korolyuk (3.5); limit laws (3.6); scores, LMP tests (3.2)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Hölder classes and KDE bias–variance (5.1); local polynomial leave-one-out, equivalent kernel (5.4); smoothing splines (5.8); 5.2, 5.3, 5.5–5.7, 5.9","state":"partial"},{"id":"Layer 6","remaining":"Sobolev ellipsoids (6.2), Pinsker's theorem (6.3), the chi-bar-squared law (6.5) and the detection boundary (6.6)","state":"partial"},{"id":"Layer 7","remaining":"convex-minorant form of the isotonic fit (7.1); isotonic risk (7.2), Grenander, Chernoff's law, log-concave MLE (7.3 to 7.5)","state":"partial"},{"id":"Layer 8","remaining":"Karhunen–Loève and FPCA optimality (8.3), Hilbert Gaussian measures and CLT (8.4, 8.5), FPCA asymptotics (8.6), functional regression (8.7)","state":"partial"}],"readme_sha":"f73265c544064d3bedfac1b1bbda41c6a24a27696965001fcf73f2ccb6c9f6a2","roadmap":"MathematicalStatisticsNonparametric","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: MathematicalStatisticsNonparametric

This file documents the status of the MathematicalStatisticsNonparametric roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Minimax lower bounds (Le Cam, Fano, Assouad) are done apart from their Hellinger and `n`-sample forms. The Hodges–Lehmann estimator and the eigen-expansions of compact positive operators are complete. The other layers are partial, and rank and goodness-of-fit asymptotics (Layer 4) have not begun.

### Named results

- **Fano's method**: a test that guesses which of `M ≥ 2` laws produced the data errs with probability at least `1 - (I + log 2)/log M`. With Varshamov–Gilbert packings it bounds Mathlib's minimax risk ([`minimaxRisk_ge_of_fano`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Fano.html#TauCeti.minimaxRisk_ge_of_fano)).
- **Assouad's lemma**: over a cube of laws, every estimator's worst expected Hamming loss is at least `card ι / 2` times the smallest testing affinity between neighbours. ([`assouad`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Assouad.html#TauCeti.assouad)).
- **Tukey's identity and the Hodges–Lehmann crossing**: for a sample with distinct entries no two of which average to `θ`, `W⁺(x - θ)` is the number of Walsh averages above `θ`. Hence the median of the Walsh averages is where `θ ↦ W⁺(x - θ)` crosses its null mean ([`hodgesLehmann_crossing`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/HodgesLehmann.html#TauCeti.hodgesLehmann_crossing)).
- **Existence of eigen-expansions**: a compact positive operator on a Hilbert space is `∑ λⱼ ⟪φⱼ, ·⟫ φⱼ`, with its approximation numbers as eigenvalues. ([`exists_isEigenExpansion`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/ApproximationNumber/EigenExpansion.html#ContinuousLinearMap.IsPositive.exists_isEigenExpansion)).
- **The soft-threshold oracle inequality** (Johnstone, Prop 8.8): in a finite Gaussian sequence model, soft thresholding at `σ√(2 log n)` has risk within a factor `2 log n + 1` of the ideal risk `σ² + ∑ min(θᵢ², σ²)` ([`soft_threshold_oracle`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/GaussianSequence/SoftThreshold.html#TauCeti.soft_threshold_oracle)).

### Notable definitions and infrastructure

- **The testing affinity**: the least total error of a test is `1 - tvDist/2`. Le Cam's and Assouad's methods both reduce to it ([`iInf_test_eq_one_sub_tvDist`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/Affinity.html#TauCeti.iInf_test_eq_one_sub_tvDist)).
- **Local polynomial regression and kernels of order `ℓ`**: the coefficients `(XᵀWX)⁻¹XᵀWY` reproduce polynomials, with Nadaraya–Watson as degree zero. Kernels with `ℓ` vanishing moments feed the bias expansions of 5.1 and 5.5 ([`localPolynomialCoeff`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/Smoothing/LinearSmoother.html#TauCeti.localPolynomialCoeff), [`IsKernelOfOrder`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/Smoothing/KernelOrder.html#TauCeti.IsKernelOfOrder)).
- **The centered covariance operator** of a Hilbert-valued random element is positive and compact, has trace norm `E‖X - m‖²`, and carries `X - m` almost surely in the closure of its range ([`nuclearENorm_centeredCovariance`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/CenteredCovariance.html#TauCeti.nuclearENorm_centeredCovariance)).

### Roadmap coverage

- **Layer 1** is partial. Kullback–Leibler and the comparison inequalities are done, including `klDiv ≤ log(1 + χ²)`. Chi-squared lacks only the Gaussian-mixture identity. Hellinger lacks only data processing for the affinity through Markov kernels; a [map form](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/DataProcessing.html#TauCeti.hellingerAffinity_le_hellingerAffinity_map) exists.
- **Layer 2** lacks only the Hellinger forms of Le Cam and Assouad and Le Cam's `n`-sample version.
- **Layer 3** is partial.
  - 3.1 and 3.4 are done.
  - 3.2 has linear rank statistics and exact scores, but lacks the location and scale scores and locally most powerful rank tests.
  - 3.3 has the sign test and the signed-rank statistic. It does not have Mann–Whitney, Kendall, Spearman or Kruskal–Wallis.
  - 3.5 has Cramér–von Mises and the distribution-free two-sample Kolmogorov–Smirnov statistic. Foundations' one-sample [`ksStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Samples/KolmogorovSmirnov.html#MeasureTheory.Measure.ksStatistic) is now in the tree, but its order-statistic formula, its distribution-freeness and Gnedenko–Korolyuk are missing.
  - 3.6 is untouched.
- **Layer 5** is partial.
  - 5.1 has kernels of order `ℓ`, Legendre kernels and their sign, but not Hölder or Sobolev classes, or the bias–variance and risk bounds.
  - 5.4 lacks the local polynomial leave-one-out fit and the equivalent kernel.
  - 5.8 has the representer theorem but not smoothing splines.
  - 5.2, 5.3, 5.5–5.7 and 5.9 have no theorems yet, though a kernel density estimator is defined.
- **Layer 6** is partial: 6.1 and 6.4 are done, while 6.2, 6.3, 6.5 and 6.6 are untouched.
- **Layer 7** is partial: the isotonic fit is characterized, but its convex-minorant form and 7.2–7.5 are missing.
- **Layer 8** is partial: 8.1 and 8.2 are done, and 8.3–8.7 are untouched.
- **Layer 4** is untouched.

## The frontier

- **Karhunen–Loève and optimal principal components (8.3)**: every input from 8.1 and 8.2 is in place, Ky Fan's equality case included. What remains is the expansion itself and the optimality and degenerate cases of principal components.
- **The remaining classical rank statistics (3.3)**: the null moments of Mann–Whitney, Spearman and Kruskal–Wallis follow from 3.1 and 3.2. Kendall's tau also needs [`uStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Samples/UStatistic.html#TauCeti.uStatistic), which exists.
- **The one-sample Kolmogorov–Smirnov statistic (3.5)**: now that `ksStatistic` exists, it needs its formula over order statistics and its distribution-freeness. Gnedenko–Korolyuk, which 3.6 needs, is also open.
- **Bias and variance of kernel estimators (5.1)**: with kernels of order `ℓ` in place, Hölder classes and the pointwise bias, variance and risk bounds come next.
- **Closing Layer 1**: data processing for the Hellinger affinity through Markov kernels, and the Gaussian-mixture chi-squared identity that the detection boundary (6.6) needs.
