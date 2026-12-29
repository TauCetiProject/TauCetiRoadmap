<!--tauceti-status:v1 {"roadmap":"StatisticalLearningTheory","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the margin-condition plug-in bound, proper losses (1.3), surrogate risk and margin error, Zhang's comparison inequality","state":"partial"},{"id":"Layer 2","remaining":"the convex-hull identity and the Rademacher bound (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the nearest-neighbour rule and its limits, Stone's theorem for local weights, consistency of k-means","state":"partial"},{"id":"Layer 6","remaining":"impurity decrease (6.2), ensemble variance (6.4), AdaBoost's margin bound independent of the number of rounds","state":"partial"},{"id":"Layer 7","remaining":"the Gaussian mechanism, advanced composition, randomized response and sequential releases, private mean estimation, sparse vector","state":"partial"},{"id":"Layer 8","remaining":"fairness criteria and their incompatibilities (8.1), label-shift correction and identification (8.3)","state":"partial"}],"readme_sha":"6650367b155c911baee6206c6d207ce1572b76075f521d3286b0d264417e0eac","roadmap":"StatisticalLearningTheory","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: StatisticalLearningTheory

This file documents the status of the StatisticalLearningTheory roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished, and six of the eight are partial. Risk and Bayes rules are mostly built; Rademacher averages lack only the convex hull and the generalization bound; trees and boosting, privacy and distribution shift have their central results. PAC learnability (Layer 3) and margins, stability and kernel regression (Layer 4) have not begun.

### Named results

- **The Bayes classifier theorem**: thresholding a regression function at one half gives the classifier of least error, E min(η, 1 − η). (Devroye–Györfi–Lugosi, Theorems 2.1–2.2; [`classificationError_bayesClassifier`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Risk/BayesClassifier.html#TauCeti.classificationError_bayesClassifier)).
- **Split conformal prediction**: for exchangeable scores, the test score lies below the conformal threshold of rank ⌈(n + 1)(1 − α)⌉ with probability at least 1 − α. For almost surely distinct scores that probability is at most 1 − α + 1/(n + 1) ([`splitConformal_coverage`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Conformal/Split.html#TauCeti.splitConformal_coverage)).
- **The AdaBoost bounds**: the training error is at most ∏ 2√(ε_t(1 − ε_t)), and the margin fraction obeys the analogous product bound. They hold whenever 0 < ε_t < 1 (Mohri–Rostamizadeh–Talwalkar, Theorems 7.2 and 7.7; [`adaBoost_bounds`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Boosting/AdaBoost.html#TauCeti.adaBoost_bounds)).
- **The domain-adaptation bound**: a classifier's error on the target is at most its error on the source, plus half the `HΔH`-divergence of the class, plus the best joint error in the class. This is the population form of Ben-David et al.'s theorem ([`classificationError_target_le`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/DistributionShift/Covariate.html#MeasureTheory.Measure.classificationError_target_le)).
- **Contraction under local privacy**: an ε-locally private kernel shrinks the symmetrized relative entropy of two input laws to at most 2(e^ε − 1)² (tvDist/2)². The constant 2 improves Duchi–Jordan–Wainwright's 4 ([`klDiv_add_klDiv_le_of_isLocallyPrivate`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Privacy/Local.html#ProbabilityTheory.Kernel.klDiv_add_klDiv_le_of_isLocallyPrivate)).

### Notable definitions and infrastructure

- **Regression functions**: [`IsRegressionFunction`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Risk/RegressionFunction.html#TauCeti.IsRegressionFunction) describes the conditional probability of the label `true` by an identity on rectangles, so no disintegration is needed.
- **Empirical Rademacher complexity**: [`empiricalRademacherComplexity`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Rademacher/Basic.html#TauCeti.empiricalRademacherComplexity) averages over the 2ⁿ sign vectors and takes values in `EReal`, so empty and unbounded classes need no side conditions.
- **Concentration for empirical means**: [Hoeffding](https://taucetiproject.org/docs/TauCeti/Statistics/Samples/Concentration.html#TauCeti.measureReal_abs_empiricalMean_sub_integral_ge_le) and [Bernstein](https://taucetiproject.org/docs/TauCeti/Statistics/Samples/EmpiricalMean/Bernstein.html#MeasureTheory.Measure.measureReal_lt_abs_empiricalMean_sub_le) inequalities. The first gives the finite-class bounds of 2.4. The second gives importance-weighted validation its deviation bound.

### Roadmap coverage

- **Layer 1** is partial. 1.1 is done, and 1.2 is done except the plug-in bound under the margin condition. 1.3 (proper losses) has nothing. In 1.4 only calibration is proved; the surrogate risk, the margin error and Zhang's comparison inequality are missing.
- **Layer 2** is partial. 2.1 has contraction and Massart's lemma but not the convex-hull identity. 2.2 (kernel balls) is done, and so is 2.4: the [finite-class bound](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Risk/FiniteClass.html#TauCeti.measureReal_exists_abs_empiricalError_sub_classificationError_ge_le) and hold-out selection. 2.3 (the Rademacher bound) is untouched.
- **Layer 5** is partial. 5.1 (split conformal) is done. Cover–Hart holds only between integrals of η, with no nearest-neighbour rule defined. The nearest-neighbour limits, Stone's theorem for local weights and `k`-means have not started.
- **Layer 6** is partial. 6.1 (pruning) and 6.3 (`L²` boosting descent) are done. 6.5 is done except the margin bound that does not depend on the number of rounds. 6.2 (impurity decrease) and 6.4 (ensemble variance) are untouched.
- **Layer 7** is partial. 7.1 is done, and 7.2 is done except the Gaussian mechanism. 7.3 has [basic composition](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Privacy/Composition.html#TauCeti.isDifferentiallyPrivate_compProd) but not advanced composition. 7.4 has the contraction but no randomized response or sequential-release bound. 7.5 and 7.6 have not started.
- **Layer 8** is partial. 8.2 is done: covariate shift, the divergence, domain adaptation and importance-weighted validation. 8.1 (fairness criteria) and 8.3 (label shift) have not started.
- **Layers 3 and 4** are untouched.

## The frontier

- **The Rademacher bound (2.3)**: symmetrization with a ghost sample, then Tau Ceti's McDiarmid for the high-probability forms. It needs pointwise separability from MathematicalStatisticsAsymptotic 3.2, and it is the gate to Layers 3 and 4.
- **The convex-hull identity, then AdaBoost's round-free margins**: a linear functional on the simplex is maximized at a vertex, which closes 2.1. With the margin bound of 4.1 it gives the last item of 6.5.
- **Fairness and label shift (8.1, 8.3)**: the incompatibility of separation, sufficiency and independence, and label-shift correction by reweighting with the confusion matrix. These need only Mathlib's conditional independence, kernels and matrices.
- **The rest of local privacy (7.4)**: define randomized response and prove its privacy and mean-estimation error. Then add up the per-individual contractions for sequential releases through Tau Ceti's [relative-entropy chain rule](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/ChainRule.html#TauCeti.klDiv_compProd_eq_add_lintegral). The Gaussian mechanism and advanced composition close 7.2 and 7.3.
- **Finishing Layer 1**: the order δ^(α+1) plug-in bound under the margin condition, the surrogate risk with Zhang's comparison inequality, and the logarithmic and Brier identities of 1.3.
