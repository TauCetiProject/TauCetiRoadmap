<!--tauceti-status:v1 {"roadmap":"GraphReconstruction","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: every regular graph on at least three vertices is reconstructible","state":"partial"},{"id":"Layer 2","remaining":"arrowCount; equal copy counts for edge-hypomorphic graphs; Nash-Williams' lemma and criteria; Lovász and Müller","state":"partial"}],"readme_sha":"63f3156694294b57550ab512a8f8b9bb4ecc5a8a62dea54adcf1013f66418d0c","roadmap":"GraphReconstruction","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: GraphReconstruction

This file documents the status of the GraphReconstruction roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Vertex reconstruction (Layer 1) is done apart from the theorem on regular graphs: the definitions, both forms of Kelly's lemma, and all three recognisable parameters are proved. Edge reconstruction (Layer 2) has its definitions, the counting identity for Kelly's lemma for edges and the small cases, but not yet the lemma's conclusion; Nash-Williams' lemma, his criteria and the theorems of Lovász and Müller have not begun.

### Named results

- **Kelly's lemma** — hypomorphic graphs contain equally many subgraphs isomorphic to any graph with fewer vertices ([`IsHypomorphic.copyCount_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Reconstruction/Kelly.html#SimpleGraph.IsHypomorphic.copyCount_eq)), and equally many labelled copies of it ([`IsHypomorphic.labelledCopyCount_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Reconstruction/Kelly.html#SimpleGraph.IsHypomorphic.labelledCopyCount_eq)).
- **Hypomorphic graphs share edges and degrees** — on a finite vertex type with at least three vertices, hypomorphic graphs have the same number of edges ([`IsHypomorphic.ncard_edgeSet_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Reconstruction/Basic.html#SimpleGraph.IsHypomorphic.ncard_edgeSet_eq)) and the same degree at every vertex ([`IsHypomorphic.degree_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Reconstruction/Basic.html#SimpleGraph.IsHypomorphic.degree_eq)), as in Bondy and Murty's Corollary 2.22.
- **Connectedness is reconstructible** — on at least three vertices, one of two hypomorphic graphs is connected exactly when the other is ([`IsHypomorphic.connected_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Reconstruction/Connected.html#SimpleGraph.IsHypomorphic.connected_iff)); the hypothesis is needed, since [K₂ is not reconstructible](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Reconstruction/Basic.html#SimpleGraph.not_isReconstructible_top_fin_two).
- **Graphs with one edge are edge-reconstructible** — an edge-hypomorphic graph also has one edge, and any two such graphs are isomorphic ([`isEdgeReconstructible_of_ncard_edgeSet_eq_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Reconstruction/Edge.html#SimpleGraph.isEdgeReconstructible_of_ncard_edgeSet_eq_one)).
- **A graph with two edges that is not edge-reconstructible** — the path 0–1–2 with an isolated vertex is edge-hypomorphic to two disjoint edges, so some lower bound on the number of edges is genuinely needed ([`not_isEdgeReconstructible_fromEdgeSet_fin_four`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Reconstruction/Edge.html#SimpleGraph.not_isEdgeReconstructible_fromEdgeSet_fin_four)).

### Notable definitions and infrastructure

- **Edge hypomorphism** — [`IsEdgeHypomorphic`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Reconstruction/Edge.html#SimpleGraph.IsEdgeHypomorphic) matches the edge-deleted subgraphs through a bijection of edge sets, so multiplicities in the deck count; it is an equivalence relation and forces equal edge counts. With [`IsEdgeReconstructible`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Reconstruction/Edge.html#SimpleGraph.IsEdgeReconstructible) it frames all of Layer 2.
- **The edge-deletion counting identity** — summed over the edges `e` of `G`, the copies of `F` in `G − e` number `e(G) − e(F)` times those in `G`, unlabelled ([`sum_copyCount_deleteEdges`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Reconstruction/Edge.html#SimpleGraph.sum_copyCount_deleteEdges)) and labelled ([`sum_labelledCopyCount_deleteEdges`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Reconstruction/Edge.html#SimpleGraph.sum_labelledCopyCount_deleteEdges)). This is the hypothesis-free half of Kelly's lemma for edges, and its labelled form is what Nash-Williams' lemma consumes.
- **Connectivity under vertex deletion** — a finite graph on at least three vertices is connected exactly when two of its vertex-deleted subgraphs are ([`connected_iff_exists_pair_connected_induce_compl_singleton`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Connectivity/VertexDeletion.html#SimpleGraph.connected_iff_exists_pair_connected_induce_compl_singleton)), which is what makes connectedness readable from the deck.

### Roadmap coverage

Layer 1 is done except for 1.3, the reconstructibility of regular graphs on at least three vertices, which is not among the results recorded so far: 1.0 (hypomorphism and reconstructibility), 1.1 (Kelly's lemma, with its counting identity in both forms) and 1.2 (edges, degrees, connectedness, as separate theorems rather than the single packaged statement the README names) are in place. Layer 2 is partial: of 2.0, edge hypomorphism and edge-reconstructibility are defined but the permutation count `arrowCount` is not; of 2.1, the counting identity is proved but not the equality of copy counts for edge-hypomorphic graphs; 2.2 (Nash-Williams' lemma), 2.3 (his criteria) and 2.4 (Lovász and Müller) are untouched.

## The frontier

- **Regular graphs are reconstructible (1.3)** — the last item of Layer 1. Its input, equality of degrees at every vertex, is in place; what remains is extending an isomorphism of `G − v` and `H − v` by `v ↦ v`, using that neighbours of `v` have degree `r − 1` in `G − v`.
- **Kelly's lemma for edges (2.1)** — reindex the edge-deletion identity along the edge bijection of an edge hypomorphism and cancel `e(G) − e(F) > 0`, giving equal copy counts, labelled and unlabelled, for every `F` with fewer edges.
- **Arrow counts (2.0)** — define the number of permutations `σ` with `G ⊓ H.comap σ = F` and prove that labelled copy counts are sums of arrow counts over the interval `F ≤ X ≤ G`.
- **Nash-Williams' lemma (2.2)** — needs 2.1 and arrow counts, and then the Möbius inversion over graphs on a fixed vertex set that the README cites as already in Tau Ceti.
- **Nash-Williams' criteria and the theorems of Lovász and Müller (2.3, 2.4)** — follow from 2.2 by the counting in the README, with `F` edgeless for 2.4.
