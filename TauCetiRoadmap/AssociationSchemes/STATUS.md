<!--tauceti-status:v1 {"roadmap":"AssociationSchemes","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: existence of primitive idempotents in the Bose–Mesner algebra with E_0 = J/|X|","state":"partial"},{"id":"Layer 2","remaining":"eigenmatrices P and Q, PQ = |X| I, intersection-matrix characteristic polynomials; needs 1.2","state":"untouched"},{"id":"Layer 3","remaining":"Krein parameters and the Krein conditions; needs 1.2 and 2.1","state":"untouched"},{"id":"Layer 4","remaining":"Delsarte's inequalities and both clique bounds; only Godsil's projection onto the algebra exists; needs 2.1","state":"untouched"},{"id":"Layer 5","remaining":"5.1: Eberlein values, idempotent identification and johnson_eigenmatrix (steps 1–3 done); 5.2: Erdős–Ko–Rado uniqueness","state":"partial"},{"id":"Layer 6","state":"done"}],"readme_sha":"b4c4d5a79192d846a0d1a2ca0d8620806f0cdb19c177550afca804465b63b4cb","roadmap":"AssociationSchemes","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: AssociationSchemes

This file documents the status of the AssociationSchemes roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 6 is done: distance-regular graphs are characterized by their distance schemes, and metric schemes are exactly the P-polynomial ones. The Bose–Mesner algebra (1.1) is done. The Johnson scheme exists, and three of the five steps of the route to its spectrum are proved. Primitive idempotents (1.2) have not landed, so the eigenmatrices, the Krein conditions and Delsarte's bounds have not begun.

### Named results

- **The characterization of distance-regular graphs** ([`isDistanceRegular_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/AssociationScheme.html#SimpleGraph.isDistanceRegular_iff)) — a finite graph is distance-regular exactly when it is connected and its distance classes, capped at the diameter, form a symmetric association scheme with `G.diam` classes.
- **Metric schemes are the P-polynomial schemes** ([`metric_iff_pPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Metric.html#TauCeti.IsAssocScheme.metric_iff_pPolynomial)) — in a scheme, the class of every pair equals its distance in the class-1 graph exactly when each `A_k` is a polynomial of degree `k` in `A_1` (Brouwer–Haemers 11.6.1). The proof shows that both conditions are equivalent to the same pattern of vanishing in the intersection numbers `p^k_1j`, so it needs no eigenmatrices.
- **The Johnson scheme** ([`isAssocScheme_johnsonRel_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Johnson.html#TauCeti.isAssocScheme_johnsonRel_iff)) — the `k`-subsets, classed by `k − |A ∩ B|`, form a symmetric association scheme exactly when the ground set has at least `2k` points.
- **The Johnson matrices act by scalars on the filtration** ([`exists_adjMat_johnsonRel_mulVec_sub_smul_mem_span_containsVec`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Johnson.html#TauCeti.exists_adjMat_johnsonRel_mulVec_sub_smul_mem_span_containsVec)) — each `A_i` preserves the spans `U_j` of the indicators of the `k`-sets through a `j`-set, and acts on `U_(j+1) / U_j` as multiplication by a scalar. This is step 3 of the route to the Johnson spectrum.
- **The multiplication rule of the Bose–Mesner algebra** ([`adjMat_mul_adjMat`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Basic.html#TauCeti.IsAssocScheme.adjMat_mul_adjMat)) — `A_i A_j = ∑_k p^k_ij A_k`. From it the algebra is commutative and, by the independence of the `A_i`, [of dimension d + 1](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Basic.html#TauCeti.IsAssocScheme.finrank_bmAlgebra).

### Notable definitions and infrastructure

- [`IsAssocScheme`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Basic.html#TauCeti.IsAssocScheme) and [`bmAlgebra`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Basic.html#TauCeti.bmAlgebra) define a scheme by its class function, with valencies and intersection numbers taken as averages. This lets constructions be tested against the definition directly. Besides the Johnson schemes, the [Hamming schemes](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Hamming.html#TauCeti.isAssocScheme_hammingRel) and the [schemes of strongly regular graphs](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/AssociationScheme.html#SimpleGraph.isAssocScheme_srgClass_iff) are already instances.
- [`containsVec`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/InclusionMatrix.html#Finset.containsVec) is the indicator of the `k`-sets containing `T`. By [Gottlieb's theorem](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/InclusionMatrix.html#Finset.linearIndependent_containsVec), its spans `U_j` are nested and have dimension `C(n, j)`. They are meant to carry the eigenspaces of the Johnson scheme.
- [The Frobenius projection onto the Bose–Mesner algebra](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Delsarte.html#TauCeti.starProjection_bmAlgebra_eq_sum), written in the adjacency basis (Godsil 3.2.1). This is the matrix `N` in the routes of the clique bounds 4.2 and 4.3.

### Roadmap coverage

Layer 6 is done: 6.1 and 6.2 are both proved. Layer 1 is partial: 1.1 is done, but `IsPrimitiveIdempotents` and its existence theorem (1.2) do not appear in the tree. Layer 5 is partial. For 5.1, the scheme, the filtration and the invariance are proved (steps 1–3). The Eberlein values, the identification of the layers with primitive idempotents, the eigenvalue computation and `johnson_eigenmatrix` itself are absent, and so is the Erdős–Ko–Rado uniqueness (5.2). Layers 2, 3 and 4 are untouched: nothing named `eigenmatrix`, `dualEigenmatrix`, `intersectionMatrix`, `kreinParam` or `innerDistribution` exists. Godsil's projection, an ingredient of the 4.2 route, is the only Layer 4 material.

## The frontier

- **Primitive idempotents (1.2)**: show that the Bose–Mesner algebra has a basis of `d + 1` orthogonal idempotents with `E_0 = J/|X|`, by simultaneous spectral decomposition of the commuting symmetric `A_i`. Layers 2–4 and step 4 of 5.1 wait on it.
- **The Johnson eigenvalues (5.1, step 5)**: define `eberlein` and show that the scalar by which `A_i` acts on `U_j / U_(j−1)` is the Eberlein value, using the product vector `∏_r ([a_r ∈ B] − [b_r ∈ B])`. The invariance this step builds on is already proved. Packaging the result as `johnson_eigenmatrix` then needs 1.2.
- **The two bases and `PQ = |X| I` (2.1, 2.2)**: define `P` and `Q` from the idempotents and prove both expansions and the orthogonality relations. Layers 3 and 4 and the characteristic polynomial of the intersection matrices (2.3) wait on these.
- **The clique–coclique bound (4.2)**: the projection `N` exists in adjacency coordinates. What remains is its expression through the idempotents, which shows that it is positive semidefinite. That step needs 2.1.
- **Erdős–Ko–Rado uniqueness (5.2)**: needs 5.1, plus the equality clause of Hoffman's ratio bound from SpectralGraphBounds and the Kneser graphs of TopologicalCombinatorics.
