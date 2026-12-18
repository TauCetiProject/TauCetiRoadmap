<!--tauceti-status:v1 {"roadmap":"GraphSearchStructure","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the root-priority predicate RootsByKey (1.3) and existence of forests on finite vertex sets (1.4)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"7e007bc83013bd2c5cffe820144539a1ed5185e5f9c52ad23642f5457962a97c","roadmap":"GraphSearchStructure","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: GraphSearchStructure

This file documents the status of the GraphSearchStructure roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The axioms for depth-first forests are in place, and the parenthesis, white-path and arc-classification theorems of Layer 2 are proved for every forest. Layer 1 lacks the root-priority condition and the existence theorem; the component, cut-vertex and breadth-first layers have not begun.

### Named results

- **The parenthesis theorem** — in a depth-first forest, `u` is an ancestor of `v` exactly when the time interval of `v` lies inside that of `u` ([`IsDFSForest.isAncestor_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.IsDFSForest.isAncestor_iff)).
- **The white-path theorem** — `u` is an ancestor of `v` exactly when an arc path leads from `u` to `v` through vertices still undiscovered when `u` is discovered ([`IsDFSForest.isAncestor_iff_reflTransGen`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.IsDFSForest.isAncestor_iff_reflTransGen)).
- **The classification of arcs** — every arc is a tree or forward arc, a back arc (loops included) or a cross arc to an already finished vertex, and never points to a vertex discovered after its tail finishes ([`IsDFSForest.isAncestor_or_isAncestor_or_post_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.IsDFSForest.isAncestor_or_isAncestor_or_post_lt)).

### Notable definitions and infrastructure

- **Depth-first forests as a specification** — [`IsDFSForest`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.IsDFSForest) packages discovery times, finishing times and a parent map satisfying six axioms, so every later theorem is a statement about all forests rather than about a search procedure. Its basic consequences are proved: the times are injective, intervals are nested or disjoint, and roots are exactly the vertices whose interval no other interval contains.
- **Ancestry** — [`IsAncestor`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DepthFirstForest/Basic.html#TauCeti.IsAncestor) is the reflexive-transitive closure of the parent relation, with an induction principle that adds one parent edge at a time and antisymmetry inside a forest; the component and low-point arguments of Layers 3 and 4 run on it.

### Roadmap coverage

Layer 2 is done: 2.1, 2.2 and 2.3 are all proved as stated. Layer 1 is partial: ancestors (1.1) and the axioms (1.2) are in, but the root-priority predicate `RootsByKey` (1.3) and the existence theorem for finite vertex sets (1.4) are not. Layers 3, 4 and 5 are untouched.

## The frontier

- **Existence of depth-first forests (1.4)** — define `RootsByKey` and prove that every relation on a finite type has a forest with roots chosen by any priority, by the two strong inductions the README sets out. This is the one Layer 1 gap, and the Kosaraju–Sharir theorem needs the priority condition.
- **Acyclicity by finishing times (3.1)** — a quiver is acyclic exactly when finishing times strictly decrease along every arrow. It needs only Layer 2 and Tau Ceti's acyclic quivers, so it can start now.
- **Components as subtrees and their order (3.2, 3.3)** — each strongly connected component has exactly one vertex without a parent inside it, and finishing times reverse the reachability order of components. Both rest on Layer 2 alone, and together they unlock Kosaraju–Sharir (3.4) and Tarjan's low-link criterion (3.5).
- **Normality of undirected forests (4.1)** — in a depth-first forest of a simple graph every edge joins an ancestor to a descendant. This is a short corollary of the arc classification and opens the spanning-tree, cut-vertex and bridge criteria.
- **Bipartiteness by distance layers (5.1)** — a connected graph is bipartite exactly when no edge joins two vertices at the same distance from a fixed vertex. It depends on no other layer and can be done at any time.
