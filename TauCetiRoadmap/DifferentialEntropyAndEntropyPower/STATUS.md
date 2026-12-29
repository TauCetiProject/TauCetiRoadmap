<!--tauceti-status:v1 {"roadmap":"DifferentialEntropyAndEntropyPower","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the entropy power definition and its a² scaling, Lieb's form (4.1) and the entropy power inequality (4.2)","state":"untouched"}],"readme_sha":"939ff5fb4dc0d0950b95ef3c20fbec3d0584881659062d6271f56fc8f997756d","roadmap":"DifferentialEntropyAndEntropyPower","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: DifferentialEntropyAndEntropyPower

This file documents the status of the DifferentialEntropyAndEntropyPower roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 3 are done. That means Gaussian maximum entropy, de Bruijn's identity and Stam's Fisher information inequality are all proved, along with every supporting item. Layer 4 has not begun: the entropy power, Lieb's form and the entropy power inequality are not there.

### Named results

- **Gaussian maximum entropy** — a law with a finite second moment and positive definite covariance Σ has entropy at most ½ log((2πe)^d det Σ), with equality exactly for the Gaussian with the same mean and covariance: [`differentialEntropy_le_of_covMatrix`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Gaussian.html#TauCeti.differentialEntropy_le_of_covMatrix), [`differentialEntropy_eq_iff_eq_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Gaussian.html#TauCeti.differentialEntropy_eq_iff_eq_multivariateGaussian).
- **De Bruijn's identity** — for a finite measure with a finite second moment, t ↦ h(μ ∗ N(0, t·1)) has derivative half the Fisher information of the smoothed density at every t > 0. μ need not have a density: [`hasDerivAt_differentialEntropy_conv`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/DeBruijn.html#TauCeti.hasDerivAt_differentialEntropy_conv).
- **Stam's inequality** — for Gaussian-smoothed laws p, q and their sum r, 1/J(p) + 1/J(q) ≤ 1/J(r) in [0, ∞], in every dimension and with no moment assumption: [`inv_locationFisherInformation_smoothedDensity_add_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/Convolution.html#TauCeti.inv_locationFisherInformation_smoothedDensity_add_le). It is derived from the weighted form J(r) ≤ θ²J(p) + (1 − θ)²J(q), which holds for every real θ: [`locationFisherInformation_smoothedDensity_conv_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/Convolution.html#TauCeti.locationFisherInformation_smoothedDensity_conv_le).
- **Entropy does not decrease under independent addition** — max(h(μ), h(ν)) ≤ h(μ ∗ ν) for laws with finite second moments: [`max_differentialEntropy_le_conv`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Convolution.html#TauCeti.max_differentialEntropy_le_conv).
- **The ends of the heat flow** — the entropy of μ ∗ N(0, t·1) tends to h(μ) as t → 0⁺, even when h(μ) = −∞ ([`tendsto_differentialEntropy_conv_nhdsGT_zero`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/HeatFlow.html#TauCeti.tendsto_differentialEntropy_conv_nhdsGT_zero)). As t → ∞ it differs from (d/2) log(2πe t) by an amount that tends to 0 ([`tendsto_differentialEntropy_conv_sub_atTop`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/HeatFlow.html#TauCeti.tendsto_differentialEntropy_conv_sub_atTop)).

### Notable definitions and infrastructure

- **Differential entropy** — [`differentialEntropy`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Basic.html#TauCeti.differentialEntropy) is the negative Boltzmann entropy against Lebesgue measure. It takes values in EReal and is −∞ for a law without a density, so the affine rule, the Gaussian comparison and the heat-flow limits all hold without finiteness hypotheses.
- **Location Fisher information** — [`locationFisherInformation`](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/Basic.html#TauCeti.locationFisherInformation), J(p) = ∫ ‖∇p‖²/p. On smoothed densities it has a score form, a Gaussian value and a [scaling rule](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/SmoothedDensity.html#TauCeti.locationFisherInformation_smoothedDensity_map_smul) J ↦ a⁻²J. It is also finite there [without a moment assumption](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/SmoothedDensity.html#TauCeti.locationFisherInformation_smoothedDensity_ne_top). The scaling rule is the step Lieb's form needs in order to combine Stam's weighted inequality at times λt and (1 − λ)t.
- **Smoothed densities of sums** — [the smoothed density of a sum is the convolution of the smoothed densities](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/SmoothedDensity.html#TauCeti.Probability.smoothedDensity_conv_eq_convolution), and [its gradient is a θ-weighted convolution of the two scores](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/SmoothedDensity.html#TauCeti.Probability.gradient_smoothedDensity_conv_eq_integral). This is the convolution form of the README's score-of-a-sum lemma 3.1, and Stam's inequality rests on it.

### Roadmap coverage

Layers 1, 2 and 3 are done. In Layer 1, items 1.1–1.4 are proved. In Layer 2, the Fisher information facts of 2.1, de Bruijn's identity 2.2 and both heat-flow limits 2.3 are proved. In Layer 3, the score of a sum appears in convolution form rather than as a conditional expectation, and both the weighted and the reciprocal forms of Stam's inequality (3.2, 3.3) are proved. The one loose end in Layer 1 is the a² scaling of the entropy power in 1.2, which waits for the entropy power to be defined. Layer 4 is untouched: the tree index has no entropy power, no Lieb form and no entropy power inequality.

## The frontier

- **Entropy power (4.1, first part)** — define N(μ) = exp(2h(μ)/d)/(2πe) through `EReal.exp`, so that N(μ) = 0 when h(μ) = −∞. Then record the scaling N(aμ) = a²N(μ), which follows from the proved scaling rule for the entropy.
- **Lieb's form (4.1)** — h(μ′ ∗ ν′) ≥ λh(μ) + (1 − λ)h(ν). The README's route needs four ingredients: de Bruijn's identity, the weighted Stam inequality at times λt and (1 − λ)t, the Fisher information scaling rule and both heat-flow limits. All four are proved. What remains is the monotonicity argument along the flow and the passage to the two limits in EReal.
- **The entropy power inequality (4.2)** — N(μ) + N(ν) ≤ N(μ ∗ ν) for d ≥ 1 and laws with finite second moments. Given 4.1, it follows from the affine rule and the monotonicity of entropy under convolution, both of which are proved.
