<!--tauceti-status:v1 {"roadmap":"SpanningTreesAndShortestPaths","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the 2.4 corollary that a minimum spanning forest minimises the largest edge weight among all spanning forests","state":"partial"},{"id":"Layer 3","remaining":"the Dijkstra invariant (3.5) and agreement of IsDist with the hop distance positiveEDist (3.1)","state":"partial"},{"id":"Layer 4","remaining":"Euler's theorem, closed and open forms (4.1)","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"8be61a895df781297aa85e2bbdb78ce07e05f72476dfad8e6832c03c0001eed9","roadmap":"SpanningTreesAndShortestPaths","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: SpanningTreesAndShortestPaths

This file documents the status of the SpanningTreesAndShortestPaths roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Spanning forests (Layer 1) are done. Minimum spanning forests (Layer 2) are done except for one corollary of the minimax property. Shortest walks (Layer 3) are done apart from the Dijkstra invariant and agreement with the hop distance. In Layer 4, Veblen's theorem is proved and Euler's theorem is not. The counting of labelled trees (Layer 5) has not begun.

### Named results

- **The greedy theorem** — every colouring built by Tarjan's blue and red rules extends to a minimum spanning forest containing all blue and no red edges ([`GreedyColoring.exists_isMinSpanningForest`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Greedy/Optimality.html#SimpleGraph.GreedyColoring.exists_isMinSpanningForest)). Some rule always applies while an edge is uncoloured ([`exists_step`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Greedy/Progress.html#SimpleGraph.GreedyColoring.exists_step)), and once every edge is coloured, the blue edges form a minimum spanning forest.
- **Kruskal's theorem** — for a strict total order on edges that puts lighter edges first, Kruskal's forest is a minimum spanning forest ([`isMinSpanningForest_kruskalForest`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Kruskal.html#SimpleGraph.isMinSpanningForest_kruskalForest)). The cycle and cut optimality criteria ([`isMinSpanningForest_iff_cycle`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Optimality.html#SimpleGraph.isMinSpanningForest_iff_cycle)) sit underneath.
- **Shortest-walk duality** — a finite directed multigraph has a potential exactly when no closed walk is negative ([`exists_isPotential_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Potential.html#TauCeti.exists_isPotential_iff)). For weights in an ordered group, the shortest-walk weight is the greatest rise of a potential.
- **Shortest-path trees and min-plus powers** — without negative closed walks through vertices reachable from `s`, one set of arrows carries a unique, shortest walk from `s` to every reachable vertex ([`exists_shortestPathTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/WeightedDistance/ShortestPathTree.html#TauCeti.exists_shortestPathTree)). Entries of the powers of `1 + arcMatrix w` are least weights of walks with boundedly many arrows, and they detect negative closed walks ([`one_add_arcMatrix_pow_card_eq_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/WeightedDistance/MinPlus.html#TauCeti.one_add_arcMatrix_pow_card_eq_iff)).
- **Veblen's theorem** — a finite simple graph has all degrees even exactly when its edge set is a disjoint union of cycle edge sets ([`forall_even_degree_iff_exists_cycle_partition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/EvenDegree.html#SimpleGraph.forall_even_degree_iff_exists_cycle_partition)).

### Notable definitions and infrastructure

- **Spanning forests** ([`IsSpanningForest`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SpanningForest.html#SimpleGraph.IsSpanningForest)) — acyclic subgraphs with the reachability of the ambient graph, so every statement covers disconnected graphs. The symmetric exchange property ([`exists_symm_exchange`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SpanningForest.html#SimpleGraph.IsSpanningForest.exists_symm_exchange)) drives every comparison of two forests in Layer 2.
- **Distance as a relation** ([`IsDist`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/WeightedDistance/Basic.html#TauCeti.IsDist)) — valued in `WithTop R`, so a negative loop leaves no distance at all rather than a junk infimum. The Bellman equations ([`IsBellman`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Bellman.html#TauCeti.IsBellman)) have the distances as their greatest solution, and as their only one when closed walks of positive length are positive.
- **The min-plus matrix** ([`arcMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/WeightedDistance/MinPlus.html#TauCeti.arcMatrix)) — arrow weights as a matrix over Mathlib's `MinTropical (WithTop R)`, so the Bellman-Ford relaxation becomes matrix multiplication.

### Roadmap coverage

- **Layer 1** is done. The worked example on the complete graph on four vertices is not established here.
- **Layer 2** is done except for one corollary. Sections 2.1–2.6 are in place, including the minimax property of forest paths ([`exists_le_of_mem_edges`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MinSpanningForest/Minimax.html#SimpleGraph.IsMinSpanningForest.exists_le_of_mem_edges)). The corollary that a minimum spanning forest minimises the largest edge weight among all spanning forests has not been found as a separate statement.
- **Layer 3** is partial. Sections 3.1–3.4, 3.6 and 3.7 are done. The Dijkstra invariant (3.5) and the agreement of `IsDist` with the hop distance `positiveEDist` (the last bullet of 3.1) are not established.
- **Layer 4** is partial: Veblen's theorem (4.2) is proved, and neither half of Euler's theorem (4.1) is.
- **Layer 5** is untouched.

## The frontier

- **The Dijkstra invariant** — `isDist_eq_add_of_min_leaving` (3.5): for nonnegative weights, the lightest arrow leaving a settled set containing the source gives the distance to its head. It needs only the distance API of 3.1, which is in place.
- **Euler's theorem** — the closed form `exists_isEulerian_circuit_iff` and the trail form for two odd vertices (4.1). The README's route works with closed trails and degree parity. The parity lemmas for deleting the edges of a closed trail landed with Veblen's theorem.
- **Agreement with the hop distance** — for the constant weight `1` on arrows of positive capacity, `IsDist` holds at `positiveEDist`. A lemma comparing walk weights in that subfamily and in the full family is in place ([`walkWeight_mapPath_incl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/WeightedDistance/Basic.html#TauCeti.PositiveHom.walkWeight_mapPath_incl)).
- **The minimax corollary for spanning forests** — that every edge of a minimum spanning forest weighs at most some edge of any other spanning forest. It should follow from the path form already proved.
- **The Prüfer correspondence and Cayley's formula** — Layer 5 depends on no other layer and nothing for it has landed.
