<!--tauceti-status:v1 {"roadmap":"PACBayesBounds","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2 Catoni's exponential moment bound for Bernoulli laws and 2.3 Maurer's inequality","state":"partial"},{"id":"Layer 3","remaining":"3.2 Catoni's Bernoulli bound, 3.3 the Seeger–Maurer bound, 3.4 McAllester's bound","state":"partial"},{"id":"Layer 4","remaining":"the Gibbs posterior: its minimizing property and the oracle inequalities in probability and expectation","state":"untouched"}],"readme_sha":"2de7b2b6f1f513e8b2fe04b1eb0de8068c9bf17ecc536a5ac922150156aad473","roadmap":"PACBayesBounds","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: PACBayesBounds

This file documents the status of the PACBayesBounds roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, and so is the route through Hoeffding to Catoni's bound at a fixed inverse temperature, the first of the roadmap's four PAC-Bayesian bounds. The Bernoulli and Maurer exponential moments, and the three bounds built on them, have not been started. Nothing has started on the Gibbs posterior either.

### Named results

- **Catoni's bound** — for a loss with values in `[0, 1]`, `β > 0` and `δ > 0`, with probability at least `1 − δ` every posterior of finite relative entropy has `R(ρ) ≤ r(ρ) + β/(8n) + (KL(ρ‖π) + log(1/δ))/β` ([`catoni_bound`](https://taucetiproject.org/docs/TauCeti/Statistics/PACBayes/Catoni.html#TauCeti.PACBayes.catoni_bound)). The form with the two risks exchanged is also proved ([`catoni_bound_empiricalRisk`](https://taucetiproject.org/docs/TauCeti/Statistics/PACBayes/Catoni.html#TauCeti.PACBayes.catoni_bound_empiricalRisk)).
- **The change of measure inequality** — if `E exp f(θ, ·) ≤ 1` for `π`-almost every hypothesis, then outside a set of outer probability `δ` every posterior has `∫ f dρ ≤ KL(ρ‖π) + log(1/δ)` ([`measure_exists_integral_gt_klDiv_add_log_le`](https://taucetiproject.org/docs/TauCeti/Statistics/PACBayes/ChangeOfMeasure.html#TauCeti.measure_exists_integral_gt_klDiv_add_log_le)). The roadmap asked for the hypothesis at every `θ`, so this is a little more general.
- **The PAC-Bayesian bound for sub-Gaussian families** — this is the change of measure inequality applied to any jointly measurable family of variables with a common sub-Gaussian parameter ([`measure_exists_integral_gt_klDiv_add_log_le_of_hasSubgaussianMGF`](https://taucetiproject.org/docs/TauCeti/Statistics/PACBayes/ChangeOfMeasure.html#TauCeti.measure_exists_integral_gt_klDiv_add_log_le_of_hasSubgaussianMGF)). It is the step Catoni's bound is built from.
- **Hoeffding's exponential moment bound** — for a single hypothesis, `E exp(β(R − r)) ≤ exp(β²/(8n))` under the product law, for every real `β` ([`integral_exp_mul_risk_sub_empiricalRisk_le`](https://taucetiproject.org/docs/TauCeti/Statistics/PACBayes/Hoeffding.html#TauCeti.PACBayes.integral_exp_mul_risk_sub_empiricalRisk_le)). The other direction is [`integral_exp_mul_empiricalRisk_sub_risk_le`](https://taucetiproject.org/docs/TauCeti/Statistics/PACBayes/Hoeffding.html#TauCeti.PACBayes.integral_exp_mul_empiricalRisk_sub_risk_le).
- **Unbiasedness of the empirical risk** — for a nonempty i.i.d. sample, the mean of the empirical risk at `θ` is the risk at `θ` ([`integral_empiricalRisk`](https://taucetiproject.org/docs/TauCeti/Statistics/PACBayes/Risk.html#TauCeti.PACBayes.integral_empiricalRisk)).

### Notable definitions and infrastructure

- **Risk and empirical risk** — the mean loss of a hypothesis under the data law ([`risk`](https://taucetiproject.org/docs/TauCeti/Statistics/PACBayes/Risk.html#TauCeti.PACBayes.risk)) and its sample mean ([`empiricalRisk`](https://taucetiproject.org/docs/TauCeti/Statistics/PACBayes/Risk.html#TauCeti.PACBayes.empiricalRisk)). Both come with values in `[0, 1]` and joint measurability, so `R(ρ)` and `r(ρ)` make sense for every posterior.
- **Integrability under a posterior** — boundedness makes both risks integrable in the hypothesis, and the average of their difference splits ([`integral_risk_sub_empiricalRisk`](https://taucetiproject.org/docs/TauCeti/Statistics/PACBayes/Risk.html#TauCeti.PACBayes.integral_risk_sub_empiricalRisk)). This is how a bound for one hypothesis becomes a bound averaged over `ρ`.
- **Empirical risk as a risk** — the empirical risk is the risk under the sample's empirical measure ([`risk_empiricalFiniteMeasure`](https://taucetiproject.org/docs/TauCeti/Statistics/PACBayes/Risk.html#TauCeti.PACBayes.risk_empiricalFiniteMeasure)).

### Roadmap coverage

Layer 1 is done: 1.1 (risks) and 1.2 (the change of measure inequality). Layers 2 and 3 are each partial, with only their first item done. Layer 2 has 2.1 (Hoeffding's exponential moment bound) but not 2.2 (Catoni's Bernoulli bound) or 2.3 (Maurer's inequality). Layer 3 has 3.1 (Catoni's bound, both directions) but not 3.2 (Catoni's Bernoulli bound), 3.3 (Seeger–Maurer) or 3.4 (McAllester). Layer 4, the Gibbs posterior, is untouched.

## The frontier

- **The Gibbs posterior as minimizer (4.1)** — define the Gibbs posterior as a tilted prior and show it uniquely minimizes `r(ρ) + KL(ρ‖π)/β`. It needs only Layer 1 and the change-of-reference identity for tilted measures, which the README lists as already in Tau Ceti.
- **The oracle inequalities (4.2, 4.3)** — both directions of Catoni's bound are now in place, so the inequality in probability needs only 4.1 and a union of two exceptional sets. The inequality in expectation also needs Jensen for the logarithm and the measurability of `S ↦ R(G)`.
- **Catoni's Bernoulli bound (2.2, 3.2)** — prove the convexity estimate `E exp(β Φ_(β/n)(μ) − β M) ≤ 1` and push it through the change of measure inequality, Jensen for `Φ` and its explicit inverse.
- **Maurer's inequality (2.3)** — `E exp(n · kl(M ‖ μ)) ≤ 2√n`, by reducing to Bernoulli laws and bounding `ξ(n)`, with the cases `n ≤ 7` checked exactly. It needs `klBin` and its joint convexity from MathematicalStatisticsNonparametric 1.3. Whether those have landed is not established here.
- **The Seeger–Maurer and McAllester bounds (3.3, 3.4)** — these come after 2.3. They need the truncation argument for a non-integrable exponent, Jensen for the extended binary relative entropy, and then Pinsker.
