<!--tauceti-status:v1 {"roadmap":"ShotNoiseAndCampbellTheorem","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"characteristic functional for general f (1.5 limit step), covariance (1.7), cumulants (1.8), Gaussian limit at high intensity (1.9)","state":"partial"},{"id":"Layer 2","remaining":"shot-noise covariance (2.2) and cumulants (2.3)","state":"partial"},{"id":"Layer 3","remaining":"high-density Gaussian limit of the shot-noise process (3.2)","state":"partial"}],"readme_sha":"1dfed7d2617ab89c0d89e0a57a8609f7510b5a5e72a7ecc72574561ac108e48b","roadmap":"ShotNoiseAndCampbellTheorem","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: ShotNoiseAndCampbellTheorem

This file documents the status of the ShotNoiseAndCampbellTheorem roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Each layer has its first target in place: the integrability dichotomy and the mean of a Poisson integral in Layer 1, the shot-noise mean in Layer 2 and strict stationarity in Layer 3. Nothing beyond means has been proved yet. The characteristic functional is proved only on finite windows. The covariance, the cumulants and both Gaussian limits have not been started, at either the general or the shot-noise level.

### Named results

- **The integrability dichotomy.** For a Poisson random measure `N` with intensity Λ, `f` is almost surely integrable against `N` when `∫ min(‖f‖, 1) dΛ < ∞`, and almost surely not when that integral is infinite ([`integrable_dichotomy`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Dichotomy.html#TauCeti.Probability.IsPoissonRandomMeasure.integrable_dichotomy)). This is the README's §1.4.
- **Campbell's formula for a Poisson integral.** For `f` integrable against Λ, `∫ f dN` is integrable with mean `∫ f dΛ` ([`integral_integral`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Intensity.html#TauCeti.Probability.IsPoissonRandomMeasure.integral_integral)). This is §1.6. Its docstring does not say whether σ-finiteness of Λ is assumed.
- **Campbell's theorem for the shot-noise mean.** For intensity `λ Leb ⊗ ν` and a response integrable against `Leb ⊗ ν`, `X(t)` is integrable at every time with mean `λ ∫ g`, including at rate zero ([`integral_markedShotNoise`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/ShotNoise.html#TauCeti.Probability.IsPoissonRandomMeasure.integral_markedShotNoise)). This is §2.1.
- **Strict stationarity of shot noise.** The shot-noise path map is measurable for the product σ-algebra, and every time shift preserves its law ([`map_markedShotNoise_shift`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/ShotNoise.html#TauCeti.Probability.IsPoissonRandomMeasure.map_markedShotNoise_shift)). It is proved for strongly measurable responses in any real normed space, and there is a finite-dimensional form, [`isStrictlyStationary_markedShotNoise`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/ShotNoise.html#TauCeti.Probability.IsPoissonRandomMeasure.isStrictlyStationary_markedShotNoise). This is §3.1.
- **The finite-window formula.** For a bounded measurable `f` vanishing off a set of finite intensity and every complex `z`, `E exp(z ∫ f dN) = exp(∫ (e^{zf} − 1) dΛ)` ([`complexMGF_integral`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/ComplexMGF.html#TauCeti.Probability.IsPoissonRandomMeasure.complexMGF_integral)). It is the lemma the README puts behind 1.5, 1.7 and 1.8, and there is also a real form, [`mgf_integral`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/ComplexMGF.html#TauCeti.Probability.IsPoissonRandomMeasure.mgf_integral).

### Notable definitions and infrastructure

- **Marked shot noise.** [`markedShotNoise`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/ShotNoise.html#TauCeti.Probability.markedShotNoise) is defined for any driving measure, together with measurability at each time and of the path map. Because it does not depend on the Poisson structure, the mean and stationarity can be stated for general random measures first and then specialised.
- **Campbell's formula for Bochner integrals against a random measure.** [`integral_intensity`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/Intensity.html#MeasureTheory.Measure.integral_intensity) gives `∫ f d(intensity) = E ∫ f dN` for real `f` integrable against the intensity. Both mean results go through it.
- **Bounded convergence on a set of finite measure.** [`tendsto_integral_of_norm_le_of_support_subset`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Bochner/Convergence.html#TauCeti.MeasureTheory.tendsto_integral_of_norm_le_of_support_subset) is the limit step that took the finite-window formula from simple functions to bounded ones. The same kind of argument is needed for the remaining truncation limits.

### Roadmap coverage

All three layers are partial. Layer 1 has 1.4 and 1.6. Of 1.5 it has only the finite-window formula, not the identity for general `f` with `∫ min(|f|, 1) dΛ < ∞`. The covariance (1.7), the cumulants (1.8) and the high-intensity Gaussian limit (1.9) have no realising declarations in the tree. Layer 2 has the mean (2.1) but not the covariance (2.2) or the cumulants (2.3). Layer 3 has stationarity (3.1) but not the high-density Gaussian limit (3.2). The infinite-server queue example has not been done.

## The frontier

- **The characteristic functional (1.5).** What remains is the truncation limit `f_k = f · 1{1/k ≤ |f| ≤ k}`, which reduces general `f` to the finite-window formula. Both of its inputs, the dichotomy and the finite-window formula, are now in place.
- **The cumulants (1.8), then 2.3.** The real finite-window formula is available. What remains is the uniform-integrability limit in `k` and differentiation of `θ ↦ ∫ (e^{θf} − 1) dΛ` under the integral. The shot-noise cumulants then follow by the reflection `(s, m) ↦ (t − s, m)`, as in the mean.
- **The covariance (1.7), then 2.2.** This is the second-moment computation from the real finite-window formula, followed by polarisation and splitting into positive and negative parts. The shot-noise covariance is then a substitution.
- **The Gaussian limit at high intensity (1.9), then 3.2.** This needs the full characteristic functional of 1.5. The shot-noise version also needs the measurable-representative reduction described in the README.
- **The infinite-server queue.** The Poisson law of the number in system needs only the count law and a Tonelli computation of the measure of `B_t`. The covariance part waits on 2.2.
