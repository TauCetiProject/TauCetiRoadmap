<!--tauceti-status:v1 {"roadmap":"ClassifyingSpaces","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2 trivial-coefficient cohomology; 2.1 degree-one clause; 2.3 naturality in A and N, connecting maps, Bockstein, trivial-representation case","state":"partial"}],"readme_sha":"bc1e0eca0497b3031a0241d849aff12d4ab11af26cd43fc44c073f627f7c5b88","roadmap":"ClassifyingSpaces","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: ClassifyingSpaces

This file documents the status of the ClassifyingSpaces roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 2 is partial. Homology with trivial coefficients has its definite, natural comparison, except for the degree-one formula. The local-coefficient isomorphisms hold for every CW `K(G, 1)`, but they have no naturality yet. Cohomology with trivial coefficients has not begun.

### Named results

- **Local-coefficient (co)homology of a CW `K(G, 1)` is group (co)homology (Hatcher, Section 3.H)** — for a representation `A` of `G`, the homology of `X` with coefficients in the local system of `A ∘ Ψ` [is `Hₙ(G, A)`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/TwistedGroupHomology.html#TauCeti.nonempty_twistedHomology_iso_groupHomology). Its cohomology with values in `N` [is `Hⁿ(G, Homₖ(A, N))`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/TwistedGroupHomology.html#TauCeti.nonempty_twistedCohomology_iso_groupCohomology).
- **The homology of a CW `K(G, 1)` is the homology of `G`** — the comparison [`Hₙ(X; k) ≅ Hₙ(G, k)`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/AsphericalHomology.html#TauCeti.IsAspherical.singularHomologyIsoGroupHomology) passes through the pointed comparison with Milnor's model. It depends only on the identification `Ψ`, it is [natural in maps of aspherical complexes](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/AsphericalHomology.html#TauCeti.IsAspherical.singularHomologyIsoGroupHomology_hom_naturality), and on Milnor's model it is exactly the existing isomorphism.
- **Hatcher's Proposition 1B.9** — for a path-connected Hausdorff CW complex `X` and an aspherical based space `Y`, pointed homotopy classes of maps `X → Y` [are exactly the homomorphisms `π₁(X) → π₁(Y)`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/MapsToAspherical.html#TauCeti.pointedHomotopyEquivMonoidHom). The target need not be a CW complex.
- **Pointed uniqueness of `K(G, 1)` spaces (Hatcher's Theorem 1B.8)** — two aspherical Hausdorff CW complexes are [homotopy equivalent by a pointed equivalence inducing any prescribed isomorphism of fundamental groups](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Uniqueness.html#TauCeti.IsAspherical.exists_basedHomotopyEquiv).
- **The fundamental group is left adjoint to the classifying space** — on path-connected Hausdorff CW complexes in the pointed homotopy category, [maps `X → BG` correspond to homomorphisms `π₁(X) → G`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Adjunction.html#TauCeti.fundamentalGroupClassifyingSpaceAdjunction), so `B` is fully faithful.

### Notable definitions and infrastructure

- **The pointed comparison with Milnor's model.** Each aspherical Hausdorff CW complex comes with [a chosen pointed homotopy equivalence to `BG` inducing `Ψ`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Uniqueness.html#TauCeti.IsAspherical.classifyingSpaceHomotopyEquiv), unique up to homotopy relative to the base point. Every Layer 2 comparison is defined through it.
- **Local systems of representations are pulled back from `BG`.** The local system of `A ∘ Ψ` on `X` is [the pullback of the local system of `A` on Milnor's model](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/TwistedGroupHomology.html#TauCeti.ofRepresentationIsoPullbackClassifyingSpaceLocalSystem). This moves the existing local-coefficient computations for Milnor's model to an arbitrary `K(G, 1)`.
- **The homotopy extension property of a point.** [Every point of a Hausdorff CW complex has it](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Extension/CWComplex.html#TauCeti.hasHomotopyExtensionProperty_singleton_of_cwComplex). It frees Layer 1 from vertex base points.

### Roadmap coverage

Layer 1 is done: items 1.1 to 1.4 are proved, and free homotopy classes are classified by conjugacy classes of homomorphisms. Layer 2 is partial:

- **Item 2.1.** Done except for one clause. The definite comparison is computed by any pointed map inducing `Ψ`, agrees exactly with the existing isomorphism on Milnor's model, is natural in `(X, Ψ)`, and transforms as expected when `Ψ` changes. No lemma gives the degree-one formula that sends a loop to the class of `Ψ(γ)⁻¹`.
- **Item 2.2.** Untouched. The tree has no cohomology comparison for an aspherical CW complex.
- **Item 2.3.** Partial. Transport, functoriality and exactness in the representation are proved, and so are both headline isomorphisms. Naturality in `A` and `N`, the connecting maps, the Bockstein, and the recovery of 2.1 and 2.2 from the trivial representation are not found.

## The frontier

- **Cohomology with trivial coefficients (2.2).** Define `Hⁿ(X; M) ≅ Hⁿ(G, M)` through the pointed comparison, as 2.1 does for homology. Then prove that it is independent of the choice of map and natural in `(X, Ψ)` and in `M`, and that it carries the Bockstein to `groupCohomology.δ`. Every input the roadmap names is already in place for Milnor's model.
- **Degree-one clause of 2.1.** Show that the comparison sends the class of a loop `γ` to the class of the `1`-cycle `Ψ(γ)⁻¹`. The circle check tests this sign.
- **Naturality of the local-coefficient isomorphisms (2.3).** Show that the isomorphisms commute with the maps induced by a morphism `A → A'` and by `N → N'`. For homology, show they carry the connecting map of a short exact sequence of representations to `groupHomology.δ`. For projective `A`, show they carry the Bockstein to `groupCohomology.δ`. Each lifts from Milnor's model through the pullback identification.
- **Trivial representation recovers 2.1 and 2.2.** Identify the local system of the trivial representation with the constant system, so that the twisted isomorphisms specialise to the trivial-coefficient comparisons. For cohomology this needs 2.2 first.
