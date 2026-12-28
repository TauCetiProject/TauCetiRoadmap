<!--tauceti-status:v1 {"roadmap":"MarkovChainMonteCarloGuarantees","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1: the Martingale statement for Σ D_j under Filtration.piLE and the identification with Mathlib's martingalePart; 1.2 and 1.3 are done","state":"partial"},{"id":"Layer 2","remaining":"2.1 bias and mean-square error after burn-in, and the sample-size remark of 2.2; Hoeffding's inequality is done","state":"partial"},{"id":"Layer 3","remaining":"batch-means consistency, the batch-means confidence interval, and the multivariate CLT with asymptotic covariance","state":"untouched"}],"readme_sha":"02ba93b6869fb06045225a605800ce2e5d7bb961f5e3fd05f249ca18236df3a6","roadmap":"MarkovChainMonteCarloGuarantees","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: MarkovChainMonteCarloGuarantees

This file documents the status of the MarkovChainMonteCarloGuarantees roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Hoeffding's inequality (2.2) and both bounds on the Poisson solution (1.2 under a mixing-time bound, 1.3 through the spectral gap) are proved in full. Layer 1 lacks only the packaged martingale statement of 1.1. The mean-square error bound (2.1) and all of Layer 3's output analysis have not begun.

### Named results

- **Hoeffding's inequality for finite Markov chains**: for every finite chain, every initial law and every burn-in, if `g − P g = f − m` and `g` oscillates by at most `c`, then `P(Σ_{j<n} (f(X_{B+j}) − m) ≥ t) ≤ exp(−2(t − c)²/(n c²))` for `t ≥ c`, with no stationarity or irreducibility assumed ([`measureReal_le_sum_sub_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Hoeffding.html#TauCeti.Probability.measureReal_le_sum_sub_le); the two-sided form is [`measureReal_le_abs_sum_sub_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Hoeffding.html#TauCeti.Probability.measureReal_le_abs_sum_sub_le)).
- **The Poisson solution under a mixing-time bound**: if `π` is stationary, `t_mix(1/4) ≤ T` and `f` oscillates by at most `c`, then `Z f` solves the Poisson equation and is bounded, together with its oscillation, by `2Tc`, and `σ²(f) = Σ_x π {x} (g x² − (P g)(x)²)`. Irreducibility and aperiodicity are not assumed ([`fundamentalMatrix_of_mixingTime_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/PoissonEquation/Mixing.html#ProbabilityTheory.Kernel.fundamentalMatrix_of_mixingTime_le)).
- **The spectral-gap bound on the Poisson solution**: every solution `g` has `γ² Var_π g ≤ Var_π f`, and `π {x} (g x − E_π g)² γ² ≤ Var_π f` at every state. This bounds the Poisson solution of periodic chains, where the mixing-time hypothesis fails ([`variance_le_of_poisson`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/PoissonEquation/SpectralGap.html#ProbabilityTheory.Kernel.Invariant.variance_le_of_poisson)).
- **Telescoping by the Poisson equation**: on every path, the centred sum is the sum of the increments `g(X_{j+1}) − (P g)(X_j)` plus the boundary term `g(X_0) − g(X_n)` ([`sum_range_sub_eq_of_poisson`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Transition.html#ProbabilityTheory.Kernel.sum_range_sub_eq_of_poisson)).
- **Exponential moments of the Poisson martingale**: `E exp(s M_n) ≤ exp(n c² s²/8)` for every real `s` and every initial law. This is the Azuma–Hoeffding step behind the inequality ([`integral_exp_mul_sum_sub_transitionMatrix_mulVec_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Hoeffding.html#TauCeti.Probability.integral_exp_mul_sum_sub_transitionMatrix_mulVec_le)).

### Notable definitions and infrastructure

- **Gordin's martingale differences**: the increments `g(X_{j+1}) − (P g)(X_j)` are martingale differences, and a companion result gives their conditional variance `P(g²) − (P g)²`. Both live in the module of Gordin's central limit theorem ([`condExp_sub_transitionMatrix_mulVec_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Gordin.html#MeasureTheory.Measure.condExp_sub_transitionMatrix_mulVec_markovChainLaw)).
- **The fundamental matrix as a series, with bias bounds**: under `t_mix(1/4) ≤ T`, `Σ_t (P^t − Π)` converges to `Z` ([`hasSum_transitionMatrix_pow_sub_stationaryMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/PoissonEquation/Mixing.html#ProbabilityTheory.Kernel.hasSum_transitionMatrix_pow_sub_stationaryMatrix)), and [`|(P^t − Π) f| ≤ c d(t)`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Mixing/Matrix.html#ProbabilityTheory.Kernel.abs_transitionMatrix_pow_sub_stationaryMatrix_mulVec_apply_le) holds for `f` of oscillation `c`. These are the bias estimates that 2.1 starts from.
- **Gordin's central limit theorem with the asymptotic variance**: for irreducible finite chains the normalised sums converge in law to `N(0, σ²(f))`. This is the input to Layer 3's confidence interval and multivariate theorem ([`tendstoInDistribution_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Gordin.html#ProbabilityTheory.Kernel.Invariant.tendstoInDistribution_markovChainLaw)).

### Roadmap coverage

**Layer 1** is done except for one part of 1.1. Items 1.2 and 1.3 are proved as stated. Of 1.1, the telescoping identity, the martingale-difference property and the conditional variance are present. A search of the tree found no statement that `n ↦ Σ_{j<n} D_j` is a `Martingale` for `Filtration.piLE`, and nothing identifying Mathlib's `martingalePart` of `g(X_n)`. **Layer 2** is partial: Hoeffding's inequality (2.2) is done, but neither the bias and mean-square error bound after burn-in (2.1) nor the sample-size remark of 2.2 was found. **Layer 3** is untouched: there is no batch-means estimator, no confidence interval, and no asymptotic covariance matrix or multivariate central limit theorem for chains.

## The frontier

- **Mean-square error after burn-in (2.1).** Its prerequisite 1.2 is now proved, as are the row-wise bias bound and the conditional variances. What remains is `|E S| ≤ 2c d(B)` from an arbitrary initial law, the `L²` bound with leading term `n σ²(f)`, and the Minkowski step.
- **Hoeffding's sample-size remark (2.2).** It is now a direct corollary: insert the `2T c_f` bound of 1.2 into Hoeffding's inequality and choose `n ≥ max(4T c_f/η, 8T² c_f² log(2/δ)/η²)`.
- **The packaged Poisson martingale (1.1).** What remains is the `Martingale` statement for the partial sums and the identification with Mathlib's martingale part. Both are short given the martingale-difference lemmas.
- **Consistency of batch means (3.1).** This is the gateway to the confidence interval (3.2). Its inputs are in the tree: the [strong law for irreducible chains](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/RatioLimit.html#ProbabilityTheory.Kernel.Invariant.ae_tendsto_inv_smul_sum_range_markovChainLaw), boundedness in probability with its `O_P(1) · o_P(1)` rule, and the conditional variances of 1.1.
- **The multivariate central limit theorem (3.3).** This is independent of batch means. It needs the asymptotic covariance matrix, its positive semidefiniteness from `σ²(f_t) ≥ 0`, and a Cramér–Wold reduction to Gordin's central limit theorem.
