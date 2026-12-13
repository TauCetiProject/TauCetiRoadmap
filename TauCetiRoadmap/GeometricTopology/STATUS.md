<!--tauceti-status:v1 {"roadmap":"GeometricTopology","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniqueness of collars, collar-independence of gluing, face gluing, smooth handle attachment, Mod(annulus) = Z, Dehn twists on general surfaces","state":"partial"},{"id":"Layer 2","remaining":"the three-dimensional annulus theorem and local flatness of PL embeddings beyond curves and graphs","state":"partial"},{"id":"Layer 3","remaining":"Whitney-topology comparison, the restriction fibration for embeddings, Smale's theorem for the square, Diff(S^2) = O(3)","state":"partial"},{"id":"Layer 4","remaining":"Reidemeister's theorem, the converse Markov theorem, and the HOMFLY polynomial on diagrams","state":"partial"},{"id":"Layer 5","remaining":"smooth framed-sphere surgery, Lickorish-Wallace, Mathieu's theorem and the cyclic surgery theorem","state":"partial"},{"id":"Layer 6","remaining":"assembling the concordance group, slice implies concordant to the unknot, and the link-cobordism signature inequality","state":"partial"},{"id":"Layer 7","remaining":"a proof of Mostow rigidity, and the hyperbolic metric and volume of the Weeks manifold","state":"partial"},{"id":"Layer 8","remaining":"Dehn's lemma, the loop and sphere theorems, and proofs of the Kneser-Milnor prime decomposition","state":"partial"},{"id":"Layer 9","remaining":"existence of a Heegaard splitting for every closed orientable 3-manifold","state":"partial"},{"id":"Layer 10","remaining":"Reeb stability, Lickorish's existence of foliations, and the Novikov-Rosenberg theorem","state":"partial"},{"id":"Layer 11","remaining":"Cairns-Whitehead, Whitehead's converse, the Rado and Moise theorems, and Zeeman implies Poincare","state":"partial"}],"readme_sha":"c48d555eae5ada7d1bda20c158668611a90b0d3ecd358b8f5dc1dda4833f9c81","roadmap":"GeometricTopology","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: GeometricTopology

This file documents the status of the GeometricTopology roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, and every layer has some proved results. Done so far: the generalized Schoenflies theorem, Alexander's theorem, the smooth collar theorem, gluing along the whole boundary, Diff(S¹) ≃ O(2), the degree homomorphism of Diff(M), and a Markov-invariant HOMFLY polynomial of braid closures. Still open: collar uniqueness, smooth handles, Reidemeister's theorem, the concordance group, Dehn's lemma, Mostow rigidity, and Cairns–Whitehead.

### Named results

- **The generalized Schoenflies theorem**: in every dimension, a homeomorphism of the ambient sphere carries a locally flat codimension-one sphere onto the equator, and its two complementary domains onto the two hemispheres ([`IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/LocallyFlat.html#TauCeti.IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion)).
- **Alexander's theorem**: every locally flat 2-sphere in S³ bounds a ball on each side ([`isSphereBoundsBall_sphere`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/SphereBoundsBall.html#TauCeti.isSphereBoundsBall_sphere)).
- **The smooth collar theorem**: a Hausdorff, σ-compact smooth manifold modelled on the half-space has a smooth collar of its whole boundary ([`nonempty_smoothCollar`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Existence.html#TauCeti.nonempty_smoothCollar)).
- **Diff(S¹) ≃ O(2)**: the inclusion of the orthogonal group into the circle's diffeomorphism group is a homotopy equivalence ([`orthogonalToDiffCircleHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/Circle.html#TauCeti.orthogonalToDiffCircleHomotopyEquiv)).
- **The HOMFLY polynomial of braid closures**: Markov-equivalent braids have the same HOMFLY polynomial ([`MarkovEquiv.homfly_eq`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Homfly/Existence.html#TauCeti.MarkovEquiv.homfly_eq)). The polynomial is built as the unique interpolation of the Markov-invariant [sl_N Jimbo traces](https://taucetiproject.org/docs/TauCeti/KnotTheory/Jimbo/Normalization.html#TauCeti.MarkovEquiv.jimboTrace_eq), which their specializations [jointly detect](https://taucetiproject.org/docs/TauCeti/KnotTheory/Homfly/Specialization.html#TauCeti.KnotTheory.homflySpecialization_jointly_injective).

### Notable definitions and infrastructure

- **Gluing along the boundary**: two collared manifolds glued by a diffeomorphism of their boundaries [form a boundaryless manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Basic.html#TauCeti.BoundaryPushout.isManifold) with a unique compatible smooth structure. Both pieces [embed smoothly](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Diffeomorph.html#TauCeti.BoundaryPushout.isSmoothEmbedding_inr) into it.
- **Diagrams of polygonal knots**: polygonal knots have regular projections in [a dense set of directions](https://taucetiproject.org/docs/TauCeti/Geometry/Polygon/RegularProjection.html#Polygon.dense_setOf_isRegularProjection), and each such projection has [a Gauss code](https://taucetiproject.org/docs/TauCeti/KnotTheory/GaussCode/Polygon/Basic.html#Polygon.gaussCode). A strand sliding across a Δ-move triangle [keeps that code](https://taucetiproject.org/docs/TauCeti/KnotTheory/GaussCode/Polygon/DeltaMove.html#Polygon.gaussCode_insertVertex_of_crossing). This is the polygonal half of Reidemeister's theorem.
- **Combinatorial manifolds and stellar moves**: combinatorial balls [realise as Euclidean balls](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/CombinatorialManifold/Realization.html#PreAbstractSimplicialComplex.IsCombinatorialBall.nonempty_homeomorph_closedBall). Stellar equivalence [passes to joins](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Subdivision/Stellar/Join.html#PreAbstractSimplicialComplex.StellarEquivalent.join), and joins of standard spheres are combinatorial spheres. This is groundwork for Layer 11's PL results.

### Roadmap coverage

All eleven layers are partial.
- **Layer 1** has collars, gluing along the whole boundary, connected sum, tubular neighbourhoods, PL collar coordinates and the twist number of the annulus. It lacks uniqueness of collars, collar-independence of gluing, face gluing, smooth handles, Mod(annulus) = ℤ, and Dehn twists on other surfaces.
- **Layer 2** has Schoenflies, the annulus theorem up to dimension two, and local flatness of PL curves and graphs. It lacks the three-dimensional annulus theorem.
- **Layer 3** has Diff(S¹) ≃ O(2), the degree homomorphism with kernel Diff⁺(M), Smale's theorem for the interval, Cerf ⟹ Γ₄ = 0, and a relative disc theorem. It lacks the Whitney-topology comparison, the restriction fibration, Smale's theorem for the square, and Diff(S²) ≃ O(3).
- **Layer 4** has braid and diagram invariants, the Jones polynomial on diagrams, HOMFLY on braids, reduced Alexander modules, the forward Markov theorem and polygonal diagrams. It lacks Reidemeister's theorem.
- **Layer 5** has framed-sphere surgery as a topological pushout, Dehn fillings, and Property P under the Kronheimer–Mrowka hypothesis. It lacks Lickorish–Wallace.
- **Layer 6** has connected sum of knots up to concordance with inverses, the direction "concordant to the unknot ⟹ slice", and cobordism distance. The concordance group itself is not assembled.
- **Layer 7** has volume independence, assuming Mostow rigidity.
- **Layers 8 and 9** have the model geometries, Alexander's theorem, Seifert-fibred model solid tori, and splittings of particular manifolds.
- **Layer 10** has foliation charts, leaves, and Thom and Euler classes, but not Reeb stability.
- **Layer 11** has collapses and contractibility, the dunce hat, Bing's house, and the triangulation machinery. It lacks Cairns–Whitehead.

## The frontier

- **Collar uniqueness and handle attachment**: show that two smooth collars agree up to a diffeotopy fixing the boundary, so that `M ∪_f N` does not depend on the collars. Smooth handles then need face gluing and corner straightening.
- **Reidemeister's theorem**: one Δ-move configuration is handled. What remains is the cases that change the Gauss code by genuine Reidemeister moves, the extension to links, and the converse. HOMFLY on diagrams would follow from it together with the converse Markov theorem.
- **The concordance group**: the congruence, associativity, commutativity, unit and inverses up to concordance are in place. Still needed are "slice ⟹ concordant to the unknot" and assembling the group with its map to the topological concordance group.
- **The Cairns–Whitehead theorem**: triangulate every smooth manifold, starting from the rectilinear case and the secant-approximation lemmas.
- **Smale's theorem for the square and Diff(S²) ≃ O(3)**: the interval case exists; the two-dimensional contraction does not.
