<!--tauceti-status:v1 {"roadmap":"TeichmullerGeometry","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"PL approximation, Epstein's theorems, the classification, topological Riemann–Hurwitz, PL-to-topological MCG bijectivity, converse model comparison, §0.5's Fuchsian presentation","state":"partial"},{"id":"Layer 1","remaining":"the bijection of the oriented isotopy quotient with marked classes and its naturality","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Mod± as π₀ Diff (§3.1), the action on Teich(Σ) and its holomorphicity (§3.2), proper discontinuity (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"the polygon model and attaching word, the Euler number and commutator formula, the developing map and uniformizing holonomy (§§4.3–4.5)","state":"partial"},{"id":"Layer 5","remaining":"Douady–Earle as a diffeomorphism, Dehn–Nielsen–Baer, the smooth kernel theorem, mcg_sphere_full and mcg_torus_full, stabilizers","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quasiconformal maps, measurable Riemann mapping, pants decompositions, Fenchel–Nielsen coordinates, Teichmüller's theorem and metric","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"marked regular covers and the deck dictionary (§10.2), the pullback map (§10.3), the open dense theorem (§10.4)","state":"partial"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"d30e2d23618801a0ec79e11ac76ef42c279cc41a43931fc6a1b576f39e981aaa","roadmap":"TeichmullerGeometry","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: TeichmullerGeometry

This file documents the status of the TeichmullerGeometry roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** These sections are complete: the isometry group of `ℍ` with isometry lifting (§0.4a), markings (§0.4), the deck dictionary (§4.2) and the index bound (§10.1). Teichmüller space exists as an open topological quotient of orientation-compatible structures, but it has not yet been identified with marked surfaces. The trivial automorphism kernel (§0.5) is proved only for surfaces already presented as Fuchsian quotients. Layers 2, 6, 8, 9 and 11 have no milestone proved.

### Named results

- **The Hurwitz-type index bound**: in any proper discrete overgroup in `PGL₂(ℝ)`, a genus-`g` surface group has finite index between `2` and `168(g − 1)` ([`isFiniteRelIndex_map_toPGL_and_relIndex_bounds`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/OvergroupIndex.html#Subgroup.isFiniteRelIndex_map_toPGL_and_relIndex_bounds)).
- **The trivial automorphism kernel, conditionally**: a holomorphic automorphism of a closed Riemann surface that is homotopic to the identity is the identity. This assumes that the compatible hyperbolic metric presents the surface as `ℍ/Γ` with `Γ` discrete and torsion free ([`eq_refl_of_homotopic_id_of_hyperbolicQuotient`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/HyperbolicRigidity.html#Diffeomorph.eq_refl_of_homotopic_id_of_hyperbolicQuotient)).
- **Isometry lifting between hyperbolic quotients**: an isometry `ℍ/Γ₁ → ℍ/Γ₂` between quotients by discrete torsion-free groups lifts to an element of `PGL₂(ℝ)` that conjugates `Γ₁` to `Γ₂` ([`exists_pgl_lift`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Quotient.html#IsometryEquiv.exists_pgl_lift)).
- **The canonical hyperbolic metric of a conformal class**: on a closed surface of negative Euler characteristic, two metrics have the same hyperbolic representative exactly when they are conformal ([`hyperbolicRepresentative`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Normalization.html#Bundle.ContMDiffRiemannianMetric.hyperbolicRepresentative)).
- **Marked tori**: normalized tori with ordered period classes are marked-biholomorphic [exactly when their parameters in `ℍ` agree](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/MarkedTorus.html#UpperHalfPlane.exists_biholomorph_preserving_torusPeriodClass_iff).

### Notable definitions and infrastructure

- **Marked surfaces and the Teichmüller quotient.** A [`MarkedRiemannSurface`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Marking.html#TauCeti.MarkedRiemannSurface) pulls its complex structure back to the reference surface. The orientation-compatible structures modulo isotopy form a [quotient](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/AlmostComplex/Pullback/Isotopy/Quotient.html#TauCeti.Manifold.Orientation.AlmostComplexIsotopyQuotient) whose projection is open, and every positive structure is realized by a marked surface. Together these are the two halves of §1.2's bijection.
- **The Douady–Earle extension.** The [interior extension](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/UnitDisc/DouadyEarle.html#Homeomorph.douadyEarle) of a circle homeomorphism is natural under disc automorphisms and complex conjugation. That naturality is what lets §5.2 descend boundary maps to surface diffeomorphisms.
- **Pointwise dilatation.** The chart-independent [dilatation](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Dilatation.html#Function.pointwiseDilatation) of a `C¹` map between Riemann surfaces is attained on compact sources. It supplies the quantity that Teichmüller's extremal problem minimizes, at least for smooth maps.

### Roadmap coverage

- **Layer 0** is partial. Done: PL structures, branched covers with their degree, the topological and PL mapping class groups, the half-space model, invariance of the boundary in §0.0b's form, §0.4a and §0.4. §0.5 is proved apart from its Fuchsian-presentation hypothesis. Toward Riemann–Hurwitz there is the Euler characteristic of a punctured surface, but not the formula. PL approximation, Epstein's theorems beyond a planar disc-filling step, the classification, the bijectivity of the PL-to-topological map and the converse model comparison were not found.
- **Layer 1** is partial. Both constructions, the oriented subspace and the open quotient map are in place. The packaged bijection with marked classes and its naturality were not found.
- **Layers 3, 4 and 5** are partial. They have the change of reference and the conjugate surface, §4.2 and the conformal hyperbolic metric, and the Douady–Earle extension with the torus `GL₂(ℤ)` action. Missing are `Mod±` as `π₀ Diff` and its action, the polygon model, the Euler number and holonomy, Dehn–Nielsen–Baer, the kernel theorem and stabilizers.
- **Layer 7** is partial. It has the collar crossing bound, trace formula, length finiteness, axis stabilizers, a seam-lift displacement bound, the constant Beltrami equation, smooth dilatation and path modulus. Quasiconformal maps, measurable Riemann mapping, pants decompositions and Fenchel–Nielsen coordinates were not found.
- **Layer 10** is partial: §10.1 is done, and §10.2 has its group theory.
- **Layers 2, 6, 8, 9 and 11** have no milestone proved.

## The frontier

- **The marked bijection (§1.2).** What remains is to identify the oriented isotopy quotient with marked classes, combining the marking embedding with isothermal realization, and to prove naturality under orientation-preserving diffeomorphisms.
- **The Fuchsian presentation (§4.5).** §0.5 needs only that a closed hyperbolic surface is `ℍ/Γ` for a discrete torsion-free `Γ`, which goes through the developing map. No Killing–Hopf statement was found in the tree.
- **The Douady–Earle extension as a diffeomorphism (§5.2).** It remains to show that the interior extension is a real-analytic diffeomorphism of the open disc that extends continuously to the boundary map. Dehn–Nielsen–Baer follows from that by descent.
- **Topological Riemann–Hurwitz (§0.0g).** The punctured Euler characteristic and vertex placement are in place. Lifting a triangulation through the branched cover and counting faces is what remains.
- **Quasiconformal maps (§7.4).** The Sobolev definition, chart invariance and the composition laws are missing, and so is the measurable Riemann mapping theorem beyond constant coefficients.
