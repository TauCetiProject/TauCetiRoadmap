<!--tauceti-status:v1 {"roadmap":"PointProcessLikelihood","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"absolute continuity (1.2), Hellinger affinity (1.3), KL divergence (1.4), CLT for Poisson integrals (1.5), Poisson dichotomy (1.7)","state":"partial"},{"id":"Layer 2","remaining":"Poisson experiments and Fisher information (2.1), then Kutoyants' LAN theorem and the MLE theorem","state":"untouched"},{"id":"Layer 3","remaining":"the temporal carrier and internal history (3.1), then uniqueness of compensators and intensities","state":"untouched"},{"id":"Layer 4","remaining":"Jacod's likelihood and its supermartingale property; needs Layer 3","state":"untouched"},{"id":"Layer 5","remaining":"the Hawkes likelihood; needs Layer 4","state":"untouched"}],"readme_sha":"1a8dce321a94558188ad1d7bcb4a00f53ed033fd84aecc978dbbd9e59ba1ad33","roadmap":"PointProcessLikelihood","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: PointProcessLikelihood

This file documents the status of the PointProcessLikelihood roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Poisson likelihood ratio on a window (1.1), the entry point of Layer 1, is proved. The rest of Layer 1 (absolute continuity, the Hellinger affinity, the Kullback–Leibler divergence, the central limit theorem and the Poisson dichotomy) is open, and nothing has landed for the asymptotic, temporal, Girsanov–Jacod or Hawkes layers.

### Named results

- **The Poisson likelihood ratio** — on a window where the reference measure μ has no atoms, for intensities ρ₀, ρ₁ with finite integrals over the window and ρ₀ > 0 there, the Poisson law with intensity ρ₁ · μ has density `exp(∫_W (ρ₀ − ρ₁) dμ) · ∏_{u ∈ x} ρ₁(u)/ρ₀(u)` against the one with intensity ρ₀ · μ ([`poissonConfigLaw_withDensity_eq_withDensity_poissonLikelihoodRatio`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Likelihood/PoissonRatio.html#TauCeti.poissonConfigLaw_withDensity_eq_withDensity_poissonLikelihoodRatio)).
- **Poisson densities** — for μ atomless on a window of finite μ-mass, the Poisson law with intensity ρ · μ has density `e^{μ(W) − ∫_W ρ dμ} ∏_{u ∈ x} ρ(u)` against the one with intensity μ. This is the FiniteGibbsPointProcesses result that the ratio is derived from ([`poissonConfigLaw_withDensity_eq`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/Poisson/Density.html#TauCeti.poissonConfigLaw_withDensity_eq)).

### Notable definitions and infrastructure

- **The likelihood ratio** [`poissonLikelihoodRatio`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Likelihood/PoissonRatio.html#TauCeti.poissonLikelihoodRatio), with its value on the empty configuration, how it changes when a point is added, and its measurability. The Kullback–Leibler computation of 1.4 starts from its logarithm.
- **The Poisson density** [`poissonConfigDensity`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/Poisson/Density.html#TauCeti.poissonConfigDensity), the object in terms of which the Hellinger affinity of 1.3 and the sanity check of 2.1 are stated.
- **Measurable products over configurations** ([`measurable_prod_config`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/Poisson/ConfigLaw.html#TauCeti.measurable_prod_config)): for a measurable diagonal, `x ↦ ∏_{u ∈ x} g(u)` is measurable. Every product-form density on configurations needs this.

### Roadmap coverage

Layer 1 is partial: 1.1 is done, while 1.2 (absolute continuity on a window), 1.3 (Hellinger affinity), 1.4 (Kullback–Leibler divergence), 1.5 (the CLT for Poisson integrals) and 1.7 (the Poisson dichotomy) have not landed. Layers 2–5 (LAN and the maximum-likelihood estimator, compensators and intensities, the counting-process likelihood with Girsanov and Jacod, and the Hawkes likelihood) are untouched. No module of the temporal carrier, the likelihood process or the Poisson experiments has appeared under the suggested home.

## The frontier

- **Absolute continuity on a window (1.2)** — the criterion that one Poisson law on a window is absolutely continuous with respect to another iff the restricted intensities are. It needs only the Poisson sums of FiniteGibbsPointProcesses 1.2, not the density.
- **The Hellinger affinity (1.3)** — `∫ √(f₀ f₁) dπ = exp(−½ ∫_W (√ρ₁ − √ρ₀)² dμ)` for the Poisson densities, now that `poissonConfigDensity` exists; it is a Poisson-sum computation over tuples.
- **The Kullback–Leibler divergence (1.4)** — integrate the logarithm of the new likelihood ratio under P₁. The remaining ingredient is the first-moment identity `E₁ ∑_{u ∈ X} g(u) = ∫_W g ρ₁ dμ`, together with the edge case ∫_W ρ₀ dμ = ∞.
- **Poisson experiments and their information (2.1)** — the definitions `poissonExperiment`, `poissonLogLikelihood`, `psiDot` and `poissonFisherInformation`, and the check that the density is the exponential of the log-likelihood. Kutoyants' LAN theorem (2.2) and the rest of Layer 2 depend on these, and on the CLT of 1.5.
- **The Poisson dichotomy (1.7)** — this depends on Kakutani's dichotomy for infinite products from BayesianInverseProblemsAndGaussianPriors 1.2 and on independence of restrictions from SpatialPointProcessFoundations. Whether those suppliers are ready is not established here.
