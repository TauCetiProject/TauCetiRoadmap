<!--tauceti-status:v1 {"roadmap":"TeichmullerGeometry","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"PL approximation and Schoenflies, Epstein's theorems, the classification, topological Riemann–Hurwitz, PL-to-topological MCG bijectivity, §0.5's Fuchsian presentation","state":"partial"},{"id":"Layer 1","remaining":"the bijection of the oriented isotopy quotient with marked classes and its naturality","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Mod± as π₀ Diff (§3.1), the action on Teich(Σ) and its holomorphicity (§3.2), proper discontinuity (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"the polygon model and attaching word, the Euler number and commutator formula, the developing map and uniformizing holonomy (§§4.3–4.5)","state":"partial"},{"id":"Layer 5","remaining":"Douady–Earle as a diffeomorphism, Dehn–Nielsen–Baer, the smooth kernel theorem, mcg_sphere_full and mcg_torus_full, stabilizers","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quasiconformal maps, measurable Riemann mapping, pants decompositions, Fenchel–Nielsen coordinates, Teichmüller's theorem and metric","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"marked regular covers and the deck dictionary (§10.2), the pullback map (§10.3), the open dense theorem (§10.4)","state":"partial"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"d30e2d23618801a0ec79e11ac76ef42c279cc41a43931fc6a1b576f39e981aaa","roadmap":"TeichmullerGeometry","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: TeichmullerGeometry

This file documents the status of the TeichmullerGeometry roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §0.4a, §0.4, §4.2 and §10.1 are complete. Teichmüller space exists as an open topological quotient of orientation-compatible structures, but it has not been identified with marked surfaces. The trivial automorphism kernel (§0.5) is proved only for surfaces already presented as Fuchsian quotients. Layers 2, 6, 8, 9 and 11 have no milestone proved.

### Named results

- **The Hurwitz-type index bound.** In any proper discrete overgroup in `PGL₂(ℝ)`, a genus-`g` surface group has finite index between `2` and `168(g − 1)` ([`isFiniteRelIndex_map_toPGL_and_relIndex_bounds`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/OvergroupIndex.html#Subgroup.isFiniteRelIndex_map_toPGL_and_relIndex_bounds)).
- **The trivial automorphism kernel, conditionally.** A holomorphic automorphism of a closed Riemann surface that is homotopic to the identity is the identity. This assumes the hyperbolic metric presents the surface as `ℍ/Γ` with `Γ` discrete and torsion free ([`eq_refl_of_homotopic_id_of_hyperbolicQuotient`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/HyperbolicRigidity.html#Diffeomorph.eq_refl_of_homotopic_id_of_hyperbolicQuotient)).
- **Isometry lifting between hyperbolic quotients.** An isometry `ℍ/Γ₁ → ℍ/Γ₂` between quotients by discrete torsion-free groups lifts to an element of `PGL₂(ℝ)` that conjugates `Γ₁` to `Γ₂` ([`exists_pgl_lift`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Quotient.html#IsometryEquiv.exists_pgl_lift)). A finite-order isometry has a lift of the same order fixing a chosen point ([`exists_pgl_lift_fixing_of_iterate_eq_id`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Quotient/Periodic.html#IsometryEquiv.exists_pgl_lift_fixing_of_iterate_eq_id)).
- **The canonical hyperbolic metric of a conformal class.** On a closed surface of negative Euler characteristic, two metrics have the same hyperbolic representative exactly when they are conformal ([`hyperbolicRepresentative`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Normalization.html#Bundle.ContMDiffRiemannianMetric.hyperbolicRepresentative)).
- **Marked tori.** Normalized tori with ordered period classes are marked-biholomorphic [exactly when their parameters in `ℍ` agree](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/MarkedTorus.html#UpperHalfPlane.exists_biholomorph_preserving_torusPeriodClass_iff).

### Notable definitions and infrastructure

- **Marked surfaces and the Teichmüller quotient.** A [`MarkedRiemannSurface`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Marking.html#TauCeti.MarkedRiemannSurface) pulls its complex structure back to the reference surface. The orientation-compatible structures modulo isotopy form a [quotient](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/AlmostComplex/Pullback/Isotopy/Quotient.html#TauCeti.Manifold.Orientation.AlmostComplexIsotopyQuotient) with an open projection. Every positive structure is realized by a marked surface, the second half of §1.2's bijection.
- **Orientation-reversing change of reference.** Marked classes can be [moved along an orientation-reversing diffeomorphism](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Marking/Conjugate.html#Diffeomorph.changeReferenceReversing) by passing to the conjugate surface. It depends only on the isotopy class and follows the sign rule under composition: the antiholomorphic coset of §3.2's action, on marked classes.
- **The Douady–Earle extension.** The [interior extension](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/UnitDisc/DouadyEarle.html#Homeomorph.douadyEarle) of a circle homeomorphism is natural under disc automorphisms and complex conjugation. That naturality is what §5.2's descent needs.

### Roadmap coverage

- **Layer 0** is partial.
  - Done: PL structures, branched covers with their degree, the topological and PL mapping class groups, the half-space model, invariance of the boundary in §0.0b's form, §0.4a and §0.4.
  - §0.5 is proved apart from its Fuchsian-presentation hypothesis.
  - Also in place: the punctured Euler characteristic, the combinatorial boundary at vertices, connectivity of the face adjacency graph, and triangulated filled hulls of polyhedra.
  - Not found in the tree: PL approximation, polygonal Schoenflies, Epstein's theorems, the classification, topological Riemann–Hurwitz, bijectivity of the PL-to-topological map, and the converse model comparison.
- **Layer 1** is partial: the oriented subspace and open quotient map are in place, the bijection with marked classes and its naturality were not found.
- **Layers 3, 4 and 5** are partial. They have both changes of reference, the conjugate surface, §4.2, the conformal hyperbolic metric, the Douady–Earle extension and the torus `GL₂(ℤ)` action. Missing: `Mod±` as `π₀ Diff` and its action, the polygon model, the Euler number and holonomy, Dehn–Nielsen–Baer, the kernel theorem and stabilizers.
- **Layer 7** is partial. It has the collar crossing bound, the trace formula, length finiteness, axis stabilizers, the constant Beltrami equation and smooth dilatation. Quasiconformal maps, measurable Riemann mapping, pants decompositions and Fenchel–Nielsen coordinates were not found.
- **Layer 10** is partial. §10.1 is done, and §10.2 has its group theory.
- **Layers 2, 6, 8, 9 and 11** have no milestone proved.

## The frontier

- **The marked bijection (§1.2).** Identify the isotopy quotient with marked classes, from the marking embedding and isothermal realization, and prove naturality.
- **The Fuchsian presentation (§4.5).** §0.5 needs only that a closed hyperbolic surface is `ℍ/Γ` for a discrete torsion-free `Γ`, which goes through the developing map. No such uniformization statement was found in the tree.
- **The Douady–Earle extension as a diffeomorphism (§5.2).** Show the interior extension is a real-analytic diffeomorphism extending the boundary map; Dehn–Nielsen–Baer follows by descent.
- **Polygonal Schoenflies and PL approximation (§0.0a).** Filled hulls of polyhedra are triangulated and polyhedral gauges give PL radial coordinates. Still missing: extending a PL homeomorphism of simple polygons to their regions, general position, and the approximation theorem itself.
- **Topological Riemann–Hurwitz (§0.0g).** What remains is lifting a triangulation through the branched cover and counting faces.
