<!--tauceti-status:v1 {"roadmap":"GraphSpectra","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4","ts":"2026-12-07T06:26:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"nullity of Q, triangle identity, variational formula (1.5), disjoint unions and components (1.7), spectra from orthogonal idempotents (1.8)","state":"partial"},{"id":"Layer 2","remaining":"Hamming regularity, J(n,2) ≅ L(Kₙ), complete multipartite degrees (2.1), and every multiset spectrum of 2.6 except the path","state":"partial"},{"id":"Layer 3","remaining":"θ₁ = k for regular graphs (3.2), then 3.3–3.9: degree bounds, index monotonicity and extremes, clique bounds, Hoffman, complement, main eigenvalues","state":"partial"}],"readme_sha":"c5b9529bf04f31a954ec32975a7e5aac8eef9dfebf8e5ffe7093ef15e95a3064","roadmap":"GraphSpectra","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4"}-->
# Status: GraphSpectra

This file documents the status of the GraphSpectra roadmap up until `361a4da` (2026-12-07T06:26:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three layers have begun. Perron–Frobenius for connected graphs and the distinct-eigenvalue theorems open Layer 3. Layer 2 has the path, the line graphs of regular graphs, and the Hamming and Johnson graphs, but none of the multiset spectra that need orthogonal idempotents. Layer 1 lacks the nullity of Q, the triangle identity, the variational formula, disjoint unions and spectra from idempotents.

### Named results

- **Perron–Frobenius for connected graphs** — the largest adjacency eigenvalue θ₁ of a connected graph is simple, with an eigenvector whose entries are all positive ([`Connected.perronFrobenius`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/PerronFrobenius.html#SimpleGraph.Connected.perronFrobenius)). Every nonzero nonnegative eigenvector belongs to θ₁ and is positive ([`Connected.eigenvalue_eq_of_nonneg`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/PerronFrobenius.html#SimpleGraph.Connected.eigenvalue_eq_of_nonneg)).
- **The diameter bound on distinct eigenvalues** — a connected graph of diameter d has at least d + 1 distinct eigenvalues of A, of L and of Q ([`diam_add_one_le_card_adjSpectrum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/DistinctEigenvalues.html#SimpleGraph.diam_add_one_le_card_adjSpectrum)). It follows that a connected graph with exactly two distinct eigenvalues is complete ([`Connected.eq_top_of_card_adjSpectrum_toFinset_eq_two`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/DistinctEigenvalues.html#SimpleGraph.Connected.eq_top_of_card_adjSpectrum_toFinset_eq_two)).
- **The spectrum of the line graph of a regular graph** — if G is k-regular on n vertices with k ≥ 2, then L(G) has eigenvalues θ + k − 2 for the eigenvalues θ of G, together with −2 of multiplicity kn/2 − n ([`adjSpectrum_lineGraph_of_isRegular`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LineGraph/Spectrum.html#SimpleGraph.adjSpectrum_lineGraph_of_isRegular)).
- **The spectra of the path** — A(Pₙ) has the n simple eigenvalues 2cos(π(j+1)/(n+1)) ([`adjSpectrum_pathGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.html#SimpleGraph.adjSpectrum_pathGraph)), and L(Pₙ) has 2 − 2cos(πj/n) ([`lapSpectrum_pathGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathGraph/LapSpectrum.html#SimpleGraph.lapSpectrum_pathGraph)).
- **The pendant-vertex recursion** — if v is a leaf with neighbour u, then χ_G = Xχ_{G−v} − χ_{G−u−v} over any commutative ring ([`charpoly_adjMatrix_of_leaf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Charpoly.html#SimpleGraph.charpoly_adjMatrix_of_leaf)). Together with the derivative formula ([`Matrix.derivative_charpoly`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Derivative.html#Matrix.derivative_charpoly)), it is what the grafting of pendant paths in Layer 3 will rest on.

### Notable definitions and infrastructure

- **The signless Laplacian and the unsigned incidence matrix** ([`signlessLapMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless.html#SimpleGraph.signlessLapMatrix)). The two identities UUᵀ = Q and UᵀU = 2I + A(L(G)) ([`transpose_mul_unsignedIncMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LineGraph/Spectrum.html#SimpleGraph.transpose_mul_unsignedIncMatrix)) transfer spectra between a regular graph and its line graph, and they show that line-graph eigenvalues are at least −2.
- **The multiset spectra** ([`adjSpectrum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum.html#SimpleGraph.adjSpectrum), with its Laplacian analogues). Multiplicity is eigenspace dimension, so simplicity and distinct-eigenvalue counts are statements about multisets.
- **The Hamming graph** ([`hammingGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hamming.html#SimpleGraph.hammingGraph)), with the hypercube as H(d, 2). Its graph distance is the Hamming distance, and the splitting H(d+1, q) ≅ H(d, q) □ K_q is the induction step the Hamming spectrum in 2.6 calls for.

### Roadmap coverage

- **Layer 1 is partial.** 1.2 (spectra and characteristic polynomials), 1.4 (the degree bound νᵢ, qᵢ ≤ 2k_max) and 1.6 (irreducibility) are done. 1.1 is done except the nullity of Q, and 1.3 has the Laplacian traces but not the triangle identity. 1.5 (the variational formula), 1.7 (disjoint unions, isomorphisms, components) and 1.8 (spectra from orthogonal idempotents) are untouched.
- **Layer 2 is partial.** 2.2 (the Laplacian of the path) and 2.4 (Johnson, Kneser and Petersen API) are done. 2.3 lacks the regularity of H(d, q). 2.5 lacks J(n, 2) ≅ L(Kₙ). 2.1 (degrees of complete multipartite graphs) is untouched. Of 2.6, only the path's adjacency spectrum has landed.
- **Layer 3 is partial.** 3.1 (distinct eigenvalues) is done, and 3.2 is done except θ₁ = k for k-regular graphs. 3.3–3.9 are untouched.

## The frontier

- **The index of a regular graph (3.2)** — show that θ₁ = k for a k-regular graph on a nonempty vertex type. The README derives this from A𝟙 = k𝟙 and the bound θ₁ ≤ k_max of SpectralGraphBounds 1.2. This closes 3.2.
- **Spectrum from orthogonal idempotents (1.8)** — turn M = ∑θᵢEᵢ with complete orthogonal idempotents into the multiset ∑ replicate(rank Eᵢ) θᵢ. Every remaining spectrum in 2.6 runs through it; the Johnson and Kneser cases also need the idempotents of AssociationSchemes 5.1.
- **Layer 3 beyond Perron–Frobenius** — the strict degree bound for connected graphs (3.3), Hoffman's polynomial (3.6), bipartiteness of regular graphs (3.7) and the complement (3.8) all rest on 3.2, which is now nearly complete. Monotonicity and the tree extremes (3.4) also need 1.7.
- **Remaining Layer 1** — the nullity of Q as the number of bipartite components, the triangle identity ∑θᵢ³ = 6t, the variational formula for ν_{n−1}, and the block-diagonal spectra of disjoint unions and components.
- **Remaining Layer 2 API** — the regularity of H(d, q) of degree d(q − 1), J(n, 2) ≅ L(Kₙ), and the degrees n − |Pᵢ| in complete multipartite graphs.
