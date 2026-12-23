<!--tauceti-status:v1 {"roadmap":"DistanceRegularGraphsCodesAndPolygons","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the absolute bound for schemes (1.3), which needs Krein parameters","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Biggs's multiplicity formula (3.2)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the spectral excess theorem (5.2) and p_i(A) = A_i for distance-regular graphs (5.3)","state":"partial"},{"id":"Layer 6","remaining":"Lloyd's theorem for perfect sets of a scheme (6.2), needing the equality case of Delsarte's inequalities","state":"partial"},{"id":"Layer 7","remaining":"the even equality case (7.3), after Feit–Higman (8.3)","state":"partial"},{"id":"Layer 8","remaining":"point graphs are distance-regular (8.2), Feit–Higman (8.3), and the converse half of 8.6","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"7463b46a6f3b9e293cf058d5684793c7438190a57cf8c33fa129eb11e0c774a5","roadmap":"DistanceRegularGraphsCodesAndPolygons","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: DistanceRegularGraphsCodesAndPolygons

This file documents the status of the DistanceRegularGraphsCodesAndPolygons roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 (distance-regular graphs) and Layer 4 (Hamming and Johnson graphs) are done. Layers 1, 3, 5, 6, 7 and 8 are partial: Biggs's formula, the spectral excess theorem, scheme-level Lloyd and Feit–Higman are among what is missing. Layer 9 has not begun.

### Named results

- **Lloyd's theorem for perfect codes in Hamming space.** For a perfect code of radius `t` in `H(n, q)`, the Lloyd polynomial `∑_(i≤t) K_i` vanishes wherever the Krawtchouk transform of the distance distribution is nonzero. For `t ≤ n` and `q ≥ 2`, it has at least `t` zeros among `1, …, n` ([`sum_krawtchouk_eq_zero_of_isPerfect`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Krawtchouk/Lloyd.html#TauCeti.sum_krawtchouk_eq_zero_of_isPerfect), [`card_lloyd_zeros_of_isPerfect`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Krawtchouk/Lloyd.html#TauCeti.card_lloyd_zeros_of_isPerfect)).
- **Smith's theorem.** A distance-regular graph of diameter at least `2` and degree at least `3` has a disconnected distance-`i` graph for some `0 < i ≤ d` exactly when it is bipartite or antipodal ([`exists_not_connected_distanceGraph_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Smith.html#SimpleGraph.IsDistanceRegular.exists_not_connected_distanceGraph_iff)).
- **The eigenvalues of a distance-regular graph.** A graph of diameter `d` has exactly `d + 1` distinct eigenvalues, and these are the roots of the characteristic polynomial of its intersection matrix `T` ([`card_adjSpectrum_toFinset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Spectrum.html#SimpleGraph.IsDistanceRegular.card_adjSpectrum_toFinset), [`mem_adjSpectrum_iff_isRoot_charpoly`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Spectrum.html#SimpleGraph.IsDistanceRegular.mem_adjSpectrum_iff_isRoot_charpoly)).
- **Moore graphs are distance-regular.** A finite graph with all degrees at most `k` and exactly `mooreBound k d` vertices is distance-regular with `c_i = 1` and `b_i = k − 1` below the diameter ([`isDistanceRegular_of_card_eq_mooreBound`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Moore/Basic.html#SimpleGraph.isDistanceRegular_of_card_eq_mooreBound)).
- **Generalized quadrangles and Higman's inequality.** The point graph of a generalized quadrangle of order `(s, t)` is strongly regular with parameters `((s + 1)(st + 1), s(t + 1), s − 1, t + 1)`. When `s, t > 1`, Higman's inequality gives `t ≤ s²` and `s ≤ t²` ([`isSRGWith_pointGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/GeneralizedPolygon/Quadrangle.html#SimpleGraph.IsGeneralizedPolygon.isSRGWith_pointGraph), [`higman`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/GeneralizedPolygon/Quadrangle.html#SimpleGraph.IsGeneralizedPolygon.higman)).

### Notable definitions and infrastructure

- **Intersection numbers and the intersection matrix.** [`intersectionCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Basic.html#SimpleGraph.intersectionCount) is defined on every graph, and the tridiagonal [`intersectionMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/IntersectionMatrix.html#SimpleGraph.intersectionMatrix) built from it is [`L_1` of the distance scheme](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/IntersectionMatrix.html#SimpleGraph.IsDistanceRegular.intersectionMatrix_apply_eq_intersectionNumber). Eigenvalue questions move to `T`.
- **Predistance polynomials.** [`predistancePolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/PredistancePolynomial.html#SimpleGraph.predistancePolynomial) is built from orthogonal polynomials for the graph's [spectral measure](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/SpectralMeasure.html#SimpleGraph.adjSpectralMeasure). They sum to the Hoffman polynomial and are the input to the spectral excess theorem.
- **Generalized polygons.** [`IsGeneralizedPolygon`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/GeneralizedPolygon/Basic.html#SimpleGraph.IsGeneralizedPolygon) comes with orders, thickness and point graphs, and [thick polygons have an order](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/GeneralizedPolygon/Order.html#SimpleGraph.IsGeneralizedPolygon.exists_hasOrder). These are the objects that Feit–Higman needs.

### Roadmap coverage

- **Layers 2 and 4 are done.**
- **Layer 1 is partial.** The rank lemmas (1.1) and both eigenmatrix bounds (1.2) are proved. The absolute bound for schemes (1.3) is missing, and the index has no Krein parameters.
- **Layer 3 is partial.** Only Biggs's formula (3.2) is missing.
- **Layer 5 is partial.** 5.1 is done. The spectral excess theorem (5.2) and `p_i(A) = A_i` for distance-regular graphs (5.3) are missing.
- **Layer 6 is partial.** 6.1 and 6.3 are done. Lloyd's theorem for perfect sets of a general scheme (6.2) is missing.
- **Layer 7 is partial.** The even equality case (7.3) is missing.
- **Layer 8 is partial.** 8.1, 8.4, 8.5 and the forward half of 8.6 are done. Three things are missing: point graphs are distance-regular (8.2), Feit–Higman (8.3) and the converse half of 8.6.
- **Layer 9 is untouched.**

## The frontier

- **Biggs's formula (3.2).** The correspondence between eigenvectors of `T` and of `A` is proved in both directions ([`vecMul_intersectionMatrix_eq_smul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Spectrum.html#SimpleGraph.IsDistanceRegular.vecMul_intersectionMatrix_eq_smul), [`adjMatrix_mul_sum_smul_distAdjMatrix_eq_smul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Spectrum.html#SimpleGraph.IsDistanceRegular.adjMatrix_mul_sum_smul_distAdjMatrix_eq_smul)). What remains is the multiplicity `|V| / ∑_i k_i u_i²`.
- **Point graphs and Feit–Higman (8.2, 8.3, then 7.3).** The next step is to show that the point graph of a thick generalized `m`-gon is distance-regular of diameter `⌊m/2⌋`. Feit–Higman then needs Biggs's formula and Mathlib's `niven`, and it in turn unlocks the even Moore equality case.
- **Symmetric designs, converse (rest of 8.6).** Show that the colour classes of a bipartite distance-regular graph of diameter three form a symmetric `2`-`(v, b_0, c_2)` design. The forward direction and the distance lemmas for incidence graphs are already in place.
- **The spectral excess theorem (5.2, 5.3).** The predistance polynomials and the Hoffman sum exist. What remains is the Bessel-inequality argument and the identification `p_i(A) = A_i`. The latter can now use 3.1.
- **Scheme-side targets (6.2, 1.3, Layer 9).** [Eigenmatrices](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Eigenmatrices.html#TauCeti.eigenmatrix) and [Delsarte's inequalities](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Inequalities.html#TauCeti.sum_innerDistribution_mul_dualEigenmatrix_nonneg) are in the index, but no statement of the equality case that Lloyd's theorem for schemes uses could be found. The absolute bound and the cometric/`Q`-polynomial equivalence both wait on Krein parameters, and none appear in the index.
