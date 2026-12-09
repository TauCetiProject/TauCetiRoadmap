<!--tauceti-status:v1 {"roadmap":"SpanningTreesAndShortestPaths","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the greedy theorem (2.5) and Kruskal's forest (2.6); the spanning-forest form of the minimax corollary is not seen separately","state":"partial"},{"id":"Layer 3","remaining":"hop-distance agreement in 3.1; Bellman equations, Dijkstra invariant, shortest-path trees and min-plus powers (3.4-3.7)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"8be61a895df781297aa85e2bbdb78ce07e05f72476dfad8e6832c03c0001eed9","roadmap":"SpanningTreesAndShortestPaths","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpanningTreesAndShortestPaths

This file documents the status of the SpanningTreesAndShortestPaths roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Spanning forests and exchange (Layer 1) are done. The minimum-spanning-forest theory of Layer 2 is done up to its two summits, the greedy theorem and Kruskal's forest. Layer 3 covers walk weights, distances, the existence of shortest paths, and potentials with duality. The Bellman equations, the Dijkstra invariant, shortest-path trees and min-plus powers have not started. Euler's theorem (Layer 4) and the counting of labelled trees (Layer 5) have not begun.

### Named results

- **The optimality criteria for minimum spanning forests** — for weights in a linearly ordered cancellative commutative monoid, a spanning forest has minimum weight exactly when each edge of the graph weighs at least as much as every edge on the forest path between its ends ([`isMinSpanningForest_iff_cycle`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Optimality.html#SimpleGraph.isMinSpanningForest_iff_cycle)). Equivalently, every forest edge is a lightest edge across the cut its deletion opens ([`isMinSpanningForest_iff_cut`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Optimality.html#SimpleGraph.isMinSpanningForest_iff_cut)). Without cancellation the two conditions remain equivalent and sufficient.
- **The symmetric exchange property** — for spanning forests `F`, `F'` and an edge `e` of `F'` outside `F`, some edge `f` of `F` outside `F'` can be swapped both ways and still give spanning forests ([`exists_symm_exchange`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SpanningForest.html#SimpleGraph.IsSpanningForest.exists_symm_exchange)). This is the engine behind every comparison of two forests in Layer 2.
- **Uniqueness of the minimum spanning forest** — weights that are injective on the edges force a unique minimum spanning forest ([`eq_of_injOn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Weights.html#SimpleGraph.IsMinSpanningForest.eq_of_injOn)). In general, any two minimum spanning forests have the same number of edges of each weight ([`ncard_weight_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Weights.html#SimpleGraph.IsMinSpanningForest.ncard_weight_eq)).
- **The existence theorem for potentials** — a finite directed multigraph has a vertex function rising along each arrow by at most its weight exactly when no closed walk has negative weight ([`exists_isPotential_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Potential.html#TauCeti.exists_isPotential_iff)).
- **Shortest-walk duality** — for a conservative weight in a linearly ordered commutative group, the weight of a shortest walk from `s` to `t` is the greatest rise `y t − y s` of a potential ([`isGreatest_isPotential_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Potential.html#TauCeti.isGreatest_isPotential_sub)).

### Notable definitions and infrastructure

- **Spanning forests** ([`IsSpanningForest`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SpanningForest.html#SimpleGraph.IsSpanningForest)) — acyclic subgraphs with the reachability of the ambient graph. Every statement therefore covers disconnected graphs, and specialises to spanning trees when the graph is connected.
- **Distance as a relation** ([`IsDist`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/WeightedDistance.html#TauCeti.IsDist)) — the least element of `⊤` together with the walk weights, valued in `WithTop R`. A negative loop leaves no distance at all instead of a junk infimum, and every pair has a distance exactly when the weight is conservative ([`forall_exists_isDist_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/WeightedDistance.html#TauCeti.forall_exists_isDist_iff)).
- **Greedy colourings** ([`GreedyColoring`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Greedy.html#SimpleGraph.GreedyColoring)) — Tarjan's blue and red rules as an inductive relation. Its blue edges are proved to form an acyclic graph disjoint from the red ones, which sets up the greedy theorem.

### Roadmap coverage

- **Layer 1** is done: the edge count `|V| − c`, unique forest paths, the exchange criterion and symmetric exchange. The worked example on the complete graph on four vertices is not established here.
- **Layer 2** is partial. Sections 2.1–2.4 are in place: total weight, existence of minimum spanning forests, the cut and cycle properties in both forms, the optimality criteria, uniqueness, and the minimax property of forest paths. The corollary that a minimum spanning forest minimises the largest edge weight among all spanning forests was not seen as a separate statement. Section 2.5 has only the greedy colouring relation and its basic invariants, and 2.6 has not started.
- **Layer 3** is partial. Sections 3.1–3.3 are done except for the agreement with the hop distance `positiveEDist`. Sections 3.4–3.7 have not started.
- **Layers 4 and 5** have not started.

## The frontier

- **The greedy theorem** — `GreedyColouring.exists_isMinSpanningForest`, together with the statements that some rule always applies to an uncoloured edge and that a complete colouring's blue edges form a minimum spanning forest. The exchange machinery it needs is already in place.
- **Kruskal's forest** — define `kruskalForest`, show that it is the unique spanning forest under the tie-broken path condition, and prove `isMinSpanningForest_kruskalForest` and `kruskalForest_adj_of_cut`. Its prerequisite, the cycle criterion of 2.3, is done.
- **The Bellman equations and the Dijkstra invariant** — sections 3.4 and 3.5 need only the walk-weight and distance API of 3.1, which is complete.
- **Shortest-path trees and min-plus matrix powers** — sections 3.6 and 3.7 rest on 3.1 and 3.2, both done, plus Mathlib's `MinTropical` for the matrices.
- **Euler's theorem and Cayley's formula** — Layers 4 and 5 are independent of everything above and are untouched: sufficiency in Euler's theorem with Veblen's decomposition, and the Prüfer correspondence with the two tree counts.
