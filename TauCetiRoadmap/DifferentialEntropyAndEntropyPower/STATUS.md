<!--tauceti-status:v1 {"roadmap":"DifferentialEntropyAndEntropyPower","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"de Bruijn's identity (2.2) and the small- and large-time limits of the entropy along the heat flow (2.3)","state":"partial"},{"id":"Layer 3","remaining":"the score of a sum (3.1), the weighted Fisher information inequality (3.2) and Stam's inequality (3.3)","state":"untouched"},{"id":"Layer 4","remaining":"the entropy power definition, Lieb's form (4.1) and the entropy power inequality (4.2)","state":"untouched"}],"readme_sha":"2018546ccc2d5ed2aa3b3c40995aed900c1b56510b07a4cba1fd18da6bb3343c","roadmap":"DifferentialEntropyAndEntropyPower","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: DifferentialEntropyAndEntropyPower

This file documents the status of the DifferentialEntropyAndEntropyPower roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is complete. It covers the definition, the affine change of variables, the Gaussian maximum with its equality case, and monotonicity under convolution. Item 2.1, the Fisher information of smoothed laws, is also complete. De Bruijn's identity, the limits along the heat flow, Stam's inequality and the entropy power inequality have not been started.

### Named results

- **Gaussian maximum entropy** — a law with a finite second moment and positive definite covariance Σ has entropy at most ½ log((2πe)^d det Σ) ([`differentialEntropy_le_of_covMatrix`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Gaussian.html#TauCeti.differentialEntropy_le_of_covMatrix)), and equality holds exactly for the Gaussian with its mean and covariance ([`differentialEntropy_eq_iff_eq_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Gaussian.html#TauCeti.differentialEntropy_eq_iff_eq_multivariateGaussian)).
- **Divergence from a Gaussian** — for any nondegenerate N(m, S), the divergence of μ from it equals ½ log((2π)^d det S) + ½ ∫ ⟪x − m, S⁻¹(x − m)⟫ dμ − h(μ). Both sides are +∞ exactly when h(μ) = −∞: [`klDiv_multivariateGaussian_eq_sub_differentialEntropy`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Gaussian.html#TauCeti.klDiv_multivariateGaussian_eq_sub_differentialEntropy).
- **Affine change of variables** — an invertible affine map x ↦ c + Ax adds log |det A| to the entropy, with no finiteness assumption, so that h(aX) = h(X) + d log |a| follows: [`differentialEntropy_map_affine`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Basic.html#TauCeti.differentialEntropy_map_affine).
- **Entropy does not decrease under independent addition** — max(h(μ), h(ν)) ≤ h(μ ∗ ν) for laws with finite second moments, proved through convexity of relative entropy along mixtures: [`max_differentialEntropy_le_conv`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Convolution.html#TauCeti.max_differentialEntropy_le_conv).
- **Fisher information of a smoothed Gaussian** — X + sZ with X ∼ N(m, S) has Fisher information trace (S + s²·1)⁻¹: [`locationFisherInformation_smoothedDensity_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/SmoothedDensity.html#TauCeti.locationFisherInformation_smoothedDensity_multivariateGaussian).

### Notable definitions and infrastructure

- **Differential entropy** — [`differentialEntropy`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Basic.html#TauCeti.differentialEntropy) is the negative Boltzmann entropy against Lebesgue measure, with values in EReal. It is −∞ for a law without a density, so every Layer 1 statement holds without finiteness hypotheses.
- **Location Fisher information** — [`locationFisherInformation`](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/Basic.html#TauCeti.locationFisherInformation), J(p) = ∫ ‖∇p‖²/p. Along the heat flow it has a [score form](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/SmoothedDensity.html#TauCeti.locationFisherInformation_smoothedDensity_eq_lintegral_conv) and a [scaling rule](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/SmoothedDensity.html#TauCeti.locationFisherInformation_smoothedDensity_map_smul), which are what de Bruijn's identity and Stam's argument consume. It is the roadmap's `fisherInformation` under a more specific name.
- **The Gaussian as a Gibbs measure** — [`multivariateGaussian_eq_tilted`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Density.html#TauCeti.Probability.multivariateGaussian_eq_tilted) writes N(m, S) as Lebesgue measure tilted by a quadratic, with an explicit normalizing constant. The change of reference to a tilted measure then compares any law with any nondegenerate Gaussian.

### Roadmap coverage

Layer 1 is done: items 1.1–1.4 are all proved. The one loose end is the remark in 1.2 that rescaling multiplies the entropy power by a². It has to wait for the entropy-power definition in 4.1. Layer 2 is partial: 2.1 is done, but de Bruijn's identity (2.2) and the small- and large-time limits (2.3) are absent from the tree index. Layers 3 and 4 are untouched. The index has no Fisher information inequality for sums, no Stam inequality, no entropy-power definition, and neither Lieb's form nor the entropy power inequality.

## The frontier

- **The ends of the heat flow (2.3)** — h_t → h(μ) as t → 0⁺, including when h(μ) = −∞, and h_t − (d/2) log(2πe t) → 0 as t → ∞. Both rely only on 1.3 and 1.4, which are now in place, together with the lower semicontinuity of the divergence. This makes 2.3 the nearest open item.
- **De Bruijn's identity (2.2)** — the derivative of t ↦ h(μ ∗ N(0, t·1)) is half the Fisher information of the smoothed density. The previous report named the heat equation from ScoreBasedDiffusion 1.2 as an external blocker. A [noise derivative of the smoothed density](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/FokkerPlanck.html#TauCeti.Probability.hasDerivAt_smoothedDensity_noise) is now in the tree, so that blocker appears lifted. What remains is differentiating under the integral and the integration by parts.
- **The score of a sum and Stam's inequality (Layer 3)** — the conditional-expectation formula for the score of a sum (3.1), the weighted inequality J(r) ≤ λ²J(p) + (1 − λ)²J(q) (3.2), and the reciprocal form 1/J(r) ≥ 1/J(p) + 1/J(q) (3.3). These need only 2.1 and the smoothed density, so they can proceed in parallel with 2.2.
- **Entropy power and Lieb's form (4.1)** — define N(μ) = exp(2h/d)/(2πe), with the a² scaling left over from 1.2, and prove h(μ' ∗ ν') ≥ λh(μ) + (1 − λ)h(ν) by integrating along the heat flow. This needs 2.2, 2.3 and 3.2.
- **The entropy power inequality (4.2)** — N(μ) + N(ν) ≤ N(μ ∗ ν) for d ≥ 1. It follows from 4.1, the affine rule and monotonicity, and the last two are now proved.
