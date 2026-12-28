<!--tauceti-status:v1 {"roadmap":"MatchingPolynomial","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.2 divisibility: mu(G) divides mu(pathTree G u) in Z[X] for connected G","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"80def46cbfee7dc7fb861cdd3e733637f0fd20d1b079c45aacf41daeeb1e3431","roadmap":"MatchingPolynomial","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: MatchingPolynomial

This file documents the status of the MatchingPolynomial roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four headline theorems are proved: the forest theorem, the Godsil–Gutman average, Godsil's identity for the path tree, and the Heilmann–Lieb theorem with the `2√(d − 1)` root bound. Layers 1, 2 and 4 are done. Layer 3 lacks only the divisibility corollary, that `μ(G)` divides `μ(T)` for connected `G`.

### Named results

- **The Heilmann–Lieb theorem** — the matching polynomial of every finite graph is real-rooted ([`SimpleGraph.splits_matchingPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Roots.html#SimpleGraph.splits_matchingPolynomial)). Deleting any vertex gives a polynomial whose roots interlace the original ones, counting multiplicities ([`SimpleGraph.interlaces_sortedRoots_matchingPolynomial_induce_compl_singleton`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Roots.html#SimpleGraph.interlaces_sortedRoots_matchingPolynomial_induce_compl_singleton)).
- **The Heilmann–Lieb root bound** — if every degree is at most `d ≥ 2`, every root of `μ(G)` in a normed field has norm at most `2√(d − 1)` ([`SimpleGraph.norm_le_of_isRoot_matchingPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Roots.html#SimpleGraph.norm_le_of_isRoot_matchingPolynomial)). This covers the README's bound on absolute values of real roots.
- **Godsil's identity** — for every graph `G` on a finite vertex type, every vertex `u` and the path tree `T` at `u`, `μ(G − u) μ(T) = μ(G) μ(T − u)` ([`SimpleGraph.matchingPolynomial_induce_mul_pathTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathTree/MatchingPolynomial.html#SimpleGraph.matchingPolynomial_induce_mul_pathTree)).
- **The forest theorem** — the characteristic polynomial `det(xI − A)` of a finite graph equals `μ(G)` exactly when the graph is a forest ([`SimpleGraph.charpoly_adjMatrix_eq_matchingPolynomial_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Forest.html#SimpleGraph.charpoly_adjMatrix_eq_matchingPolynomial_iff)).
- **The Godsil–Gutman theorem** — the characteristic polynomials of the `2^|E|` signed adjacency matrices sum to `2^|E| μ(G)`, so a uniformly random signing has expected characteristic polynomial `μ(G)` ([`SimpleGraph.sum_charpoly_signedAdjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Charpoly.html#SimpleGraph.sum_charpoly_signedAdjMatrix)).

### Notable definitions and infrastructure

- **The matching polynomial** ([`SimpleGraph.matchingPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Polynomial.html#SimpleGraph.matchingPolynomial)), in the roadmap's signed convention over `ℤ[X]`. Its vertex and edge recursions, its derivative identity and its multiplicativity on disjoint unions are the tools every later layer uses.
- **Godsil's path tree** ([`SimpleGraph.pathTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathTree/Basic.html#SimpleGraph.pathTree)). Its structural facts reduce statements about `μ(G)` to statements about a tree. It is a tree, it is isomorphic to `G` when `G` is a tree, and [deleting its root](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathTree/RootDeletion.html#SimpleGraph.pathTreeRootDeletionIso) leaves the path trees of `G − u` at the neighbours of `u`.
- **Sorted real roots and interlacing** ([`Polynomial.sortedRoots`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Basic.html#Polynomial.sortedRoots)). This plays the role of the README's `sortedRealRoots`. Two general facts come with it: interlacing [can be read off root counts](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Basic.html#Polynomial.interlaces_sortedRoots_iff), and it [survives multiplying by a common factor](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Basic.html#Polynomial.interlaces_sortedRoots_mul_right_iff). With [Cauchy interlacing for characteristic polynomials of principal submatrices](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Interlacing.html#Matrix.IsHermitian.interlaces_sortedRoots_charpoly_submatrix), these move interlacing from path trees back to `G`.

### Roadmap coverage

Layers 1, 2 and 4 are done.

- **Layer 1:** all of 1.1, with both recursions of 1.2.
- **Layer 2:** the signed average of 2.1, and both directions of the forest theorem of 2.2.
- **Layer 4:** real-rootedness, interlacing under vertex deletion and the root bound. For forests, interlacing is proved more generally, for every induced subforest.
- **Layer 3 is partial.** 3.1 is done, and so is Godsil's identity in 3.2. Divisibility for connected graphs, `matchingPolynomial_dvd_pathTree`, has no counterpart in the tree.

Whether the README's worked examples, such as the Petersen graph, `K₄` and small cycles, have been formalised as matching-polynomial computations is not established here.

## The frontier

- **Divisibility for connected graphs** — prove that `μ(G)` divides `μ(pathTree G u)` in `ℤ[X]` when `G` is connected. Godsil's identity, multiplicativity and the monicity of `μ(G − u)` are all in place, so only the induction over the components of `G − u` remains. Connectedness is genuinely needed.
- **The worked examples** — the README's checks: `μ` of the Petersen graph, `K₄`, the 4- and 5-cycles, the path trees of the triangle and the 4-cycle, and the single edge showing that the root bound fails for `d = 1`. These were not found among the documented declarations searched.
