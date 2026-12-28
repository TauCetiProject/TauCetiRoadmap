<!--tauceti-status:v1 {"roadmap":"Orbifolds","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"refinement spans vs bibundles and generalized maps (§1.2), weak fibre products (§1.3), slice independence (§1.4), the collared corner carrier (§1.6)","state":"partial"},{"id":"Layer 2","remaining":"retained-arrow atlas, connection averaging, the frame bundle and its quotient, Morita independence of the coarse diffeology, kernel monodromy","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"orbibundle tensor operations, pullbacks and connections, fat-thin and diagonal comparisons, local contractibility, rational comparison, represented bundle, Chern-Weil","state":"partial"},{"id":"Layer 5","remaining":"orientation line, Morita invariance of the weighted integral, Stokes on collared domains, local homology, duality and Thom classes","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"weighted class and characteristic classes of the trivial gerbe, the effective-reduction integral comparison, Fuchsian and complex-domain comparisons","state":"partial"}],"readme_sha":"05bce4b15898e10683affdaeced752036c2191894b2a3905e7360f85702e1f0a","roadmap":"Orbifolds","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: Orbifolds

This file documents the status of the Orbifolds roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the local theory is in place: retained-arrow linear charts, effective reduction, and proper étale presentations as a bundled class. Orbibundles now have invariant metrics, and there are a weighted integral and two paracompact classifying-space models. Still open are atlases (§2.2), generalized maps, frame bundles, the collared corner carrier, the classifying-space comparisons, duality, triangulations (Layer 3) and the laws of Layer 6.

### Named results

- **The retained-arrow linear chart** — near any object of a Hausdorff proper étale groupoid, the groupoid is its finite isotropy group acting linearly on an invariant ball, through a fully faithful chart that keeps every arrow ([`exists_linear_ball_isotropy_chart`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/Linearization.html#TauCeti.exists_linear_ball_isotropy_chart)).
- **Effective reduction is again proper étale** — the [effective quotient](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/Groupoid/Effective/Basic.html#TauCeti.EffectiveQuotient) has the same coarse space and a [proper source–target map](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/Groupoid/Effective/Topology.html#TauCeti.EffectiveQuotient.isProperMap_source_target), and the order of the ineffective kernel is [locally constant](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/IneffectiveKernel.html#TauCeti.isLocallyConstant_card_ineffectiveKernel).
- **Moerdijk's closure under essential equivalence** — an étale Lie groupoid with Hausdorff arrows is proper étale if a proper étale groupoid maps onto it by a full, topologically essentially surjective functor ([`isProperEtaleGroupoid_of_isTopologicallyEssSurj`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/Proper/Constructions.html#CategoryTheory.Functor.isProperEtaleGroupoid_of_isTopologicallyEssSurj)).
- **Orbifolds carry Riemannian metrics** — every proper étale Lie groupoid has a smooth metric on its objects for which every arrow acts isometrically on tangent vectors ([`exists_contMDiffRiemannianMetric_inner_tangent_act`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Category/Orbibundle/Tangent.html#TauCeti.IsProperEtaleGroupoid.exists_contMDiffRiemannianMetric_inner_tangent_act)). Cutoff averaging gives [every orbibundle an invariant metric](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Category/Orbibundle/Metric.html#TauCeti.Orbibundle.exists_contMDiffRiemannianMetric_inner_act_act).
- **The weighted integral and its chart formula** — integrating `c · ω` gives [the same value for every cutoff](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/WeightedIntegral/Basic.html#TauCeti.Quiver.integralTopForm_smul_eq_of_isCutoff), and on a chart the weighted integral is `|G|⁻¹` times the integral of the pulled-back form ([`weightedIntegral_eq_inv_natCard_mul_integralTopForm_mpullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/WeightedIntegral/Basic.html#TauCeti.Quiver.weightedIntegral_eq_inv_natCard_mul_integralTopForm_mpullback)).

### Notable definitions and infrastructure

- **Proper étale Lie groupoids** ([`IsProperEtaleGroupoid`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Etale/Proper/Basic.html#TauCeti.IsProperEtaleGroupoid)) — the bundled presentation class. It is closed under open restriction, products and local-diffeomorphism pullback, and it contains finite actions and slice presentations.
- **Orbibundles and the tangent orbibundle** ([`Orbibundle`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Category/Orbibundle.html#TauCeti.Orbibundle), [`Orbibundle.tangent`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Category/Orbibundle/Tangent.html#TauCeti.Orbibundle.tangent)) — vector bundles on the objects with a coherent smooth action of the arrows. In the tangent case an isotropy arrow acts trivially [exactly when it is ineffective](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Category/Orbibundle/Tangent.html#TauCeti.IsProperEtaleGroupoid.tangent_act_eq_id_iff), which is what §2.5 needs for a free effective action on frames.
- **The fat and thin classifying spaces** ([`fatClassifyingSpace`](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/Nerve.html#TauCeti.fatClassifyingSpace), [`thinClassifyingSpace`](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/ThinClassifyingSpace.html#TauCeti.thinClassifyingSpace)) — both are paracompact. The [comparison map](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/ThinClassifyingSpace.html#TauCeti.fatToThinClassifyingSpace) between them is so far only known to be a quotient map.

### Roadmap coverage

- **Layer 1** is partial. §1.1 and §1.5 are done in substance.
  - §1.2 has coarse spaces and coarse homeomorphisms along refinements, but no comparison of refinement spans with bibundles and no generalized maps.
  - §1.4 has the slice presentation and its bibundle, but not independence of the slices.
  - §1.6 has corner domains and faces, but no collars.
  - §1.3 is untouched.
- **Layer 2** is partial.
  - §2.1 and §2.3 are done, including [conjugation of the kernels along arrows](https://taucetiproject.org/docs/TauCeti/Topology/CategoryTheory/Groupoid/Effective/Basic.html#TauCeti.autMulEquivOfIso_mem_ineffectiveKernel_iff), but not their monodromy.
  - §2.4 has the finite and cutoff contractions and invariant metrics, but no connection averaging.
  - §2.5 has the invariant metric and kernel detection, but not the frame bundle or its quotient.
  - §2.6 has linear quotient charts and products, but not Morita independence.
  - §2.2 is untouched.
- **Layer 4** is partial.
  - §4.1 has the carrier, the tangent orbibundle and metrics, but no tensor operations, pullbacks or connections.
  - §4.2 and §4.3 are in place.
  - §4.9a has paracompactness, but not local contractibility.
  - The fat–thin, diagonal and rational comparisons, §4.7 and §4.8 are missing.
- **Layer 5** is partial: only §5.1 has begun, and it has no orientation line or Morita invariance.
- **Layer 7** is partial: it covers manifolds, finite quotients and the trivial gerbe.
- **Layers 3 and 6** are untouched.

## The frontier

- **Frame bundles (§2.5)** — the invariant metric and the tangent kernel statement are now in place. What remains is the orthonormal frame bundle, the free proper action of the effective reduction on it, the quotient manifold `F_n` with its `O(n)` action, and `F_n / O(n) ≅ |Γ^(n)|`.
- **The retained-arrow atlas (§2.2)** — overlap-arrow torsors, the presenting groupoid, and its Morita comparison with the presentation.
- **Generalized maps (§1.2)** — refinement spans compared with principal bibundles on the bundled class, and coarse maps compatible with composition. Independence of the slices in §1.4 waits on these.
- **Weighted integration (§5.1)** — the orientation line, Morita invariance of the integral, and its product and Fubini formulas. §7.3's comparison `∫_effective = k · ∫_full` needs them too.
- **The fat–thin comparison (§4.9)** — showing that the existing quotient map from the fat model to the thin model is an equivalence, proving local contractibility, and building the diagonal model.
