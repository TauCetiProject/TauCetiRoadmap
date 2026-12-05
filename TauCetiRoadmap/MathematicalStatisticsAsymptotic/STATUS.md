<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsAsymptotic","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Slutsky and boundedness in probability on varying spaces (1.1); the second-order delta method (1.4)","state":"partial"},{"id":"Layer 2","remaining":"Hoffmann-Jorgensen convergence and portmanteau (2.2), the space l-infinity(T) (2.3), Brownian bridge laws (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"nondegenerate U-statistics (6.2), the Hoeffding decomposition (6.3), L-statistics and the trimmed mean (6.4)","state":"partial"},{"id":"Layer 7","remaining":"Le Cam's lemmas, DQM and LAN (7.1-7.3), the convolution theorem and Gaussian-shift minimax (7.5), local asymptotic minimax (7.6)","state":"partial"},{"id":"Layer 8","remaining":"likelihood ratio, Wald and score tests (8.1), power envelope (8.2), Pitman efficiency (8.3), Pearson with estimated parameters and GMM (8.4)","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"64f6942b5ce81b0b0eb0177565f518cd3e2ec6b996c3938d76e648a08a7cb92b","roadmap":"MathematicalStatisticsAsymptotic","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: MathematicalStatisticsAsymptotic

This file documents the status of the MathematicalStatisticsAsymptotic roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. The Euclidean Layer 1 is mostly in place, and Layer 2 has its outer integrals but nothing on weak convergence of arbitrary maps. Three statistical layers each have one milestone: the Hájek projection (6.1), Anderson's lemma (7.5) and Pearson's theorem (8.4). Empirical processes, the functional delta method, M- and Z-estimators and robust statistics (Layers 3, 4, 5 and 9) have not begun.

### Named results

- **Pearson's theorem**: for multinomial counts with all cell probabilities positive, Pearson's statistic converges in law to χ² with k − 1 degrees of freedom ([`tendstoInDistribution_pearson`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/Tests/Pearson.html#TauCeti.tendstoInDistribution_pearson)).
- **Anderson's lemma**: a bowl-shaped loss has risk under N(0, S) no larger than under N(0, S) convolved with any probability measure, which is the step that solves the Gaussian shift experiment ([`lintegral_multivariateGaussian_le_conv`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/LimitsOfExperiments/Anderson.html#TauCeti.lintegral_multivariateGaussian_le_conv)).
- **The projection theorem**: if the variance of a statistic over the variance of its projection tends to one, the two standardized variables become close in L² (van der Vaart, Theorem 11.2) ([`tendsto_integral_sq_standardized_sub_of_isProjection`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/Projections/Basic.html#TauCeti.tendsto_integral_sq_standardized_sub_of_isProjection)).
- **The multivariate Lindeberg–Feller theorem**: row sums of independent centred random vectors converge to N(0, S) when the covariances converge and the Lindeberg condition holds ([`tendstoInDistribution_sum_of_lindeberg`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Multivariate.html#TauCeti.tendstoInDistribution_sum_of_lindeberg)).
- **The chi-squared law of a singular Gaussian quadratic form**: under N(0, S), the quadratic form in the Moore–Penrose inverse is χ² with rank S degrees of freedom ([`map_quadForm_pseudoInverse_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/QuadraticForm/Law.html#TauCeti.Probability.map_quadForm_pseudoInverse_multivariateGaussian)). The positive-definite noncentral case is proved alongside it.

### Notable definitions and infrastructure

- **Outer integrals.** The real [`outerIntegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/OuterIntegral/Basic.html#TauCeti.outerIntegral) and the extended-valued [`outerLIntegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/OuterIntegral/LIntegral.html#TauCeti.outerLIntegral) are defined, and come with the measurable cover, Markov's inequality, monotone convergence and Fatou's lemma. This is the foundation that Hoffmann-Jørgensen convergence and every maximal inequality of Layer 3 rest on.
- **The Hájek projection** ([`hajekProjection`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/Projections/Hajek.html#TauCeti.hajekProjection)) comes with its L² orthogonality to sums of one-coordinate functions. This is the tool for the U-statistic and L-statistic limits of Layer 6.
- **Limits on varying probability spaces.** [`TendstoInProbability`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConvergenceInMeasure.html#TauCeti.TendstoInProbability) is defined, and a [Cramér–Wold theorem](https://taucetiproject.org/docs/TauCeti/Probability/CramerWold.html#TauCeti.tendstoInDistribution_iff_tendstoInDistribution_inner_dep) holds for random vectors whose sample spaces change with n. Triangular arrays and sequences of experiments need both.

### Roadmap coverage

Layers 1, 2, 6, 7 and 8 are partial:

- **Layer 1.** 1.2 (Lindeberg–Feller and the sample-space multivariate central limit theorem) and 1.3 (Gaussian quadratic forms) are in place. 1.1 has convergence in probability and its adapter to convergence in measure. Boundedness in probability on varying spaces and Slutsky's lemma are not established here. 1.4, the second-order delta method, has not been seen.
- **Layer 2.** 2.1 (outer integrals) is done. 2.2–2.4 (Hoffmann-Jørgensen convergence, ℓ^∞(T) and Brownian bridge laws) have not started.
- **Layer 6.** 6.1 is done. U-statistics, the Hoeffding decomposition and L-statistics are not.
- **Layer 7.** Only Anderson's lemma from 7.5 is present. Le Cam's lemmas, local asymptotic normality, the convolution theorem and the local asymptotic minimax theorem are not.
- **Layer 8.** Only Pearson's theorem with known cell probabilities is present.

Layers 3, 4, 5 and 9 are untouched.

## The frontier

- **Slutsky on varying spaces (1.1)**: Slutsky's lemma in both forms, `IsBoundedInProbabilityAlong` and the o_P/O_P algebra are still missing. The 1.4 second-order delta method, which depends on them, is also missing. Nearly every limit theorem in Layers 5–8 uses this material.
- **Hoffmann-Jørgensen convergence (2.2)**: what remains is `TendstoInOuterDistribution` with its portmanteau theorem, asymptotic tightness and Prohorov's theorem for arbitrary maps. The outer integrals it needs are now in place. It gates ℓ^∞(T) (2.3) and all of Layer 3.
- **Le Cam's first and third lemmas and local asymptotic normality (7.1–7.3)**: apart from the maximum likelihood theorem, Layer 7 needs only Layers 1–2 and the contiguity supplied by MathematicalStatisticsFoundations. Building on Anderson's lemma, the convolution theorem and minimax for the Gaussian shift are the natural next steps.
- **Nondegenerate U-statistics (6.2)**: the Hájek projection and Lindeberg–Feller are both available. The corollary of 6.1 that the standardized statistic is asymptotically N(0, 1) has also not been seen.
- **Pearson with estimated parameters, and the generalized method of moments (8.4)**: both need a consistent maximum likelihood estimator and the delta method, so they wait on Layer 5.
