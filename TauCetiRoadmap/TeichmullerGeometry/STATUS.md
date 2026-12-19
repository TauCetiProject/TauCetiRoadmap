<!--tauceti-status:v1 {"roadmap":"TeichmullerGeometry","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"invariance of the boundary, PL approximation, Epstein, classification, topological Riemann–Hurwitz, PL mapping class group, rest of §0.0e, isometry lifting","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the polygon model and attaching word, the Euler number and commutator formula, the uniformizing holonomy (§§4.3–4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"a1c0e9d1c62d37bc0a6b39e202682f541d4ccaf4cbc0c719d46b608ad0139696","roadmap":"TeichmullerGeometry","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: TeichmullerGeometry

This file documents the status of the TeichmullerGeometry roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundations have started. Layer 4's group-theoretic dictionary (§4.2) looks complete. Layer 0 has several carriers, the hyperbolic isometry group and half of the two-model comparison, but none of its main topological theorems. Teichmüller space itself, its atlas, the mapping-class action and everything from Dehn–Nielsen–Baer on (Layers 1–3 and 5–11) have not begun.

### Named results

- **The isometry group of the hyperbolic plane** — the distance-preserving bijections of `ℍ` are exactly the projective action of `PGL(2, ℝ)`, by Möbius maps for positive determinant and their conjugates for negative determinant ([`pglEquivIsometryEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry.html#TauCeti.UpperHalfPlane.pglEquivIsometryEquiv)).
- **Holomorphic isometries of the hyperbolic plane** — an isometry of `ℍ` comes from `PSL(2, ℝ)` exactly when it is holomorphic, or equivalently when it preserves orientation at one point ([`Isometry.exists_psl_smul_eq_iff_mdifferentiable`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Orientation.html#Isometry.exists_psl_smul_eq_iff_mdifferentiable)).
- **Outer automorphisms of a lattice** — the outer automorphism group of `ℤ^ι` is the group of invertible integer matrices ([`outerAutIntPiEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Automorphism/IntLattice.html#TauCeti.outerAutIntPiEquiv)); in rank two the `GL₂(ℤ)` of §5.4a's torus computation.
- **The degree of a branched cover** — for a compact Hausdorff source and a connected Hausdorff target, the fibre count weighted by local exponents is a positive constant ([`IsBranchedCover.exists_degree`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/BranchedCover.html#TauCeti.IsBranchedCover.exists_degree)).
- **Continuous versus abstract outer automorphisms of ℝ** — the continuous outer automorphisms of the additive reals are the scalings by `ℝˣ` ([`continuousOutEquivUnits`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/ContinuousAut/Real.html#TauCeti.Real.continuousOutEquivUnits)), but a Hamel-basis swap gives one that is [not continuous](https://taucetiproject.org/docs/TauCeti/Examples/Topology/Algebra/Group/DiscontinuousAutReal.html#TauCeti.DiscontinuousAutReal.exists_mulAut_not_continuous).

### Notable definitions and infrastructure

- **The outer automorphism group and the geometric surface group.** [`OuterAut`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Automorphism/Outer.html#TauCeti.OuterAut) is defined for every group. In the [geometric fundamental group](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/FundamentalGroup/Geometric.html#TauCeti.GeometricFundamentalGroup), loops multiply in the order they are traversed. The [deck quotient equivalence](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/UniversalCover/Classification/DeckGroup.html#TauCeti.UniversalCover.geometricDeckQuotientEquiv) ties both to deck groups. Together they fix the conventions for the Dehn–Nielsen–Baer target and for Layer 4's holonomy.
- **The topological mapping class group.** [`MappingClassGroupFull`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Isotopy/MappingClassGroup.html#TauCeti.MappingClassGroupFull) is homeomorphisms modulo those isotopic to the identity, with a [forgetful map](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/MappingClassGroup.html#TauCeti.MappingClassGroup.toMappingClassGroupFull) from the smooth group. Dehn–Nielsen–Baer and the sphere and torus computations are to be stated on it.
- **The half-space model of a boundaryless manifold.** [`HalfSpaceModel`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ModelTransport/HalfSpace.html#TauCeti.HalfSpaceModel) gives a manifold charted on `ℝⁿ⁺¹` an atlas on the closed half-space with no boundary points and the same smooth maps. It lets closed surfaces be read as `𝓡∂ 2` surfaces.

### Roadmap coverage

Layer 4 is partial. §4.2 is done: the geometric group, `OuterAut`, the deck dictionary and all of its checks. The polygon model, the Euler number and the uniformizing holonomy (§§4.3–4.5) are untouched. Layer 0 is partial:
- [PL structures](https://taucetiproject.org/docs/TauCeti/Topology/PL/Structure.html#TauCeti.PLStructure) are defined (§0.0b), but invariance of the boundary is not proved.
- Branched covers and their degree are in place (§0.0g); the topological Riemann–Hurwitz formula is not.
- The topological mapping class group is defined (§0.0h); the PL mapping class group and the comparisons are missing.
- §0.4a has the isometry group and its orientation reading. Lifting isometries between quotients is missing.
- §0.0e has the forward model comparison. Its converse, the comparison of diffeomorphism groups and diffeotopies, compatibility of PL and smooth structures, and the orientation comparison are missing.
- A diffeotopy gives a path in `Diff` ([`joined_one_final`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Diffeotopy/Path.html#TauCeti.Diffeotopy.joined_one_final), §0.2). The parameter-smoothing converse is proved only for spheres ([`joined_iff_exists_diffeotopy_mul_final_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Sphere/LocalIsotopy.html#TauCeti.joined_iff_exists_diffeotopy_mul_final_eq)).
- PL approximation, Epstein's theorems and the polygon-schema classification are absent.

Layers 1, 2, 3 and 5 through 11 are untouched.

## The frontier

- **The rest of the model comparison (§0.0e)** — the half-space atlas and its smooth maps are done. What remains is to turn the identity diffeomorphism into the group isomorphism `Diff (𝓡 2) S ∞ ≃* Diff (𝓡∂ 2) S ∞` and the bijection of diffeotopies. The converse, an `𝓡 2` atlas on a `𝓡∂ 2` surface with empty boundary, is also still open.
- **Invariance of the boundary (`image_boundary`, §0.0b)** — prove from invariance of domain that a homeomorphism of surfaces carries boundary onto boundary. Also show that the realization of a combinatorial surface is a compact surface with the expected boundary.
- **Topological Riemann–Hurwitz (`riemannHurwitz`, §0.0g)** — the degree is in hand; the Euler-characteristic count remains. It needs a PL structure on the base with the branch values among its vertices, which comes from GeometricTopology's Radó theorem and subdivision.
- **Isometry lifting (§0.4a)** — with `Isom(ℍ) ≃ PGL₂(ℝ)` in place, what remains is lifting isometries between quotients of `ℍ` by discrete torsion-free subgroups.
- **The polygon model and the Euler number (§§4.3–4.4)** — the attaching word of the standard `4g`-gon and the lifted commutator formula for `e(ρ)`. These rest on AlgebraicTopology's van Kampen presentations and CharacteristicClasses' Euler class.
