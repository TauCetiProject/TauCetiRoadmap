<!--tauceti-status:v1 {"roadmap":"GraphSearchStructure","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the root-priority predicate RootsByKey (1.3) and existence of forests on finite vertex sets (1.4)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the Kosaraju–Sharir theorem (3.4, needs RootsByKey) and Tarjan's low-link criterion (3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"7e007bc83013bd2c5cffe820144539a1ed5185e5f9c52ad23642f5457962a97c","roadmap":"GraphSearchStructure","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: GraphSearchStructure

This file documents the status of the GraphSearchStructure roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every depth-first forest now has the parenthesis, white-path and arc-classification theorems, and Layer 3 has its first three results: acyclicity, components as subtrees, and the ordering of components by finishing time. Still missing are the Kosaraju–Sharir and Tarjan theorems, the root-priority condition and the existence theorem of Layer 1. Nothing has landed for cut vertices, bridges or breadth-first layers.

### Named results

- **The parenthesis theorem**: in a depth-first forest, `u` is an ancestor of `v` exactly when the time interval of `v` lies inside that of `u` ([`IsDFSForest.isAncestor_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.IsDFSForest.isAncestor_iff)).
- **The white-path theorem**: `u` is an ancestor of `v` exactly when a path of arcs leads from `u` to `v` through vertices still undiscovered when `u` is discovered ([`IsDFSForest.isAncestor_iff_reflTransGen`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.IsDFSForest.isAncestor_iff_reflTransGen)).
- **Acyclicity by finishing times**: a quiver has no directed cycle exactly when finishing times strictly decrease along every arrow. Loops count as cycles ([`IsDFSForest.isAcyclic_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Acyclic.html#TauCeti.IsDFSForest.isAcyclic_iff)).
- **Components are subtrees** (Erickson, Lemma 6.2): each strongly connected component contains exactly one vertex with no parent inside it. That vertex is the one discovered first, and it is an ancestor of every vertex of the component ([`IsDFSForest.existsUnique_mk_eq_forall_parent_mk_ne`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Components.html#TauCeti.IsDFSForest.existsUnique_mk_eq_forall_parent_mk_ne)).
- **Finishing times reverse the order of components**: if one component lies strictly below another, some vertex of the lower one finishes after every vertex of the upper. Erickson proves only a special case of this ([`IsDFSForest.exists_forall_post_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Components.html#TauCeti.IsDFSForest.exists_forall_post_lt)).

### Notable definitions and infrastructure

- **Depth-first forests as a specification**: [`IsDFSForest`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.IsDFSForest) packages discovery times, finishing times and a parent map satisfying six axioms. Every theorem is therefore a statement about all forests, not about a search procedure, and needs no finiteness assumption.
- **Ancestry**: [`IsAncestor`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.IsAncestor) is the reflexive-transitive closure of the parent relation. It comes with an induction principle that adds one parent edge at a time, and with antisymmetry inside a forest. When the parent edges are quiver arrows, it yields paths from ancestors to descendants. The component arguments of Layer 3 run on it, and the low-point arguments of Layer 4 will too.
- **An acyclicity criterion for quivers**: [`TauCeti.Quiver.isAcyclic_of_forall_hom_lt`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Acyclic/Basic.html#TauCeti.Quiver.isAcyclic_of_forall_hom_lt) says a quiver is acyclic if some function to a strict order decreases along every arrow. It is usable beyond this roadmap.

### Roadmap coverage

Layer 2 is done: 2.1, 2.2 and 2.3 are all proved as stated. Layer 1 is partial. Ancestors (1.1) and the axioms (1.2) are in, but the tree index has no root-priority predicate `RootsByKey` (1.3) and no existence theorem for finite vertex sets (1.4). Layer 3 is partial. Acyclicity (3.1), components as subtrees (3.2) and the order of finishing times on components (3.3) are proved. The Kosaraju–Sharir theorem (3.4) and Tarjan's low-link criterion (3.5), with its `lowLink` definition, are not in the index. Layers 4 and 5 are untouched: the index has no normality theorem, spanning-tree theorem, low points, cut-vertex or bridge criteria, and no bipartiteness criterion by distance layers.

## The frontier

- **Tarjan's low-link criterion (3.5)**: define `lowLink` and prove that a vertex is the earliest vertex of a sink component exactly when its low-link value equals its discovery time and every proper descendant's is smaller. It needs only 3.2 and Layer 2, both proved, so it can start now.
- **Roots by priority and existence (1.3, 1.4)**: define `RootsByKey` and prove that every relation on a finite type has a forest whose roots follow any priority, by the two strong inductions the README sets out. This is the last Layer 1 gap.
- **The Kosaraju–Sharir theorem (3.4)**: a forest of the reversed quiver, with roots taken in decreasing finishing time of the first forest, has the components as its trees. 3.3 is in place, but the statement is phrased through `RootsByKey`, so 1.3 has to land first.
- **Normality of undirected forests (4.1)**: in a depth-first forest of a simple graph every edge joins an ancestor to a descendant. It is a short corollary of the arc classification and opens the spanning-tree (4.2), cut-vertex (4.4, 4.5) and bridge (4.6) criteria.
- **Bipartiteness by distance layers (5.1)**: a connected graph is bipartite exactly when no edge joins two vertices at the same distance from a fixed vertex. It depends on no other layer.
