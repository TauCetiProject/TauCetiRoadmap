<!--tauceti-status:v1 {"roadmap":"DifferentialEntropyAndEntropyPower","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"de Bruijn's identity (2.2): the derivative of the entropy along the heat flow equals half the Fisher information of the smoothed density","state":"partial"},{"id":"Layer 3","remaining":"the score of a sum (3.1), the weighted Fisher information inequality (3.2) and Stam's inequality (3.3)","state":"untouched"},{"id":"Layer 4","remaining":"the entropy power definition, Lieb's form (4.1) and the entropy power inequality (4.2)","state":"untouched"}],"readme_sha":"939ff5fb4dc0d0950b95ef3c20fbec3d0584881659062d6271f56fc8f997756d","roadmap":"DifferentialEntropyAndEntropyPower","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: DifferentialEntropyAndEntropyPower

This file documents the status of the DifferentialEntropyAndEntropyPower roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is complete, including the Gaussian maximum entropy theorem. Layer 2 is complete except for de Bruijn's identity: the Fisher information of smoothed laws (2.1) and both limits of the entropy along the heat flow (2.3) are proved. Stam's inequality and the entropy power inequality (Layers 3 and 4) have not been started.

### Named results

- **Gaussian maximum entropy** — a law with a finite second moment and positive definite covariance Σ has entropy at most ½ log((2πe)^d det Σ) ([`differentialEntropy_le_of_covMatrix`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Gaussian.html#TauCeti.differentialEntropy_le_of_covMatrix)), and equality holds exactly for the Gaussian with its mean and covariance ([`differentialEntropy_eq_iff_eq_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Gaussian.html#TauCeti.differentialEntropy_eq_iff_eq_multivariateGaussian)).
- **Divergence from a Gaussian** — for any nondegenerate N(m, S), the divergence of μ from it is ½ log((2π)^d det S) + ½ ∫ ⟪x − m, S⁻¹(x − m)⟫ dμ − h(μ), with both sides +∞ exactly when h(μ) = −∞: [`klDiv_multivariateGaussian_eq_sub_differentialEntropy`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Gaussian.html#TauCeti.klDiv_multivariateGaussian_eq_sub_differentialEntropy).
- **Entropy does not decrease under independent addition** — max(h(μ), h(ν)) ≤ h(μ ∗ ν) for laws with finite second moments. The proof goes through convexity of relative entropy along mixtures: [`max_differentialEntropy_le_conv`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Convolution.html#TauCeti.max_differentialEntropy_le_conv).
- **Continuity of the entropy at the start of the heat flow** — h(μ ∗ N(0, t·1)) → h(μ) as t → 0⁺ for a law with a finite second moment, including when h(μ) = −∞: [`tendsto_differentialEntropy_conv_nhdsGT_zero`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/HeatFlow.html#TauCeti.tendsto_differentialEntropy_conv_nhdsGT_zero).
- **Entropy for large times on the heat flow** — h(μ ∗ N(0, t·1)) − (d/2) log(2πe t) → 0 as t → ∞, so the noise eventually dominates: [`tendsto_differentialEntropy_conv_sub_atTop`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/HeatFlow.html#TauCeti.tendsto_differentialEntropy_conv_sub_atTop).

### Notable definitions and infrastructure

- **Differential entropy** — [`differentialEntropy`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Basic.html#TauCeti.differentialEntropy) is the negative Boltzmann entropy against Lebesgue measure, valued in EReal and equal to −∞ for a law without a density. As a result the affine rule, the Gaussian comparison and both heat-flow limits hold without finiteness hypotheses.
- **Location Fisher information** — [`locationFisherInformation`](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/Basic.html#TauCeti.locationFisherInformation), J(p) = ∫ ‖∇p‖²/p, the roadmap's `fisherInformation` under a more specific name. Along the heat flow it has a [score form](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/SmoothedDensity.html#TauCeti.locationFisherInformation_smoothedDensity_eq_lintegral_conv) and a [scaling rule](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/SmoothedDensity.html#TauCeti.locationFisherInformation_smoothedDensity_map_smul), and these are the forms that de Bruijn's identity and Stam's argument use.
- **Weak continuity of the heat flow** — [μ ∗ N(0, t·1) → μ weakly as t → 0⁺](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Continuity.html#MeasureTheory.ProbabilityMeasure.tendsto_conv_multivariateGaussian_smul_one_nhdsGE_zero). Combined with lower semicontinuity of the divergence, it gives the small-time limit, and it will serve again when Lieb's form is integrated along the flow.

### Roadmap coverage

Layer 1 is done: items 1.1–1.4 are proved. The only loose end is the a² scaling of the entropy power in 1.2, which waits for the entropy-power definition of 4.1. Layer 2 is partial: 2.1 and 2.3 are done, but the tree index has no de Bruijn identity (2.2). Layers 3 and 4 are untouched. The index has no score-of-a-sum lemma, no weighted or reciprocal Fisher information inequality, no entropy-power definition, and neither Lieb's form nor the entropy power inequality.

## The frontier

- **De Bruijn's identity (2.2)** — the derivative of t ↦ h(μ ∗ N(0, t·1)) is half the Fisher information of the smoothed density. The [noise derivative of the smoothed density](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/FokkerPlanck.html#TauCeti.Probability.hasDerivAt_smoothedDensity_noise) and its [Laplacian](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/SmoothedDensity.html#TauCeti.Probability.laplacian_smoothedDensity) are in the tree. What remains is the dominated differentiation under the integral and the integration by parts −∫ Δp log p = ∫ ‖∇p‖²/p. This is now the last open item of Layer 2.
- **The score of a sum and the weighted inequality (3.1, 3.2)** — the conditional-expectation formula for the score of r = p ⋆ q, and then J(r) ≤ λ²J(p) + (1 − λ)²J(q) by L² contraction. They need only 2.1 and the smoothed density, so this work can go on in parallel with 2.2.
- **Stam's inequality (3.3)** — 1/J(r) ≥ 1/J(p) + 1/J(q). This follows from 3.2 together with positivity of the Fisher information when d ≥ 1.
- **Entropy power and Lieb's form (4.1)** — define N(μ) = exp(2h/d)/(2πe) and prove h(μ' ∗ ν') ≥ λh(μ) + (1 − λ)h(ν) by integrating along the heat flow. The boundary limits from 2.3 are now available. The argument still needs 2.2 and 3.2.
- **The entropy power inequality (4.2)** — N(μ) + N(ν) ≤ N(μ ∗ ν) for d ≥ 1. It follows from 4.1 using the affine rule and monotonicity, both of which are already proved.
