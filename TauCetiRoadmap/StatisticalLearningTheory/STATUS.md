<!--tauceti-status:v1 {"roadmap":"StatisticalLearningTheory","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the margin-condition plug-in bound, proper losses (1.3), surrogate risk and margin error, Zhang's comparison inequality","state":"partial"},{"id":"Layer 2","remaining":"the convex-hull identity, the kernel-ball bound, the Rademacher generalization bound, finite classes and hold-out selection","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the nearest-neighbour rule and its limits, Stone's theorem, consistency of k-means","state":"partial"},{"id":"Layer 6","remaining":"cost-complexity pruning, impurity decrease, ensemble variance, AdaBoost","state":"partial"},{"id":"Layer 7","remaining":"the Gaussian mechanism, advanced composition, randomized response and contraction, private mean estimation, sparse vector","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"6650367b155c911baee6206c6d207ce1572b76075f521d3286b0d264417e0eac","roadmap":"StatisticalLearningTheory","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: StatisticalLearningTheory

This file documents the status of the StatisticalLearningTheory roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished yet. Most of Layer 1 (risk, Bayes rules, losses) is built, and five later layers are partial: Rademacher averages (Layer 2) now have their calculus, split conformal prediction closes 5.1, and the Laplace and exponential mechanisms are proved. PAC learnability (Layer 3), margins, stability and kernel regression (Layer 4), and fairness and distribution shift (Layer 8) have not begun.

### Named results

- **The Bayes classifier theorem** — thresholding a regression function at one half gives the classifier of least error, with error E min(η, 1 − η). A measurable competitor's excess error is the integral of |2η − 1| over the set where the two disagree (Devroye–Györfi–Lugosi, Theorems 2.1–2.2; [`classificationError_bayesClassifier`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Risk/BayesClassifier.html#TauCeti.classificationError_bayesClassifier)).
- **Split conformal prediction** — for exchangeable scores, the test score lies below the conformal threshold of rank ⌈(n + 1)(1 − α)⌉ with probability at least 1 − α. When the scores are almost surely distinct, that probability is at most 1 − α + 1/(n + 1) ([`splitConformal_coverage`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Conformal/Split.html#TauCeti.splitConformal_coverage)).
- **Talagrand's contraction inequality** — composing a class with `L`-Lipschitz maps multiplies its empirical Rademacher complexity by at most `L`. This is the signed form, which needs no condition φ(0) = 0 ([`empiricalRademacherComplexity_comp_le`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Rademacher/Basic.html#TauCeti.empiricalRademacherComplexity_comp_le)).
- **Massart's lemma** — a finite class whose value vectors on the sample have Euclidean norm at most `r` has empirical Rademacher complexity at most r√(2 log |T|)/n ([`empiricalRademacherComplexity_le_massart`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Rademacher/Basic.html#TauCeti.empiricalRademacherComplexity_le_massart)).
- **The Laplace mechanism** — independent Laplace noise on each coordinate of a query makes its release ε-differentially private (Dwork–Roth, Theorem 3.6; [`isDifferentiallyPrivate_laplaceMechanism`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Privacy/Mechanisms.html#TauCeti.isDifferentiallyPrivate_laplaceMechanism)). The exponential mechanism is proved private and accurate alongside it ([`exponentialMechanism_spec`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Privacy/Mechanisms.html#TauCeti.exponentialMechanism_spec)).

### Notable definitions and infrastructure

- **Regression functions** — [`IsRegressionFunction`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Risk/RegressionFunction.html#TauCeti.IsRegressionFunction) describes the conditional probability of the label `true` by an identity on rectangles, so it needs no disintegration. Every statement about Bayes risk goes through it.
- **Empirical Rademacher complexity** — [`empiricalRademacherComplexity`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Rademacher/Basic.html#TauCeti.empiricalRademacherComplexity) averages over the 2ⁿ sign vectors and takes values in `EReal`, so empty and unbounded classes need no measurability or boundedness side conditions. It is what the Rademacher bound of 2.3 and everything in Layers 3 and 4 will consume.
- **Differential privacy** — [`IsDifferentiallyPrivate`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Privacy/Basic.html#TauCeti.IsDifferentiallyPrivate) uses the substitution convention for neighbouring data sets. Its [function form](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Privacy/Basic.html#TauCeti.IsDifferentiallyPrivate.lintegral_le) extends the inequality from events to [0, 1]-valued functions, which composition needs.

### Roadmap coverage

- **Layer 1** is partial. 1.1 is done. 1.2 is done except the plug-in bound under the margin condition. 1.3 (proper losses) has nothing yet. In 1.4 only calibration is proved: the surrogate risk, the margin error and Zhang's comparison inequality are missing.
- **Layer 2** is partial. 2.1 is done except the convex-hull identity, and 2.2–2.4 (kernel balls, the Rademacher bound, finite classes and hold-out) are untouched.
- **Layer 5** is partial. 5.1 (split conformal prediction) is done. The Cover–Hart inequalities are proved only as inequalities between integrals of η, with no nearest-neighbour rule defined. The nearest-neighbour limits, Stone's theorem and `k`-means have not started.
- **Layer 6** is partial: only 6.3 (`L²` boosting descent) is done.
- **Layer 7** is partial. 7.1 is done, and basic composition is documented. 7.2 is done except the Gaussian mechanism. Advanced composition, local privacy, private mean estimation and the sparse vector technique have not started.
- **Layers 3, 4 and 8** are untouched.

## The frontier

- **The Rademacher bound (2.3)** — symmetrization with a ghost sample, then Tau Ceti's McDiarmid for the high-probability forms. It needs pointwise separability from MathematicalStatisticsAsymptotic 3.2. This is the gate to Layers 3 and 4. The convex-hull identity and the kernel-ball bound are smaller pieces next to it.
- **The plug-in bound under the margin condition** — the order δ^(α+1) bound in 1.2, which uses the same disagreement argument as the landed `L¹` bound.
- **Zhang's comparison inequality and proper losses** — define the surrogate risk and margin error and prove the comparison through calibration and Jensen. The logarithmic and Brier identities of 1.3 need only Mathlib. With the item above, this finishes Layer 1.
- **The Gaussian mechanism and advanced composition** — these close 7.2 and 7.3. Advanced composition rests on Mathlib's Azuma–Hoeffding inequality.
- **The nearest-neighbour rule** — define `nnRule`, so that the Cover–Hart inequalities describe an actual rule, and prove the 1-NN limit.
