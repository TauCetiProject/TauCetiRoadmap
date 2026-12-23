<!--tauceti-status:v1 {"roadmap":"Orbifolds","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"generalized maps and the bibundle comparison (§1.2), weak fibre products (§1.3), slice independence (§1.4), the collared corner carrier (§1.6)","state":"partial"},{"id":"Layer 2","remaining":"retained-arrow atlas, connection averaging, frame bundles, Morita independence of the coarse diffeology, kernel conjugation and monodromy","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"orbibundle operations and connections, fat-thin and diagonal comparisons, local contractibility, rational comparison, represented bundle, Chern-Weil","state":"partial"},{"id":"Layer 5","remaining":"orientation line, Morita invariance of the weighted integral, Stokes on collared domains, local homology, duality and Thom classes","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"weighted class and characteristic classes of the trivial gerbe, the effective-reduction integral comparison, Fuchsian and complex-domain comparisons","state":"partial"}],"readme_sha":"05bce4b15898e10683affdaeced752036c2191894b2a3905e7360f85702e1f0a","roadmap":"Orbifolds","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: Orbifolds

This file documents the status of the Orbifolds roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the local theory is in place: linear charts that keep every arrow, effective reduction with its face statement, and proper étale presentations as a bundled class that includes slice presentations of proper actions. Orbibundles, a weighted integral with a chart formula, and two paracompact classifying-space models also exist. Still open: atlases (§2.2), generalized maps, the collared corner carrier, the classifying-space comparisons, duality, triangulations (Layer 3) and the laws of Layer 6.

### Named results

- **The retained-arrow linear chart**: near any object of a Hausdorff proper étale groupoid, the groupoid is its finite isotropy group acting linearly on an invariant ball. The chart is fully faithful and keeps every arrow ([`exists_linear_ball_isotropy_chart`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/Linearization.html#TauCeti.exists_linear_ball_isotropy_chart)).
- **Effective reduction is again proper étale**: the [effective quotient](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/Groupoid/Effective/Basic.html#TauCeti.EffectiveQuotient) has the same coarse space and a [proper source–target map](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/Groupoid/Effective/Topology.html#TauCeti.EffectiveQuotient.isProperMap_source_target), and the order of the ineffective kernel is [locally constant](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/IneffectiveKernel.html#TauCeti.isLocallyConstant_card_ineffectiveKernel).
- **Moerdijk's closure under essential equivalence**: an étale Lie groupoid with Hausdorff arrows is proper étale if some proper étale groupoid maps onto it by a full, topologically essentially surjective functor ([`isProperEtaleGroupoid_of_isTopologicallyEssSurj`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/Proper/Constructions.html#CategoryTheory.Functor.isProperEtaleGroupoid_of_isTopologicallyEssSurj)).
- **Slice presentations of proper actions**: if the slice map `(h, y) ↦ h • σ(y)` is a local diffeomorphism, then the pullback of the action groupoid along the slice is [proper étale](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/Proper/Slice.html#CategoryTheory.InducedCategory.isProperEtaleGroupoid_of_isLocalDiffeomorph_smul). Its principal bundle `X × G` is a [bibundle](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/Proper/Slice/Bibundle.html#TauCeti.GroupoidAction.isBibundle_sliceBundleProj_sliceBundleMap) to `G ⋉ M`, with both groupoids acting principally and smoothly.
- **The weighted integral and its chart formula**: integrating `c · ω` gives [the same value for every cutoff](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/WeightedIntegral/Basic.html#TauCeti.Quiver.integralTopForm_smul_eq_of_isCutoff). On a chart, the [weighted integral](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/WeightedIntegral/Basic.html#TauCeti.Quiver.weightedIntegral) is `|G|⁻¹` times the integral of the pulled-back form ([`weightedIntegral_eq_inv_natCard_mul_integralTopForm_mpullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/WeightedIntegral/Basic.html#TauCeti.Quiver.weightedIntegral_eq_inv_natCard_mul_integralTopForm_mpullback)). On free quotients it is the orbit-manifold integral.

### Notable definitions and infrastructure

- **Proper étale Lie groupoids** ([`IsProperEtaleGroupoid`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/Proper/Basic.html#TauCeti.IsProperEtaleGroupoid)): the bundled presentation class. It is closed under open restriction, products and local-diffeomorphism pullback, and it contains finite actions and slice presentations.
- **Orbibundles** ([`Orbibundle`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Category/Orbibundle.html#TauCeti.Orbibundle)): vector bundles on the objects with a smooth, coherent action of the arrows, with invariant sections and fibre isotropy representations.
- **The fat and thin classifying spaces** ([`fatClassifyingSpace`](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/Nerve.html#TauCeti.fatClassifyingSpace), [`thinClassifyingSpace`](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/ThinClassifyingSpace.html#TauCeti.thinClassifyingSpace)): both are paracompact and are joined by a [comparison map](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/ThinClassifyingSpace.html#TauCeti.fatToThinClassifyingSpace). That map is so far only known to be a quotient map.

### Roadmap coverage

**Layer 1** is partial.
- §1.1 is done in substance.
- §1.2 has coarse spaces and [composable coarse homeomorphisms along refinements](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/Functor/IsomorphismClasses.html#CategoryTheory.Functor.isomorphismClassesHomeomorph_comp), but no generalized maps or bibundle comparison.
- §1.4 has the slice presentation and its bibundle, but not independence of the slices.
- §1.5 has the topological action groupoids.
- §1.6 has only corner domains, faces and box functions, with no collars.
- §1.3 is untouched.

**Layer 2** is partial.
- §§2.1 and 2.3 are done, except for the conjugation and monodromy of the kernel groups.
- §2.4 has the finite and cutoff contractions but no connection averaging.
- §2.5 has only injectivity of tangent representations.
- §2.6 has linear quotient charts and products of quotient diffeologies, but not Morita independence or the Eltschig comparison.
- §2.2 is untouched.

**Layer 4** is partial.
- §4.1 has the orbibundle carrier, but not its operations or connections.
- §4.2 has invariant forms, with descent for slice presentations.
- §4.3 is in place.
- §4.9a has paracompactness, but not local contractibility.
- Still missing: the fat–thin and diagonal comparisons, the rational comparison, §4.7 and §4.8.

**Layer 5** is partial. Only §5.1 has begun: it has the finite weight formula, the isotropy-index formula and the cutoff-defined weighted integral with its chart formula. It has no orientation line and no Morita invariance.

**Layer 7** is partial: manifolds, finite quotients and the trivial gerbe have kernels, effective reductions and the sign check.

**Layers 3 and 6** are untouched.

## The frontier

- **The retained-arrow atlas (§2.2)**: overlap-arrow torsors, the presenting groupoid, and its Morita comparison with the presentation.
- **Generalized maps (§1.2)**: refinement spans and principal bibundles on the bundled class, with coarse maps compatible with composition. Independence of the slices in §1.4 waits on these refinement laws.
- **Weighted integration (§5.1)**: the orientation line, the Morita invariance of the integral, and its product and Fubini formulas. §7.3's comparison `∫_effective = k · ∫_full` needs these too.
- **The fat–thin and diagonal comparisons (§4.9)**: prove that the existing quotient map from the fat model to the thin model is an equivalence, prove local contractibility, and build the diagonal singular model.
- **The collared corner carrier (§1.6)**: collars, quadrant charts and NDR data on the corner domains; Stokes (§5.2) and §4.4a wait on it.
