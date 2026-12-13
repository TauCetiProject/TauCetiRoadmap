<!--tauceti-status:v1 {"roadmap":"MatchingTheory","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the edge cover number, ν + ρ = n, and Kőnig's edge cover theorem (1.3)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the edge cover formula of 3.2, which waits on the edge cover number","state":"partial"},{"id":"Layer 4","remaining":"the Gallai–Edmonds decomposition (4.3) and the structure of maximum matchings (4.4)","state":"partial"},{"id":"Layer 5","remaining":"Petersen's theorem (5.1) and perfect matchings in vertex-transitive graphs (5.2)","state":"untouched"}],"readme_sha":"ad204796392f3131e42c2a4b6e224bf9185eb97f6006006795c129f912c8f675","roadmap":"MatchingTheory","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: MatchingTheory

This file documents the status of the MatchingTheory roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Berge's theorem (Layer 2) is done, and so is the Tutte–Berge formula of Layer 3. Layer 1 has the matching number and the identity `α + τ = n`, but no edge cover number. Layer 4 has factor-critical sets and Gallai's lemma, but not the Gallai–Edmonds decomposition. Layer 5, which contains Petersen's theorem, has not begun.

### Named results

- **Berge's theorem** — on a finite vertex type, a matching is maximum if and only if it has no augmenting path ([`isMaximumMatching_iff_forall_not_isAugmentingPath`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Berge.html#SimpleGraph.Subgraph.isMaximumMatching_iff_forall_not_isAugmentingPath)).
- **The Tutte–Berge formula** — some vertex set `U` satisfies `2ν(G) + o(G − U) = n + |U|`, so `ν(G)` is the minimum of `(n + |U| − o(G − U)) / 2` ([`exists_two_mul_matchingNum_add_numOddComponents_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/TutteBerge.html#SimpleGraph.exists_two_mul_matchingNum_add_numOddComponents_eq)). The inequality for every `U` is [`two_mul_matchingNum_add_numOddComponents_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/TutteBerge.html#SimpleGraph.two_mul_matchingNum_add_numOddComponents_le).
- **Gallai's lemma** — a finite graph is factor-critical if and only if it is connected and every vertex is missed by some maximum matching ([`isFactorCriticalOn_univ_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/FactorCritical.html#SimpleGraph.isFactorCriticalOn_univ_iff)).
- **Gallai's identity for independent sets and vertex covers** — on a finite vertex type, the independence number plus the vertex cover number is the number of vertices ([`indepNum_add_vertexCoverNum_eq_enatCard`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/VertexCover.html#SimpleGraph.indepNum_add_vertexCoverNum_eq_enatCard)).

### Notable definitions and infrastructure

- **Augmenting paths and the edge symmetric difference.** [`IsAugmentingPath`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Berge.html#SimpleGraph.Subgraph.IsAugmentingPath) and [`symmDiffEdges`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Subgraph.html#SimpleGraph.Subgraph.symmDiffEdges) support an exchange lemma: swapping the edges of an alternating subgraph into and out of a matching yields a matching. This is the mechanism that the stability lemma of the Gallai–Edmonds route relies on.
- **Odd components after deletion.** [`numOddComponents`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/TutteBerge.html#SimpleGraph.numOddComponents) counts the odd components of `G − U` in the same way as Mathlib's Tutte violators. It is the quantity in which Layers 3 to 5 state their results.
- **Factor-critical sets.** [`IsFactorCriticalOn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/FactorCritical.html#SimpleGraph.IsFactorCriticalOn) is the definition of 4.1, with odd size, connectivity of the induced subgraph, and the odd cliques as examples. It is what the Gallai–Edmonds theorem says the components of `D(G)` are.

### Roadmap coverage

- **Layer 2** is done, including the augmentation step of 2.1.
- **Layer 3** is done except for the edge cover formula of 3.2, which needs the edge cover number.
- **Layer 1** is partial. The matching number, maximum matchings, their existence and `2ν ≤ n` were in the library before this roadmap was first reported, and `α + τ = n` is now proved. Still missing are the edge cover number `ρ`, the identity `ν + ρ = n`, and Kőnig's edge cover theorem (1.3). Whether the equivalence of `2ν = n` with having a perfect matching is stated is not established here.
- **Layer 4** is partial: 4.1 and 4.2 are done, while 4.3 (the decomposition) and 4.4 (the structure of maximum matchings) are untouched.
- **Layer 5** is untouched.

## The frontier

- **The edge cover number and `ν + ρ = n`.** This needs the `ℕ∞`-valued infimum `edgeCoverNum` and Schrijver's two-sided route. It unblocks both the edge cover formula of 3.2 and Kőnig's edge cover theorem of 1.3. Kőnig's matching theorem, which 1.3 consumes, is already present in Tau Ceti as `SimpleGraph.IsBipartite.matchingNum_eq_vertexCoverNum`.
- **Petersen's theorem (5.1).** A bridgeless cubic graph has a perfect matching. It depends on none of the layers here, only on Mathlib's `SimpleGraph.tutte` and an edge-counting argument, so it can be done now.
- **The Gallai–Edmonds decomposition (4.3).** This needs the sets `D`, `A` and `C`, the stability lemma `ν(G − a) = ν(G) − 1` for `a ∈ A`, and then the three conclusions. Gallai's lemma and the Tutte–Berge inequality are already available.
- **Maximum matchings and the decomposition (4.4).** This follows 4.3 by the equality case of the Tutte–Berge inequality at `U = A(G)`.
- **Vertex-transitive graphs (5.2).** This waits only on the set `D(G)` from 4.3. Gallai's lemma and the odd order of factor-critical sets are already in place.
