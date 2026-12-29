<!--tauceti-status:v1 {"roadmap":"KakutaniFixedPointAndContinuousGames","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"optional: the counterexamples of the 5.2 checks, and a proof of the existence theorem through Berge's theorem as the README planned","state":"done"}],"readme_sha":"ca53c21bae4daa20008e49da0cb92a8ccdae90959e0f9c10ac09b70b6a9d9a68","roadmap":"KakutaniFixedPointAndContinuousGames","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: KakutaniFixedPointAndContinuousGames

This file documents the status of the KakutaniFixedPointAndContinuousGames roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done. The closed graph theorem, Berge's maximum theorem, Kakutani's fixed-point theorem, the Knaster–Kuratowski–Mazurkiewicz lemma with Ky Fan's minimax inequality, and the Debreu–Glicksberg–Fan theorem on pure equilibria are all proved. What remains are a few of the README's worked examples, plus an optional rerouting of the equilibrium theorem through Berge's theorem.

### Named results

- **The Debreu–Glicksberg–Fan theorem** — a game with finitely many players has a pure Nash equilibrium when each strategy set is nonempty and compact, the payoffs are continuous on profiles, and each payoff is quasiconcave in the player's own strategy ([`TauCeti.exists_isPureNashEquilibrium`](https://taucetiproject.org/docs/TauCeti/GameTheory/PureNash/Existence.html#TauCeti.exists_isPureNashEquilibrium)).
- **Kakutani's fixed-point theorem** — a correspondence that sends each point of a nonempty compact convex set to a nonempty convex subset of it, with a closed graph, has a point lying in its own value ([`TauCeti.kakutani_fixedPoint`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KakutaniFixedPoint.html#TauCeti.kakutani_fixedPoint)).
- **Berge's maximum theorem** — at a point where the constraint correspondence is upper and lower hemicontinuous with nonempty compact values, and the payoff is continuous on its graph, the maximum value is continuous and the maximizers form an upper hemicontinuous correspondence with a nonempty compact value. It is proved in the topological form ([`TauCeti.berge_maximum_theorem`](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/Berge.html#TauCeti.berge_maximum_theorem)).
- **Ky Fan's minimax inequality** — if `f(x, y)` is lower semicontinuous in `y`, quasiconcave in `x` and nonpositive on the diagonal of a compact set `K`, then some `y ∈ K` has `f(x, y) ≤ 0` against every `x ∈ K` ([`TauCeti.kyFan_minimax_inequality`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KnasterKuratowskiMazurkiewicz.html#TauCeti.kyFan_minimax_inequality)). It is derived from [Fan's form](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KnasterKuratowskiMazurkiewicz.html#TauCeti.fan_kkm) of [the lemma of Knaster, Kuratowski and Mazurkiewicz](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KnasterKuratowskiMazurkiewicz.html#TauCeti.knaster_kuratowski_mazurkiewicz).
- **The closed graph theorem for correspondences** — into a compact regular space, and so into any compact Hausdorff space, a correspondence has a closed graph exactly when it is upper hemicontinuous with closed values ([`TauCeti.isClosed_graph_iff_upperHemicontinuous`](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/ClosedGraph.html#TauCeti.isClosed_graph_iff_upperHemicontinuous)).

### Notable definitions and infrastructure

- **The argmax correspondence.** The maximizers of a payoff over a feasible set, as a set-valued function of the parameter. It is nonempty and compact for an upper semicontinuous payoff on a nonempty compact fibre, and it is the superlevel set at the supremum whenever the payoffs are bounded above. This is the object Berge's theorem controls ([`TauCeti.argmaxCorr`](https://taucetiproject.org/docs/TauCeti/Order/Filter/Extr.html#TauCeti.argmaxCorr)).
- **Pure Nash equilibria.** A profile is an equilibrium when every strategy is feasible and no feasible unilateral deviation helps the deviating player. It comes with the Cournot duopoly's unique equilibrium at `(1/3, 1/3)` and the absence of a pure equilibrium in matching pennies ([`TauCeti.IsPureNashEquilibrium`](https://taucetiproject.org/docs/TauCeti/GameTheory/PureNash.html#TauCeti.IsPureNashEquilibrium)).
- **Approximate fixed points of a correspondence.** For every ε > 0, some point of `K` lies in the convex hull of the values taken within ε of it. This is the step that reduces Kakutani's theorem to Brouwer's ([`TauCeti.exists_mem_convexHull_biUnion_ball_inter`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KakutaniFixedPoint.html#TauCeti.exists_mem_convexHull_biUnion_ball_inter)).

### Roadmap coverage

Every layer is done: the closed graph theorem (1.1), the argmax correspondence and Berge's theorem (2.1, 2.2), Kakutani's theorem (3.1), the KKM lemma, Fan's form and Ky Fan's inequality (4.1–4.3), and pure equilibria with the Debreu–Glicksberg–Fan theorem (5.1, 5.2). Most of the README's checks are formalized as counterexamples: the hypotheses of the closed graph theorem, of Berge's theorem, of Kakutani's theorem and of each Layer 4 result. Layer 4 also has Ky Fan's section lemma, the indicator case of the minimax inequality. The equilibrium theorem was proved without Berge's theorem, and is not stated as a consequence of it.

## The frontier

- **The checks of 5.2.** The README's counterexamples for the Debreu–Glicksberg–Fan theorem are not in the tree index: non-unique equilibria for `u i s = s 1 s 2 − (s i)²/2`, and games showing that quasiconcavity, continuity and compactness are each needed. All the definitions they need are in place.
- **The remaining worked examples.** Three README examples were not found in the index: the budget correspondence `p ↦ {y ∈ [0, 1] | p y ≤ 1}` with value `min(1, 1/p)` for Berge's theorem, Kakutani's example on `[0, 1]²`, and the derivation of a Brouwer fixed point from Ky Fan's inequality.
- **The Debreu–Glicksberg–Fan theorem by the planned route.** Berge's theorem and the closed graph theorem are now both available, so the roadmap's intended proof, by best-reply correspondences and Kakutani's theorem, could be carried out. This is optional, since the theorem is already proved.
