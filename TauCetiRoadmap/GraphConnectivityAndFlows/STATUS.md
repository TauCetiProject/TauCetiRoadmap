<!--tauceti-status:v1 {"roadmap":"GraphConnectivityAndFlows","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"b7c6e841812e450ac476100170d62b2a9b6ac0d6c8f2afe4ad7e8ea99c20c833","roadmap":"GraphConnectivityAndFlows","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: GraphConnectivityAndFlows

This file documents the status of the GraphConnectivityAndFlows roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer of the roadmap is now realised in the tree. This includes max-flow/min-cut with integrality, Menger's theorem in all its forms, the structure of minimum cuts, Gomory–Hu trees, Robbins' theorem, Kőnig's edge-colouring theorem, Hoffman's and Hakimi's theorems and Whitney's ear theorem. The two gaps the previous snapshot named are closed. The orientation interfaces of §8.8 exist. The Layer 1 size conventions are proved as general lemmas, although not as a dedicated example file.

### Named results

- **The max-flow/min-cut theorem**: for nonnegative capacities over any linearly ordered additive group, some flow's value equals some cut's capacity, with integrality in any subgroup containing the capacities ([`TauCeti.Flow.exists_val_eq_arrowSum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/ShortestAugmentation.html#TauCeti.Flow.exists_val_eq_arrowSum)). It also holds when vertices carry capacities as well as arrows, with mixed separators in place of cuts ([`TauCeti.Flow.exists_respectsVertexCapacity_val_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MixedCapacity.html#TauCeti.Flow.exists_respectsVertexCapacity_val_eq)).
- **Menger's theorem**: the largest number of internally disjoint paths between two nonadjacent vertices equals the least size of a separating vertex set ([`SimpleGraph.exists_paths_vertexSeparator_card_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Connectivity/Menger.html#SimpleGraph.exists_paths_vertexSeparator_card_eq)). The edge, set-to-set, capacitated, global and `Digraph` forms are proved too. For multigraphs, the edge form between vertex sets is obtained by reduction to a unit-capacity flow network ([`Graph.exists_paths_setEdgeSeparator_card_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Connectivity/Menger/Edge.html#Graph.exists_paths_setEdgeSeparator_card_eq)).
- **The Gomory–Hu theorem**: every symmetric submodular function on a nonempty finite type has a cut tree whose path minima give all pairwise minimum cut values ([`TauCeti.TerminalCut.exists_isCutTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinimumCut/GomoryHu.html#TauCeti.TerminalCut.exists_isCutTree)).
- **Robbins' theorem**: a multigraph with finitely many edges has a strongly connected orientation exactly when it is 2-edge-connected ([`Graph.exists_stronglyConnected_orientation_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Orientation/StronglyConnected.html#Graph.exists_stronglyConnected_orientation_iff)).
- **Kőnig's edge-colouring theorem**: a finite bipartite multigraph is `k`-edge-colourable exactly when no vertex meets more than `k` edges ([`Graph.IsBipartition.nonempty_edgeColoring_iff_forall_incidenceCount_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Matching/EdgeColoring.html#Graph.IsBipartition.nonempty_edgeColoring_iff_forall_incidenceCount_le)). It rests on the capacitated Kőnig theorem, which is now linked to vertex-capacitated Menger through a correspondence between matchings and path packings.

### Notable definitions and infrastructure

- **Residual updates** ([`TauCeti.residualUpdate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Residual.html#TauCeti.residualUpdate)): one operation that updates any feasible assignment along residual arrows. Augmentation, the minimum-cut theory and the circulation adjustments are all special cases of it.
- **Ear decompositions as data** ([`Graph.EarDecomposition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Connectivity/Ear/Basic.html#Graph.EarDecomposition)): ears keep their prefixes and edge identities and transport between multigraphs, simple graphs and `Digraph`. They carry both Whitney's characterisation of 2-vertex-connectivity and the ear characterisation of 2-edge-connectivity. On multigraphs, adjoining an open ear preserves 2-vertex-connectivity.
- **Mixed separators** ([`TauCeti.IsMixedSeparator`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MixedCapacity.html#TauCeti.IsMixedSeparator)): sets of vertices and arrows that meet every source–sink walk. They let vertex and arrow capacities be treated in one duality statement, and vertex splitting turns them into ordinary cuts of equal weight.

### Roadmap coverage

**All nine layers are done.** Layers 2 to 7 and Layer 9 were done at the last snapshot and stay so. **Layer 8** is now done. Its §8.8 targets are present: orientations restrict to subgraphs ([`Graph.Orientation.restrict`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Orientation/Subgraph.html#Graph.Orientation.restrict)), with indegree under edge deletion given by [`Graph.Orientation.indegree_restrict_deleteEdges_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Orientation/Subgraph.html#Graph.Orientation.indegree_restrict_deleteEdges_add), and orientations combine over compatible unions with indegree and outdegree formulas ([`Graph.Orientation.union`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Orientation/Subgraph.html#Graph.Orientation.union)). Earlier reports missed these. **Layer 1** is done. The size conventions the last snapshot could not confirm are proved as general lemmas:
- the empty graph has no components ([`Graph.componentCount_bot`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Connectivity/Component.html#Graph.componentCount_bot));
- a graph on at most one vertex has vertex connectivity zero ([`Graph.vertexConnectivity_of_subsingleton`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Connectivity/VertexConnectivity.html#Graph.vertexConnectivity_of_subsingleton)) and edge connectivity `⊤`;
- `k` parallel edges, a single edge included, have edge connectivity `k` ([`Graph.edgeConnectivity_banana`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Connectivity/EdgeConnectivity.html#Graph.edgeConnectivity_banana)).

These verdicts were checked by name against the README's target lists, so a few small items may exist under other names.

## The frontier

- **Mathlib adoption**: when the cited Mathlib proposals on connectivity, network flows, Kőnig's theorem and edge colourings merge, the README asks for Tau Ceti's interfaces to be refactored onto them. This is the only open item the README names.
- **Dedicated size-convention examples (optional)**: Layer 1's examples for the empty graph, an isolated vertex and a single edge are realised through general lemmas. Concrete example declarations for those three graphs would match the README's wording more literally.
