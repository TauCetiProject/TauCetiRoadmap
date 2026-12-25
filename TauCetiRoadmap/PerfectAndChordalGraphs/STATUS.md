<!--tauceti-status:v1 {"roadmap":"PerfectAndChordalGraphs","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"optional: state that interval graphs are perfect, one line from isChordal_intersectionGraph and IsChordal.isPerfect","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"8e9549d7fe89b770475b6866eb8fb849e489b75710c150db3a3d884b8ae872e1","roadmap":"PerfectAndChordalGraphs","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: PerfectAndChordalGraphs

This file documents the status of the PerfectAndChordalGraphs roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. This covers the structure theory of chordal graphs, the perfection of chordal, comparability and interval-complement graphs, and the summit: Lovász's perfect graph theorem in both of its forms. The only thing not stated is the perfection of interval graphs as a theorem of its own, which follows in one line.

### Named results

- **Lovász's perfect graph theorem** — a graph is perfect exactly when its complement is. The proof covers a finite perfect graph by α(G) cliques, using the replication lemma ([`isPerfect_compl_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Complement.html#SimpleGraph.isPerfect_compl_iff)).
- **Lovász's α·ω characterization** — a graph is perfect exactly when every finite vertex set `s` has at most α(G[s])·ω(G[s]) elements. The hard direction is Gasparian's bound, that a minimal imperfect graph has more than α·ω vertices ([`isPerfect_iff_card_le_indepNum_mul_cliqueNum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Characterization.html#SimpleGraph.isPerfect_iff_card_le_indepNum_mul_cliqueNum), [`IsMinimalImperfect.indepNum_mul_cliqueNum_lt_natCard`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/MinimalImperfect.html#SimpleGraph.IsMinimalImperfect.indepNum_mul_cliqueNum_lt_natCard)).
- **The theorem of Fulkerson and Gross** — a finite graph is chordal exactly when it has a perfect elimination ordering, one in which the later neighbours of each vertex are pairwise adjacent ([`isChordal_iff_exists_isPerfectEliminationOrder`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Elimination/Order.html#SimpleGraph.isChordal_iff_exists_isPerfectEliminationOrder)).
- **Chordal graphs are perfect** — greedy colouring along a perfect elimination ordering uses only ω colours on every finite induced subgraph ([`IsChordal.isPerfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Chordal.html#SimpleGraph.IsChordal.isPerfect)).
- **Dirac's separator theorem** — a graph is chordal exactly when every minimal separator of two of its vertices is a clique. No finiteness is assumed ([`isChordal_iff_forall_isMinimalSeparator_isClique`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Separator.html#SimpleGraph.isChordal_iff_forall_isMinimalSeparator_isClique)).

### Notable definitions and infrastructure

- **Perfection through finite induced subgraphs**: [`IsPerfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Basic.html#SimpleGraph.IsPerfect) needs no finiteness of the graph, so the theorems about perfection, the perfect graph theorem included, hold for infinite graphs too. It is closed under induced subgraphs and isomorphism.
- **Replication by cliques**: Lovász's [replication lemma](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Replicate.html#SimpleGraph.IsPerfect.replicate) doubles a single vertex. It is extended to [replacing every vertex by a clique on its fibre](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Replicate.html#SimpleGraph.IsPerfect.compl_comap_compl), which is the form the covering argument for the perfect graph theorem needs.
- **Minimal imperfect graphs**: [`IsMinimalImperfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/MinimalImperfect.html#SimpleGraph.IsMinimalImperfect) is the class of graphs that are not perfect while every proper induced subgraph is. Gasparian's bound is proved for it through [a counting lemma for set pairs](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/SetPairs.html#Fintype.card_le_card_of_card_inter_eq_one) that meet in exactly one point across different indices.

### Roadmap coverage

All four layers are done. Layer 1 has the definitions (1.1), both of Dirac's theorems (1.2, 1.3) and the Fulkerson-Gross theorem (1.4). Layer 2 has perfection (2.1) and the perfection of chordal graphs (2.2). Layer 3 has comparability graphs and the perfection of both them and their complements (3.1, 3.2). It also has the two interval-graph statements of 3.3: [interval graphs are chordal](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/IntervalGraph.html#SimpleGraph.isChordal_intersectionGraph), and their complements are comparability graphs. Layer 4 has the replication lemma (4.1), the perfect graph theorem (4.2) and Lovász's characterization (4.3).

## The frontier

- **Perfection of interval graphs as a stated result**: the tree has [the perfection of the complement of an interval graph](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/IntervalGraph.html#SimpleGraph.isPerfect_compl_intersectionGraph), but not the perfection of the interval graph itself. It is one line from [`isChordal_intersectionGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/IntervalGraph.html#SimpleGraph.isChordal_intersectionGraph) and [`IsChordal.isPerfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Chordal.html#SimpleGraph.IsChordal.isPerfect), and it would complete the headline statement that interval graphs are perfect.
- **Beyond the stated targets**: the roadmap excludes the strong perfect graph theorem and the Gilmore-Hoffman converse for interval graphs. Apart from the line above, nothing the roadmap asks for remains.
