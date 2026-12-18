<!--tauceti-status:v1 {"roadmap":"KakutaniFixedPointAndContinuousGames","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the argmax correspondence (2.1) and Berge's maximum theorem (2.2)","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"ca53c21bae4daa20008e49da0cb92a8ccdae90959e0f9c10ac09b70b6a9d9a68","roadmap":"KakutaniFixedPointAndContinuousGames","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: KakutaniFixedPointAndContinuousGames

This file documents the status of the KakutaniFixedPointAndContinuousGames roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the five layers are done: the closed graph theorem, Kakutani's fixed-point theorem, the Knaster–Kuratowski–Mazurkiewicz lemma with Ky Fan's minimax inequality, and the Debreu–Glicksberg–Fan theorem on pure equilibria. Layer 2, Berge's maximum theorem, has not begun. The existence theorem for pure equilibria was proved without it.

### Named results

- **The Debreu–Glicksberg–Fan theorem** — a game with finitely many players has a pure Nash equilibrium when each player's strategy set is nonempty and compact in a real normed space, the payoffs are continuous on profiles, and each payoff is quasiconcave in the player's own strategy ([`TauCeti.exists_isPureNashEquilibrium`](https://taucetiproject.org/docs/TauCeti/GameTheory/PureNash/Existence.html#TauCeti.exists_isPureNashEquilibrium)).
- **Kakutani's fixed-point theorem** — a correspondence that sends each point of a nonempty compact convex set to a nonempty convex subset of it, with a closed graph, has a point lying in its own value ([`TauCeti.kakutani_fixedPoint`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KakutaniFixedPoint.html#TauCeti.kakutani_fixedPoint)).
- **Ky Fan's minimax inequality** — if `f(x, y)` is lower semicontinuous in `y`, quasiconcave in `x` and nonpositive on the diagonal of a compact set `K`, then some `y ∈ K` has `f(x, y) ≤ 0` for every `x ∈ K` ([`TauCeti.kyFan_minimax_inequality`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KnasterKuratowskiMazurkiewicz.html#TauCeti.kyFan_minimax_inequality)).
- **The lemma of Knaster, Kuratowski and Mazurkiewicz** — closed sets attached to finitely many points of a real normed space have a common point in the convex hull of those points, provided each sub-hull is covered by the corresponding sets ([`TauCeti.knaster_kuratowski_mazurkiewicz`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KnasterKuratowskiMazurkiewicz.html#TauCeti.knaster_kuratowski_mazurkiewicz)). Fan's form drops finiteness when one of the sets is compact ([`TauCeti.fan_kkm`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KnasterKuratowskiMazurkiewicz.html#TauCeti.fan_kkm)).
- **The closed graph theorem for correspondences** — into a compact regular space, and so into any compact Hausdorff space, a correspondence has a closed graph exactly when it is upper hemicontinuous with closed values ([`TauCeti.isClosed_graph_iff_upperHemicontinuous`](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/ClosedGraph.html#TauCeti.isClosed_graph_iff_upperHemicontinuous)).

### Notable definitions and infrastructure

- **Pure Nash equilibria.** A profile is an equilibrium when every strategy is feasible and no feasible unilateral deviation helps the deviating player. Worked examples cover the Cournot duopoly's unique equilibrium at `(1/3, 1/3)` and the absence of a pure equilibrium in matching pennies ([`TauCeti.IsPureNashEquilibrium`](https://taucetiproject.org/docs/TauCeti/GameTheory/PureNash.html#TauCeti.IsPureNashEquilibrium), [`TauCeti.IsPureNashEquilibrium.cournot_iff`](https://taucetiproject.org/docs/TauCeti/GameTheory/PureNash/TwoPlayerExamples.html#TauCeti.IsPureNashEquilibrium.cournot_iff)).
- **Approximate fixed points of a correspondence.** For every ε > 0, some point of `K` lies in the convex hull of the values taken within ε of it. This is the step that reduces Kakutani's theorem to Brouwer's ([`TauCeti.exists_mem_convexHull_biUnion_ball_inter`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KakutaniFixedPoint.html#TauCeti.exists_mem_convexHull_biUnion_ball_inter)).
- **The necessity of Kakutani's hypotheses.** Four counterexamples show that compactness, convexity of the domain, the closed graph and convex values each cannot be dropped ([`not_forall_exists_mem_self_of_isClosed_graph`](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/Convex/KakutaniFixedPoint.html#TauCeti.Examples.KakutaniFixedPoint.not_forall_exists_mem_self_of_isClosed_graph) is the one for convex values).

### Roadmap coverage

Layers 1, 3, 4 and 5 are done: the closed graph theorem (1.1), Kakutani's theorem (3.1), the KKM lemma, Fan's form and Ky Fan's inequality (4.1–4.3), and the definition of pure equilibria with the Debreu–Glicksberg–Fan theorem (5.1, 5.2) are all proved. Layer 2 is untouched. A search of the tree index finds neither the argmax correspondence (2.1) nor Berge's maximum theorem (2.2). Layer 5 was meant to use Berge's theorem, but its existence theorem landed without it, so Layer 2 no longer blocks anything else on the roadmap.

## The frontier

- **The argmax correspondence (2.1).** Define the set of maximizers of `f x` on `φ x`, and show that it is nonempty and compact when `φ x` is nonempty and compact and `f x` is continuous there. Nothing it needs is missing.
- **Berge's maximum theorem (2.2).** At a point where the constraint correspondence is upper and lower hemicontinuous with nonempty compact values, the value function is continuous and the argmax is upper hemicontinuous. It needs only 2.1. This is now the roadmap's only open milestone.
