<!--tauceti-status:v1 {"roadmap":"GraphSearchStructure","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the existence theorem exists_isDFSForest_rootsByKey for finite vertex sets (1.4)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the converse of SimpleGraph.Colorable.dist_ne_of_adj (parity-of-distance colouring) and the stated equivalence isBipartite_iff_forall_adj_dist_ne","state":"partial"}],"readme_sha":"7e007bc83013bd2c5cffe820144539a1ed5185e5f9c52ad23642f5457962a97c","roadmap":"GraphSearchStructure","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: GraphSearchStructure

This file documents the status of the GraphSearchStructure roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The directed theory is complete: every depth-first forest has the parenthesis, white-path and arc-classification theorems, and Layer 3 is done through the Kosaraju–Sharir and Tarjan theorems. Layer 1 lacks only its existence theorem. The undirected layer on cut vertices and bridges has not begun. The bipartiteness criterion of Layer 5 is not stated as such, but one direction of it exists elsewhere in the library.

### Named results

- **The Kosaraju–Sharir theorem**: take a second depth-first forest of the reversed quiver, each of whose roots is the remaining vertex that finished last in the first forest. Its trees are exactly the strongly connected components ([`IsDFSForest.isAncestor_iff_mk_eq_of_rootsByKey`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Components.html#TauCeti.IsDFSForest.isAncestor_iff_mk_eq_of_rootsByKey)).
- **Tarjan's low-link criterion** (Erickson, Lemma 6.4): a vertex is the first one discovered in a sink component exactly when its low-link value equals its discovery time and every proper descendant's is strictly smaller ([`IsDFSForest.isMax_and_le_iff_lowLink`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Components.html#TauCeti.IsDFSForest.isMax_and_le_iff_lowLink)).
- **The parenthesis and white-path theorems**: `u` is an ancestor of `v` exactly when the time interval of `v` lies inside that of `u` ([`IsDFSForest.isAncestor_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.IsDFSForest.isAncestor_iff)). It is also exactly when a path of arcs leads from `u` to `v` through vertices not yet discovered when `u` is ([`IsDFSForest.isAncestor_iff_reflTransGen`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.IsDFSForest.isAncestor_iff_reflTransGen)).
- **Finishing times reverse the order of components**: if one component lies strictly below another, some vertex of the lower one finishes after every vertex of the upper. The Kosaraju–Sharir proof runs on it ([`IsDFSForest.exists_forall_post_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Components.html#TauCeti.IsDFSForest.exists_forall_post_lt)).
- **Acyclicity by finishing times**: a quiver has no directed cycle exactly when finishing times strictly decrease along every arrow. Loops count as cycles ([`IsDFSForest.isAcyclic_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Acyclic.html#TauCeti.IsDFSForest.isAcyclic_iff)).

### Notable definitions and infrastructure

- **Depth-first forests as a specification**: [`IsDFSForest`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.IsDFSForest) packages discovery times, finishing times and a parent map satisfying six axioms. Every theorem is therefore about all forests rather than about a search procedure, and none needs finiteness.
- **Roots by priority**: [`RootsByKey`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.RootsByKey) says that each new tree starts at an undiscovered vertex of largest key. This is how the Kosaraju–Sharir theorem states its root order, and the existence theorem will produce forests that satisfy it.
- **Low-link values**: [`lowLink`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.lowLink) is the least discovery time among a vertex and the heads of arcs leaving its subtree. It equals the discovery time exactly when everything reachable from the vertex lies in its subtree ([`IsDFSForest.lowLink_eq_pre_iff_forall_isAncestor`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.IsDFSForest.lowLink_eq_pre_iff_forall_isAncestor)).

### Roadmap coverage

Layers 2 and 3 are done: 2.1–2.3 and 3.1–3.5 are all proved as stated. Layer 1 is done except for the existence theorem 1.4. Ancestors, the axioms and `RootsByKey` are in, but the tree index has no `exists_isDFSForest_rootsByKey` or anything equivalent. Layer 4 is untouched. The index has no normality theorem, no spanning-tree theorem, no low points, and no depth-first criteria for cut vertices or bridges, although the cut-vertex and bridge predicates they would use already exist. Layer 5 is partial. The target `isBipartite_iff_forall_adj_dist_ne` is not in the index. Its forward direction is available as [`SimpleGraph.Colorable.dist_ne_of_adj`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Bipartite/Basic.html#SimpleGraph.Colorable.dist_ne_of_adj): in a two-colourable graph, adjacent vertices lie at different distances from any vertex that reaches them. The converse, colouring by the parity of distance, was not found.

## The frontier

- **Existence of forests (1.4)**: prove that on a finite vertex set every relation has a depth-first forest satisfying `RootsByKey` for any key. This is the last gap in Layers 1–3, and the hypotheses of the Kosaraju–Sharir theorem are only known to be satisfiable once it lands.
- **Bipartiteness by distance layers (5.1)**: prove the converse, that a graph with no edge inside a distance layer is two-coloured by the parity of distance, and combine it with `SimpleGraph.Colorable.dist_ne_of_adj` into the stated equivalence. It depends on no other layer.
- **Normality of undirected forests (4.1)**: in a depth-first forest of a simple graph every edge joins an ancestor to a descendant. It is a short corollary of the arc classification, and it opens the rest of Layer 4.
- **Spanning trees and low points (4.2, 4.3)**: show that the tree edges of a forest of a connected graph form a spanning tree, and define low points on the model of `lowLink`.
- **Cut vertices and bridges (4.4–4.6)**: a root is a cut vertex exactly when it has two children, and any other vertex exactly when some child has low point at least its discovery time. A tree edge is a bridge exactly when the low point of its lower end equals that end's discovery time. These need 4.1–4.3.
