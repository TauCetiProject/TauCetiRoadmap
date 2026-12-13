<!--tauceti-status:v1 {"roadmap":"ScoreBasedDiffusion","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the variance-preserving Fokker–Planck equation hasDerivAt_smoothedDensity_vp in 1.2","state":"partial"},{"id":"Layer 2","remaining":"score bounds for data in a ball (2.2) and time-integrated score matching (2.3)","state":"partial"},{"id":"Layer 3","remaining":"two-time laws and backward kernels (3.1), then the reverse-time generator hasDerivAt_integral_twoTimeLaw (3.2)","state":"untouched"}],"readme_sha":"e96ecb7dd771ae02690b9b714293fd3e53ccd8ae40eee3dbf172c8ef8361bad5","roadmap":"ScoreBasedDiffusion","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ScoreBasedDiffusion

This file documents the status of the ScoreBasedDiffusion roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the three headline theorems are proved in full generality: the pointwise Tweedie formulas for the score and the Fokker–Planck equation along a Gaussian noising path. Layer 1 lacks only its variance-preserving corollary. Layer 2 has its first section but neither the score bounds for bounded data nor time-integrated score matching. Layer 3, time reversal, has not begun.

### Named results

- **Tweedie's formula, at every point**: for any finite nonzero data law, any signal level `c` and any nonzero noise level `s`, the score of the noised law is `∇ log p(y) = (c m(y) − y)/s²`, with `m` the posterior mean. No moment of the data is assumed. [`noisyScore_eq_denoiser`](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser.html#TauCeti.Probability.noisyScore_eq_denoiser)
- **The second-order Tweedie formula**: under the same hypotheses the score has derivative `((c²/s²) Σ(y) − 1)/s²` at every `y`, where `Σ` is the posterior covariance. Because `Σ` is positive, the derivative of the score is [at least `−1/s²` as a quadratic form](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser.html#TauCeti.Probability.le_inner_fderiv_noisyScore). [`hasFDerivAt_noisyScore`](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser.html#TauCeti.Probability.hasFDerivAt_noisyScore)
- **The Fokker–Planck equation along a noising path**: wherever `c ≠ 0` and `s > 0`, the smoothed density of any finite measure satisfies `∂ₜp = −a ∇·(y p) + (G/2) Δp` at every point, with linear drift `a = c′/c`. [`hasDerivAt_smoothedDensity_path`](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/FokkerPlanck.html#TauCeti.Probability.hasDerivAt_smoothedDensity_path)
- **Chapman–Kolmogorov for Gaussian transition kernels**: the transition kernel between two levels of a noising path, which exists exactly when the noise-to-signal ratio does not decrease, composes correctly across three levels. This rests on the [composition law for Gaussian observation kernels](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Conditional/BayesUpdate.html#TauCeti.Probability.gaussianKernel_comp). [`gaussianKernel_div_comp_gaussianKernel_div`](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/NoisingPath.html#TauCeti.Probability.gaussianKernel_div_comp_gaussianKernel_div)
- **The distance from the data**: for data with second moment at most `M`, the order-two Wasserstein distance between the data and its noised law is bounded through the explicit coupling of a point with its Gaussian observation. [`wassersteinEDist_bind_gaussianKernel_le`](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Wasserstein.html#TauCeti.Probability.wassersteinEDist_bind_gaussianKernel_le)

### Notable definitions and infrastructure

- **The posterior moments.** The [denoiser](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser.html#TauCeti.Probability.denoiser) and the [posterior covariance](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser.html#TauCeti.Probability.posteriorCov) are the mean and covariance of the data given an observation, written as explicit integrals against the data law. The score bounds of 2.2 and the backward kernels of 3.1 are stated through them.
- **The variance-preserving path.** Its [signal](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/NoisingPath.html#TauCeti.Probability.vpSignal) and [noise](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/NoisingPath.html#TauCeti.Probability.vpNoise) levels are defined for a noise schedule `β`, and its transition kernels are [the noising kernels of the discrete-time roadmap](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/NoisingPath.html#TauCeti.Probability.gaussianKernel_vpSignal_div_eq_noiseKernel).
- **Heat-kernel mixtures.** New heat-kernel results show that [a heat-kernel mixture against any finite measure solves the heat equation](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/HeatEquation.html#TauCeti.hasDerivAt_integral_heatKernel), with integrability of the kernel and its derivatives against finite measures; 3.2 will need the same estimates.

### Roadmap coverage

Layer 1 is done except for one statement. All of 1.1 is proved: kernel composition, the law at a level as a density, transition kernels, Chapman–Kolmogorov and the variance-preserving semigroup. So is 1.3, the Wasserstein bound. In 1.2, the noise derivative, the signal derivative and the equation along a general path are proved, but the variance-preserving specialisation `hasDerivAt_smoothedDensity_vp` is not. In Layer 2, 2.1 is done: the denoiser, the posterior covariance, both Tweedie formulas and the lower bound. Sections 2.2 (score bounds for data in a ball) and 2.3 (time-integrated score matching) are untouched. Layer 3 is untouched: neither the two-time law nor the reverse generator exists yet.

## The frontier

- **The variance-preserving Fokker–Planck equation** (1.2): compose the general path equation with the derivative of `∫₀ᵗ β`. The signal and noise levels, and their positivity where `∫₀ᵗ β > 0`, are already in place.
- **Score bounds for data in a ball** (2.2): `norm_noisyScore_le` and `inner_fderiv_noisyScore_le`, plus the resulting Lipschitz constant. These should follow from the 2.1 formulas once the posterior law is shown to be carried by the ball of radius `R`.
- **Two-time laws and backward kernels** (3.1): define `twoTimeLaw`, then prove Bayes' formula for the backward kernel, the posterior kernel at the data level, and the backward kernel's moments. The prerequisites, the transition kernels of 1.1 and the posterior moments of 2.1, are now available.
- **Time-integrated score matching** (2.3): integrate the one-level score-matching identity of DenoisingDiffusion 3.3 over time with extended integrals. This needs joint measurability of the score in level and point.
- **The generator of the reversed path** (3.2): `hasDerivAt_integral_twoTimeLaw`, the summit. It needs 3.1, heat-kernel convolution in the second variable, and three integrations by parts against a compactly supported test function.
