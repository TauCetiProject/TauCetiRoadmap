<!--tauceti-status:v1 {"roadmap":"ShotNoiseAndCampbellTheorem","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73","ts":"2026-12-15T01:00:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"integrability dichotomy (1.4), characteristic functional (1.5), covariance (1.7), cumulants (1.8), Gaussian limit at high intensity (1.9)","state":"partial"},{"id":"Layer 2","remaining":"define markedShotNoise; its mean, covariance and cumulants (2.1–2.3)","state":"untouched"},{"id":"Layer 3","remaining":"strict stationarity of the path law (3.1) and the high-density Gaussian limit (3.2)","state":"untouched"}],"readme_sha":"1dfed7d2617ab89c0d89e0a57a8609f7510b5a5e72a7ecc72574561ac108e48b","roadmap":"ShotNoiseAndCampbellTheorem","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73"}-->
# Status: ShotNoiseAndCampbellTheorem

This file documents the status of the ShotNoiseAndCampbellTheorem roadmap up until `ad61038` (2026-12-15T01:00:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the mean of a Poisson integral, target 1.6 of Layer 1, has been proved. The rest of Layer 1 is open: the integrability dichotomy, the characteristic functional, the covariance, the cumulants and the Gaussian limit. Nothing has landed for shot noise itself, either for Campbell's theorem in Layer 2 or for stationarity and the Gaussian limit in Layer 3.

### Named results

- **Campbell's formula for the mean of a Poisson integral.** For a Poisson random measure `N` with intensity Λ and a real `f` integrable against Λ, `∫ f dN` is integrable ([`integrable_integral`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Intensity.html#TauCeti.Probability.IsPoissonRandomMeasure.integrable_integral)) and `𝔼 ∫ f dN = ∫ f dΛ` ([`integral_integral`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Intensity.html#TauCeti.Probability.IsPoissonRandomMeasure.integral_integral)). This is the README's §1.6. Its docstrings don't say whether σ-finiteness of Λ is assumed, which the README excludes.

### Notable definitions and infrastructure

- **Campbell's formula for Bochner integrals against a random measure.** [`integral_intensity`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/Intensity.html#MeasureTheory.Measure.integral_intensity) gives `∫ f d(intensity P N) = 𝔼 ∫ f dN` for any random measure and real `f` integrable against its intensity, and [`integrable_integral_intensity`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/Intensity.html#MeasureTheory.Measure.integrable_integral_intensity) gives the matching integrability. It is the signed companion of the nonnegative formula the README relies on, and every mean computation in Layers 2 and 3 will go through it.
- **The intensity of a Poisson random measure.** The library already states that the intensity measure equals the parameter ([`intensity_eq`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Intensity.html#TauCeti.Probability.IsPoissonRandomMeasure.intensity_eq)). Together with the Laplace functional ([`laplaceFunctional_eq_expNeg`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Laplace.html#TauCeti.Probability.IsPoissonRandomMeasure.laplaceFunctional_eq_expNeg)), these are the inputs for the remaining Layer 1 routes.

### Roadmap coverage

Layer 1 is partial: the mean (1.6) is done. The integrability dichotomy (1.4), the characteristic functional and its finite-window lemma (1.5), the covariance (1.7), the cumulants (1.8) and the Gaussian limit at high intensity (1.9) have no realising declarations in the tree. Layers 2 and 3 are untouched. The tree has no `markedShotNoise` and no shot-noise mean, covariance, cumulant, stationarity or Gaussian-limit statement, and the infinite-server queue example has not been done either.

## The frontier

- **The integrability dichotomy (1.4).** Show that `f` is almost surely integrable against `N` exactly when `∫ min(|f|, 1) dΛ < ∞`, and almost surely not otherwise. It needs only the library's Laplace functional and dominated convergence, and 1.5, 1.7 and 1.9 all depend on it.
- **The characteristic functional (1.5).** The finite-window formula `E exp(w ∫ f dN) = exp(∫ (e^{wf} − 1) dΛ)` for bounded `f` supported on a set of finite intensity, and then its limit for `w = i`. This is the engine behind the covariance, the cumulants and the Gaussian limit.
- **The shot-noise mean (2.1).** Define `markedShotNoise` and derive `E X(t) = λ ∫ g` from the mean now in place, using the reflection `(s, m) ↦ (t − s, m)`. This is now unblocked.
- **The covariance and the cumulants (1.7, 1.8).** Both need the finite-window formula with real exponent, and in turn they feed 2.2 and 2.3.
- **Stationarity (3.1).** This depends only on the shot-noise definition and the library's mapping theorem and uniqueness of laws, so it can start once 2.1 has fixed the definition.
