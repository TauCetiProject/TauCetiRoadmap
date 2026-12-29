<!--tauceti-status:v1 {"roadmap":"DifferentialEntropyAndEntropyPower","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"4db0e3ff4b6993590464f58f08ccaf24a4870e3a5c7c4fa8413b34457c9512a3","roadmap":"DifferentialEntropyAndEntropyPower","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: DifferentialEntropyAndEntropyPower

This file documents the status of the DifferentialEntropyAndEntropyPower roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. All four headline theorems are proved, along with every supporting item in Layers 1 to 4: Gaussian maximum entropy, de Bruijn's identity, Stam's inequality, and the entropy power inequality with Lieb's form.

### Named results

- **The entropy power inequality** — in positive dimension, probability measures with finite second moments satisfy N(μ) + N(ν) ≤ N(μ ∗ ν). The proof goes through Stam's heat-flow argument: [`entropyPower_add_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/EntropyPower.html#TauCeti.entropyPower_add_le).
- **Lieb's form of the entropy power inequality** — for 0 ≤ λ ≤ 1, λh(μ) + (1 − λ)h(ν) ≤ h(√λ X + √(1 − λ) Y) in EReal, for independent X ∼ μ and Y ∼ ν with finite second moments: [`le_differentialEntropy_conv_map_sqrt`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/EntropyPower.html#TauCeti.le_differentialEntropy_conv_map_sqrt).
- **Stam's inequality** — for Gaussian-smoothed laws p, q and their sum r, 1/J(p) + 1/J(q) ≤ 1/J(r) in [0, ∞], in every dimension and with no moment assumption: [`inv_locationFisherInformation_smoothedDensity_add_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/Convolution.html#TauCeti.inv_locationFisherInformation_smoothedDensity_add_le). It is derived from the weighted form, which holds for every real weight: [`locationFisherInformation_smoothedDensity_conv_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/Convolution.html#TauCeti.locationFisherInformation_smoothedDensity_conv_le).
- **De Bruijn's identity** — for a finite measure with a finite second moment, t ↦ h(μ ∗ N(0, t·1)) has derivative equal to half the Fisher information of the smoothed density at every t > 0. μ need not have a density: [`hasDerivAt_differentialEntropy_conv`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/DeBruijn.html#TauCeti.hasDerivAt_differentialEntropy_conv).
- **Gaussian maximum entropy** — a law with a finite second moment and positive definite covariance Σ has entropy at most ½ log((2πe)^d det Σ), with equality exactly for the Gaussian with the same mean and covariance: [`differentialEntropy_le_of_covMatrix`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Gaussian.html#TauCeti.differentialEntropy_le_of_covMatrix), [`differentialEntropy_eq_iff_eq_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Gaussian.html#TauCeti.differentialEntropy_eq_iff_eq_multivariateGaussian).

### Notable definitions and infrastructure

- **Differential entropy** — [`differentialEntropy`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/Basic.html#TauCeti.differentialEntropy) is the negative Boltzmann entropy against Lebesgue measure. It takes values in EReal and is −∞ for a law without a density, so the affine rule, the Gaussian comparison, the heat-flow limits and Lieb's form all hold without finiteness hypotheses.
- **Entropy power** — [`entropyPower`](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/EntropyPower.html#TauCeti.entropyPower), N(μ) = exp(2h(μ)/d)/(2πe) in [0, ∞]. It is 0 for a law without a density, it [scales by a²](https://taucetiproject.org/docs/TauCeti/InformationTheory/DifferentialEntropy/EntropyPower.html#TauCeti.entropyPower_map_smul) under dilation, and it equals (det S)^(1/d) on a nondegenerate Gaussian. These are the facts that turn Lieb's form into the inequality for N.
- **Location Fisher information on smoothed densities** — [`locationFisherInformation`](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/Basic.html#TauCeti.locationFisherInformation), J(p) = ∫ ‖∇p‖²/p. On smoothed laws it comes with a score form, a Gaussian value and the a⁻² scaling rule, and the smoothed density of a sum is identified with [the convolution of the smoothed densities](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/SmoothedDensity.html#TauCeti.Probability.smoothedDensity_conv_eq_convolution). Stam's inequality and the heat-flow argument rest on these.

### Roadmap coverage

All four layers are done. Layer 1 (1.1–1.4) is proved, and the last loose item, the a² scaling of the entropy power in 1.2, has now landed. Layer 2 (the Fisher information facts of 2.1, de Bruijn's identity 2.2 and both heat-flow limits 2.3) is proved. In Layer 3, the score of a sum appears in convolution form rather than as a conditional expectation, and both forms of Stam's inequality (3.2, 3.3) are proved. Layer 4 (the entropy power and Lieb's form 4.1, and the entropy power inequality 4.2) is proved, with the README's finite-second-moment hypotheses.

## The frontier

- **Nothing within the roadmap remains.** Every numbered item has a proved counterpart in the tree index.
- **Beyond the stated scope** — the README puts the following outside the roadmap: the equality cases of Stam's inequality and the entropy power inequality (Gaussians with proportional covariances), Costa's concavity of the entropy power, and the entropic central limit theorem. None of these is a target here. The README also notes that a prior formalization elsewhere proves the entropy power inequality with no moment hypothesis. Removing the second-moment assumption from the version here would be a natural strengthening, but the roadmap does not ask for it.
