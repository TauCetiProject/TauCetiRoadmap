<!--tauceti-status:v1 {"roadmap":"MonteCarloMultilevelAndSDESchemes","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: asymptotic normality of the studentized mean and asymptotic coverage of the studentized interval","state":"partial"},{"id":"Layer 2","remaining":"§2.4: Lipschitz-functional bias and coupled-variance bounds, and the ε⁻²(log ε)² cost at mean-square order one half","state":"partial"},{"id":"Layer 3","remaining":"multiple Itô integrals, coefficient functions, hierarchical sets and the Itô–Taylor expansion","state":"untouched"},{"id":"Layer 4","remaining":"Milstein scheme, its O(h³) local error, strong order one, Clark–Cameron example","state":"untouched"},{"id":"Layer 5","remaining":"θ-method amplification factor, second moments and mean-square stability regions","state":"untouched"}],"readme_sha":"980c7b00fc5a590168e7b64b8a92bd79ac7ec8f4c09e5d660546816d7816db46","roadmap":"MonteCarloMultilevelAndSDESchemes","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: MonteCarloMultilevelAndSDESchemes

This file documents the status of the MonteCarloMultilevelAndSDESchemes roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Multilevel Monte Carlo (Layer 2) is done apart from its application to Lipschitz functionals (§2.4). The estimator, its mean-square-error identity, the optimal-allocation bound and Giles's complexity theorem are all proved, in both its deterministic and its estimator form. Crude Monte Carlo (Layer 1) is partial: the sample variance is proved unbiased and strongly consistent, but the studentized limit theorems are missing. The SDE layers (3–5) have not begun.

### Named results

- **Giles's multilevel complexity theorem** — suppose the bias, level variances and level costs are bounded by multiples of 2^(−αl), 2^(−βl) and 2^(γl). Then for small ε, some finest level and integer sample sizes give mean square error below ε². The cost is of order ε⁻², ε⁻²(log ε)² or ε^(−2−(γ−β)/α), according as γ < β, β = γ or β < γ. This holds both as a statement about numbers ([`exists_multilevel_sampleBudget`](https://taucetiproject.org/docs/TauCeti/Probability/MonteCarlo/MultilevelBudget.html#TauCeti.exists_multilevel_sampleBudget)) and for the multilevel estimator itself ([`exists_multilevelEstimator`](https://taucetiproject.org/docs/TauCeti/Probability/MonteCarlo/Multilevel/Estimator.html#TauCeti.exists_multilevelEstimator)).
- **Mean and mean square error of the multilevel estimator** — take pairwise independent, square-integrable level corrections with mean m l − m(l − 1) and variance V l, and at least one sample per level. Then the estimator has mean m L, and its mean square error about any z is (m L − z)² + Σ V l / N l ([`multilevelEstimator_mean_and_meanSquareError`](https://taucetiproject.org/docs/TauCeti/Probability/MonteCarlo/Multilevel/Estimator.html#TauCeti.multilevelEstimator_mean_and_meanSquareError)).
- **The optimal-allocation lower bound** — any positive real allocation with Σ V l / N l ≤ ε² costs at least ε⁻²(Σ √(V l C l))² ([`multilevel_cost_ge_and_optimal`](https://taucetiproject.org/docs/TauCeti/Probability/MonteCarlo/Multilevel/Budget.html#TauCeti.multilevel_cost_ge_and_optimal)).
- **Unbiasedness of the sample variance** — with divisor R − 1 and R ≥ 2 pairwise independent samples of common mean and variance v, the expected sample variance is v ([`integral_sampleVariance`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Sample/Variance.html#TauCeti.integral_sampleVariance)).
- **Strong consistency of the sample variance** — for an i.i.d. square-integrable sequence, the sample variance converges almost surely to the variance ([`tendsto_sampleVariance_ae`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Sample/Variance.html#TauCeti.tendsto_sampleVariance_ae)). The companion strong law for the sample mean holds for random vectors in a real Banach space ([`tendsto_finiteMean_ae`](https://taucetiproject.org/docs/TauCeti/Probability/StrongLaw.html#TauCeti.tendsto_finiteMean_ae)).

### Notable definitions and infrastructure

- **The multilevel estimator** — the sum over levels l ≤ L of the sample means of the level-l corrections ([`multilevelEstimator`](https://taucetiproject.org/docs/TauCeti/Probability/MonteCarlo/Multilevel/Estimator.html#TauCeti.multilevelEstimator)). It connects the deterministic budgets to random samples.
- **The sample variance** — (R − 1)⁻¹ Σ (x i − x̄)², which is 0 for at most one sample ([`sampleVariance`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/FiniteMean.html#TauCeti.sampleVariance)). It is also reused outside the roadmap, as the between-imputation variance of multiple imputation.
- **The bias–variance decomposition** — the mean square deviation of a square-integrable variable from a constant c is its variance plus (E X − c)² ([`integral_sub_sq_eq_variance_add`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Variance.html#ProbabilityTheory.integral_sub_sq_eq_variance_add)). It is the last step of the multilevel mean-square-error identity.

### Roadmap coverage

Layer 1 is partial: §1.1 and §1.2 are proved, and §1.3 is untouched (the studentized central limit theorem and the asymptotic coverage of the studentized interval). Layer 2 is partial. §2.1, §2.2 and §2.3 are proved, but this report does not establish whether §2.2's theorem also states that the explicit allocation attains the bound. §2.4 is untouched (Lipschitz-functional bias and coupled-variance bounds, and the ε⁻²(log ε)² cost). Layers 3, 4 and 5 are untouched: multiple Itô integrals and the Itô–Taylor expansion, the Milstein scheme with the Clark–Cameron example, and the θ-method's stability regions.

## The frontier

- **Lipschitz functionals at mean-square order one half (§2.4)** — prove the bias bound K √(c hₗ) and the coupled second-moment bound by Jensen and Minkowski. Feeding α = ½ and β = γ = 1 into the balanced case of the complexity theorem then gives the ε⁻²(log ε)² cost. This would complete Layer 2.
- **The studentized mean and interval coverage (§1.3)** — combine the central limit theorem with the strong consistency just proved, using Slutsky's lemma. Use a clamped map x/√(max y (σ²/2)) to avoid Lean's division by zero, then apply the portmanteau theorem for coverage. This would complete Layer 1.
- **The θ-method (Layer 5)** — the amplification factor, second moments E uₙ² = Rⁿ x², and exact stability regions. This needs only independent Gaussian increments, except for the exact solution in §5.1, which uses StochasticCalculus §9.4. It is the most accessible SDE target.
- **Multiple Itô integrals and the Itô–Taylor expansion (Layer 3)** — these depend on the Itô integral and Itô formula of StochasticCalculus.
- **The Milstein scheme (Layer 4)** — the O(h³) local error, strong order one and the Clark–Cameron example all wait on Layer 3.
