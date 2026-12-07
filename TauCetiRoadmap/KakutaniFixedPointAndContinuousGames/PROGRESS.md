# Progress log: KakutaniFixedPointAndContinuousGames

An append-only record of what landed on the KakutaniFixedPointAndContinuousGames roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"32c6fb682cac22267464185a859a6acc40450264","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#8140","forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#9870"],"roadmap":"KakutaniFixedPointAndContinuousGames","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
## KakutaniFixedPointAndContinuousGames: 2026-11-30 to 2026-12-05 (`32c6fb6` to `1b93b9e`)

[Kakutani's fixed-point theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KakutaniFixedPoint.html#TauCeti.kakutani_fixedPoint) is proved: a correspondence that sends each point of a nonempty compact convex set to a nonempty convex subset of it, with closed graph over the set, has a point lying in its own value (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/9870). The proof goes through an [approximate fixed-point lemma](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KakutaniFixedPoint.html#TauCeti.exists_mem_convexHull_biUnion_ball_inter), which says that for every ε > 0 some point lies in the convex hull of the values taken within ε of it. This is the summit of Layer 3.

Layer 1 is also complete. The [closed graph theorem for correspondences](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/ClosedGraph.html#TauCeti.isClosed_graph_iff_upperHemicontinuous) says that into a compact regular space, and so into any compact Hausdorff space, a correspondence has a closed graph exactly when it is upper hemicontinuous with closed values. That is slightly more general than the Hausdorff codomain the roadmap asked for. Each direction is also available on its own, including a pointwise form that only needs the values to stay in a fixed compact set near the point. Berge's maximum theorem, the Knaster–Kuratowski–Mazurkiewicz lemma with Ky Fan's inequality, and the existence of pure equilibria have not been started.
