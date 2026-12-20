<!--tauceti-status:v1 {"roadmap":"ConjugatePriorsAndPosteriorUpdates","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Dirichlet–multinomial posterior statement (1.2; tilting identity done) and the normal–gamma law and update (1.5)","state":"partial"},{"id":"Layer 2","remaining":"conjugatePriorMeasure and theorems 2.2–2.6; the exponential-family prerequisites already exist","state":"untouched"}],"readme_sha":"89ccfb686310f1224a48256d1ab64da96dcad18b1e1ab21e7b280ded7bb28fde","roadmap":"ConjugatePriorsAndPosteriorUpdates","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: ConjugatePriorsAndPosteriorUpdates

This file documents the status of the ConjugatePriorsAndPosteriorUpdates roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the five classical conjugate updates in Layer 1 are proved as exact identities for Mathlib's posterior kernel: Beta–binomial, Gamma–Poisson and normal–normal. Dirichlet–multinomial has its key reweighting identity but not yet the posterior statement. Normal–gamma and all of Layer 2, the Diaconis–Ylvisaker theory, have not begun.

### Named results

- **Beta–binomial conjugacy**: [`posterior_binomial_betaMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/BetaBinomial/Posterior.html#TauCeti.Probability.posterior_binomial_betaMeasure). Under a `Beta(a, b)` prior with `a, b > 0`, the posterior after `k ≤ n` successes in `n` trials is `Beta(a + k, b + n − k)`, at every such `k`.
- **The Gamma–Poisson update**: [`posterior_poisson_gammaMeasure`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Conjugate/GammaPoisson.html#TauCeti.posterior_poisson_gammaMeasure). After independent Poisson counts `k`, the posterior of a `Gamma(α, β)` prior is `Gamma(α + ∑ kᵢ, β + n)`, at every count vector.
- **The Gamma–Poisson predictive law**: [`bind_posterior_poisson_gammaMeasure`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Conjugate/GammaPoisson.html#TauCeti.bind_posterior_poisson_gammaMeasure). A further count drawn at a posterior rate is negative binomial with shape `α + ∑ kᵢ` and success probability `(β + n)/(β + n + 1)`.
- **The normal–normal update with known variance**: [`posterior_gaussianReal_gaussianReal`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Conjugate/NormalNormal.html#TauCeti.posterior_gaussianReal_gaussianReal). With a prior `N(m, v)` and `n` observations of variance `s ≠ 0`, the posterior is `N(m + v/(nv + s) · ∑ (xᵢ − m), vs/(nv + s))` for almost every observation under the marginal law.

### Notable definitions and infrastructure

- **Conjugate updates at an atom**: [`posterior_apply_eq_of_withDensity_eq_smul`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Posterior.html#ProbabilityTheory.posterior_apply_eq_of_withDensity_eq_smul). If the prior weighted by the likelihood of an observation is a nonzero multiple of a probability measure, that measure is the posterior. On discrete data this reduces every update to a reweighting identity, and the Dirichlet–multinomial case is waiting on exactly this step.
- **Bayes' formula from densities**: [`ae_eq_posterior_of_mul_eq_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Posterior.html#ProbabilityTheory.ae_eq_posterior_of_mul_eq_mul). This is the continuous counterpart. It identifies the posterior almost surely from a factorisation of prior density times likelihood, which is the shape of argument the normal–gamma update (1.5) and the exponential-family update (2.5) call for.
- **Dirichlet tilting**: [`withDensity_multinomialMeasure_singleton_dirichletMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/DirichletMultinomial/Basic.html#TauCeti.Probability.withDensity_multinomialMeasure_singleton_dirichletMeasure). Weighting `Dir(a)` by the multinomial likelihood of `k` gives `Dir(a + k)` scaled by the Dirichlet-multinomial mass of `k`. It rests on the [mixed-power tilting identity](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Dirichlet/MixedMoments.html#TauCeti.Probability.withDensity_prod_rpow_dirichletMeasure).

### Roadmap coverage

Layer 1 is partial. 1.1 (Beta–binomial), 1.3 (Gamma–Poisson, with its predictive law) and 1.4 (normal–normal) are done. For 1.2 (Dirichlet–multinomial) the tilting identity is proved, but no `posterior_multinomial_dirichletMeasure` appears in the tree. For 1.5 (normal–gamma), no normal–gamma law or posterior appears in the tree. Layer 2 is untouched: the tree has no conjugate prior measure and no Diaconis–Ylvisaker theorem. Its prerequisites from MathematicalStatisticsFoundations are present, though. These are the [natural parameter space](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/Basic.html#TauCeti.naturalParameterSpace), the [log partition function](https://taucetiproject.org/docs/TauCeti/Statistics/ExponentialFamily/Basic.html#TauCeti.logPartition) with its gradient and analyticity, and the analytic inverse of the mean map.

## The frontier

- **Dirichlet–multinomial posterior (1.2)**: what remains is `(κ†π) k = Dir(a + k)` for `∑ kᵢ = n`. This should follow by combining the proved tilting identity with the atom-wise conjugate-update lemma, given that the Dirichlet-multinomial marginal charges every such `k`.
- **Normal–gamma update (1.5)**: everything remains. That means the normal–gamma law on (precision, mean), its density on `(0, ∞) × ℝ`, and the almost-sure posterior with the updated hyperparameters. The continuous Bayes formula above and the multivariate-t mixture for the marginal are in place.
- **The conjugate family and properness (2.1–2.3)**: what remains is defining `conjugatePriorMeasure` and proving that it is finite exactly when `x₀ ∈ 𝒳` and, when `Θ = E`, that finiteness forces `n₀ > 0`. The exponential-family definitions it needs exist.
- **Prior mean and conjugate updating (2.4–2.5)**: what remains is the prior mean of the mean parameter equalling `x₀`, and the posterior being conjugate with the averaged hyperparameter. Both depend on the bound from the properness proof in 2.2.
- **The Diaconis–Ylvisaker characterisation (2.6)**: nothing has begun. The README route goes through analytic continuation and a distributional ODE, and it is the hardest target here.
