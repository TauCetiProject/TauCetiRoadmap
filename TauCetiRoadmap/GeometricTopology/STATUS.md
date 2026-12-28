<!--tauceti-status:v1 {"roadmap":"GeometricTopology","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"face gluing with corners, general smooth handle attachment, Mod(annulus) = Z up to isotopy, Dehn twists on general surfaces","state":"partial"},{"id":"Layer 2","remaining":"the three-dimensional annulus theorem, and standard link pairs for PL embeddings in codimension one and in codimension at least three","state":"partial"},{"id":"Layer 3","remaining":"the compact-open comparison, the restriction fibration for embeddings, Smale's theorem for the square, Diff(S^2) = O(3)","state":"partial"},{"id":"Layer 4","remaining":"Reidemeister's theorem via generic projections, the converse Markov theorem, and the HOMFLY and Conway polynomials on diagrams","state":"partial"},{"id":"Layer 5","remaining":"smooth framed-sphere surgery, filling uniqueness for arbitrary gluings, Lickorish-Wallace, Mathieu's theorem and the cyclic surgery theorem","state":"partial"},{"id":"Layer 6","remaining":"assembling the concordance group, slice implies concordant to the unknot, and the link-cobordism signature inequality","state":"partial"},{"id":"Layer 7","remaining":"a proof of Mostow rigidity, and the hyperbolic metric and volume of the Weeks manifold","state":"partial"},{"id":"Layer 8","remaining":"Dehn's lemma, the loop and sphere theorems, and proofs of the Kneser-Milnor prime decomposition","state":"partial"},{"id":"Layer 9","remaining":"existence of splittings, orientation reversal of the gluing map and its dependence only on the mapping class, stabilization","state":"partial"},{"id":"Layer 10","remaining":"Reeb stability, Lickorish's existence of foliations, and the Novikov-Rosenberg theorem","state":"partial"},{"id":"Layer 11","remaining":"Cairns-Whitehead for non-compact or bounded manifolds and PL uniqueness, common subdivisions of order complexes, the Rado and Moise theorems","state":"partial"}],"readme_sha":"f2412224d7cbe7da53431d3dd96943f241126416e71ac82f55b57b4b9699faa6","roadmap":"GeometricTopology","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: GeometricTopology

This file documents the status of the GeometricTopology roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has proved results; none is complete. The strongest areas are collars and gluing, locally flat embeddings, low-dimensional diffeomorphism groups, braid-closure invariants and triangulations of closed manifolds. Reidemeister's theorem, the concordance group, Dehn's lemma, Mostow rigidity and the uniqueness of smooth triangulations are all open.

### Named results

- **The Cairns–Whitehead theorem for closed manifolds**: every compact Hausdorff Cⁿ manifold without boundary, n ≥ 1, has a smooth triangulation by a finite complex ([`exists_isSmoothTriangulation`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/Compact.html#TauCeti.exists_isSmoothTriangulation)). The triangulation can be taken subordinate to any open cover, so such a manifold [is triangulable](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/Compact.html#TauCeti.isTriangulable_of_isManifold).
- **Uniqueness of smooth collars**: two Cᵏ collars of a compact boundary, 1 ≤ k ≤ ∞, are related by a diffeotopy fixing the boundary ([`SmoothCollar.exists_diffeotopy_final_apply_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Uniqueness.html#TauCeti.SmoothCollar.exists_diffeotopy_final_apply_eq)). The same holds for σ-compact boundary when the collars' parts of depth at most 3/4 are closed ([`exists_diffeotopy_final_apply_eq_of_isClosed`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Uniqueness.html#TauCeti.SmoothCollar.exists_diffeotopy_final_apply_eq_of_isClosed)).
- **The generalized Schoenflies theorem**: in every dimension, a homeomorphism of the ambient sphere carries a locally flat codimension-one sphere onto the equator ([`IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/LocallyFlat.html#TauCeti.IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion)).
- **Diff(S¹) ≃ O(2)**: the inclusion of the orthogonal group into the diffeomorphism group of the circle is a homotopy equivalence ([`orthogonalToDiffCircleHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/Circle.html#TauCeti.orthogonalToDiffCircleHomotopyEquiv)).
- **The HOMFLY polynomial of braid closures**: Markov-equivalent braids have the same HOMFLY polynomial ([`MarkovEquiv.homfly_eq`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Homfly/Existence.html#TauCeti.MarkovEquiv.homfly_eq)).

### Notable definitions and infrastructure

- **Gluing along the boundary**: two collared manifolds glued along their whole boundaries [form a boundaryless manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Basic.html#TauCeti.BoundaryPushout.isManifold), and for compact boundary the result [does not depend on the collars](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Collar/Independence.html#TauCeti.BoundaryPushout.exists_diffeomorph_chartedSpace). Gluing along clopen parts of the boundaries [gives a manifold with boundary](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Components.html#TauCeti.ComponentPushout.isManifold), whose boundary consists of the unglued parts.
- **Dehn fillings and surgery**: a [Dehn filling](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Filling.html#TauCeti.DehnFilling) glues a solid torus to a knot exterior along a slope. In every dimension, [surgery on the standard framed k-sphere](https://taucetiproject.org/docs/TauCeti/Topology/Surgery/StandardSphere.html#TauCeti.standardSphereSurgery) in Sⁿ gives S^(k+1) × S^(q−1). Both are topological so far.
- **PL maps of realizations**: [bi-PL homeomorphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Realization/PL/Coords.html#TauCeti.AbstractSimplicialComplex.IsPLHomeomorph) compose and invert. On a finite vertex type, being PL in the forward direction already [makes a homeomorphism bi-PL](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Realization/PL/Coords.html#TauCeti.AbstractSimplicialComplex.IsPLOnCoords.isPLHomeomorph), so [inverses of PL homeomorphisms are PL](https://taucetiproject.org/docs/TauCeti/Topology/PL/Structure.html#TauCeti.PLStructure.IsPLMap.symm).

### Roadmap coverage

All eleven layers are partial.

- **Layer 1** has:
  - collars, with uniqueness for compact boundary and for σ-compact boundary under a closedness hypothesis;
  - collar-independent gluing along the whole boundary, and gluing along clopen parts of it;
  - cap attachment, connected sum and tubular neighbourhoods;
  - the classification of annulus diffeomorphisms by twist number up to homotopy.

  It lacks face gluing with corners, general handle attachment, Mod(annulus) ≅ ℤ up to isotopy, and Dehn twists on other surfaces.
- **Layer 2** has Schoenflies, Brown's bicollaring theorem, the annulus theorem up to dimension two, and the link-pair criterion for PL local flatness. It lacks standard link pairs and the three-dimensional annulus theorem.
- **Layer 3** has Diff(S¹) ≃ O(2), Smale's theorem for the interval, and Cerf's theorem matched with π₀ Diff⁺(S³) = 0.
- **Layer 4** has the Jones polynomial on diagrams, HOMFLY and Conway from braids, the Gauss-code comparisons with reversal, and over-linking numbers invariant under the first move. It lacks Reidemeister's theorem.
- **Layers 5 and 6** have Dehn fillings, topological surgery, and the result that a knot concordant to the unknot is slice.
- **Layers 7 to 10** rest on hypotheses such as Mostow rigidity and prime decomposition; Layer 9 proves every splitting is a handlebody gluing.
- **Layer 11** has:
  - collapses, now shown to be homotopy equivalences;
  - the invariance of Euler characteristic under stellar moves;
  - combinatorial manifolds with worked examples;
  - the ordered CW structure and bi-PL maps;
  - Cairns–Whitehead for closed manifolds.

## The frontier

- **The full Cairns–Whitehead theorem**: still to do are the non-compact case, the case with boundary, uniqueness up to PL homeomorphism, and the proof that the triangulating complex is a combinatorial manifold.
- **Common subdivisions of order complexes**: a homeomorphism with PL forward map is now known to be bi-PL. What remains of 11.1b is to replace a bi-PL comparison by two maps that are linear in barycentric coordinates on a common subdivision.
- **Face gluing and handle attachment**: gluing along codimension-zero faces with corners, then handle attachment and its invariance under isotopy of the attaching map.
- **Standard link pairs by codimension**: link pairs of PL embeddings must be shown standard in codimension at least three (Zeeman unknotting) and in codimension one up to ambient dimension four (PL Schoenflies).
- **Reidemeister's theorem**: still to do are generic projections of smooth links and the equivalence of ambient isotopy with Reidemeister equivalence. The converse Markov theorem waits on it.
