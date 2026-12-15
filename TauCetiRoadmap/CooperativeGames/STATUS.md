<!--tauceti-status:v1 {"roadmap":"CooperativeGames","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1 class lemmas and measure games; 1.2 unanimity games, dividends, inversion, the unanimity basis and the dividend criterion","state":"untouched"},{"id":"Layer 2","remaining":"2.4 for convex games: core equals the convex hull of the marginal vectors, and its extreme points are exactly the marginal vectors","state":"partial"},{"id":"Layer 3","remaining":"3.3 sharp form with minimal balanced collections and 3.4 duality for the core","state":"partial"},{"id":"Layer 4","remaining":"4.3 dividend formula, 4.4 Shapley's uniqueness theorem, 4.5 Young's characterization, 4.6 Shapley value of a convex game in its core","state":"partial"},{"id":"Layer 5","remaining":"5.1 unanimity veto players and superadditivity criterion; 5.2 one pivot per order and weight monotonicity; 5.3 beyond definition and linearity","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"9c2feca47562497faa306ba0263f3242dd2da02339c6dec96ac275c1362beb07","roadmap":"CooperativeGames","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: CooperativeGames

This file documents the status of the CooperativeGames roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core theory is largely in place: the Bondareva–Shapley theorem, Shapley's convexity criterion with Ichiishi's converse, and Weber's inclusion. The Shapley value now has its random-order formula and all the axioms of 4.2. Simple games have their core theorem and the Shapley–Shubik formula, and the Banzhaf value is defined. The algebra of unanimity games and dividends in Layer 1 has not begun, and that holds back the dividend formulas and the characterization theorems. Layer 6 has not begun either.

### Named results

- **The Bondareva–Shapley theorem**: the core is nonempty exactly when every balanced weighted sum of coalition worths is at most the worth of the grand coalition. This is the form with all balanced weights ([`core_nonempty_iff_forall_isBalanced`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/BondarevaShapley.html#TauCeti.core_nonempty_iff_forall_isBalanced)).
- **Shapley's theorem and Ichiishi's converse**: a game is convex exactly when every marginal vector lies in its core ([`isSubmodular_neg_iff_forall_marginalVector_mem_core`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/ConvexCore.html#TauCeti.isSubmodular_neg_iff_forall_marginalVector_mem_core)).
- **Weber's inclusion**: every core payoff of a game is a convex combination of its marginal vectors ([`core_subset_convexHull_range_marginalVector`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Weber.html#TauCeti.core_subset_convexHull_range_marginalVector)).
- **Efficiency of the Shapley value**: the values of all players sum to the worth of the grand coalition minus that of the empty one ([`sum_shapleyValue`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Shapley/Properties.html#TauCeti.sum_shapleyValue)). It arrives together with anonymity, symmetry, the null-player property, desirability, strong monotonicity, covariance and duality.
- **The Shapley–Shubik index**: in a zero-one game where adding a player never lowers a coalition's worth, that player's Shapley value is the fraction of orders in which it is pivotal ([`shapleyValue_eq_pivotalOrderCount_div_factorial`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Shapley/ShapleyShubik.html#TauCeti.shapleyValue_eq_pivotalOrderCount_div_factorial)).

### Notable definitions and infrastructure

- **The Shapley value** ([`shapleyValue`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Shapley/Basic.html#TauCeti.shapleyValue)) is defined by Shapley's coalition formula and packaged as a linear map. The [random-order formula](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Shapley/Basic.html#TauCeti.shapleyValue_eq_sum_marginalVector) makes it the average marginal vector, which is the route to 4.6 and to the sampling estimator of Layer 6.
- **Extreme marginal vectors**: a marginal vector that lies in the core is automatically an extreme point of the core ([`marginalVector_mem_extremePoints_core_iff`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/ExtremePoints.html#TauCeti.marginalVector_mem_extremePoints_core_iff)). Together with Shapley's theorem, this gives half of the extreme-point description of the core of a convex game.
- **The Banzhaf value** ([`banzhafValue`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Banzhaf.html#TauCeti.banzhafValue)) is defined by averaging marginal contributions over coalitions and shown to be linear. This is the starting point for 5.3.

### Roadmap coverage

Layers 2 to 5 are each partial, and Layers 1 and 6 are untouched.

- **Layer 1**: the tree index holds no unanimity games, no dividends, and none of the class lemmas of 1.1 (increasing marginal contributions, convex implies superadditive, measure games).
- **Layer 2**: 2.1 to 2.3 are done, including the simplex of imputations and the compactness of the core. 2.4 has Weber's inclusion but not the two equalities for convex games.
- **Layer 3**: 3.1 and 3.2 are done. The sharp form over minimal balanced collections (3.3) and core duality (3.4) are not.
- **Layer 4**: 4.1 and 4.2 are done. 4.3 to 4.6 are not.
- **Layer 5**:
  - 5.1 has the [core of a simple game](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Veto.html#TauCeti.core_eq_of_forall_eq_zero_or_eq_one) and weighted voting games. It lacks the veto players of unanimity games and the superadditivity criterion.
  - 5.2 has its first item only.
  - 5.3 has only the definition and linearity of the Banzhaf value.

## The frontier

- **The Shapley value of a convex game lies in its core (4.6)**: the random-order formula, the convexity of the core and Shapley's theorem are all in place. What remains is the averaging argument.
- **The core of a convex game (2.4)**: state that the core equals the convex hull of the marginal vectors, and that its extreme points are exactly the marginal vectors. Weber's inclusion, Shapley's theorem and the extreme-point lemma supply the substance.
- **The rest of 5.2 and 5.3**: two parts of 5.2 remain. One is that every order has exactly one pivotal player. The other is that the index is monotone in the weights, which follows from desirability and the existing comparison [`weightedVotingGame_insert_le_insert`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/WeightedVoting.html#TauCeti.weightedVotingGame_insert_le_insert). For 5.3, the Banzhaf axioms, its agreement with Shapley for at most two players and the swing-count formula remain.
- **Sampling and the baseline game (Layer 6)**: its prerequisites (2.2, 4.1 and now 4.2) are all present. The Hoeffding bound for the permutation estimator and the additive-function theorem for the baseline game are the targets.
- **Unanimity games and dividends (Layer 1)**: the inversion formula and the unanimity basis are the missing foundation. They block the dividend formula 4.3, Shapley's uniqueness theorem 4.4, Young's characterization 4.5, and the Banzhaf dividend formula.
