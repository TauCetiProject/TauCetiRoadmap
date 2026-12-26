<!--tauceti-status:v1 {"roadmap":"GeometricTopology","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"face gluing, smooth handle attachment, Mod(annulus) = Z up to isotopy, Dehn twists on general surfaces","state":"partial"},{"id":"Layer 2","remaining":"the three-dimensional annulus theorem, and standard link pairs for PL embeddings in codimension one and in codimension at least three","state":"partial"},{"id":"Layer 3","remaining":"the compact-open comparison, the restriction fibration for embeddings, Smale's theorem for the square, Diff(S^2) = O(3)","state":"partial"},{"id":"Layer 4","remaining":"Reidemeister's theorem, the converse Markov theorem, and the HOMFLY and Conway polynomials on diagrams","state":"partial"},{"id":"Layer 5","remaining":"smooth framed-sphere surgery, filling uniqueness for arbitrary gluings, Lickorish-Wallace, Mathieu's theorem and the cyclic surgery theorem","state":"partial"},{"id":"Layer 6","remaining":"assembling the concordance group, slice implies concordant to the unknot, and the link-cobordism signature inequality","state":"partial"},{"id":"Layer 7","remaining":"a proof of Mostow rigidity, and the hyperbolic metric and volume of the Weeks manifold","state":"partial"},{"id":"Layer 8","remaining":"Dehn's lemma, the loop and sphere theorems, and proofs of the Kneser-Milnor prime decomposition","state":"partial"},{"id":"Layer 9","remaining":"existence of splittings, orientation reversal of the gluing map and its dependence only on the mapping class, stabilization","state":"partial"},{"id":"Layer 10","remaining":"Reeb stability, Lickorish's existence of foliations, and the Novikov-Rosenberg theorem","state":"partial"},{"id":"Layer 11","remaining":"Cairns-Whitehead for non-compact or bounded manifolds and its PL uniqueness, Whitehead's converse, the Rado and Moise theorems, Zeeman implies Poincare","state":"partial"}],"readme_sha":"f2412224d7cbe7da53431d3dd96943f241126416e71ac82f55b57b4b9699faa6","roadmap":"GeometricTopology","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: GeometricTopology

This file documents the status of the GeometricTopology roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All eleven layers have proved results, and none is complete. The strongest areas are locally flat embeddings, smooth collars and gluing, low-dimensional diffeomorphism groups, invariants of braid closures, and smooth triangulation of closed manifolds. Several targets are still open: Reidemeister's theorem, the concordance group, Dehn's lemma, Mostow rigidity, and uniqueness of smooth triangulations.

### Named results

- **The Cairns–Whitehead theorem for closed manifolds**: every compact Hausdorff Cⁿ manifold without boundary, n ≥ 1, is triangulated by a finite complex through a homeomorphism that is an immersion on each closed simplex ([`exists_isSmoothTriangulation`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/Compact.html#TauCeti.exists_isSmoothTriangulation)).
- **Uniqueness of smooth collars**: for a manifold with compact boundary, any two Cᵏ collars, 1 ≤ k ≤ ∞, are related by a diffeotopy fixing the boundary ([`SmoothCollar.exists_diffeotopy_final_apply_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Uniqueness.html#TauCeti.SmoothCollar.exists_diffeotopy_final_apply_eq)).
- **The generalized Schoenflies theorem**: in every dimension, a locally flat codimension-one sphere is carried onto the equator by a homeomorphism of the ambient sphere ([`IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/LocallyFlat.html#TauCeti.IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion)).
- **Diff(S¹) ≃ O(2)**: the orthogonal group includes into the diffeomorphism group of the circle as a homotopy equivalence ([`orthogonalToDiffCircleHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/Circle.html#TauCeti.orthogonalToDiffCircleHomotopyEquiv)).
- **The HOMFLY polynomial of braid closures**: Markov-equivalent braids have the same HOMFLY polynomial ([`MarkovEquiv.homfly_eq`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Homfly/Existence.html#TauCeti.MarkovEquiv.homfly_eq)).

### Notable definitions and infrastructure

- **Gluing along the boundary**: two collared manifolds glued by a diffeomorphism of their boundaries [form a boundaryless manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Basic.html#TauCeti.BoundaryPushout.isManifold). For compact boundaries the result [does not depend on the collars](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Collar/Independence.html#TauCeti.BoundaryPushout.exists_diffeomorph_chartedSpace).
- **Dehn fillings and surgery**: a [Dehn filling](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Filling.html#TauCeti.DehnFilling) glues a knot exterior to a solid torus along a slope. In every dimension, [surgery on the standard framed k-sphere](https://taucetiproject.org/docs/TauCeti/Topology/Surgery/StandardSphere.html#TauCeti.standardSphereSurgery) in Sⁿ gives S^(k+1) × S^(q−1).
- **Dual cells of order complexes**: the [dual cell](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Realization/OrderComplex.html#TauCeti.AbstractSimplicialComplex.dualCell) of an element p is the set of points whose least vertex is p. These cells partition the realization, and their closures are full subcomplexes.

### Roadmap coverage

All eleven layers are partial.
- **Layer 1** has collars and their uniqueness for compact boundary, gluing along the whole boundary independent of the collars, connected sum, tubular neighbourhoods, and the interior as a homotopy equivalent submanifold. Annulus diffeomorphisms are classified by twist number up to homotopy. It lacks face gluing, smooth handle attachment, Mod(annulus) ≅ ℤ up to isotopy, and Dehn twists on other surfaces.
- **Layer 2** has Schoenflies, Brown's bicollaring theorem, the annulus theorem up to dimension two, and the link-pair criterion for PL local flatness. It lacks the three-dimensional annulus theorem and standard link pairs in codimension one and in codimension at least three.
- **Layer 3** has Diff(S¹) ≃ O(2), Smale's theorem for the interval, and the equivalence of Cerf's theorem with π₀ Diff⁺(S³) = 0. It lacks the compact-open comparison, the restriction fibration, Smale's theorem for the square, and Diff(S²) ≃ O(3).
- **Layer 4** has the Jones polynomial on diagrams, and the HOMFLY and Conway polynomials from braids. It lacks Reidemeister's theorem and the converse Markov theorem.
- **Layer 5** has Dehn fillings and topological surgery. It lacks smooth surgery, Lickorish–Wallace and the cyclic surgery theorem.
- **Layer 6** proves that a knot concordant to the unknot is slice. It lacks the converse and the concordance group itself.
- **Layers 7 to 10** rest on hypotheses: volume independence assumes Mostow rigidity, prime decomposition and the existence of Heegaard splittings are stated hypotheses, and Layers 8 and 10 have model geometries and foliation charts.
- **Layer 11** has collapses, combinatorial manifolds as PL manifolds, the ordered CW structure, dual cells of order complexes, and Cairns–Whitehead for closed manifolds.

## The frontier

- **The full Cairns–Whitehead theorem**: closed manifolds are triangulated. What remains is the non-compact case, the case with boundary, and uniqueness up to PL homeomorphism. It must also be shown that the complex is a combinatorial manifold, making smooth manifolds PL.
- **Standard link pairs by codimension**: the link-pair criterion is proved. What remains is to show that link pairs of PL embeddings are standard in codimension at least three (Zeeman unknotting) and in codimension one up to ambient dimension four (PL Schoenflies).
- **Face gluing and handle attachment**: gluing along the whole boundary is now independent of the collars. What remains is the same construction along codimension-zero faces, with corners, and then handle attachment and its invariance under isotopy of the attaching map.
- **Mod(annulus) ≅ ℤ**: the twist number is onto and classifies up to homotopy relative to the boundary. What remains is to upgrade homotopy to isotopy.
- **Reidemeister's theorem**: polygonal diagrams and one Δ-move configuration are handled. What remains are the cases where the Gauss code changes by genuine Reidemeister moves.
