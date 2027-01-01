<!--tauceti-status:v1 {"roadmap":"CharacteristicPolynomialsAndStarComplements","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"d2d466ede526ab129190a91d3c313452c8f9dd63cc4078c67f877912c4c08019","roadmap":"CharacteristicPolynomialsAndStarComplements","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: CharacteristicPolynomialsAndStarComplements

This file documents the status of the CharacteristicPolynomialsAndStarComplements roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. The tree has the combinatorial calculus of the characteristic polynomial, the nullity and determinant of forests, the operation, complement and energy results, and tight interlacing, star complements and sensitivity. Nothing in the roadmap remains open.

### Named results

- **Harary's determinant formula and Sachs's coefficient theorem** — `det A` is `(-1)^n` times the sum of `(-1)^{c(F)} 2^{z(F)}` over the spanning elementary subgraphs. The coefficient of `t^{n-j}` is the same sum over the elementary subgraphs on `j` vertices ([`SimpleGraph.det_adjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Charpoly/Sachs.html#SimpleGraph.det_adjMatrix), [`SimpleGraph.coeff_charpoly_adjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Charpoly/Sachs.html#SimpleGraph.coeff_charpoly_adjMatrix)).
- **The Bell–Rowlinson star complement bound** — for `θ ∉ {0, -1}`, a star set whose star complement has `t` vertices forces `2n ≤ t(t+1)`, unless `θ = 1` and `G` is `K₂` or `2K₂` ([`SimpleGraph.IsStarSet.two_mul_card_le_card_compl_mul_or_nonempty_iso`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/StarComplementBound.html#SimpleGraph.IsStarSet.two_mul_card_le_card_compl_mul_or_nonempty_iso)). It is also stated with `t` the rank of `θI - A` ([`SimpleGraph.two_mul_card_le_rank_mul_or_nonempty_iso`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/StarComplementBound.html#SimpleGraph.two_mul_card_le_rank_mul_or_nonempty_iso)).
- **The star-complement identity and reconstruction** — `X` is a star set exactly when `θ` is not an eigenvalue of `C` and `θI - A_X = B(θI - C)⁻¹Bᵀ`. As a result, a graph is determined by its star complement and the edges leaving `X` ([`SimpleGraph.isStarSet_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/StarSet.html#SimpleGraph.isStarSet_iff), [`SimpleGraph.adj_eq_of_isStarSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/StarSet.html#SimpleGraph.adj_eq_of_isStarSet)).
- **The characteristic polynomial of the complement** — `p_Ḡ(t) = (-1)ⁿ p_G(-t-1)(1 - n∑β_θ²/(t+1+θ))`, so the spectrum and the main angles determine the spectrum of `Ḡ` ([`SimpleGraph.eval_charpoly_compl`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Charpoly/MainAngle.html#SimpleGraph.eval_charpoly_compl)).
- **The sensitivity theorem, graph form** — every induced subgraph of the `d`-cube on `2^{d-1} + 1` vertices has maximum degree at least `√d` ([`SimpleGraph.sqrt_le_maxDegree_induce_hypercube`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hypercube/Sensitivity.html#SimpleGraph.sqrt_le_maxDegree_induce_hypercube)).

### Notable definitions and infrastructure

- **Elementary edge sets** — [`SimpleGraph.IsElementary`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/ElementaryEdgeSet.html#SimpleGraph.IsElementary) is proved to describe exactly the disjoint unions of edges and cycles. Its component and cycle counts are shown to mean what they say, and this is what lets Harary's and Sachs's sums be written as `Finset` sums.
- **Star sets** — [`SimpleGraph.IsStarSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/StarSet.html#SimpleGraph.IsStarSet) [exists for every real `θ`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/StarSet.html#SimpleGraph.exists_isStarSet), and [its complement has `rank(θI - A)` vertices](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/StarSet.html#SimpleGraph.IsStarSet.card_compl_eq_rank). Rank facts about the adjacency matrix carry over to star complements through this.
- **Tight interlacing for compressions** — [`Matrix.IsHermitian.mul_eq_of_isTightInterlacing`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Interlacing.html#Matrix.IsHermitian.mul_eq_of_isTightInterlacing) shows that tight interlacing makes the compressed subspace invariant. It is stated with the conjugate transpose, so it covers the README's real case `SᵀS = I`.

### Roadmap coverage

**Layer 1 is done.** It has elementary edge sets with [the counting bounds](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/ElementaryEdgeSet.html#SimpleGraph.IsElementary.card_le_card_edgeSupport) (1.1), Harary, Sachs, the first three coefficients and the small principal minors (1.2), and the isolated-vertex recurrence (1.3).

**Layer 2 is done**, with the nullity, the uniqueness of perfect matchings and the determinant of a forest.

**Layer 3 is done.** It has the tensor product and join spectra (3.1), the complement through main angles together with the walk generating function (3.2), and the energy bounds with integrality (3.3).

**Layer 4 is done.** It has the interlacing predicates and tight interlacing (4.1–4.2), all of 4.3 including the star-set form of the bound, and Huang's signing with the graph form of sensitivity (4.4).

## The frontier

- **Star complements of non-main eigenvalues** — this is in the README's "beyond this roadmap" list: `n ≤ (t - 1)(t + 2)/2` for `t > 2`. A search of the index found no such bound. The star-set machinery it needs is already in place.
- **Equitable compressions** — also beyond the roadmap: the characteristic polynomial of an equitable compression divides that of `A`, and tight interlacing forces equitability. These rest on EquitableOperatorReduction, and no results of this form for graphs were found in the index.
- **Cartesian products** — this third "beyond" item already appears to exist: the [spectrum of the box product](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/BoxProd.html#SimpleGraph.adjSpectrum_boxProd) is the multiset of sums `θ + η`.
