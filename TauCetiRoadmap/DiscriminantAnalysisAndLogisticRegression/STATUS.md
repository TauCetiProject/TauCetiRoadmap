<!--tauceti-status:v1 {"roadmap":"DiscriminantAnalysisAndLogisticRegression","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the route lemma (Bayes' formula for positive densities), then the QDA, LDA and naive Bayes posterior theorems 1.2–1.4","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"d5721bfcbd0664b3071d3e5515a36337086fc2d5919f8593dd7650a2d9718bdc","roadmap":"DiscriminantAnalysisAndLogisticRegression","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: DiscriminantAnalysisAndLogisticRegression

This file documents the status of the DiscriminantAnalysisAndLogisticRegression roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only begun. Its foundation, the labelled two-class model of Layer 1.1, is defined with its marginal API, but none of the headline theorems is proved: no posterior formula, no part of Fisher's discriminant, and no part of the logistic log-likelihood.

### Notable definitions and infrastructure

- **The labelled two-class model** — [`classModel`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Basic.html#TauCeti.Statistics.DiscriminantAnalysis.classModel) is the measure on features × Booleans that weights the `true` class by the prior `p` and the `false` class by `1 − p`. It is a probability measure when the classes are ([`isProbabilityMeasure_classModel`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Basic.html#TauCeti.Statistics.DiscriminantAnalysis.isProbabilityMeasure_classModel)), so the Bayes classifier theorem of StatisticalLearningTheory will apply to it once the posteriors are computed. Every posterior statement of Layer 1 is phrased about this model.
- **Marginal and class sections** — the feature marginal is the `p`-mixture of the two classes ([`map_fst_classModel`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Basic.html#TauCeti.Statistics.DiscriminantAnalysis.map_fst_classModel)), and the mass of `A × {true}` is `p` times the `true`-class mass of `A` ([`classModel_prod_true`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Basic.html#TauCeti.Statistics.DiscriminantAnalysis.classModel_prod_true)), proved for every `A` rather than only measurable ones. These are the two quantities that the defining identity of a regression function compares, so they are what the route lemma of 1.1 needs.

### Roadmap coverage

Layer 1 is partial: the definition and stated API of 1.1 are in place, but the route lemma of 1.1 (positive class densities give the posterior `σ(log (p f₁) − log ((1 − p) f₀))`) and the regression-function predicate it is stated with have not landed, and so neither have the quadratic discriminant (1.2), the linear discriminant (1.3) or naive Bayes (1.4). Layer 2 (class means, within-class scatter, Fisher's theorem and its least-squares form) and Layer 3 (the logistic log-likelihood and its concavity, score, existence, uniqueness and separation theorems) are untouched.

## The frontier

- **Bayes' formula for densities (route lemma of 1.1)** — copy in the `IsRegressionFunction` predicate and prove that, for class laws with everywhere positive, finite, measurable densities over a common σ-finite measure and `0 < p < 1`, the sigmoid of the log-ratio of weighted densities is a regression function of `classModel`. This unlocks all three posterior theorems.
- **Quadratic and linear discriminant analysis (1.2, 1.3)** — the Gaussian posterior as `σ` of the quadratic score, and its affine specialisation `⟪S⁻¹(μ₁ − μ₀), x⟫ + w₀` for a shared covariance. Both wait on the route lemma; the Gaussian density they need is already in Tau Ceti.
- **Naive Bayes with binary features (1.4)** — the posterior as `σ` of an affine function with explicit log-odds weights; it also waits only on the route lemma, applied with counting measure on `Fin d → Bool`.
- **Fisher's theorem (2.1)** — independent of Layer 1 and not started: define class means, within-class scatter and Fisher's criterion, then prove that the maximum over nonzero directions is `⟪δ, S_W⁻¹ δ⟫`, attained exactly on the nonzero multiples of `S_W⁻¹ δ`, by Cauchy–Schwarz for the form of `S_W`.
- **Concavity and score of the logistic log-likelihood (3.1, 3.2, 3.5)** — also independent and not started. These three need only Mathlib calculus and convexity; the existence theorem 3.3 additionally depends on MathematicalStatisticsFoundations 3.6, so it is the later target in this layer.
