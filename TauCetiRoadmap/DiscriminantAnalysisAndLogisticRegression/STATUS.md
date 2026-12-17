<!--tauceti-status:v1 {"roadmap":"DiscriminantAnalysisAndLogisticRegression","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.4: the naive Bayes posterior with binary features, via the existing route lemma and counting measure","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"d5721bfcbd0664b3071d3e5515a36337086fc2d5919f8593dd7650a2d9718bdc","roadmap":"DiscriminantAnalysisAndLogisticRegression","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: DiscriminantAnalysisAndLogisticRegression

This file documents the status of the DiscriminantAnalysisAndLogisticRegression roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly done. The labelled two-class model, Bayes' formula for densities, and the quadratic and linear Gaussian posterior theorems are proved, and only naive Bayes remains. Fisher's discriminant (Layer 2) and the logistic log-likelihood (Layer 3) have not begun.

### Named results

- **Quadratic discriminant analysis** — for Gaussian classes with positive definite covariances and a prior strictly between 0 and 1, the posterior probability of `true` is the sigmoid of the quadratic discriminant score ([`isRegressionFunction_sigmoid_qdaScore`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Gaussian.html#TauCeti.Statistics.DiscriminantAnalysis.isRegressionFunction_sigmoid_qdaScore)).
- **Linear discriminant analysis** — when the two classes share a positive definite covariance `S`, that posterior is logistic in an affine function with weight vector `S⁻¹(μ₁ − μ₀)`, so the Bayes rule is a half-space ([`isRegressionFunction_sigmoid_linear`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Gaussian.html#TauCeti.Statistics.DiscriminantAnalysis.isRegressionFunction_sigmoid_linear)).
- **Bayes' formula in log-odds form** — if both classes have measurable densities over a common measure that are positive almost everywhere, and both prior weights are positive, then the sigmoid of the log-ratio of the weighted densities is a regression function of the model. This is the route lemma behind every posterior theorem, and its positivity hypothesis is slightly weaker than the README's ([`isRegressionFunction_sigmoid_log_sub_log`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Posterior.html#TauCeti.Statistics.DiscriminantAnalysis.isRegressionFunction_sigmoid_log_sub_log)).

### Notable definitions and infrastructure

- **The labelled two-class model** — [`classModel`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Basic.html#TauCeti.Statistics.DiscriminantAnalysis.classModel) is the joint law of features and a Boolean label, with the `true` class weighted by the prior `p`. Its feature marginal is the `p`-mixture of the classes ([`map_fst_classModel`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Basic.html#TauCeti.Statistics.DiscriminantAnalysis.map_fst_classModel)), and it is a probability measure when the classes are. Every posterior statement is made about this model, so the Bayes classifier theorem of StatisticalLearningTheory applies to it directly.
- **The quadratic discriminant score** — [`qdaScore`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Gaussian.html#TauCeti.Statistics.DiscriminantAnalysis.qdaScore) is the prior log-odds corrected by the log-determinants and the squared Mahalanobis distances. It equals the log-ratio of the weighted Gaussian densities ([`qdaScore_eq_log_sub_log`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Gaussian.html#TauCeti.Statistics.DiscriminantAnalysis.qdaScore_eq_log_sub_log)) and becomes affine under a common symmetric covariance ([`qdaScore_eq_inner_add`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Gaussian.html#TauCeti.Statistics.DiscriminantAnalysis.qdaScore_eq_inner_add)). Both Gaussian theorems go through these two identities.

### Roadmap coverage

Layer 1 is partial. 1.1 (the model, its marginal API and the route lemma), 1.2 (quadratic discriminant analysis) and 1.3 (linear discriminant analysis) are proved. 1.4 (naive Bayes with binary features) is not: the tree index has no naive Bayes posterior. Layers 2 and 3 are untouched. The index has no class means, within-class scatter or Fisher criterion, and no logistic log-likelihood, concavity, score or separation result.

## The frontier

- **Naive Bayes with binary features (1.4)** — prove that the posterior is `σ(∑ⱼ [xⱼ] wⱼ + w₀)` with the explicit log-odds weights. All that remains is to apply the existing route lemma with counting measure on `Fin d → Bool` and regroup the log-ratio of the product Bernoulli masses. Nothing blocks it.
- **Fisher's theorem (2.1)** — define class counts and means, the within-class scatter `S_W` and Fisher's criterion. Then prove that the maximum over nonzero directions is `⟪δ, S_W⁻¹ δ⟫`, attained exactly on the nonzero multiples of `S_W⁻¹ δ`. Tau Ceti already has a [`scatterMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Scatter.html#TauCeti.scatterMatrix) from which `S_W` can be assembled.
- **Concavity and score of the logistic log-likelihood (3.1, 3.2)** — define the log-likelihood using the existing `labelSign`. Prove that it is concave, and strictly concave exactly when the sample spans the space, and compute its gradient. Only calculus and convexity are needed.
- **Fisher's direction from least squares (2.2)** — show that least squares with coded targets recovers `S_W⁻¹ δ` up to an explicit positive factor. This waits on 2.1.
- **Existence, uniqueness and separation for logistic regression (3.3 onward)** — these wait on 3.1–3.2. The prerequisite from MathematicalStatisticsFoundations 3.6 is in the tree: [`exists_isMaxOn_logLikelihood_iff_mem_interior_convexHull_support`](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/MaximumLikelihood.html#TauCeti.exists_isMaxOn_logLikelihood_iff_mem_interior_convexHull_support) characterises existence of the maximum-likelihood estimate in a natural exponential family. What remains is to translate it into conditions on the labelled points.
