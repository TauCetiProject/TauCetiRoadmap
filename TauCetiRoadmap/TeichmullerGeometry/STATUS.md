<!--tauceti-status:v1 {"roadmap":"TeichmullerGeometry","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"invariance of the boundary, PL approximation, Epstein, classification, topological Riemann–Hurwitz, PL-to-topological MCG bijectivity, converse model comparison, §0.5","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the polygon model and attaching word, the Euler number and commutator formula, the uniformizing holonomy (§§4.3–4.5)","state":"partial"},{"id":"Layer 5","remaining":"the Douady–Earle extension, Dehn–Nielsen–Baer, the smooth kernel theorem, sphere and torus mapping class groups, stabilizers","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quasiconformal maps, measurable Riemann mapping, Fenchel–Nielsen coordinates, Teichmüller's theorem and metric","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"bounded normal cores and marked regular covers, the pullback map, the open dense theorem (§§10.2–10.4)","state":"partial"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"d30e2d23618801a0ec79e11ac76ef42c279cc41a43931fc6a1b576f39e981aaa","roadmap":"TeichmullerGeometry","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: TeichmullerGeometry

This file documents the status of the TeichmullerGeometry roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several pieces of hyperbolic geometry are complete: the isometry group of `ℍ` and isometry lifting (§0.4a), Layer 4's group-theoretic dictionary (§4.2), and Layer 10's index bound (§10.1). Layer 0's topology and the analytic layers 5 and 7 are only partial. Teichmüller space itself (Layers 1–3) has not begun, and neither have Layers 6, 8, 9 and 11.

### Named results

- **The Hurwitz-type index bound** — in any proper discrete overgroup in `PGL₂(ℝ)`, a genus-`g` surface group has finite index between `2` and `168(g − 1)`, and index at most `84(g − 1)` in the overgroup's orientation-preserving part ([`isFiniteRelIndex_map_toPGL_and_relIndex_bounds`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/OvergroupIndex.html#Subgroup.isFiniteRelIndex_map_toPGL_and_relIndex_bounds)). The proof uses the area `4π(g − 1)` of the surface ([`covolume_eq_four_pi_mul_genus_sub_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Compactification/EulerCharacteristic.html#Subgroup.covolume_eq_four_pi_mul_genus_sub_one)).
- **Isometry lifting between hyperbolic quotients** — an isometry `ℍ/Γ₁ → ℍ/Γ₂` between quotients by discrete torsion-free groups lifts to an element of `PGL₂(ℝ)` conjugating `Γ₁` to `Γ₂` ([`IsometryEquiv.exists_pgl_lift`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Quotient.html#IsometryEquiv.exists_pgl_lift)). The lift is unique up to `Γ₂`, so the normalizer quotient is [the full isometry group of `ℍ/Γ`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Normalizer.html#Subgroup.normalizerQuotientEquivOrbitRelQuotientIsometryEquiv).
- **The isometry group of the hyperbolic plane** — the distance-preserving bijections of `ℍ` are exactly the projective action of `PGL(2, ℝ)` ([`pglEquivIsometryEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry.html#TauCeti.UpperHalfPlane.pglEquivIsometryEquiv)). The holomorphic isometries are those [coming from `PSL(2, ℝ)`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Orientation.html#Isometry.exists_psl_smul_eq_iff_mdifferentiable).
- **Trivial centralizers of non-elementary groups** — a subgroup with at least three limit points has trivial centralizer in `PGL₂(ℝ)` ([`centralizer_map_toPGL_eq_bot_of_three_le_encard_limitSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Centralizer.html#Subgroup.centralizer_map_toPGL_eq_bot_of_three_le_encard_limitSet)). This is the group-theoretic step of §0.5 and of Layer 10.
- **The conformal barycentre** — every atomless Borel probability measure on the circle has a unique conformal barycentre in the disc ([`existsUnique_circle_conformalBarycenter`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/UnitDisc/ConformalBarycenter.html#TauCeti.existsUnique_circle_conformalBarycenter)). This is the first ingredient of the Douady–Earle extension.

### Notable definitions and infrastructure

- **The outer automorphism group and the geometric surface group.** [`OuterAut`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Automorphism/Outer.html#TauCeti.OuterAut) and the [geometric fundamental group](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/FundamentalGroup/Geometric.html#TauCeti.GeometricFundamentalGroup) fix the conventions for the Dehn–Nielsen–Baer target and for Layer 4's holonomy.
- **Topological and PL mapping class groups.** [`MappingClassGroupFull`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Isotopy/MappingClassGroup.html#TauCeti.MappingClassGroupFull) is the group in which Dehn–Nielsen–Baer and the sphere and torus computations are to be stated. [`MappingClassGroupPL`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Isotopy/MappingClassGroup/PL.html#TauCeti.MappingClassGroupPL), PL homeomorphisms modulo PL isotopy, maps to it by a forgetful homomorphism.
- **Changing models and transporting diffeotopies.** The [half-space model](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ModelTransport/HalfSpace.html#TauCeti.HalfSpaceModel) puts on a boundaryless manifold an atlas on the closed half-space with the same smooth maps. Conjugation along a diffeomorphism transports the diffeomorphism group ([`diffCongr`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Congr.html#Diffeomorph.diffCongr)) and the diffeotopies ([`diffeotopyCongr`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Diffeotopy/Congr.html#Diffeomorph.diffeotopyCongr)), even between different models. These are the parts §0.0e's forward comparison needs.

### Roadmap coverage

- **Layer 0** is partial.
  - Done: PL structures, branched covers with their degree, both mapping class groups, the isometry group with isometry lifting (§0.4a), the half-space model, and the finite CW type of a compact triangulable space minus finitely many points.
  - Not done: invariance of the boundary, PL approximation, Epstein's theorems, the classification, topological Riemann–Hurwitz, bijectivity of the PL-to-topological map, the converse model comparison, markings, and the automorphism kernel of §0.5.
- **Layer 4** is partial: §4.2 is done, and §§4.3–4.5 are untouched.
- **Layer 10** is partial: §10.1 is done, and §§10.2–10.4 are untouched.
- **Layer 5** is partial. §5.2 has the conformal barycentre and the naturality of harmonic measure, but neither the Douady–Earle extension nor Dehn–Nielsen–Baer.
- **Layer 7** is partial. §7.4 has the almost-everywhere agreement of weak and classical Wirtinger derivatives and the constant-coefficient Beltrami equation. Quasiconformal maps, the measurable Riemann mapping theorem, Fenchel–Nielsen coordinates and the Teichmüller metric are absent.
- **Layers 1, 2, 3, 6, 8, 9 and 11** are untouched.

## The frontier

- **The automorphism kernel (§0.5)** — trivial centralizers are proved. Still needed: lift an isometry isotopic to the identity to `ℍ` as an element centralizing the surface group. This uses ComplexCurveModuli's unique hyperbolic metric.
- **Bounded normal cores and marked regular covers (§10.2)** — the index bound and trivial centralizers are in place. Next comes the deck dictionary for the regular covers bounded by `168(g − 1)`.
- **The Douady–Earle extension (§5.2)** — the barycentre and harmonic-measure naturality are done. What remains is the extension `E(φ)` of a circle homeomorphism: that it is a homeomorphism of the closed disc, that it is a real-analytic diffeomorphism inside, and that it is conformally natural.
- **The measurable Riemann mapping theorem (§7.4)** — only constant coefficients are handled. The general case needs the Beurling transform's `Lᵖ` bounds from PDE Layers 2.2–2.3.
- **Invariance of the boundary and Riemann–Hurwitz (§§0.0b, 0.0g)** — the tree index has no `image_boundary` and no topological Riemann–Hurwitz count. Both feed the classification and the bijectivity of the PL-to-topological map, which also waits on Epstein's theorems.
