<!--tauceti-status:v1 {"roadmap":"GraphSpectra","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"nullity of Q, triangle identity, Laplacian degree bound, variational formula, disjoint unions and components, spectra from orthogonal idempotents","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"c5b9529bf04f31a954ec32975a7e5aac8eef9dfebf8e5ffe7093ef15e95a3064","roadmap":"GraphSpectra","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: GraphSpectra

This file documents the status of the GraphSpectra roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the vocabulary, is mostly built. Its spectra and characteristic polynomials (1.2) and irreducibility (1.6) are complete, and the signless-Laplacian toolkit of 1.1 lacks only the nullity of Q. Layer 2 (standard graphs and line graphs) and Layer 3 (Perron–Frobenius and the index) have not begun.

### Named results

- **The derivative of the characteristic polynomial** — for any square matrix over a commutative ring, χ_M′ is the sum of the characteristic polynomials of the principal submatrices of order n − 1 ([`Matrix.derivative_charpoly`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Derivative.html#Matrix.derivative_charpoly)).
- **The pendant-vertex recursion** — if v has degree one and neighbour u, then χ_G = Xχ_{G−v} − χ_{G−u−v} over any commutative ring. Later work on grafting pendant paths relies on it ([`charpoly_adjMatrix_of_leaf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Charpoly.html#SimpleGraph.charpoly_adjMatrix_of_leaf)). It is proved by a sparse determinant expansion along the first row and column ([`Matrix.det_eq_sub_of_sparse_row_col`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/SparseRowCol.html#Matrix.det_eq_sub_of_sparse_row_col)).
- **Irreducibility of the adjacency matrix** — on at least two vertices, A is irreducible exactly when G is connected. This is the hypothesis that Perron–Frobenius for graphs needs ([`isIrreducible_adjMatrix_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Irreducible.html#SimpleGraph.isIrreducible_adjMatrix_iff)).
- **Sign conjugation of the Laplacian** — for a proper 2-colouring with diagonal sign matrix S, SLS = Q, so L and Q of a bipartite graph are similar ([`signDiagonal_mul_lapMatrix_mul_signDiagonal`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless.html#SimpleGraph.signDiagonal_mul_lapMatrix_mul_signDiagonal)).
- **Spectra of regular graphs** — for a k-regular graph, ν_{i+1} = k − θ_{n−i} at the reversed index and q_{i+1} = k + θ_{i+1} at the same index ([`IsRegularOfDegree.lapEigenvalues_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum.html#SimpleGraph.IsRegularOfDegree.lapEigenvalues_eq)).

### Notable definitions and infrastructure

- **The signless Laplacian** Q = D + A ([`signlessLapMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless.html#SimpleGraph.signlessLapMatrix)). It comes with its nonincreasing eigenvalue enumeration and its positive-semidefinite quadratic form, which is the sum of (u_x + u_y)² over the edges. The unsigned incidence identity UUᵀ = Q ([`unsignedIncMatrix_mul_transpose`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless.html#SimpleGraph.unsignedIncMatrix_mul_transpose)) is the starting point for the line-graph spectra of Layer 2.
- **The three multiset spectra** ([`adjSpectrum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum.html#SimpleGraph.adjSpectrum), together with the Laplacian and signless-Laplacian analogues). Each spectrum has n elements and equals the root multiset of its characteristic polynomial. The adjacency polynomial factors over its spectrum, and multiplicity equals eigenspace dimension ([`count_adjSpectrum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum.html#SimpleGraph.count_adjSpectrum)). This is the language in which Layer 2's multiset spectra are to be stated.
- **Edge decompositions** ([`edgeLapMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Basic.html#Sym2.edgeLapMatrix)). L and Q are each a sum of positive-semidefinite rank-one edge matrices (e_x ∓ e_y)(e_x ∓ e_y)ᵀ ([`lapMatrix_eq_sum_edgeLapMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/IncMatrix/Oriented.html#SimpleGraph.lapMatrix_eq_sum_edgeLapMatrix)). This makes adding or deleting an edge a rank-one perturbation.

### Roadmap coverage

Layer 1 is partial:
- **Done:** 1.2 (membership, factorisation, multiplicity, regular graphs, derivative, pendant vertex, sparse expansion) and 1.6 (irreducibility).
- **1.1:** done except the nullity of Q as the number of bipartite components. Only the edge-wise kernel criterion Qu = 0 ⇔ u_x + u_y = 0 on every edge has landed.
- **1.3:** has the Laplacian and signless-Laplacian traces, but not the triangle identity ∑θᵢ³ = 6t.
- **Not started:** 1.4 (the degree bound on ν and q), 1.5 (the variational formula), 1.7 (disjoint unions, isomorphism invariance, components) and 1.8 (spectra from orthogonal idempotents).

Layers 2 and 3 are untouched. No Hamming, Johnson or Petersen graph, line-graph spectrum, or graph Perron–Frobenius statement has landed.

## The frontier

- **Nullity of the signless Laplacian** — show that dim ker Q is the number of components with a proper 2-colouring, isolated vertices included. The edge-wise kernel criterion is already in place.
- **Spectrum from orthogonal idempotents (1.8)** — show that a Hermitian M = ∑θᵢEᵢ, with complete orthogonal idempotents, has spectrum ∑ replicate(rank Eᵢ) θᵢ. Every multiset spectrum in 2.6 runs through this.
- **Perron–Frobenius for connected graphs (3.2)** — show that θ₁ is simple with a positive eigenvector. Irreducibility is done, so what remains is to apply Tau Ceti's Perron–Frobenius theorem for irreducible matrices and identify the spectral radius with θ₁. The rest of Layer 3 rests on this.
- **The variational formula for algebraic connectivity (1.5)** — show that ν_{n−1} is the least Rayleigh quotient of L on 𝟙^⊥. The README routes this through the min–max theorem of RandomMatrices 1.2.
- **Remaining Layer 1 bookkeeping** — the triangle identity, the Gershgorin bound νᵢ, qᵢ ≤ 2k_max, and the block-diagonal spectra of disjoint unions and components (1.7).
