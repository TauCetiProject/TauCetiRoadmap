<!--tauceti-status:v1 {"roadmap":"GeometricTopology","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"face gluing with corners, general smooth handle attachment, Mod(annulus) = Z up to isotopy, Dehn twists on general surfaces","state":"partial"},{"id":"Layer 2","remaining":"the three-dimensional annulus theorem, and standard link pairs for PL embeddings in codimension one and in codimension at least three","state":"partial"},{"id":"Layer 3","remaining":"the compact-open comparison, the restriction fibration for embeddings, Smale's theorem for the square, Diff(S^2) = O(3)","state":"partial"},{"id":"Layer 4","remaining":"Reidemeister's theorem via generic projections, the converse Markov theorem, and the HOMFLY and Conway polynomials on diagrams","state":"partial"},{"id":"Layer 5","remaining":"smooth framed-sphere surgery, filling uniqueness for arbitrary gluings, Lickorish-Wallace, Mathieu's theorem and the cyclic surgery theorem","state":"partial"},{"id":"Layer 6","remaining":"assembling the concordance group, slice implies concordant to the unknot, and the link-cobordism signature inequality","state":"partial"},{"id":"Layer 7","remaining":"a proof of Mostow rigidity, and the hyperbolic metric and volume of the Weeks manifold","state":"partial"},{"id":"Layer 8","remaining":"Dehn's lemma, the loop and sphere theorems, and proofs of the Kneser-Milnor prime decomposition","state":"partial"},{"id":"Layer 9","remaining":"existence of splittings, orientation reversal of the gluing map and its dependence only on the mapping class, stabilization","state":"partial"},{"id":"Layer 10","remaining":"Reeb stability, Lickorish's existence of foliations, and the Novikov-Rosenberg theorem","state":"partial"},{"id":"Layer 11","remaining":"non-compact Cairns-Whitehead, PL uniqueness and combinatorial complexes; common subdivisions of order complexes; Rado beyond closed surfaces; Moise","state":"partial"}],"readme_sha":"553fc87e1cd19fc80147d07708106ca3efb3f3fefdba28c325594f75225f8a41","roadmap":"GeometricTopology","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: GeometricTopology

This file documents the status of the GeometricTopology roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has proved results, but none is complete. The strongest areas are collars and gluing, locally flat embeddings, low-dimensional diffeomorphism groups, braid-closure invariants, and smooth triangulations of compact manifolds, now with boundary. Reidemeister's theorem, the concordance group, Dehn's lemma, a proof of Mostow rigidity and the uniqueness of smooth triangulations are all open.

### Named results

- **The Cairns–Whitehead theorem for compact manifolds**: every compact Hausdorff Cⁿ manifold, n ≥ 1, without boundary or modelled on the half-space 𝓡∂ d, has a smooth triangulation by a finite complex ([`exists_isSmoothTriangulation_modelWithCornersEuclideanHalfSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/Compact.html#TauCeti.exists_isSmoothTriangulation_modelWithCornersEuclideanHalfSpace); closed case [`exists_isSmoothTriangulation`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/Compact.html#TauCeti.exists_isSmoothTriangulation)). It meets the boundary in a full subcomplex and can be chosen subordinate to any open cover.
- **Uniqueness of smooth collars**: two Cᵏ collars of a compact boundary, 1 ≤ k ≤ ∞, are related by a diffeotopy fixing the boundary ([`SmoothCollar.exists_diffeotopy_final_apply_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Uniqueness.html#TauCeti.SmoothCollar.exists_diffeotopy_final_apply_eq)). A variant holds for σ-compact boundary under a closedness hypothesis.
- **The generalized Schoenflies theorem**: in every dimension, a homeomorphism of the ambient sphere carries a locally flat codimension-one sphere onto the equator ([`IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/LocallyFlat.html#TauCeti.IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion)).
- **Diff(S¹) ≃ O(2)**: the inclusion of the orthogonal group into the diffeomorphism group of the circle is a homotopy equivalence ([`orthogonalToDiffCircleHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/Circle.html#TauCeti.orthogonalToDiffCircleHomotopyEquiv)).
- **The HOMFLY polynomial of braid closures**: Markov-equivalent braids have the same HOMFLY polynomial ([`MarkovEquiv.homfly_eq`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Homfly/Existence.html#TauCeti.MarkovEquiv.homfly_eq)).

### Notable definitions and infrastructure

- **Gluing along the boundary**: two collared manifolds glued along their whole boundaries [form a boundaryless manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Basic.html#TauCeti.BoundaryPushout.isManifold). For compact boundary the result [does not depend on the collars](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Collar/Independence.html#TauCeti.BoundaryPushout.exists_diffeomorph_chartedSpace). Gluing along clopen parts of the boundary [gives a manifold with boundary](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Components.html#TauCeti.ComponentPushout.isManifold).
- **Dehn fillings and surgery**: a [Dehn filling](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Filling.html#TauCeti.DehnFilling) glues a solid torus to a knot exterior along a slope. [Surgery on the standard framed k-sphere](https://taucetiproject.org/docs/TauCeti/Topology/Surgery/StandardSphere.html#TauCeti.standardSphereSurgery) in Sⁿ gives S^(k+1) × S^(q−1). Both constructions are topological so far.
- **PL maps of realizations**: [bi-PL homeomorphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Realization/PL/Coords.html#TauCeti.AbstractSimplicialComplex.IsPLHomeomorph) compose and invert, and [inverses of PL homeomorphisms are PL](https://taucetiproject.org/docs/TauCeti/Topology/PL/Structure.html#TauCeti.PLStructure.IsPLMap.symm). This is the language in which uniqueness of triangulations will be stated.

### Roadmap coverage

All eleven layers are partial.

- **Layer 1** has collars with uniqueness, collar-independent gluing, cap attachment, connected sum, tubular neighbourhoods, and the classification of annulus diffeomorphisms up to homotopy. It lacks face gluing with corners, handle attachment, Mod(annulus) ≅ ℤ up to isotopy, and Dehn twists on other surfaces.
- **Layer 2** has Schoenflies, Brown's bicollaring theorem, the annulus theorem up to dimension two, and the link-pair criterion for PL local flatness. It lacks standard link pairs and the three-dimensional annulus theorem.
- **Layer 3** has Diff(S¹) ≃ O(2), Smale's theorem for the interval, and Cerf's theorem matched with π₀ Diff⁺(S³) = 0. Cerf's theorem is still a hypothesis.
- **Layer 4** has the Jones polynomial on diagrams, HOMFLY and Conway from braids, Gauss-code comparisons and writhe identities for oriented PD-codes. It lacks Reidemeister's theorem.
- **Layers 5 and 6** have Dehn fillings, topological surgery, and the result that a knot concordant to the unknot is slice.
- **Layers 7 to 10** rest on hypotheses such as [Mostow rigidity](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Mostow.html#TauCeti.MostowRigidity), which is stated but not proved, and prime decomposition. Layer 9 proves that every Heegaard splitting is a handlebody gluing.
- **Layer 11** has:
  - Cairns–Whitehead for compact manifolds, with or without boundary;
  - Radó's theorem for compact surfaces without boundary, which [are triangulable](https://taucetiproject.org/docs/TauCeti/Topology/Triangulable/Surface.html#TauCeti.isTriangulable_of_finrank_eq_two_of_chartedSpace);
  - collapses, which are homotopy equivalences and preserve Euler characteristic;
  - combinatorial manifolds, the ordered CW structure and bi-PL maps.

## The frontier

- **The full Cairns–Whitehead theorem**: the cases with boundary are done for compact manifolds. Still to do are non-compact manifolds, uniqueness up to PL homeomorphism, and the proof that the triangulating complex is a combinatorial manifold, which would give the PL structure.
- **Common subdivisions of order complexes**: what remains of 11.1b is to replace a bi-PL comparison by two maps that are linear in barycentric coordinates on a common subdivision.
- **Face gluing and handle attachment**: gluing along codimension-zero faces with corners comes first. Handle attachment and its invariance under isotopy of the attaching map follow.
- **Standard link pairs by codimension**: link pairs of PL embeddings must be shown standard in codimension at least three (Zeeman unknotting) and in codimension one up to ambient dimension four (PL Schoenflies).
- **Reidemeister's theorem**: still to do are generic projections of smooth links and the equivalence of ambient isotopy with Reidemeister equivalence. The converse Markov theorem waits on it.
