<!--tauceti-status:v1 {"roadmap":"GraphSpectra","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the triangle identity ∑θᵢ³ = 6t (1.3)","state":"partial"},{"id":"Layer 2","remaining":"J(n, 2) ≅ L(Kₙ) (2.5); spectra of cycles, Hamming graphs, hypercubes, Johnson, Kneser and Petersen graphs (2.6)","state":"partial"},{"id":"Layer 3","remaining":"3.4 beyond monotonicity; Motzkin–Straus, Hong, Wilf, Nikiforov (3.5); Hoffman's polynomial (3.6); 3.7; main eigenvalues (3.9)","state":"partial"}],"readme_sha":"c5b9529bf04f31a954ec32975a7e5aac8eef9dfebf8e5ffe7093ef15e95a3064","roadmap":"GraphSpectra","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
# Status: GraphSpectra

This file documents the status of the GraphSpectra roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three layers are partial, though each is much closer to done than before. Layer 1 lacks only the triangle identity. Layer 2 lacks J(n, 2) ≅ L(Kₙ) and the multiset spectra that need tensor-product or association-scheme idempotents. Layer 3 has Perron–Frobenius, the degree bounds, the complement and monotonicity of the index. Hoffman's polynomial, the bipartiteness of regular graphs and main eigenvalues have not begun.

### Named results

- **Perron–Frobenius for connected graphs** — the largest adjacency eigenvalue θ₁ of a connected graph is simple, with an eigenvector whose entries are all positive ([`Connected.perronFrobenius`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/PerronFrobenius.html#SimpleGraph.Connected.perronFrobenius)).
- **Monotonicity of the index** — a subgraph H of G, not necessarily induced, has θ₁(H) ≤ θ₁(G), strictly if G is connected and H misses a vertex or an edge ([`Copy.largestEigenvalue_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Copy.html#SimpleGraph.Copy.largestEigenvalue_le)).
- **Stanley's bound** — a graph with m edges has θ₁ ≤ (√(8m+1) − 1)/2. Equality holds exactly for a complete graph on some set of vertices plus isolated vertices ([`largestEigenvalue_le_stanley`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Stanley.html#SimpleGraph.largestEigenvalue_le_stanley)).
- **The spectrum of the line graph of a regular graph** — if G is k-regular with k ≥ 2, L(G) has eigenvalues θ + k − 2, together with −2 of multiplicity kn/2 − n ([`adjSpectrum_lineGraph_of_isRegular`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LineGraph/Spectrum.html#SimpleGraph.adjSpectrum_lineGraph_of_isRegular)).
- **The spectrum of the complement of a regular graph** — for G k-regular on n ≥ 1 vertices, Ḡ has eigenvalues n − k − 1 and −1 − θ, where θ runs over the spectrum of G with one copy of k removed ([`IsRegularOfDegree.adjSpectrum_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/Complement.html#SimpleGraph.IsRegularOfDegree.adjSpectrum_compl)).

### Notable definitions and infrastructure

- **Spectra from orthogonal idempotents** ([`adjSpectrum_eq_sum_replicate_rank`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum.html#SimpleGraph.adjSpectrum_eq_sum_replicate_rank)). A decomposition A = ∑ θᵢEᵢ into complete orthogonal idempotents becomes the multiset with θᵢ repeated rank Eᵢ times. The trace of an idempotent matrix is its rank ([`IsIdempotentElem.trace_eq_rank`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Trace/Idempotent.html#Matrix.IsIdempotentElem.trace_eq_rank)), which is the form AssociationSchemes supplies.
- **The signless Laplacian and the unsigned incidence matrix** ([`signlessLapMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless/Basic.html#SimpleGraph.signlessLapMatrix)). The identities UUᵀ = Q and UᵀU = 2I + A(L(G)) carry spectra between a regular graph and its line graph.
- **The box product as a Kronecker sum** ([`adjMatrix_boxProd`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/BoxProd.html#SimpleGraph.adjMatrix_boxProd)). A(G □ H) = A(G) ⊗ I + I ⊗ A(H). With H(d+1, q) ≅ H(d, q) □ K_q, this is the route to the Hamming and hypercube spectra.

### Roadmap coverage

- **Layer 1 is partial.** 1.1, 1.2, 1.4 and 1.6–1.8 are done.
  - The variational formula (1.5) is in the tree as a pair: a lower bound a(G)·xᵀx ≤ xᵀLx for x ⟂ 𝟙 ([`algebraicConnectivity_mul_dotProduct_self_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/AlgebraicConnectivity.html#SimpleGraph.algebraicConnectivity_mul_dotProduct_self_le)) and a nonzero x ⟂ 𝟙 that attains it ([`exists_dotProduct_mulVec_le_algebraicConnectivity_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/AlgebraicConnectivity.html#SimpleGraph.exists_dotProduct_mulVec_le_algebraicConnectivity_mul)).
  - 1.3 lacks ∑θᵢ³ = 6t. Only the characteristic-polynomial form is there: the coefficient of t^{n−3} is −2t ([`coeff_charpoly_adjMatrix_card_sub_three`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Charpoly/Coeff.html#SimpleGraph.coeff_charpoly_adjMatrix_card_sub_three)).
- **Layer 2 is partial.** 2.1–2.4 are done, and the tree has the regularity of H(d, q) ([`hammingGraph_isRegularOfDegree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamming.html#SimpleGraph.hammingGraph_isRegularOfDegree)). 2.5 lacks J(n, 2) ≅ L(Kₙ). Of 2.6, the spectra of Kₙ, K_{a,b}, K_{r×t} and Pₙ are done. Cycles, Hamming graphs, hypercubes and the Johnson, Kneser and Petersen graphs are missing.
- **Layer 3 is partial.**
  - 3.1, 3.3 and 3.8 are done.
  - 3.2 is done: θ₁ = k for a k-regular graph is in the tree ([`IsRegularOfDegree.largestEigenvalue_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.IsRegularOfDegree.largestEigenvalue_eq)).
  - 3.4 has only monotonicity.
  - 3.5 has Stanley, Nosal and Hofmeister but lacks Motzkin–Straus, Hong, Wilf and Nikiforov.
  - 3.6, 3.7 and 3.9 are untouched.

## The frontier

- **Hamming graphs and hypercubes (2.6)** — the Kronecker-sum form of A(G □ H) and the splitting H(d+1, q) ≅ H(d, q) □ K_q are in place. What remains is to show that Kronecker products of idempotents form a complete orthogonal system, and then to count ranks C(d, i)(q − 1)^i. Cycles need their own rank-one projections onto characters.
- **The rest of 3.4** — the spanning-subgraph inequality for characteristic polynomials, grafting of pendant paths, and the extremes of θ₁ over trees and connected graphs. These can now draw on monotonicity, the derivative formula and the pendant-vertex recursion. The tree upper bound θ₁ ≤ √(n − 1) also needs Hong's bound.
- **The rest of 3.5** — Motzkin–Straus, then Wilf's and Nikiforov's clique bounds derived from it, and Hong's bound for connected graphs with its equality case.
- **Regular graphs (3.6, 3.7)** — Hoffman's criterion and polynomial J = h(A), and that a connected k-regular graph is bipartite exactly when θₙ = −k. Both start from θ₁ = k, which is available.
- **Remaining smaller targets** — J(n, 2) ≅ L(Kₙ), ∑θᵢ³ = 6t, and the main eigenvalues of 3.9. Also the Johnson, Kneser and Petersen spectra, which need the primitive idempotents of AssociationSchemes 5.1.
