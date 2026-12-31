<!--tauceti-status:v1 {"roadmap":"GeometricKLRAlgebras","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the ℓ-adic Borel model of equivariant cohomology and Borel–Moore homology, Chern classes, pushforward, pavings, localization and convolution","state":"untouched"},{"id":"Layer 1","remaining":"the varieties F_𝐲, F̃_𝐲, Z_(𝐢𝐢′), E_(ν′,ν″), E^(1); flag-orbit closures by rank conditions; §1.4 paving; F_W and κ as subvariety and bundle","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the §6.1 bijection with heads and duality, the cyclotomic theorem §6.2, positivity and mixedness §6.3","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"1b6c9f192740f9235d65dd0ddef1f1464e666593d7c41bc4454287cfba530e20","roadmap":"GeometricKLRAlgebras","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: GeometricKLRAlgebras

This file documents the status of the GeometricKLRAlgebras roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is the only geometric layer under way. §1.1 is now done, since the nilpotent locus has become a closed subscheme. The rest of Layer 1 is still linear algebra, and none of the flag or extension varieties exist. A small piece of Layer 6 exists through the KLR library. The ℓ-adic equivariant cohomology, Lusztig's sheaves, the canonical basis and the KLR realizations have not begun.

### Named results

- **The nilpotent cone is closed**: in the coordinates of a basis, the reduced nilpotent cone is a closed subscheme of the affine representation space. Its rational points are exactly the nilpotent representations ([`zeroLocus_nilpotentIdeal`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/NilpotentLocus/Equations.html#Module.Basis.zeroLocus_nilpotentIdeal)), and over an algebraically closed field its ideal is the full vanishing ideal of the locus ([`coordVanishingIdeal_nilpotentLocus`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/NilpotentLocus/Equations.html#Module.Basis.coordVanishingIdeal_nilpotentLocus)).
- **The relative position of two complete flags**: two pairs of complete flags are carried to each other by a linear isomorphism exactly when they have the same relative position, which is a permutation ([`flagRelativePosition_eq_iff_exists_linearEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Basis/RelativePosition.html#Module.Basis.flagRelativePosition_eq_iff_exists_linearEquiv)). The permutation is read off from the dimensions `dim(V_a ∩ V′_b)`.
- **Lusztig's restriction map is a surjection with the expected kernel**: over a field, `κ : F_W → E_W × E_(V/W)` is surjective ([`invariantRestrictProdQuotient_surjective`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/Restriction.html#TauCeti.RepresentationSpace.invariantRestrictProdQuotient_surjective)). Its kernel has rank `Σᵢ ν′ᵢν″ᵢ − ⟨ν″, ν′⟩`, which is Schiffmann's (1.14) ([`finrank_ker_invariantRestrictProdQuotient_eq_sum_sub_eulerForm`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/Restriction.html#TauCeti.RepresentationSpace.finrank_ker_invariantRestrictProdQuotient_eq_sum_sub_eulerForm)).
- **The fibre of `F̃_𝐲` over a flag**: the points of `E_V` that stabilize a flag of type `(c, m)` form a space of explicitly computed dimension. For complete flags this is the bundle-rank term in Varagnolo and Vasserot's formula for `d_𝐢` ([`IsFlagOfType.finrank_familyInvariant`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/StableFlag.html#TauCeti.IsFlagOfType.finrank_familyInvariant)).
- **Orbits are isomorphism classes**: two points of `E_V` lie in the same `G_V`-orbit exactly when the representations they define are isomorphic ([`mem_orbit_iff_nonempty_iso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/Space.html#TauCeti.RepresentationSpace.mem_orbit_iff_nonempty_iso)).

### Notable definitions and infrastructure

- **The representation space** [`RepresentationSpace`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/Space.html#TauCeti.RepresentationSpace), `E_V`, with the base-change action of `G_V` and transport along isomorphisms of vertex families.
- **The reduced nilpotent cone** [`nilpotentCone`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/NilpotentLocus/Scheme.html#Module.Basis.nilpotentCone) comes with its closed immersion into affine space and with scheme isomorphisms induced by vertex isomorphisms. It is the roadmap's first scheme, and the model for the subvarieties still to come.
- **Flags of type `(c, m)`** ([`IsFlagOfType`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/StableFlag.html#TauCeti.IsFlagOfType)) give the flag types `Y_ν` as a predicate on chains of graded subspaces, the pointwise data for `F̃_𝐲`.

### Roadmap coverage

**Layer 1 is partial.**
- §1.1 is done. `G_V`-stability of the nilpotent locus is expressed through vertex isomorphisms acting by scheme isomorphisms, because no algebraic-group action is built.
- §§1.2, 1.3 and 1.5 exist only in their linear-algebra parts: the fibre dimension over a flag, the classification of pairs of complete flags by permutation together with [the Bruhat double coset described by pivots](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Diagonal/RelativePosition.html#TauCeti.mem_doubleCoset_permutationGL_iff_flagPivots), and `F_W` and `κ` as a subspace and a linear map.
- The varieties `F_𝐲`, `F̃_𝐲`, `Z_(𝐢𝐢′)`, `E_(ν′,ν″)` and `E^(1)` are not in the tree. Neither are the orbit closures by rank conditions or the §1.4 paving.

**Layer 6 is partial in one respect.** [Every graded indecomposable projective of `R^Λ(ν)` comes from `R(ν)`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/Projective.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.isExhaustiveGradedIndecomposableProjectiveFamily_contentMkGradedAlgHom). Still missing are the §6.1 bijection with its compatibility with heads and duality, the cyclotomic theorem and positivity.

**Layers 0, 2, 3, 4, 5, 7 and 8 are untouched.** Tau Ceti has topological equivariant cohomology and Borel–Moore homology, but not the ℓ-adic model over `𝕜` that Layer 0 asks for, and it has no convolution algebras. The tree has no perverse sheaves, no canonical basis of `𝐟` and no weighted KLR algebras.

## The frontier

- **Quiver flag varieties (§1.2)**: `F_𝐲` as a projective variety, `F̃_𝐲` as a vector bundle over it, the map `π_𝐲`, and the full formula `d_𝐢 = ℓ_ν + (fibre rank)`. The fibre rank is already proved. Partial flag schemes now exist elsewhere in the tree ([`fppfHomogeneousQuotientStandardWeightIsoFlagScheme`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Weight/Parabolic/Flag.html#TauCeti.GeneralLinear.fppfHomogeneousQuotientStandardWeightIsoFlagScheme) identifies `GL_(n+1)/P_J` with one), but they are not yet graded by quiver vertices.
- **Orbit closures of pairs of flags (§1.3)**: the rank-condition description of orbit closures (to be proved here, per the README), then the varieties `Z_(𝐢𝐢′)` with their stratification.
- **From linear data to subvarieties**: `F_W` as a closed subvariety of `E_V` and `κ` as a vector bundle, as was done for the nilpotent cone.
- **The induction side of §1.5**: `E_(ν′,ν″)` with its proper map to `E_V`, the principal bundle `E^(1)`, the smooth map `p` with `dim p = dim G_V − ⟨ν″, ν′⟩`, and the iterated diagrams of Schiffmann (1.24)–(1.27).
- **The Borel model (§§0.1–0.2)**: equivariant cohomology and Borel–Moore homology through the approximation spaces `U_N`, and `H^*_G(pt)` as a ring of Chern classes. Blocked on the ℓ-adic six operations and dualizing complexes of EtaleCohomologyFoundations.
