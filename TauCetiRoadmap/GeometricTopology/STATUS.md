<!--tauceti-status:v1 {"roadmap":"GeometricTopology","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniqueness of collars, face gluing, smooth handle attachment, Mod(annulus) = Z up to isotopy, Dehn twists on general surfaces","state":"partial"},{"id":"Layer 2","remaining":"the three-dimensional annulus theorem, and standard link pairs for PL embeddings in codimension one and in codimension at least three","state":"partial"},{"id":"Layer 3","remaining":"the compact-open comparison, the restriction fibration for embeddings, Smale's theorem for the square, Diff(S^2) = O(3)","state":"partial"},{"id":"Layer 4","remaining":"Reidemeister's theorem, the converse Markov theorem, and the HOMFLY and Conway polynomials on diagrams","state":"partial"},{"id":"Layer 5","remaining":"smooth framed-sphere surgery, filling uniqueness for arbitrary gluings, Lickorish-Wallace, Mathieu's theorem and the cyclic surgery theorem","state":"partial"},{"id":"Layer 6","remaining":"assembling the concordance group, slice implies concordant to the unknot, and the link-cobordism signature inequality","state":"partial"},{"id":"Layer 7","remaining":"a proof of Mostow rigidity, and the hyperbolic metric and volume of the Weeks manifold","state":"partial"},{"id":"Layer 8","remaining":"Dehn's lemma, the loop and sphere theorems, and proofs of the Kneser-Milnor prime decomposition","state":"partial"},{"id":"Layer 9","remaining":"existence of splittings, orientation reversal of the gluing map and its dependence only on the mapping class, stabilization","state":"partial"},{"id":"Layer 10","remaining":"Reeb stability, Lickorish's existence of foliations, and the Novikov-Rosenberg theorem","state":"partial"},{"id":"Layer 11","remaining":"the Cairns-Whitehead induction and uniqueness, Whitehead's converse, the Rado and Moise theorems, and Zeeman implies Poincare","state":"partial"}],"readme_sha":"f2412224d7cbe7da53431d3dd96943f241126416e71ac82f55b57b4b9699faa6","roadmap":"GeometricTopology","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: GeometricTopology

This file documents the status of the GeometricTopology roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All eleven layers have proved results, and none is complete. The strongest areas are locally flat embeddings, smooth collars and gluing, low-dimensional diffeomorphism groups, and invariants of braid closures. Still open: uniqueness of collars, Reidemeister's theorem, the concordance group, Dehn's lemma, Mostow rigidity, and the Cairns–Whitehead theorem.

### Named results

- **The generalized Schoenflies theorem**: in every dimension, a locally flat codimension-one sphere is carried onto the equator by a homeomorphism of the ambient sphere ([`IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/LocallyFlat.html#TauCeti.IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion)).
- **Alexander's theorem**: every locally flat 2-sphere in S³ bounds a ball on each side ([`isSphereBoundsBall_sphere`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/SphereBoundsBall.html#TauCeti.isSphereBoundsBall_sphere)).
- **Brown's bicollaring theorem**: take a locally flat embedding, with one-dimensional complementary model, of a compact, connected, locally connected space into a connected Hausdorff space. If its image separates, it is bicollared ([`IsLocallyFlat.exists_isBicollar_of_not_isPreconnected_compl_range`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/LocallyFlat/Separation.html#TauCeti.IsLocallyFlat.exists_isBicollar_of_not_isPreconnected_compl_range)).
- **Diff(S¹) ≃ O(2)**: the orthogonal group includes into the diffeomorphism group of the circle as a homotopy equivalence ([`orthogonalToDiffCircleHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/Circle.html#TauCeti.orthogonalToDiffCircleHomotopyEquiv)).
- **The HOMFLY polynomial of braid closures**: Markov-equivalent braids have the same HOMFLY polynomial ([`MarkovEquiv.homfly_eq`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Homfly/Existence.html#TauCeti.MarkovEquiv.homfly_eq)).

### Notable definitions and infrastructure

- **Collars and gluing along the boundary**: a σ-compact smooth manifold with boundary has [a smooth collar](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Existence.html#TauCeti.nonempty_smoothCollar). Gluing two collared manifolds by a diffeomorphism of their boundaries [gives a boundaryless manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Basic.html#TauCeti.BoundaryPushout.isManifold).
- **Dehn fillings and surgery**: a [Dehn filling](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Filling.html#TauCeti.DehnFilling) glues a knot exterior to a solid torus along a slope. In every dimension, [surgery on the standard framed k-sphere](https://taucetiproject.org/docs/TauCeti/Topology/Surgery/StandardSphere.html#TauCeti.standardSphereSurgery) in Sⁿ gives S^(k+1) × S^(q−1).
- **Star immersions into manifolds**: Munkres's immersions of a complex into a manifold. By his Theorem 8.4, every smooth triangulation [is one](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/Differential.html#TauCeti.IsSmoothTriangulation.isStarMImmersion). The steps of Cairns–Whitehead are stated in these terms.

### Roadmap coverage

All eleven layers are partial.
- **Layer 1** has collars, gluing along the whole boundary, connected sum, tubular neighbourhoods, and a homotopy equivalence from the interior to the manifold; annulus diffeomorphisms are classified by twist number up to homotopy. It lacks uniqueness of collars, face gluing, smooth handle attachment, Mod(annulus) ≅ ℤ up to isotopy, and Dehn twists on other surfaces.
- **Layer 2** has Schoenflies, Brown's theorem, the annulus theorem up to dimension two, local flatness of PL curves and graphs, and the [link-pair criterion](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/LocallyFlat/LinkPair.html#AbstractSimplicialComplex.isLocallyFlat_subtypeVal_of_linkPair) for PL local flatness. It lacks the three-dimensional annulus theorem and standard link pairs in codimension one and in codimension at least three.
- **Layer 3** has Diff(S¹) ≃ O(2), Smale's theorem for the interval, and Cerf ⟹ Γ₄ = 0. It also has the [equivalence of Cerf's theorem with π₀ Diff⁺(S³) = 0](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Cerf.html#TauCeti.cerfTheorem_iff_pathConnectedSpace_orientationPreservingSubgroup). It lacks the compact-open comparison, the restriction fibration, Smale's theorem for the square, and Diff(S²) ≃ O(3).
- **Layer 4** has the Jones polynomial on diagrams, and the HOMFLY and Conway polynomials from braids. It lacks Reidemeister's theorem and the converse Markov theorem.
- **Layer 5** has Dehn fillings and topological surgery. It lacks smooth surgery, Lickorish–Wallace and the cyclic surgery theorem.
- **Layer 6** proves that a knot concordant to the unknot is slice. It lacks the converse and the concordance group itself.
- **Layer 7** has volume independence only assuming Mostow rigidity.
- **Layers 8 and 10** have prime decomposition only as a stated hypothesis, model geometries and foliation charts.
- **Layer 9** recovers a Heegaard splitting from its gluing map. Existence of splittings is still a hypothesis.
- **Layer 11** has collapses, combinatorial manifolds as PL manifolds, the ordered CW structure, PL simplicial isomorphisms, and the preparatory steps for smooth triangulation.

## The frontier

- **The Cairns–Whitehead theorem**: the covering, fitting, extension, gluing and subdivision steps and Munkres 8.4 are proved. What remains is the induction that assembles one triangulating complex, and then uniqueness up to PL homeomorphism.
- **Standard link pairs by codimension**: the link-pair criterion is proved. What remains is to show that link pairs of PL embeddings are standard in codimension at least three (Zeeman unknotting) and in codimension one up to ambient dimension four (PL Schoenflies).
- **Uniqueness of collars**: a collar is diffeotopic to its shrinking. What remains is to show that two collars agree after shrinking, up to a diffeotopy fixing the boundary, and then that gluing does not depend on the collars.
- **Mod(annulus) ≅ ℤ**: the twist number is onto and classifies up to homotopy relative to the boundary. What remains is to upgrade homotopy to isotopy.
- **Reidemeister's theorem**: polygonal diagrams and one Δ-move configuration are handled. What remains are the cases where the Gauss code changes by genuine Reidemeister moves.
