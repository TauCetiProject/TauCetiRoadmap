<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsNonparametric","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"chi-squared divergence, Hellinger products/data processing/Gaussian affinity, and the comparison inequalities of 1.4 beyond Pinsker","state":"partial"},{"id":"Layer 2","remaining":"Le Cam's two-point method, Assouad's lemma, and the minimaxRisk corollaries of 2.6","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Sobolev ellipsoids, Pinsker's theorem, soft thresholding, the chi-bar-squared law and the detection boundary (6.2 to 6.6)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"d6a141a121df2dc5f467a48b594164e6d5ddaa2b52412d5e5e2cf81c0819c05d","roadmap":"MathematicalStatisticsNonparametric","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: MathematicalStatisticsNonparametric

This file documents the status of the MathematicalStatisticsNonparametric roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The lower-bound half of the roadmap has started. Fano's method is complete, from the inequality through its packing form, and the Varshamov–Gilbert bound supplies its packings. Le Cam's two-point method, Assouad's lemma and most comparison inequalities between divergences are still missing. The Gaussian sequence model is defined but none of its theorems are proved. No work was found for rank theory, smoothing, shape constraints or functional data.

### Named results

- **Fano's inequality**: a test, possibly randomized, of which of `M ≥ 2` laws produced the data errs on average with probability at least `1 - (I + log 2) / log M`, where `I` is the mutual information of a uniform index and the observation ([`fano_average`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Fano.html#TauCeti.fano_average), [`fano`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Fano.html#TauCeti.fano)).
- **Fano's method in packing form**: for `M + 1` laws with `2s`-separated parameters whose average divergence from the first law is at most `α log M`, every estimator misses some parameter by `s` with probability at least `1 - α - log 2 / log (M + 1)` ([`max_measure_ge_of_packing`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/Fano.html#TauCeti.max_measure_ge_of_packing)).
- **The Varshamov–Gilbert bound**: for `m ≥ 8` there are more than `2^{m/8}` binary words of length `m` at pairwise Hamming distance at least `m/8` ([`exists_varshamovGilbert`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hamming/VarshamovGilbert.html#TauCeti.exists_varshamovGilbert)).
- **Reduction of estimation to testing**: when the parameters are `2s`-separated, the test that reports the nearest parameter to the estimate errs under each law no more often than the estimate lands at distance at least `s` ([`exists_isMarkovKernel_measure_compl_le_measure_dist_ge`](https://taucetiproject.org/docs/TauCeti/Statistics/Minimax/ReductionToTesting.html#TauCeti.exists_isMarkovKernel_measure_compl_le_measure_dist_ge)).
- **The Hellinger triangle inequality**: the square root of the squared Hellinger distance is the `L²` distance between square-root densities, and so is a metric on probability measures ([`sqrt_sqHellinger_triangle`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Basic.html#TauCeti.sqrt_sqHellinger_triangle)).

### Notable definitions and infrastructure

- **The binary Kullback–Leibler divergence** ([`klBin`](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/Bernoulli.html#TauCeti.klBin)), with joint convexity and data processing to an event. Together these reduce Fano's inequality to a one-variable estimate.
- **The Gaussian sequence model** ([`gaussSeqMinimax`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/GaussianSequence/Basic.html#TauCeti.gaussSeqMinimax)). It provides minimax and linear minimax risks in `ℝ≥0∞`, the exact risk of diagonal estimators, and the reduction to finitely many coordinates that the Bayes-risk lower bound of Pinsker's theorem needs.
- **Kullback–Leibler divergence of Gaussian sequence laws** ([`klDiv_infinitePi_gaussianReal`](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/Gaussian.html#TauCeti.klDiv_infinitePi_gaussianReal)) is `‖θ - θ'‖² / (2ε²)` when the means differ in finitely many coordinates. This is the divergence bound that Layers 2 and 6 feed into Fano's method.

### Roadmap coverage

- **Layer 1 (divergences)** is partial.
  - The Kullback–Leibler complements (1.3) are in place: finite and infinite tensorization, Gaussian formulas, and the binary divergence with Fano's lower bound for it.
  - For the Hellinger distance (1.1) the definition, range, independence of the dominating measure and triangle inequality are done. Products, data processing and the Gaussian affinity are not.
  - The chi-squared divergence (1.2) is untouched.
  - Of the comparison inequalities (1.4), only Pinsker's inequality, which Tau Ceti already had, is available.
- **Layer 2 (minimax lower bounds)** is partial. The reduction to testing (2.1), Varshamov–Gilbert (2.3) and Fano's method (2.4) are done. Le Cam's two-point method (2.2), Assouad's lemma (2.5) and the `minimaxRisk` corollaries (2.6) are not.
- **Layer 6 (Gaussian sequence model)** is partial. Section 6.1 is done; Sobolev ellipsoids, Pinsker's theorem, soft thresholding, the chi-bar-squared law and the detection boundary (6.2–6.6) are untouched.
- **Layers 3, 4, 5, 7 and 8** (exact rank theory, rank asymptotics, smoothing, shape constraints and functional data) are untouched. A kernel density estimator exists, but it is the Foundations supplier object; none of Layer 5's statements about it are proved.

## The frontier

- **Comparison inequalities (1.4)**: the next step is the testing affinity `1 - tvDist/2 = ∫ min(p, q)`, followed by Le Cam's Hellinger bounds and Bretagnolle–Huber. Everything else in Layer 2 waits on these.
- **Le Cam's two-point method (2.2)**: total variation, Hellinger and Kullback–Leibler forms, plus the sample version. The reduction to testing is ready; what is missing is 1.4 and the Hellinger product formula from 1.1.
- **Assouad's lemma (2.5)**: the Hamming-loss bound and its metric form; it needs the testing affinity from 1.4.
- **Minimax corollaries (2.6)**: restate the two-point, Fano and Assouad bounds for Mathlib's `minimaxRisk`. The Fano corollary could be written now; the other two wait on 2.2 and 2.5. These names are part of the contract that MathematicalStatisticsHighDimensional consumes.
- **Pinsker's linear minimax formula (6.3)**: the explicit value `ε² ∑ (1 - a_j/μ)₊` of the linear minimax risk over an ellipsoid. Its prerequisites from 6.1 are in place; asymptotic minimaxity also needs Mathlib's Bayes-risk lower bound and the normal posterior mean from Foundations.
