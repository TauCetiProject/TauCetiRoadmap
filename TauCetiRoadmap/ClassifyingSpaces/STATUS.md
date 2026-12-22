<!--tauceti-status:v1 {"roadmap":"ClassifyingSpaces","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.1 degree-one clause: a loop γ goes to the class of the 1-cycle Ψ(γ)⁻¹ (sign checked on the circle)","state":"partial"}],"readme_sha":"bc1e0eca0497b3031a0241d849aff12d4ab11af26cd43fc44c073f627f7c5b88","roadmap":"ClassifyingSpaces","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: ClassifyingSpaces

This file documents the status of the ClassifyingSpaces roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 2 is done except for one clause: the degree-one formula for the homology comparison. Cohomology with trivial coefficients is in place. So is the full naturality of the local-coefficient isomorphisms, including connecting maps, the Bockstein and the trivial-representation case.

### Named results

- **Local-coefficient (co)homology of a CW `K(G, 1)` is group (co)homology (Hatcher, Section 3.H)** — for a representation `A` of `G`, the homology of `X` with coefficients in the local system of `A ∘ Ψ` [is `Hₙ(G, A)`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/TwistedGroupHomology.html#TauCeti.IsAspherical.twistedHomologyIsoGroupHomology), and its cohomology with values in `N` [is `Hⁿ(G, Homₖ(A, N))`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/TwistedGroupHomology.html#TauCeti.IsAspherical.twistedCohomologyIsoGroupCohomology). Both are natural in the coefficients and compatible with the connecting maps, and for the trivial representation they reduce to the comparisons below.
- **The (co)homology of a CW `K(G, 1)` is the (co)homology of `G`** — [`Hₙ(X; k) ≅ Hₙ(G, k)`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Aspherical/Homology.html#TauCeti.IsAspherical.singularHomologyIsoGroupHomology) and [`Hⁿ(X; M) ≅ Hⁿ(G, M)`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Aspherical/Cohomology.html#TauCeti.IsAspherical.singularCohomologyIsoGroupCohomology) are definite maps. They depend only on the identification `Ψ` and are natural in maps of aspherical complexes. In cohomology the comparison also [carries the Bockstein to `groupCohomology.δ`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Aspherical/Cohomology.html#TauCeti.IsAspherical.singularCohomologyBockstein_comp_singularCohomologyIsoGroupCohomology_hom).
- **Hatcher's Proposition 1B.9** — for a path-connected Hausdorff CW complex `X` and an aspherical based space `Y`, pointed homotopy classes of maps `X → Y` [are exactly the homomorphisms `π₁(X) → π₁(Y)`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/MapsToAspherical.html#TauCeti.pointedHomotopyEquivMonoidHom).
- **Pointed uniqueness of `K(G, 1)` spaces (Hatcher's Theorem 1B.8)** — two aspherical Hausdorff CW complexes are [homotopy equivalent by a pointed equivalence inducing any prescribed isomorphism of fundamental groups](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Uniqueness.html#TauCeti.IsAspherical.exists_basedHomotopyEquiv).
- **The fundamental group is left adjoint to the classifying space** — on path-connected Hausdorff CW complexes in the pointed homotopy category, [maps `X → BG` correspond to homomorphisms `π₁(X) → G`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Adjunction.html#TauCeti.fundamentalGroupClassifyingSpaceAdjunction).

### Notable definitions and infrastructure

- **The pointed comparison with Milnor's model.** Each aspherical Hausdorff CW complex comes with [a chosen pointed homotopy equivalence to `BG` inducing `Ψ`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Uniqueness.html#TauCeti.IsAspherical.classifyingSpaceHomotopyEquiv), unique up to homotopy relative to the base point. Every Layer 2 comparison is defined through it.
- **Local systems of representations are pulled back from `BG`.** The local system of `A ∘ Ψ` is [the pullback of `A`'s local system on Milnor's model](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/TwistedGroupHomology.html#TauCeti.ofRepresentationIsoPullbackClassifyingSpaceLocalSystem), naturally in `A`. For a trivial representation it is [the constant system](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/LocalCoefficient/Representation.html#TauCeti.LocalCoefficientSystem.ofRepresentationIsoConstantOfIsTrivial). This is what moves the computations for Milnor's model, and their naturality, to an arbitrary `K(G, 1)`.
- **Homology of `BG` as a functor of the group.** For a module `V`, the identifications `Hₙ(BG; V) ≅ Hₙ(G, V)` form [a natural isomorphism of functors on groups](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Homology/Functor.html#TauCeti.classifyingSpaceSingularHomologyNatIsoGroupHomology).

### Roadmap coverage

Layer 1 is done: items 1.1 to 1.4 are proved, and free homotopy classes are classified by conjugacy classes of homomorphisms. In Layer 2, items 2.2 and 2.3 are done, and 2.1 is done except for one clause.

- **2.2** has every clause the roadmap asks for. The comparison is computed by any pointed map, is the existing isomorphism on Milnor's model, and is natural in `(X, Ψ)` and in `M`. It transforms as expected when `Ψ` changes, and it carries the Bockstein to `groupCohomology.δ`.
- **2.3** has transport, functoriality and exactness in the representation, and both isomorphisms. These are natural in `A`, and the cohomology ones are also natural in `N`. The homology ones match connecting maps, and the cohomology ones match the Bockstein for projective `A`. Both recover 2.1 and 2.2 for the trivial representation.
- **2.1** lacks the degree-one formula. On Milnor's model, [a chain lifting a loop represents its image in group homology](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Homology/Loop.html#TauCeti.classifyingSpaceSingularHomologyIsoGroupHomology_loopClass), with boundary `g⁻¹ • e₀ − e₀`. No lemma identifies that image with the class of the `1`-cycle `Ψ(γ)⁻¹`.

## The frontier

- **Degree-one clause of 2.1.** Pass the lifted chain to Mathlib's bar complex, where it becomes `[g⁻¹]`, and conclude that the comparison sends the class of a loop `γ` to the class of `Ψ(γ)⁻¹`. Then move this from Milnor's model to `X` along `c_X`. The circle check, which expects `−1`, tests the sign.
- **The sign between the two pinned `H₁` isomorphisms.** On Milnor's model the comparison should be the negative of the Hurewicz-normalised first-homology isomorphism. No lemma relating them was found. It follows from the clause above.
- **`H₁(X; ℤ) ≅ Gᵃᵇ` for every CW `K(G, 1)`.** The roadmap's Examples section derives this from the degree-one clause, so it waits on that.
- **Examples on the nose.** The pinned torus and wedge-of-circles comparisons should be the 2.1 comparisons exactly, by independence of the choice of `c_X`. No lemma stating this was found.
