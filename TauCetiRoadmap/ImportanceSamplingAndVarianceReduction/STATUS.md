<!--tauceti-status:v1 {"roadmap":"ImportanceSamplingAndVarianceReduction","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.1 consistency, 2.2 the CLT (ratio CLT now available), 2.3 optimal and 2.4 defensive self-normalized bounds; snisEstimator is not yet defined","state":"untouched"},{"id":"Layer 3","remaining":"3.1 optimal control coefficients and 3.2 the regression estimator's central limit theorem","state":"untouched"},{"id":"Layer 4","remaining":"4.1 Harris's inequality for products of laws on ℝ and 4.2 the antithetic variance bound","state":"untouched"},{"id":"Layer 5","remaining":"5.1 the stratified estimate's mean and variance, 5.2 proportional and 5.3 Neyman allocation","state":"untouched"}],"readme_sha":"adac329d71df8efbfdfbc0b8bb44eeacc01cce2cc7a857d085d81c8dee4d1067","roadmap":"ImportanceSamplingAndVarianceReduction","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: ImportanceSamplingAndVarianceReduction

This file documents the status of the ImportanceSamplingAndVarianceReduction roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, importance sampling, is done, from unbiasedness through the Kahn–Marshall optimal proposal to the Chatterjee–Diaconis sample-size theorem. Layer 2, self-normalized importance sampling, has only a general ratio central limit theorem to build on. Control variates, antithetic variates and stratified sampling have not begun.

### Named results

- **The mean and variance of importance sampling** — under Owen's support condition, the weighted average of `n` samples is [unbiased](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/Basic.html#TauCeti.integral_isEstimator) for `∫ f dp`, with no independence needed. With pairwise independent samples it has [variance](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/Basic.html#TauCeti.variance_isEstimator) `(∫ f² w dp − μ²)/n` (Owen, Theorem 9.1).
- **The Kahn–Marshall bound** — no proposal satisfying the support condition brings the second moment of `f w` below `(∫ |f| dp)²` ([`sq_lintegral_le_lintegral_mul_isWeight_sq`](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/OptimalProposal.html#TauCeti.sq_lintegral_le_lintegral_mul_isWeight_sq)). A [variant](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/OptimalProposal.html#TauCeti.sq_lintegral_le_measure_univ_mul_lintegral_mul_isWeight_sq) allows proposals of any total mass.
- **Optimality of the proposal proportional to `|f| p`** — the optimal proposal attains the Kahn–Marshall bound exactly when `∫ |f| dp < ∞` ([`lintegral_mul_isWeight_optimalProposal_sq`](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/OptimalProposal.html#TauCeti.lintegral_mul_isWeight_optimalProposal_sq)).
- **The Chatterjee–Diaconis sample-size theorem** — with `L = KL(p‖q)`, [`exp(L + t)` samples suffice](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/SampleSize.html#TauCeti.integral_abs_isEstimator_sub_le) for a small mean absolute error. With [at most `exp(L − t)` samples](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/SampleSize.html#TauCeti.measureReal_isEstimator_one_ge_le), the estimate of `1` rarely comes near `1`.
- **Defensive mixtures** — mixing a fraction `a` of the target into any proposal keeps the variance of `f w` at most `(Var_p(f) + (1 − a) μ²)/a` ([`variance_mul_isWeight_defensive_le`](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/Basic.html#TauCeti.variance_mul_isWeight_defensive_le)), whatever the proposal (Hesterberg).

### Notable definitions and infrastructure

- **The importance weight and the estimate.** The [weight](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/Basic.html#TauCeti.isWeight) is `p.rnDeriv q` read in `ℝ`, and the [estimate](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/Basic.html#TauCeti.isEstimator) is the average of `f · w`. Every statement of Layers 1 and 2 is phrased through these two.
- **The optimal proposal.** [`optimalProposal`](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/OptimalProposal.html#TauCeti.optimalProposal) is `|f| p` normalized, built on a general reweighted measure. Its [importance weight](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/OptimalProposal.html#TauCeti.isWeight_optimalProposal) is computed explicitly as `(∫ |f| dp)/|f|`. Applied to `f − μ`, it is the intended route to the optimal self-normalized proposal of 2.3.
- **A ratio central limit theorem.** If `Bₙ/n → m ≠ 0` in probability and the centred numerator is asymptotically normal, then [`√n (Aₙ/Bₙ − μ)` converges in law](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Ratio.html#TauCeti.tendstoInDistribution_sqrt_mul_div_sub_of_tendsto) to the limit divided by `m`. The [i.i.d. form](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Ratio.html#TauCeti.tendstoInDistribution_sqrt_mul_sum_div_sum_sub) is the delta-method step that 2.2 needs.

### Roadmap coverage

Layer 1 is done: all five milestones, 1.1 through 1.5, are proved. That covers the weight, the estimate and its mean; the variance; the optimal proposal; bounded weights and defensive mixtures; and the sample-size bounds. The zero-variance consequence of 1.3 is deliberately not stated separately. Layers 2 through 5 are untouched. The tree index has no self-normalized estimator, no control-variate covariance matrix or regression estimator, no Harris inequality for product measures, and no stratified estimator. The ratio central limit theorem is groundwork for 2.2, not a Layer 2 milestone.

## The frontier

- **Self-normalized consistency (2.1)** — define `snisEstimator` and prove it converges almost surely to `p(α)⁻¹ ∫ f dp` when `p ≪ q`. The route is the strong law for the numerator and the denominator, with their limits identified by 1.1. Nothing blocks this step.
- **The self-normalized central limit theorem (2.2)** — define `snisAsymptoticVariance`, then specialize the ratio central limit theorem to the numerator `w (f − μ)` and the denominator `w`. This needs only the definitions from 2.1.
- **The optimal and defensive self-normalized bounds (2.3, 2.4)** — both reduce to Layer 1, by applying the Kahn–Marshall bound to `f − μ` and the defensive weight bound `w ≤ 1/a`. They wait only on the definition of the asymptotic variance.
- **Control variates (3.1, 3.2)** — minimize `Var(Y − βᵀZ)` for a positive definite covariance matrix, then prove the regression estimator's central limit theorem. For 3.2, Tau Ceti already has the [`O_P(1) · o_P(1) = o_P(1)` lemma](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConvergenceInMeasure/InProbability.html#TauCeti.IsBoundedInProbabilityAlong.smul_tendstoInProbability_zero).
- **Harris's inequality, antithetic pairs and stratification (Layers 4, 5)** — prove nonnegative covariance of monotone functions under products of laws on `ℝ`, then the antithetic variance bound. Separately, prove the stratified mean and variance with proportional and Neyman allocation. Neither layer depends on any other.
