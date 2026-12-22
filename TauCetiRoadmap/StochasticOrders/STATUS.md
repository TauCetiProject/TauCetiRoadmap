<!--tauceti-status:v1 {"roadmap":"StochasticOrders","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"transitivity of the likelihood ratio order; closure under monotone maps, log-concave and IFR convolution (3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"centred convex order and variance for the dispersive order (5.1); Lorenz curves, Gini index, majorization (5.3-5.4)","state":"partial"}],"readme_sha":"cd224f61573750e4c61b3146e8ee416a539e9bac8e6109200374993b3a2d74de","roadmap":"StochasticOrders","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: StochasticOrders

This file documents the status of the StochasticOrders roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the usual order on the line and on partially ordered Polish spaces, including the ordered-coupling theorem. Layer 3 is done except for transitivity of the likelihood ratio order and closure under maps and convolution. Layer 5 has begun with the dispersive and star orders. Layer 4, on the convex-type orders and martingale couplings, has not begun.

### Named results

- **The ordered-coupling theorem of Strassen and Kamae–Krengel–O'Brien** — on a Polish space with a closed order relation, one law lies below another in the usual order exactly when some coupling of the two is carried by ordered pairs ([`stochasticLE_iff_exists_isCoupling`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Coupling.html#TauCeti.stochasticLE_iff_exists_isCoupling)).
- **The density form of the likelihood ratio order** — for finite measures with densities f and g against an s-finite measure, the order holds exactly when f(y)g(x) ≤ f(x)g(y) for almost every ordered pair x ≤ y ([`likelihoodRatioLE_withDensity_iff`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/LikelihoodRatio.html#TauCeti.likelihoodRatioLE_withDensity_iff)).
- **The likelihood ratio order as an order of conditional laws** — two laws on ℝ are in the likelihood ratio order exactly when every conditional law of the first lies below the corresponding conditional law of the second in the usual order ([`likelihoodRatioLE_iff_cond`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Conditional.html#TauCeti.likelihoodRatioLE_iff_cond)).
- **Likelihood ratio monotonicity of the classical families** — Poisson laws increase with the rate, binomial laws with the number of trials and the success probability, Gamma laws with the shape and as the rate falls ([`likelihoodRatioLE_gammaMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gamma/StochasticOrder.html#TauCeti.likelihoodRatioLE_gammaMeasure)), and Gaussian laws of a common variance with the mean, degenerate cases included.
- **The star order is the dispersive order of the logarithms** — for laws on (0, ∞), the ratio of the quantile functions is nondecreasing exactly when the laws of the logarithms are dispersively ordered ([`starOrderLE_iff_dispersiveLE_map_log`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Dispersive.html#TauCeti.starOrderLE_iff_dispersiveLE_map_log)).

### Notable definitions and infrastructure

- **The usual order on preordered spaces**, defined by comparing the masses of measurable upper sets ([`StochasticLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/UpperSets.html#TauCeti.StochasticLE)). On ℝ it reduces to comparing distribution functions, and it is closed under finite products and the [sequential construction](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Sequential.html#TauCeti.StochasticLE.compProd).
- **The four refinements of the usual order**: [hazard rate](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.HazardRateLE), reversed hazard rate, [likelihood ratio](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.LikelihoodRatioLE) and mean residual life. Each is stated cross-multiplied, so every law is covered without junk values. Likelihood ratio implies both hazard orders, each hazard order implies the usual order, and hazard rate implies mean residual life.
- **The dispersive and star orders**, read off quantile functions ([`DispersiveLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Dispersive.html#TauCeti.DispersiveLE), [`StarOrderLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Dispersive.html#TauCeti.StarOrderLE)). These are the base for Lorenz curves and the Gini index.

### Roadmap coverage

- **Layers 1 and 2 are done.** Layer 1 has test functions, mixtures and closure under weak limits ([`cdf_le_of_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/WeakLimit.html#MeasureTheory.Measure.cdf_le_of_tendsto)). The previous snapshot listed weak limits as missing, but the theorem is in the tree. Layer 2 has upper sets, both directions of the ordered-coupling theorem, the sequential construction and products.
- **Layer 3 is partial.** The following are done:
  - the definitions (3.1);
  - the density, conditional-law, residual-life and hazard-function characterisations (3.3);
  - the parameter families (3.5);
  - the implications (3.2), except transitivity of the likelihood ratio order.

  Closure under monotone maps and convolution (3.4) is untouched.
- **Layer 4 is untouched.** The tree index has no convex-type order at all.
- **Layer 5 is partial.**
  - 5.2 is done.
  - 5.1 has the definition, reflexivity, transitivity and the common-left-endpoint theorem. It lacks the centred convex order and the variance inequality.
  - Lorenz curves, the Gini index and majorization (5.3–5.4) are untouched.

## The frontier

- **Closure under monotone maps (3.4).** The likelihood ratio and hazard rate orders should be preserved by nondecreasing maps. The conditional and residual-life characterisations should make this direct.
- **Log-concave and IFR convolution (3.4).** The density form is now in place, and so is [`LogConcave`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/LogConcave.html#TauCeti.LogConcave). What remains is the composition argument for totally positive kernels of order two.
- **Transitivity of the likelihood ratio order (3.2).** This is the last missing order property. It should hold for laws whose densities are positive on a common interval, and the density form now gives a route to it.
- **The increasing convex order (4.1).** Layer 4 needs its definition with the stop-loss and quantile forms. The [layer-cake formula](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/LayerCake.html#MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi) is ready. The convex order this layer is meant to take from MeansMajorizationAndDiscreteInequalities does not appear in the tree index, so it is a prerequisite.
- **Lorenz curves and the rest of Layer 5 (5.1, 5.3–5.4).** The centred convex order of dispersive laws, Lorenz curves, star-implies-Lorenz and the Gini index all go through 4.1's quantile form, so they wait on it.
