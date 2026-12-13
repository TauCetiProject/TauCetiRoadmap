<!--tauceti-status:v1 {"roadmap":"AssociationSchemes","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: existence of primitive idempotents with E_0 = J/|X| in the Bose–Mesner algebra","state":"partial"},{"id":"Layer 2","remaining":"eigenmatrices P and Q, PQ = |X| I, intersection-matrix characteristic polynomials; blocked on 1.2","state":"untouched"},{"id":"Layer 3","remaining":"Krein parameters and the Krein conditions; needs 1.2 and 2.1","state":"untouched"},{"id":"Layer 4","remaining":"Delsarte's inequalities, the clique–coclique bound and the clique bound for a class; needs 2.1","state":"untouched"},{"id":"Layer 5","remaining":"johnsonRel, Eberlein values and the Johnson spectrum (5.1) beyond the inclusion-matrix filtration; Erdős–Ko–Rado uniqueness (5.2)","state":"partial"},{"id":"Layer 6","remaining":"6.1: metric schemes are exactly the P-polynomial ones","state":"partial"}],"readme_sha":"b4c4d5a79192d846a0d1a2ca0d8620806f0cdb19c177550afca804465b63b4cb","roadmap":"AssociationSchemes","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: AssociationSchemes

This file documents the status of the AssociationSchemes roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Bose–Mesner algebra of a symmetric association scheme (milestone 1.1) is done. So is the characterization of distance-regular graphs by their distance schemes (6.2). Primitive idempotents have not landed, and everything that depends on them has not begun: the eigenmatrices, the Krein conditions, Delsarte's bounds and the Johnson spectrum. The only exception is one inclusion-matrix ingredient of the Johnson layer.

### Named results

- **The characterization of distance-regular graphs** ([`isDistanceRegular_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/AssociationScheme.html#SimpleGraph.isDistanceRegular_iff)) — a finite graph is distance-regular exactly when it is connected and its distance classes, capped at the diameter, form a symmetric association scheme with `G.diam` classes.
- **The distance scheme of a distance-regular graph** ([`IsDistanceRegular.isAssocScheme`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/AssociationScheme.html#SimpleGraph.IsDistanceRegular.isAssocScheme)) — the forward direction as a standalone result. Its intersection numbers `p^k_(i,1)` are [the graph's intersection counts](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/AssociationScheme.html#SimpleGraph.IsDistanceRegular.intersectionNumber_distRel_one).
- **The multiplication rule of the Bose–Mesner algebra** ([`adjMat_mul_adjMat`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Basic.html#TauCeti.IsAssocScheme.adjMat_mul_adjMat)) — `A_i A_j = ∑_k p^k_ij A_k`. From it the algebra is [commutative](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Basic.html#TauCeti.IsAssocScheme.mul_comm_of_mem_bmAlgebra) and, by the independence of the `A_i`, [of dimension d + 1](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Basic.html#TauCeti.IsAssocScheme.finrank_bmAlgebra).
- **The valency relation for intersection numbers** ([`intersectionNumber_mul_valency`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Basic.html#TauCeti.IsAssocScheme.intersectionNumber_mul_valency)) — `p^k_ij v_k = p^j_ik v_j` (Brouwer–Haemers 11.1.1 (iii)), proved alongside the other identities of 1.1.
- **Gottlieb's theorem** ([`linearIndependent_containsVec`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/InclusionMatrix.html#Finset.linearIndependent_containsVec)) — for `j ≤ k` and `j + k ≤ n`, the rows of the inclusion matrix of `j`-subsets against `k`-subsets are linearly independent. So their span has [dimension C(n, j)](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/InclusionMatrix.html#Finset.finrank_span_range_containsVec).

### Notable definitions and infrastructure

- [`IsAssocScheme`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Basic.html#TauCeti.IsAssocScheme) defines a scheme by its class function `X → X → Fin (d + 1)`. Valencies and intersection numbers are defined as averages, so they make sense before the axioms are checked, which lets graph-theoretic constructions be tested against the definition directly.
- [`bmAlgebra`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Basic.html#TauCeti.bmAlgebra) is the span of the adjacency matrices; on a scheme it is packaged as a [real subalgebra](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Basic.html#TauCeti.IsAssocScheme.bmSubalgebra). Membership has a working criterion: a matrix belongs exactly when it is constant on each class. That is what the next step, a basis of orthogonal idempotents, will be built in.
- [`containsVec`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/InclusionMatrix.html#Finset.containsVec) is the indicator of the `k`-sets containing `T`. Its spans `U_j` are [nested](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/InclusionMatrix.html#Finset.span_range_containsVec_mono) with known dimensions, and they will carry the eigenspaces of the Johnson scheme.

### Roadmap coverage

Layer 1 is partial: 1.1 is done, but 1.2 (primitive idempotents, `exists_isPrimitiveIdempotents`) has not been established. Layer 6 is partial: 6.2 is done, and 6.1 (metric versus `P`-polynomial schemes) has not landed. Layer 5 is partial only in a weak sense. Step 2 of the route for 5.1, the filtration by the spans `U_j` with dimensions `C(n, j)`, is proved. The Johnson scheme `johnsonRel`, the Eberlein values, the spectrum and the Erdős–Ko–Rado uniqueness (5.2) are absent. Layers 2 (eigenmatrices), 3 (Krein parameters) and 4 (Delsarte's inequalities and the clique bounds) are untouched.

## The frontier

- **Primitive idempotents (1.2)** — show that the Bose–Mesner algebra has a basis of `d + 1` orthogonal idempotents with `E_0 = J/|X|`, by simultaneous spectral decomposition of the commuting symmetric `A_i`. Every other layer except 6.2 waits on this.
- **The two bases and `PQ = |X| I` (2.1, 2.2)** — define `P` and `Q` from the idempotents and prove both expansions and the orthogonality relations. This unlocks Layers 3 and 4 and the intersection-matrix characteristic polynomial (2.3).
- **The Johnson spectrum (5.1)** — define `johnsonRel` and `eberlein`, prove the scheme axioms by symmetry, and carry out the invariance and eigenvalue steps on the filtration already proved. Identifying the projections with primitive idempotents needs 1.2.
- **Metric equals `P`-polynomial (6.1)** — characterize schemes in which class index equals class-1 graph distance by `A_k` being a degree-`k` polynomial in `A_1`. The roadmap lists 2.1 as a prerequisite.
- **Erdős–Ko–Rado uniqueness (5.2)** — needs 5.1, plus the equality clause of Hoffman's ratio bound from SpectralGraphBounds and Kneser graphs from TopologicalCombinatorics.
