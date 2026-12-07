<!--tauceti-status:v1 {"roadmap":"MonteCarloMultilevelAndSDESchemes","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"sample variance, its unbiasedness and strong consistency, studentized CLT and interval coverage","state":"untouched"},{"id":"Layer 2","remaining":"multilevel estimator and MSE identity (2.1), optimal allocation (2.2), estimator form of 2.3, Lipschitz functionals (2.4)","state":"partial"},{"id":"Layer 3","remaining":"multiple Itô integrals, coefficient functions, hierarchical sets and the Itô–Taylor expansion","state":"untouched"},{"id":"Layer 4","remaining":"Milstein scheme, its O(h³) local error, strong order one, Clark–Cameron example","state":"untouched"},{"id":"Layer 5","remaining":"θ-method amplification factor, second moments and mean-square stability regions","state":"untouched"}],"readme_sha":"ba15a80eb1ef36e98a7048d2856c9af5e267a4266ff09473b759698909557ca2","roadmap":"MonteCarloMultilevelAndSDESchemes","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: MonteCarloMultilevelAndSDESchemes

This file documents the status of the MonteCarloMultilevelAndSDESchemes roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One target of the roadmap is proved: Giles's complexity theorem (§2.3), in its deterministic form. Layer 2 is therefore partial. Crude Monte Carlo (Layer 1), the Itô–Taylor calculus (Layer 3), the Milstein scheme (Layer 4) and the θ-method (Layer 5) have not begun.

### Named results

- **Giles's multilevel complexity theorem** — if the bias, the level variances and the level costs are bounded by multiples of 2^(−αl), 2^(−βl) and 2^(γl), then for small ε some finest level and integer sample sizes N l ≥ 1 bring bias² + Σ V l / N l below ε², at cost of order ε⁻² when γ < β, ε⁻²(log ε)² when β = γ, and ε^(−2−(γ−β)/α) when β < γ. This is the level-ratio-2 form of [G, Theorem 2.1] with constants of any sign ([`exists_multilevel_sampleBudget`](https://taucetiproject.org/docs/TauCeti/Probability/MonteCarlo/MultilevelBudget.html#TauCeti.exists_multilevel_sampleBudget), TauCeti#52260).
- **The three cost regimes, separately** — each regime is its own theorem with explicit hypotheses. For example, [the balanced case β = γ](https://taucetiproject.org/docs/TauCeti/Probability/MonteCarlo/MultilevelBudget.html#TauCeti.exists_multilevel_sampleBudget_of_eq) needs 0 < β ≤ 2α and holds for ε ∈ (0, e⁻¹]. The other two, [β < γ](https://taucetiproject.org/docs/TauCeti/Probability/MonteCarlo/MultilevelBudget.html#TauCeti.exists_multilevel_sampleBudget_of_gt) and [γ < β](https://taucetiproject.org/docs/TauCeti/Probability/MonteCarlo/MultilevelBudget.html#TauCeti.exists_multilevel_sampleBudget_of_lt), hold for ε ∈ (0, 1].

### Notable definitions and infrastructure

- **Bias cutoff with sample allocation** — this lemma fixes the finest level L = ⌈log(2K/ε)/(α log 2)⌉₊ from the bias bound. It then gives sample sizes whose mean square error is below ε², with an explicit cost bound in terms of two geometric sums ([`exists_multilevel_sampleSizes_of_bias`](https://taucetiproject.org/docs/TauCeti/Probability/MonteCarlo/MultilevelBudget.html#TauCeti.exists_multilevel_sampleSizes_of_bias)). The three regimes follow from this lemma by estimating the sums. It should also serve §2.4, which reduces to §2.3 once α = ½ and β = γ = 1.

### Roadmap coverage

Layer 2 is partial. The deterministic form of §2.3 is proved. Still missing are the multilevel estimator and its mean and mean-square-error identity (§2.1), the optimal allocation lower bound (§2.2), the estimator form of the complexity theorem (§2.3), and the Lipschitz-functional parameters with the ε⁻²(log ε)² cost (§2.4). Layers 1, 3, 4 and 5 are untouched. None of their definitions appear in the published documentation: the sample variance, multiple Itô integrals, coefficient functions, the Milstein scheme and the θ-amplification factor.

## The frontier

- **The multilevel estimator (§2.1)** — define the estimator as a sum of level sample means. Then prove that it has mean m L and mean square error (m L − z)² + Σ V l / N l. This needs only telescoping and the variance of independent sums, and it is the missing link between the proved budget and actual random samples.
- **The estimator form of the complexity theorem (§2.3)** — once §2.1 is in place, combine it with the deterministic form. This should be a short corollary.
- **The optimal allocation (§2.2)** — the Cauchy–Schwarz lower bound ε⁻²(Σ √(V l C l))² on the cost, and the allocation that attains it. It is self-contained and elementary.
- **Lipschitz functionals at mean-square order one half (§2.4)** — the bias and coupled second-moment bounds, then the ε⁻²(log ε)² cost through the balanced case of the proved theorem.
- **Crude Monte Carlo (Layer 1)** — the sample variance with divisor R − 1, its unbiasedness under pairwise independence, strong consistency from the strong law, and the studentized central limit theorem and coverage. It is independent of everything else here. Layers 3–5 depend on the Itô integral and Itô formula of StochasticCalculus (Layer 5 needs only Gaussian increments for §5.2), so the θ-method's stability regions are the most accessible SDE target.
