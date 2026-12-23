<!--tauceti-status:v1 {"roadmap":"DelsarteTheoryOfCodesAndDesigns","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1 and 1.2; classGraph and the Bose–Mesner projection exist, but thetaPrime, Delsarte's program and the eigenmatrices P, Q do not","state":"untouched"},{"id":"Layer 2","remaining":"2.1(b) Krawtchouk eigenmatrices, 2.1(c) juntaSpan as column space of E_0+…+E_t (juntaSpan itself is done), and 2.2","state":"partial"},{"id":"Layer 3","remaining":"IsDesign and both characterisations; the Hamming half waits on 2.1(c)","state":"untouched"},{"id":"Layer 4","remaining":"IsCometric, cometric Johnson and Hamming schemes, the Fisher-type and absolute bounds, and the Hahn identification","state":"untouched"},{"id":"Layer 5","remaining":"both Delsarte–Goethals–Seidel bounds; no spherical-design definition is in the tree","state":"untouched"}],"readme_sha":"a03ff5c8ac0ee9db340417f21ba0204a117e7efa8b3086ea487f8609469c55ca","roadmap":"DelsarteTheoryOfCodesAndDesigns","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: DelsarteTheoryOfCodesAndDesigns

This file documents the status of the DelsarteTheoryOfCodesAndDesigns roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is partial. The Hamming scheme exists as an association scheme, and its space of few-coordinate functions is now defined and well understood. Its spectral side, the Krawtchouk eigenmatrices, has not begun. No headline milestone of Schrijver's theorem, the design characterisations, the cometric bounds or the sphere has landed. A search of the current tree finds neither their statements nor the eigenmatrices `P` and `Q` that every one of them is phrased in.

### Named results

- **The Hamming scheme `H(n, q)`** — for an alphabet of at least two letters, sorting pairs of words by Hamming distance gives a symmetric association scheme with `n` classes ([`isAssocScheme_hammingRel`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Hamming.html#TauCeti.isAssocScheme_hammingRel)). The class of words at distance `i` has [`C(n, i)(q − 1)^i` members](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Hamming.html#TauCeti.valency_hammingRel). This is milestone 2.1(a).
- **Two-point homogeneity of Hamming space** — any two pairs of words at the same distance are carried to each other by a distance-preserving bijection ([`exists_equiv_hammingDist_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Hamming.html#TauCeti.exists_equiv_hammingDist_eq)). This is the symmetry that makes the intersection numbers well defined.
- **Juntas are spanned by cylinder indicators** — over a finite alphabet, a function depends only on the coordinates in `S` exactly when it is a combination of indicators of cylinders on `S` ([`dependsOn_iff_mem_span_indicator`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hamming/Junta.html#TauCeti.dependsOn_iff_mem_span_indicator)). As a result, the `t`-juntas are spanned by the cylinder indicators [over exactly `t` coordinates](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hamming/Junta.html#TauCeti.juntaSpan_eq_span_indicator_of_le_card).
- **Juntas multiply** — the `(s + t)`-juntas are exactly the span of products of an `s`-junta and a `t`-junta ([`juntaSpan_add`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hamming/Junta.html#TauCeti.juntaSpan_add)). This is the filtration identity the cometric argument for the Hamming scheme needs.

### Notable definitions and infrastructure

- **The junta space** [`juntaSpan`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hamming/Junta.html#TauCeti.juntaSpan), the span of the functions of at most `t` coordinates. It fixes the order of the Hamming idempotents that designs and the cometric property use, once those idempotents exist.
- **The class graph** [`classGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/ClassGraph.html#TauCeti.classGraph) joins distinct points whose class lies in a chosen set. Its independent sets are [exactly the codes](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/ClassGraph.html#TauCeti.classGraph_isIndepSet_iff) avoiding those classes. This is the graph `G_R` of Schrijver's theorem.
- **Projection onto the Bose–Mesner algebra** [`starProjection_bmAlgebra_eq_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Delsarte.html#TauCeti.starProjection_bmAlgebra_eq_sum) (Godsil, Theorem 3.2.1) writes the Frobenius projection in adjacency coordinates. This is step 1 of the route to 1.1. Together with the existence and uniqueness of [primitive idempotents](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Idempotents.html#TauCeti.IsAssocScheme.exists_isPrimitiveIdempotents), it is the scheme-side groundwork for Layer 1.

### Roadmap coverage

Layer 2 is partial. 2.1(a) is done, and `juntaSpan` with its cylinder-indicator description is in place. The rest is open: 2.1(b), the family of idempotents with `P = Q = K`; 2.1(c), the identification of `juntaSpan t` with the column space of `E_0 + ⋯ + E_t`; and 2.2, `ϑ′` of the Hamming graphs as the least Krawtchouk certificate. In Layers 1, 3, 4 and 5 no milestone has landed, so they are untouched. The tree has no `thetaPrime`, Delsarte program, `IsDesign`, `IsCometric`, Krein parameters, Hahn identification or spherical-design bound. Layer 1 does have its class graph and the projection step of its route. The earlier report left Layers 1, 3, 4 and 5 unassessed. Searching the tree now shows that nothing for them exists.

## The frontier

- **Eigenmatrices of a scheme (AssociationSchemes 2.2)** — the tree has primitive idempotents but no `eigenmatrix` or `dualEigenmatrix`. Every milestone of Layers 1, 3 and 4 is stated in `Q`, so this supplier is the main blocker.
- **Krawtchouk eigenmatrices (2.1(b))** — build the idempotents from the characters `x ↦ ψ(x ⬝ᵥ w)` and show `P_ij = Q_ij = K_j(i)` using [`coeff_krawtchouk_generating`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Krawtchouk/Basic.html#TauCeti.coeff_krawtchouk_generating). This needs the eigenmatrix definitions above.
- **Eigenspaces as juntas (2.1(c))** — the junta side is done. What remains is showing that functions on `S` are combinations of characters supported in `S`, and conversely, once 2.1(b) supplies the idempotents.
- **Schrijver's theorem (1.1, 1.2)** — needs `thetaPrime`, the Delsarte program and the eigenmatrices. The class graph, the projection step and Lovász's [`lovaszTheta`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/Basic.html#SimpleGraph.lovaszTheta) are already available.
- **Orthogonal arrays and the Hamming cometric property (3.1, 4.1)** — both wait on 2.1(c). After that, the cylinder-indicator span and the multiplicativity of juntas give the two arguments almost directly.
