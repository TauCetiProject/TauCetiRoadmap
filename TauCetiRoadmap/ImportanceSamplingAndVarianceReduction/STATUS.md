<!--tauceti-status:v1 {"roadmap":"ImportanceSamplingAndVarianceReduction","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3 the Kahn–Marshall optimal proposal, 1.4 bounded-weight and defensive-mixture bounds, 1.5 the Chatterjee–Diaconis sample-size theorem","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"adac329d71df8efbfdfbc0b8bb44eeacc01cce2cc7a857d085d81c8dee4d1067","roadmap":"ImportanceSamplingAndVarianceReduction","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: ImportanceSamplingAndVarianceReduction

This file documents the status of the ImportanceSamplingAndVarianceReduction roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (importance sampling) has its foundations: the weight, the estimate, its mean and its variance (1.1 and 1.2). The optimal proposal, the bounded-weight bounds and the Kullback–Leibler sample-size theorem are still open. Nothing has landed for self-normalized importance sampling, control variates, antithetic variates or stratified sampling.

### Named results

- **Unbiasedness of importance sampling** ([`integral_isEstimator`](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/Basic.html#TauCeti.integral_isEstimator)) — under Owen's support condition `p.withDensity ‖f‖ₑ ≪ q`, the average of `n ≥ 1` weighted samples of law `q` has mean `∫ f dp`. No independence is needed, and `p ≪ q` is not required.
- **The variance of importance sampling** ([`variance_isEstimator`](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/Basic.html#TauCeti.variance_isEstimator)) — under the support condition, with `f w ∈ L²(q)` and pairwise independent samples, the estimate has variance `(∫ f² w dp − (∫ f dp)²)/n`. This is Owen's Theorem 9.1.
- **What importance sampling misses** ([`integral_mul_isWeight`](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/Basic.html#TauCeti.integral_mul_isWeight)) — for a finite target, a σ-finite proposal and integrable `f`, `∫ f w dq = ∫ f dp − ∫ f d(p.singularPart q)`. The bias is exactly the part of `p` that `q` cannot see.

### Notable definitions and infrastructure

- **The importance weight** ([`isWeight`](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/Basic.html#TauCeti.isWeight)) is `p.rnDeriv q` read in `ℝ`, and the [estimate](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/Basic.html#TauCeti.isEstimator) is the average of `f · w` over the first `n` samples. Every later statement in Layers 1 and 2 is phrased in terms of these two.
- **The singular part and the support condition.** `μ.withDensity g ≪ ν` [is equivalent to](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Decomposition/SingularPart.html#MeasureTheory.Measure.withDensity_absolutelyContinuous_iff_ae_singularPart_eq_zero) `g` vanishing almost everywhere for the singular part of `μ`. This turns Owen's support condition into the vanishing of the singular-part integral, and it makes [weighted integrability](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/Basic.html#TauCeti.integrable_mul_isWeight_iff) equivalent to integrability against the target.
- **Second moments.** The weighted second moment `∫ (f w)² dq` [equals](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/Basic.html#TauCeti.integral_mul_isWeight_sq) `∫ f² w dp`. This is the identity the Kahn–Marshall bound and the defensive-mixture bounds start from.

### Roadmap coverage

Layer 1 is partial. Its milestones 1.1 (the weight, the estimate and its mean) and 1.2 (the variance) are proved; 1.3 (the optimal proposal), 1.4 (bounded weights and defensive mixtures) and 1.5 (the Chatterjee–Diaconis sample-size bounds) are not. Layers 2 through 5 are untouched: self-normalized importance sampling, control variates, antithetic variates and stratified sampling. Layers 3, 4 and 5 depend on no other layer and could start at any time.

## The frontier

- **The Kahn–Marshall bound and the optimal proposal (1.3)** — define `optimalProposal p f`, the normalized `|f| p`. Then prove that `(∫⁻ ‖f‖ₑ dp)²` bounds `∫⁻ ‖f w‖ₑ² dq` from below for every proposal satisfying the support condition, and that the optimal proposal attains it. The second-moment identity above is the starting point.
- **Bounded weights and defensive mixtures (1.4)** — prove `Var_q(f w) ≤ c Var_p(f) + (c − 1) μ²` when `dp/dq ≤ c`, and the defensive-mixture bound. Both follow from the 1.2 variance formula.
- **The sample size is about `exp KL(p‖q)` (1.5)** — prove both halves of the Chatterjee–Diaconis theorem. The proof truncates the weight and uses Cauchy–Schwarz and Markov's inequality, so it needs only 1.1 and 1.2.
- **Self-normalized consistency (2.1)** — prove almost-sure convergence of the self-normalized estimate when `p ≪ q`, using Mathlib's strong law. This is now unblocked by 1.1.
- **Control, antithetic and stratified variates (Layers 3–5)** — none has begun. Each is independent of importance sampling. The antithetic layer first needs Harris's inequality for product measures on `ℝ^ι`.
