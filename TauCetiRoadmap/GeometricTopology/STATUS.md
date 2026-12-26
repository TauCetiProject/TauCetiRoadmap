<!--tauceti-status:v1 {"roadmap":"GeometricTopology","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"face gluing, general smooth handle attachment, Mod(annulus) = Z up to isotopy, Dehn twists on general surfaces","state":"partial"},{"id":"Layer 2","remaining":"the three-dimensional annulus theorem, and standard link pairs for PL embeddings in codimension one and in codimension at least three","state":"partial"},{"id":"Layer 3","remaining":"the compact-open comparison, the restriction fibration for embeddings, Smale's theorem for the square, Diff(S^2) = O(3)","state":"partial"},{"id":"Layer 4","remaining":"Reidemeister's theorem via generic projections, the converse Markov theorem, and the HOMFLY and Conway polynomials on diagrams","state":"partial"},{"id":"Layer 5","remaining":"smooth framed-sphere surgery, filling uniqueness for arbitrary gluings, Lickorish-Wallace, Mathieu's theorem and the cyclic surgery theorem","state":"partial"},{"id":"Layer 6","remaining":"assembling the concordance group, slice implies concordant to the unknot, and the link-cobordism signature inequality","state":"partial"},{"id":"Layer 7","remaining":"a proof of Mostow rigidity, and the hyperbolic metric and volume of the Weeks manifold","state":"partial"},{"id":"Layer 8","remaining":"Dehn's lemma, the loop and sphere theorems, and proofs of the Kneser-Milnor prime decomposition","state":"partial"},{"id":"Layer 9","remaining":"existence of splittings, orientation reversal of the gluing map and its dependence only on the mapping class, stabilization","state":"partial"},{"id":"Layer 10","remaining":"Reeb stability, Lickorish's existence of foliations, and the Novikov-Rosenberg theorem","state":"partial"},{"id":"Layer 11","remaining":"Cairns-Whitehead for non-compact or bounded manifolds and PL uniqueness, common subdivisions of order complexes, the Rado and Moise theorems","state":"partial"}],"readme_sha":"f2412224d7cbe7da53431d3dd96943f241126416e71ac82f55b57b4b9699faa6","roadmap":"GeometricTopology","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: GeometricTopology

This file documents the status of the GeometricTopology roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has proved results; none is complete. The strongest areas are locally flat embeddings, collars and gluing, low-dimensional diffeomorphism groups, braid-closure invariants, and smooth triangulation of closed manifolds. Reidemeister's theorem, the concordance group, Dehn's lemma, Mostow rigidity and uniqueness of smooth triangulations are open.

### Named results

- **The Cairns–Whitehead theorem for closed manifolds** — every compact Hausdorff Cⁿ manifold without boundary, n ≥ 1, is triangulated by a finite complex through a homeomorphism that is an immersion on each closed simplex ([`exists_isSmoothTriangulation`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/Compact.html#TauCeti.exists_isSmoothTriangulation)).
- **Uniqueness of smooth collars** — for a manifold with compact boundary, any two Cᵏ collars, 1 ≤ k ≤ ∞, are related by a diffeotopy fixing the boundary ([`SmoothCollar.exists_diffeotopy_final_apply_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Uniqueness.html#TauCeti.SmoothCollar.exists_diffeotopy_final_apply_eq)).
- **The generalized Schoenflies theorem** — in every dimension, a homeomorphism of the ambient sphere carries a locally flat codimension-one sphere onto the equator ([`IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/LocallyFlat.html#TauCeti.IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion)).
- **Diff(S¹) ≃ O(2)** — the orthogonal group includes into the diffeomorphism group of the circle as a homotopy equivalence ([`orthogonalToDiffCircleHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/Circle.html#TauCeti.orthogonalToDiffCircleHomotopyEquiv)).
- **The HOMFLY polynomial of braid closures** — Markov-equivalent braids have the same HOMFLY polynomial ([`MarkovEquiv.homfly_eq`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Homfly/Existence.html#TauCeti.MarkovEquiv.homfly_eq)).

### Notable definitions and infrastructure

- **Gluing along the boundary** — two collared manifolds glued along their boundaries [form a boundaryless manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Basic.html#TauCeti.BoundaryPushout.isManifold). For compact boundaries the result [does not depend on the collars](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Collar/Independence.html#TauCeti.BoundaryPushout.exists_diffeomorph_chartedSpace).
- **Dehn fillings and surgery** — a [Dehn filling](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Filling.html#TauCeti.DehnFilling) glues a knot exterior to a solid torus along a slope. In every dimension, [surgery on the standard framed k-sphere](https://taucetiproject.org/docs/TauCeti/Topology/Surgery/StandardSphere.html#TauCeti.standardSphereSurgery) in Sⁿ gives S^(k+1) × S^(q−1).
- **Dual cells and bi-PL maps of order complexes** — the [dual cell](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Realization/OrderComplex/Basic.html#TauCeti.AbstractSimplicialComplex.dualCell) of p, the points whose least vertex is p, partitions the realization, and [bi-PL homeomorphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Realization/PL/Coords.html#TauCeti.AbstractSimplicialComplex.IsPLHomeomorph) carrying cells along poset maps compose and invert. This is 11.1b's PL comparison machinery.

### Roadmap coverage

All eleven layers are partial.
- **Layer 1** has collars and their uniqueness for compact boundary, collar-independent gluing along the whole boundary, cap attachment, connected sum, tubular neighbourhoods, and annulus diffeomorphisms classified by twist number up to homotopy. It lacks face gluing, general handle attachment, Mod(annulus) ≅ ℤ up to isotopy, and Dehn twists on other surfaces.
- **Layer 2** has Schoenflies, Brown's bicollaring theorem, the annulus theorem up to dimension two, and the link-pair criterion for PL local flatness. It lacks the three-dimensional annulus theorem and standard link pairs.
- **Layer 3** has Diff(S¹) ≃ O(2), Smale's theorem for the interval, and the equivalence of Cerf's theorem with π₀ Diff⁺(S³) = 0. It lacks the compact-open comparison, the restriction fibration, Smale's theorem for the square, and Diff(S²) ≃ O(3).
- **Layer 4** has the Jones polynomial on diagrams, and the HOMFLY and Conway polynomials from braids. Gauss-code and PD-code comparisons respect reversal. It lacks Reidemeister's theorem, the converse Markov theorem, and HOMFLY and Conway on diagrams.
- **Layer 5** has Dehn fillings, topological surgery and its framing coefficient. It lacks smooth surgery, Lickorish–Wallace and the cyclic surgery theorem.
- **Layer 6** proves that a knot concordant to the unknot is slice, but lacks the converse and the concordance group.
- **Layers 7 to 10** rest on hypotheses. Volume independence assumes Mostow rigidity; prime decomposition and existence of Heegaard splittings are hypotheses. Layer 9 proves every splitting is a handlebody gluing; Layers 8 and 10 have model geometries and foliation charts.
- **Layer 11** has collapses, combinatorial manifolds as PL manifolds with worked examples, the ordered CW structure, dual cells and bi-PL maps of order complexes, and Cairns–Whitehead for closed manifolds.

## The frontier

- **The full Cairns–Whitehead theorem** — the non-compact case, the case with boundary, uniqueness up to PL homeomorphism, and the proof that the triangulating complex is a combinatorial manifold all remain.
- **Common subdivisions of order complexes** — what remains is 11.1b's replacement of a bi-PL comparison by two maps linear in barycentric coordinates, and that a homeomorphism with PL forward map is bi-PL.
- **Standard link pairs by codimension** — the link-pair criterion is proved. Link pairs of PL embeddings must be shown standard in codimension at least three (Zeeman unknotting) and in codimension one up to ambient dimension four (PL Schoenflies).
- **Face gluing and handle attachment** — gluing along codimension-zero faces with corners remains, then handle attachment and its invariance under isotopy of the attaching map.
- **Reidemeister's theorem** — the Gauss-code and PD-code comparisons are done, including reversal. Generic projections of smooth links and the equivalence of ambient isotopy with Reidemeister equivalence remain; the converse Markov theorem waits on it.
