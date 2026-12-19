<!--tauceti-status:v1 {"roadmap":"StatisticalLearningTheory","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the margin-condition plug-in bound, proper losses (1.3), surrogate risk and margin error, Zhang's comparison inequality","state":"partial"},{"id":"Layer 2","remaining":"the convex-hull identity, the Rademacher bound (2.3), finite classes and hold-out selection (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the nearest-neighbour rule and its limits, Stone's theorem for local weights, consistency of k-means","state":"partial"},{"id":"Layer 6","remaining":"impurity decrease (6.2), ensemble variance (6.4), AdaBoost's margin bound independent of the number of rounds","state":"partial"},{"id":"Layer 7","remaining":"the Gaussian mechanism, advanced composition, randomized response and sequential releases, private mean estimation, sparse vector","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"6650367b155c911baee6206c6d207ce1572b76075f521d3286b0d264417e0eac","roadmap":"StatisticalLearningTheory","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: StatisticalLearningTheory

This file documents the status of the StatisticalLearningTheory roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Five layers are partial. Layer 1 (risk, Bayes rules) is mostly built, Rademacher averages have their calculus and the kernel-ball bound, AdaBoost and cost-complexity pruning anchor Layer 6, and differential privacy has its main mechanisms and the local-privacy contraction. PAC learnability (Layer 3), margins, stability and kernel regression (Layer 4), and fairness and distribution shift (Layer 8) have not begun.

### Named results

- **The Bayes classifier theorem**: thresholding a regression function at one half gives the classifier of least error, E min(η, 1 − η). A measurable competitor's excess error is the integral of |2η − 1| over the set where the two disagree (Devroye–Györfi–Lugosi, Theorems 2.1–2.2; [`classificationError_bayesClassifier`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Risk/BayesClassifier.html#TauCeti.classificationError_bayesClassifier)).
- **Split conformal prediction**: for exchangeable scores, the test score lies below the conformal threshold of rank ⌈(n + 1)(1 − α)⌉ with probability at least 1 − α. For almost surely distinct scores that probability is at most 1 − α + 1/(n + 1) ([`splitConformal_coverage`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Conformal/Split.html#TauCeti.splitConformal_coverage)).
- **Talagrand's contraction inequality**: composing a class with `L`-Lipschitz maps multiplies its empirical Rademacher complexity by at most `L`. In this signed form it needs no condition φ(0) = 0 ([`empiricalRademacherComplexity_comp_le`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Rademacher/Basic.html#TauCeti.empiricalRademacherComplexity_comp_le)).
- **The AdaBoost bounds**: the training error is at most ∏ 2√(ε_t(1 − ε_t)), and the margin fraction obeys the analogous product bound. Each coefficient is an exact line search for the exponential loss. The bounds hold whenever 0 < ε_t < 1 (Mohri–Rostamizadeh–Talwalkar, Theorems 7.2 and 7.7; [`adaBoost_bounds`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Boosting/AdaBoost.html#TauCeti.adaBoost_bounds)).
- **Contraction under local privacy**: an ε-locally private kernel shrinks the symmetrized relative entropy of two input laws to at most 2(e^ε − 1)² (tvDist/2)². The constant 2 improves Duchi–Jordan–Wainwright's 4 ([`klDiv_add_klDiv_le_of_isLocallyPrivate`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Privacy/Local.html#ProbabilityTheory.Kernel.klDiv_add_klDiv_le_of_isLocallyPrivate)).

### Notable definitions and infrastructure

- **Regression functions**: [`IsRegressionFunction`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Risk/RegressionFunction.html#TauCeti.IsRegressionFunction) describes the conditional probability of the label `true` by an identity on rectangles, so no disintegration is needed.
- **Empirical Rademacher complexity**: [`empiricalRademacherComplexity`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Rademacher/Basic.html#TauCeti.empiricalRademacherComplexity) averages over the 2ⁿ sign vectors and takes values in `EReal`, so empty and unbounded classes need no side conditions. The Rademacher bound of 2.3 and Layers 3 and 4 will consume it.
- **Differential privacy**: [`IsDifferentiallyPrivate`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Privacy/Basic.html#TauCeti.IsDifferentiallyPrivate) uses substitution neighbours. Its function form extends the inequality to [0, 1]-valued functions, which composition needs. Local privacy is the one-record, δ = 0 case.

### Roadmap coverage

- **Layer 1** is partial. 1.1 is done, and 1.2 is done except the plug-in bound under the margin condition. 1.3 (proper losses) has nothing. In 1.4 only calibration is proved; the surrogate risk, the margin error and Zhang's comparison inequality are missing.
- **Layer 2** is partial. 2.1 is done except the convex-hull identity, and 2.2 is done ([kernel balls](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Rademacher/KernelBall.html#TauCeti.empiricalRademacherComplexity_closedBall_le)). 2.3 (the Rademacher bound) and 2.4 (finite classes, hold-out) are untouched.
- **Layer 5** is partial. 5.1 (split conformal) is done. The Cover–Hart inequalities hold only as inequalities between integrals of η, with no nearest-neighbour rule defined. The nearest-neighbour limits, Stone's theorem for local weights and `k`-means have not started.
- **Layer 6** is partial. 6.1 ([minimal cost-complexity pruning](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Trees/Pruning.html#TauCeti.CostTree.existsUnique_isSmallestMinimizer)) and 6.3 (`L²` boosting descent) are done. 6.5 is done except the margin bound that does not depend on the number of rounds. 6.2 (impurity decrease) and 6.4 (ensemble variance) are untouched.
- **Layer 7** is partial. 7.1 is done. 7.2 is done except the Gaussian mechanism. 7.3 has basic composition only. 7.4 has the contraction but no randomized response or sequential-release bound. 7.5 and 7.6 have not started.
- **Layers 3, 4 and 8** are untouched.

## The frontier

- **The Rademacher bound (2.3)**: symmetrization with a ghost sample, then Tau Ceti's McDiarmid for the high-probability forms. It needs pointwise separability from MathematicalStatisticsAsymptotic 3.2. This is the gate to Layers 3 and 4.
- **The convex-hull identity, then AdaBoost's round-free margins**: a linear functional on the simplex is maximized at a vertex, which closes 2.1. With the margin bound of 4.1 it gives the last item of 6.5.
- **The rest of local privacy (7.4)**: define randomized response and prove its privacy and mean-estimation error. Then add up the per-individual contractions for sequential releases through Tau Ceti's [relative-entropy chain rule](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/ChainRule.html#TauCeti.klDiv_compProd_eq_add_lintegral). This opens private mean estimation (7.5).
- **Finishing Layer 1**: the order δ^(α+1) plug-in bound under the margin condition, the surrogate risk with Zhang's comparison inequality, and the logarithmic and Brier identities of 1.3. These need only Mathlib.
- **The Gaussian mechanism and advanced composition**: these close 7.2 and 7.3. Advanced composition rests on Mathlib's Azuma–Hoeffding inequality.
