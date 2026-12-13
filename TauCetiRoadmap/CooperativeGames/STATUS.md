<!--tauceti-status:v1 {"roadmap":"CooperativeGames","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"2.4 for convex games: core equals the convex hull of the marginal vectors, and its extreme points are exactly the marginal vectors","state":"partial"},{"id":"Layer 3","remaining":"3.3 sharp form with minimal balanced collections and 3.4 duality for the core","state":"partial"},{"id":"Layer 4","remaining":"4.2 efficiency and the axioms, 4.3 dividend formula, 4.4 and 4.5 characterizations, 4.6 Shapley value of a convex game in its core","state":"partial"},{"id":"Layer 5","remaining":"unanimity veto players and superadditivity criterion of 5.1, the Shapley-Shubik index 5.2, the Banzhaf value 5.3","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"9c2feca47562497faa306ba0263f3242dd2da02339c6dec96ac275c1362beb07","roadmap":"CooperativeGames","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: CooperativeGames

This file documents the status of the CooperativeGames roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The headline theorems on the core are in: the Bondareva–Shapley theorem, Shapley's convexity criterion with Ichiishi's converse, and Weber's inclusion. Layer 4 has only its foundation, the Shapley value with its random-order formula. Layer 5 has the core of simple games, and Layer 6 has not begun. The set-function algebra of Layer 1, and the basic facts of 2.1 and 3.1, predate these reports and are not assessed here.

### Named results

- **The Bondareva–Shapley theorem**: the core is nonempty exactly when every balanced weighted sum of coalition worths is at most the worth of the grand coalition. This is the form with all balanced weights ([`core_nonempty_iff_forall_isBalanced`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/BondarevaShapley.html#TauCeti.core_nonempty_iff_forall_isBalanced)).
- **Shapley's theorem and Ichiishi's converse**: a game is convex exactly when every marginal vector lies in its core ([`isSubmodular_neg_iff_forall_marginalVector_mem_core`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/ConvexCore.html#TauCeti.isSubmodular_neg_iff_forall_marginalVector_mem_core)).
- **Weber's inclusion**: every core payoff of a game is a convex combination of its marginal vectors ([`core_subset_convexHull_range_marginalVector`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Weber.html#TauCeti.core_subset_convexHull_range_marginalVector)).
- **The random-order formula**: the Shapley value is a player's average marginal contribution over all orders of the players ([`shapleyValue_eq_sum_marginalVector`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Shapley/Basic.html#TauCeti.shapleyValue_eq_sum_marginalVector)).
- **The core of a simple game**: for a zero-one worth function whose grand coalition wins, the core is the convex hull of the unit payoffs to the veto players, so it is nonempty exactly when a veto player exists ([`core_eq_convexHull_vetoPlayers`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Veto.html#TauCeti.core_eq_convexHull_vetoPlayers)). The roadmap's own form of this result is [`core_eq_of_forall_eq_zero_or_eq_one`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Veto.html#TauCeti.core_eq_of_forall_eq_zero_or_eq_one).

### Notable definitions and infrastructure

- **The Shapley value** ([`shapleyValue`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/Shapley/Basic.html#TauCeti.shapleyValue)) is defined by Shapley's coalition formula and packaged as a linear map. Every remaining target of Layers 4 to 6 is stated in terms of it.
- **Extreme marginal vectors**: a marginal vector that lies in the core is automatically an extreme point of the core ([`marginalVector_mem_extremePoints_core_iff`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/ExtremePoints.html#TauCeti.marginalVector_mem_extremePoints_core_iff)). Together with Shapley's theorem, this gives half of the extreme-point description of the core of a convex game.
- **Weighted voting games** ([`weightedVotingGame`](https://taucetiproject.org/docs/TauCeti/GameTheory/Cooperative/WeightedVoting.html#TauCeti.weightedVotingGame)) are defined, shown to be monotone and zero-one, and their veto players are characterised: these are the players without whom the others cannot reach the quota. This is the testing ground for the Shapley–Shubik index of 5.2.

### Roadmap coverage

Layers 2 to 5 are each partial. Layer 2 has the count of orders by predecessor coalition and the telescoping identity of 2.2, and 2.3 in full. Of 2.4 it has Weber's inclusion, but not yet the stated equalities for convex games: that the core is the convex hull of the marginal vectors, and that its extreme points are exactly the marginal vectors. Layer 3 has 3.2, but not the sharp form of 3.3 or the duality of 3.4. Layer 4 has 4.1 and nothing beyond it. Layer 5 has the core theorem of 5.1 and weighted voting games. The rest of 5.1 (the veto players of unanimity games and the superadditivity criterion) and 5.2 are not established here; nothing in these reports establishes 5.3 either. Layer 6 is untouched: all of its theorems concern the Shapley value, which has only just arrived. Layer 1, and the core and balanced-weight basics of 2.1 and 3.1, are used by the results above but have not been assessed.

## The frontier

- **The core of a convex game (2.4)**: state that the core equals the convex hull of the marginal vectors, and that its extreme points are exactly the marginal vectors. Weber's inclusion, Shapley's theorem and the extreme-point lemma already supply the substance, so what remains is convexity of the core and the fact that the extreme points of a convex hull lie in its generating set.
- **Efficiency and the Shapley axioms (4.2)**: efficiency follows from the random-order formula and telescoping. Once it lands, 4.6, the Shapley value of a convex game lying in its core, is an averaging argument over Shapley's theorem.
- **The dividend formula and the characterizations (4.3–4.5)**: these need the unanimity basis of 1.2, whose state these reports do not establish, as well as 4.2.
- **The sharp Bondareva–Shapley theorem and core duality (3.3, 3.4)**: the sharp form restricts to minimal balanced collections via Krein–Milman, and the duality identifies the least total of a payoff vector satisfying every coalition constraint with the best balanced sum.
- **The Shapley–Shubik index, the Banzhaf value and sampling (5.2, 5.3, Layer 6)**: 5.2 and the permutation-sampling estimator wait on 4.2. The Banzhaf dividend formula needs 1.2.
