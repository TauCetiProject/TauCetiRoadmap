<!--tauceti-status:v1 {"roadmap":"GeometricTopology","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniqueness of collars, collar-independence of gluing, face gluing, smooth handle attachment, Mod(annulus) = Z, Dehn twists on general surfaces","state":"partial"},{"id":"Layer 2","remaining":"the three-dimensional annulus theorem and local flatness of PL embeddings beyond curves and graphs","state":"partial"},{"id":"Layer 3","remaining":"the compact-open comparison, the restriction fibration for embeddings, Smale's theorem for the square, Diff(S^2) = O(3)","state":"partial"},{"id":"Layer 4","remaining":"Reidemeister's theorem, the converse Markov theorem, and the HOMFLY and Conway polynomials on diagrams","state":"partial"},{"id":"Layer 5","remaining":"smooth framed-sphere surgery, filling uniqueness for arbitrary gluings, Lickorish-Wallace, Mathieu's theorem and the cyclic surgery theorem","state":"partial"},{"id":"Layer 6","remaining":"assembling the concordance group, slice implies concordant to the unknot, and the link-cobordism signature inequality","state":"partial"},{"id":"Layer 7","remaining":"a proof of Mostow rigidity, and the hyperbolic metric and volume of the Weeks manifold","state":"partial"},{"id":"Layer 8","remaining":"Dehn's lemma, the loop and sphere theorems, and proofs of the Kneser-Milnor prime decomposition","state":"partial"},{"id":"Layer 9","remaining":"existence of a Heegaard splitting for every closed orientable 3-manifold","state":"partial"},{"id":"Layer 10","remaining":"Reeb stability, Lickorish's existence of foliations, and the Novikov-Rosenberg theorem","state":"partial"},{"id":"Layer 11","remaining":"Cairns-Whitehead (fitting a simplex cover into one triangulation), Whitehead's converse, the Rado and Moise theorems, and Zeeman implies Poincare","state":"partial"}],"readme_sha":"6f655e8ddf5a9c51f512c41148079edbffa657fcf251564b7e79ec4deba09ffe","roadmap":"GeometricTopology","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: GeometricTopology

This file documents the status of the GeometricTopology roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has some proved results, but none is complete. Proved so far: Schoenflies, Alexander's theorem, smooth collars, gluing along the boundary, Diff(S¹) ≃ O(2), the HOMFLY polynomial of braid closures, and topological surgery on framed spheres with the standard sphere computed. Not yet proved: uniqueness of collars, Reidemeister's theorem, the concordance group, Dehn's lemma, Mostow rigidity, and the Cairns–Whitehead theorem.

### Named results

- **The generalized Schoenflies theorem**: in every dimension, some homeomorphism of the ambient sphere carries a locally flat codimension-one sphere onto the equator, and its two complementary domains onto the two hemispheres ([`IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/LocallyFlat.html#TauCeti.IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion)).
- **Alexander's theorem**: every locally flat 2-sphere in S³ bounds a ball on each side ([`isSphereBoundsBall_sphere`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/SphereBoundsBall.html#TauCeti.isSphereBoundsBall_sphere)).
- **The smooth collar theorem**: a Hausdorff, σ-compact smooth manifold modelled on the half-space has a smooth collar of its whole boundary ([`nonempty_smoothCollar`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Existence.html#TauCeti.nonempty_smoothCollar)).
- **Diff(S¹) ≃ O(2)**: the inclusion of the orthogonal group into the diffeomorphism group of the circle is a homotopy equivalence ([`orthogonalToDiffCircleHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/Circle.html#TauCeti.orthogonalToDiffCircleHomotopyEquiv)).
- **The HOMFLY polynomial of braid closures**: Markov-equivalent braids have the same HOMFLY polynomial ([`MarkovEquiv.homfly_eq`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Homfly/Existence.html#TauCeti.MarkovEquiv.homfly_eq)).

### Notable definitions and infrastructure

- **Gluing along the boundary**: gluing two collared manifolds by a diffeomorphism of their boundaries [gives a boundaryless manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Basic.html#TauCeti.BoundaryPushout.isManifold), and both pieces embed in it smoothly.
- **Dehn fillings and surgery on framed spheres**: a [Dehn filling](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Filling.html#TauCeti.DehnFilling) glues a knot exterior and a solid torus along a torus with a given slope, and [0-surgery on the unknot is S¹ × S²](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Unknot.html#TauCeti.unknotZeroDehnFilling). In every dimension, [surgery on the standard framed k-sphere](https://taucetiproject.org/docs/TauCeti/Topology/Surgery/StandardSphere.html#TauCeti.standardSphereSurgery) in Sⁿ gives S^(k+1) × S^(q−1).
- **Pieces for smooth triangulation**: every compact set in a smooth manifold, boundary points included, is [covered by finitely many embedded simplices](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/Chart.html#IsCompact.exists_finite_isSimplexImmersion_cover_of_range_eq). An embedded complex can be perturbed to [fit together with a given polyhedron](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/Fitting.html#TauCeti.IsStarImmersion.eventually_exists_isStarImmersion_and_space_eq_union) into a single complex. These are the cover and the inductive step of the Cairns–Whitney construction.

### Roadmap coverage

All eleven layers are partial.
- **Layer 1** has collars, gluing along the whole boundary, connected sum, the tubular neighbourhood theorem with its closed disc bundles, and the annulus Dehn twist of infinite order. It lacks uniqueness of collars, collar-independence of gluing, face gluing, smooth handle attachment, Mod(annulus) = ℤ, and Dehn twists on other surfaces.
- **Layer 2** has Schoenflies, the annulus theorem up to dimension two, and local flatness of PL curves and graphs. It lacks the three-dimensional annulus theorem.
- **Layer 3** has Diff(S¹) ≃ O(2), Smale's theorem for the interval, and Cerf ⟹ Γ₄ = 0. It lacks the compact-open comparison, the restriction fibration, Smale's theorem for the square, and Diff(S²) ≃ O(3).
- **Layer 4** has the Jones polynomial on diagrams, and HOMFLY and Conway polynomials from braids. It lacks Reidemeister's theorem, the converse Markov theorem, and HOMFLY and Conway polynomials on diagrams.
- **Layer 5** has Dehn fillings, topological surgery on framed spheres with the standard sphere computed, and Property P assuming the Kronheimer–Mrowka theorem. It lacks smooth surgery, Lickorish–Wallace and the cyclic surgery theorem.
- **Layer 6** proves that a knot concordant to the unknot is slice. It lacks the converse and the group itself.
- **Layer 7** proves volume independence only assuming Mostow rigidity.
- **Layers 8 to 10** have prime decomposition and Heegaard existence only as stated hypotheses, model geometries, splittings of particular manifolds, and foliation charts.
- **Layer 11** has collapses, the dunce hat, combinatorial manifolds as PL manifolds, and the smooth-triangulation pieces above.

## The frontier

- **The Cairns–Whitehead theorem**: covering and fitting are both proved. What remains is the induction that fits the finitely many simplices of a cover into one complex triangulating a smooth manifold, and then uniqueness up to PL homeomorphism.
- **Smooth surgery and the closed tube**: surgery is topological so far. It remains to show that the closed normal disc bundle is a manifold with boundary the sphere bundle, and that surgery on a smoothly embedded framed sphere is a smooth closed manifold.
- **Collar uniqueness and handle attachment**: show that any two smooth collars agree up to a diffeotopy fixing the boundary, so that gluing does not depend on the choice of collars.
- **Reidemeister's theorem**: polygonal diagrams and one Δ-move configuration are handled. The remaining cases change the Gauss code by genuine Reidemeister moves.
- **The concordance group**: the operations exist up to concordance. What remains is to prove that a slice knot is concordant to the unknot, and to assemble the group.
