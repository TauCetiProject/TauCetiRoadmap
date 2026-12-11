<!--tauceti-status:v1 {"roadmap":"StochasticOrders","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"closure of the usual order under weak limits (1.3)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"density form of the likelihood ratio order (3.3); likelihood-ratio transitivity; closure under maps and convolution (3.4); parameter families (3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"cd224f61573750e4c61b3146e8ee416a539e9bac8e6109200374993b3a2d74de","roadmap":"StochasticOrders","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: StochasticOrders

This file documents the status of the StochasticOrders roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done: the usual order on preordered spaces now has its ordered-coupling theorem, the sequential construction and closure under products. Layers 1 and 3 are partial. Layer 1 lacks weak limits, and Layer 3 lacks the density form of the likelihood ratio order, its closure theorems and the parameter families. Layers 4 and 5, on the convex-type, dispersive, star and Lorenz orders, have not begun.

### Named results

- **The ordered-coupling theorem of Strassen and Kamae–Krengel–O'Brien.** For Borel probability laws on a Polish space with a closed order relation, the usual order holds exactly when some coupling is carried by ordered pairs ([`stochasticLE_iff_exists_isCoupling`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Coupling.html#TauCeti.stochasticLE_iff_exists_isCoupling)).
- **The sequential construction.** If the first coordinates are ordered and the conditional laws are monotone in the conditioning point, then the joint laws are ordered ([`StochasticLE.compProd`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Sequential.html#TauCeti.StochasticLE.compProd)). It is stated for a closed preorder and assumes the smaller first law is inner regular and the larger one s-finite.
- **The likelihood ratio order as an order of conditional laws.** Two laws on ℝ are in the likelihood ratio order exactly when every conditional law of the first lies below the corresponding conditional law of the second in the usual order ([`likelihoodRatioLE_iff_cond`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Conditional.html#TauCeti.likelihoodRatioLE_iff_cond)). In the same way, the hazard rate order is [the usual order of the residual lives](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Conditional.html#TauCeti.hazardRateLE_iff_cond_Ioi).
- **The test-function form of the usual order.** Two laws on the line are in the usual order exactly when every nondecreasing function integrable under both has the smaller expectation under the first ([`cdf_le_iff_integral_le_of_monotone`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Integral.html#MeasureTheory.Measure.cdf_le_iff_integral_le_of_monotone)).
- **Likelihood ratio implies hazard rate.** The likelihood ratio order implies the hazard rate order ([`LikelihoodRatioLE.hazardRateLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.LikelihoodRatioLE.hazardRateLE)). For integrable laws, the hazard rate order in turn implies the [mean residual life order](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.HazardRateLE.meanResidualLifeLE).

### Notable definitions and infrastructure

- **The usual order on preordered spaces**, defined by comparing the masses of measurable upper sets ([`StochasticLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/UpperSets.html#TauCeti.StochasticLE)). It reduces to comparing distribution functions on ℝ. It is closed under [finite products](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/UpperSets.html#TauCeti.StochasticLE.pi) of σ-finite laws and under maps that compare on ordered pairs, so increasing functions of independent ordered variables stay ordered.
- **The four refinements of the usual order**: [hazard rate](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.HazardRateLE), [reversed hazard rate](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.ReversedHazardRateLE), [likelihood ratio](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.LikelihoodRatioLE) and [mean residual life](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.MeanResidualLifeLE). Each is stated cross-multiplied, so every law is covered without junk values.
- **The layer-cake formula for the stop-loss transform**, which writes E(X − t)⁺ as the integral of the survival function beyond t ([`integral_max_sub_zero_eq_integral_measureReal_Ioi`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/LayerCake.html#MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi)). The stop-loss arguments of Layer 4 will run on it.

### Roadmap coverage

- **Layer 1 is partial.** Test functions (1.1) and mixtures (1.2) are done, and closure under weak limits (1.3) is missing.
- **Layer 2 is done.** Upper sets (2.1), both directions of the ordered-coupling theorem (2.2), and the sequential construction with products (2.3) are all in place.
- **Layer 3 is partial.**
  - The definitions (3.1) are done, and so are the implications (3.2), except for transitivity of the likelihood ratio order.
  - In 3.3, the conditional, residual-life and hazard-function characterisations are done, while the density characterisation is missing.
  - Closure under maps and convolution (3.4) and the parameter families (3.5) are untouched.
- **Layers 4 and 5 are untouched.**

## The frontier

- **Density form of the likelihood ratio order (3.3).** What remains is to show that the order is the a.e. monotonicity of the density ratio. The easy direction integrates the inequality. The hard direction needs Lebesgue differentiation, through Mathlib's Vitali families.
- **Weak limits (1.3).** This is the last missing piece of Layer 1. The usual order should pass to weak limits by comparing distribution functions at their common continuity points.
- **Closure under monotone maps (3.4).** The likelihood ratio and hazard rate orders should be preserved by nondecreasing maps, which should now follow from the conditional characterisations. The log-concave and increasing-failure-rate convolution results also need the density form.
- **Likelihood ratio parameter families (3.5).** The Poisson, binomial, Gamma and Gaussian results are all corollaries of the density characterisation, so they wait on it.
- **The increasing convex order (4.1).** Layer 4 opens with the definition and its stop-loss and quantile forms. The layer-cake formula is ready for this, and the step from mean residual life to the increasing convex order (4.5) can follow right after.
