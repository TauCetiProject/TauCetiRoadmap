<!--tauceti-status:v1 {"roadmap":"DenoisingDiffusion","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"score matching (3.3): memLp_noisyScore, dsm_eq_esm_add, the minimiser characterisation and noisePrediction_minimizer; the Laplacian trace form of tweedie_covariance","state":"partial"},{"id":"Layer 4","remaining":"modelPath and the reverse Markov property, the path chain rule and variational bound, the posterior surrogate, the Gaussian closed form","state":"untouched"}],"readme_sha":"08d2c06a9d485f5c174424678ee4e614c4aa2dc708315259a1ba01b551297a56","roadmap":"DenoisingDiffusion","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: DenoisingDiffusion

This file documents the status of the DenoisingDiffusion roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Gaussian tools (Layer 1) and the forward noising chain (Layer 2) are done. Layer 3 has Tweedie's formula in all three forms but none of the score-matching results. Nothing of the variational bound (Layer 4) has begun.

### Named results

- **Tweedie's formula** — when an integrable signal X is observed as Y = cX + sZ, with c ≠ 0 and Z independent standard Gaussian noise, the posterior mean is E[X | Y] = c⁻¹(Y + s² ∇ log p(Y)), where p is the density of Y ([`tweedie`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/Tweedie.html#TauCeti.Probability.tweedie)). The [noise form](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/Tweedie.html#TauCeti.Probability.tweedie_noise), E[Z | Y] = −s ∇ log p(Y), needs no moment assumption on the signal.
- **Second-order Tweedie formula** — under the same hypotheses, the conditional covariance of X given Y is (s²/c²)(I + s² D∇ log p(Y)) almost surely ([`tweedie_covariance`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/Tweedie.html#TauCeti.Probability.tweedie_covariance)).
- **The DDPM posterior** — given the initial state x₀ and the state xₜ, the forward chain's state xₜ₋₁ is an explicit isotropic Gaussian, whose mean can be rewritten in noise-prediction form ([`ddpm_posterior`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/Posterior.html#TauCeti.Probability.ddpm_posterior), [`postMean_eq_noise`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/Posterior.html#TauCeti.Probability.postMean_eq_noise)).
- **Convergence of the forward marginals** — if the initial law has second moment at most M, the time-t marginal is within (ᾱₜM − dᾱₜ − d log(1 − ᾱₜ))/2 of the standard Gaussian in divergence. This bound tends to zero with ᾱₜ ([`klDiv_forwardMarginal_le`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/MarginalDivergence.html#TauCeti.Probability.klDiv_forwardMarginal_le)).
- **Divergence between isotropic Gaussians** — klDiv N(a, u) N(b, v) = d/2 · (u/v − 1 − log(u/v)) + ‖a − b‖²/(2v) for u, v > 0. It is infinite against a point mass in positive dimension ([`klDiv_multivariateGaussian_smul_one`](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/Gaussian.html#TauCeti.klDiv_multivariateGaussian_smul_one)).

### Notable definitions and infrastructure

- **The smoothed density and its score.** [`smoothedDensity`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/SmoothedDensity.html#TauCeti.Probability.smoothedDensity) is the density of Y for any finite law of X. It is shown to be positive and smooth, with every derivative taken under the integral sign through the heat-kernel bounds. [`noisyScore`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/SmoothedDensity.html#TauCeti.Probability.noisyScore) is its score ∇ log p, the object that score matching will estimate.
- **The Gaussian posterior.** [`gaussianPosterior`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/Tweedie.html#TauCeti.Probability.gaussianPosterior) reweights the prior by the Gaussian likelihood. It is identified as [the conditional law of X given Y](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/Tweedie.html#TauCeti.Probability.condDistrib_ae_eq_gaussianPosterior), so conditional expectations given Y become explicit posterior integrals.
- **The forward path law.** [`forwardPath`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/ForwardChain.html#TauCeti.Probability.forwardPath) builds the chain on paths through Ionescu-Tulcea partial trajectories. Its marginals and the joint law of the states at times 0 and t are computed in closed form ([`forwardPath_map_eval`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/ForwardChain.html#TauCeti.Probability.forwardPath_map_eval)), as Layer 4 will need.

### Roadmap coverage

Layers 1 and 2 are done. Layer 1 has the isotropic Gaussian divergence and the [Bayes update](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Conditional/BayesUpdate.html#TauCeti.Probability.compProd_gaussianKernel_eq_swap). Layer 2 has the noising kernels and their composition law, the path law and its marginals, the divergence bound, and the DDPM posterior. Layer 3 is partial. The smoothed density (3.1) and Tweedie's formula in noise, first-order and second-order forms (3.2) are proved, though the traced corollary with the Laplacian is not among the landed declarations. Score matching (3.3) is untouched. Layer 4 is untouched: there is no reverse model, path divergence, surrogate or Gaussian closed form yet.

## The frontier

- **Score matching (3.3)** — the score is square-integrable with ∫‖∇ log p(Y)‖² ≤ d/s². The denoising objective equals the explicit one plus a nonnegative constant. Both it and noise prediction are minimised exactly by the score. All of this follows from the noise form of Tweedie's formula, which is now available.
- **The traced second-order formula** — E[‖X − E[X | Y]‖² | Y] = (s²/c²)(d + s² Δ log p(Y)). It is a short corollary of the covariance formula, but it is not yet in the declarations.
- **Reverse Markov property and variational bound (4.1)** — this needs the reverse model path law, the time reversal of paths and reverse kernels for the forward chain. Then come the chain rule for the path divergence and the data-processing bound.
- **Posterior-conditioned surrogate (4.2)** — the surrogate identity and the finite bound on the conditional mutual information. This depends on 4.1 and on the DDPM posterior, which is done.
- **Gaussian closed form (4.3)** — the weighted noise-prediction loss and its minimiser −√(1 − ᾱₜ) times the score. This waits on 4.2 and on score matching.
