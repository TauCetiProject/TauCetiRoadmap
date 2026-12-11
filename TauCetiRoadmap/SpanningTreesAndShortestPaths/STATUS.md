<!--tauceti-status:v1 {"roadmap":"SpanningTreesAndShortestPaths","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c","ts":"2026-12-10T06:04:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the 2.5 statement that some rule applies to an uncoloured edge; the spanning-forest form of the minimax corollary is not seen separately","state":"partial"},{"id":"Layer 3","remaining":"hop-distance agreement in 3.1; the Dijkstra invariant, shortest-path trees and min-plus powers (3.5-3.7)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"8be61a895df781297aa85e2bbdb78ce07e05f72476dfad8e6832c03c0001eed9","roadmap":"SpanningTreesAndShortestPaths","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c"}-->
# Status: SpanningTreesAndShortestPaths

This file documents the status of the SpanningTreesAndShortestPaths roadmap up until `8794d86` (2026-12-10T06:04:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Spanning forests and exchange (Layer 1) are done. Minimum spanning forests (Layer 2) are done up to two loose ends, and both summits are proved: the greedy theorem and Kruskal's forest. Layer 3 runs through the Bellman equations; the Dijkstra invariant, shortest-path trees and min-plus powers have not started. Euler's theorem (Layer 4) and the counting of labelled trees (Layer 5) have not begun.

### Named results

- **The greedy theorem** — every colouring built by Tarjan's blue rule (a lightest edge leaving a set no blue edge leaves) and red rule (a heaviest uncoloured edge of a cycle without red edges) extends to a minimum spanning forest containing all blue and no red edges ([`GreedyColoring.exists_isMinSpanningForest`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Greedy/Optimality.html#SimpleGraph.GreedyColoring.exists_isMinSpanningForest)). Once every edge is coloured, the blue edges form a minimum spanning forest ([`isMinSpanningForest_fromEdgeSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Greedy/Optimality.html#SimpleGraph.GreedyColoring.isMinSpanningForest_fromEdgeSet)).
- **Kruskal's theorem** — on a finite vertex type, for a strict total order on edges that puts lighter edges before heavier ones, Kruskal's forest is a minimum spanning forest ([`isMinSpanningForest_kruskalForest`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Kruskal.html#SimpleGraph.isMinSpanningForest_kruskalForest)).
- **The optimality criteria for minimum spanning forests** — for weights in a linearly ordered cancellative commutative monoid, a spanning forest has minimum weight exactly when each edge of the graph weighs at least as much as every edge on the forest path between its ends ([`isMinSpanningForest_iff_cycle`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Optimality.html#SimpleGraph.isMinSpanningForest_iff_cycle)), and equivalently when every forest edge is a lightest edge across the cut its deletion opens ([`isMinSpanningForest_iff_cut`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Optimality.html#SimpleGraph.isMinSpanningForest_iff_cut)).
- **Shortest-walk duality** — a finite directed multigraph has a potential exactly when no closed walk is negative ([`exists_isPotential_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Potential.html#TauCeti.exists_isPotential_iff)), and for a conservative weight in an ordered group the weight of a shortest walk from `s` to `t` is the greatest rise `y t − y s` of a potential ([`isGreatest_isPotential_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Potential.html#TauCeti.isGreatest_isPotential_sub)).
- **Uniqueness for the Bellman equations** — on finitely many vertices, if every closed walk of positive length has positive weight, every solution of the Bellman equations at `s` is the distance from `s` ([`IsBellman.isDist`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Bellman.html#TauCeti.IsBellman.isDist)). Without that hypothesis the distances, when they exist, are still the greatest solution ([`isGreatest_isBellman`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Bellman.html#TauCeti.isGreatest_isBellman)).

### Notable definitions and infrastructure

- **Spanning forests** ([`IsSpanningForest`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SpanningForest.html#SimpleGraph.IsSpanningForest)) — acyclic subgraphs with the reachability of the ambient graph, so every statement covers disconnected graphs. The symmetric exchange property ([`exists_symm_exchange`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SpanningForest.html#SimpleGraph.IsSpanningForest.exists_symm_exchange)) drives every comparison of two forests in Layer 2.
- **Kruskal's forest** ([`kruskalForest`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Kruskal.html#SimpleGraph.kruskalForest)) — the edges whose ends are not joined by earlier edges in a given order. For a well-order it is the unique spanning forest whose paths use only edges earlier than the edge they bypass ([`eq_kruskalForest_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Kruskal.html#SimpleGraph.IsSpanningForest.eq_kruskalForest_iff)). Its tie-broken cut property ([`kruskalForest_adj_of_cut`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Kruskal.html#SimpleGraph.kruskalForest_adj_of_cut)) needs neither finiteness nor weights, so Borůvka's simultaneous choices all land in one forest.
- **Distance as a relation** ([`IsDist`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/WeightedDistance.html#TauCeti.IsDist)) — valued in `WithTop R`, so a negative loop leaves no distance at all rather than a junk infimum. Every pair has a distance exactly when the weight is conservative ([`forall_exists_isDist_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/WeightedDistance.html#TauCeti.forall_exists_isDist_iff)).

### Roadmap coverage

- **Layer 1** is done. The worked example on the complete graph on four vertices is not established here.
- **Layer 2** is partial, with only two items missing. Sections 2.1–2.4 and 2.6 are in place, and 2.5 has the greedy theorem and the completed-colouring corollary. Two statements have not been seen: that some rule always applies to an uncoloured edge (2.5), and the corollary of 2.4 that a minimum spanning forest minimises the largest edge weight among all spanning forests.
- **Layer 3** is partial. Sections 3.1–3.4 are done, except that 3.1's agreement with the hop distance `positiveEDist` is not established. Sections 3.5–3.7 have not started.
- **Layers 4 and 5** are untouched.

## The frontier

- **Finishing the greedy theorem's section** — prove that whenever some edge is uncoloured, one of the two rules applies to some uncoloured edge. Everything else in 2.5 is done.
- **The Dijkstra invariant** — `isDist_eq_add_of_min_leaving` (3.5) needs only the distance API of 3.1, which is in place.
- **Shortest-path trees and min-plus matrix powers** — 3.6 and 3.7 rest on 3.1 and 3.2, both done, plus Mathlib's `MinTropical` for the matrices.
- **Agreement with the hop distance** — the last bullet of 3.1, relating `IsDist` for the constant weight `1` to `positiveEDist`.
- **Euler's theorem and Cayley's formula** — Layers 4 and 5 depend on no other layer and are untouched: sufficiency in Euler's theorem with Veblen's decomposition, and the Prüfer correspondence with the two tree counts.
