<!--tauceti-status:v1 {"roadmap":"GeometricTopology","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniqueness of collars, collar-independence of gluing, face gluing, smooth handle attachment, Mod(annulus) = Z, Dehn twists on general surfaces","state":"partial"},{"id":"Layer 2","remaining":"the three-dimensional annulus theorem and local flatness of PL embeddings beyond curves and graphs","state":"partial"},{"id":"Layer 3","remaining":"the compact-open comparison, the restriction fibration for embeddings, Smale's theorem for the square, Diff(S^2) = O(3)","state":"partial"},{"id":"Layer 4","remaining":"Reidemeister's theorem, the converse Markov theorem, and the HOMFLY and Conway polynomials on diagrams","state":"partial"},{"id":"Layer 5","remaining":"filling uniqueness for arbitrary gluings, smooth framed-sphere surgery, Lickorish-Wallace, Mathieu's theorem and the cyclic surgery theorem","state":"partial"},{"id":"Layer 6","remaining":"assembling the concordance group, slice implies concordant to the unknot, and the link-cobordism signature inequality","state":"partial"},{"id":"Layer 7","remaining":"a proof of Mostow rigidity, and the hyperbolic metric and volume of the Weeks manifold","state":"partial"},{"id":"Layer 8","remaining":"Dehn's lemma, the loop and sphere theorems, and proofs of the Kneser-Milnor prime decomposition","state":"partial"},{"id":"Layer 9","remaining":"existence of a Heegaard splitting for every closed orientable 3-manifold","state":"partial"},{"id":"Layer 10","remaining":"Reeb stability, Lickorish's existence of foliations, and the Novikov-Rosenberg theorem","state":"partial"},{"id":"Layer 11","remaining":"Cairns-Whitehead, Whitehead's converse, the Rado and Moise theorems, and Zeeman implies Poincare","state":"partial"}],"readme_sha":"c48d555eae5ada7d1bda20c158668611a90b0d3ecd358b8f5dc1dda4833f9c81","roadmap":"GeometricTopology","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: GeometricTopology

This file documents the status of the GeometricTopology roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, but every layer has some proved results. The completed results include the generalized Schoenflies theorem, Alexander's theorem, the smooth collar theorem, gluing along the whole boundary, Diff(S¹) ≃ O(2), a HOMFLY polynomial of braid closures that is invariant under Markov moves, and Dehn fillings with the unknot's surgeries. Still open: uniqueness of collars, smooth handles, Reidemeister's theorem, the concordance group, Dehn's lemma, a proof of Mostow rigidity, and Cairns–Whitehead.

### Named results

- **The generalized Schoenflies theorem**: in every dimension, a homeomorphism of the ambient sphere carries a locally flat codimension-one sphere onto the equator, and its two complementary domains onto the two hemispheres ([`IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/LocallyFlat.html#TauCeti.IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion)).
- **Alexander's theorem**: every locally flat 2-sphere in S³ bounds a ball on each side ([`isSphereBoundsBall_sphere`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/SphereBoundsBall.html#TauCeti.isSphereBoundsBall_sphere)).
- **The smooth collar theorem**: a Hausdorff, σ-compact smooth manifold modelled on the half-space has a smooth collar of its whole boundary ([`nonempty_smoothCollar`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Existence.html#TauCeti.nonempty_smoothCollar)).
- **Diff(S¹) ≃ O(2)**: including the orthogonal group into the circle's diffeomorphism group is a homotopy equivalence ([`orthogonalToDiffCircleHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/Circle.html#TauCeti.orthogonalToDiffCircleHomotopyEquiv)).
- **The HOMFLY polynomial of braid closures**: Markov-equivalent braids have the same HOMFLY polynomial ([`MarkovEquiv.homfly_eq`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Homfly/Existence.html#TauCeti.MarkovEquiv.homfly_eq)).

### Notable definitions and infrastructure

- **Gluing along the boundary**: gluing two collared manifolds by a diffeomorphism of their boundaries [gives a boundaryless manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Basic.html#TauCeti.BoundaryPushout.isManifold). It has a unique compatible smooth structure, and both pieces embed in it smoothly.
- **Closed normal disc bundles**: for a compact submanifold of a Riemannian manifold, the normal exponential map [embeds the closed normal discs](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/TubularNeighborhood/Riemannian/DiscSphere.html#TauCeti.SmoothEmbedding.exists_isClosedEmbedding_normalExp_disc) of some positive radius as a closed subset inside any given neighbourhood. These are the disc and sphere bundles that surgery needs.
- **Dehn fillings**: a [Dehn filling](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Filling.html#TauCeti.DehnFilling) is a knot exterior and a solid torus, both embedded in the filled space and glued along a torus with a given slope. Maps out of it glue uniquely, and [0-surgery on the unknot is S¹ × S²](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Unknot.html#TauCeti.unknotZeroDehnFilling).

### Roadmap coverage

All eleven layers are partial.
- **Layer 1** has collars, gluing along the whole boundary, connected sum, tubular neighbourhoods with their closed disc bundles, and the annulus twist number. It lacks uniqueness of collars, collar-independence of gluing, face gluing, smooth handles, Mod(annulus) = ℤ, and Dehn twists on other surfaces.
- **Layer 2** has Schoenflies, the annulus theorem up to dimension two, and local flatness of PL curves and graphs. It lacks the three-dimensional annulus theorem.
- **Layer 3** has Diff(S¹) ≃ O(2), Smale's theorem for the interval, and Cerf ⟹ Γ₄ = 0. It lacks the compact-open comparison, the restriction fibration, Smale's theorem for the square, and Diff(S²) ≃ O(3).
- **Layer 4** has braid and diagram invariants, the Jones polynomial on diagrams, HOMFLY on braids, reduced Alexander modules, the forward Markov theorem and polygonal diagrams. It lacks Reidemeister's theorem, the converse Markov theorem, and HOMFLY and Conway polynomials defined on diagrams.
- **Layer 5** has Dehn fillings, the unknot's fillings, a Weeks manifold built by surgery on the Whitehead link, and Property P assuming the Kronheimer–Mrowka theorem. It lacks Lickorish–Wallace.
- **Layer 6** has connected sum up to concordance with inverses, and a proof that a knot concordant to the unknot is slice. The concordance group itself is not assembled.
- **Layer 7** has volume independence, but only assuming Mostow rigidity. The Weeks manifold's hyperbolic metric and its volume enter only as the hypothesis of the Gabai–Meyerhoff–Milley theorem.
- **Layers 8 and 9** have the model geometries, Seifert-fibred model solid tori, and Heegaard splittings of particular manifolds.
- **Layer 10** has foliation charts and leaves, but not Reeb stability.
- **Layer 11** has collapses, the dunce hat, and combinatorial manifolds as PL manifolds. Simplices realize to balls, and vertex stars give ball and half-ball charts. It lacks Cairns–Whitehead.

## The frontier

- **Collar uniqueness and handle attachment**: show that any two smooth collars agree up to a diffeotopy fixing the boundary, so that gluing does not depend on the choice of collars. Smooth handles also need face gluing.
- **Reidemeister's theorem**: one Δ-move configuration is handled. The remaining cases change the Gauss code by genuine Reidemeister moves.
- **The concordance group**: the operations exist up to concordance. Two steps remain: proving that a slice knot is concordant to the unknot, and assembling the group.
- **The Cairns–Whitehead theorem**: secant approximations and vertex-star charts are in place, but no theorem yet triangulates a smooth manifold.
- **Smale's theorem for the square and Diff(S²) ≃ O(3)**: the interval case is proved, but the two-dimensional contraction is not.
