<!--tauceti-status:v1 {"roadmap":"GeometricTopology","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniqueness of collars, collar-independence of gluing, face gluing, smooth handle attachment, Mod(annulus) = Z, Dehn twists on general surfaces","state":"partial"},{"id":"Layer 2","remaining":"the three-dimensional annulus theorem and local flatness of PL embeddings beyond curves and graphs","state":"partial"},{"id":"Layer 3","remaining":"the compact-open comparison, the restriction fibration for embeddings, Smale's theorem for the square, Diff(S^2) = O(3)","state":"partial"},{"id":"Layer 4","remaining":"Reidemeister's theorem, the converse Markov theorem, and the HOMFLY and Conway polynomials on diagrams","state":"partial"},{"id":"Layer 5","remaining":"filling uniqueness for arbitrary gluings, smooth framed-sphere surgery, Lickorish-Wallace, Mathieu's theorem and the cyclic surgery theorem","state":"partial"},{"id":"Layer 6","remaining":"assembling the concordance group, slice implies concordant to the unknot, and the link-cobordism signature inequality","state":"partial"},{"id":"Layer 7","remaining":"a proof of Mostow rigidity, and the hyperbolic metric and volume of the Weeks manifold","state":"partial"},{"id":"Layer 8","remaining":"Dehn's lemma, the loop and sphere theorems, and proofs of the Kneser-Milnor prime decomposition","state":"partial"},{"id":"Layer 9","remaining":"existence of a Heegaard splitting for every closed orientable 3-manifold","state":"partial"},{"id":"Layer 10","remaining":"Reeb stability, Lickorish's existence of foliations, and the Novikov-Rosenberg theorem","state":"partial"},{"id":"Layer 11","remaining":"Cairns-Whitehead, Whitehead's converse, the Rado and Moise theorems, and Zeeman implies Poincare","state":"partial"}],"readme_sha":"c48d555eae5ada7d1bda20c158668611a90b0d3ecd358b8f5dc1dda4833f9c81","roadmap":"GeometricTopology","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: GeometricTopology

This file documents the status of the GeometricTopology roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, and every layer has some proved results. The done results include the generalized Schoenflies theorem, Alexander's theorem, the smooth collar theorem, gluing along the whole boundary, Diff(S¹) ≃ O(2), a Markov-invariant HOMFLY polynomial of braid closures, and Dehn fillings with the unknot's surgeries. Still open: collar uniqueness, smooth handles, Reidemeister's theorem, the concordance group, Dehn's lemma, Mostow rigidity and Cairns–Whitehead.

### Named results

- **The generalized Schoenflies theorem**: in every dimension, a homeomorphism of the ambient sphere carries a locally flat codimension-one sphere onto the equator, and its two complementary domains onto the two hemispheres ([`IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/LocallyFlat.html#TauCeti.IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion)).
- **Alexander's theorem**: every locally flat 2-sphere in S³ bounds a ball on each side ([`isSphereBoundsBall_sphere`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/SphereBoundsBall.html#TauCeti.isSphereBoundsBall_sphere)).
- **The smooth collar theorem**: a Hausdorff, σ-compact smooth manifold modelled on the half-space has a smooth collar of its whole boundary ([`nonempty_smoothCollar`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Existence.html#TauCeti.nonempty_smoothCollar)).
- **Diff(S¹) ≃ O(2)**: the inclusion of the orthogonal group into the circle's diffeomorphism group is a homotopy equivalence ([`orthogonalToDiffCircleHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/Circle.html#TauCeti.orthogonalToDiffCircleHomotopyEquiv)).
- **The HOMFLY polynomial of braid closures**: Markov-equivalent braids have the same HOMFLY polynomial ([`MarkovEquiv.homfly_eq`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Homfly/Existence.html#TauCeti.MarkovEquiv.homfly_eq)).

### Notable definitions and infrastructure

- **Gluing along the boundary**: two collared manifolds glued by a diffeomorphism of their boundaries [form a boundaryless manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Basic.html#TauCeti.BoundaryPushout.isManifold) with a unique compatible smooth structure, into which both pieces embed smoothly.
- **Dehn fillings**: a [Dehn filling](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Filling.html#TauCeti.DehnFilling) is a knot exterior and a solid torus embedded in the filled space and glued along a torus with a given slope. Maps out of it glue uniquely. The trivial filling recovers the ambient space, and [0-surgery on the unknot is S¹ × S²](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Unknot.html#TauCeti.unknotZeroDehnFilling).
- **Diagrams of polygonal knots**: polygonal knots have regular projections in [a dense set of directions](https://taucetiproject.org/docs/TauCeti/Geometry/Polygon/RegularProjection.html#Polygon.dense_setOf_isRegularProjection), with transverse crossings and [a Gauss code](https://taucetiproject.org/docs/TauCeti/KnotTheory/GaussCode/Polygon/Basic.html#Polygon.gaussCode) that one Δ-move configuration preserves. This is the polygonal half of Reidemeister's theorem.

### Roadmap coverage

All eleven layers are partial.
- **Layer 1** has collars, gluing along the whole boundary, connected sum, tubular neighbourhoods and the annulus twist number. It lacks uniqueness of collars, collar-independence of gluing, face gluing, smooth handles, Mod(annulus) = ℤ, and Dehn twists on other surfaces.
- **Layer 2** has Schoenflies, the annulus theorem up to dimension two, and local flatness of PL curves and graphs. It lacks the three-dimensional annulus theorem.
- **Layer 3** has Diff(S¹) ≃ O(2), the degree homomorphism with kernel Diff⁺(M), Smale's theorem for the interval, Cerf ⟹ Γ₄ = 0, and disc theorems. On compact manifolds, the strong and weak Whitney topologies on maps [agree](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiffMap/Chart/Strong.html#ContMDiffMap.manifoldStrongWhitneyTopology_eq_manifoldWeakWhitneyTopology). The layer lacks the compact-open comparison, the restriction fibration, Smale's theorem for the square, and Diff(S²) ≃ O(3).
- **Layer 4** has braid and diagram invariants, the Jones polynomial on diagrams, HOMFLY on braids, reduced Alexander modules, the identity [det(sV − s⁻¹Vᵀ) = Δ_V(s²)](https://taucetiproject.org/docs/TauCeti/KnotTheory/SeifertMatrix/Conway.html#Matrix.seifertConwayDeterminant_eq_map_alexander), the forward Markov theorem and polygonal diagrams. It lacks Reidemeister's theorem.
- **Layer 5** has Dehn fillings, the unknot's fillings (S³, S¹ × S², lens spaces), framed-sphere surgery as a topological pushout, and Property P assuming the Kronheimer–Mrowka theorem. It lacks Lickorish–Wallace.
- **Layer 6** has connected sum up to concordance with inverses, "concordant to the unknot ⟹ slice", and cobordism distance. The concordance group is not assembled.
- **Layer 7** has volume independence, assuming Mostow rigidity.
- **Layers 8 and 9** have the model geometries, Alexander's theorem, Seifert-fibred model solid tori, and splittings of particular manifolds.
- **Layer 10** has foliation charts, leaves, and Thom and Euler classes, but not Reeb stability.
- **Layer 11** has collapses, the dunce hat, combinatorial manifolds as PL manifolds, and the secant-approximation inputs to triangulation. It lacks Cairns–Whitehead.

## The frontier

- **Collar uniqueness and handle attachment**: show that two smooth collars agree up to a diffeotopy fixing the boundary, so that gluing does not depend on the collars. Smooth handles then need face gluing and corner straightening.
- **Reidemeister's theorem**: one Δ-move configuration is handled. The remaining cases change the Gauss code by genuine Reidemeister moves; after them come links and the converse.
- **The concordance group**: the operations are in place up to concordance. Still needed are "slice ⟹ concordant to the unknot" and assembling the group with its map to the topological concordance group.
- **The Cairns–Whitehead theorem**: secant approximations of star immersions are embeddings on fine subdivisions, but no theorem yet triangulates every smooth manifold.
- **Smale's theorem for the square and Diff(S²) ≃ O(3)**: the interval case exists, but the two-dimensional contraction does not.
