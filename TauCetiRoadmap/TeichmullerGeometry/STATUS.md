<!--tauceti-status:v1 {"roadmap":"TeichmullerGeometry","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"invariance of the boundary, PL approximation, Epstein's theorems, classification, Riemann–Hurwitz, PL mapping class group, parameter smoothing, isometry lifting","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the polygon model and attaching word, the Euler number and commutator formula, the uniformizing holonomy (sections 4.3 to 4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"9572be09fccd513bb8d8c177ad7c8cd004ff104557a966a724a5075a377618d0","roadmap":"TeichmullerGeometry","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: TeichmullerGeometry

This file documents the status of the TeichmullerGeometry roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundations have started. Layer 4's group-theoretic dictionary (§4.2) looks complete. Layer 0 has several carriers but none of its main theorems. The Teichmüller space itself, its atlas, the mapping-class action and everything from the Dehn–Nielsen–Baer theorem on (Layers 1–3 and 5–11) have not begun.

### Named results

- **Holomorphic isometries of the hyperbolic plane** — an isometry of `ℍ` is the action of an element of `PSL(2, ℝ)` exactly when it is holomorphic ([`Isometry.exists_psl_smul_eq_iff_mdifferentiable`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Orientation.html#Isometry.exists_psl_smul_eq_iff_mdifferentiable)), or equivalently when it preserves orientation at one point. This is the orientation half of §0.4a.
- **The orientation sign of a projective transformation** — the Jacobian of the action of `c ∈ PGL(2, ℝ)` on `ℍ` has the sign of `det c` ([`sign_det_fderiv_pgl_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Orientation.html#TauCeti.UpperHalfPlane.sign_det_fderiv_pgl_smul)).
- **Outer automorphisms of a lattice** — the outer automorphism group of `ℤ^ι` is the group of invertible integer `ι × ι` matrices ([`outerAutIntPiEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Automorphism/IntLattice.html#TauCeti.outerAutIntPiEquiv)). In rank two this is the `GL₂(ℤ)` of the torus computation in §5.4a.
- **The degree of a branched cover** — for a compact Hausdorff source and a connected Hausdorff target, the fibre count weighted by the local exponents is a positive constant ([`IsBranchedCover.exists_degree`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/BranchedCover.html#TauCeti.IsBranchedCover.exists_degree)).
- **Continuous versus abstract outer automorphisms of ℝ** — the continuous outer automorphisms of the additive reals are the scalings by `ℝˣ` ([`continuousOutEquivUnits`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/ContinuousAut/Real.html#TauCeti.Real.continuousOutEquivUnits)), but a Hamel-basis swap gives an automorphism that is [not continuous](https://taucetiproject.org/docs/TauCeti/Examples/Topology/Algebra/Group/DiscontinuousAutReal.html#TauCeti.DiscontinuousAutReal.exists_mulAut_not_continuous). This is why `OuterAut` and `ContinuousOut` agree only for the discrete topology.

### Notable definitions and infrastructure

- **The outer automorphism group and the geometric surface group.** [`OuterAut`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Automorphism/Outer.html#TauCeti.OuterAut) is defined for every group, with no finiteness assumption. The [geometric fundamental group](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/FundamentalGroup/Geometric.html#TauCeti.GeometricFundamentalGroup) multiplies loops in the order they are traversed. The [deck quotient equivalence](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/UniversalCover/Classification/DeckGroup.html#TauCeti.UniversalCover.geometricDeckQuotientEquiv) ties both to deck groups of covers. Together they fix the conventions that the Dehn–Nielsen–Baer target and the holonomy of Layer 4 are stated in.
- **The topological mapping class group.** [`MappingClassGroupFull`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Isotopy/MappingClassGroup.html#TauCeti.MappingClassGroupFull) is homeomorphisms modulo the normal subgroup of those isotopic to the identity. It carries a [forgetful map](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/MappingClassGroup.html#TauCeti.MappingClassGroup.toMappingClassGroupFull) from the smooth mapping class group. Dehn–Nielsen–Baer and the sphere and torus computations are stated on this carrier.
- **PL structures.** A [`PLStructure`](https://taucetiproject.org/docs/TauCeti/Topology/PL/Structure.html#TauCeti.PLStructure) is a triangulation by a finite combinatorial manifold. It transports along homeomorphisms, and its Euler characteristic is the alternating face count. Epstein's theorems and the classification of surfaces are to be built on it.

### Roadmap coverage

Layer 4 is partial. §4.2, the geometric group, `OuterAut`, the deck dictionary and every one of its checks (circle, wedge of circles, `S₃`, `ℤ`, `ℤ²`, `Q₈`, `ℝ`), is done. The polygon model, the Euler number and the uniformizing holonomy (§§4.3–4.5) are untouched. Layer 0 is partial:
- PL structures are defined (§0.0b), but invariance of the boundary is not proved.
- Branched covers and their degree have landed (§0.0g), but Riemann–Hurwitz has not.
- The topological mapping class group is defined (§0.0h), but the PL mapping class group and the comparisons are missing.
- The orientation reading of `PSL(2, ℝ)` is in place (§0.4a). A path in `Diff` is known to trace an isotopy (§0.2).
- PL approximation, Epstein's theorems, the polygon-schema classification, parameter smoothing and isometry lifting are absent.

Layers 1, 2, 3 and 5 through 11 are untouched.

## The frontier

- **Invariance of the boundary (`image_boundary`, §0.0b)** — prove that a homeomorphism of surfaces carries boundary onto boundary, from invariance of domain. The realization of a combinatorial surface must also be shown to be a compact surface with the expected boundary.
- **Topological Riemann–Hurwitz (`riemannHurwitz`, §0.0g)** — the degree is in hand. What remains is the Euler-characteristic count. It needs a PL structure on the base with the branch values among its vertices, which comes through GeometricTopology's Radó theorem and subdivision.
- **The isometry group of `ℍ` (§0.4a)** — what remains is the isomorphism `Isom(ℍ) ≃ PGL₂(ℝ)`, read from ArithmeticFuchsianGroups §3.1, and the lifting of isometries between quotients by discrete torsion-free subgroups.
- **Mapping class group comparisons (§0.0h)** — the PL mapping class group and `MappingClassGroupPL.toTop_bijective` remain. So does the isomorphism of the smooth group onto `MappingClassGroupFull` for closed surfaces, which waits on §0.0e and GeometricTopology Layer 11.2.1 items 2 and 5.
- **The polygon model and the Euler number (§§4.3–4.4)** — with §4.2 done, the next Layer 4 step is the attaching word of the standard polygon and the lifted commutator formula for `e(ρ)`. These rest on AlgebraicTopology's van Kampen presentations and CharacteristicClasses' Euler class.
