<!--tauceti-status:v1 {"roadmap":"MartingaleCentralLimitTheorem","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"counterexamples: maxima not tending to 0, and maxima unbounded in L² with limit N(−1, 1); Rademacher rows via McLeish","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the non-ergodic mixture counterexample and the ζⱼ₊₁ h(ζⱼ) example","state":"done"},{"id":"Layer 4","remaining":"the reducible three-state counterexample showing irreducibility is needed","state":"done"}],"readme_sha":"b2ef99cc386583237a39db084bc9e7b62e47f5bcdec3caf601a47184b1fd2268","roadmap":"MartingaleCentralLimitTheorem","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: MartingaleCentralLimitTheorem

This file documents the status of the MartingaleCentralLimitTheorem roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four headline theorems are proved, so every layer's numbered milestones are in place: McLeish's theorem, the martingale central limit theorem with conditional variances, the Billingsley–Ibragimov theorem, and Gordin's central limit theorem for finite irreducible chains. What remains is most of the counterexamples that show each hypothesis is needed, and a few worked checks. The first counterexample, for the conditional Lindeberg condition, is now proved.

### Named results

- **McLeish's theorem** — if a martingale difference array has row maxima that are bounded in L² and tend to 0 in probability, and its sums of squares tend to a constant σ², then its row sums converge in law to N(0, σ²). [`IsMartingaleDiffArray.tendstoInDistribution_sum_of_sum_sq`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/McLeish.html#TauCeti.MeasureTheory.IsMartingaleDiffArray.tendstoInDistribution_sum_of_sum_sq)
- **The martingale central limit theorem with conditional variances** — this is the martingale Lindeberg–Feller theorem. If the conditional variances tend to σ² and the conditional Lindeberg sums tend to 0, the row sums converge in law to N(0, σ²), and nothing relates the filtrations of different rows. [`IsMartingaleDiffArray.tendstoInDistribution_sum_of_condVar`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/ConditionalVariance.html#TauCeti.MeasureTheory.IsMartingaleDiffArray.tendstoInDistribution_sum_of_condVar)
- **The Billingsley–Ibragimov theorem** — for a stationary ergodic sequence of square-integrable martingale differences, n^(−1/2) times the partial sums converge in law to N(0, E X₀²). [`tendstoInDistribution_inv_sqrt_mul_sum_of_ergodic`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/BillingsleyIbragimov.html#TauCeti.MeasureTheory.tendstoInDistribution_inv_sqrt_mul_sum_of_ergodic)
- **Gordin's central limit theorem for finite chains** — for an irreducible chain on a finite state space, from every initial law the centred sums of f along the path, scaled by n^(−1/2), converge in law to N(0, σ²(f)). Aperiodicity is not assumed. The theorem is stated through a solution of the Poisson equation, [`Invariant.tendstoInDistribution_markovChainLaw_of_poisson`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Gordin.html#ProbabilityTheory.Kernel.Invariant.tendstoInDistribution_markovChainLaw_of_poisson), and also with the asymptotic variance.
- **The conditional Lindeberg condition cannot be dropped** — centred Bernoulli(1/n) rows form a martingale difference array whose conditional variances tend to 1 and whose Lindeberg sums do not vanish. Their row sums tend to a centred Poisson law, so no Gaussian limit is possible. [`exists_isMartingaleDiffArray_not_tendstoInDistribution`](https://taucetiproject.org/docs/TauCeti/Examples/Probability/CentralLimitTheorem/ConditionalLindeberg.html#TauCeti.Examples.ConditionalLindeberg.exists_isMartingaleDiffArray_not_tendstoInDistribution)

### Notable definitions and infrastructure

- **Martingale difference arrays** — these are rows of conditionally centred entries, each row with its own filtration. They are closed under stopping at predictable times and under passing to smaller filtrations, which is what the stopping arguments of Layers 1 and 2 rely on. [`IsMartingaleDiffArray`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Difference/Array.html#TauCeti.MeasureTheory.IsMartingaleDiffArray)
- **Gordin's martingale differences** — for a finite chain and any g, the increments g(Xⱼ₊₁) − (P g)(Xⱼ) are martingale differences for the path filtration. This is the martingale decomposition behind Layer 4. [`condExp_sub_transitionMatrix_mulVec_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Gordin.html#MeasureTheory.Measure.condExp_sub_transitionMatrix_mulVec_markovChainLaw)
- **The √n theorem for bounded martingale differences** — this is a Lindeberg-free form of the single-sequence theorem. It is the form that Gordin's theorem consumes. [`tendstoInDistribution_inv_sqrt_mul_sum_of_condVar_of_abs_le`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/ConditionalVariance.html#TauCeti.MeasureTheory.tendstoInDistribution_inv_sqrt_mul_sum_of_condVar_of_abs_le)

### Roadmap coverage

All four layers are done as far as their numbered milestones go. Layer 1 has the array API, Dvoretzky's inequality and McLeish's theorem. Layer 2 has the comparisons of maxima and of sums of squares, the conditional-variance theorem, and now its Lindeberg counterexample. Layer 3 has the √n theorem and the Billingsley–Ibragimov theorem. Layer 4 has Gordin's theorem in both forms.

Several worked checks are also in place: the martingale-transform example of Layers 2 and 3, [the two-state chain's asymptotic variance](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/TwoState/AsymptoticVariance.html#TauCeti.Probability.twoStateChain_asymptoticVariance), a period-two chain on four states, and the flip chain, where [the autocovariance series diverges](https://taucetiproject.org/docs/TauCeti/Examples/Probability/MarkovChain/Autocovariance.html#TauCeti.Examples.Autocovariance.not_summable_covariance_switchingChain) even though the asymptotic variance is 0.

A search of the tree finds no other counterexamples that show a hypothesis is needed.

## The frontier

- **Counterexamples for McLeish's theorem** — the length-one rows X n 0 = ε₀, whose maxima do not tend to 0, are not in the tree. Nor is the array with maxima unbounded in L², whose row sums tend to N(−1, 1).
- **Ergodicity is needed in Billingsley–Ibragimov** — the sequence ξεⱼ with an independent random scale ξ has the limit ½ N(0, 1) + ½ N(0, 4). It is not formalised.
- **Irreducibility is needed in Gordin's theorem** — the three-state chain with an absorbing state, whose limit is ½ δ₀ + ½ N(0, 1), is not in the tree.
- **Rademacher rows and de Moivre–Laplace** — McLeish's theorem has not been applied explicitly to the array εⱼ/√n. The theorem on betting on independent signs comes close, with constant stakes.
- **The Billingsley–Ibragimov example** — the stationary ergodic differences ζⱼ₊₁ h(ζⱼ), built from an i.i.d. sequence, are not formalised.
