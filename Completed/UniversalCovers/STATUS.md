<!--tauceti-status:v1 {"roadmap":"UniversalCovers","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Stage 0","state":"done"},{"id":"Stage 1","state":"done"},{"id":"Stage 2","state":"done"},{"id":"Stage 3","state":"done"},{"id":"Stage 4","state":"done"}],"readme_sha":"fbe227b0c3a1c352d6058e216db431c69444affe6b5f2ee0aa352909a751ddb6","roadmap":"UniversalCovers","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: UniversalCovers

This file documents the status of the UniversalCovers roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every stage of the roadmap has its stated targets proved. The universal cover is constructed. Subgroups of `π₁(X, x₀)` classify connected covers in both pointed and unpointed form, and the categorical classification recovers `π₁(X, x₀)` as the automorphism group of the fibre functor. The applications are complete: `π₁(S¹)`, `π_n(S¹)`, tori, `K(G, 1)` recognition and `RPⁿ`. Both open questions the previous snapshot named beyond the roadmap are now answered in the library.

### Named results

- **The Galois correspondence for pointed covers**: every pointed connected cover of `(X, x₀)` is isomorphic over `X` to `UniversalCover x₀ / H` for exactly one subgroup `H`. Unpointed covers correspond to conjugacy classes and regular covers to normal subgroups ([`existsUnique_subgroup_homeomorph_subgroupQuotient`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/AlgebraicTopology/UniversalCover/Classification/Bijection.html#TauCeti.UniversalCover.existsUnique_subgroup_homeomorph_subgroupQuotient)).
- **The monodromy equivalence**: monodromy is an equivalence from covering spaces of `X` to functors from the fundamental groupoid to types, with no connectedness hypothesis on the base. Over a path-connected base the target is `π₁(X, x₀)`-sets ([`monodromyEquivalence`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/AlgebraicTopology/UniversalCover/Classification/MonodromyEquivalence.html#TauCeti.CoveringSpace.monodromyEquivalence)).
- **The fundamental group as fibre-functor automorphisms**: `π₁(X, x₀)` is the automorphism group of the fibre functor over `x₀` on all covering spaces ([`autFiberFunctorMulEquiv`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/AlgebraicTopology/UniversalCover/Classification/FiberFunctor.html#TauCeti.CoveringSpace.autFiberFunctorMulEquiv)). On finite covers the automorphism group is its profinite completion.
- **Existence of a simply connected cover**: a path-connected, locally path-connected space is semilocally simply connected exactly when it admits a simply connected covering space, so the standing hypothesis cannot be weakened ([`semilocallySimplyConnectedSpace_iff_exists_isCoveringMap_and_simplyConnectedSpace`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/AlgebraicTopology/UniversalCover/SemilocallySimplyConnected.html#TauCeti.semilocallySimplyConnectedSpace_iff_exists_isCoveringMap_and_simplyConnectedSpace)).
- **The homotopy of real projective space**: `π₁(RPⁿ) ≅ ℤ/2` for `n ≥ 2` at any basepoint ([`fundamentalGroupMulEquivAt`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/AlgebraicTopology/UniversalCover/RealProjective/FundamentalGroup/Basic.html#TauCeti.RealProjectiveSpace.fundamentalGroupMulEquivAt)). The antipodal cover also gives `πₙ(RPⁿ) ≅ ℤ` ([`homotopyGroupAddEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/UniversalCover/RealProjective/HomotopyGroup.html#TauCeti.RealProjectiveSpace.homotopyGroupAddEquiv)), so `RPⁿ` is not aspherical.

### Notable definitions and infrastructure

- **The categories of covering spaces over `X`**, with their connected and finite subcategories ([`CoveringSpace`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Topology/Covering/Category.html#TauCeti.CoveringSpace)). They let the classification be stated as an equivalence of categories, and they give the fibre functor a home.
- **The action of `π₁(X, x)` on each homotopy group `π_n(X, x)`** by transport around loops ([`homotopyGroupMulAction`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Topology/Homotopy/HomotopyGroup/FundamentalGroupAction.html#TauCeti.homotopyGroupMulAction)). Its orbits are exactly the free homotopy classes.
- **Maps into aspherical targets.** Every `π₁`-homomorphism out of a path-connected CW space into a space with vanishing higher homotopy groups [is induced by a pointed map](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/MapsToAspherical.html#TauCeti.exists_mapOfEq_of_cwType). This is the existence half of Hatcher's Proposition 1B.9, and it is the bridge from `K(G, 1)` recognition to maps between classifying spaces.

### Roadmap coverage

All five stages are done. Stage 0 is finished: discreteness of homotopy-class fibres, the based-path construction, the `π₁` action and the deck group. Stage 1 is finished: `Deck(proj) ≃* π₁(X, x₀)ᵐᵒᵖ`, and the universal cover modulo `π₁` is homeomorphic to `X`. Stage 2 is complete on both routes: the subgroup correspondence with `N(H)/H` deck groups, and the monodromy-functor lens. Stage 3 is done: the `π_n` API, and isomorphisms on `π_n` along covers for `n ≥ 2`. Stage 4 is done: `π₁(S¹) ≅ ℤ` (reconciled with Mathlib's winding-number isomorphism), `π_n(S¹) = 0`, tori, `K(G, 1)` recognition, and `π₁(RPⁿ)` in every dimension. Beyond the roadmap, lens spaces have fundamental group `ℤ/m`, and punctured star-convex subsets of `ℂ` have fundamental group `ℤ`. The two gaps named last time are closed: `πₙ(Sⁿ) ≅ ℤ` for `n ≥ 2` ([`homotopyGroupSphereAddEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Sphere/HomotopyGroup.html#TauCeti.homotopyGroupSphereAddEquiv)), and every group has a `K(G, 1)`, namely Milnor's classifying space ([`isEilenbergMacLaneSpaceOne_classifyingSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/EilenbergMacLane.html#TauCeti.isEilenbergMacLaneSpaceOne_classifyingSpace)).

## The frontier

- **Higher homotopy of lens spaces.** The `π_n` isomorphism along covers and `πₙ(Sⁿ) ≅ ℤ` are both available, but no lens-space statement about `π_n` for `n ≥ 2` appears in the library. The odd-sphere cover is what is needed, and that is already in place.
- **Bases without a universal cover.** The standing local hypotheses are exactly what a simply connected cover requires, so the classification cannot be pushed further as stated. Spaces that fail them would need a different notion of cover, and nothing here attempts one.
