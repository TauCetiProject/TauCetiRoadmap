<!--tauceti-status:v1 {"roadmap":"SpectralGraphBounds","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: average degree ≤ λ₁ with equality iff regular, and λ₁ ≤ maximum degree","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"b4e160f0ed15b8ef1791311584f6a20f20567dac08db38407fbfc4bbdfc6cf9a","roadmap":"SpectralGraphBounds","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpectralGraphBounds

This file documents the status of the SpectralGraphBounds roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the adjacency spectrum, is almost finished. Its last missing piece is the bounds on `λ₁` by the average and maximum degree (1.2). The chromatic-number, independence-number, expander-mixing and Alon–Boppana layers have not begun.

### Named results

- **The Perron–Frobenius bound on the spectrum.** On a nonempty vertex set, every adjacency eigenvalue has absolute value at most `λ₁` ([`SimpleGraph.abs_adjEigenvalues_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.abs_adjEigenvalues_le); Brouwer–Haemers 3.1.1).
- **Monotonicity of the largest eigenvalue.** If `H ≤ G` on the same vertices then `λ₁(H) ≤ λ₁(G)`, so deleting edges never raises `λ₁` ([`SimpleGraph.largestEigenvalue_mono`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.largestEigenvalue_mono)). A companion result bounds each `|λᵢ(G)|` by `λ₁(H)` ([`SimpleGraph.abs_adjEigenvalues_le_of_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.abs_adjEigenvalues_le_of_le)).
- **Components of a regular graph.** In a `d`-regular graph, the number of indices with `λᵢ = d` is the number of connected components ([`SimpleGraph.card_adjEigenvalues_eq_degree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.card_adjEigenvalues_eq_degree); Brouwer–Haemers 1.3.8).
- **Interlacing for induced subgraphs.** For an induced subgraph `H` on `m` of the `n` vertices, `λᵢ(G) ≥ λᵢ(H) ≥ λ_(n−m+i)(G)` ([`SimpleGraph.Embedding.adjEigenvalues_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.Embedding.adjEigenvalues_le), [`SimpleGraph.Embedding.le_adjEigenvalues`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.Embedding.le_adjEigenvalues)). This is what Wilf's bound and Cvetković's inertia bound will use.
- **The trace identities.** The adjacency eigenvalues sum to `0` and their squares sum to `2|E|` ([`SimpleGraph.sum_adjEigenvalues_sq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.sum_adjEigenvalues_sq)). It follows that the whole spectrum is zero exactly when the graph has no edges ([`SimpleGraph.adjEigenvalues_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.adjEigenvalues_eq_zero_iff)).

### Notable definitions and infrastructure

- **The sorted adjacency spectrum.** [`SimpleGraph.adjEigenvalues`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.adjEigenvalues) lists the eigenvalues of `G.adjMatrix ℝ` in nonincreasing order. Its two ends are [`largestEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.largestEigenvalue) and [`smallestEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.smallestEigenvalue). Because of this, every later layer can talk about `λᵢ` by position rather than through an arbitrary vertex labelling.
- **Rayleigh bounds with their equality clauses.** `λₙ‖x‖² ≤ xᵀAx ≤ λ₁‖x‖²`, and equality on either side holds exactly for vectors in the corresponding extreme eigenspace ([`SimpleGraph.dotProduct_mulVec_adjMatrix_eq_smallestEigenvalue_mul_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.dotProduct_mulVec_adjMatrix_eq_smallestEigenvalue_mul_iff)). This equality clause is what the equality case of Hoffman's ratio bound needs. The graph statements rest on general Hermitian-matrix versions ([`Matrix.IsHermitian.re_star_dotProduct_mulVec_mem_Icc`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Basic.html#Matrix.IsHermitian.re_star_dotProduct_mulVec_mem_Icc)).
- **The Laplacian of a regular graph.** For a `d`-regular graph, `L = d·I − A` ([`SimpleGraph.IsRegularOfDegree.lapMatrix_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/Basic.html#SimpleGraph.IsRegularOfDegree.lapMatrix_eq)). This identity turns facts about the Laplacian's kernel into facts about the top of the adjacency spectrum.

### Roadmap coverage

Layer 1 is partial. Sections 1.1 (sorted spectrum, trace identities, Rayleigh bounds, induced-subgraph interlacing), 1.3 (Perron–Frobenius bounds) and 1.4 (multiplicity of the degree) are proved. Section 1.2 has not landed: `2|E| ≤ nλ₁` with equality exactly for regular graphs, and `λ₁ ≤ Δ`. Layers 2 (Wilf, Hoffman), 3 (Cvetković, ratio bound), 4 (expander mixing) and 5 (Quenell, Alon–Boppana) are untouched.

## The frontier

- **Degrees and the largest eigenvalue (1.2).** The remaining results are `2|E| ≤ nλ₁`, with equality exactly when `G` is regular, and `λ₁ ≤ Δ`. The README's route uses the Rayleigh bound and its equality clause at the all-ones vector, plus Gershgorin; the Rayleigh bound and equality clause are already in place. This is the last gap in Layer 1, and Wilf's bound, the expander mixing lemma and Alon–Boppana all depend on it.
- **Cvetković's inertia bound (3.1).** This should follow directly from the induced-subgraph interlacing now available, applied to the zero principal submatrix of an independent set.
- **Hoffman's ratio bound (3.2).** The bound and its equality clause use only the Rayleigh bounds with equality, which are proved. The work is computing the quadratic form of `𝟙_S − (s/n)𝟙`.
- **Wilf's bound (2.1).** This is an induction on vertices using interlacing (available) and the average-degree bound from 1.2 (not yet).
- **Hoffman's chromatic bound (2.2).** This needs interlacing for a compression `SᵀAS` with orthonormal columns, reduced to Cauchy interlacing (RandomMatrices 1.2). It is the heaviest step in Layers 2–3.
