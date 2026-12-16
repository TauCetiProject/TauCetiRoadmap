<!--tauceti-status:v1 {"roadmap":"DiffusionReverseStepKLBound","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3, the tilted-Gaussian bound klDiv_tilted_multivariateGaussian_le; 1.1 and 1.2 are done","state":"partial"},{"id":"Layer 2","remaining":"scoreNoise and the one-step bound klDiv_reverseStep_le; only scoreLip is defined, and the model kernel epsModelKernel is not in the tree","state":"partial"}],"readme_sha":"d1f09854d4f8535aa9a7a8fc65e9716fe44610edd3b79bb47b68595c104d17f9","roadmap":"DiffusionReverseStepKLBound","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: DiffusionReverseStepKLBound

This file documents the status of the DiffusionReverseStepKLBound roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the three Gaussian facts in Layer 1 are proved: the logarithmic Sobolev inequality for unbounded densities (1.1) and the change of centre (1.2). The tilted-Gaussian bound (1.3) is not. In Layer 2 only the constant `scoreLip` exists. The one-step Kullback–Leibler bound, which is the summit, has not begun.

### Named results

- **The logarithmic Sobolev inequality in divergence form** — if μ satisfies a logarithmic Sobolev inequality with constant C, then for every positive continuously differentiable probability density h, bounded or not, the divergence of h μ from μ is at most C/2 times the relative Fisher information of h. This is roadmap item 1.1. ([`klDiv_withDensity_le_relativeFisherInformation`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/RelativeEntropy.html#MeasureTheory.Measure.LogSobolevInequality.klDiv_withDensity_le_relativeFisherInformation))
- **Moving the centre of a Gaussian reference** — for a law ν with a first moment and mean b, the divergence of ν from N(a, σ²) equals its divergence from N(b, σ²) plus ‖a − b‖²/(2σ²). The singular case is included. This is roadmap item 1.2. ([`klDiv_multivariateGaussian_eq_add`](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/Gaussian.html#TauCeti.klDiv_multivariateGaussian_eq_add))
- **The Gaussian log-likelihood ratio** — the log-likelihood ratio of N(b, v) against N(a, v) is almost everywhere the affine function x ↦ (‖x − a‖² − ‖x − b‖²)/(2v). This formula drives 1.2. ([`llr_multivariateGaussian_ae_eq`](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/Gaussian.html#TauCeti.llr_multivariateGaussian_ae_eq))

### Notable definitions and infrastructure

- **Relative Fisher information** — [`relativeFisherInformation`](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/Relative.html#MeasureTheory.Measure.relativeFisherInformation) is ∫⁻ ‖∇h‖²/h dμ, valued in [0, ∞]. Its [score form](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/Relative.html#MeasureTheory.Measure.relativeFisherInformation_eq_lintegral_gradient_log) is the second moment of ∇ log h under h μ. This is the expression that step (e) of the one-step bound evaluates, with ∇ log h = ∇f − ∇f(b).
- **The score Lipschitz constant** — [`scoreLip`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/ScoreLip.html#TauCeti.Probability.scoreLip) sets the size of the discretization term. For a ≤ 1 it [agrees with the score-based diffusion constant](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/ScoreLip.html#TauCeti.Probability.scoreLip_eq_max_sqrt) at scales √a and √(1 − a).
- **Supplier results now in the tree** — the README describes three ScoreBasedDiffusion inputs as having no Lean declaration, and all three now exist. The first is [Bayes' formula for the backward kernel](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/TwoTimeLaw.html#TauCeti.Probability.backwardKernel_apply). The second is its [mean](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/TwoTimeLaw.html#TauCeti.Probability.integral_id_backwardKernel). The third is the [Lipschitz bound of the score](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser.html#TauCeti.Probability.lipschitzWith_noisyScore_of_ae_norm_le) for data in a ball, with the constant that `scoreLip` names.

### Roadmap coverage

Layer 1 is partial. Items 1.1 and 1.2 are done, and 1.3 is untouched: a search of the tree finds no `klDiv_tilted_multivariateGaussian_le` or equivalent. Layer 2 is partial only in a narrow sense. `scoreLip` is defined, but neither `scoreNoise` nor `klDiv_reverseStep_le` is in the tree.

## The frontier

- **The tilted-Gaussian bound (1.3)** — this bounds the divergence of a Gaussian tilted by a function with L-Lipschitz gradient from the Gaussian with the tilted law's mean, by σ²L²/2 times the tilted law's variance. Its inputs 1.1 and 1.2 are now available. So are the [identification of a nondegenerate Gaussian as a Gibbs measure](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Density.html#TauCeti.Probability.multivariateGaussian_eq_tilted) and a [logarithmic Sobolev inequality for a Gaussian with covariance S](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/Gaussian/LogSobolev/Multivariate.html#TauCeti.Probability.logSobolevInequality_multivariateGaussian). The second may replace the README's route through Bakry–Émery, which was not found in the tree.
- **The ideal noise predictor `scoreNoise`** — this definition remains: −√(1 − ᾱ_t) times the score of q_t. DenoisingDiffusion's [noise-prediction minimizer](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/ScoreMatching.html#TauCeti.Probability.noisePrediction_minimizer) is the matching theorem there.
- **The model kernel `epsModelKernel`** — the main theorem's second argument needs this kernel. It is owned by DenoisingDiffusion 4.3 and copied into `Suggested.lean`, but a search finds no declaration of it in the tree.
- **The one-step bound (2.1)** — this is the summit. It needs 1.3, `scoreNoise` and the model kernel. The Bayes, mean and score-Lipschitz suppliers it uses are in place, and so are the chain rule [`klDiv_compProd_right`](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/ChainRule.html#TauCeti.klDiv_compProd_right) and the forward chain's `alphaBar` and `forwardMarginal`.
