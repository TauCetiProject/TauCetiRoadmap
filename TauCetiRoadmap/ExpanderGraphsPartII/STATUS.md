<!--tauceti-status:v1 {"roadmap":"ExpanderGraphsPartII","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"vertex expansion [2, Def 4.1] and bipartite vertex expansion [3, Def 27] for multidigraphs","state":"untouched"},{"id":"Layer 3","remaining":"pairing-model graph and sample space, milestones M0–M5, and the bipartite result [3, Theorem 31]","state":"untouched"}],"readme_sha":"587a60876c2f7a5f3d9a71e881d5186d298e053c704c613317fc80009b25deaf","roadmap":"ExpanderGraphsPartII","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: ExpanderGraphsPartII

This file documents the status of the ExpanderGraphsPartII roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the finite multidigraph foundations, is done. Neither the vertex-expansion definitions of Layer 2 nor either random-graph theorem of Layer 3 has begun.

### Named results

- **Regularity is equivalent to constant line sums**: in characteristic zero, a multidigraph is regular of degree `r` exactly when every row and every column of its adjacency matrix sums to `r` ([`isRegularOfDegree_iff_sum_adjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/AdjMatrix.html#TauCeti.MultiDigraph.isRegularOfDegree_iff_sum_adjMatrix)).
- **The random walk on a regular multidigraph is doubly stochastic**: the walk matrix, which divides each edge count by the out-degree, is always row-stochastic and also has unit column sums when the graph is regular ([`randomWalkMatrix_mem_doublyStochastic`](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/RandomWalk.html#TauCeti.MultiDigraph.IsRegularOfDegree.randomWalkMatrix_mem_doublyStochastic)).
- **Simple graphs as symmetric multidigraphs**: converting a simple graph to a multidigraph keeps its adjacency matrix ([`adjMatrix_toMultiDigraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/SimpleGraph.html#SimpleGraph.adjMatrix_toMultiDigraph)). It also keeps its degrees and its regularity ([`isRegularOfDegree_toMultiDigraph_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/SimpleGraph.html#SimpleGraph.isRegularOfDegree_toMultiDigraph_iff)).

### Notable definitions and infrastructure

- **Multidigraphs with an explicit edge type** ([`MultiDigraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/Basic.html#TauCeti.MultiDigraph)): edges are elements of a finite type, each with a source and a target. Parallel edges therefore stay distinct, which is the carrier the README asks for so that random models can map explicit sample data to graphs.
- **Set versus multiset neighbourhoods**: the out-neighbourhood of a vertex set comes both as a set of distinct targets and as a [multiset](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/Neighborhood.html#TauCeti.MultiDigraph.outNeighborMultiset) that keeps multiplicities. In a graph regular of degree `r`, a set `S` has [at most `r·|S|` out-neighbours](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/Neighborhood.html#TauCeti.MultiDigraph.IsRegularOfDegree.card_outNeighborFinset_le), the trivial upper bound that vertex expansion is measured against.
- **Edges between vertex sets** ([`interedges`](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/Neighborhood.html#TauCeti.MultiDigraph.interedges)): these are counted by sums of adjacency-matrix entries. The edges leaving a set are obtained by [splitting its out-edges](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/Neighborhood.html#TauCeti.MultiDigraph.card_interedges_add_card_interedges_compl) into those that stay inside and those that leave.

### Roadmap coverage

Layer 1 is done: every item listed in §1.1–1.4 is in the tree. That covers multidigraphs, degrees, regularity, neighbourhoods and cuts (§1.1–1.2), adjacency and random-walk matrices with their row-sum, column-sum and regularity criteria (§1.3), and the simple-graph interface (§1.4). Layers 2 and 3 are untouched. A search of the tree finds no vertex-expansion or bipartite-expansion definition for multidigraphs. It also finds no pairing-model graph, sample space or expansion theorem for random regular graphs. The suppliers that Layer 3 relies on are present: [perfect matchings](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PerfectMatching.html#TauCeti.IsPerfectMatching), their [`(2m−1)‼` count](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PerfectMatching.html#TauCeti.card_perfectMatching), and the rotation-map [`adjCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Basic.html#TauCeti.adjCount).

## The frontier

- **Vertex expansion (Layer 2)**: define `(K, A)` vertex expansion through the growth of out-neighbourhoods of small sets, following [2, Def 4.1] with its orientation corrected. Also define bipartite vertex expansion as in [3, Def 27]. Both can be built directly on the out-neighbourhood API that is already in the tree.
- **The pairing model (§3.2 setup)**: define `pairingGraph N D σ` as a multidigraph, identify its adjacency matrix with `adjCount σ`, prove in-degree `D` for an arbitrary permutation, and define the uniform sample space of perfect matchings. That space is nonempty exactly when `ND` is even.
- **The deficiency identity (M1)**: for a fixed matching and vertex set, prove `Δ(S) = (t + r) + (t − c)`. This is deterministic counting, and it needs only the pairing graph and the neighbourhood API.
- **The matching probability bounds (M0, M2, M3)**: prove the exposure encoding or the counting lemma for disjoint pairs, then the bad-step bound and the dense-set bound. After that come the summation (M4) and assembly into `random_regular_graphs_expand` (M5).
- **Random regular bipartite graphs (§3.1)**: formalise [3, Theorem 31], that at least 2/3 of the sampled graphs are `(n/(e³r⁴), r − 2)` bipartite expanders. This needs the bipartite expansion definition from Layer 2 and the `Ω`/`allM` sample space from `Suggested.lean`.
