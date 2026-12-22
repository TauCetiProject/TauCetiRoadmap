<!--tauceti-status:v1 {"roadmap":"PerfectAndChordalGraphs","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the perfect graph theorem isPerfect_compl_iff (4.2) and Lovász's α·ω characterization (4.3); the replication lemma (4.1) is done","state":"partial"}],"readme_sha":"8e9549d7fe89b770475b6866eb8fb849e489b75710c150db3a3d884b8ae872e1","roadmap":"PerfectAndChordalGraphs","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: PerfectAndChordalGraphs

This file documents the status of the PerfectAndChordalGraphs roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–3 are done: the structure theory of chordal graphs, the perfection of chordal graphs, and the perfection of comparability graphs and interval graphs. Layer 4 is partial. The replication lemma is proved, but the perfect graph theorem and Lovász's α·ω characterization are not.

### Named results

- **The theorem of Fulkerson and Gross**: a finite graph is chordal exactly when it has a perfect elimination ordering, one in which the later neighbours of each vertex are pairwise adjacent ([`isChordal_iff_exists_isPerfectEliminationOrder`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Elimination/Order.html#SimpleGraph.isChordal_iff_exists_isPerfectEliminationOrder)).
- **Chordal graphs are perfect**: greedy colouring along a perfect elimination ordering uses only ω colours on every finite induced subgraph ([`IsChordal.isPerfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Chordal.html#SimpleGraph.IsChordal.isPerfect)).
- **Dirac's separator theorem**: a graph is chordal exactly when every minimal separator of two of its vertices is a clique. No finiteness is assumed, and the theorem underlies Dirac's simplicial vertex theorem ([`isChordal_iff_forall_isMinimalSeparator_isClique`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Separator.html#SimpleGraph.isChordal_iff_forall_isMinimalSeparator_isClique)).
- **Comparability graphs and their complements are perfect**: the complement case is Dilworth's result, proved independently of the perfect graph theorem ([`IsComparabilityGraph.isPerfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Comparability.html#SimpleGraph.IsComparabilityGraph.isPerfect), [`IsComparabilityGraph.isPerfect_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Comparability.html#SimpleGraph.IsComparabilityGraph.isPerfect_compl)).
- **Interval graphs are chordal, with comparability complements**: the intersection graph of order-connected sets in a linear order has no induced cycle of length four or more, and its complement is a comparability graph ([`isChordal_intersectionGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/IntervalGraph.html#SimpleGraph.isChordal_intersectionGraph), [`isComparabilityGraph_compl_intersectionGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/IntervalGraph.html#SimpleGraph.isComparabilityGraph_compl_intersectionGraph)).

### Notable definitions and infrastructure

- **Perfection through finite induced subgraphs**: [`IsPerfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Basic.html#SimpleGraph.IsPerfect) needs no finiteness of the graph. It is closed under induced subgraphs and isomorphism, and [a cycle is perfect exactly when it is even or has at most three vertices](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Basic.html#SimpleGraph.isPerfect_cycleGraph_iff). This definition is all that Layer 4 uses from Layer 2.
- **Perfect elimination orderings**: [`IsPerfectEliminationOrder`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Elimination/Order.html#SimpleGraph.IsPerfectEliminationOrder) is stated for a bijection with `Fin n`. It connects the chordality theorems to colouring, through [the ω-colourability of a graph with such an ordering](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Elimination/Order.html#SimpleGraph.IsPerfectEliminationOrder.colorable_cliqueNum).
- **Vertex replication and Lovász's replication lemma**: [`replicate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Replicate.html#SimpleGraph.replicate) doubles one vertex on `Option V`, and [replicating a vertex of a perfect graph keeps it perfect](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Replicate.html#SimpleGraph.IsPerfect.replicate). Graph embeddings extend across the construction, which makes this the first step toward the perfect graph theorem.

### Roadmap coverage

Layers 1, 2 and 3 are done. Layer 1 has the definitions (1.1), both Dirac theorems (1.2, 1.3), including [the existence of two nonadjacent simplicial vertices](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Simplicial.html#SimpleGraph.IsChordal.exists_isSimplicial_not_adj), and the Fulkerson-Gross theorem (1.4). Layer 2 has the definition of perfection (2.1) and the perfection of chordal graphs (2.2). Layer 3 has comparability graphs and the perfection of both them and their complements (3.1, 3.2), and both interval-graph statements of 3.3. Layer 4 is partial: the replication lemma (4.1) is proved, while the perfect graph theorem (4.2) and Lovász's characterization (4.3) are not in the tree.

## The frontier

- **The perfect graph theorem (4.2)**: prove that `Gᶜ` is perfect exactly when `G` is. The replication lemma it rests on is in place. What remains is the covering argument: replicate vertices repeatedly to get one disjoint copy of each maximum independent set, find a maximum clique that meets them all, and then cover the graph by α(G) cliques.
- **Lovász's α·ω characterization (4.3)**: prove that `G` is perfect exactly when every finite set `s` satisfies `#s ≤ α(G[s])·ω(G[s])`, using Gasparian's rank argument with incidence matrices. It needs only the definition of perfection, so it can proceed in parallel with 4.2, and it would give a second proof of 4.2.
- **Perfection of interval graphs as a stated result**: this is not a separate roadmap target, and it is not stated on its own. It is one line from [`isChordal_intersectionGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/IntervalGraph.html#SimpleGraph.isChordal_intersectionGraph) and [`IsChordal.isPerfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Chordal.html#SimpleGraph.IsChordal.isPerfect), and it would complete the headline statement that interval graphs are perfect.
