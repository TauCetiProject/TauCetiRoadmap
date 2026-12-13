<!--tauceti-status:v1 {"roadmap":"GraphSpectra","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the triangle identity ∑θᵢ³ = 6t (1.3) and the variational formula for ν_{n−1} (1.5)","state":"partial"},{"id":"Layer 2","remaining":"Hamming regularity, J(n,2) ≅ L(Kₙ), complete multipartite degrees (2.1), and every multiset spectrum of 2.6 except the path","state":"partial"},{"id":"Layer 3","remaining":"θ₁ = k for regular graphs (3.2); Motzkin–Straus, Hong, Wilf, Nikiforov (3.5); 3.4 and 3.6–3.9","state":"partial"}],"readme_sha":"c5b9529bf04f31a954ec32975a7e5aac8eef9dfebf8e5ffe7093ef15e95a3064","roadmap":"GraphSpectra","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: GraphSpectra

This file documents the status of the GraphSpectra roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three layers are partial. Layer 1 lacks only the triangle identity and the variational formula. Layer 2 has the path and line graphs of regular graphs, but none of the multiset spectra built from orthogonal idempotents. Layer 3 has Perron–Frobenius, the distinct-eigenvalue theorems, the degree bounds for connected graphs and half of the index bounds. Its sections 3.4 and 3.6–3.9 have not begun.

### Named results

- **Perron–Frobenius for connected graphs** — the largest adjacency eigenvalue θ₁ of a connected graph is simple, with an eigenvector whose entries are all positive ([`Connected.perronFrobenius`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/PerronFrobenius.html#SimpleGraph.Connected.perronFrobenius)).
- **The index and the maximum degree** — a connected graph has θ₁ = k_max exactly when it is regular ([`Connected.largestEigenvalue_eq_maxDegree_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/PerronFrobenius.html#SimpleGraph.Connected.largestEigenvalue_eq_maxDegree_iff)). A connected graph that is not regular has k_min < 2m/n < θ₁ < k_max.
- **Stanley's bound** — a graph with m edges has θ₁ ≤ (√(8m+1) − 1)/2, with equality exactly for a complete graph on some set of vertices plus isolated vertices ([`largestEigenvalue_le_stanley`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Stanley.html#SimpleGraph.largestEigenvalue_le_stanley)).
- **The diameter bound on distinct eigenvalues** — a connected graph of diameter d has at least d + 1 distinct eigenvalues of A, of L and of Q, and one with exactly two is complete ([`diam_add_one_le_card_adjSpectrum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/DistinctEigenvalues.html#SimpleGraph.diam_add_one_le_card_adjSpectrum)).
- **The spectrum of the line graph of a regular graph** — if G is k-regular on n vertices with k ≥ 2, then L(G) has eigenvalues θ + k − 2 for the eigenvalues θ of G, together with −2 of multiplicity kn/2 − n ([`adjSpectrum_lineGraph_of_isRegular`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LineGraph/Spectrum.html#SimpleGraph.adjSpectrum_lineGraph_of_isRegular)).

### Notable definitions and infrastructure

- **Spectra from orthogonal idempotents** ([`Matrix.IsHermitian.map_eigenvalues₀_eq_sum_replicate_rank`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Idempotents.html#Matrix.IsHermitian.map_eigenvalues₀_eq_sum_replicate_rank), with the adjacency form [`adjSpectrum_eq_sum_replicate_rank`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum.html#SimpleGraph.adjSpectrum_eq_sum_replicate_rank)). A decomposition M = ∑ θᵢEᵢ into complete orthogonal idempotents becomes the multiset with θᵢ repeated rank Eᵢ times. The remaining multiset spectra of 2.6 go through it.
- **The signless Laplacian and the unsigned incidence matrix** ([`signlessLapMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless.html#SimpleGraph.signlessLapMatrix)). The identities UUᵀ = Q and UᵀU = 2I + A(L(G)) ([`transpose_mul_unsignedIncMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LineGraph/Spectrum.html#SimpleGraph.transpose_mul_unsignedIncMatrix)) carry spectra between a regular graph and its line graph. The nullity of Q is the number of bipartite components ([`finrank_ker_signlessLapMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless/Kernel.html#SimpleGraph.finrank_ker_signlessLapMatrix)).
- **The pendant-vertex recursion** χ_G = Xχ_{G−v} − χ_{G−u−v} ([`charpoly_adjMatrix_of_leaf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Charpoly.html#SimpleGraph.charpoly_adjMatrix_of_leaf)), together with the derivative of the characteristic polynomial ([`Matrix.derivative_charpoly`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Derivative.html#Matrix.derivative_charpoly)). The grafting of pendant paths in 3.4 rests on these.

### Roadmap coverage

- **Layer 1 is partial.** 1.1, 1.2, 1.4 and 1.6 are done. 1.7 is done for disjoint unions and components, which split all three spectra and characteristic polynomials, and isomorphism invariance is in place for the adjacency characteristic polynomial. 1.8 is done, though the identity rank Eᵢ = tr Eᵢ does not appear among the landed declarations. 1.3 has the Laplacian traces but not the triangle identity ∑θᵢ³ = 6t, and 1.5, the variational formula, is untouched.
- **Layer 2 is partial.** 2.2 and 2.4 are done. 2.3 lacks the regularity of H(d, q), and 2.5 lacks J(n, 2) ≅ L(Kₙ). 2.1 is untouched. Of 2.6, only the path's adjacency spectrum has landed.
- **Layer 3 is partial.** 3.1 and 3.3 are done. 3.2 is done except θ₁ = k for k-regular graphs. 3.5 has Stanley's bound with its equality case, Nosal's bound and Hofmeister's bound, but not Motzkin–Straus, Hong, Wilf or Nikiforov. 3.4 and 3.6–3.9 are untouched.

## The frontier

- **Multiset spectra of the standard graphs (2.6)** — with 1.8 in place, build idempotent systems for complete, complete bipartite and equipartite graphs, cycles and hypercubes. The Johnson, Kneser and Petersen cases also need the idempotents of AssociationSchemes 5.1.
- **The index of a regular graph (3.2)** — prove θ₁ = k for a k-regular graph on a nonempty vertex type, from A𝟙 = k𝟙 and θ₁ ≤ k_max. This closes 3.2 and is the entry point for Hoffman's polynomial (3.6), bipartiteness of regular graphs (3.7) and the regular complement (3.8).
- **The rest of 3.5** — Motzkin–Straus, then Wilf's and Nikiforov's clique bounds, which the README derives from it, and Hong's bound for connected graphs with its equality case. The tree upper bound in 3.4 uses Hong's bound.
- **Monotonicity and extremes of the index (3.4)** — strict monotonicity under subgraphs, the spanning-subgraph inequality for characteristic polynomials, grafting of pendant paths, and the tree and connected-graph extremes. The tools it calls for from 1.2, 1.7 and the path spectrum are available.
- **Remaining Layer 1 and Layer 2 API** — the triangle identity, the variational formula for ν_{n−1} (which needs RandomMatrices 1.2), the regularity of H(d, q), J(n, 2) ≅ L(Kₙ), and the degrees in complete multipartite graphs.
