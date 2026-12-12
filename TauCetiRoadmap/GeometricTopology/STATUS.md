<!--tauceti-status:v1 {"roadmap":"GeometricTopology","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306","ts":"2026-12-12T13:41:50Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniqueness of collars, collar-independence of gluing, face gluing, smooth handle attachment, Mod(annulus) = Z, Dehn twists on general surfaces","state":"partial"},{"id":"Layer 2","remaining":"the three-dimensional annulus theorem and local flatness of PL embeddings beyond curves","state":"partial"},{"id":"Layer 3","remaining":"Whitney-topology comparison, the restriction fibration for embeddings, Smale's theorem for the square, Diff(S^2) = O(3)","state":"partial"},{"id":"Layer 4","remaining":"Reidemeister's theorem, the converse Markov theorem, and the HOMFLY polynomial on diagrams","state":"partial"},{"id":"Layer 5","remaining":"smooth framed-sphere surgery, Lickorish-Wallace, Mathieu's theorem and the cyclic surgery theorem","state":"partial"},{"id":"Layer 6","remaining":"assembling the concordance group, slice implies concordant to the unknot, and the link-cobordism signature inequality","state":"partial"},{"id":"Layer 7","remaining":"a proof of Mostow rigidity, and the hyperbolic metric and volume of the Weeks manifold","state":"partial"},{"id":"Layer 8","remaining":"Dehn's lemma, the loop and sphere theorems, and proofs of the Kneser-Milnor prime decomposition","state":"partial"},{"id":"Layer 9","remaining":"existence of a Heegaard splitting for every closed orientable 3-manifold","state":"partial"},{"id":"Layer 10","remaining":"Reeb stability, Lickorish's existence of foliations, and the Novikov-Rosenberg theorem","state":"partial"},{"id":"Layer 11","remaining":"Cairns-Whitehead, Whitehead's converse, the Rado and Moise theorems, and Zeeman implies Poincare","state":"partial"}],"readme_sha":"42867f45d2baa548c73b99943d4bf2c3152a75241411d12351cd89722fb722fa","roadmap":"GeometricTopology","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306"}-->
# Status: GeometricTopology

This file documents the status of the GeometricTopology roadmap up until `8453fb1` (2026-12-12T13:41:50Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, but all eleven are partly done. Proved so far: the generalized Schoenflies theorem, Alexander's theorem, the smooth collar theorem, gluing along the whole boundary, Diff(S¹) ≃ O(2), and now the degree homomorphism of Diff(M). Still open: uniqueness of collars, smooth handles, Reidemeister's theorem, the concordance group, Dehn's lemma, a proof of Mostow rigidity, and Cairns–Whitehead.

### Named results

- **The generalized Schoenflies theorem**: in every dimension, a homeomorphism of the ambient sphere carries a locally flat codimension-one sphere onto the equator and its two complementary domains onto the hemispheres ([`IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/LocallyFlat.html#TauCeti.IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion)).
- **Alexander's theorem**: every locally flat 2-sphere in S³ bounds a ball on each side ([`isSphereBoundsBall_sphere`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/SphereBoundsBall.html#TauCeti.isSphereBoundsBall_sphere)).
- **The smooth collar theorem**: a Hausdorff, σ-compact smooth manifold modelled on the half-space has a smooth collar of its whole boundary ([`nonempty_smoothCollar`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Existence.html#TauCeti.nonempty_smoothCollar)).
- **Diff(S¹) ≃ O(2)**: the inclusion of the orthogonal group into the circle's diffeomorphism group is a homotopy equivalence ([`orthogonalToDiffCircleHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/Circle.html#TauCeti.orthogonalToDiffCircleHomotopyEquiv)).
- **The degree homomorphism**: on a preconnected oriented manifold, the degree of a diffeomorphism is a homomorphism to ±1 whose kernel is Diff⁺(M) ([`Diffeomorph.ker_degreeHom`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/OrientationPreserving.html#Diffeomorph.ker_degreeHom)). On compact M, Diff⁺(M) is [open and closed](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/OrientationPreserving.html#Diffeomorph.isClopen_orientationPreservingSubgroup).

### Notable definitions and infrastructure

- **Gluing along the boundary**: two collared manifolds glued by a diffeomorphism of their boundaries [form a boundaryless manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Basic.html#TauCeti.BoundaryPushout.isManifold) with a unique compatible smooth structure, and both pieces [embed smoothly](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Diffeomorph.html#TauCeti.BoundaryPushout.isSmoothEmbedding_inr) into it. This is the base for handles and smooth surgery.
- **Diagrams of polygonal knots**: polygonal knots have regular projections in [a dense set of directions](https://taucetiproject.org/docs/TauCeti/Geometry/Polygon/RegularProjection.html#Polygon.dense_setOf_isRegularProjection), each with [a Gauss code](https://taucetiproject.org/docs/TauCeti/KnotTheory/GaussCode/Polygon/Basic.html#Polygon.gaussCode). A strand sliding across a Δ-move triangle [keeps that code](https://taucetiproject.org/docs/TauCeti/KnotTheory/GaussCode/Polygon/DeltaMove.html#Polygon.gaussCode_insertVertex_of_crossing). This is the polygonal half of Reidemeister's theorem.
- **The machinery for smooth triangulations**: rectilinear complexes [give smooth triangulations](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/Rectilinear.html#Geometry.SimplicialComplex.isSmoothTriangulation_realizationHomeomorph_trans), and Munkres's theorem that [the differential is injective on stars](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/Differential.html#TauCeti.IsSmoothTriangulation.eq_of_hasDerivWithinAt_extChartAt) is proved. Combinatorial balls [realise as Euclidean balls](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/CombinatorialManifold/Realization.html#PreAbstractSimplicialComplex.IsCombinatorialBall.nonempty_homeomorph_closedBall). These feed Cairns–Whitehead.

### Roadmap coverage

All eleven layers are partial.
- **Layer 1** has collars, full-boundary gluing, connected sum, tubular neighbourhoods, PL collar coordinates and the annulus twist number. It lacks uniqueness of collars, collar-independence of gluing, face gluing, smooth handles, Mod(annulus) = ℤ, and Dehn twists on other surfaces.
- **Layer 2** has Schoenflies, the annulus theorem up to dimension two and local flatness of PL curves, but not the three-dimensional annulus theorem.
- **Layer 3** has Diff(S¹) ≃ O(2), the degree homomorphism with Diff⁺(M), Smale's theorem for the interval, Cerf ⟹ Γ₄ = 0, and a relative disc theorem for arbitrary centres. It lacks the Whitney-topology comparison, the restriction fibration, Smale's theorem for the square, and Diff(S²) ≃ O(3).
- **Layer 4** has braid and diagram invariants, HOMFLY on braids, the forward Markov theorem and polygonal diagrams, but not Reidemeister's theorem.
- **Layer 5** has framed-sphere surgery as a topological pushout and Dehn fillings, but not Lickorish–Wallace.
- **Layer 6** has connected sum of knots as associative, commutative and unital up to concordance, [K # (−K̄) smoothly slice](https://taucetiproject.org/docs/TauCeti/KnotTheory/Slice/ConnectedSum.html#TauCeti.SmoothCircleEmbedding.isSmoothlySlice_connectedSum_reverseMirror), knot cobordisms that compose, and the cobordism distance. The concordance group itself is not assembled.
- **Layer 7** has volume independence, assuming Mostow rigidity.
- **Layers 8 and 9** have model geometries, Alexander's theorem, and splittings of particular manifolds.
- **Layer 10** has Thom and Euler classes of foliations, but not Reeb stability.
- **Layer 11** has collapses as strong deformation retractions, so collapsible complexes are contractible, plus the dunce hat, Bing's house and the triangulation machinery. It lacks Cairns–Whitehead.

## The frontier

- **Collar uniqueness and handle attachment**: show that two smooth collars agree up to a diffeotopy fixing the boundary, so that `M ∪_f N` is independent of the collars. Smooth handles then need face gluing and corner straightening.
- **The concordance group**: the ingredients are in place: the congruence, associativity, commutativity, unit and inverses up to concordance. Still needed are the converse of the slice criterion, and assembling the group with its map to the topological concordance group.
- **Reidemeister's theorem**: one Δ-move configuration is handled. What remains is the cases that change the Gauss code by genuine Reidemeister moves, the extension to links, and the converse. The converse Markov theorem and HOMFLY on diagrams follow.
- **The Cairns–Whitehead theorem**: triangulate every smooth manifold from the rectilinear case and the approximation lemmas.
- **Smale's theorem for the square and Diff(S²) ≃ O(3)**: the interval case and the degree homomorphism exist. The two-dimensional contraction does not.
