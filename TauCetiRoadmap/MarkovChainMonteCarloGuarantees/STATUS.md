<!--tauceti-status:v1 {"roadmap":"MarkovChainMonteCarloGuarantees","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 Z f under a mixing-time bound (oscillation ≤ 2Tc), 1.3 γ² Var g ≤ Var f, and the packaged Martingale/martingalePart statement of 1.1","state":"partial"},{"id":"Layer 2","remaining":"2.1 bias and mean-square error after burn-in; Hoeffding (2.2) is done","state":"partial"},{"id":"Layer 3","remaining":"batch-means consistency, the batch-means confidence interval, and the multivariate CLT with asymptotic covariance","state":"untouched"}],"readme_sha":"02ba93b6869fb06045225a605800ce2e5d7bb961f5e3fd05f249ca18236df3a6","roadmap":"MarkovChainMonteCarloGuarantees","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: MarkovChainMonteCarloGuarantees

This file documents the status of the MarkovChainMonteCarloGuarantees roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Hoeffding's inequality, the roadmap's concentration summit (2.2), is proved in full. Layer 1 has the pathwise Poisson decomposition and the martingale-difference identities, but not the two bounds on the size of the Poisson solution (1.2, 1.3). The mean-square error bound (2.1) and all of Layer 3's output analysis have not begun.

### Named results

- **Hoeffding's inequality for finite Markov chains**: for every finite chain, every initial law and every burn-in, if `g − P g = f − m` and `g` oscillates by at most `c`, then `P(Σ_{j<n} (f(X_{B+j}) − m) ≥ t) ≤ exp(−2(t − c)²/(n c²))` for `t ≥ c`. No stationarity or irreducibility is assumed ([`measureReal_le_sum_sub_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Hoeffding.html#TauCeti.Probability.measureReal_le_sum_sub_le); the two-sided form is [`measureReal_le_abs_sum_sub_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Hoeffding.html#TauCeti.Probability.measureReal_le_abs_sum_sub_le)).
- **Exponential moments of the Poisson martingale**: `E exp(s M_n) ≤ exp(n c² s²/8)` for every real `s` and every initial law. This is the Azuma–Hoeffding step behind the inequality ([`integral_exp_mul_sum_sub_transitionMatrix_mulVec_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Hoeffding.html#TauCeti.Probability.integral_exp_mul_sum_sub_transitionMatrix_mulVec_le)).
- **Telescoping by the Poisson equation**: on every path, the centred sum equals the sum of the increments `g(X_{j+1}) − (P g)(X_j)` plus the boundary term `g(X_0) − g(X_n)`. This is the decomposition that every target in the roadmap uses ([`sum_range_sub_eq_of_poisson`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Transition.html#ProbabilityTheory.Kernel.sum_range_sub_eq_of_poisson)).

### Notable definitions and infrastructure

- **Gordin's martingale differences**: the increments `g(X_{j+1}) − (P g)(X_j)` are martingale differences, and a companion result computes their conditional second moments. Both are stated in the module of Gordin's central limit theorem rather than under the roadmap's planned names ([`condExp_sub_transitionMatrix_mulVec_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Gordin.html#MeasureTheory.Measure.condExp_sub_transitionMatrix_mulVec_markovChainLaw)).
- **The one-step Markov property in integral form**: it factors `E[H(X_0, …, X_n) K(X_n, X_{n+1})]` through the kernel. This is what the conditioning induction in Hoeffding's proof needs ([`integral_mul_comp_eval_succ_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MarkovProperty.html#MeasureTheory.Measure.integral_mul_comp_eval_succ_markovChainLaw)).
- **Gordin's central limit theorem with the asymptotic variance**: for irreducible finite chains, the normalised sums converge in law to `N(0, σ²(f))`. This is the input that Layer 3's remark plans to combine with the other results; it is already in the tree ([`tendstoInDistribution_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Gordin.html#ProbabilityTheory.Kernel.Invariant.tendstoInDistribution_markovChainLaw)).

### Roadmap coverage

**Layer 1** is partial. In 1.1, the telescoping identity, the martingale-difference property and the conditional variance are present. A search found no packaged statement that `n ↦ Σ_{j<n} D_j` is a `Martingale` for `Filtration.piLE`, and nothing identifying Mathlib's `martingalePart` of `g(X_n)`. Neither 1.2 (`Z f` solves the Poisson equation and oscillates by at most `2Tc` under `t_mix(1/4) ≤ T`) nor 1.3 (`γ² Var_π g ≤ Var_π f`) was found. **Layer 2** is partial: Hoeffding's inequality (2.2) is done, and the bias and mean-square-error bound after burn-in (2.1) is absent. **Layer 3** is untouched: there is no batch-means estimator, no confidence interval and no asymptotic covariance matrix or multivariate central limit theorem for chains.

## The frontier

- **The spectral-gap bound on the Poisson solution (1.3).** What remains is `γ² Var_π g ≤ Var_π f` for any solution `g`. The [Poincaré inequality](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/DirichletForm.html#ProbabilityTheory.Kernel.spectralGap_mul_variance_le_dirichletForm) and the stationary form of the Dirichlet form are already in the tree, so only the Cauchy–Schwarz step is left.
- **The Poisson solution under a mixing-time bound (1.2).** What remains is the invertibility of `1 − P + Π`, the series `Σ_t (P^t − Π) = Z`, and the `2Tc` oscillation bound, without irreducibility. The [mixing time](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Mixing.html#ProbabilityTheory.Kernel.mixingTime), the submultiplicativity of the distances and [`(P − Π)^t = P^t − Π`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Transition.html#ProbabilityTheory.Kernel.transitionMatrix_sub_stationaryMatrix_pow) are available. This result would also give Hoeffding's sample-size remark.
- **The packaged Poisson martingale (1.1).** What remains is the `Martingale` statement for the partial sums and the identification with Mathlib's martingale part. Both are short given the martingale-difference lemmas.
- **Mean-square error after burn-in (2.1).** It needs 1.2. The bias bound `|E S| ≤ 2c d(B)` and the `L²` bound with leading term `n σ²(f)` remain.
- **Consistency of batch means (3.1).** It is the gateway to the confidence interval (3.2). The inputs it needs are available: the central limit theorem with `σ²(f)` and the [Poisson solution characterisation](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/PoissonEquation.html#ProbabilityTheory.Kernel.poisson_iff).
