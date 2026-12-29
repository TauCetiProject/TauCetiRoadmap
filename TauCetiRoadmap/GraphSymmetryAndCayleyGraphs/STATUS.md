<!--tauceti-status:v1 {"roadmap":"GraphSymmetryAndCayleyGraphs","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the block decomposition over irreducible representations (5.2) and normal connection sets (5.3)","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"the prose targets L(K_{1,n}) ≅ K_n and L(C_n) ≅ C_n","state":"partial"},{"id":"Layer 9","state":"done"}],"readme_sha":"28de618687702767c6f7434c08088ffd0f8d63c1536b72c61558854d8d2b2889","roadmap":"GraphSymmetryAndCayleyGraphs","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: GraphSymmetryAndCayleyGraphs

This file documents the status of the GraphSymmetryAndCayleyGraphs roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Seven of the nine layers are done: Layers 1, 2, 3, 4, 6, 7 and 9. Layer 8 has both of Whitney's theorems and is short only two small line-graph isomorphisms. Layer 5 is the one substantial gap: only the commutative case of Cayley spectra is proved, and the non-abelian block decomposition has not begun.

### Named results

- **Sabidussi's theorem**: a graph on a nonempty vertex set is isomorphic to a Cayley graph exactly when some subgroup of its automorphism group acts regularly on its vertices ([`exists_iso_mulCayley_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Cayley/Sabidussi.html#SimpleGraph.exists_iso_mulCayley_iff)).
- **Tutte's 5-arc theorem**: a finite connected cubic `s`-arc-transitive graph has `s ≤ 5`. The proof goes through `s`-arc-regularity and Biggs's analysis of the vertex stabilisers ([`le_five_of_isSArcTransitive`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SArc/Tutte/FiveArc.html#SimpleGraph.le_five_of_isSArcTransitive)).
- **Whitney's automorphism theorem**: take a connected graph, finite or infinite, other than `K₂`, `K₄`, the diamond and the paw. Its automorphisms correspond exactly to those of its line graph, giving `Aut G ≃* Aut L(G)` ([`bijective_lineGraphAutHom`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LineGraph/Automorphism.html#SimpleGraph.bijective_lineGraphAutHom)). Each of the exceptions is shown to be necessary.
- **Frucht's theorem**: every finite group is the automorphism group of a finite cubic graph ([`exists_cubic_aut_mulEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Frucht.html#TauCeti.exists_cubic_aut_mulEquiv)), and so in particular of some finite graph.
- **Almost all graphs are asymmetric**: the proportion of graphs on `n` vertices with a nontrivial automorphism tends to 0. This holds for labelled graphs, after Erdős and Rényi ([`tendsto_card_nontrivialAut_div_card`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Asymmetric.html#SimpleGraph.tendsto_card_nontrivialAut_div_card)), and for isomorphism classes ([`tendsto_card_nontrivialAut_div_card_isoClasses`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Asymmetric.html#SimpleGraph.tendsto_card_nontrivialAut_div_card_isoClasses)).

### Notable definitions and infrastructure

- **Vertex-, edge- and arc-transitivity** ([`IsVertexTransitive`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Transitive/Basic.html#SimpleGraph.IsVertexTransitive), [`IsArcTransitive`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Transitive/Basic.html#SimpleGraph.IsArcTransitive)): the automorphism group acts transitively on vertices, edges or darts. Every later layer states its hypotheses in these terms.
- **`s`-arcs and the shunting digraph** ([`IsSArcTransitive`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SArc.html#SimpleGraph.IsSArcTransitive), [`shuntDigraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SArc/Shunting.html#SimpleGraph.shuntDigraph)): `s`-arcs are non-backtracking vertex sequences, and they come with orbit–stabiliser counting. The shunting digraph is strongly connected exactly when the graph is not a cycle. The girth bound, the Petersen graph's 3-arc-transitivity and Tutte's theorem are all built on these.
- **Spectral projections of the adjacency matrix** ([`adjMatrix_pow_eq_sum_adjEigenspaceProjection`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/MainEigenvalue.html#SimpleGraph.adjMatrix_pow_eq_sum_adjEigenspaceProjection)): these give `Aʰ = ∑_θ θʰ P_θ`, and with them the resolvent `(tI − A)⁻¹ = ∑_θ P_θ/(t − θ)`. Walk-regularity and the vertex-deleted characteristic polynomial are proved from them.

### Roadmap coverage

- **Layers 1, 3, 4 and 6 are done.** They include the Petersen graph as a vertex-transitive graph that is [not a Cayley graph](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser/Petersen.html#TauCeti.not_exists_iso_mulCayley_petersenGraph), the hypercube as a Cayley graph, and the edge-connectivity, matching and long-cycle theorems for vertex-transitive graphs.
- **Layer 2 is done.** The [vertex-deleted characteristic polynomial](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Resolvent.html#SimpleGraph.eval_charpoly_submatrix_compl) closes it.
- **Layer 7 is done.** The [strong connectivity of the shunting digraph](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/SArc/Shunting.html#SimpleGraph.isStronglyConnected_shuntDigraph) closes it.
- **Layer 9 is done.** It has Frucht's theorem in both forms and both asymmetry theorems.
- **Layer 8 is done except two prose targets.** It has both of Whitney's theorems, the degree of an edge in the line graph, and `L(Kₙ) ≅ J(n, 2)`. A search of the index found nothing for `L(K_{1,n}) ≅ Kₙ` or `L(Cₙ) ≅ Cₙ`.
- **Layer 5 is partial.** Characters are eigenvectors of abelian Cayley graphs, but the block decomposition (5.2) and normal connection sets (5.3) are missing.

## The frontier

- **The two small line-graph isomorphisms (8.2)**: construct `L(K_{1,n}) ≅ Kₙ` and `L(Cₙ) ≅ Cₙ` for `n ≥ 3`. These are the last items of Layer 8.
- **The block decomposition (5.2)**: for a finite group with an inverse-closed connection set avoiding the identity, show that the characteristic polynomial of its Cayley graph is `∏ᵢ charpoly(∑_{s∈S} ρᵢ(s))^{dim ρᵢ}`, the product over a complete family of irreducible representations. The Tau Ceti inputs the README names are in the tree: the [Artin–Wedderburn decomposition](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/Wedderburn.html#TauCeti.exists_algEquiv_pi_matrix) and the completeness of the irreducible representations. So the remaining work is the assembly.
- **Normal connection sets (5.3)**: when `S` is closed under conjugation, show that the eigenvalues are `(dim ρ)⁻¹ ∑_{s∈S} χ_ρ(s)`, with multiplicity `(dim ρ)²`. This depends on 5.2. The central-character input it needs ([`asAlgebraHom_center`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/CentralCharacter.html#TauCeti.Representation.asAlgebraHom_center)) is already in the tree.
