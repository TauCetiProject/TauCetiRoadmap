<!--tauceti-status:v1 {"roadmap":"DiffusionReverseStepKLBound","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1 log-Sobolev for unbounded positive densities and 1.3 tilted-Gaussian bound; 1.2 is done","state":"partial"},{"id":"Layer 2","remaining":"scoreNoise and the one-step bound klDiv_reverseStep_le; only scoreLip is defined","state":"partial"}],"readme_sha":"d1f09854d4f8535aa9a7a8fc65e9716fe44610edd3b79bb47b68595c104d17f9","roadmap":"DiffusionReverseStepKLBound","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: DiffusionReverseStepKLBound

This file documents the status of the DiffusionReverseStepKLBound roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One of the three Gaussian facts in Layer 1 is proved: the change-of-centre identity (1.2). The other two are not, and they are the logarithmic Sobolev inequality for unbounded densities (1.1) and the tilted-Gaussian bound (1.3). In Layer 2 only the score Lipschitz constant `scoreLip` is defined. The one-step Kullback–Leibler bound, which is the summit, has not begun.

### Named results

- **Moving the centre of a Gaussian reference** — for a probability measure ν on Euclidean space with a first moment and mean b, the divergence of ν from N(a, σ²) is its divergence from N(b, σ²) plus ‖a − b‖²/(2σ²). The singular case, where both sides are infinite, is included. This is roadmap item 1.2, and it is the "centre" step (d) in the one-step bound. ([`klDiv_multivariateGaussian_eq_add`](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/Gaussian.html#TauCeti.klDiv_multivariateGaussian_eq_add))
- **The Gaussian log-likelihood ratio** — the log-likelihood ratio of N(b, v) against N(a, v) is almost everywhere x ↦ (‖x − a‖² − ‖x − b‖²)/(2v). This affine formula drives the change-of-centre identity. ([`llr_multivariateGaussian_ae_eq`](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/Gaussian.html#TauCeti.llr_multivariateGaussian_ae_eq))
- **Mutual absolute continuity of nondegenerate Gaussians** — any two nondegenerate multivariate Gaussian laws are absolutely continuous with respect to each other. Lebesgue measure is absolutely continuous with respect to each of them, since their densities are everywhere positive. ([`multivariateGaussian_absolutelyContinuous_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Density.html#TauCeti.Probability.multivariateGaussian_absolutelyContinuous_multivariateGaussian), [`multivariateGaussian_absolutelyContinuous'`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Density.html#TauCeti.Probability.multivariateGaussian_absolutelyContinuous'))

### Notable definitions and infrastructure

- **The score Lipschitz constant** — [`scoreLip`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/ScoreLip.html#TauCeti.Probability.scoreLip) is the constant L that sets the size of the discretization term d β_t² L_{t−1}²/(2α_t²). It is proved nonnegative, and for a ≤ 1 it [agrees with the score-based diffusion constant](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/ScoreLip.html#TauCeti.Probability.scoreLip_eq_max_sqrt) at signal scale √a and noise scale √(1 − a). This makes the main theorem's statement writable. It does not prove that the score actually has this Lipschitz constant, which ScoreBasedDiffusion 2.2 owns.

### Roadmap coverage

Layer 1 is partial: 1.2 is done, while 1.1 and 1.3 are untouched. Layer 2 is partial only in a narrow sense. The definition `scoreLip` has landed, but the companion definition `scoreNoise` (the ideal noise predictor) and the theorem `klDiv_reverseStep_le` have not.

## The frontier

- **The logarithmic Sobolev inequality for unbounded densities (1.1)** — this is a divergence-form inequality for every positive, continuously differentiable probability density, bounded or not. The proof truncates and cuts off √h and then passes to the limit with Fatou's lemma and dominated convergence. It needs `LogSobolevInequality` and `relativeFisherInformation` from the LogConcaveFunctionalInequalities roadmap.
- **The tilted-Gaussian bound (1.3)** — this bounds the divergence of a Gaussian tilted by a function with L-Lipschitz gradient from the Gaussian with the same mean. It depends on 1.1 and on the now-available 1.2. It also needs the Bakry–Émery inequality (LogConcaveFunctionalInequalities 2.3) and the identification of the quadratic Gibbs law with N(c, σ²).
- **The ideal noise predictor `scoreNoise`** — this is the remaining definition of 2.1, the minimizer of DenoisingDiffusion's noise-prediction loss written through `noisyScore`.
- **The one-step bound (2.1)** — this is the summit. Beyond 1.2 and 1.3, its route relies on three suppliers. ScoreBasedDiffusion's Bayes formula, the backward-kernel mean and the score Lipschitz bound are README statements there with no Lean declaration. The route also needs DenoisingDiffusion's kernels and smoothed density, and the chain rule `TauCeti.klDiv_compProd_right`.
