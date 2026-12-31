<!--tauceti-status:v1 {"roadmap":"GeometricKLRAlgebras","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the ℓ-adic Borel model of equivariant cohomology and Borel–Moore homology, Chern classes, pushforward, pavings, localization and convolution","state":"untouched"},{"id":"Layer 1","remaining":"the varieties F_𝐲, F̃_𝐲, Z_(𝐢𝐢′), E_(ν′,ν″), E^(1); flag-orbit closures by rank conditions; §1.4 paving; nilpotent locus as a closed subvariety","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the §6.1 bijection with heads and duality, the cyclotomic theorem §6.2, positivity and mixedness §6.3","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"76f2664c10807da3eeadfb901ff4941ab5a4c08b1f53d0aaf31e0b0749b7095e","roadmap":"GeometricKLRAlgebras","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: GeometricKLRAlgebras

This file documents the status of the GeometricKLRAlgebras roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is the only geometric layer under way, and all of it is linear algebra so far. §1.1 is done apart from making the nilpotent locus a closed subvariety. Fibres over a fixed flag (§1.2), the relative position of pairs of complete flags (§1.3) and the restriction map `κ` (§1.5) are in place, but none of the flag or extension varieties exist yet. A small piece of Layer 6 exists through the KLR library. The ℓ-adic equivariant cohomology, Lusztig's sheaves, the canonical basis and the KLR realizations have not begun.

### Named results

- **The relative position of two complete flags**: two pairs of complete flags are carried to each other by a linear isomorphism exactly when they have the same relative position, a permutation ([`flagRelativePosition_eq_iff_exists_linearEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Basis/RelativePosition.html#Module.Basis.flagRelativePosition_eq_iff_exists_linearEquiv)). That permutation is read off from the intersection dimensions `dim(V_a ∩ V′_b)` ([`flagRelativePosition_eq_iff_finrank`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Basis/RelativePosition.html#Module.Basis.flagRelativePosition_eq_iff_finrank)).
- **Lusztig's restriction map is a surjection with the expected kernel**: over a field, `κ : F_W → E_W × E_(V/W)` is surjective ([`invariantRestrictProdQuotient_surjective`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/Restriction.html#TauCeti.RepresentationSpace.invariantRestrictProdQuotient_surjective)), and its kernel has rank `Σᵢ ν′ᵢν″ᵢ − ⟨ν″, ν′⟩`, Schiffmann's (1.14) ([`finrank_ker_invariantRestrictProdQuotient_eq_sum_sub_eulerForm`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/Restriction.html#TauCeti.RepresentationSpace.finrank_ker_invariantRestrictProdQuotient_eq_sum_sub_eulerForm)).
- **The fibre of `F̃_𝐲` over a flag**: the points of `E_V` stabilizing a flag of type `(c, m)` form a space whose dimension is given by an explicit sum over arrows and pairs of steps. For complete flags this is the bundle-rank term in Varagnolo and Vasserot's formula for `d_𝐢` ([`IsFlagOfType.finrank_familyInvariant`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/StableFlag.html#TauCeti.IsFlagOfType.finrank_familyInvariant)).
- **Orbits are isomorphism classes**: two points of `E_V` lie in the same `G_V`-orbit exactly when the quiver representations they define are isomorphic ([`mem_orbit_iff_nonempty_iso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/Space.html#TauCeti.RepresentationSpace.mem_orbit_iff_nonempty_iso)); with it come the dimension formula `dim E_V − dim G_V = −⟨ν, ν⟩` and the nilpotent locus.

### Notable definitions and infrastructure

- **The representation space** [`RepresentationSpace`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/Space.html#TauCeti.RepresentationSpace), `E_V`, with the base-change action of `G_V` and transport along isomorphisms of vertex families. Everything in Layer 1 is built on it.
- **Flags of type `(c, m)`** ([`IsFlagOfType`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/StableFlag.html#TauCeti.IsFlagOfType)) are the roadmap's flag types `Y_ν` as a predicate on chains of graded subspaces. They give the pointwise data from which `F̃_𝐲` will be assembled.
- **The subspace `F_W` of points stabilizing `W`** ([`RepresentationSpace.invariant`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/StableFlag.html#TauCeti.RepresentationSpace.invariant)), with its restriction and quotient maps. This is the restriction diagram of §1.5 that Layer 2 needs.

### Roadmap coverage

**Layer 1 is partial.** §1.1 is done, except that the nilpotent locus is a set cut out by explicit path equations rather than a closed subvariety. Only the linear-algebra parts of §§1.2, 1.3 and 1.5 exist:
- the fibre dimension over a flag;
- the classification of pairs of complete flags by permutation, plus [the Bruhat double coset described by pivots](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Diagonal/RelativePosition.html#TauCeti.mem_doubleCoset_permutationGL_iff_flagPivots);
- `F_W` and `κ` as a subspace and a linear map.

The varieties `F_𝐲`, `F̃_𝐲` and `Z_(𝐢𝐢′)` do not exist yet. Neither do the orbit closures by rank conditions, the extension varieties `E_(ν′,ν″)` and `E^(1)`, or §1.4.

**Layer 6 is partial in one respect.** [Every graded indecomposable projective of `R^Λ(ν)` comes from `R(ν)`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/Projective.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.isExhaustiveGradedIndecomposableProjectiveFamily_contentMkGradedAlgHom). The §6.1 bijection, the cyclotomic theorem and positivity are absent.

**Layers 0, 2, 3, 4, 5, 7 and 8 are untouched.** Tau Ceti does have topological [equivariant cohomology through the Borel construction](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/EquivariantCohomology/Basic.html#TauCeti.EquivariantCohomology), with a localization theorem for compact abelian groups, and topological Borel–Moore homology. Layer 0 asks for the ℓ-adic model over `𝕜`, and none of that is present: no approximation spaces `U_N`, no equivariant Borel–Moore homology and no convolution. The tree has no perverse sheaves, canonical basis of `𝐟` or weighted KLR algebras.

## The frontier

- **Quiver flag varieties (§1.2)**: `F_𝐲` as a projective variety, `F̃_𝐲` as a vector bundle over it, the map `π_𝐲`, and the full formula `d_𝐢 = ℓ_ν + (fibre rank)`. The fibre rank is proved; the geometry needs the partial flag schemes of AlgebraicModuliForArithmeticGeometry §1.3.
- **Orbit closures of pairs of flags (§1.3)**: the rank-condition description of orbit closures, which the README asks to have proved here. Then the quiver varieties `Z_(𝐢𝐢′)` and their stratification.
- **The induction side of §1.5**: `E_(ν′,ν″)` with its proper map to `E_V`, the principal bundle `E^(1)`, the smooth map `p` with `dim p = dim G_V − ⟨ν″, ν′⟩`, and the iterated diagrams of Schiffmann (1.24)–(1.27).
- **From linear data to subvarieties**: the nilpotent locus as a Zariski-closed `G_V`-stable subvariety, `F_W` as a closed subvariety of `E_V`, and `κ` as a vector bundle.
- **The Borel model (§§0.1–0.2)**: equivariant cohomology and Borel–Moore homology through the approximation spaces `U_N`, and `H^*_G(pt)` as a ring of Chern classes. This is blocked on the ℓ-adic six operations and dualizing complexes of EtaleCohomologyFoundations.
