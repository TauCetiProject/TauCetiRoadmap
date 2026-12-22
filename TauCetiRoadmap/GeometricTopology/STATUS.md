<!--tauceti-status:v1 {"roadmap":"GeometricTopology","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f","ts":"2026-12-21T12:28:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniqueness of collars, face gluing, smooth handle attachment, Mod(annulus) = Z up to isotopy, Dehn twists on general surfaces","state":"partial"},{"id":"Layer 2","remaining":"the three-dimensional annulus theorem and local flatness of PL embeddings beyond curves and graphs","state":"partial"},{"id":"Layer 3","remaining":"the compact-open comparison, the restriction fibration for embeddings, Smale's theorem for the square, Diff(S^2) = O(3)","state":"partial"},{"id":"Layer 4","remaining":"Reidemeister's theorem, the converse Markov theorem, and the HOMFLY and Conway polynomials on diagrams","state":"partial"},{"id":"Layer 5","remaining":"smooth framed-sphere surgery, filling uniqueness for arbitrary gluings, Lickorish-Wallace, Mathieu's theorem and the cyclic surgery theorem","state":"partial"},{"id":"Layer 6","remaining":"assembling the concordance group, slice implies concordant to the unknot, and the link-cobordism signature inequality","state":"partial"},{"id":"Layer 7","remaining":"a proof of Mostow rigidity, and the hyperbolic metric and volume of the Weeks manifold","state":"partial"},{"id":"Layer 8","remaining":"Dehn's lemma, the loop and sphere theorems, and proofs of the Kneser-Milnor prime decomposition","state":"partial"},{"id":"Layer 9","remaining":"existence of splittings, orientation reversal of the gluing map and its dependence only on the mapping class, stabilization","state":"partial"},{"id":"Layer 10","remaining":"Reeb stability, Lickorish's existence of foliations, and the Novikov-Rosenberg theorem","state":"partial"},{"id":"Layer 11","remaining":"the Cairns-Whitehead induction and uniqueness, Whitehead's converse, the Rado and Moise theorems, and Zeeman implies Poincare","state":"partial"}],"readme_sha":"f2412224d7cbe7da53431d3dd96943f241126416e71ac82f55b57b4b9699faa6","roadmap":"GeometricTopology","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f"}-->
# Status: GeometricTopology

This file documents the status of the GeometricTopology roadmap up until `59c6e45` (2026-12-21T12:28:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All eleven layers have proved results, and none is complete. The strongest results are in locally flat embeddings (Schoenflies, Alexander's theorem, Brown's bicollaring theorem), smooth collars and gluing, Diff(S¹) ≃ O(2), and invariants of braid closures. Still open: uniqueness of collars, Reidemeister's theorem, the concordance group, Dehn's lemma, Mostow rigidity, and the Cairns–Whitehead theorem.

### Named results

- **The generalized Schoenflies theorem**: in every dimension, a homeomorphism of the ambient sphere carries a locally flat codimension-one sphere onto the equator, and its two complementary domains onto the two hemispheres ([`IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/LocallyFlat.html#TauCeti.IsLocallyFlat.exists_homeomorph_sphere_eq_equatorInclusion)).
- **Alexander's theorem**: every locally flat 2-sphere in S³ bounds a ball on each side ([`isSphereBoundsBall_sphere`](https://taucetiproject.org/docs/TauCeti/Topology/Schoenflies/SphereBoundsBall.html#TauCeti.isSphereBoundsBall_sphere)).
- **Brown's bicollaring theorem**: a locally flat embedding of a compact, connected, locally connected space, with one-dimensional complementary model, whose image separates a connected Hausdorff space is bicollared ([`IsLocallyFlat.exists_isBicollar_of_not_isPreconnected_compl_range`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/LocallyFlat/Separation.html#TauCeti.IsLocallyFlat.exists_isBicollar_of_not_isPreconnected_compl_range)).
- **Diff(S¹) ≃ O(2)**: the inclusion of the orthogonal group into the diffeomorphism group of the circle is a homotopy equivalence ([`orthogonalToDiffCircleHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/Circle.html#TauCeti.orthogonalToDiffCircleHomotopyEquiv)).
- **The HOMFLY polynomial of braid closures**: Markov-equivalent braids have the same HOMFLY polynomial ([`MarkovEquiv.homfly_eq`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Homfly/Existence.html#TauCeti.MarkovEquiv.homfly_eq)).

### Notable definitions and infrastructure

- **Collars and gluing along the boundary**: a σ-compact smooth manifold with boundary has [a smooth collar](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/Existence.html#TauCeti.nonempty_smoothCollar). Gluing two collared manifolds by a diffeomorphism of their boundaries [gives a boundaryless manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/Boundary/Basic.html#TauCeti.BoundaryPushout.isManifold). This is the substrate for connected sum, handles and surgery.
- **Dehn fillings and surgery**: a [Dehn filling](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Filling.html#TauCeti.DehnFilling) glues a knot exterior and a solid torus along a slope. In every dimension, [surgery on the standard framed k-sphere](https://taucetiproject.org/docs/TauCeti/Topology/Surgery/StandardSphere.html#TauCeti.standardSphereSurgery) in Sⁿ gives S^(k+1) × S^(q−1).
- **Heegaard splittings as gluings**: a boundaryless 3-manifold with a splitting is [two standard handlebodies glued](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/Gluing.html#TauCeti.HeegaardSplitting.exists_transHomeomorph_ofHandlebodyGluing_eq) along a homeomorphism of their boundary surface. This lets a splitting be studied through its gluing map.

### Roadmap coverage

All eleven layers are partial.
- **Layer 1** has collars, a diffeotopy from a collar to its shrinking, gluing along the whole boundary, connected sum and tubular neighbourhoods. Annulus diffeomorphisms are classified by twist number up to homotopy relative to the boundary. It lacks uniqueness of collars, face gluing, smooth handle attachment, Mod(annulus) ≅ ℤ up to isotopy, and Dehn twists on other surfaces.
- **Layer 2** has Schoenflies, Brown's bicollaring theorem, codimension-zero local flatness, the annulus theorem up to dimension two, and local flatness of PL curves and graphs. It lacks the three-dimensional annulus theorem.
- **Layer 3** has Diff(S¹) ≃ O(2), Smale's theorem for the interval, and Cerf ⟹ Γ₄ = 0. It lacks Smale's theorem for the square and Diff(S²) ≃ O(3).
- **Layer 4** has the Jones polynomial on diagrams, and HOMFLY and Conway polynomials from braids. It lacks Reidemeister's theorem and the converse Markov theorem.
- **Layer 5** has Dehn fillings and topological surgery. It lacks smooth surgery, Lickorish–Wallace and the cyclic surgery theorem.
- **Layer 6** proves that a knot concordant to the unknot is slice. It lacks the converse and the group itself.
- **Layer 7** has volume independence only assuming Mostow rigidity.
- **Layers 8 and 10** have prime decomposition only as a stated hypothesis, model geometries, and foliation charts.
- **Layer 9** recovers a splitting from its gluing map. Existence of splittings is still only a hypothesis.
- **Layer 11** has collapses, combinatorial manifolds as PL manifolds, the ordered CW structure, PL simplicial isomorphisms, and the covering, fitting and extension steps for smooth triangulation.

## The frontier

- **The Cairns–Whitehead theorem**: covering, fitting, extension over a polyhedron, and stability under subdivision are proved. What remains is the induction that assembles one complex triangulating a smooth manifold, then uniqueness up to PL homeomorphism.
- **Uniqueness of collars**: a collar is diffeotopic to its shrinking. What remains is to show that two different collars agree after shrinking, up to a diffeotopy fixing the boundary, and then that gluing is independent of the collars.
- **Mod(annulus) ≅ ℤ**: the twist number is onto and classifies annulus diffeomorphisms up to homotopy relative to the boundary. What remains is to upgrade homotopy to isotopy, so that the twist number is injective on mapping classes.
- **Heegaard splittings**: what remains is to show that the gluing map reverses orientation and matters only through its mapping class, and that every closed orientable 3-manifold has a splitting. Existence waits on triangulations (Layer 11.2).
- **Reidemeister's theorem**: polygonal diagrams and one Δ-move configuration are handled. What remains are the cases where the Gauss code changes by genuine Reidemeister moves.
