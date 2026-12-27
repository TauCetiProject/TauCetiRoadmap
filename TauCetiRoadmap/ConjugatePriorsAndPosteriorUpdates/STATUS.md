<!--tauceti-status:v1 {"roadmap":"ConjugatePriorsAndPosteriorUpdates","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Dirichlet–multinomial posterior statement (1.2; tilting identity done) and the normal–gamma law and update (1.5)","state":"partial"},{"id":"Layer 2","remaining":"properness 2.2, the prior mean 2.4, conjugate updating 2.5 and the Diaconis–Ylvisaker characterisation 2.6; 2.1 and 2.3 are done","state":"partial"}],"readme_sha":"89ccfb686310f1224a48256d1ab64da96dcad18b1e1ab21e7b280ded7bb28fde","roadmap":"ConjugatePriorsAndPosteriorUpdates","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: ConjugatePriorsAndPosteriorUpdates

This file documents the status of the ConjugatePriorsAndPosteriorUpdates roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has three of its five classical conjugate updates proved as exact identities for Mathlib's posterior kernel: Beta–binomial, Gamma–Poisson and normal–normal. Dirichlet–multinomial has its key reweighting identity, and normal–gamma has not begun. Layer 2 has started: the conjugate family is defined and the sign theorem for `n₀` is proved. Properness, the prior mean, conjugate updating and the Diaconis–Ylvisaker characterisation have not been proved.

### Named results

- **Beta–binomial conjugacy**: [`posterior_binomial_betaMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/BetaBinomial/Posterior.html#TauCeti.Probability.posterior_binomial_betaMeasure). Under a `Beta(a, b)` prior with `a, b > 0`, the posterior after `k ≤ n` successes in `n` trials is `Beta(a + k, b + n − k)`, at every such `k`.
- **The Gamma–Poisson update and its predictive law**: [`posterior_poisson_gammaMeasure`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Conjugate/GammaPoisson.html#TauCeti.posterior_poisson_gammaMeasure). After `n` independent Poisson counts the posterior of `Gamma(α, β)` is `Gamma(α + ∑ kᵢ, β + n)`. A further count is then [negative binomial](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Conjugate/GammaPoisson.html#TauCeti.bind_posterior_poisson_gammaMeasure) with success probability `(β + n)/(β + n + 1)`.
- **The normal–normal update with known variance**: [`posterior_gaussianReal_gaussianReal`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Conjugate/NormalNormal.html#TauCeti.posterior_gaussianReal_gaussianReal). With a prior `N(m, v)` and `n` observations of variance `s ≠ 0`, the posterior is `N(m + v/(nv + s) · ∑ (xᵢ − m), vs/(nv + s))` for almost every observation under the marginal law.
- **The sign of `n₀`**: [`pos_of_conjugatePriorMeasure_lt_top`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Conjugate/ExponentialFamily.html#TauCeti.pos_of_conjugatePriorMeasure_lt_top). When the natural parameter space is the whole space of positive dimension, a conjugate measure of finite mass has `n₀ > 0`. This is the `Θ = ℝ^d` case of Diaconis–Ylvisaker's Theorem 1. It rests on the general fact that [the exponential of a convex function is never integrable](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Integral.html#ConvexOn.lintegral_exp_eq_top) against an additive Haar measure in positive dimension.

### Notable definitions and infrastructure

- **The conjugate family**: [`conjugatePriorMeasure`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Conjugate/ExponentialFamily.html#TauCeti.conjugatePriorMeasure). This is Lebesgue measure with density `exp (n₀ ⟪x₀, θ⟫ − n₀ M(θ))` on the natural parameter space and zero off it, the family (2.3) of Diaconis and Ylvisaker. Its density and integration formulas are the common starting point for 2.2–2.6.
- **Conjugate updates from reweighting**: [`posterior_apply_eq_of_withDensity_eq_smul`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Posterior.html#ProbabilityTheory.posterior_apply_eq_of_withDensity_eq_smul) and [`ae_eq_posterior_of_mul_eq_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Posterior.html#ProbabilityTheory.ae_eq_posterior_of_mul_eq_mul). The first identifies the posterior at an atom of the data, the second almost surely from a factorisation of prior density times likelihood. Together they reduce each update to a reweighting identity. The second is the shape of argument that 1.5 and 2.5 call for.
- **Dirichlet tilting**: [`withDensity_multinomialMeasure_singleton_dirichletMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/DirichletMultinomial/Basic.html#TauCeti.Probability.withDensity_multinomialMeasure_singleton_dirichletMeasure). Weighting `Dir(a)` by the multinomial likelihood of `k` gives `Dir(a + k)`, scaled by the Dirichlet-multinomial mass of `k`.

### Roadmap coverage

Layer 1 is partial. 1.1, 1.3 (with its predictive law) and 1.4 are done. For 1.2 the tilting identity is proved, but the tree has no posterior statement `posterior_multinomial_dirichletMeasure`. For 1.5 the tree has neither a normal–gamma law nor its posterior. Layer 2 is partial. 2.1 (the conjugate family) and 2.3 (the sign of `n₀`) are done. 2.2 (`conjugatePriorMeasure_lt_top_iff`), 2.4 (the prior mean), 2.5 (conjugate updating) and 2.6 (the characterisation) have no corresponding declarations in the tree. The exponential-family prerequisites they need are present, including the gradient and analyticity of the log partition function and the analytic inverse of the mean map.

## The frontier

- **Proper conjugate priors (2.2)**: what remains is to show that the conjugate measure is finite exactly when `x₀` lies in the interior of the convex hull of the support. For the forward direction, the tree already has a [coercivity bound for the shifted partition function](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/MaximumLikelihood.html#MeasureTheory.Measure.exists_mul_exp_mul_norm_le_lintegral_exp_inner_sub) at interior points, from the maximum-likelihood work. It looks like the exponential estimate the README's route needs. The converse direction is the half-cylinder argument through Hahn–Banach separation.
- **Dirichlet–multinomial posterior (1.2)**: what remains is `(κ†π) k = Dir(a + k)` for `∑ kᵢ = n`. This should follow from the tilting identity and the atom-wise update lemma, since the Dirichlet-multinomial marginal charges every such `k`.
- **Normal–gamma update (1.5)**: everything remains. That means the law on (precision, mean), its density on `(0, ∞) × ℝ`, and the almost-sure posterior with the updated hyperparameters.
- **Prior mean and conjugate updating (2.4–2.5)**: what remains is to prove that the prior mean of the mean parameter is `x₀`, and that the posterior is conjugate with the averaged hyperparameter. Both depend on the bound from 2.2.
- **The Diaconis–Ylvisaker characterisation (2.6)**: nothing has begun. The README route goes through analytic continuation to a tube and a distributional first-order equation, and it is the hardest target here.
