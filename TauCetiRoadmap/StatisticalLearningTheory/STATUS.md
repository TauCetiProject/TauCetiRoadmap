<!--tauceti-status:v1 {"roadmap":"StatisticalLearningTheory","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the margin-condition plug-in bound, proper losses (1.3), Zhang's comparison inequality beyond the hinge loss","state":"partial"},{"id":"Layer 2","remaining":"the convex-hull identity, and the Rademacher bound for pointwise separable rather than countable classes","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the margin bound itself, the high-probability stability bound, kernel ridge regression (4.3)","state":"partial"},{"id":"Layer 5","remaining":"the nearest-neighbour rule and its limits, Stone's theorem for local weights, consistency of k-means","state":"partial"},{"id":"Layer 6","remaining":"impurity decrease (6.2), ensemble variance (6.4), AdaBoost's margin bound independent of the number of rounds","state":"partial"},{"id":"Layer 7","remaining":"the Gaussian mechanism, advanced composition, randomized response and sequential releases, private mean estimation","state":"partial"},{"id":"Layer 8","remaining":"fairness criteria and their incompatibilities (8.1)","state":"partial"}],"readme_sha":"6650367b155c911baee6206c6d207ce1572b76075f521d3286b0d264417e0eac","roadmap":"StatisticalLearningTheory","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: StatisticalLearningTheory

This file documents the status of the StatisticalLearningTheory roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Seven of the eight are partial. The Rademacher bound now holds for countable classes, Layer 4 has begun with stability, and sparse vector and label shift are done. PAC learnability (Layer 3) has not begun, although its combinatorial groundwork is in place.

### Named results

- **The Bayes classifier theorem**: thresholding the regression function at one half gives the classifier of least error, E min(η, 1 − η) ([`classificationError_bayesClassifier`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Risk/BayesClassifier.html#TauCeti.classificationError_bayesClassifier)).
- **The Rademacher bound**: for a countable class with values in `[a, b]`, with probability at least 1 − δ every member satisfies `|P_n f − P f| ≤ 2 E R̂ + (b − a)√(log(2/δ)/(2n))`. A second form uses the empirical complexity on the sample ([`measureReal_lt_iSup_abs_empiricalMean_sub_le`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Rademacher/Symmetrization.html#MeasureTheory.Measure.measureReal_lt_iSup_abs_empiricalMean_sub_le)).
- **Split conformal prediction**: for exchangeable scores, the conformal threshold of rank ⌈(n + 1)(1 − α)⌉ covers the test score with probability at least 1 − α ([`splitConformal_coverage`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Conformal/Split.html#TauCeti.splitConformal_coverage)).
- **The AdaBoost bounds**: the training error is at most ∏ 2√(ε_t(1 − ε_t)), and the margin fraction obeys the analogous product bound ([`adaBoost_bounds`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Boosting/AdaBoost.html#TauCeti.adaBoost_bounds)).
- **The sparse vector technique**: AboveThreshold is ε-differentially private for any number of queries, and accurate to α = 8(log k + log(2/β))/ε (Dwork–Roth, Theorems 3.23–3.24; [`aboveThreshold_spec`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Privacy/AboveThreshold.html#TauCeti.aboveThreshold_spec)).

### Notable definitions and infrastructure

- **Empirical Rademacher complexity**: [`empiricalRademacherComplexity`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Rademacher/Basic.html#TauCeti.empiricalRademacherComplexity) takes values in `EReal`, so empty and unbounded classes need no side conditions. It now has the measurability and bounded-differences facts that concentration arguments need.
- **Margins**: the [ramp loss](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Risk/Margin.html#TauCeti.rampLoss) sits between the indicators of margins `≤ 0` and `≤ ρ`. Together with [contraction for margin losses](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Rademacher/Margin.html#TauCeti.empiricalRademacherComplexity_rampLoss_le), this gives every ingredient of the margin bound.
- **Covering for VC families**: the [covering bound](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/EmpiricalProcess/VCCovering.html#MeasureTheory.Measure.exists_finset_measureReal_symmDiff_lt_of_vcDimSet_le) for set families of finite VC dimension, together with [Sauer–Shelah for traces](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/VCDimSet.html#Set.card_traceFinset_le), supplies what Layer 3's upper bounds need from Asymptotic 3.5.

### Roadmap coverage

- **Layer 1** is partial. 1.1 is done, and 1.2 is done except the plug-in bound under the margin condition. 1.3 (proper losses) has nothing. 1.4 has calibration, the [surrogate risk](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Risk/Surrogate.html#TauCeti.surrogateRisk) and the margin error. Zhang's comparison inequality exists only for the [hinge loss](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Risk/Hinge.html#TauCeti.ofReal_classificationError_signClassifier_sub_le), not for general convex surrogates.
- **Layer 2** is partial. 2.2 and 2.4 are done. 2.1 lacks only the convex-hull identity. 2.3 is proved for countable classes, not yet for pointwise separable ones.
- **Layer 4** is partial. 4.1 has its definitions and the margin contraction, but not the margin bound. 4.2 has stability for regularized kernel methods, the average-stability identity and the bound on the expected gap, but not the high-probability bound. 4.3 (kernel ridge regression) is untouched.
- **Layer 5** is partial. Split conformal is done. Cover–Hart holds only between integrals of η. The nearest-neighbour rule, Stone's theorem and `k`-means have not started.
- **Layer 6** is partial. Pruning and `L²` boosting are done, and AdaBoost is done except the margin bound that does not depend on the number of rounds. Impurity decrease (6.2) and ensemble variance (6.4) are untouched.
- **Layer 7** is partial. 7.1 and 7.6 are done, though 7.6 lacks the corollary for several thresholds. 7.2 lacks the Gaussian mechanism, 7.3 lacks advanced composition, and 7.4 has the contraction but no randomized response or sequential releases. 7.5 is untouched.
- **Layer 8** is partial. Covariate shift (8.2) and label shift (8.3) are done. Fairness criteria (8.1) have not started.
- **Layer 3** is untouched.

## The frontier

- **The margin bound (4.1)**: apply the one-sided Rademacher bounds to the ramp losses of a countable class and contract with `L = 1/ρ`. Every piece is in the tree.
- **Pointwise separable classes in 2.3**: reduce to a countable subfamily through Asymptotic's [`IsPointwiseSeparable.exists_countable_iSup_eq`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/EmpiricalProcess/PointwiseSeparable.html#TauCeti.IsPointwiseSeparable.exists_countable_iSup_eq). This form is the one Layer 3 needs.
- **Layer 3**: define the VC dimension of a class of classifiers and the two PAC notions. The uniform-deviation bound is then Sauer–Shelah plus Massart plus 2.3. The lower bounds need Nonparametric's two-point bound.
- **The high-probability stability bound (4.2)**: combine the expected-gap bound with McDiarmid's inequality. Kernel ridge regression (4.3) waits on Nonparametric's representer theorem.
- **The convex hull, then AdaBoost's round-free margins**: the convex-hull identity closes 2.1, and with the margin bound it gives the last item of 6.5. Fairness criteria (8.1) and the rest of local privacy (7.4) need nothing outside Mathlib and Tau Ceti.
