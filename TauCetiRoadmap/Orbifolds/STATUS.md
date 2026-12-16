<!--tauceti-status:v1 {"roadmap":"Orbifolds","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"bibundle comparison and generalized maps, weak fibre products, Morita bibundle and slice independence for §1.4, collared corner carrier","state":"partial"},{"id":"Layer 2","remaining":"retained-arrow atlas, connection averaging, frame bundles, Morita independence of the coarse diffeology, kernel conjugation and monodromy","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"orbibundle operations and connections, fat-thin and diagonal comparisons, local contractibility, rational comparison, represented bundle, Chern-Weil","state":"partial"},{"id":"Layer 5","remaining":"orientation line, Morita invariance of the weighted integral, Stokes on collared domains, local homology, duality and Thom classes","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"weighted class and characteristic classes of the trivial gerbe, the effective-reduction integral comparison, Fuchsian and complex-domain comparisons","state":"partial"}],"readme_sha":"05bce4b15898e10683affdaeced752036c2191894b2a3905e7360f85702e1f0a","roadmap":"Orbifolds","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: Orbifolds

This file documents the status of the Orbifolds roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The local theory is largely in place: retained-arrow linear charts, effective reduction with its face statement, and proper étale presentations as a bundled class with their closure properties, now including slice presentations of proper actions. First versions of orbibundles and of a global weighted integral exist, and both classifying-space models are paracompact. Atlases (§2.2), generalized maps, the collared corner carrier, the classifying-space comparisons, duality, triangulations (Layer 3) and the laws of Layer 6 are still open.

### Named results

- **The retained-arrow linear chart**: near any object of a Hausdorff proper étale groupoid, the groupoid is its finite isotropy group acting linearly on an invariant ball. The chart is fully faithful and keeps every arrow ([`exists_linear_ball_isotropy_chart`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/Linearization.html#TauCeti.exists_linear_ball_isotropy_chart)).
- **Effective reduction is again a proper étale groupoid**: the [effective quotient](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/Groupoid/Effective/Basic.html#TauCeti.EffectiveQuotient) has the same coarse space and a [proper source–target map](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/Groupoid/Effective/Topology.html#TauCeti.EffectiveQuotient.isProperMap_source_target). The order of the ineffective kernel is [locally constant](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/IneffectiveKernel.html#TauCeti.isLocallyConstant_card_ineffectiveKernel).
- **Proper étaleness is invariant under essential equivalence**: an étale Lie groupoid with Hausdorff arrows that receives a full, topologically essentially surjective functor from a proper étale groupoid is itself proper étale. This is Moerdijk's closure statement, in functor form ([`isProperEtaleGroupoid_of_isTopologicallyEssSurj`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/Proper/Constructions.html#CategoryTheory.Functor.isProperEtaleGroupoid_of_isTopologicallyEssSurj)).
- **Slice presentations of proper actions**: if a Lie group acts properly and the slice map `(h, y) ↦ h • σ(y)` is a local diffeomorphism, then the pullback of the action groupoid along the slice is a proper étale Lie groupoid ([`isProperEtaleGroupoid_of_isLocalDiffeomorph_smul`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/Proper/Slice.html#CategoryTheory.InducedCategory.isProperEtaleGroupoid_of_isLocalDiffeomorph_smul)). Its arrows [act smoothly](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/Proper/Slice/PrincipalBundle.html#TauCeti.isLieGroupoidAction_inducedActionCategoryProd) on the principal bundle `X × G`.
- **The weighted integral is independent of the cutoff**: for an étale groupoid with proper source–target map, integrating `c · ω` over the objects gives the same value for every cutoff function `c` ([`integralTopForm_smul_eq_of_isCutoff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/WeightedIntegral.html#TauCeti.Quiver.integralTopForm_smul_eq_of_isCutoff)). So the [weighted integral](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/WeightedIntegral.html#TauCeti.Quiver.weightedIntegral) is well defined and linear.

### Notable definitions and infrastructure

- **Proper étale Lie groupoids** ([`IsProperEtaleGroupoid`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/Proper/Basic.html#TauCeti.IsProperEtaleGroupoid)): the bundled presentation class. It is closed under open restriction, products and local-diffeomorphism pullback, and contains finite actions and slice presentations.
- **Orbibundles** ([`Orbibundle`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Category/Orbibundle.html#TauCeti.Orbibundle)): vector bundles on the objects with a smooth, coherent action of the arrows, together with invariant sections and fibre isotropy representations. They already verify §4.1's sign-representation check.
- **The fat and thin classifying spaces** ([`fatClassifyingSpace`](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/Nerve.html#TauCeti.fatClassifyingSpace), [`thinClassifyingSpace`](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/ThinClassifyingSpace.html#TauCeti.thinClassifyingSpace)): the two realizations that §§4.3 and 4.9 compare. Both are paracompact, and a [comparison map](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/ThinClassifyingSpace.html#TauCeti.fatToThinClassifyingSpace) joins them, so far only known to be a quotient map.

### Roadmap coverage

**Layer 1** is partial. §1.1 is done in substance. §1.2 has coarse spaces and the open-cover groupoid but no bibundle comparison. §1.4 has the slice presentation and its principal bundle, but not the Morita bibundle to `G ⋉ M` or independence of the slices. §1.5 has the topological action groupoids, continuous intertwining maps and base change along functors. §1.6 has only corner domains and faces, without collars or quadrant charts. §1.3 is untouched.

**Layer 2** is partial. §§2.1 and 2.3 are done, except for the conjugation and monodromy of the kernel groups. §2.4 has the finite and cutoff contractions but no connection averaging. §2.5 has only injectivity of tangent representations. §2.6 has linear quotient charts, products of quotient diffeologies, and inductions and subductions induced by functors that are local diffeomorphisms on objects. Morita independence and the Eltschig comparison are missing. §2.2 is untouched.

**Layer 4** is partial. §4.1 has the orbibundle carrier without its operations or connections, §4.2 has invariant forms, §4.3 is in place, and §4.9a has paracompactness but not local contractibility. The fat–thin equivalence, the diagonal model, the rational comparison, §4.7 and §4.8 are missing.

**Layer 5** is partial. §5.1 has the finite weight formula, the isotropy-index formula and the cutoff-defined weighted integral, but no orientation line and no Morita invariance.

**Layer 7** is partial: manifolds, finite quotients and the trivial gerbe have kernels, effective reductions and the orbibundle sign check.

**Layers 3 and 6** are untouched.

## The frontier

- **The retained-arrow atlas (§2.2)**: overlap-arrow torsors, the presenting groupoid, and its Morita comparison with the original presentation.
- **Generalized maps (§1.2)**: refinement spans and principal bibundles on the bundled class, with coarse maps compatible with composition.
- **Weighted integration (§5.1)**: the orientation line, `∫_[*/K] 1 = 1/|K|` for the cutoff-defined integral, and its Morita invariance, product and Fubini formulas.
- **The fat–thin and diagonal comparisons (§4.9)**: prove that the existing quotient map from the fat to the thin model is an equivalence, and build the diagonal singular model.
- **The collared corner carrier (§1.6)**: collars, quadrant charts and NDR data on the existing corner domains. Stokes (§5.2) and §4.4a wait on it.
