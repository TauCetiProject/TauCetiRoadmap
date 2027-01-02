<!--tauceti-status:v1 {"roadmap":"TeichmullerGeometry","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"PL approximation, polygonal Schoenflies, Epstein's theorems, orientation double cover, classification, topological Riemann–Hurwitz, PL MCG bijectivity, §0.5's Fuchsian hypothesis","state":"partial"},{"id":"Layer 1","remaining":"the bijection of the oriented isotopy quotient with marked classes and its naturality","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Mod± as π₀ Diff (§3.1), the action on Teich(Σ) and its holomorphicity (§3.2), proper discontinuity (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"the 4g-gon model and van Kampen adapter, the Euler number and commutator formula, the developing map and uniformizing holonomy (§§4.3–4.5)","state":"partial"},{"id":"Layer 5","remaining":"Douady–Earle as a diffeomorphism, Dehn–Nielsen–Baer, the smooth kernel theorem, mcg_sphere_full and mcg_torus_full, stabilizers","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quasiconformal maps, measurable Riemann mapping, pants decompositions, Fenchel–Nielsen coordinates, Teichmüller's theorem and metric","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"marked regular covers and the deck dictionary (§10.2), the pullback map (§10.3), the open dense theorem (§10.4)","state":"partial"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"d30e2d23618801a0ec79e11ac76ef42c279cc41a43931fc6a1b576f39e981aaa","roadmap":"TeichmullerGeometry","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: TeichmullerGeometry

This file documents the status of the TeichmullerGeometry roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §0.4a, §0.4, §4.2 and §10.1 are complete. Every closed Riemann surface of negative Euler characteristic has its unique conformal hyperbolic metric. Teichmüller space exists as an open topological quotient, but it has not been identified with marked surfaces. The trivial automorphism kernel (§0.5) still assumes a Fuchsian presentation of the surface. No milestone in Layers 2, 6, 8, 9 or 11 has been proved.

### Named results

- **The hyperbolic metric of a Riemann surface.** A compact connected Riemann surface of negative Euler characteristic has [exactly one hyperbolic metric compatible with its complex structure](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Hyperbolic/Metric.html#TauCeti.RiemannSurface.existsUnique_hyperbolicMetric_compatible). Conformal metrics share a [hyperbolic representative](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Normalization.html#Bundle.ContMDiffRiemannianMetric.hyperbolicRepresentative).
- **The trivial automorphism kernel, conditionally.** A holomorphic automorphism of a closed Riemann surface that is homotopic to the identity [is the identity](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Hyperbolic/Rigidity.html#Diffeomorph.eq_refl_of_homotopic_id_of_hyperbolicQuotient). The statement assumes that the metric presents the surface as `ℍ/Γ`, with `Γ` discrete and torsion free.
- **Isometry lifting between hyperbolic quotients.** An isometry between quotients of `ℍ` by discrete torsion-free groups [lifts to an element of `PGL₂(ℝ)`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Quotient.html#IsometryEquiv.exists_pgl_lift) that conjugates one group to the other.
- **The Hurwitz-type index bound.** In any proper discrete overgroup in `PGL₂(ℝ)`, a genus-`g` surface group has [finite index between `2` and `168(g − 1)`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/OvergroupIndex.html#Subgroup.isFiniteRelIndex_map_toPGL_and_relIndex_bounds).
- **Schoenflies for maps of Jordan curves.** A homeomorphism between two planar Jordan curves [extends to a homeomorphism of the plane](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Jordan/Schoenflies.html#Homeomorph.exists_homeomorph_jordanCurve_eq) that respects their insides.

### Notable definitions and infrastructure

- **Marked surfaces and the Teichmüller quotient.** A [`MarkedRiemannSurface`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Marking.html#TauCeti.MarkedRiemannSurface) pulls its complex structure back to the reference surface. The orientation-compatible structures modulo isotopy form a [quotient](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/AlmostComplex/Pullback/Isotopy/Quotient.html#TauCeti.Manifold.Orientation.AlmostComplexIsotopyQuotient) with an open projection. Marked classes embed into it, and every structure is realized by a marked surface.
- **The surface-group relator in both conventions.** The native-multiplication presentation [is the closed orientable surface group](https://taucetiproject.org/docs/TauCeti/GroupTheory/SurfaceGroup/AttachingWord.html#TauCeti.SurfaceGroup.nativeBoundaryEquivOrientable), because its relator is the inverse of the standard one. That group [is also the first-traverse presentation](https://taucetiproject.org/docs/TauCeti/GroupTheory/SurfaceGroup/AttachingWord.html#TauCeti.SurfaceGroup.orientableEquivGeometricBoundary). This is the algebraic half of §4.3's attaching word.
- **The Douady–Earle extension.** The [interior extension](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/UnitDisc/DouadyEarle.html#Homeomorph.douadyEarle) of a circle homeomorphism is natural under disc automorphisms and under complex conjugation.

### Roadmap coverage

- **Layer 0** is partial.
  - Done: PL structures, branched covers and their degree, the topological and PL mapping class groups, the half-space model, invariance of the boundary, §0.4a and §0.4.
  - Also in place: the boundary-component count and orientability, PL–smooth compatibility, the Schoenflies extension and the Riemann–Hurwitz fibre count.
  - Now also in place: [coherent orientations](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialComplex/Orientation/Basic.html#AbstractSimplicialComplex.CoherentOrientation), transported along simplicial isomorphisms. PL-to-topological bijectivity is reduced to its two Epstein inputs.
  - Not found in the tree: PL approximation, polygonal Schoenflies, Epstein's theorems beyond arcs in a disc, subdivision invariance of orientations and the orientation double cover, the classification, topological Riemann–Hurwitz, and the bijectivity itself.
  - §0.5 holds apart from its Fuchsian-presentation hypothesis.
- **Layer 1** is partial. The oriented subspace and the open quotient map are in place. The bijection with marked classes and its naturality were not found.
- **Layers 3, 4 and 5** are partial.
  - In place: both changes of reference, the conjugate surface, §4.2, §4.3's relator comparison, the unique hyperbolic metric of §4.5, the Douady–Earle extension and the torus `GL₂(ℤ)` action.
  - Missing: `Mod±` as `π₀ Diff` and its action, the polygon model, the Euler number, the developing map and holonomy, Dehn–Nielsen–Baer, the kernel theorem and stabilizers.
- **Layer 7** is partial.
  - In place: the collar crossing bound, common perpendiculars, the trace formula, length finiteness, axis stabilizers and smooth dilatation.
  - Not found: quasiconformal maps, measurable Riemann mapping and Fenchel–Nielsen coordinates.
- **Layer 10** is partial. §10.1 is done, and §10.2 has its group theory.
- **Layers 2, 6, 8, 9 and 11** have no milestone proved.

## The frontier

- **The Fuchsian presentation (§4.5).** The compatible hyperbolic metric exists. What remains is a developing map, built from it through Killing–Hopf, that presents the surface as `ℍ/Γ` with `Γ` discrete and torsion free. That would make §0.5 unconditional.
- **The polygon model (§4.3).** The relator comparison in the free group is done. The `4g`-gon quotient and the two-cell van Kampen adapter that identify the geometric fundamental group with that presentation remain.
- **The marked bijection (§1.2).** Identify the isotopy quotient with marked classes, naturally.
- **The Douady–Earle extension as a diffeomorphism (§5.2).** Show that the interior extension is a real-analytic diffeomorphism extending the boundary map. Dehn–Nielsen–Baer follows by descent.
- **Orientations and the double cover (§0.0c).** Coherent orientations transport along simplicial isomorphisms. What remains is invariance under linear subdivision, then the orientation double cover as a two-sheeted covering.
