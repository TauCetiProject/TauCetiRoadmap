# Progress log: ExpanderGraphsPartII

An append-only record of what landed on the ExpanderGraphsPartII roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"5bf48531b6fdc9427dbb88e1da36227b7c87d318","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#18847"],"roadmap":"ExpanderGraphsPartII","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
## ExpanderGraphsPartII: 2026-12-22 to 2026-12-22 (`5bf4853` to `4439b07`)

The roadmap's first layer landed in one piece (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/18847). It adds [finite multidigraphs](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/Basic.html#TauCeti.MultiDigraph) with an explicit edge type, so parallel edges stay distinguishable. Around them it builds in- and out-degree, regularity, the set and multiset out-neighbourhoods of a vertex set, and the [edges between two vertex sets](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/Neighborhood.html#TauCeti.MultiDigraph.interedges). The edges leaving a set are handled by splitting its out-edges into those that stay inside and those that [leave](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/Neighborhood.html#TauCeti.MultiDigraph.card_interedges_add_card_interedges_compl).

On the linear-algebra side, the [adjacency matrix](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/AdjMatrix.html#TauCeti.MultiDigraph.adjMatrix) counts edges with multiplicity. Its row and column sums are the out- and in-degrees, and in characteristic zero [regularity is equivalent to constant row and column sums](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/AdjMatrix.html#TauCeti.MultiDigraph.isRegularOfDegree_iff_sum_adjMatrix). The [random walk matrix](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/RandomWalk.html#TauCeti.MultiDigraph.randomWalkMatrix) is always row-stochastic, and for a regular multidigraph it is [doubly stochastic](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/RandomWalk.html#TauCeti.MultiDigraph.IsRegularOfDegree.randomWalkMatrix_mem_doublyStochastic). A Mathlib simple graph becomes a [symmetric multidigraph with one arc per dart](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/SimpleGraph.html#SimpleGraph.toMultiDigraph), and this conversion keeps the [adjacency matrix](https://taucetiproject.org/docs/TauCeti/Combinatorics/MultiDigraph/SimpleGraph.html#SimpleGraph.adjMatrix_toMultiDigraph), the degrees and regularity.

Nothing has landed yet on vertex expansion or on random regular graphs.
