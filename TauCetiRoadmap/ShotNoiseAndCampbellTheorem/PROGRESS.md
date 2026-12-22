# Progress log: ShotNoiseAndCampbellTheorem

An append-only record of what landed on the ShotNoiseAndCampbellTheorem roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"7640b9978990112d671282006bbc87b8ed7b68ca","prs":[59481],"roadmap":"ShotNoiseAndCampbellTheorem","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73"}-->
## ShotNoiseAndCampbellTheorem: 2026-12-14 to 2026-12-15 (`7640b99` to `ad61038`)

The roadmap's first result is Campbell's formula for the mean of a Poisson integral (TauCeti#59481), which is target 1.6 of Layer 1. For a Poisson random measure `N` with intensity Λ and a real `f` integrable against Λ, the integral `ω ↦ ∫ f dN` [is integrable](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Intensity.html#TauCeti.Probability.IsPoissonRandomMeasure.integrable_integral) and [has mean](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Intensity.html#TauCeti.Probability.IsPoissonRandomMeasure.integral_integral) `∫ f dΛ`. Underneath it is a signed version of the library's Campbell formula for any random measure, [`integral_intensity`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/Intensity.html#MeasureTheory.Measure.integral_intensity), which gives `∫ f d(intensity) = 𝔼 ∫ f dN` for Bochner-integrable `f` together with the [matching integrability statement](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/Intensity.html#MeasureTheory.Measure.integrable_integral_intensity). The docstrings don't say whether the Poisson version avoids σ-finiteness of Λ, as the README asks.

Everything else in the roadmap is still open: the integrability dichotomy, the characteristic functional, the covariance, the cumulants and the high-intensity Gaussian limit in Layer 1, and all of the shot-noise layers.
