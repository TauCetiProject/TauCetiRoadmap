<!--tauceti-status:v1 {"roadmap":"MatchingTheory","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the converse of 2ν = n ⇔ perfect matching (1.1) is not stated as such","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the edge cover formula of 3.2","state":"partial"},{"id":"Layer 4","remaining":"the Tutte–Berge equality at A(G) in 4.3, and the structure of maximum matchings (4.4)","state":"partial"},{"id":"Layer 5","remaining":"perfect matchings in connected vertex-transitive graphs of even order (5.2)","state":"partial"}],"readme_sha":"ad204796392f3131e42c2a4b6e224bf9185eb97f6006006795c129f912c8f675","roadmap":"MatchingTheory","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: MatchingTheory

This file documents the status of the MatchingTheory roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Berge's theorem, the Tutte–Berge formula, Gallai's two identities, Kőnig's edge cover theorem and Petersen's theorem are all proved. The Gallai–Edmonds structure theorem has two of its three conclusions. Still open are its Tutte–Berge equality at `A(G)`, the description of maximum matchings by the decomposition, the edge cover formula, and the vertex-transitive case of Layer 5.

### Named results

- **Berge's theorem**: on a finite vertex type, a matching is maximum if and only if it has no augmenting path ([`isMaximumMatching_iff_forall_not_isAugmentingPath`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Berge.html#SimpleGraph.Subgraph.isMaximumMatching_iff_forall_not_isAugmentingPath)).
- **The Tutte–Berge formula**: some vertex set `U` satisfies `2ν(G) + o(G − U) = n + |U|`, so `ν(G)` is the minimum of `(n + |U| − o(G − U)) / 2` ([`exists_two_mul_matchingNum_add_numOddComponents_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/TutteBerge.html#SimpleGraph.exists_two_mul_matchingNum_add_numOddComponents_eq)).
- **Petersen's theorem**: a finite 3-regular graph in which no edge is a bridge has a perfect matching ([`exists_isPerfectMatching_of_isRegularOfDegree_three`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Petersen.html#SimpleGraph.exists_isPerfectMatching_of_isRegularOfDegree_three)).
- **Gallai's identity and Kőnig's edge cover theorem**: if every vertex has a neighbour, `ν(G) + ρ(G) = n` ([`matchingNum_add_edgeCoverNum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/EdgeCover.html#SimpleGraph.matchingNum_add_edgeCoverNum)), and for finite bipartite graphs this gives `α(G) = ρ(G)` ([`IsBipartite.indepNum_eq_edgeCoverNum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Konig.html#SimpleGraph.IsBipartite.indepNum_eq_edgeCoverNum)). The companion identity `α + τ = n` is [`indepNum_add_vertexCoverNum_eq_enatCard`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/VertexCover.html#SimpleGraph.indepNum_add_vertexCoverNum_eq_enatCard).
- **Gallai–Edmonds, the parts proved**: every component of the subgraph on `D(G)` is factor-critical ([`isFactorCriticalOn_image_val_supp_gallaiEdmondsD`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/GallaiEdmonds/FactorCritical.html#SimpleGraph.ConnectedComponent.isFactorCriticalOn_image_val_supp_gallaiEdmondsD)), and the subgraph on `C(G)` has a perfect matching ([`exists_isPerfectMatching_induce_gallaiEdmondsC`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/GallaiEdmonds/PerfectMatching.html#SimpleGraph.exists_isPerfectMatching_induce_gallaiEdmondsC)). Both rest on [Gallai's lemma](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/FactorCritical.html#SimpleGraph.isFactorCriticalOn_univ_iff).

### Notable definitions and infrastructure

- **The Gallai–Edmonds sets and the stability lemma.** The sets [`gallaiEdmondsD`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/GallaiEdmonds/Basic.html#SimpleGraph.gallaiEdmondsD), `A` and `C` come with the facts that deleting a vertex of `A(G)` [lowers `ν` by one](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/GallaiEdmonds/Basic.html#SimpleGraph.matchingNum_deleteIncidenceSet_add_one) and leaves `D` and `C` unchanged. With them comes an [induction principle on `A(G)`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/GallaiEdmonds/Basic.html#SimpleGraph.gallaiEdmondsA_induction_on), which is the natural tool for the remaining conclusion of 4.3 and for 4.4.
- **The edge cover number.** [`edgeCoverNum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/EdgeCover.html#SimpleGraph.edgeCoverNum) is an `ℕ∞`-valued infimum. It is `⊤` exactly when there is an isolated vertex or the vertex type is infinite, and the edge cover formula is stated in terms of it.
- **Odd components after deletion.** [`numOddComponents`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/TutteBerge.html#SimpleGraph.numOddComponents) counts the odd components of `G − U` in the same way as Mathlib's Tutte violators. It is the quantity in which Layers 3 to 5 state their results.

### Roadmap coverage

- **Layer 2** is done.
- **Layer 1** is partial, but only by one small gap. Every milestone in it is proved except the converse half of "`2ν = n` if and only if `G` has a perfect matching". Tau Ceti has the forward direction and the equivalence of `D(G) = ∅` with a perfect matching, but not this equivalence itself.
- **Layer 3** is done except for the edge cover formula of 3.2.
- **Layer 4** is partial. 4.1 and 4.2 are done. Of 4.3, the definitions, the stability lemma and two of the three conclusions are proved, and the equality `2ν(G) + o(G − A(G)) = n + |A(G)|` is not. 4.4 is not proved: the only part present is that maximum matchings cover every vertex outside `D(G)`.
- **Layer 5** is partial. Petersen's theorem (5.1) is done, and the vertex-transitive theorem (5.2) is not.

## The frontier

- **Perfect matchings in vertex-transitive graphs (5.2).** This is now within reach. `D(G)` exists, and [`D` is empty exactly when there is a perfect matching](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/GallaiEdmonds/Basic.html#SimpleGraph.gallaiEdmondsD_eq_empty_iff). Gallai's lemma and the odd order of factor-critical sets are in place, and so is Tau Ceti's [`IsVertexTransitive`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Transitive.html#SimpleGraph.IsVertexTransitive). The missing piece is that automorphisms preserve `D(G)`.
- **The Tutte–Berge equality at `A(G)` (4.3).** The other two conclusions are proved, and so is the matching of `C(G)`. What remains is to count matching edges component by component and assemble the bundled `gallaiEdmonds` statement.
- **Maximum matchings and the decomposition (4.4).** This follows the equality at `A(G)`, through the equality case of the [Tutte–Berge inequality](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/TutteBerge.html#SimpleGraph.two_mul_matchingNum_add_numOddComponents_le).
- **The edge cover formula (3.2).** The prerequisites are no longer missing: Gallai's identity and the Tutte–Berge formula are both proved, so this only needs the complement substitution `W = V \ U`.
- **`2ν = n` if and only if there is a perfect matching (1.1).** Only the converse direction is missing, and it is a short lemma.
