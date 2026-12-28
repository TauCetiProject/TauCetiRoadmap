<!--tauceti-status:v1 {"roadmap":"StochasticOrders","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"transitivity of the likelihood ratio order (3.2); IFR convolution HazardRateLE.conv (3.4)","state":"partial"},{"id":"Layer 4","remaining":"lower-quantile form of the convex order, antisymmetry and convolution (4.1); martingale couplings, cut criterion, closure, MRL implies icx (4.2-4.5)","state":"partial"},{"id":"Layer 5","remaining":"centred convex order and variance for the dispersive order (5.1); Lorenz curves, Gini index, majorization (5.3-5.4)","state":"partial"}],"readme_sha":"cd224f61573750e4c61b3146e8ee416a539e9bac8e6109200374993b3a2d74de","roadmap":"StochasticOrders","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: StochasticOrders

This file documents the status of the StochasticOrders roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the usual order on the line and on partially ordered Polish spaces, including the ordered-coupling theorem. Layer 3 is done except for transitivity of the likelihood ratio order and IFR convolution. Layer 4 has its first section, the increasing convex order with its stop-loss and quantile forms. Layer 5 has the dispersive and star orders but not yet Lorenz curves.

### Named results

- **The ordered-coupling theorem of Strassen and Kamae–Krengel–O'Brien.** On a Polish space with a closed order relation, one law lies below another in the usual order exactly when some coupling of the two is carried by ordered pairs ([`stochasticLE_iff_exists_isCoupling`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Coupling.html#TauCeti.stochasticLE_iff_exists_isCoupling)).
- **The density form of the likelihood ratio order.** For finite measures with densities f and g against an s-finite measure, the order holds exactly when f(y)g(x) ≤ f(x)g(y) for almost every ordered pair x ≤ y ([`likelihoodRatioLE_withDensity_iff`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/LikelihoodRatio.html#TauCeti.likelihoodRatioLE_withDensity_iff)).
- **Log-concave convolution preserves the likelihood ratio order.** Convolving two likelihood-ratio-ordered finite laws with a common law that has a log-concave Lebesgue density keeps them ordered ([`LikelihoodRatioLE.conv_withDensity`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Convolution.html#TauCeti.LikelihoodRatioLE.conv_withDensity)).
- **The stop-loss and quantile forms of the increasing convex order.** Probability measures on ℝ are in the increasing convex order exactly when both are integrable and their stop-loss transforms are ordered, or equivalently their upper quantile integrals are ordered ([`increasingConvexOrderLE_iff_stopLoss`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/IncreasingConvex.html#TauCeti.increasingConvexOrderLE_iff_stopLoss), [`increasingConvexOrderLE_iff_quantile`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/IncreasingConvex.html#TauCeti.increasingConvexOrderLE_iff_quantile)).
- **The star order is the dispersive order of the logarithms.** For laws on (0, ∞), the ratio of the quantile functions is nondecreasing exactly when the laws of the logarithms are dispersively ordered ([`starOrderLE_iff_dispersiveLE_map_log`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Dispersive.html#TauCeti.starOrderLE_iff_dispersiveLE_map_log)).

### Notable definitions and infrastructure

- **The usual order on preordered spaces** compares the masses of measurable upper sets ([`StochasticLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/UpperSets.html#TauCeti.StochasticLE)). On ℝ it reduces to comparing distribution functions. It is closed under products, mixtures, weak limits and the [sequential construction](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Sequential.html#TauCeti.StochasticLE.compProd).
- **The four refinements of the usual order**: [hazard rate](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.HazardRateLE), reversed hazard rate, [likelihood ratio](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.LikelihoodRatioLE) and mean residual life. Each is stated cross-multiplied, so it covers every law without junk values. The implications between them are all proved.
- **The convex-type orders.** These are the [increasing convex order](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/IncreasingConvex.html#TauCeti.IncreasingConvexOrderLE) and the [convex order](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Convex.html#TauCeti.ConvexOrderLE) (the prerequisite from MeansMajorizationAndDiscreteInequalities), which is now in the tree with its stop-loss form, its implication to the increasing convex order, and the identification of [majorization with the convex order of empirical laws](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Empirical.html#TauCeti.majorizes_iff_convexOrderLE).

### Roadmap coverage

- **Layers 1 and 2 are done.**
- **Layer 3 is partial.** Definitions (3.1), characterisations (3.3) and parameter families (3.5) are done. The implications (3.2) are done except for transitivity of the likelihood ratio order. In 3.4, monotone maps and log-concave convolution are done, and IFR convolution for the hazard rate order (`HazardRateLE.conv`) is absent.
- **Layer 4 is partial.**
  - In 4.1, the definition, the stop-loss and upper-quantile forms, reflexivity and transitivity are done. Missing are the lower-quantile form of the convex order (`convexOrderLE_iff_quantile`), antisymmetry, and closure of the increasing convex order under convolution.
  - 4.2–4.5 are untouched: the martingale couplings, the cut criterion, closure and equality, and mean residual life implying the increasing convex order.
- **Layer 5 is partial.**
  - 5.2 is done.
  - 5.1 lacks the centred convex order and the variance inequality.
  - Lorenz curves, the Gini index and majorization (5.3–5.4) are untouched.

## The frontier

- **Lower-quantile form of the convex order (4.1).** The convex order has equal means, so this form should follow by subtraction from the upper-quantile form that is now proved. It unblocks the centred convex order of dispersive laws (5.1) and the Lorenz order (5.3–5.4), which are stated through lower quantile integrals.
- **Cut criterion and mean residual life (4.3, 4.5).** Both need only the stop-loss form of 4.1, which is now in place: the Karlin–Novikoff crossing criterion, and the implication from the mean residual life order to the increasing convex order.
- **IFR convolution (3.4).** The proof route reuses the [composition lemma for totally positive pairs](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Convolution.html#TauCeti.LikelihoodRatioLE.lintegral_mul_lintegral_le), with the survival function of the IFR law as the kernel.
- **Transitivity of the likelihood ratio order (3.2).** This is the last missing order property in Layer 3. It is meant for laws with densities positive on a common interval.
- **Martingale couplings and convex-order closure (4.2, 4.4).** These include Strassen's theorem on the line, the submartingale kernel and the decomposition, and then convolution, mixtures and equality. The general case needs the compact-case dilation from MathematicalStatisticsFoundations §7.5. Whether that dilation is in the tree is unclear from the index.
