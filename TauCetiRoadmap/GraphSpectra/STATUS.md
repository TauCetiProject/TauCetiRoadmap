<!--tauceti-status:v1 {"roadmap":"GraphSpectra","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Johnson and Kneser spectra of 2.6, and the Petersen spectrum as a multiset (adjSpectrum_petersenGraph)","state":"partial"},{"id":"Layer 3","remaining":"grafting pendant paths, the extremes of θ₁ over connected graphs, and both tree bounds (3.4)","state":"partial"}],"readme_sha":"c5b9529bf04f31a954ec32975a7e5aac8eef9dfebf8e5ffe7093ef15e95a3064","roadmap":"GraphSpectra","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: GraphSpectra

This file documents the status of the GraphSpectra roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 2 is done except for the Johnson and Kneser spectra, and Layer 3 except for grafting and the extremes of the index in section 3.4. Hong's bound, the bipartiteness of regular graphs, main eigenvalues, the Hamming and hypercube spectra and J(n, 2) ≅ L(Kₙ) have all landed since the last snapshot.

### Named results

- **Perron–Frobenius for connected graphs** — the largest adjacency eigenvalue θ₁ of a connected graph is simple and has an eigenvector whose entries are all positive ([`Connected.perronFrobenius`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/PerronFrobenius.html#SimpleGraph.Connected.perronFrobenius)).
- **Hong's bound** — a connected graph with n vertices and m edges has θ₁ ≤ √(2m − n + 1) ([`Connected.largestEigenvalue_le_hong`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Hong.html#SimpleGraph.Connected.largestEigenvalue_le_hong)). Equality holds exactly for the star and the complete graph ([`Connected.largestEigenvalue_sq_eq_two_mul_card_edgeFinset_sub_card_add_one_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Hong.html#SimpleGraph.Connected.largestEigenvalue_sq_eq_two_mul_card_edgeFinset_sub_card_add_one_iff)). With Stanley, Nosal, Hofmeister and Motzkin–Straus, it completes the clique-and-edge bounds of 3.5.
- **The Motzkin–Straus inequality, with Wilf's and Nikiforov's bounds** — nonnegative v satisfy vᵀAv ≤ (1 − 1/ω)(∑v)², with equality on a largest clique ([`dotProduct_mulVec_adjMatrix_le_cliqueNum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/MotzkinStraus.html#SimpleGraph.dotProduct_mulVec_adjMatrix_le_cliqueNum)). It gives θ₁ ≤ (1 − 1/ω)n and θ₁² ≤ 2(1 − 1/ω)m ([`largestEigenvalue_le_cliqueNum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/MotzkinStraus.html#SimpleGraph.largestEigenvalue_le_cliqueNum)).
- **The spectrum of the Hamming graph** — H(d, q) has the eigenvalue d(q − 1) − qi with multiplicity C(d, i)(q − 1)^i ([`adjSpectrum_hammingGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/Hamming.html#SimpleGraph.adjSpectrum_hammingGraph)). The hypercube is the case q = 2 ([`adjSpectrum_hypercube`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/Hamming.html#SimpleGraph.adjSpectrum_hypercube)).
- **Main eigenvalues and regularity** — a graph is regular exactly when it has a single main eigenvalue, and it has at most as many main eigenvalues as its automorphism group has orbits ([`card_mainEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/MainEigenvalue.html#SimpleGraph.card_mainEigenvalue)). The walk counts satisfy N_h = n∑β_θ²θʰ ([`walkCount_eq_sum_mainAngle`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/MainEigenvalue.html#SimpleGraph.walkCount_eq_sum_mainAngle)).

### Notable definitions and infrastructure

- **Spectra from orthogonal idempotents** ([`adjSpectrum_eq_sum_replicate_rank`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum.html#SimpleGraph.adjSpectrum_eq_sum_replicate_rank)). A decomposition A = ∑ θᵢEᵢ becomes the multiset in which each θᵢ appears rank Eᵢ times. The complete, multipartite and cycle spectra come from it, and the Johnson and Kneser spectra are meant to as well.
- **The characteristic polynomial of a Kronecker sum** ([`Matrix.charpoly_kronecker_one_add_one_kronecker_of_splits`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Kronecker/KroneckerSum.html#Matrix.charpoly_kronecker_one_add_one_kronecker_of_splits)). When both factors split, the roots of the Kronecker sum are the pairwise sums of their roots. This gives the box-product spectrum ([`adjSpectrum_boxProd`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/BoxProd.html#SimpleGraph.adjSpectrum_boxProd)), and through it the Hamming spectra.
- **Eigenspace projections** ([`adjEigenspaceProjection`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/MainEigenvalue.html#SimpleGraph.adjEigenspaceProjection)). These are the matrices of the orthogonal projections onto the adjacency eigenspaces, and they do not depend on a choice of basis. They give the decomposition Aʰ = ∑ θʰP_θ and commute with automorphisms, which the orbit bound and the later symmetry roadmaps use.

### Roadmap coverage

- **Layer 1 is done.** Sections 1.1–1.8 are all in the tree.
- **Layer 2 is partial.** Sections 2.1–2.5 are done, the last piece being J(n, 2) ≅ L(Kₙ) ([`nonempty_iso_johnsonGraph_two_lineGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Johnson/LineGraph.html#TauCeti.nonempty_iso_johnsonGraph_two_lineGraph)). Section 2.6 has the spectra of Kₙ, K_{a,b}, K_{r×t}, Pₙ, Cₙ, Hamming graphs and hypercubes. It lacks the Johnson and Kneser spectra. The Petersen spectrum 3, 1⁵, (−2)⁴ is in the tree as sorted eigenvalues ([`adjEigenvalues_petersenGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/Petersen.html#TauCeti.adjEigenvalues_petersenGraph)), but not yet as the multiset corollary `adjSpectrum_petersenGraph`.
- **Layer 3 is partial.** Sections 3.1–3.3 and 3.5–3.9 are done. Section 3.4 has monotonicity and the spanning-subgraph inequality, but not grafting, the extremes 2cos(π/(n+1)) ≤ θ₁ ≤ n − 1 for connected graphs, or either bound for trees.

## The frontier

- **The tree upper bound (3.4)** — θ₁ ≤ √(n − 1) for a tree, with equality only for the star. Hong's bound with m = n − 1, together with its equality case, should give this almost directly.
- **Extremes for connected graphs (3.4)** — the upper bound θ₁ ≤ n − 1 with equality only for Kₙ should follow from θ₁ ≤ k_max and strict monotonicity. The lower bound 2cos(π/(n+1)) needs the tree lower bound and a spanning tree.
- **Grafting pendant paths (3.4)** — the spanning-subgraph inequality, the pendant-vertex recursion and strict monotonicity are all in the tree, so this is the next real proof. The tree lower bound θ₁ ≥ 2cos(π/(n+1)) depends on it, and the value for the path is already proved ([`largestEigenvalue_pathGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.html#SimpleGraph.largestEigenvalue_pathGraph)).
- **Johnson and Kneser spectra (2.6)** — these need the primitive idempotents and Eberlein eigenvalues of the Johnson scheme from AssociationSchemes 5.1, and a search of the tree found none. The Petersen multiset spectrum is then the case (5, 2). It could also be read off the sorted eigenvalues that are already in the tree.
