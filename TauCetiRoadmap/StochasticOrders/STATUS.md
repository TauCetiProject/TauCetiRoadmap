<!--tauceti-status:v1 {"roadmap":"StochasticOrders","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"martingale and submartingale couplings (4.2); cut criterion (4.3); mixtures and equality (4.4); MRL implies icx (4.5)","state":"partial"},{"id":"Layer 5","remaining":"centred convex order of dispersive laws DispersiveLE.convexOrderLE_map_sub and the variance inequality (5.1)","state":"partial"}],"readme_sha":"cd224f61573750e4c61b3146e8ee416a539e9bac8e6109200374993b3a2d74de","roadmap":"StochasticOrders","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: StochasticOrders

This file documents the status of the StochasticOrders roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–3 are done. They cover the usual order on the line and on partially ordered Polish spaces, with the ordered-coupling theorem, and the hazard-rate, likelihood-ratio and mean-residual-life orders. Layer 4 has its first section, the convex-type orders with their stop-loss and quantile forms, together with closure under convolution. Its martingale couplings, cut criterion and mean-residual-life implication have not begun. Layer 5 is done except for the centred convex order of dispersive laws.

### Named results

- **The ordered-coupling theorem of Strassen and Kamae–Krengel–O'Brien.** On a Polish space with a closed order relation, one law lies below another in the usual order exactly when some coupling of the two is carried by ordered pairs ([`stochasticLE_iff_exists_isCoupling`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Coupling.html#TauCeti.stochasticLE_iff_exists_isCoupling)).
- **The density form of the likelihood ratio order.** For finite measures with densities f and g, the order holds exactly when f(y)g(x) ≤ f(x)g(y) for almost every ordered pair x ≤ y ([`likelihoodRatioLE_withDensity_iff`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/LikelihoodRatio.html#TauCeti.likelihoodRatioLE_withDensity_iff)).
- **The quantile forms of the convex-type orders.** The increasing convex order compares upper quantile integrals ([`increasingConvexOrderLE_iff_quantile`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/IncreasingConvex.html#TauCeti.increasingConvexOrderLE_iff_quantile)), or equivalently stop-loss transforms. The convex order asks for equal means and reversed lower quantile integrals ([`convexOrderLE_iff_quantile`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Convex.html#TauCeti.convexOrderLE_iff_quantile)).
- **The Lorenz order is the convex order of the normalised laws.** For laws with positive means, μ is below ν in the Lorenz order exactly when μ scaled to mean one is below ν scaled to mean one in the convex order ([`lorenzOrderLE_iff_convexOrderLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Lorenz.html#TauCeti.lorenzOrderLE_iff_convexOrderLE)). On empirical laws with equal positive totals this becomes [majorization](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Empirical.html#TauCeti.majorizes_iff_lorenzOrderLE).
- **The Gini index as a mean difference.** The Gini index is the mean absolute difference of two independent draws divided by twice the mean ([`giniIndex_eq_integral_abs_sub`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Lorenz.html#TauCeti.giniIndex_eq_integral_abs_sub)), and it is [monotone in the Lorenz order](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Lorenz.html#TauCeti.LorenzOrderLE.giniIndex_le).

### Notable definitions and infrastructure

- **The usual order on preordered spaces** compares the masses of measurable upper sets ([`StochasticLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/UpperSets.html#TauCeti.StochasticLE)). On ℝ it reduces to comparing distribution functions. It is closed under products, mixtures, weak limits and the [sequential construction](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Sequential.html#TauCeti.StochasticLE.compProd).
- **The refinements of the usual order**: [hazard rate](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.HazardRateLE), reversed hazard rate, [likelihood ratio](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.LikelihoodRatioLE) and mean residual life. Each is stated cross-multiplied, so it covers every law without junk values. With them come all the implications, the order properties and closure under monotone maps and log-concave and IFR convolution.
- **The Lorenz curve** is the lower quantile integral divided by the mean ([`lorenzCurve`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Lorenz.html#TauCeti.lorenzCurve)). Because it is defined through quantiles, the Lorenz order, the Gini index and the star-to-Lorenz implication ([`StarOrderLE.lorenzOrderLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Lorenz.html#TauCeti.StarOrderLE.lorenzOrderLE)) all reduce to the quantile form of the convex order.

### Roadmap coverage

- **Layers 1, 2 and 3 are done.**
- **Layer 4 is partial.**
  - 4.1 is done.
  - In 4.4, convolution is done. Mixtures (`ConvexOrderLE.bind`) and the equality criterion (`eq_of_convexOrderLE_of_integral_eq`) are absent.
  - 4.2, 4.3 and 4.5 are untouched: the martingale and submartingale couplings, the Karlin–Novikoff cut criterion, and mean residual life implying the increasing convex order.
- **Layer 5 is partial.**
  - 5.2, 5.3 and 5.4 are done.
  - 5.1 lacks the centred convex order (`DispersiveLE.convexOrderLE_map_sub`) and the variance inequality.

## The frontier

- **Centred convex order of dispersive laws (5.1).** The lower-quantile form of the convex order is now proved, and the README's route needs nothing else: for dispersively ordered laws, the centred quantile difference is nondecreasing with integral zero. The variance inequality follows from it.
- **Cut criterion and mean residual life (4.3, 4.5).** Both need only the stop-loss form of 4.1, which is in place. They are the Karlin–Novikoff crossing criterion and the implication from the mean residual life order to the increasing convex order, with its residual-life form.
- **Mixtures for the convex order (4.4).** The stop-loss transform of a mixture is the average of the stop-loss transforms of its components, so this needs only 4.1 and does not wait on the couplings.
- **Strassen's theorem on the line and the submartingale coupling (4.2).** The tree has a [Strassen dilation theorem](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Strassen.html#TauCeti.exists_dilation_of_convexOrder) (Shaked–Shanthikumar 7.A.1). The index does not show whether it matches the compact-case step the README calls for. The general case still needs the truncation and tightness argument, and the decomposition through a stochastically larger intermediate law comes after that.
- **Equality in the convex order (4.4).** This waits on the martingale kernel of 4.2 and strict Jensen.
