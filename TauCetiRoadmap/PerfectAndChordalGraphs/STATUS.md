<!--tauceti-status:v1 {"roadmap":"PerfectAndChordalGraphs","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"776c3371c581d55125c5444b36f58cd7c93a866d063434197f778e5980312c21","roadmap":"PerfectAndChordalGraphs","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: PerfectAndChordalGraphs

This file documents the status of the PerfectAndChordalGraphs roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done, and every statement the roadmap asks for is now in the tree. That covers the structure theory of chordal graphs, the perfection of chordal, comparability and interval graphs, and the summit: Lovász's perfect graph theorem in both of its forms. The last missing statement, that interval graphs are perfect, has now been added.

### Named results

- **Lovász's perfect graph theorem** — a graph is perfect exactly when its complement is. The proof covers a finite perfect graph by α(G) cliques, using the replication lemma ([`isPerfect_compl_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Complement.html#SimpleGraph.isPerfect_compl_iff)).
- **Lovász's α·ω characterization** — a graph is perfect exactly when every finite vertex set `s` has at most α(G[s])·ω(G[s]) elements. The hard direction is Gasparian's bound, that a minimal imperfect graph has more than α·ω vertices ([`isPerfect_iff_card_le_indepNum_mul_cliqueNum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Characterization.html#SimpleGraph.isPerfect_iff_card_le_indepNum_mul_cliqueNum)).
- **The theorem of Fulkerson and Gross** — a finite graph is chordal exactly when it has a perfect elimination ordering, one in which the later neighbours of each vertex are pairwise adjacent ([`isChordal_iff_exists_isPerfectEliminationOrder`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Elimination/Order.html#SimpleGraph.isChordal_iff_exists_isPerfectEliminationOrder)).
- **Chordal and interval graphs are perfect** — greedy colouring along a perfect elimination ordering uses only ω colours ([`IsChordal.isPerfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Chordal.html#SimpleGraph.IsChordal.isPerfect)). Because intersection graphs of order-connected sets in a linear order are chordal, they are perfect too ([`isPerfect_intersectionGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/IntervalGraph.html#SimpleGraph.isPerfect_intersectionGraph)).
- **Dirac's separator theorem** — a graph is chordal exactly when every minimal separator of two of its vertices is a clique. No finiteness is assumed ([`isChordal_iff_forall_isMinimalSeparator_isClique`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Separator.html#SimpleGraph.isChordal_iff_forall_isMinimalSeparator_isClique)).

### Notable definitions and infrastructure

- **Perfection through finite induced subgraphs**: [`IsPerfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Basic.html#SimpleGraph.IsPerfect) needs no finiteness of the graph, so the theorems about perfection hold for infinite graphs too, the perfect graph theorem included.
- **Replication by cliques**: Lovász's [replication lemma](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Replicate.html#SimpleGraph.IsPerfect.replicate) doubles a single vertex. It is extended to [replacing every vertex by a clique](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Replicate.html#SimpleGraph.IsPerfect.compl_comap_compl), the form the covering argument needs. An [example](https://taucetiproject.org/docs/TauCeti/Examples/Combinatorics/SimpleGraph/Replication.html#TauCeti.ReplicationExample.exists_replication_counterexample) shows that χ = ω for the graph alone is not enough for the lemma.
- **Minimal imperfect graphs**: [`IsMinimalImperfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/MinimalImperfect.html#SimpleGraph.IsMinimalImperfect) carries Gasparian's bound. It is proved through [a counting lemma for set pairs](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/SetPairs.html#Fintype.card_le_card_of_card_inter_eq_one), which takes the place of the incidence-matrix rank argument in the roadmap's route.

### Roadmap coverage

All four layers are done:

- **Layer 1** has the definitions, both of Dirac's theorems and the Fulkerson-Gross theorem.
- **Layer 2** has perfection and the perfection of chordal graphs.
- **Layer 3** has comparability graphs, and the perfection of both them and their complements. For interval graphs it has all three statements: they are [chordal](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/IntervalGraph.html#SimpleGraph.isChordal_intersectionGraph), their complements are comparability graphs, and they are perfect. It also has the README's closed-, open- and empty-interval examples.
- **Layer 4** has the replication lemma, the perfect graph theorem and Lovász's characterization.

## The frontier

- **Nothing the roadmap asks for remains.** Every target in its four layers is in the tree.
- **Beyond the stated targets**: the README explicitly excludes the strong perfect graph theorem and the Gilmore-Hoffman converse, that a chordal graph whose complement is a comparability graph is an interval graph. Either would be a new roadmap rather than a gap in this one.
