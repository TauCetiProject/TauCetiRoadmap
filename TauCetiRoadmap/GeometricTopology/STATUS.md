<!--tauceti-status:v1 {"roadmap":"GeometricTopology","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniqueness of collars, collar-independence of gluing, face gluing, smooth handle attachment, Mod(annulus) = Z, Dehn twists on general surfaces","state":"partial"},{"id":"Layer 2","remaining":"the three-dimensional annulus theorem and local flatness of PL embeddings beyond curves and graphs","state":"partial"},{"id":"Layer 3","remaining":"the compact-open comparison, the restriction fibration for embeddings, Smale's theorem for the square, Diff(S^2) = O(3)","state":"partial"},{"id":"Layer 4","remaining":"Reidemeister's theorem, the converse Markov theorem, and the HOMFLY and Conway polynomials on diagrams","state":"partial"},{"id":"Layer 5","remaining":"filling uniqueness for arbitrary gluings, smooth framed-sphere surgery, Lickorish-Wallace, Mathieu's theorem and the cyclic surgery theorem","state":"partial"},{"id":"Layer 6","remaining":"assembling the concordance group, slice implies concordant to the unknot, and the link-cobordism signature inequality","state":"partial"},{"id":"Layer 7","remaining":"a proof of Mostow rigidity, and the hyperbolic metric and volume of the Weeks manifold","state":"partial"},{"id":"Layer 8","remaining":"Dehn's lemma, the loop and sphere theorems, and proofs of the Kneser-Milnor prime decomposition","state":"partial"},{"id":"Layer 9","remaining":"existence of a Heegaard splitting for every closed orientable 3-manifold","state":"partial"},{"id":"Layer 10","remaining":"Reeb stability, Lickorish's existence of foliations, and the Novikov-Rosenberg theorem","state":"partial"},{"id":"Layer 11","remaining":"Cairns-Whitehead (assembling local simplices into a triangulation), Whitehead's converse, the Rado and Moise theorems, and Zeeman implies Poincare","state":"partial"}],"readme_sha":"30a440b17c8ece96d380b122e78ee655e10ae9371f609031459187f94a491171","roadmap":"GeometricTopology","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: GeometricTopology

This file documents the status of the GeometricTopology roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, but every layer has some proved results. Proved so far: Schoenflies, Alexander's theorem, smooth collars, boundary gluing, Diff(S¹) ≃ O(2), and the HOMFLY polynomial of braid closures. Not yet proved: uniqueness of collars, smooth handles, Reidemeister's theorem, the concordance group, Dehn's lemma, Mostow rigidity, and Cairns–Whitehead.

### Named results

- **The generalized Schoenflies theorem**: in every dimension, a homeomorphism of the ambient sphere carries a locally flat codimension-one sphere onto the equator, and its two complementary domains onto the two hemispheres ([`IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/LocallyFlat.html#TauCeti.IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion)).
- **Alexander's theorem**: every locally flat 2-sphere in S³ bounds a ball on each side ([`isSphereBoundsBall_sphere`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/SphereBoundsBall.html#TauCeti.isSphereBoundsBall_sphere)).
- **The smooth collar theorem**: a Hausdorff, σ-compact smooth manifold modelled on the half-space has a smooth collar of its whole boundary ([`nonempty_smoothCollar`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Existence.html#TauCeti.nonempty_smoothCollar)).
- **Diff(S¹) ≃ O(2)**: including the orthogonal group into the circle's diffeomorphism group is a homotopy equivalence ([`orthogonalToDiffCircleHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/Circle.html#TauCeti.orthogonalToDiffCircleHomotopyEquiv)).
- **The HOMFLY polynomial of braid closures**: Markov-equivalent braids have the same HOMFLY polynomial ([`MarkovEquiv.homfly_eq`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Homfly/Existence.html#TauCeti.MarkovEquiv.homfly_eq)).

### Notable definitions and infrastructure

- **Gluing along the boundary**: gluing two collared manifolds by a diffeomorphism of their boundaries [gives a boundaryless manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Basic.html#TauCeti.BoundaryPushout.isManifold). Both pieces embed in it smoothly.
- **Dehn fillings**: a [Dehn filling](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Filling.html#TauCeti.DehnFilling) consists of a knot exterior and a solid torus, both embedded in the filled space and glued along a torus with a given slope. Maps out of a filling glue uniquely, and [0-surgery on the unknot is S¹ × S²](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Unknot.html#TauCeti.unknotZeroDehnFilling).
- **Local simplices for smooth triangulation**: every compact set in a smooth manifold modelled on a closed half-space, boundary points included, [is covered by finitely many embedded top-dimensional simplices](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/Chart.html#IsCompact.exists_finite_isSimplexImmersion_cover_of_range_eq) that are smooth immersions. These are the local pieces of the Cairns–Whitney construction.

### Roadmap coverage

All eleven layers are partial.
- **Layer 1** has collars, gluing along the whole boundary, connected sum, tubular neighbourhoods with their closed disc bundles, and the annulus twist number. It lacks uniqueness of collars, collar-independence of gluing, face gluing, smooth handles, Mod(annulus) = ℤ, and Dehn twists on other surfaces.
- **Layer 2** has Schoenflies, the annulus theorem up to dimension two, and local flatness of PL curves and graphs. It lacks the three-dimensional annulus theorem.
- **Layer 3** has Diff(S¹) ≃ O(2), Smale's theorem for the interval, Cerf ⟹ Γ₄ = 0, and the degree homomorphism with kernel Diff⁺. It lacks the compact-open comparison, the restriction fibration, Smale's theorem for the square, and Diff(S²) ≃ O(3).
- **Layer 4** has the Jones polynomial on diagrams, HOMFLY on braids, reduced Alexander modules, the forward Markov theorem and polygonal diagrams. It lacks Reidemeister's theorem, the converse Markov theorem, and HOMFLY and Conway polynomials on diagrams.
- **Layer 5** has Dehn fillings, the unknot's fillings, a Weeks manifold built by surgery on the Whitehead link, and Property P assuming the Kronheimer–Mrowka theorem. It lacks Lickorish–Wallace.
- **Layer 6** has connected sum up to concordance with inverses, and a proof that a knot concordant to the unknot is slice. The converse and the group itself are missing.
- **Layer 7** proves volume independence only assuming Mostow rigidity, which is stated but not proved.
- **Layers 8 and 9** have model geometries, Seifert-fibred solid tori, and Heegaard splittings of particular manifolds.
- **Layer 10** has foliation charts and leaves, but not Reeb stability.
- **Layer 11** has collapses, the dunce hat, and combinatorial manifolds as PL manifolds with vertex-star charts. The smooth-triangulation lane has secant approximations, the structure theory of a given smooth triangulation, and finite covers by embedded simplices. The Cairns–Whitehead theorem itself is still missing.

## The frontier

- **The Cairns–Whitehead theorem**: local embedded simplices, finite covers and secant approximations are all in place. Still missing: assembling them into a single complex in general position, which would triangulate a smooth manifold, and the uniqueness of that triangulation up to PL homeomorphism.
- **Collar uniqueness and handle attachment**: show that any two smooth collars agree up to a diffeotopy fixing the boundary, so that gluing does not depend on the choice of collars.
- **Reidemeister's theorem**: polygonal diagrams and one Δ-move configuration are handled. The remaining cases change the Gauss code by genuine Reidemeister moves.
- **The concordance group**: the operations exist up to concordance. What remains is to prove that a slice knot is concordant to the unknot, and to assemble the group.
- **Smale's theorem for the square and Diff(S²) ≃ O(3)**: the interval case is proved, but the two-dimensional contraction is not.
