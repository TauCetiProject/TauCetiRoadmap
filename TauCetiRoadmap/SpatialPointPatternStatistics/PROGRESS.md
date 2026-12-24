# Progress log: SpatialPointPatternStatistics

An append-only record of what landed on the SpatialPointPatternStatistics roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"6da69e19b6e862c2c8f96eba67944b3778f6a2e8","prs":[61345],"roadmap":"SpatialPointPatternStatistics","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
## SpatialPointPatternStatistics: 2026-12-17 to 2026-12-17 (`6da69e1` to `b31dc62`)

The roadmap's first result is in place: the edge-corrected kernel estimator of an intensity function, [`kernelIntensityEstimator`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/SummaryStatistics/KernelIntensity.html#TauCeti.kernelIntensityEstimator), and its unbiasedness on the window, Møller–Waagepetersen's Lemma 4.1 ([`lintegral_kernelIntensityEstimator`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/SummaryStatistics/KernelIntensity.html#TauCeti.lintegral_kernelIntensityEstimator), TauCeti#61345). If the intensity has density ρ and the edge correction c_W is positive and finite on the window W, the mean of ∫_W ρ̂ is ∫_W ρ. The estimator is stated for a general reference measure rather than only Lebesgue measure. For any random measure, the mean of ∫_W ρ̂ is [the intensity of the window](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/SummaryStatistics/KernelIntensity.html#TauCeti.lintegral_kernelIntensityEstimator_eq_intensity).

The supporting lemmas do the bookkeeping. For a finite family of points the estimator is a sum of k(x − y)/c_W(y) over the observed points. It is measurable in x. Over the window it integrates to the number of points observed, which is the cancellation of the edge correction that the unbiasedness proof rests on. The rest of the roadmap has not started: there are no pair sums, no reduced second moment measure and no K-function yet. Even within Layer 4's intensity section, the plain estimator N(W)/|W| with its variance and the unbiased estimator of λ² are still missing.
