<!--tauceti-status:v1 {"roadmap":"TeichmullerGeometry","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"PL approximation, Epstein's theorems, the classification, topological Riemann–Hurwitz, PL-to-topological MCG bijectivity, converse model comparison, §0.5's Fuchsian presentation","state":"partial"},{"id":"Layer 1","remaining":"𝒥(Σ) as a topological subspace, the quotient topology on Teich(Σ), and the stated bijection with marked classes and its naturality","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Mod± as π₀ Diff (§3.1), the action on Teich(Σ) and its holomorphicity (§3.2), proper discontinuity (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"the polygon model and attaching word, the Euler number and commutator formula, the developing map and uniformizing holonomy (§§4.3–4.5)","state":"partial"},{"id":"Layer 5","remaining":"Douady–Earle as a diffeomorphism, Dehn–Nielsen–Baer, the smooth kernel theorem, mcg_sphere_full and mcg_torus_full, stabilizers","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quasiconformal maps, measurable Riemann mapping, pants decompositions, Fenchel–Nielsen coordinates, Teichmüller's theorem and metric","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"marked regular covers and the deck dictionary (§10.2), the pullback map (§10.3), the open dense theorem (§10.4)","state":"partial"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"d30e2d23618801a0ec79e11ac76ef42c279cc41a43931fc6a1b576f39e981aaa","roadmap":"TeichmullerGeometry","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: TeichmullerGeometry

This file documents the status of the TeichmullerGeometry roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Complete sections: the isometry group of `ℍ` with isometry lifting (§0.4a), markings (§0.4), the deck dictionary (§4.2) and the index bound (§10.1). The trivial automorphism kernel (§0.5) is proved for surfaces already presented as Fuchsian quotients. Layer 1's marked quotient has no topology yet. Layers 2, 6, 8, 9 and 11 have no milestone proved.

### Named results

- **The Hurwitz-type index bound**: in any proper discrete overgroup in `PGL₂(ℝ)`, a genus-`g` surface group has finite index between `2` and `168(g − 1)` ([`isFiniteRelIndex_map_toPGL_and_relIndex_bounds`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/OvergroupIndex.html#Subgroup.isFiniteRelIndex_map_toPGL_and_relIndex_bounds)).
- **The trivial automorphism kernel, conditionally**: a holomorphic automorphism of a closed Riemann surface that is homotopic to the identity is the identity, provided the compatible hyperbolic metric presents the surface as `ℍ/Γ` with `Γ` discrete and torsion free ([`eq_refl_of_homotopic_id_of_hyperbolicQuotient`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/HyperbolicRigidity.html#Diffeomorph.eq_refl_of_homotopic_id_of_hyperbolicQuotient)).
- **Isometry lifting between hyperbolic quotients**: an isometry `ℍ/Γ₁ → ℍ/Γ₂` of quotients by discrete torsion-free groups lifts to an element of `PGL₂(ℝ)` that conjugates `Γ₁` to `Γ₂` ([`exists_pgl_lift`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Quotient.html#IsometryEquiv.exists_pgl_lift)).
- **The canonical hyperbolic metric of a conformal class**: on a closed surface of negative Euler characteristic, two metrics have the same hyperbolic representative exactly when they are conformal, and the choice is natural under pullback ([`hyperbolicRepresentative`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Normalization.html#Bundle.ContMDiffRiemannianMetric.hyperbolicRepresentative)).
- **Marked tori**: normalized tori with ordered period classes are marked-biholomorphic [exactly when their parameters in `ℍ` agree](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/MarkedTorus.html#UpperHalfPlane.exists_biholomorph_preserving_torusPeriodClass_iff).

### Notable definitions and infrastructure

- **Marked Riemann surfaces and the isotopy quotient.** A [`MarkedRiemannSurface`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Marking.html#TauCeti.MarkedRiemannSurface) pulls its complex structure back to the reference surface. This [embeds marked classes](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Marking/AlmostComplexIsotopyQuotient.html#TauCeti.MarkedRiemannSurface.toAlmostComplexIsotopyQuotient) into almost complex structures modulo isotopy, and isothermal charts [realize every positive structure](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/IsothermalMarking.html#TauCeti.MarkedRiemannSurface.ofSmoothAlmostComplexStructure).
- **The Douady–Earle extension.** The [interior extension](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/UnitDisc/DouadyEarle.html#Homeomorph.douadyEarle) of a circle homeomorphism is natural under disc automorphisms and complex conjugation. That naturality is what lets §5.2 descend boundary maps to surface diffeomorphisms.
- **Topological and PL mapping class groups.** [`MappingClassGroupFull`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Isotopy/MappingClassGroup.html#TauCeti.MappingClassGroupFull) will carry Dehn–Nielsen–Baer and the sphere and torus computations. [`MappingClassGroupPL`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Isotopy/MappingClassGroup/PL.html#TauCeti.MappingClassGroupPL) maps to it.

### Roadmap coverage

- **Layer 0** is partial. Done: PL structures, branched covers, both mapping class groups, the half-space model, invariance of the boundary in §0.0b's form, §0.4a and §0.4. §0.5 is proved apart from its Fuchsian-presentation hypothesis. For Epstein's theorems (§0.0d), only a planar disc-filling step is present. PL approximation, the classification, topological Riemann–Hurwitz, bijectivity of the PL-to-topological map and the converse model comparison were not found.
- **Layer 1** is partial. Both constructions and the isotopy relation are there. `𝒥(Σ)` as a topological subspace, the quotient topology on `Teich(Σ)`, and the stated bijection with its naturality were not found.
- **Layer 3** is partial: it has the change of reference and the conjugate surface, but not `Mod±` as `π₀ Diff`, the action or proper discontinuity.
- **Layer 4** is partial. §4.2 is done, and §4.5 has the conformal hyperbolic metric but not the developing map or holonomy. The polygon model and the Euler number are missing.
- **Layer 5** is partial. It has the interior Douady–Earle extension and its naturality, and for the torus the `GL₂(ℤ)` action realizing every automorphism of homology. Dehn–Nielsen–Baer, the kernel theorem, the sphere and torus mapping class groups and stabilizers are missing.
- **Layer 7** is partial. It has the crossing bound, trace formula, length finiteness, common perpendiculars, cyclic annular quotients, the constant Beltrami equation and the [modulus of a path family](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Basic.html#TauCeti.pathModulus). Quasiconformal maps, measurable Riemann mapping, pants decompositions and Fenchel–Nielsen coordinates were not found.
- **Layer 10** is partial: §10.1 is done, and §10.2 has its group theory.
- **Layers 2, 6, 8, 9 and 11** have no milestone proved.

## The frontier

- **The Fuchsian presentation (§4.5).** §0.5 now only needs a closed hyperbolic surface to be identified with `ℍ/Γ` for a discrete torsion-free `Γ`, through the Killing–Hopf theorem and the developing map. No Killing–Hopf statement was found in the tree.
- **Teichmüller space as a topological quotient (§1.2).** What remains is the subspace of orientation-compatible structures, the quotient topology with an open quotient map, and the bijection with marked classes, natural under diffeomorphisms.
- **The Douady–Earle extension as a diffeomorphism (§5.2).** What remains is to show that the interior extension is a real-analytic diffeomorphism of the open disc extending continuously to the boundary map. The descent to Dehn–Nielsen–Baer follows.
- **The torus mapping class group (§5.4a).** `mcg_torus_full` needs homotopy to imply isotopy, which waits on Epstein's theorem (§0.0d). The sphere case has not landed.
- **Marked regular covers (§10.2).** The next step is the regular cover attached to a bounded-index normal subgroup, with its genus, its deck group and the outer-action identity.
