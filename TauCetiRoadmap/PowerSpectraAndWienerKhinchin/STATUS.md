<!--tauceti-status:v1 {"roadmap":"PowerSpectraAndWienerKhinchin","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"periodogram and its Fejér form, weak convergence, Wiener–Khinchin for integrable C, atoms and time averages","state":"untouched"},{"id":"Layer 3","remaining":"spectral measure of a filtered family, the mean-square differentiability criterion, the derivative process","state":"untouched"},{"id":"Layer 4","remaining":"the mean-square sampling theorem, including the sawtooth series bound and pointwise limit","state":"untouched"}],"readme_sha":"428d4f2b4f5871b00e315439b72c540e2ca02bd65cf11d404546a1f09865acac","roadmap":"PowerSpectraAndWienerKhinchin","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: PowerSpectraAndWienerKhinchin

This file documents the status of the PowerSpectraAndWienerKhinchin roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the spectral measure of a stationary, mean-square continuous family is defined, characterised and realised by the spectral isometry. Layers 2–4 (the periodogram and the Wiener–Khinchin theorem, filters and derivatives, the sampling theorem) have not begun.

### Named results

- **Representation of the autocovariance** — for a stationary family continuous at `0`, a finite measure `μ` satisfies `C(τ) = ∫ exp(2πiτξ) dμ(ξ)` exactly when it is the spectral measure. This settles roadmap item 1.0, and the [uniqueness half](https://taucetiproject.org/docs/TauCeti/Probability/StationaryProcess/SpectralMeasure.html#MeasureTheory.Measure.eq_spectralMeasure) holds with no hypothesis on `X`. ([`IsInnerStationary.autocov_eq_integral_iff_eq_spectralMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/StationaryProcess/SpectralMeasure.html#TauCeti.IsInnerStationary.autocov_eq_integral_iff_eq_spectralMeasure))
- **The spectral isometry** — for `E` complete, a linear isometry from `L²(μ)` into `E` sending `ξ ↦ exp(2πitξ)` to `X t`. [Its range](https://taucetiproject.org/docs/TauCeti/Probability/StationaryProcess/SpectralMeasure.html#TauCeti.IsInnerStationary.range_spectralIsometry) is the closed linear span of the family, and [it is unique](https://taucetiproject.org/docs/TauCeti/Probability/StationaryProcess/SpectralMeasure.html#TauCeti.IsInnerStationary.eq_spectralIsometry). This is roadmap item 1.1. ([`IsInnerStationary.spectralIsometry`](https://taucetiproject.org/docs/TauCeti/Probability/StationaryProcess/SpectralMeasure.html#TauCeti.IsInnerStationary.spectralIsometry))
- **Density of plane waves** — the exponentials `ξ ↦ exp(2πitξ)` span a dense subspace of `L²(F)` for every finite measure `F` on the line. This is the analytic heart of the isometry. ([`Measure.span_expLp_two_pi_mul_closure_eq_top`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/L2Space/PlaneWave.html#MeasureTheory.Measure.span_expLp_two_pi_mul_closure_eq_top))
- **Every finite measure is a spectral measure** — the plane-wave family in `L²(μ)` is stationary with spectral measure `μ`. This is one of the roadmap's checks for 1.1. ([`Measure.spectralMeasure_expLp`](https://taucetiproject.org/docs/TauCeti/Probability/StationaryProcess/SpectralMeasure.html#MeasureTheory.Measure.spectralMeasure_expLp))

### Notable definitions and infrastructure

- **The spectral measure** — the Bochner measure of the time-reversed autocovariance `τ ↦ ⟪X τ, X 0⟫`, finite by instance. It puts its atom for the tone `exp(2πiνt) z` at `+ν` with [mass `‖z‖²`](https://taucetiproject.org/docs/TauCeti/Probability/StationaryProcess/SpectralMeasure.html#TauCeti.spectralMeasure_exp_smul), as the roadmap's sign convention requires. ([`TauCeti.spectralMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/StationaryProcess/SpectralMeasure.html#TauCeti.spectralMeasure))
- **Stationarity** — the roadmap's `IsSecondOrderStationary` is realised by the existing predicate [`TauCeti.IsInnerStationary`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Inner.html#TauCeti.IsInnerStationary), together with [`TauCeti.autocov`](https://taucetiproject.org/docs/TauCeti/Probability/StationaryProcess/SpectralMeasure.html#TauCeti.autocov). Continuity at `0` [propagates everywhere](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Inner.html#TauCeti.IsInnerStationary.continuous_of_continuousAt_zero), which is what every later layer will use to integrate `X`.

### Roadmap coverage

Layer 1 is done: both 1.0 and 1.1 are proved, with the tone and plane-wave checks. The tree index shows no Lean form of the random-phase cosine example or of the counterexamples showing that continuity and completeness are needed. Layers 2, 3 and 4 are untouched. The tree index has no periodogram, no Wiener–Khinchin theorem, no atom/time-average theorem, no filter or derivative-process theorem and no sampling theorem for processes.

## The frontier

- **The periodogram and its Fejér form (2.0)** — define `periodogram X T ξ` and prove that it equals `∫ F_T(η − ξ) dμ(η)` with the Fejér kernel. The kernel facts it needs, [`squaredSinc_mass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/SquaredSinc.html#TauCeti.HigherPoleTauberian.squaredSinc_mass) and [the tail bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/SquaredSinc.html#TauCeti.HigherPoleTauberian.integral_squaredSinc_tail_le), are already in the tree. Everything else in Layer 2 rests on this item.
- **Weak convergence of the periodogram and the Wiener–Khinchin theorem (2.1, 2.2)** — both open. 2.2 can draw on [`integral_fourierAtom_withDensity_re_fourierInv`](https://taucetiproject.org/docs/TauCeti/Analysis/Bochner/BochnerTheorem.html#TauCeti.integral_fourierAtom_withDensity_re_fourierInv) and [`integrable_fourier_of_posSemidef`](https://taucetiproject.org/docs/TauCeti/Analysis/Bochner/Fourier/Nonneg.html#TauCeti.integrable_fourier_of_posSemidef), both present.
- **Atoms and time averages (2.3)** — open. The covariance half reduces to [`tendsto_average_cexp_mul_charFun`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Wiener.html#TauCeti.tendsto_average_cexp_mul_charFun), which exists. The vector half needs the Cauchy argument in `E`.
- **Linear filters and mean-square derivatives (3.1–3.3)** — open. Each depends only on Layer 1, so all three can start now.
- **The sampling theorem for band-limited processes (4.1)** — open. It needs a uniform bound and the pointwise limit of the sawtooth Fourier series. The tree index has neither.
