<!--tauceti-status:v1 {"roadmap":"MatchingPolynomial","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.2: Godsil's identity mu(G-u) mu(T) = mu(G) mu(T-u) and divisibility of mu(pathTree G u) by mu(G) for connected G","state":"partial"},{"id":"Layer 4","remaining":"sortedRealRoots, Heilmann-Lieb real-rootedness and interlacing, and the 2 sqrt(d-1) root bound","state":"untouched"}],"readme_sha":"80def46cbfee7dc7fb861cdd3e733637f0fd20d1b079c45aacf41daeeb1e3431","roadmap":"MatchingPolynomial","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: MatchingPolynomial

This file documents the status of the MatchingPolynomial roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The matching polynomial with its recursions (Layer 1) and its relation to characteristic polynomials (Layer 2) are done, the latter including the full forest theorem. The path tree is built, but Godsil's identity and divisibility are not proved, and nothing on the roots (Heilmann–Lieb, interlacing, the `2√(d − 1)` bound) has begun.

### Named results

- **The forest theorem** — the characteristic polynomial `det(xI − A)` of a finite graph equals its matching polynomial `μ(G)` exactly when the graph is a forest ([`SimpleGraph.charpoly_adjMatrix_eq_matchingPolynomial_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Forest.html#SimpleGraph.charpoly_adjMatrix_eq_matchingPolynomial_iff)). The hard direction, that a graph with a cycle never has equality, is [`SimpleGraph.charpoly_adjMatrix_ne_matchingPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Charpoly.html#SimpleGraph.charpoly_adjMatrix_ne_matchingPolynomial).
- **The Godsil–Gutman theorem** — the characteristic polynomials of the `2^|E|` signed adjacency matrices of a graph sum to `2^|E| μ(G)`, so a uniformly random signing has expected characteristic polynomial `μ(G)` ([`SimpleGraph.sum_charpoly_signedAdjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Charpoly.html#SimpleGraph.sum_charpoly_signedAdjMatrix)).
- **The vertex-deletion recursion** — `μ(G) = x μ(G − v) − Σ_(w ~ v) μ(G − v − w)` for every vertex `v` ([`SimpleGraph.matchingPolynomial_eq_X_mul_sub_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Polynomial.html#SimpleGraph.matchingPolynomial_eq_X_mul_sub_sum)). Its edge counterpart `μ(G) = μ(G − uv) − μ(G − u − v)` is [`SimpleGraph.matchingPolynomial_eq_deleteEdges_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Polynomial.html#SimpleGraph.matchingPolynomial_eq_deleteEdges_sub).
- **The derivative identity** — `μ(G)' = Σ_v μ(G − v)` ([`SimpleGraph.derivative_matchingPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Polynomial.html#SimpleGraph.derivative_matchingPolynomial)).
- **Multiplicativity** — the matching polynomial of a disjoint union is the product of the matching polynomials ([`SimpleGraph.matchingPolynomial_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Polynomial.html#SimpleGraph.matchingPolynomial_sum)).

### Notable definitions and infrastructure

- **The matching polynomial** ([`SimpleGraph.matchingPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Polynomial.html#SimpleGraph.matchingPolynomial)), in the roadmap's signed convention over `ℤ[X]`: monic of degree `n`, with `−|E|` in degree `n − 2`, only powers of the parity of `n`, and a constant term counting perfect matchings up to sign.
- **Forests as graphs whose neighbour-permutations are involutions** ([`SimpleGraph.isAcyclic_iff_forall_involutive`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Acyclic.html#SimpleGraph.isAcyclic_iff_forall_involutive)): a finite graph is acyclic exactly when every permutation sending each moved vertex to a neighbour is an involution. It phrases acyclicity in the terms of the Leibniz expansion of `det(xI − A)`, where the forest theorem lives.
- **Godsil's path tree** ([`SimpleGraph.pathTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathTree/Basic.html#SimpleGraph.pathTree)). It is [a tree](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathTree/Basic.html#SimpleGraph.pathTree_isTree), its degrees are bounded by those of `G`, it is [isomorphic to `G` when `G` is a tree](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathTree/Basic.html#SimpleGraph.IsTree.pathTreeIso), and the [root-deletion isomorphism](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathTree/RootDeletion.html#SimpleGraph.pathTreeRootDeletionIso) splits it into the path trees of `G − u` at the neighbours of `u`. These are the structural facts Godsil's identity needs.

### Roadmap coverage

Layers 1 and 2 are done: all of 1.1 and both recursions of 1.2, the Godsil–Gutman average of 2.1, and both directions of the forest theorem of 2.2. Layer 3 is partial: 3.1 is done, while 3.2, Godsil's identity and divisibility for connected graphs, has nothing in the tree. Layer 4 is untouched: there is no `sortedRealRoots`, no real-rootedness, no interlacing and no root bound. Whether the README's worked examples (Petersen graph, `K₄`, small cycles) have been formalised is not established here.

## The frontier

- **Godsil's identity** — prove `μ(G − u) μ(T) = μ(G) μ(T − u)` for the path tree `T` at `u`, by induction on the number of vertices. Every input the README's route names is in place: the vertex recursion, multiplicativity, the tree isomorphism and root deletion.
- **Divisibility for connected graphs** — `μ(G) ∣ μ(pathTree G u)` in `ℤ[X]`, from Godsil's identity and monicity of `μ(G − u)`. Connectedness is genuinely needed.
- **Heilmann–Lieb real-rootedness and interlacing** — define sorted real roots and prove 4.1. This needs 3.2, the forest theorem for the path tree (now available), and Cauchy interlacing for principal submatrices, which the README assigns to RandomMatrices §1.2.
- **The root bound `2√(d − 1)`** — for `d ≥ 2`, bound tree eigenvalues by diagonal scaling and Gershgorin, then transfer the bound to `μ(G)` through divisibility. This waits on 3.2 and 4.1.
