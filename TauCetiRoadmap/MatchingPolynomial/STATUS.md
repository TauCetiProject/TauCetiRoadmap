<!--tauceti-status:v1 {"roadmap":"MatchingPolynomial","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"converse of the forest theorem: a graph with a cycle has charpoly different from its matching polynomial (girth coefficient argument)","state":"partial"},{"id":"Layer 3","remaining":"3.2: Godsil's identity mu(G-u) mu(T) = mu(G) mu(T-u) and divisibility of mu(T) by mu(G) for connected G","state":"partial"},{"id":"Layer 4","remaining":"sortedRealRoots, Heilmann-Lieb real-rootedness and interlacing, and the 2 sqrt(d-1) root bound","state":"untouched"}],"readme_sha":"80def46cbfee7dc7fb861cdd3e733637f0fd20d1b079c45aacf41daeeb1e3431","roadmap":"MatchingPolynomial","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: MatchingPolynomial

This file documents the status of the MatchingPolynomial roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The matching polynomial and its recursions (Layer 1) are done. The relation to characteristic polynomials is done except for the converse of the forest theorem. The path tree is built, but Godsil's identity and divisibility are not, and nothing on the roots (Heilmann–Lieb, interlacing, the `2√(d − 1)` bound) has begun.

### Named results

- **The Godsil–Gutman theorem** — the characteristic polynomials of the `2^|E|` signed adjacency matrices of a graph sum to `2^|E| μ(G)`, so a uniformly random signing has expected characteristic polynomial `μ(G)` ([`SimpleGraph.sum_charpoly_signedAdjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Charpoly.html#SimpleGraph.sum_charpoly_signedAdjMatrix)).
- **The forest theorem, one direction** — for a forest, `det(xI − A)` equals `μ(G)` ([`SimpleGraph.IsAcyclic.charpoly_adjMatrix_eq_matchingPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Forest.html#SimpleGraph.IsAcyclic.charpoly_adjMatrix_eq_matchingPolynomial)). The converse is not yet proved.
- **The vertex-deletion recursion** — `μ(G) = x μ(G − v) − Σ_(w ~ v) μ(G − v − w)` for every vertex `v` ([`SimpleGraph.matchingPolynomial_eq_X_mul_sub_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Polynomial.html#SimpleGraph.matchingPolynomial_eq_X_mul_sub_sum)). Its edge counterpart `μ(G) = μ(G − uv) − μ(G − u − v)` is [`SimpleGraph.matchingPolynomial_eq_deleteEdges_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Polynomial.html#SimpleGraph.matchingPolynomial_eq_deleteEdges_sub).
- **The derivative identity** — `μ(G)' = Σ_v μ(G − v)` ([`SimpleGraph.derivative_matchingPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Polynomial.html#SimpleGraph.derivative_matchingPolynomial)).
- **Multiplicativity** — the matching polynomial of a disjoint union is the product of the matching polynomials ([`SimpleGraph.matchingPolynomial_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Polynomial.html#SimpleGraph.matchingPolynomial_sum)).

### Notable definitions and infrastructure

- **The matching polynomial** ([`SimpleGraph.matchingPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Polynomial.html#SimpleGraph.matchingPolynomial)), in the roadmap's signed convention over `ℤ[X]`. It comes with its coefficients: monic of degree `n`, `−|E|` in degree `n − 2`, only powers of the parity of `n`, and a constant term that counts perfect matchings up to sign.
- **Signed adjacency matrices** ([`SimpleGraph.signedAdjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Signed.html#SimpleGraph.signedAdjMatrix)), indexed by signings `G.edgeSet → ℤˣ` and symmetric. These are what Godsil–Gutman averages over.
- **Godsil's path tree** ([`SimpleGraph.pathTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathTree/Basic.html#SimpleGraph.pathTree)). It is [a tree](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathTree/Basic.html#SimpleGraph.pathTree_isTree), its degrees are bounded by those of `G`, it is isomorphic to `G` when `G` is a tree, and the [root-deletion isomorphism](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathTree/RootDeletion.html#SimpleGraph.pathTreeRootDeletionIso) splits it into the path trees of `G − u` at the neighbours of `u`. Together these are every structural fact about the path tree that Godsil's identity needs.

### Roadmap coverage

Layer 1 is done: everything listed in 1.1 is proved, and so are both recursions of 1.2. Layer 2 is partial: 2.1 is done, but 2.2 has only the forest-to-equality direction, and the shortest-cycle coefficient argument for the converse is missing. Layer 3 is partial: 3.1 is done, and 3.2 (Godsil's identity and divisibility) is untouched. Layer 4 is untouched: there is no `sortedRealRoots`, no real-rootedness, no interlacing and no root bound. Whether the README's worked examples (Petersen graph, `K₄`, small cycles) have been formalised is not established here.

## The frontier

- **Godsil's identity** — prove `μ(G − u) μ(T) = μ(G) μ(T − u)` by induction on the number of vertices. Every input the README's route needs is in place: the vertex recursion, multiplicativity, the tree isomorphism and root deletion.
- **Divisibility for connected graphs** — `μ(G) ∣ μ(pathTree G u)` in `ℤ[X]`, from Godsil's identity and monicity of `μ(G − u)`. Connectedness is genuinely needed.
- **The converse of the forest theorem** — show that a graph with a cycle has `det(xI − A) ≠ μ(G)`, by comparing the coefficients at `x^(n − g)` for the girth `g`. This is independent of everything else outstanding.
- **Heilmann–Lieb real-rootedness and interlacing** — define sorted real roots and prove 4.1. This needs Godsil's identity and the forest theorem for the path tree, together with Cauchy interlacing for principal submatrices, which the README assigns to RandomMatrices §1.2.
- **The root bound `2√(d − 1)`** — for `d ≥ 2`, bound the tree eigenvalues by the diagonal-scaling and Gershgorin argument, then transfer the bound to `μ(G)` through divisibility. This waits on 3.2 and 4.1.
