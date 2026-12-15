<!--tauceti-status:v1 {"roadmap":"DistanceRegularGraphsCodesAndPolygons","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the eigenmatrix bounds |P_ij| ≤ v_j, |Q_ij| ≤ m_j (1.2) and the absolute bound for schemes (1.3), both needing scheme eigenmatrices and Krein parameters","state":"partial"},{"id":"Layer 2","remaining":"the intersectionMatrix T with T = L_1 of the distance scheme, and the definitions distanceGraph and IsAntipodal","state":"partial"},{"id":"Layer 3","remaining":"d + 1 eigenvalues as roots of T (3.1), Biggs's multiplicity formula (3.2) and Smith's theorem (3.3)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"perfect codes as {0..e}-perfect sets of distRel (6.1) and Lloyd's theorem for schemes and Hamming codes (6.2, 6.3)","state":"partial"},{"id":"Layer 7","remaining":"the even equality case (7.3), after Feit–Higman (8.3)","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"7463b46a6f3b9e293cf058d5684793c7438190a57cf8c33fa129eb11e0c774a5","roadmap":"DistanceRegularGraphsCodesAndPolygons","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: DistanceRegularGraphsCodesAndPolygons

This file documents the status of the DistanceRegularGraphsCodesAndPolygons roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The combinatorial theory is essentially complete. Layer 4 (Hamming and Johnson graphs) is done, and Layer 2 is done apart from the intersection matrix and two definitions. Layers 1, 3, 6 and 7 are partial. Spectral excess, generalized polygons and the cometric schemes have not begun.

### Named results

- **Moore graphs are distance-regular** — a finite graph with all degrees at most `k` and exactly `mooreBound k d` vertices, `d` its diameter, is distance-regular with `c_i = 1` and `b_i = k − 1` below the diameter ([`isDistanceRegular_of_card_eq_mooreBound`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Moore.html#SimpleGraph.isDistanceRegular_of_card_eq_mooreBound)).
- **Strongly regular graphs are the distance-regular graphs of diameter two** — a finite graph is distance-regular of diameter `2` exactly when it is connected, not complete and strongly regular. Its intersection array is then `{k, k − ℓ − 1; 1, μ}` ([`isDistanceRegular_and_diam_eq_two_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/StronglyRegular.html#SimpleGraph.isDistanceRegular_and_diam_eq_two_iff)).
- **The distance scheme** — a finite graph is distance-regular exactly when it is connected and its distance classes form a symmetric association scheme. On that scheme, `p^k_(i1)` is the intersection count ([`isDistanceRegular_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/AssociationScheme.html#SimpleGraph.isDistanceRegular_iff), [`intersectionNumber_distRel_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/AssociationScheme.html#SimpleGraph.IsDistanceRegular.intersectionNumber_distRel_one)).
- **The intersection arrays of `H(d, q)` and `J(v, k)`** — `b_i = (d − i)(q − 1)` and `c_i = i` for Hamming graphs with `q ≥ 2`, and `b_i = (k − i)(v − k − i)` and `c_i = i²` for Johnson graphs up to the diameter `min(k, v − k)` ([`intersection_hammingGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Hamming.html#SimpleGraph.intersection_hammingGraph), [`intersection_johnsonGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Johnson.html#TauCeti.intersection_johnsonGraph)).
- **The bipartite Moore bound** — a nonempty graph with all degrees at least `k ≥ 1` and extended girth at least `2t` has at least `2 ∑_(i<t) (k − 1)^i` vertices ([`bipartiteMooreBound_le_card`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Bipartite/MooreBound.html#SimpleGraph.bipartiteMooreBound_le_card)).

### Notable definitions and infrastructure

- **Choice-free intersection numbers** — [`IsDistanceRegular`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Basic.html#SimpleGraph.IsDistanceRegular) is paired with [`intersectionCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Basic.html#SimpleGraph.intersectionCount), which takes a definite value on every graph. This lets every layer state its results directly in terms of `a_i`, `b_i`, `c_i` and `k_i`. The [distance recurrence](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/DistAdjMatrix.html#SimpleGraph.IsDistanceRegular.adjMatrix_mul_distAdjMatrix) for the distance matrices is built on it.
- **Distance-transitivity** — [`IsDistanceTransitive`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/DistanceTransitive.html#SimpleGraph.IsDistanceTransitive), together with [its proof of distance-regularity](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/DistanceTransitive.html#SimpleGraph.IsDistanceTransitive.isDistanceRegular), is how the Hamming graphs and the cycles were shown to be distance-regular.
- **Perfect sets and codes** — [`IsPerfectSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/PerfectSet.html#TauCeti.IsPerfectSet) for schemes and [`IsPerfectCode`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/PerfectCode.html#SimpleGraph.IsPerfectCode) for graphs both come with the sphere-packing identity. They are the objects to which Lloyd's theorem applies.

### Roadmap coverage

- **Layer 4 is done.**
- **Layer 2 is partial.** Its theorems 2.1–2.5 are proved, including the distance-scheme bridge and distance-transitive graphs, which earlier reports had listed as missing. What remains is the `intersectionMatrix` `T` and the statement that `T = L_1`, together with the definitions `distanceGraph` and `IsAntipodal`.
- **Layer 1 is partial.** The rank lemmas (1.1) are done, as is a matrix-level [absolute bound](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Rank/Hadamard.html#Matrix.card_le_choose_of_isUnit_hadamard_self). The eigenmatrix bounds (1.2) and the absolute bound for schemes (1.3) are absent: the index holds no scheme eigenmatrices or Krein parameters.
- **Layer 3 is partial.** The degree-two case (3.4) is done. The `d + 1` eigenvalues (3.1), Biggs's formula (3.2) and Smith's theorem (3.3) are not.
- **Layer 6 is partial.** Both forms of sphere packing (6.1) are proved. Still missing are the equivalence between `e`-perfect codes and `{0, …, e}`-perfect sets of the distance scheme, and Lloyd's theorem (6.2, 6.3).
- **Layer 7 is partial.** Moore graphs (7.1) and the bipartite bound (7.2) are done. The even equality case (7.3) waits on 8.3.
- **Layers 5, 8 and 9 are untouched.**

## The frontier

- **The intersection matrix and the spectrum (rest of 2.1, then 3.1–3.2).** The next step is to define `T` and deduce `T = L_1` from the existing `p^k_(i1)` identification. After that come the `d + 1` eigenvalues and Biggs's multiplicities. GraphSpectra's [`adjSpectrum_eq_roots`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum.html#SimpleGraph.adjSpectrum_eq_roots) and [`count_adjSpectrum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum.html#SimpleGraph.count_adjSpectrum) are already available.
- **Perfect codes in the distance scheme (rest of 6.1).** What remains is to identify an `e`-perfect code with a `{0, …, e}`-perfect set of [`distRel`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/AssociationScheme.html#SimpleGraph.distRel). Both sides already exist.
- **Lloyd's theorem (6.2–6.3).** This is blocked on the scheme eigenmatrix `P` and the equality case of Delsarte's inequalities (AssociationSchemes 2.1 and 4.1), neither of which is in the index yet.
- **Smith's theorem (3.3).** This needs the `distanceGraph` and `IsAntipodal` definitions first. The parameter inequalities it uses are already proved.
- **Generalized polygons and Feit–Higman (Layer 8).** No definitions exist yet. Feit–Higman (8.3) also gates the even Moore equality case (7.3). The absolute bound for schemes (1.3) is a separate blocked target, waiting on the Krein expansion.
