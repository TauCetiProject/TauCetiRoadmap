<!--tauceti-status:v1 {"roadmap":"CharacteristicPolynomialsAndStarComplements","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"elementary edge sets with their component and cycle counts (1.1), Harary's determinant formula and Sachs's coefficient theorem (1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the join and its Laplacian spectrum (3.1); the complement via main angles and the walk generating function (3.2)","state":"partial"},{"id":"Layer 4","remaining":"star sets and star complements: existence, the Schur-complement identity, eigenspaces, reconstruction and the Bell-Rowlinson bound (4.3)","state":"partial"}],"readme_sha":"ad1b2aa7b6d7475bba705bb4bf0292938c6f9c855a7a6750dbd22f7f5da98eee","roadmap":"CharacteristicPolynomialsAndStarComplements","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: CharacteristicPolynomialsAndStarComplements

This file documents the status of the CharacteristicPolynomialsAndStarComplements roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 (the nullity and determinant of forests) is done. Layer 4 is done except for star sets and star complements: tight interlacing and Huang's signing with the graph form of the sensitivity theorem are both proved. Layer 1 has the isolated-vertex recurrence and the first three coefficients but not Harary's and Sachs's formulas. Layer 3 has the tensor product and energy, but no joins, and nothing yet on complements through main angles.

### Named results

- **The sensitivity theorem, graph form** — every induced subgraph of the `d`-cube on `2^{d-1} + 1` vertices has maximum degree at least `√d`; the same holds for any set of more than half the vertices ([`SimpleGraph.sqrt_le_maxDegree_induce_hypercube`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hypercube/Sensitivity.html#SimpleGraph.sqrt_le_maxDegree_induce_hypercube)).
- **The spectrum of Huang's signing** — the signed adjacency matrix of the `d`-cube squares to `dI` and, for `d ≥ 1`, has eigenvalues `±√d`, each of multiplicity `2^{d-1}` ([`SimpleGraph.hypercubeSigning_spectrum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hypercube/Signing.html#SimpleGraph.hypercubeSigning_spectrum)).
- **Tight interlacing for compressions** — if `S` has orthonormal columns and the eigenvalues of `B = SᴴAS` interlace those of the Hermitian matrix `A` tightly, then `AS = SB`, so the column space of `S` is `A`-invariant ([BH, Theorem 2.5.1 (iv)]; [`Matrix.IsHermitian.mul_eq_of_isTightInterlacing`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/Interlacing.html#Matrix.IsHermitian.mul_eq_of_isTightInterlacing)).
- **The determinant and nullity of a forest** — a forest has `det A = (-1)^{n/2}` if it has a perfect matching and `0` otherwise, and the eigenvalue `0` has multiplicity `n - 2ν` ([`SimpleGraph.IsAcyclic.det_adjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Forest.html#SimpleGraph.IsAcyclic.det_adjMatrix), [`SimpleGraph.IsAcyclic.count_zero_adjSpectrum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Forest.html#SimpleGraph.IsAcyclic.count_zero_adjSpectrum)).
- **Energy bounds** — `2√m ≤ E ≤ √(2mn)` and `E ≥ √(2m + n(n-1)|det A|^{2/n})`, and a rational energy is an even integer ([`SimpleGraph.energy_bounds`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Energy.html#SimpleGraph.energy_bounds), [`SimpleGraph.energy_eq_two_mul_of_rat`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Energy.html#SimpleGraph.energy_eq_two_mul_of_rat)).

### Notable definitions and infrastructure

- **The tensor product of graphs** — [`SimpleGraph.tensorProd`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/TensorProduct.html#SimpleGraph.tensorProd) comes with its projections and pairing, so it is the categorical product. Its adjacency matrix is the Kronecker product of the factors', and [its spectrum](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/TensorProduct.html#SimpleGraph.adjSpectrum_tensorProd) is the multiset of pairwise products.
- **Scalar-square Hermitian matrices** — [a trace-zero Hermitian matrix with `A² = cI`, `c ≠ 0`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/ScalarSquare.html#Matrix.IsHermitian.map_eigenvalues₀_eq_replicate_add_replicate_of_mul_self_eq_smul_one) has eigenvalues `±√c`, each on half the indices. This general fact gives the multiplicities in the signing's spectrum.
- **The interlacing predicates** — [`Interlaces`](https://taucetiproject.org/docs/TauCeti/Order/Fin/Interlacing.html#TauCeti.Interlaces) and [`IsTightInterlacing`](https://taucetiproject.org/docs/TauCeti/Order/Fin/Interlacing.html#TauCeti.IsTightInterlacing) name the conclusions of the interlacing theorems, with equal lengths admitted.

### Roadmap coverage

Layer 2 is done. That covers the lowest term of the matching polynomial ([`natTrailingDegree_matchingPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Polynomial.html#SimpleGraph.natTrailingDegree_matchingPolynomial)), the nullity and determinant of a forest, and [uniqueness of a forest's perfect matching](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Matching/Forest.html#SimpleGraph.IsAcyclic.eq_of_isPerfectMatching). The nonsingular-tree criterion is read off the determinant formula; it is not a separate statement.

Layer 4 is partial. Sections 4.1, 4.2 and 4.4 are done, and 4.3 (star sets and star complements) is untouched.

Layer 1 is partial. Done so far:
- the [isolated-vertex recurrence](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Charpoly.html#SimpleGraph.charpoly_adjMatrix_of_degree_eq_zero) (1.3);
- the small principal minors;
- the first three coefficients, among them [`a₃ = -2t`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Charpoly/Coeff.html#SimpleGraph.coeff_charpoly_adjMatrix_card_sub_three).

Still missing from the index: elementary edge sets (1.1) and Harary's and Sachs's formulas (1.2).

Layer 3 is partial. The tensor product half of 3.1 and all of energy (3.3) are done. The join and its Laplacian spectrum (3.1) are missing, and so is all of 3.2.

## The frontier

- **Star sets and star complements (4.3)** — still to do:
  - existence of a star set for every eigenvalue;
  - the Schur-complement identity `θI - A_X = B(θI - C)⁻¹Bᵀ` and the eigenspace description;
  - reconstruction;
  - the Bell–Rowlinson bound `n ≤ t(t+1)/2` for `θ ∉ {-1, 0}`, with the `K₂` and `2K₂` exceptions. This bound uses the positive Perron vector of GraphSpectra 3.2.
- **The join (3.1)** — the definition `join G H` and the Laplacian spectrum of the join of two nonempty graphs, with complete bipartite graphs as a corollary. No join of simple graphs was found in the index.
- **The complement through main angles (3.2)** — the formula for `p_{Ḡ}` in terms of `p_G` and the main angles, and the walk generating function. No main-angle or walk-count declarations were found in the index, so this waits on GraphSpectra 3.9.
- **Elementary edge sets (1.1)** — edge degrees, supports, and the component and cycle counts of an elementary edge set.
- **Harary and Sachs (1.2)** — Harary's determinant formula and Sachs's coefficient theorem. They rest on 1.1. The first three coefficients they would imply are already proved directly from small minors.
