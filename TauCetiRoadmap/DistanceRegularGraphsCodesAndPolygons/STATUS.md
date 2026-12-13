<!--tauceti-status:v1 {"roadmap":"DistanceRegularGraphsCodesAndPolygons","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the eigenmatrix bounds |P_ij| ≤ v_j, |Q_ij| ≤ m_j (1.2) and the absolute bound (1.3)","state":"partial"},{"id":"Layer 2","remaining":"the distance-scheme bridge of 2.1, distance-transitive graphs (2.4), strongly regular graphs as diameter two (2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"Moore graphs are distance-regular (7.1) and the even equality case (7.3, after Feit–Higman)","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"7463b46a6f3b9e293cf058d5684793c7438190a57cf8c33fa129eb11e0c774a5","roadmap":"DistanceRegularGraphsCodesAndPolygons","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: DistanceRegularGraphsCodesAndPolygons

This file documents the status of the DistanceRegularGraphsCodesAndPolygons roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core combinatorics of distance-regular graphs are in place: intersection numbers, parameter identities, sphere sizes and the distance recurrence. The rank lemmas behind the absolute bound and the bipartite Moore bound have also landed. Layers 1, 2 and 7 are partial, and nothing has landed for the spectrum, the Hamming and Johnson graphs, spectral excess, Lloyd's theorem, generalized polygons or the cometric schemes.

### Named results

- **The distance recurrence** — on a distance-regular graph the distance matrices satisfy `A A_(i+1) = b_i A_i + a_(i+1) A_(i+1) + c_(i+2) A_(i+2)`, so each `A_i` is determined by the intersection array ([`IsDistanceRegular.adjMatrix_mul_distAdjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/DistAdjMatrix.html#SimpleGraph.IsDistanceRegular.adjMatrix_mul_distAdjMatrix)).
- **The bipartite Moore bound** — a nonempty graph with all degrees at least `k ≥ 1` and extended girth at least `2t` has at least `2 ∑_(i<t) (k − 1)^i` vertices. This is the even-girth counterpart of the Moore bound ([`bipartiteMooreBound_le_card`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/BipartiteMooreBound.html#SimpleGraph.bipartiteMooreBound_le_card)).
- **Sphere sizes of a distance-regular graph** — every vertex has the same number `k_i` of vertices at distance `i`, and `k_(i+1) c_(i+1) = k_i b_i` ([`IsDistanceRegular.card_dist_eq_sphereCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Basic.html#SimpleGraph.IsDistanceRegular.card_dist_eq_sphereCount), [`IsDistanceRegular.sphereCount_succ_mul_intersectionC`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Basic.html#SimpleGraph.IsDistanceRegular.sphereCount_succ_mul_intersectionC)).
- **The parameter identities** — a distance-regular graph is `b_0`-regular, `a_i + b_i + c_i = b_0` up to the diameter, `c_1 = 1`, `b_i` is nonincreasing and `c_i` is nondecreasing ([`IsDistanceRegular.intersectionA_add_intersectionB_add_intersectionC`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Basic.html#SimpleGraph.IsDistanceRegular.intersectionA_add_intersectionB_add_intersectionC)).
- **The rank of an entrywise product** — over any field, `rk (A ⊙ B) ≤ rk A · rk B` and `2 rk (A ⊙ A) ≤ rk A (rk A + 1)`. Together these carry the proof of the absolute bound ([`Matrix.rank_hadamard_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Rank/Hadamard.html#Matrix.rank_hadamard_le), [`Matrix.two_mul_rank_hadamard_self_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Rank/Hadamard.html#Matrix.two_mul_rank_hadamard_self_le)).

### Notable definitions and infrastructure

- **Distance-regularity with choice-free intersection numbers** — [`IsDistanceRegular`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Basic.html#SimpleGraph.IsDistanceRegular) is paired with [`intersectionCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Basic.html#SimpleGraph.intersectionCount), a maximum over pairs that has a definite value on every graph. A distance-regular graph is shown to realise it at every pair, which lets every later layer state its results through `a_i`, `b_i`, `c_i` and `k_i` directly.
- **Distance matrices** — [`distAdjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/DistAdjMatrix.html#SimpleGraph.distAdjMatrix) gives the `0`–`1` matrices `A_i`. They are symmetric and sum to `J` up to the diameter, and are the objects that the spectral layers will diagonalise.
- **Girth and geodesics** — below half the extended girth, shortest walks are unique and a vertex has a unique neighbour nearer to a base point ([`eq_of_adj_of_dist_add_one_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Girth.html#SimpleGraph.eq_of_adj_of_dist_add_one_eq)). This is the tree-growing argument that the Moore-graph results reuse.

### Roadmap coverage

Layer 1 is partial: the rank lemmas of 1.1 are done, while the eigenmatrix bounds (1.2) and the absolute bound itself (1.3) are not stated. Layer 2 is partial. The intersection-number half of 2.1 is done, as are the parameter identities and sphere sizes (2.2) and the distance recurrence (2.3). Still missing are the bridge to the distance scheme `distRel`, distance-transitive graphs (2.4) and strongly regular graphs as the diameter-two case (2.5), along with the definitions `distanceGraph`, `IsAntipodal`, `IsDistanceTransitive` and `intersectionMatrix`. Layer 7 is partial: the bipartite Moore bound (7.2) is done, but Moore graphs being distance-regular (7.1) and the even equality case (7.3) are not. Layers 3, 4, 5, 6, 8 and 9 are untouched.

## The frontier

- **Distance-transitive and strongly regular graphs (2.4, 2.5).** These should now follow from the intersection-number API, together with Mathlib's `SimpleGraph.IsSRGWith` for 2.5. What remains is to add the `IsDistanceTransitive` definition and prove both statements.
- **The distance scheme (rest of 2.1).** This identifies `intersectionCount h j` with the scheme's `p^h_(j1)` and the intersection matrix `T` with `L_1`. It needs `distRel` and the scheme definitions of AssociationSchemes 6.2, and it is the gateway to all of Layer 3.
- **Moore graphs are distance-regular (7.1).** The girth lemmas are ready. What remains is the StronglyRegularAndMooreGraphs 3.3 characterisation of the Moore equality, followed by the computation of `c_i = 1` and `a_i = 0`.
- **The absolute bound (1.2–1.3).** The rank inequalities are proved. The Krein expansion `E_i ⊙ E_j = |X|⁻¹ ∑ q^k_(ij) E_k` of AssociationSchemes 3.1 is still needed to apply them.
- **The spectrum (Layer 3).** The statement that there are `d + 1` eigenvalues with Biggs's multiplicities needs the `intersectionMatrix` definition, the distance-scheme bridge and GraphSpectra 1.2 and 3.1. The even Moore equality case (7.3) separately waits on the Feit–Higman theorem (8.3).
