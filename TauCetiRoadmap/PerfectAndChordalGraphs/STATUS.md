<!--tauceti-status:v1 {"roadmap":"PerfectAndChordalGraphs","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"a754772204de9889b232c71e585024adfdfa2e52cb6a502e814d267ec29568e6","roadmap":"PerfectAndChordalGraphs","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: PerfectAndChordalGraphs

This file documents the status of the PerfectAndChordalGraphs roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done, and every statement the roadmap asks for is in the tree. That covers the structure theory of chordal graphs, the perfection of chordal, comparability and interval graphs, and the summit: Lovász's perfect graph theorem in both of its forms. Work now goes into the README's worked examples and checks, which are largely, but not completely, formalised.

### Named results

- **Lovász's perfect graph theorem** — a graph is perfect exactly when its complement is. The proof covers a finite perfect graph by α(G) cliques, using the replication lemma ([`isPerfect_compl_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Complement.html#SimpleGraph.isPerfect_compl_iff)).
- **Lovász's α·ω characterization** — a graph is perfect exactly when every finite vertex set `s` has at most α(G[s])·ω(G[s]) elements. The hard direction is Gasparian's bound, that a minimal imperfect graph has more than α·ω vertices ([`isPerfect_iff_card_le_indepNum_mul_cliqueNum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Characterization.html#SimpleGraph.isPerfect_iff_card_le_indepNum_mul_cliqueNum)).
- **The theorem of Fulkerson and Gross** — a finite graph is chordal exactly when it has a perfect elimination ordering, one in which the later neighbours of each vertex are pairwise adjacent ([`isChordal_iff_exists_isPerfectEliminationOrder`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Elimination/Order.html#SimpleGraph.isChordal_iff_exists_isPerfectEliminationOrder)).
- **Chordal and interval graphs are perfect** — greedy colouring along a perfect elimination ordering uses only ω colours ([`IsChordal.isPerfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Chordal.html#SimpleGraph.IsChordal.isPerfect)). Intersection graphs of order-connected sets in a linear order are chordal, so they are perfect too ([`isPerfect_intersectionGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/IntervalGraph.html#SimpleGraph.isPerfect_intersectionGraph)).
- **Dirac's separator theorem** — a graph is chordal exactly when every minimal separator of two of its vertices is a clique, with no finiteness assumed ([`isChordal_iff_forall_isMinimalSeparator_isClique`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Chordal/Separator.html#SimpleGraph.isChordal_iff_forall_isMinimalSeparator_isClique)).

### Notable definitions and infrastructure

- **Perfection through finite induced subgraphs**: [`IsPerfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Basic.html#SimpleGraph.IsPerfect) assumes no finiteness of the graph, so the theorems about perfection hold for infinite graphs too, the perfect graph theorem included.
- **Replication by cliques**: Lovász's [replication lemma](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Replicate.html#SimpleGraph.IsPerfect.replicate) doubles a single vertex. It is extended to [replacing every vertex by a clique](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Replicate.html#SimpleGraph.IsPerfect.compl_comap_compl), the form the covering argument needs.
- **Minimal imperfect graphs**: [`IsMinimalImperfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/MinimalImperfect.html#SimpleGraph.IsMinimalImperfect) carries Gasparian's bound. It is proved through [a counting lemma for set pairs](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/SetPairs.html#Fintype.card_le_card_of_card_inter_eq_one), which replaces the incidence-matrix rank argument of the roadmap's route.

### Roadmap coverage

All four layers are done. **Layer 1** has the definitions, both of Dirac's theorems and the Fulkerson-Gross theorem, together with the diamond and pendant-cycle examples. **Layer 2** has perfection and the perfection of chordal graphs. Its examples now include the characterization of imperfect graphs on five vertices as [exactly the pentagons](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Decomposition/Basic.html#SimpleGraph.not_isPerfect_iff_nonempty_iso_cycleGraph_five), a pentagon plus a triangle with χ = ω = 3, and the perfect triangular prism. **Layer 3** has comparability graphs and the perfection of both them and their complements. For interval graphs it has chordality, the comparability of the complement and perfection, with the closed-, open- and empty-interval examples. **Layer 4** has the replication lemma, the perfect graph theorem and Lovász's characterization, with the example showing that χ = ω for the graph alone does not suffice for replication.

## The frontier

- **Nothing the roadmap asks for remains.** Every target in its four layers is in the tree.
- **Remaining README checks**: `K_(2, 3)` is [defined](https://taucetiproject.org/docs/TauCeti/Examples/Combinatorics/SimpleGraph/Perfect.html#TauCeti.PerfectExample.k23), but no documented statement gives its colouring numbers or those of its complement. There is also no documented statement of the prism's non-chordality or of the pentagon-plus-triangle's imperfection. These are illustrative checks, not targets.
- **Beyond the stated targets**: the README excludes the strong perfect graph theorem and the Gilmore-Hoffman converse, that a chordal graph whose complement is a comparability graph is an interval graph. Either would be a new roadmap rather than a gap in this one.
