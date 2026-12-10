<!--tauceti-status:v1 {"roadmap":"ClassifyingSpaces","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"definite trivial-coefficient comparisons 2.1 and 2.2, and the twisted (co)homology isomorphisms of 2.3 via the pullback of Milnor's local system","state":"partial"}],"readme_sha":"bc1e0eca0497b3031a0241d849aff12d4ab11af26cd43fc44c073f627f7c5b88","roadmap":"ClassifyingSpaces","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ClassifyingSpaces

This file documents the status of the ClassifyingSpaces roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Hatcher's classification of maps into aspherical spaces, pointed uniqueness of `K(G, 1)` spaces, and the adjunction between the fundamental group and the classifying space all hold for an arbitrary path-connected Hausdorff CW complex with an arbitrary base point. Layer 2 is partial. Its local-system groundwork is proved, but no comparison of the (co)homology of a general CW `K(G, 1)` with group (co)homology is defined yet.

### Named results

- **Hatcher's Proposition 1B.9** — for a path-connected Hausdorff CW complex `X` and a based space `Y` whose homotopy groups vanish from degree two on, pointed homotopy classes of maps `X → Y` [are exactly the homomorphisms `π₁(X) → π₁(Y)`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/MapsToAspherical.html#TauCeti.pointedHomotopyEquivMonoidHom). The target needs no CW structure, and the source's base point need not be a vertex.
- **Pointed uniqueness of `K(G, 1)` spaces (Hatcher's Theorem 1B.8)** — two aspherical Hausdorff CW complexes are [homotopy equivalent by a pointed equivalence inducing any prescribed isomorphism of fundamental groups](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Uniqueness.html#TauCeti.IsAspherical.exists_basedHomotopyEquiv), with the homotopy inverse also pointed.
- **The fundamental group is left adjoint to the classifying space** — on path-connected Hausdorff CW complexes in the pointed homotopy category, [pointed homotopy classes `X → BG` correspond to homomorphisms `π₁(X) → G`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Adjunction.html#TauCeti.fundamentalGroupClassifyingSpaceAdjunction). The counit is an isomorphism, so `B` is fully faithful.
- **Two models of `BG`, homotopy equivalent** — for a presentation of `G`, the cellular classifying space is [homotopy equivalent to Milnor's](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Comparison.html#TauCeti.cellularHomotopyEquivClassifyingSpace), inducing the given isomorphism on `π₁`. This is the pinned base the roadmap builds on.
- **Local-coefficient (co)homology of Milnor's `BG` is group (co)homology** — `Hₙ(BG; A) ≅ Hₙ(G, A)` ([`classifyingSpaceTwistedHomologyIsoGroupHomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/LocalCoefficients.html#TauCeti.classifyingSpaceTwistedHomologyIsoGroupHomology)) for every representation `A`, natural in the group. This is the pinned isomorphism that Layer 2 pulls back to an arbitrary CW `K(G, 1)`.

### Notable definitions and infrastructure

- **The homotopy extension property of a point.** [Every point of a Hausdorff CW complex has it](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Extension/CWComplex.html#TauCeti.hasHomotopyExtensionProperty_singleton_of_cwComplex). This is what moves a base point off the `0`-skeleton, and it turns the vertex-based classification into one for arbitrary base points.
- **Local systems are representations of `π₁`.** On a path-connected space, the local system functor is [an equivalence with representations of the fundamental group](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/LocalCoefficient/Representation.html#TauCeti.LocalCoefficientSystem.instIsEquivalenceRepFundamentalGroupCarrierOfRepresentationFunctor). It supplies the transport along an isomorphism of representations that step 3 of item 2.3 needs.
- **The Warsaw circle.** All its homotopy groups vanish, yet [it is not contractible](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/WarsawCircle/Homotopy.html#TauCeti.WarsawCircle.not_contractibleSpace), so it does not have CW type. It is the negative control showing that both CW hypotheses of pointed uniqueness are needed.

### Roadmap coverage

Layer 1 is done. Items 1.1 and 1.2 (existence and uniqueness relative to the base point) and item 1.3 (pointed uniqueness, with the pointed comparison into Milnor's model) are proved. Item 1.4, the adjunction, is proved too. Free homotopy classes are also classified, by conjugacy classes of homomorphisms. A pointed comparison into the cellular model is the case of pointed uniqueness with that model as target; the supplied material shows no separate declaration for it. Layer 2 is partial. The first two bullets of 2.3 are proved: transport of local systems along an isomorphism of representations, functoriality in the representation, and exactness. A cellular resolution from any free cellular cover of an aspherical CW complex is also in place. Items 2.1 and 2.2 and the twisted (co)homology isomorphisms of 2.3 have not started.

## The frontier

- **Homology with trivial coefficients for a CW `K(G, 1)` (2.1).** Define `Hₙ(X; k) ≅ Hₙ(G, k)` by composing the pointed comparison map `X → BG` with the pinned isomorphism for Milnor's model. Then prove that it depends only on `(X, x, Ψ)`, that it is natural, and that in degree one it sends a loop `γ` to the class of `Ψ(γ)⁻¹`. Every input is now present.
- **Cohomology with trivial coefficients (2.2).** The same construction for `Hⁿ(X; M)`, with naturality in `M` and compatibility with Bocksteins.
- **Local coefficients for a CW `K(G, 1)` (2.3).** Identify the pullback of Milnor's local system along the comparison map with the local system of `A ∘ Ψ`. This takes the fibre identification at the base point followed by the new transport. Then prove the headline isomorphisms `Hₙ(X; L_A) ≅ Hₙ(G, A)` and `Hⁿ(X; L_A, N) ≅ Hⁿ(G, Homₖ(A, N))`, natural in `A`.
