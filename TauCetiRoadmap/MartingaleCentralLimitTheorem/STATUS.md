<!--tauceti-status:v1 {"roadmap":"MartingaleCentralLimitTheorem","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"b2ef99cc386583237a39db084bc9e7b62e47f5bcdec3caf601a47184b1fd2268","roadmap":"MartingaleCentralLimitTheorem","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: MartingaleCentralLimitTheorem

This file documents the status of the MartingaleCentralLimitTheorem roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four headline theorems are proved, so every layer's stated milestones are in place: McLeish's theorem, the martingale central limit theorem with conditional variances, the Billingsley–Ibragimov theorem, and Gordin's central limit theorem for finite irreducible chains. What remains is the roadmap's counterexamples and some of its checks.

### Named results

- **McLeish's theorem** — if a martingale difference array has row maxima that are bounded in L² and tend to 0 in probability, and its sums of squares tend to a constant σ², then its row sums converge in law to N(0, σ²). [`IsMartingaleDiffArray.tendstoInDistribution_sum_of_sum_sq`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/McLeish.html#TauCeti.MeasureTheory.IsMartingaleDiffArray.tendstoInDistribution_sum_of_sum_sq)
- **The martingale central limit theorem with conditional variances** — this is the martingale Lindeberg–Feller theorem. If the conditional variances tend to σ² and the conditional Lindeberg sums tend to 0, the row sums converge in law to N(0, σ²), and nothing relates the filtrations of different rows. [`IsMartingaleDiffArray.tendstoInDistribution_sum_of_condVar`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/ConditionalVariance.html#TauCeti.MeasureTheory.IsMartingaleDiffArray.tendstoInDistribution_sum_of_condVar)
- **The Billingsley–Ibragimov theorem** — for a stationary ergodic sequence of square-integrable martingale differences, n^(−1/2) times the partial sums converge in law to N(0, E X₀²). [`tendstoInDistribution_inv_sqrt_mul_sum_of_ergodic`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/BillingsleyIbragimov.html#TauCeti.MeasureTheory.tendstoInDistribution_inv_sqrt_mul_sum_of_ergodic)
- **Gordin's central limit theorem for finite chains** — for an irreducible chain on a finite state space, from every initial law the centred sums of f along the path, scaled by n^(−1/2), converge in law to N(0, σ²(f)). It is not restricted to aperiodic chains. It is stated both through a solution of the Poisson equation, as the roadmap asks, and with the asymptotic variance. [`Invariant.tendstoInDistribution_markovChainLaw_of_poisson`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Gordin.html#ProbabilityTheory.Kernel.Invariant.tendstoInDistribution_markovChainLaw_of_poisson), [`Invariant.tendstoInDistribution_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Gordin.html#ProbabilityTheory.Kernel.Invariant.tendstoInDistribution_markovChainLaw)
- **The central limit theorem for martingale transforms** — bounded predictable stakes multiplied by bounded, centred increments that are independent of the past give a Gaussian limit. Betting on independent signs is the special case, and it realises the roadmap's transform example. [`tendstoInDistribution_inv_sqrt_mul_sum_mul_of_indep`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/MartingaleTransform.html#TauCeti.MeasureTheory.tendstoInDistribution_inv_sqrt_mul_sum_mul_of_indep)

### Notable definitions and infrastructure

- **Martingale difference arrays** — these are rows of conditionally centred entries, each row with its own filtration. They are closed under stopping at predictable times, under predictable factors and under passing to smaller filtrations, which is what the stopping arguments of Layers 1 and 2 rely on. [`IsMartingaleDiffArray`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Difference/Array.html#TauCeti.MeasureTheory.IsMartingaleDiffArray)
- **Gordin's martingale differences** — for a finite chain and any g, the increments g(Xⱼ₊₁) − (P g)(Xⱼ) are martingale differences for the path filtration. Their conditional variance is the variance of g under the current row. This is the martingale decomposition behind Layer 4. [`condExp_sub_transitionMatrix_mulVec_markovChainLaw`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Gordin.html#MeasureTheory.Measure.condExp_sub_transitionMatrix_mulVec_markovChainLaw)
- **The √n theorem for bounded martingale differences** — this is a Lindeberg-free form of the single-sequence theorem. It is the form that Gordin's theorem consumes. [`tendstoInDistribution_inv_sqrt_mul_sum_of_condVar_of_abs_le`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/ConditionalVariance.html#TauCeti.MeasureTheory.tendstoInDistribution_inv_sqrt_mul_sum_of_condVar_of_abs_le)

### Roadmap coverage

All four layers are done as far as their numbered milestones go.

- Layer 1 has the array API, Dvoretzky's inequality and McLeish's theorem.
- Layer 2 has the maxima and sums-of-squares comparisons and the conditional-variance theorem.
- Layer 3 has the √n theorem and the Billingsley–Ibragimov theorem.
- Layer 4 has Gordin's theorem in both forms.

Some examples have landed: the martingale-transform example of Layers 2 and 3, and, for Layer 4, [the two-state chain's asymptotic variance](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Examples/TwoState/AsymptoticVariance.html#TauCeti.Probability.twoStateChain_asymptoticVariance) ab(2 − a − b)/(a + b)³ · (f(false) − f(true))². That formula vanishes for the flip chain a = b = 1, as the roadmap predicts. A period-two chain on four states is also formalised. A search of the tree finds none of the counterexamples that show a hypothesis is needed.

## The frontier

- **Counterexamples for Layers 1–3** — none is in the tree. The roadmap asks for four of them:
  - rows whose maxima do not tend to 0;
  - the array with maxima unbounded in L² whose limit is N(−1, 1);
  - the Bernoulli rows with a centred Poisson limit, which show the conditional Lindeberg condition is needed;
  - the non-ergodic mixture ½ N(0, 1) + ½ N(0, 4).
- **Rademacher rows and de Moivre–Laplace** — McLeish's theorem has not been applied explicitly to the array εⱼ/√n. The theorem on betting on independent signs comes close, with constant stakes.
- **Irreducibility is needed in Gordin's theorem** — the three-state example with an absorbing state, whose limit is ½ δ₀ + ½ N(0, 1), is not in the tree.
- **The Billingsley–Ibragimov example** — the stationary ergodic differences ζⱼ₊₁ h(ζⱼ) built from an i.i.d. sequence are not formalised.
