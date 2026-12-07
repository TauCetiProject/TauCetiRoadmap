<!--tauceti-status:v1 {"roadmap":"MartingaleCentralLimitTheorem","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"Gordin's CLT for finite irreducible chains via the Poisson-equation martingale decomposition","state":"untouched"}],"readme_sha":"b2ef99cc386583237a39db084bc9e7b62e47f5bcdec3caf601a47184b1fd2268","roadmap":"MartingaleCentralLimitTheorem","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: MartingaleCentralLimitTheorem

This file documents the status of the MartingaleCentralLimitTheorem roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the four headline theorems are proved: McLeish's theorem, the martingale central limit theorem with conditional variances, and the Billingsley–Ibragimov theorem, together with the √n-normalized form for a single martingale. That completes Layers 1–3. Layer 4, Gordin's central limit theorem for finite Markov chains, has not begun.

### Named results

- **McLeish's theorem** — if a martingale difference array has row maxima that are bounded in L² and tend to 0 in probability, and its sums of squares tend in probability to a constant σ², then its row sums converge in law to N(0, σ²). It is proved by McLeish's product method. [`IsMartingaleDiffArray.tendstoInDistribution_sum_of_sum_sq`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/McLeish.html#TauCeti.MeasureTheory.IsMartingaleDiffArray.tendstoInDistribution_sum_of_sum_sq)
- **The martingale central limit theorem with conditional variances** — this is the martingale Lindeberg–Feller theorem. For square-integrable arrays, conditional variances tending to σ² and conditional Lindeberg sums tending to 0 give the limit N(0, σ²). No relation is assumed between the filtrations of different rows. [`IsMartingaleDiffArray.tendstoInDistribution_sum_of_condVar`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/ConditionalVariance.html#TauCeti.MeasureTheory.IsMartingaleDiffArray.tendstoInDistribution_sum_of_condVar)
- **The martingale central limit theorem normalized by √n** — this is the single-sequence form, (√n)⁻¹ ∑_{j<n} X j → N(0, σ²), obtained by applying the array theorem to X j/√n. [`tendstoInDistribution_inv_sqrt_mul_sum_of_condVar`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/ConditionalVariance.html#TauCeti.MeasureTheory.tendstoInDistribution_inv_sqrt_mul_sum_of_condVar)
- **The Billingsley–Ibragimov theorem** — for a stationary ergodic sequence of martingale differences with X₀ square integrable, the normalized sums converge in law to N(0, E X₀²). [`tendstoInDistribution_inv_sqrt_mul_sum_of_ergodic`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/BillingsleyIbragimov.html#TauCeti.MeasureTheory.tendstoInDistribution_inv_sqrt_mul_sum_of_ergodic)
- **Dvoretzky's inequality** — the conditional probability of a union of adapted events is at most δ plus the conditional probability that the sum of their one-step conditional probabilities exceeds δ. It is also available in an unconditional form. [`condExp_indicator_biUnion_le`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Dvoretzky.html#TauCeti.MeasureTheory.condExp_indicator_biUnion_le)

### Notable definitions and infrastructure

- **Martingale difference arrays** — these are rows of conditionally centred entries, each row with its own filtration. The arrays are closed under stopping at predictable times, under multiplication by predictable factors, and under passing to smaller filtrations, and their row sums are martingales with orthogonal increments. These closure properties make the stopping arguments of Layers 1–2 work. [`IsMartingaleDiffArray`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Difference/Array.html#TauCeti.MeasureTheory.IsMartingaleDiffArray)
- **Conditional Lindeberg controls the maxima** — conditional Lindeberg sums tending to 0 force the row maxima to 0 in probability. This turns the conditional-variance hypotheses into McLeish's. [`tendstoInMeasure_sup_nnnorm_of_condExp_lindeberg`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Dvoretzky.html#TauCeti.MeasureTheory.tendstoInMeasure_sup_nnnorm_of_condExp_lindeberg)
- **Sums of squares versus conditional variances** — when the conditional variances are bounded in probability and the conditional Lindeberg condition holds, ∑ⱼ X²ₙⱼ minus the conditional variance tends to 0 in probability. [`tendstoInMeasure_sum_sq_sub_sum_condExp_sq`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Difference/SumSq.html#TauCeti.MeasureTheory.tendstoInMeasure_sum_sq_sub_sum_condExp_sq)

### Roadmap coverage

Layers 1, 2 and 3 are done. Their stated milestones are all proved: the array API, Dvoretzky's inequality and McLeish's theorem in Layer 1; the maxima and sums-of-squares comparisons and the conditional-variance theorem in Layer 2; and the √n and Billingsley–Ibragimov theorems in Layer 3. The available evidence does not show that the worked Checks and Examples of these layers, such as Rademacher rows and the counterexamples for each hypothesis, have been formalized. Layer 4 is untouched: nothing toward Gordin's theorem has landed.

## The frontier

- **Gordin's central limit theorem for finite chains (4.1)** — this is the whole of Layer 4. Three steps remain: show that g(ω (j+1)) − (P g)(ω j) is a bounded martingale difference sequence for the path filtration, identify its conditional variance as h(ω j) with h = P(g²) − (P g)², and average h along the path to get σ². The √n theorem it feeds into is ready. It also needs the ergodic theorem for occupation frequencies and the stationary law from MarkovChainsAndRenewal Layers 2–3, which have not been checked here.
- **The two-state chain example** — this asks for the explicit solution g of the Poisson equation and the check σ² = pq(2 − p − q)/(p + q)³. It is the natural first test of 4.1 once that lands.
- **Checks and counterexamples for Layers 1–3** — these include Rademacher rows giving de Moivre–Laplace, and the examples showing that the L² bound on the maxima, the conditional Lindeberg condition, square integrability and ergodicity cannot be dropped. None of them appear in the evidence.
