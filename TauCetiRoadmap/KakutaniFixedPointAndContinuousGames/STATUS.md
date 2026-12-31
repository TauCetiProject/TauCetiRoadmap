<!--tauceti-status:v1 {"roadmap":"KakutaniFixedPointAndContinuousGames","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"optional: the single-valued (Brouwer) and empty-correspondence checks of 3.1","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"optional: a proof of the existence theorem through Berge's theorem as the README planned","state":"done"}],"readme_sha":"ca53c21bae4daa20008e49da0cb92a8ccdae90959e0f9c10ac09b70b6a9d9a68","roadmap":"KakutaniFixedPointAndContinuousGames","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: KakutaniFixedPointAndContinuousGames

This file documents the status of the KakutaniFixedPointAndContinuousGames roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done. Every summit is proved: the closed graph theorem, Berge's maximum theorem, Kakutani's fixed-point theorem, the Knaster–Kuratowski–Mazurkiewicz lemma with Ky Fan's minimax inequality, and the Debreu–Glicksberg–Fan theorem. Nearly all of the README's checks and worked examples are now formalized. The equilibrium theorem is not derived through Berge's theorem, as the README planned, and a few trivial checks have not been formalized.

### Named results

- **The Debreu–Glicksberg–Fan theorem** — a game with finitely many players has a pure Nash equilibrium when each strategy set is nonempty and compact, the payoffs are continuous on profiles, and each payoff is quasiconcave in the player's own strategy ([`TauCeti.exists_isPureNashEquilibrium`](https://taucetiproject.org/docs/TauCeti/GameTheory/PureNash/Existence.html#TauCeti.exists_isPureNashEquilibrium)).
- **Kakutani's fixed-point theorem** — a correspondence that sends each point of a nonempty compact convex set to a nonempty convex subset of it, with a closed graph, has a point lying in its own value ([`TauCeti.kakutani_fixedPoint`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KakutaniFixedPoint.html#TauCeti.kakutani_fixedPoint)).
- **Berge's maximum theorem** — where the constraint correspondence is upper and lower hemicontinuous with nonempty compact values and the payoff is continuous on its graph, the maximum value is continuous and the maximizers form an upper hemicontinuous correspondence. It is proved in the topological form ([`TauCeti.berge_maximum_theorem`](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/Berge.html#TauCeti.berge_maximum_theorem)).
- **Ky Fan's minimax inequality** — if `f(x, y)` is lower semicontinuous in `y`, quasiconcave in `x` and nonpositive on the diagonal of a compact convex set `K`, then some `y ∈ K` has `f(x, y) ≤ 0` against every `x ∈ K`. It is derived from [Fan's form](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KnasterKuratowskiMazurkiewicz.html#TauCeti.fan_kkm) of the KKM lemma ([`TauCeti.kyFan_minimax_inequality`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KnasterKuratowskiMazurkiewicz.html#TauCeti.kyFan_minimax_inequality)).
- **The closed graph theorem for correspondences** — into a compact regular space, a correspondence has a closed graph exactly when it is upper hemicontinuous with closed values ([`TauCeti.isClosed_graph_iff_upperHemicontinuous`](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/ClosedGraph.html#TauCeti.isClosed_graph_iff_upperHemicontinuous)).

### Notable definitions and infrastructure

- **The argmax correspondence.** This is the set of maximizers of a payoff over a feasible set, viewed as a set-valued function of the parameter, and it is the object Berge's theorem controls. It is convex [when the payoff is quasiconcave](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Quasiconvex.html#QuasiconcaveOn.convex_argmaxCorr), which is what best-reply correspondences need ([`TauCeti.argmaxCorr`](https://taucetiproject.org/docs/TauCeti/Order/Filter/Extr.html#TauCeti.argmaxCorr)).
- **Pure Nash equilibria.** A profile is an equilibrium when every strategy is feasible and no feasible unilateral deviation helps the deviating player. Equivalently, [each strategy is a best reply](https://taucetiproject.org/docs/TauCeti/GameTheory/PureNash.html#TauCeti.isPureNashEquilibrium_iff_forall_mem_argmaxCorr) to the others ([`TauCeti.IsPureNashEquilibrium`](https://taucetiproject.org/docs/TauCeti/GameTheory/PureNash.html#TauCeti.IsPureNashEquilibrium)). Mixed equilibria of finite games are [pure equilibria on simplices](https://taucetiproject.org/docs/TauCeti/GameTheory/MixedNash.html#TauCeti.isNash_iff_isPureNashEquilibrium), which connects this roadmap to Nash's theorem.
- **Approximate fixed points of a correspondence.** For every ε > 0, some point of `K` lies in the convex hull of the values taken within ε of it. This is the step that reduces Kakutani's theorem to Brouwer's ([`TauCeti.exists_mem_convexHull_biUnion_ball_inter`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KakutaniFixedPoint.html#TauCeti.exists_mem_convexHull_biUnion_ball_inter)).

### Roadmap coverage

Every layer is done: 1.1 in Layer 1, 2.1 and 2.2 in Layer 2, 3.1 in Layer 3, 4.1–4.3 in Layer 4, and 5.1 and 5.2 in Layer 5. The worked examples are all in place: `x ↦ [0, x]`, the budget correspondence with value `min(1, 1/p)`, Kakutani's example on the square, and Brouwer's theorem recovered from Ky Fan's inequality. The checks of 5.2 are in place too: equilibria are not unique in the coordination game, a pursuit game shows that quasiconcavity is needed, and single-player games show that continuity and compactness are needed. Every hypothesis of the theorems in Layers 1 through 4 also has its counterexample. The index has no entries for a few trivial checks:

- the empty-valued example of 1.1;
- Brouwer's theorem as the single-valued case of Kakutani's;
- the empty correspondence in 3.1;
- the game with no players in 5.1.

## The frontier

- **The Debreu–Glicksberg–Fan theorem by the planned route.** The README's route goes through best-reply correspondences, Berge's theorem and Kakutani's theorem, and all its ingredients now exist, including convexity of best replies. The theorem is already proved by another route, so this is optional.
- **The remaining trivial checks.** These are the empty-valued closed-graph example, the single-valued and empty cases of Kakutani's theorem, and the game with no players. Each is a short exercise with the existing definitions.
