# Progress log: PointProcessLikelihood

An append-only record of what landed on the PointProcessLikelihood roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"4bffb1aaa612c0eee5483ed5bac3849ef05d15e2","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#14334"],"roadmap":"PointProcessLikelihood","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
## PointProcessLikelihood: 2026-12-09 to 2026-12-09 (`4bffb1a` to `03c4c88`)

The first headline of the roadmap is in: the [Poisson likelihood ratio](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Likelihood/PoissonRatio.html#TauCeti.poissonConfigLaw_withDensity_eq_withDensity_poissonLikelihoodRatio), which says that on a window where the reference measure has no atoms, the Poisson law with intensity ρ₁ · μ has density `exp(∫_W (ρ₀ − ρ₁) dμ) · ∏_{u ∈ x} ρ₁(u)/ρ₀(u)` against the one with intensity ρ₀ · μ, provided both intensities have finite integral over the window and ρ₀ is positive there (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/14334). It follows the route the roadmap sets out: the same change brought in the supplier result it relies on, the [Poisson density](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/Poisson/Density.html#TauCeti.poissonConfigLaw_withDensity_eq) of a law with intensity ρ · μ against the one with intensity μ, for a window of finite μ-mass. The ratio itself is [`poissonLikelihoodRatio`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Likelihood/PoissonRatio.html#TauCeti.poissonLikelihoodRatio), with its value on the empty configuration, how it changes when a point is added, and its measurability.

The rest of the change is supporting material: measurability of products over the points of a configuration, the fact that a Poisson law on a window sees its intensity only through its restriction to the window, and two identities for the negative exponential in ℝ≥0∞. Nothing else in Layer 1 has landed, including the Hellinger affinity, the Kullback–Leibler divergence and the Poisson dichotomy, and Layers 2–5 have not started.
