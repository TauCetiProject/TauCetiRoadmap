<!--tauceti-status:v1 {"roadmap":"KakutaniFixedPointAndContinuousGames","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the argmax correspondence (2.1) and Berge's maximum theorem (2.2)","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the Knaster-Kuratowski-Mazurkiewicz lemma, Fan's form of it and Ky Fan's minimax inequality","state":"untouched"},{"id":"Layer 5","remaining":"IsPureNashEquilibrium and the Debreu-Glicksberg-Fan theorem; needs Layer 2","state":"untouched"}],"readme_sha":"ca53c21bae4daa20008e49da0cb92a8ccdae90959e0f9c10ac09b70b6a9d9a68","roadmap":"KakutaniFixedPointAndContinuousGames","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: KakutaniFixedPointAndContinuousGames

This file documents the status of the KakutaniFixedPointAndContinuousGames roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Kakutani's fixed-point theorem (Layer 3) and the closed graph theorem for correspondences (Layer 1) are proved. Berge's maximum theorem (Layer 2), the intersection theorems with Ky Fan's minimax inequality (Layer 4) and the Debreu–Glicksberg–Fan theorem on pure equilibria (Layer 5) have not begun.

### Named results

- **Kakutani's fixed-point theorem** — if each point of a nonempty compact convex set `K` is sent to a nonempty convex subset of `K`, and the graph over `K` is closed, then some point lies in its own value ([`TauCeti.kakutani_fixedPoint`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KakutaniFixedPoint.html#TauCeti.kakutani_fixedPoint)).
- **The closed graph theorem for correspondences** — into a compact regular space, which covers every compact Hausdorff space, a correspondence has a closed graph exactly when it is upper hemicontinuous with closed values ([`TauCeti.isClosed_graph_iff_upperHemicontinuous`](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/ClosedGraph.html#TauCeti.isClosed_graph_iff_upperHemicontinuous)).

### Notable definitions and infrastructure

- **Approximate fixed points of a correspondence.** For every ε > 0, some point of `K` lies in the convex hull of the values taken within ε of it. This is the finite-approximation step that reduces Kakutani's theorem to Brouwer's ([`TauCeti.exists_mem_convexHull_biUnion_ball_inter`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KakutaniFixedPoint.html#TauCeti.exists_mem_convexHull_biUnion_ball_inter)).
- **The two halves of the closed graph theorem.** A closed graph into a compact space gives upper hemicontinuity, and the pointwise version only needs the values near the point to stay in a fixed compact set ([`TauCeti.upperHemicontinuousAt_of_isClosed_graph`](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/ClosedGraph.html#TauCeti.upperHemicontinuousAt_of_isClosed_graph)). Conversely, upper hemicontinuity with closed values gives a closed graph into a regular space ([`UpperHemicontinuous.isClosed_graph`](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/ClosedGraph.html#UpperHemicontinuous.isClosed_graph)). Layer 5 needs exactly this translation to turn best-reply correspondences into closed-graph inputs for Kakutani.

### Roadmap coverage

Layers 1 and 3 are done: their single milestones, 1.1 and 3.1, are proved. Layers 2, 4 and 5 are untouched. Nothing from the argmax correspondence or Berge's theorem, the Knaster–Kuratowski–Mazurkiewicz lemma, Fan's form of it, Ky Fan's inequality, or pure Nash equilibria has landed.

## The frontier

- **Berge's maximum theorem (2.1, 2.2).** Define the argmax correspondence, then prove that the value function is continuous, and the argmax upper hemicontinuous, at a point where the constraint correspondence is upper and lower hemicontinuous with nonempty compact values. Nothing it depends on is missing.
- **The Knaster–Kuratowski–Mazurkiewicz lemma (4.1).** Layer 4 depends on no other layer, so this can start now. Its route uses a partition of unity and Tau Ceti's Brouwer theorem on a finite-dimensional span.
- **Fan's lemma and Ky Fan's minimax inequality (4.2, 4.3).** Both follow from 4.1: the first by a finite-intersection argument inside a compact value, the second by applying Fan's lemma to the sublevel sets.
- **Pure Nash equilibria and the Debreu–Glicksberg–Fan theorem (5.1, 5.2).** Defining the equilibrium can happen now. The existence theorem waits only on Berge's theorem, since the closed graph theorem and Kakutani's theorem it also uses are in place.
