<!--tauceti-status:v1 {"roadmap":"GeometricTopology","to_sha":"263327ec8a2b25d6e31c5ee570a0c0699ec05e3e","ts":"2026-12-01T22:14:25Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniqueness of collars, gluing along the boundary, handle attachment, Mod(annulus) as Z, Dehn twists on general surfaces and embeddings of all compact surfaces in R^4","state":"partial"},{"id":"Layer 2","remaining":"the three-dimensional annulus theorem and local flatness of higher-dimensional PL embeddings","state":"partial"},{"id":"Layer 3","remaining":"Diff(S^2) as O(3), Smale's theorem for the square, the restriction fibration, and the orientation-preserving subgroup with its degree","state":"partial"},{"id":"Layer 4","remaining":"Reidemeister's theorem, the converse Markov theorem, polygonal knots to diagrams and HOMFLY transport","state":"partial"},{"id":"Layer 5","remaining":"Lickorish-Wallace, Mathieu's theorem and the cyclic surgery theorem","state":"partial"},{"id":"Layer 6","remaining":"the concordance group, cobordism category, signatures of geometric knots and the tau import","state":"partial"},{"id":"Layer 7","remaining":"proved metric-independence of hyperbolic volume and a concrete Weeks manifold with its minimal-volume statement","state":"partial"},{"id":"Layer 8","remaining":"Dehn's lemma, the loop and sphere theorems, and proofs of the Kneser-Milnor prime decomposition","state":"partial"},{"id":"Layer 9","remaining":"existence of a Heegaard splitting for every closed orientable 3-manifold","state":"partial"},{"id":"Layer 10","remaining":"existence of Thom classes for nontrivial oriented plane bundles","state":"partial"},{"id":"Layer 11","remaining":"Cairns-Whitehead, Whitehead's converse, the Rado and Moise theorems, and Zeeman implies Poincare","state":"partial"}],"readme_sha":"1f9599ee41d13f588e27585aed55e740d0047387fa12d96da569fe0edcf15777","roadmap":"GeometricTopology","to_sha":"263327ec8a2b25d6e31c5ee570a0c0699ec05e3e"}-->
# Status: GeometricTopology

This file documents the status of the GeometricTopology roadmap up until `263327e` (2026-12-01T22:14:25Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. The rewritten Layer 3 now asks for Diff(S²) ≃ O(3), Smale's theorem on the square and the restriction fibration, so it is no longer counted as done. The generalized Schoenflies theorem, Alexander's theorem, the smooth collar theorem and Diff(S¹) ≃ O(2) are proved. Gluing along the boundary, the concordance group, Reidemeister's theorem, Dehn's lemma and smooth triangulations of every manifold have not begun.

### Named results

- **The generalized Schoenflies theorem**: in every dimension, a locally flat codimension-one sphere is carried by a homeomorphism of the ambient sphere onto the equator, with the closures of its two complementary domains going to the closed hemispheres ([`IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/LocallyFlat.html#TauCeti.IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion)).
- **Alexander's theorem**: every locally flat 2-sphere in S³ bounds a ball on each side, so S³ is irreducible ([`isSphereBoundsBall_sphere`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/SphereBoundsBall.html#TauCeti.isSphereBoundsBall_sphere)).
- **The smooth collar theorem**: a Hausdorff, σ-compact smooth manifold modelled on the half-space has a smooth collar of its whole boundary, obtained by flowing the boundary inward ([`nonempty_smoothCollar`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Existence.html#TauCeti.nonempty_smoothCollar)).
- **Diff(S¹) ≃ O(2)**: straightening a circle diffeomorphism to an isometry makes the inclusion of the orthogonal group a homotopy equivalence ([`orthogonalToDiffCircleHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/Circle.html#TauCeti.orthogonalToDiffCircleHomotopyEquiv)).
- **The annulus theorem in dimensions one and two**: nested locally flat spheres in the line or the plane cobound an annulus ([`annulusConjecture_of_le_one`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/LocallyFlat/Annulus/LowDimension.html#TauCeti.annulusConjecture_of_le_one)).

### Notable definitions and infrastructure

- **The orthogonal retraction of Diff(Sⁿ)**: reading off the frame of a diffeomorphism at a base point gives [a retraction onto O(n + 1)](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/OrthogonalRetraction.html#TauCeti.diffSphereToOrthogonal). It splits Diff(Sⁿ) as O(n + 1) times a fibre, so that the Smale conjecture [follows from the contractibility of that fibre](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Smale/OrthogonalRetraction.html#TauCeti.smaleConjecture_of_contractibleSpace).
- **Smooth triangulations from rectilinear polyhedra**: a rectilinear complex whose realization is a manifold [gives a smooth triangulation](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/Rectilinear.html#Geometry.SimplicialComplex.isSmoothTriangulation_realizationHomeomorph_trans). Together with the star-immersion approximation lemmas, this is what the Cairns–Whitehead theorem will be assembled from.
- **Combinatorial manifolds**: their realizations, with or without boundary, [are PL manifolds](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/CombinatorialManifold/PL.html#PreAbstractSimplicialComplex.IsCombinatorialManifold.exists_chartedSpace_euclideanHalfSpace_hasGroupoid_PLGroupoid). This lets smooth and PL structures be compared in Layer 11.

### Roadmap coverage

All eleven layers are partial.
- **Layer 1** has collar existence, shrinking and disjoint unions; connected sum, with π₁ the free product; tubular neighbourhoods; ℝP² in ℝ⁴; and the annulus Dehn twist of infinite order. It lacks uniqueness of collars, gluing, handles, Mod(annulus) ≅ ℤ and Dehn twists on other surfaces.
- **Layer 2** has full Schoenflies and the annulus theorem up to dimension two. It lacks the three-dimensional case and local flatness of higher-dimensional PL embeddings.
- **Layer 3** has Diff(S¹) ≃ O(2), Smale's theorem for the interval, Γ₄ = 0 from Cerf's theorem, and the closed reference inclusion.
- **Layer 4** has closed-braid invariants and the braid group's quotients by pure braids and by squares, but no Reidemeister theorem.
- **Layer 8** has model geometries, decomposition statements and Alexander's theorem.
- **Layer 11** has the dunce hat, Bing's house and rectilinear smooth triangulations.

Layers 5, 6, 7, 9 and 10 stand as before: no Lickorish–Wallace, no concordance group, no metric-independence of hyperbolic volume, no Heegaard splittings of every 3-manifold, no Thom classes of nontrivial plane bundles.

## The frontier

- **Uniqueness of collars and gluing**: prove that two collars agree up to a diffeotopy fixing ∂M, then build M ∪_f N and handle attachment. Mod(D²) = 1 and the Morse theory of §1.3.1 need these too.
- **Smale's theorem for the square and Diff(S²) ≃ O(3)**: the interval case and the fibre reduction are in place. The two-dimensional contraction, smooth in the parameter, is not.
- **The Cairns–Whitehead theorem**: assemble a smooth triangulation of every smooth manifold from the rectilinear case and the approximation lemmas.
- **Reidemeister's theorem**: connect polygonal knots to diagrams; Gauss codes, Δ-moves and braid words as a group are in place.
- **Dehn's lemma and the prime decomposition**: Layer 8.1 still needs Dehn's lemma and the loop and sphere theorems. The three-dimensional annulus theorem waits on Moise's theorem.
