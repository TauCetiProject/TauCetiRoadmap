<!--tauceti-status:v1 {"roadmap":"GraphSpectra","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"J(n, 2) ≅ L(Kₙ) (2.5); spectra of Hamming graphs, hypercubes, Johnson, Kneser and Petersen graphs (2.6)","state":"partial"},{"id":"Layer 3","remaining":"grafting and extremes of the index over connected graphs and trees (3.4); Hong's bound (3.5); bipartite regular graphs (3.7); main eigenvalues (3.9)","state":"partial"}],"readme_sha":"c5b9529bf04f31a954ec32975a7e5aac8eef9dfebf8e5ffe7093ef15e95a3064","roadmap":"GraphSpectra","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: GraphSpectra

This file documents the status of the GraphSpectra roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, now that the triangle identity has landed. Layers 2 and 3 are partial. Layer 2 lacks J(n, 2) ≅ L(Kₙ) and the Hamming, hypercube, Johnson, Kneser and Petersen spectra. Layer 3 has Perron–Frobenius, Hoffman's polynomial, the complement and every clique bound except Hong's. It lacks grafting and the extremes of the index, and nothing has landed for the bipartiteness of regular graphs or for main eigenvalues.

### Named results

- **Perron–Frobenius for connected graphs** — the largest adjacency eigenvalue θ₁ of a connected graph is simple and has an eigenvector whose entries are all positive ([`Connected.perronFrobenius`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/PerronFrobenius.html#SimpleGraph.Connected.perronFrobenius)).
- **Hoffman's criterion and polynomial** — a connected graph is regular exactly when J is a polynomial in A ([`Connected.isRegular_iff_exists_aeval_eq_of_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Regular.html#SimpleGraph.Connected.isRegular_iff_exists_aeval_eq_of_one)). For a k-regular graph the polynomial is n∏_{θ≠k}(X − θ)/(k − θ) ([`Connected.ones_eq_aeval_hoffmanPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Regular.html#SimpleGraph.Connected.ones_eq_aeval_hoffmanPolynomial)).
- **The Motzkin–Straus inequality, with Wilf's and Nikiforov's bounds** — nonnegative v satisfy vᵀAv ≤ (1 − 1/ω)(∑v)², with equality on a largest clique ([`dotProduct_mulVec_adjMatrix_le_cliqueNum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/MotzkinStraus.html#SimpleGraph.dotProduct_mulVec_adjMatrix_le_cliqueNum)). It gives θ₁ ≤ (1 − 1/ω)n and θ₁² ≤ 2(1 − 1/ω)m ([`largestEigenvalue_le_cliqueNum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/MotzkinStraus.html#SimpleGraph.largestEigenvalue_le_cliqueNum)).
- **The spanning-subgraph inequality** — if H ≤ G, then χ_H(x) ≥ χ_G(x) for all x ≥ θ₁(G). The inequality is strict when G is connected and H is a proper spanning subgraph ([`Connected.eval_charpoly_adjMatrix_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Charpoly/SpanningSubgraph.html#SimpleGraph.Connected.eval_charpoly_adjMatrix_lt)). This is the step that grafting rests on.
- **The spectrum of the line graph of a regular graph** — if G is k-regular with k ≥ 2, L(G) has eigenvalues θ + k − 2, together with −2 of multiplicity kn/2 − n ([`adjSpectrum_lineGraph_of_isRegular`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LineGraph/Spectrum.html#SimpleGraph.adjSpectrum_lineGraph_of_isRegular)).

### Notable definitions and infrastructure

- **Spectra from orthogonal idempotents** ([`adjSpectrum_eq_sum_replicate_rank`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum.html#SimpleGraph.adjSpectrum_eq_sum_replicate_rank)). A decomposition A = ∑ θᵢEᵢ becomes the multiset in which each θᵢ appears rank Eᵢ times. Every multiset spectrum of 2.6 so far comes from it, including the cycle ([`adjSpectrum_cycleGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/CycleGraph/AdjSpectrum.html#SimpleGraph.adjSpectrum_cycleGraph)).
- **Kronecker products of idempotents** ([`CompleteOrthogonalIdempotents.kronecker`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Kronecker/Idempotents.html#CompleteOrthogonalIdempotents.kronecker)). Products of two complete orthogonal families form a complete orthogonal family, and their ranks multiply. With the box product written as a Kronecker sum ([`adjMatrix_boxProd`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/BoxProd.html#SimpleGraph.adjMatrix_boxProd)), this is the route to the Hamming spectra.
- **The signless Laplacian and the unsigned incidence matrix** ([`signlessLapMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless/Basic.html#SimpleGraph.signlessLapMatrix)). The identities UUᵀ = Q and UᵀU = 2I + A(L(G)) carry spectra between a regular graph and its line graph.

### Roadmap coverage

- **Layer 1 is done.** Sections 1.1–1.8 are all in the tree. The last piece was ∑θᵢ³ = 6t ([`sum_map_pow_three_adjSpectrum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum.html#SimpleGraph.sum_map_pow_three_adjSpectrum)).
- **Layer 2 is partial.** Sections 2.1–2.4 are done. Of 2.5, only J(n, 2) ≅ L(Kₙ) is missing. Of 2.6, the spectra of Kₙ, K_{a,b}, K_{r×t}, Pₙ and Cₙ are done. The Hamming, hypercube, Johnson, Kneser and Petersen spectra are missing.
- **Layer 3 is partial.** Sections 3.1–3.3, 3.6 and 3.8 are done. Section 3.4 has monotonicity and the spanning-subgraph inequality, but not grafting or the extremes of θ₁ over connected graphs and trees. Section 3.5 lacks only Hong's bound. Sections 3.7 and 3.9 are untouched.

## The frontier

- **Hamming graphs and hypercubes (2.6)** — every ingredient is now in place: the Kronecker sum for A(G □ H), the splitting H(d+1, q) ≅ H(d, q) □ K_q, Kronecker products of idempotents, and the averaging matrix J/q. What remains is to assemble them and count the ranks C(d, i)(q − 1)^i. The hypercube is then the case q = 2.
- **Grafting and the extremes of the index (3.4)** — the spanning-subgraph inequality, the pendant-vertex recursion and strict monotonicity are in place, so grafting pendant paths is the next step. After it come the lower bound 2cos(π/(n+1)) for trees and connected graphs, whose value for the path is already proved ([`largestEigenvalue_pathGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.html#SimpleGraph.largestEigenvalue_pathGraph)), and the upper bound n − 1. The tree bound √(n − 1) also needs Hong's bound.
- **Hong's bound (3.5)** — θ₁ ≤ √(2m − n + 1) for connected graphs, with equality exactly for K_{1,n−1} and Kₙ. It is the last missing clique-and-edge bound.
- **Bipartiteness of regular graphs (3.7)** — the supplier criterion is in the tree: a connected graph is bipartite iff −r is an eigenvalue, where r is the Perron root ([`isBipartite_iff_neg_mem_spectrum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/BipartiteSpectrum.html#SimpleGraph.isBipartite_iff_neg_mem_spectrum)). Combined with θ₁ = k, it should give θₙ = −k quickly.
- **Remaining smaller targets** — J(n, 2) ≅ L(Kₙ) and the main eigenvalues of 3.9. The Johnson, Kneser and Petersen spectra need the primitive idempotents of AssociationSchemes 5.1.
