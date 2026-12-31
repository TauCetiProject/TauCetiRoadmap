<!--tauceti-status:v1 {"roadmap":"TeichmullerGeometry","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"PL approximation and polygonal Schoenflies, Epstein's theorems, the classification, topological Riemann–Hurwitz, PL-to-topological MCG bijectivity, §0.5's Fuchsian presentation","state":"partial"},{"id":"Layer 1","remaining":"the bijection of the oriented isotopy quotient with marked classes and its naturality","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Mod± as π₀ Diff (§3.1), the action on Teich(Σ) and its holomorphicity (§3.2), proper discontinuity (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"the polygon model and attaching word, the Euler number and commutator formula, the developing map and uniformizing holonomy (§§4.3–4.5)","state":"partial"},{"id":"Layer 5","remaining":"Douady–Earle as a diffeomorphism, Dehn–Nielsen–Baer, the smooth kernel theorem, mcg_sphere_full and mcg_torus_full, stabilizers","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quasiconformal maps, measurable Riemann mapping, pants decompositions, Fenchel–Nielsen coordinates, Teichmüller's theorem and metric","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"marked regular covers and the deck dictionary (§10.2), the pullback map (§10.3), the open dense theorem (§10.4)","state":"partial"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"d30e2d23618801a0ec79e11ac76ef42c279cc41a43931fc6a1b576f39e981aaa","roadmap":"TeichmullerGeometry","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: TeichmullerGeometry

This file documents the status of the TeichmullerGeometry roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §0.4a, §0.4, §4.2 and §10.1 are complete. Every closed Riemann surface of negative Euler characteristic has its unique conformal hyperbolic metric. Teichmüller space exists as an open topological quotient of orientation-compatible structures, but it has not been identified with marked surfaces. The trivial automorphism kernel (§0.5) still assumes a Fuchsian presentation of the surface. No milestone in Layers 2, 6, 8, 9 or 11 has been proved.

### Named results

- **The hyperbolic metric of a Riemann surface.** A compact connected Riemann surface of negative Euler characteristic has [exactly one hyperbolic metric compatible with its complex structure](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Hyperbolic/Metric.html#TauCeti.RiemannSurface.existsUnique_hyperbolicMetric_compatible). On the metric side, two metrics have the same [hyperbolic representative](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Normalization.html#Bundle.ContMDiffRiemannianMetric.hyperbolicRepresentative) exactly when they are conformal.
- **The trivial automorphism kernel, conditionally.** A holomorphic automorphism of a closed Riemann surface that is homotopic to the identity [is the identity](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Hyperbolic/Rigidity.html#Diffeomorph.eq_refl_of_homotopic_id_of_hyperbolicQuotient). This assumes that the hyperbolic metric presents the surface as `ℍ/Γ`, with `Γ` discrete and torsion free.
- **Isometry lifting between hyperbolic quotients.** An isometry between quotients of `ℍ` by discrete torsion-free groups [lifts to an element of `PGL₂(ℝ)`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Quotient.html#IsometryEquiv.exists_pgl_lift) that conjugates one group to the other.
- **The Hurwitz-type index bound.** In any proper discrete overgroup in `PGL₂(ℝ)`, a genus-`g` surface group has [finite index between `2` and `168(g − 1)`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/OvergroupIndex.html#Subgroup.isFiniteRelIndex_map_toPGL_and_relIndex_bounds).
- **Schoenflies for maps of Jordan curves.** A homeomorphism between two planar Jordan curves [extends to a homeomorphism of the plane](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Jordan/Schoenflies.html#Homeomorph.exists_homeomorph_jordanCurve_eq) that respects their insides.

### Notable definitions and infrastructure

- **Marked surfaces and the Teichmüller quotient.** A [`MarkedRiemannSurface`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Marking.html#TauCeti.MarkedRiemannSurface) pulls its complex structure back to the reference surface. The orientation-compatible structures modulo isotopy form a [quotient](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/AlmostComplex/Pullback/Isotopy/Quotient.html#TauCeti.Manifold.Orientation.AlmostComplexIsotopyQuotient) with an open projection. Marked classes embed into this quotient, and every structure in it is realized by some marked surface.
- **Orientation-reversing change of reference.** Marked classes can be [moved along an orientation-reversing diffeomorphism](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Marking/Conjugate.html#Diffeomorph.changeReferenceReversing) by passing to the conjugate surface. This is the antiholomorphic coset of §3.2's action, given on marked classes.
- **The Douady–Earle extension.** The [interior extension](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/UnitDisc/DouadyEarle.html#Homeomorph.douadyEarle) of a circle homeomorphism is natural under disc automorphisms and complex conjugation. §5.2's descent needs exactly that naturality.

### Roadmap coverage

- **Layer 0** is partial.
  - Done: PL structures, branched covers with their degree, the topological and PL mapping class groups, the half-space model, invariance of the boundary, §0.4a and §0.4.
  - Now also in place: the boundary-component count and orientability, both homeomorphism invariant; compatibility of PL structures with the smooth structure, carried along diffeomorphisms; the Schoenflies extension of curve homeomorphisms; and the fibre count behind Riemann–Hurwitz.
  - Not found in the tree: PL approximation, polygonal Schoenflies, Epstein's theorems beyond arcs in a disc, the classification, topological Riemann–Hurwitz, and bijectivity of the PL-to-topological map.
  - §0.5 is proved apart from its Fuchsian-presentation hypothesis.
- **Layer 1** is partial. The oriented subspace and the open quotient map are in place. The bijection with marked classes and its naturality were not found.
- **Layers 3, 4 and 5** are partial.
  - They have both changes of reference, the conjugate surface, §4.2, the unique conformal hyperbolic metric of §4.5, the Douady–Earle extension and the torus `GL₂(ℤ)` action.
  - Missing: `Mod±` as `π₀ Diff` and its action, the polygon model, the Euler number, the developing map and holonomy, Dehn–Nielsen–Baer, the kernel theorem and stabilizers.
- **Layer 7** is partial. It has the collar crossing bound, the trace formula, length finiteness, axis stabilizers and smooth dilatation. Quasiconformal maps, measurable Riemann mapping and Fenchel–Nielsen coordinates were not found.
- **Layer 10** is partial. §10.1 is done, and §10.2 has its group theory.
- **Layers 2, 6, 8, 9 and 11** have no milestone proved.

## The frontier

- **The Fuchsian presentation (§4.5).** The unique compatible hyperbolic metric now exists. What remains is a developing map, built from that metric through Killing–Hopf, that presents the surface as `ℍ/Γ` for a discrete torsion-free `Γ`. It would make §0.5 unconditional.
- **The marked bijection (§1.2).** Identify the isotopy quotient with marked classes, and prove that the identification is natural.
- **The Douady–Earle extension as a diffeomorphism (§5.2).** Show that the interior extension is a real-analytic diffeomorphism extending the boundary map. Dehn–Nielsen–Baer then follows by descent.
- **Topological Riemann–Hurwitz (§0.0g).** The weighted fibre count is in place. What remains is lifting a triangulation through the branched cover and counting faces.
- **Polygonal Schoenflies and PL approximation (§0.0a).** The topological Schoenflies extension exists, but §0.0a needs the PL extension between simple polygons, general position and the approximation theorem.
