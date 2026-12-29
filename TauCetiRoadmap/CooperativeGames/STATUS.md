<!--tauceti-status:v1 {"roadmap":"CooperativeGames","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1: marginal-contribution characterization of convexity, convex implies superadditive, closure lemmas, measure games","state":"partial"},{"id":"Layer 2","remaining":"2.4 for convex games: core equals the convex hull of the marginal vectors, and its extreme points are exactly the marginal vectors","state":"partial"},{"id":"Layer 3","remaining":"3.4 duality for the core","state":"partial"},{"id":"Layer 4","remaining":"4.3 dividend formula, 4.4 Shapley's uniqueness theorem, 4.5 Young's characterization, 4.6 Shapley value of a convex game in its core","state":"partial"},{"id":"Layer 5","remaining":"5.1 unanimity veto players and superadditivity criterion; 5.2 unique pivot and weight monotonicity; 5.3 beyond definition and linearity","state":"partial"},{"id":"Layer 6","remaining":"6.1 permutation sampling: unbiasedness, variance and the Hoeffding bound","state":"partial"}],"readme_sha":"9c2feca47562497faa306ba0263f3242dd2da02339c6dec96ac275c1362beb07","roadmap":"CooperativeGames","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: CooperativeGames

This file documents the status of the CooperativeGames roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is now partially done. The Bondareva–Shapley theorem holds in both its general and sharp forms. Shapley's convexity theorem, Ichiishi's converse and Weber's inclusion are proved. The unanimity basis and the dividends are in place, the Shapley value has its random-order formula and its classical axioms, and the baseline game is complete. Still missing are the class lemmas of 1.1, the convex-game equalities of 2.4, core duality, the dividend-based and characterization theorems for the Shapley value, most of the Banzhaf theory, and permutation sampling.

### Named results

- **The Bondareva–Shapley theorem, sharp form**: when the empty coalition has nonpositive worth, the core is nonempty exactly when the balanced inequality holds at the extreme balanced weights, which are the weights on minimal balanced collections ([`core_nonempty_iff_forall_mem_extremePoints`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/MinimalBalanced.html#TauCeti.core_nonempty_iff_forall_mem_extremePoints)). The form with all balanced weights is [`core_nonempty_iff_forall_isBalanced`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/BondarevaShapley.html#TauCeti.core_nonempty_iff_forall_isBalanced).
- **Shapley's theorem and Ichiishi's converse**: a game is convex exactly when every marginal vector lies in its core ([`isSubmodular_neg_iff_forall_marginalVector_mem_core`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/ConvexCore.html#TauCeti.isSubmodular_neg_iff_forall_marginalVector_mem_core)).
- **Weber's inclusion**: every core payoff of a game is a convex combination of its marginal vectors ([`core_subset_convexHull_range_marginalVector`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Weber.html#TauCeti.core_subset_convexHull_range_marginalVector)).
- **The unanimity basis**: a set function is a linear combination of unanimity games exactly when the coefficients are its Harsanyi dividends ([`eq_sum_smul_unanimity_iff`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Dividend.html#TauCeti.eq_sum_smul_unanimity_iff)).
- **Efficiency of the Shapley value**: the players' values sum to the worth of the grand coalition minus that of the empty one ([`sum_shapleyValue`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Shapley/Properties.html#TauCeti.sum_shapleyValue)). It comes with anonymity, symmetry, null players, desirability, strong monotonicity, covariance and duality.

### Notable definitions and infrastructure

- **The Shapley value** ([`shapleyValue`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Shapley/Basic.html#TauCeti.shapleyValue)) is defined by Shapley's coalition formula. Its [random-order formula](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Shapley/Basic.html#TauCeti.shapleyValue_eq_sum_marginalVector) makes it the average marginal vector. This is the route to 4.6 and to the sampling estimator of 6.1.
- **Harsanyi dividends** ([`dividend`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Dividend.html#TauCeti.dividend)) are the Möbius transform on coalitions, with [inversion](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Dividend.html#TauCeti.sum_powerset_dividend) and the dividend criterion for convexity. They are the prerequisite for the dividend formulas of 4.3 and 5.3 and for the characterizations of 4.4 and 4.5.
- **The baseline game** ([`baselineGame`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Shapley/Baseline.html#TauCeti.baselineGame)) turns a function of several variables into a game. Its Shapley values give a complete attribution that [recovers the summands of an additive function](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Shapley/Baseline.html#TauCeti.shapleyValue_baselineGame_of_additive).

### Roadmap coverage

All six layers are partial.

- **Layer 1**: 1.2 is done, including the criterion that nonnegative dividends give convexity. None of 1.1 is in the tree index: the marginal-contribution characterization of convexity, "convex implies superadditive", the closure lemmas and measure games are all absent.
- **Layer 2**: 2.1 to 2.3 are done. 2.4 has Weber's inclusion, and it has the [lemma](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/ExtremePoints.html#TauCeti.marginalVector_mem_extremePoints_core_iff) that a marginal vector in the core is an extreme point of it. Two statements for convex games are missing: that the core equals the hull of the marginal vectors, and that its extreme points are exactly those vectors.
- **Layer 3**: 3.1 to 3.3 are done. Only the duality for the core (3.4) remains.
- **Layer 4**: 4.1 and 4.2 are done, and 4.3 to 4.6 are not.
- **Layer 5**:
  - 5.1 has the core of a simple game and weighted voting games. It lacks the veto players of unanimity games and the superadditivity criterion.
  - 5.2 has the [Shapley–Shubik formula](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Shapley/ShapleyShubik.html#TauCeti.shapleyValue_eq_pivotalOrderCount_div_factorial) but not the unique pivot or weight monotonicity.
  - 5.3 has only the definition and linearity of the Banzhaf value.
- **Layer 6**: 6.2 is done, and 6.1 has not begun.

## The frontier

- **The Shapley value of a convex game lies in its core (4.6)**: the random-order formula, the [convexity of the core](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Core.html#TauCeti.convex_core) and Shapley's theorem are all present. Only the averaging argument remains.
- **The dividend formula and Shapley's uniqueness theorem (4.3, 4.4)**: these were blocked on 1.2 and are now unblocked. Young's characterization (4.5) and the Banzhaf dividend formula follow the same pattern.
- **The core of a convex game (2.4)**: state that the core equals the convex hull of the marginal vectors, and that its extreme points are exactly those vectors. Weber's inclusion, Shapley's theorem and the extreme-point lemma supply the substance.
- **Duality for the core (3.4)**: this is the last Bondareva–Shapley target. The plan is a compactness argument over balanced weights with zero weight at the empty coalition, followed by the general form of the theorem.
- **Permutation sampling (6.1)**: unbiasedness, the variance identity and the Hoeffding bound for the estimator. Its prerequisites are in place.
