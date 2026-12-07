<!--tauceti-status:v1 {"roadmap":"StochasticOrders","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"closure of the usual order under weak limits (1.3)","state":"partial"},{"id":"Layer 2","remaining":"forward direction of the ordered-coupling theorem (2.2); sequential construction and products (2.3)","state":"partial"},{"id":"Layer 3","remaining":"likelihood-ratio transitivity; density and conditional characterisations (3.3); closure under maps and convolution (3.4); parameter families (3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"eabd8560b8152a23543844f30cfe1f43d7b582e103ebcfaa667fe3bd0216110c","roadmap":"StochasticOrders","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: StochasticOrders

This file documents the status of the StochasticOrders roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 3 have each started, and each has its definitions and main implications, but none is finished. The parts still missing are weak limits, the hard half of the ordered-coupling theorem, and the characterisations, closure theorems and parameter families of Layer 3. Layers 4 and 5, on convex-type, dispersive, star and Lorenz orders, have not begun.

### Named results

- **The test-function form of the usual order** — two laws on the line are in the usual stochastic order exactly when every nondecreasing function integrable under both has the smaller expectation under the first ([`cdf_le_iff_integral_le_of_monotone`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Integral.html#MeasureTheory.Measure.cdf_le_iff_integral_le_of_monotone)). A companion result says ordered laws are equal once a single strictly increasing function has the same expectation under both ([`eq_of_cdf_le_of_integral_eq`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Integral.html#MeasureTheory.Measure.eq_of_cdf_le_of_integral_eq)).
- **Mixtures of a stochastically increasing family** — mixing an increasing family of laws against two mixing laws in the usual order gives mixtures in the same order ([`cdf_bind_le_cdf_bind_of_antitone`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Mixture.html#MeasureTheory.Measure.cdf_bind_le_cdf_bind_of_antitone)).
- **The usual order by upper sets on the line** — on ℝ, comparing the masses of measurable upper sets is the same as comparing distribution functions in reverse ([`stochasticLE_iff_cdf_le`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/UpperSets.html#TauCeti.stochasticLE_iff_cdf_le)).
- **Likelihood ratio implies hazard rate** — the likelihood ratio order, in its ordered-sets form with no reference measure, implies the hazard rate order ([`LikelihoodRatioLE.hazardRateLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.LikelihoodRatioLE.hazardRateLE)). It also implies the reversed hazard rate order, and each hazard order in turn implies the usual order.
- **Hazard rate implies mean residual life** — for integrable laws, if one has the larger hazard rate then it also has the smaller expected residual life at every threshold ([`HazardRateLE.meanResidualLifeLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.HazardRateLE.meanResidualLifeLE)).

### Notable definitions and infrastructure

- **The usual order on preordered spaces**, defined by measurable upper sets ([`StochasticLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/UpperSets.html#TauCeti.StochasticLE)). It already has bounded monotone test functions, transitivity, antisymmetry on ℝ and preservation under monotone maps. It is the object that the ordered-coupling theorem and the product results of Layer 2 will be about.
- **The four refinements of the usual order**: [hazard rate](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.HazardRateLE), [reversed hazard rate](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.ReversedHazardRateLE), [likelihood ratio](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.LikelihoodRatioLE) and [mean residual life](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.MeanResidualLifeLE). All four are stated cross-multiplied, so a zero denominator causes no junk values, and the mean residual life order includes first moments as part of its definition.
- **The layer-cake formula for the stop-loss transform**: E(X − t)⁺ is the integral of the survival function beyond t ([`integral_max_sub_zero_eq_integral_measureReal_Ioi`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/LayerCake.html#MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi)). This identity is what the stop-loss arguments of Layer 4 run on.

### Roadmap coverage

- **Layer 1 is partial.** Test functions (1.1) and mixtures (1.2) are done. Closure under weak limits (1.3) is missing.
- **Layer 2 is partial.** The upper-set order (2.1) is done, with both characterisations and its order properties. For ordered couplings (2.2), only the direction from coupling to order is proved. The sequential construction and products (2.3) have not started.
- **Layer 3 is partial.**
  - The definitions (3.1) are done.
  - The implications (3.2) are done except for transitivity of the likelihood ratio order. All four orders are reflexive, and hazard rate, reversed hazard rate and mean residual life are transitive under positivity hypotheses.
  - Densities and conditional laws (3.3), closure under maps and convolution (3.4), and the likelihood-ratio parameter families (3.5) are untouched.
- **Layers 4 and 5 are untouched.**

## The frontier

- **Residual-life and conditional characterisations (3.3).** The hazard rate order is the usual order of the laws conditioned on (t, ∞), and the likelihood ratio order is the usual order of all conditional laws. Both are short arguments from the definitions now in place. The density form needs Lebesgue differentiation, through Mathlib's Vitali families.
- **Weak limits (1.3).** This is the last missing piece of Layer 1: the usual order passes to weak limits, by comparing distribution functions at their common continuity points.
- **The ordered-coupling theorem (2.2, forward direction).** The order should give a coupling carried by ordered pairs, on Polish spaces with a closed order. The route goes through the optimal-coupling and Kantorovich-duality results the README names in Tau Ceti. The sequential construction and products (2.3) depend on it.
- **The increasing convex order (4.1).** What is needed are the definition and its stop-loss and quantile forms. The stop-loss layer-cake formula is already available, and the step from mean residual life to the increasing convex order (4.5) can follow right after.
- **Likelihood-ratio parameter families (3.5).** Poisson, binomial, Gamma and Gaussian are all corollaries of the density characterisation in 3.3, so they wait on it.
