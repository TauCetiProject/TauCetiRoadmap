<!--tauceti-status:v1 {"roadmap":"GraphColouring","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"852f912b6f2dff96ac67955ab892162e1136a7f48fc4e688c83c3b75fca235a0","roadmap":"GraphColouring","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: GraphColouring

This file documents the status of the GraphColouring roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done: the degree and independence bounds, Brooks' theorem and its extremal graphs, the theorem of Gallai, Roy and Vitaver, Mycielski's construction, and edge colourings including Vizing's theorem. The only things left are some of the README's exhaustive checks on small graphs, which are not milestones.

### Named results

- **Brooks' theorem** — a connected finite graph that is neither complete nor an odd cycle can be coloured with `Δ` colours ([`Connected.colorable_maxDegree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Brooks/Equality.html#SimpleGraph.Connected.colorable_maxDegree)). Hence a connected finite graph needs `Δ + 1` colours exactly when it is complete or an odd cycle ([`Connected.chromaticNumber_eq_maxDegree_add_one_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Brooks/Equality.html#SimpleGraph.Connected.chromaticNumber_eq_maxDegree_add_one_iff)).
- **Vizing's theorem** — the edges of a finite simple graph can be coloured with `Δ + 1` colours, and at least `Δ` are needed ([`chromaticIndex_le_maxDegree_add_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Edge/Vizing.html#SimpleGraph.chromaticIndex_le_maxDegree_add_one), [`maxDegree_le_chromaticIndex`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Edge/Basic.html#SimpleGraph.maxDegree_le_chromaticIndex)). A `d`-regular graph with `d ≥ 1` on an odd number of vertices needs exactly `d + 1` ([`chromaticIndex_eq_of_isRegularOfDegree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Edge/Regular.html#SimpleGraph.chromaticIndex_eq_of_isRegularOfDegree)).
- **The theorem of Gallai, Roy and Vitaver** — if some orientation of a graph has no directed path with `k` arcs, the graph is `k`-colourable ([`colorable_of_forall_length_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Orientation.html#SimpleGraph.colorable_of_forall_length_lt)). It is sharp, since each `k`-colouring gives an acyclic orientation with no such path.
- **Mycielski's theorem** — for every `k` there is a finite triangle-free graph with chromatic number `k` ([`exists_cliqueFree_three_chromaticNumber_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Mycielskian.html#TauCeti.exists_cliqueFree_three_chromaticNumber_eq)). The Grötzsch graph is the case `k = 4`.
- **The Nordhaus–Gaddum inequalities** — a finite graph on `n` vertices and its complement satisfy `χ(G) + χ(Gᶜ) ≤ n + 1` and `n ≤ χ(G) · χ(Gᶜ)` ([`chromaticNumber_add_chromaticNumber_compl_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Compl.html#SimpleGraph.chromaticNumber_add_chromaticNumber_compl_le)). The pentagon attains the sum bound.

### Notable definitions and infrastructure

- **Kempe chains for edge colourings** ([`kempeSwap`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Edge/Kempe.html#SimpleGraph.EdgeColoring.kempeSwap)) — exchanging two colours on one component of the subgraph they span. Together with rotations of colours around a vertex, this drives the proof of Vizing's theorem.
- **Nonseparating pairs** ([`exists_adj_adj_not_adj_ne_preconnected_induce_compl_pair`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Connectivity/Vertex/NonseparatingPair.html#SimpleGraph.Preconnected.exists_adj_adj_not_adj_ne_preconnected_induce_compl_pair)) — a graph without cut vertices, of minimum degree at least three and not complete, has a vertex with two nonadjacent neighbours whose joint deletion keeps it connected. This is the configuration Lovász's lemma needs to finish Brooks' theorem.
- **Counting connected labelled graphs** ([`connectedGraphCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Enumeration.html#TauCeti.connectedGraphCount)) — splitting a graph into the component at a vertex and the rest gives the classical recursion for this count. It makes exhaustive checks on small vertex sets provable, for example that [26,703 graphs on six labelled vertices](https://taucetiproject.org/docs/TauCeti/Examples/Combinatorics/SimpleGraph/Coloring/Brooks.html#TauCeti.ColoringExample.card_connected_ne_top_of_card_eq_six) fall under Brooks' theorem.

### Roadmap coverage

Every layer is done, and every stated target is in the index. Layer 1 has the Szekeres–Wilf degeneracy bound, which Chvátal's graphs show is attained, the bound `n ≤ χ(G) · α(G)` and Nordhaus–Gaddum. Layer 2 has Brooks' theorem and both directions of the characterisation of the graphs that need `Δ + 1` colours. Layer 3 has the theorem of Gallai, Roy and Vitaver, its sharpness, and the fact that every orientation of a complete graph on `k + 1` vertices has a longest path with exactly `k` arcs. Layer 4 has the Mycielskian, which raises the chromatic number by exactly one and preserves triangle-freeness, and Mycielski's theorem. Layer 5 has both halves of Vizing's theorem and the equality for regular graphs of odd order. It also has the examples of even complete graphs, with chromatic index `n − 1`, and the Petersen graph, with chromatic index four.

## The frontier

- **Exhaustive small-graph checks** — the README checks Brooks' theorem and its characterisation on every connected labelled graph with at most seven vertices. The index has the six-vertex instance, but no search found a check covering all orders up to seven. These are sanity tests rather than milestones, and nothing else on the roadmap remains open.
