<!--tauceti-status:v1 {"roadmap":"UniversalCovers","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Stage 0","state":"done"},{"id":"Stage 1","state":"done"},{"id":"Stage 2","state":"done"},{"id":"Stage 3","state":"done"},{"id":"Stage 4","state":"done"}],"readme_sha":"fbe227b0c3a1c352d6058e216db431c69444affe6b5f2ee0aa352909a751ddb6","roadmap":"UniversalCovers","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: UniversalCovers

This file documents the status of the UniversalCovers roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every stage of the roadmap has its stated targets proved. The universal cover is constructed. Subgroups of `π₁(X, x₀)` classify connected covers in both pointed and unpointed form, and the categorical classification recovers `π₁(X, x₀)` as the automorphism group of the fibre functor. The applications are complete: `π₁(S¹)`, `π_n(S¹)`, tori, `K(G, 1)` recognition and `RPⁿ`. What remains lies beyond the roadmap's text.

### Named results

- **The Galois correspondence for pointed covers** — every pointed connected cover of `(X, x₀)` is isomorphic over `X` to `UniversalCover x₀ / H` for exactly one subgroup `H`; unpointed covers correspond to conjugacy classes and regular covers to normal subgroups ([`existsUnique_subgroup_homeomorph_subgroupQuotient`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/AlgebraicTopology/UniversalCover/Classification/Bijection.html#TauCeti.UniversalCover.existsUnique_subgroup_homeomorph_subgroupQuotient)).
- **The monodromy equivalence** — monodromy is an equivalence from covering spaces of `X` to functors from the fundamental groupoid to types, with no connectedness hypothesis on the base; over a path-connected base the target is `π₁(X, x₀)`-sets ([`monodromyEquivalence`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/AlgebraicTopology/UniversalCover/Classification/MonodromyEquivalence.html#TauCeti.CoveringSpace.monodromyEquivalence)).
- **The fundamental group as fibre-functor automorphisms** — `π₁(X, x₀)` is the automorphism group of the fibre functor over `x₀` on all covering spaces ([`autFiberFunctorMulEquiv`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/AlgebraicTopology/UniversalCover/Classification/FiberFunctor.html#TauCeti.CoveringSpace.autFiberFunctorMulEquiv)). On finite covers the automorphism group is its profinite completion ([`profiniteCompletionAutFiberFunctorMulEquiv`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/AlgebraicTopology/UniversalCover/Classification/ProfiniteFiberFunctor.html#TauCeti.FiniteCoveringSpace.profiniteCompletionAutFiberFunctorMulEquiv)).
- **Existence of a simply connected cover** — a path-connected, locally path-connected space is semilocally simply connected exactly when it admits a simply connected covering space, so the standing hypothesis cannot be weakened ([`semilocallySimplyConnectedSpace_iff_exists_isCoveringMap_and_simplyConnectedSpace`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/AlgebraicTopology/UniversalCover/SemilocallySimplyConnected.html#TauCeti.semilocallySimplyConnectedSpace_iff_exists_isCoveringMap_and_simplyConnectedSpace)).
- **The fundamental group of real projective space** — `π₁(RPⁿ) ≅ ℤ/2` for `n ≥ 2` at any basepoint ([`fundamentalGroupMulEquivAt`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/AlgebraicTopology/UniversalCover/RealProjective/FundamentalGroup/Basic.html#TauCeti.RealProjectiveSpace.fundamentalGroupMulEquivAt)). The proof rests on simple connectivity of every sphere in a real normed space of rank greater than two ([`simplyConnectedSpace_sphere`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/AlgebraicTopology/Sphere/SimplyConnected.html#TauCeti.simplyConnectedSpace_sphere)).

### Notable definitions and infrastructure

- The categories of covering spaces over `X`, with their connected and finite subcategories ([`CoveringSpace`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Topology/Covering/Category.html#TauCeti.CoveringSpace)). They let the classification be stated as an equivalence of categories and give the fibre functor a home.
- The action of `π₁(X, x)` on each homotopy group `π_n(X, x)` by transport around loops ([`homotopyGroupMulAction`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Topology/Homotopy/HomotopyGroup/FundamentalGroupAction.html#TauCeti.homotopyGroupMulAction)). Its orbits are exactly the free homotopy classes.
- The normalizer-quotient deck group `N(H)/H` and its action on fibres. When deck transformations act freely on a fibre, the descended action on `H`-orbits is [free as well](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/UniversalCover/Deck/NormalizerQuotient/FiberAction.html#TauCeti.Deck.instNormalizerQuotientSubgroupFiberOrbitIsCancelSMul). This underlies the deck-group computation for the cover attached to `H`.

### Roadmap coverage

All five stages are done. Stage 0 is finished: discreteness of homotopy-class fibres, the based-path construction, the `π₁` action and the deck group. Stage 1 is finished too: `Deck(proj) ≃* π₁(X, x₀)ᵐᵒᵖ`, and the universal cover modulo `π₁` is homeomorphic to `X`. Stage 2 is complete on both routes, the subgroup correspondence with `N(H)/H` deck groups and the monodromy-functor lens, and it extends to fibre-functor automorphisms. Stage 3 is done: the `π_n` API, and isomorphisms on `π_n` along covers for `n ≥ 2`. Stage 4 is done as well: `π₁(S¹) ≅ ℤ`, `π_n(S¹) = 0`, tori, `K(G, 1)` recognition, and `π₁(RPⁿ)` in every dimension. Item 12 is a reconciliation rather than a new result, because Mathlib has its own winding-number isomorphism and Tau Ceti's version is proved equal to it. Beyond the roadmap, the classification covers bases that are not path-connected, and lens spaces have fundamental group `ℤ/m`.

## The frontier

- **Higher homotopy of spheres, `RPⁿ` and lens spaces.** The covering isomorphism gives `π_k(RPⁿ) ≅ π_k(Sⁿ)` for `k ≥ 2`, but nothing here computes `π_n(Sⁿ)`. That needs a degree or Hurewicz argument, and neither appears here.
- **Existence of `K(G, 1)` spaces for an arbitrary group.** Only recognition is proved, with circles and tori as the examples. Constructing one rests on realization theory that the README places outside this roadmap.
- **Bases without a universal cover.** The standing local hypotheses are exactly what a simply connected cover requires, so the classification cannot be pushed further as stated. Spaces that fail them would need a different notion of cover, and nothing here attempts one.
