<!--tauceti-status:v1 {"roadmap":"SpatialPointPatternStatistics","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"pair sums, the second-order Campbell formula, the reduced second moment measure and reweighted stationarity, thinning","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"N(W)/|W| with its variance, the λ² estimator, translation and Ripley estimators, ratio-unbiasedness, consistency","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"existence and consistency of minimum contrast estimates, the Thomas and log-Gaussian models","state":"untouched"}],"readme_sha":"0e4964bfc8768322d95605c64028fd9f9257679f0982f1d4c6dc36d4ea11c3a9","roadmap":"SpatialPointPatternStatistics","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: SpatialPointPatternStatistics

This file documents the status of the SpatialPointPatternStatistics roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only one corner of the roadmap exists: the kernel intensity estimator of Layer 4 and its unbiasedness. No layer is complete. The second-order backbone of Layer 1 (pair sums, the second-order Campbell formula and the reduced second moment measure) has not begun. Neither have the K-, L-, F-, G- and J-functions, the mark-weighted and space–time variants, or minimum contrast estimation.

### Named results

- **Unbiasedness of the kernel intensity estimator** — if the intensity has density ρ and the edge correction c_W is positive and finite on the window W, then the mean of ∫_W ρ̂ is ∫_W ρ. This is Møller–Waagepetersen's Lemma 4.1 ([`lintegral_kernelIntensityEstimator`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/SummaryStatistics/KernelIntensity.html#TauCeti.lintegral_kernelIntensityEstimator)).
- **The kernel estimator recovers the mean count** — for any random measure, the mean of ∫_W ρ̂ is the intensity of the window. This form needs no density hypothesis ([`lintegral_kernelIntensityEstimator_eq_intensity`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/SummaryStatistics/KernelIntensity.html#TauCeti.lintegral_kernelIntensityEstimator_eq_intensity)).

### Notable definitions and infrastructure

- **The edge-corrected kernel estimator** ρ̂(x) = ∫_W k(x − y)/c_W(y) dν(y). Here c_W(y) is the mass the kernel centred at y gives the window. The estimator is stated for a general reference measure rather than only Lebesgue measure. On a configuration of points it reduces to a sum over the observed points ([`kernelIntensityEstimator`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/SummaryStatistics/KernelIntensity.html#TauCeti.kernelIntensityEstimator)). Its integral over the window is the observed count, which is the edge-correction cancellation that every later unbiasedness proof in Layer 4 imitates ([`setLIntegral_kernelIntensityEstimator`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/SummaryStatistics/KernelIntensity.html#TauCeti.setLIntegral_kernelIntensityEstimator)).

### Roadmap coverage

Layer 4 is partial. Of its intensity section, the kernel estimator and its unbiasedness are done. The rest of 4.1 is missing: the plain estimator N(W)/|W| with its mean and variance, and the unbiased estimator of λ² for a Poisson process. The translation-corrected estimator, ratio estimators, Ripley's estimator and consistency (4.2–4.5) are also missing. Layers 1, 2, 3, 5, 6 and 7 are untouched. A search of the tree index finds none of their named targets: no pair sum, reduced second moment measure, K- or L-function, Thomas K-function, F-, G- or J-function, mark-weighted or space–time K-function, or contrast.

## The frontier

- **Pair sums (1.1)** — define the sum over ordered pairs of distinct occurrences and prove the rectangle formula. Also prove its agreement with the second factorial power. That factorial power already exists in the tree as [`factorialMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/FactorialMeasure.html#MeasureTheory.Measure.factorialMeasure), so this layer can start now. Everything second-order in the roadmap depends on it.
- **The second-order Campbell formula (1.2)** — 𝔼 ∑≠ f = ∫ f ρ₂. It needs 1.1 and the product-density predicate of SpatialPointProcessFoundations §4.2. No declaration of that name turned up in the tree index.
- **The rest of the intensity section (4.1)** — the estimator N(W)/|W| with its mean and variance, which needs 1.2. Also the unbiased estimator N(W)(N(W) − 1)/|W|² of λ² for a Poisson process.
- **The reduced second moment measure and reweighted stationarity (1.3)** — the definition of 𝒦, the Poisson case and the stationary case. These open Layers 2, 4.2 and 6.
- **Existence of a minimum contrast estimate (7.1)** — a deterministic statement about the contrast that needs nothing beyond Mathlib. It can be done independently of the rest. The general consistency theorem for minimum contrast estimators that 7.2 would apply is in the tree as [`tendstoInMeasure_of_isMinContrast`](https://taucetiproject.org/docs/TauCeti/Statistics/Estimation/MinContrast.html#TauCeti.tendstoInMeasure_of_isMinContrast).
