<!--tauceti-status:v1 {"roadmap":"DiffusionReverseStepKLBound","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the one-step bound klDiv_reverseStep_le: route steps (b) disintegration, (d) change of centre and (e) the tilted bound applied to log p_{t-1}","state":"partial"}],"readme_sha":"d1f09854d4f8535aa9a7a8fc65e9716fe44610edd3b79bb47b68595c104d17f9","roadmap":"DiffusionReverseStepKLBound","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: DiffusionReverseStepKLBound

This file documents the status of the DiffusionReverseStepKLBound roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: all three Gaussian facts are proved, namely the logarithmic Sobolev inequality for unbounded densities, the change of centre and the tilted-Gaussian bound. In Layer 2 both definitions exist, and so do most steps of the route to the one-step bound. The one-step bound itself, which is the summit, is not in the tree.

### Named results

- **The tilted-Gaussian bound** — a Gaussian N(a, v I) tilted by a differentiable function with L-Lipschitz gradient is within vL²/2 times the tilted law's variance, in divergence, of the Gaussian centred at the tilted law's mean. No convexity is assumed. This is roadmap item 1.3. ([`klDiv_tilted_multivariateGaussian_le`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/Gaussian/LogSobolev/Tilted.html#TauCeti.Probability.klDiv_tilted_multivariateGaussian_le))
- **The logarithmic Sobolev inequality in divergence form** — under a logarithmic Sobolev inequality with constant C, the divergence of h μ from μ is at most C/2 times the relative Fisher information. This holds for every positive continuously differentiable probability density h, bounded or not. This is roadmap item 1.1. ([`klDiv_withDensity_le_relativeFisherInformation`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/RelativeEntropy.html#MeasureTheory.Measure.LogSobolevInequality.klDiv_withDensity_le_relativeFisherInformation))
- **Moving the centre of a Gaussian reference** — for a law with a first moment, moving the centre of N(·, σ²) from the law's mean to a point at distance r adds exactly r²/(2σ²) to the divergence. This is roadmap item 1.2. ([`klDiv_multivariateGaussian_eq_add`](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/Gaussian.html#TauCeti.klDiv_multivariateGaussian_eq_add))
- **The exact reverse step is a tilted Gaussian** — for t ≥ 2, the backward kernel at x is N(x/√α_t, (β_t/α_t) I) tilted by the log-density of the marginal at time t − 1. This is the engine of the one-step bound. ([`backwardKernel_alphaBar_eq_tilted`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/ReverseStep.html#TauCeti.Probability.backwardKernel_alphaBar_eq_tilted))
- **The mean of the exact reverse step** — the backward kernel's mean is (1/√α_t)(x − (β_t/√(1 − ᾱ_t)) ε*_t(x)), with ε*_t the ideal noise predictor. This is the identity that turns the change of centre into the training-error term. ([`integral_id_backwardKernel_alphaBar`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/ReverseStep.html#TauCeti.Probability.integral_id_backwardKernel_alphaBar))

### Notable definitions and infrastructure

- **The ideal noise predictor** — [`scoreNoise`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/ReverseStep.html#TauCeti.Probability.scoreNoise) is −√(1 − ᾱ_t) times the score of q_t. It is the reference against which the training error of the main theorem is measured. Alongside it, [`scoreLip`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/ScoreLip.html#TauCeti.Probability.scoreLip) sets the size of the discretization term.
- **The isotropic Gaussian logarithmic Sobolev inequality** — [N(m, v I) satisfies it with constant v](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/Gaussian/LogSobolev/Multivariate.html#TauCeti.Probability.logSobolevInequality_multivariateGaussian_smul_one). With the fact that [tilting by a linear function moves the centre](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Isotropic.html#TauCeti.Probability.multivariateGaussian_smul_one_tilted_add_inner), it replaces the README's route to 1.3 through Bakry–Émery.
- **The model kernel** — DenoisingDiffusion's [`epsModelKernel`](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/GaussianModel.html#TauCeti.Probability.epsModelKernel) is in the tree, with its [pointwise Gaussian form](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/GaussianModel.html#TauCeti.Probability.epsModelKernel_apply), which is the model half of route step (c).

### Roadmap coverage

Layer 1 is done: items 1.1, 1.2 and 1.3 are all proved. Layer 2 is partial. Both of its definitions are present. Of the route to 2.1, these steps are proved:

- (a), the pair law as the marginal followed by the [backward kernel](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/ReverseStep.html#TauCeti.Probability.forwardMarginal_compProd_backwardKernel_eq_map_swap);
- (c), both kernels identified;
- (f), the mean;
- (g), the [averaged second moment dβ_t/α_t](https://taucetiproject.org/docs/TauCeti/Probability/DenoisingDiffusion/ReverseStep.html#TauCeti.Probability.lintegral_lintegral_enorm_sub_smul_sq_backwardKernel_alphaBar).

Steps (b), (d) and (e) are not, and the theorem `klDiv_reverseStep_le` is not in the tree.

## The frontier

- **The one-step bound (2.1)** — `klDiv_reverseStep_le` remains to be assembled. The steps still to do are (b), disintegrating the divergence with [`klDiv_compProd_right`](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/ChainRule.html#TauCeti.klDiv_compProd_right); (d), the change of centre at each x; and (e), applying the tilted-Gaussian bound with f = log p_{t−1}. The proved steps (a), (c), (f) and (g) then combine to give the stated right side.
- **The hypotheses of step (e)** — the tilted-Gaussian bound needs f = log p_{t−1} differentiable with an L_{t−1}-Lipschitz gradient, and p_{t−1} integrable under N(x/√α_t, v). The score's [Lipschitz bound for data in a ball](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser.html#TauCeti.Probability.lipschitzWith_noisyScore_of_ae_norm_le) supplies the gradient bound. It is unclear from the index whether the boundedness of the smoothed density, which gives the integrability, is stated anywhere.
