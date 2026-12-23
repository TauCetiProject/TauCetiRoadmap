<!--tauceti-status:v1 {"roadmap":"NormalFormOfSmoothMaps","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3 core isomorphism and canonical reflexive generalized inverse; 1.4 Fredholm, finite-rank and Hilbert-space criteria","state":"partial"},{"id":"Layer 2","remaining":"hasGeneralizedInverse_linear (2.1); Lyapunov–Schmidt chart (2.2); Banach normal form theorem (2.3); Fredholm refactor (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"ad0991f2d8f8cd8f939833d5afbcf3b5997abe56a47fd97c37a06766fb7a706f","roadmap":"NormalFormOfSmoothMaps","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: NormalFormOfSmoothMaps

This file documents the status of the NormalFormOfSmoothMaps roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The linear theory has its definition, closure properties and characterizations (1.1 and 1.2). Abstract normal forms on Banach spaces (2.1) exist, apart from one lemma. Nothing from the Lyapunov–Schmidt chart onward has landed. That includes the Diez–Rudolph normal form theorem itself, which is still open, and with it the manifold, submersion/immersion/constant-rank and level-set layers.

### Named results

- **The characterization of operators with a generalized inverse**: a continuous linear map has a continuous `S` with `TST = T` exactly when it is strict and its kernel and range are closed complemented. It is proved for topological modules over a ring with a topological-group source ([`ContinuousLinearMap.hasGeneralizedInverse_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/ContinuousLinearMap/GeneralizedInverse.html#ContinuousLinearMap.hasGeneralizedInverse_iff)).
- **The Banach-space characterization**: between complete spaces, strictness is automatic, so only the two closed complements matter. This holds over any nontrivially normed field and, more generally, over Tate normed rings ([`ContinuousLinearMap.hasGeneralizedInverse_iff_closedComplemented`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/GeneralizedInverse/Characterization.html#ContinuousLinearMap.hasGeneralizedInverse_iff_closedComplemented)).
- **Split injections and split surjections**: an injective map has a generalized inverse exactly when it has a continuous left inverse ([`hasGeneralizedInverse_and_injective_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/ContinuousLinearMap/GeneralizedInverse.html#ContinuousLinearMap.hasGeneralizedInverse_and_injective_iff)). Likewise, a surjective map has one exactly when it has a continuous right inverse, and a bijective map exactly when it is an isomorphism.
- **Kuranishi reduction for abstract normal forms**: the zeros of an abstract normal form are exactly the zeros of its Kuranishi map on the kernel of the linear part ([`AbstractNormalForm.apply_eq_zero_iff_exists_kuranishiMap_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/NormalForm/Abstract.html#TauCeti.AbstractNormalForm.apply_eq_zero_iff_exists_kuranishiMap_eq_zero)).
- **Strictness cannot be dropped**: the identity of finitely supported sequences, from the `ℓ¹` norm to the sup norm, is a continuous bijection with complemented kernel and range. It has no generalized inverse ([`not_hasGeneralizedInverse_toSup`](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/Normed/Operator/GeneralizedInverse/Characterization.html#TauCeti.Examples.GeneralizedInverse.not_hasGeneralizedInverse_toSup)).

### Notable definitions and infrastructure

- **Having a generalized inverse** ([`ContinuousLinearMap.HasGeneralizedInverse`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/ContinuousLinearMap/GeneralizedInverse.html#ContinuousLinearMap.HasGeneralizedInverse)) is defined over a semiring, so it applies to manifold derivatives. It comes with reflexive generalized inverses and with invariance under products and under composition with isomorphisms, which is what the manifold layer will use.
- **Abstract normal forms** ([`TauCeti.AbstractNormalForm`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/NormalForm/Abstract.html#TauCeti.AbstractNormalForm)) are the target shape of the main theorem: a linear part plus a singular part in a chosen cokernel, vanishing on a chosen coimage.
- **Immersion and submersion equivalences** ([`AbstractNormalForm.immersionEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/NormalForm/Abstract.html#TauCeti.AbstractNormalForm.immersionEquiv), [`submersionEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/NormalForm/Abstract.html#TauCeti.AbstractNormalForm.submersionEquiv)) cover an injective linear part and a trivial cokernel. They rewrite the normal form in exactly the chart equations of Mathlib's immersions and submersions, which is what Layer 4 is meant to consume.

### Roadmap coverage

**Layer 1 is partial.** Sections 1.1 and 1.2 are done, with all their test cases: the shift on `ℓᵖ`, a projection as its own generalized inverse, the harmonic diagonal operator, and the `ℓ¹`-to-sup example. Section 1.3 is open: the tree has no core isomorphism `coreEquiv` and no canonical reflexive generalized inverse built from chosen complements. Section 1.4 is open: there are no Fredholm, Fredholm-package, finite-rank or Hilbert-space criteria. **Layer 2 is partial.** Section 2.1 is done, with its three test cases (`x²`, `x ↦ (x, x²)`, and the line `x ↦ (x, 0)`), except for `hasGeneralizedInverse_linear`. Sections 2.2 (the Lyapunov–Schmidt chart), 2.3 (the Banach normal form theorem) and 2.4 (the Fredholm refactor) have not begun. **Layers 3, 4 and 5 are untouched**: the tree has no normal-form charts, subimmersions, relative normal form or level-set slice charts from this roadmap.

## The frontier

- **The linear part of an abstract normal form has a generalized inverse.** This is the one missing item of 2.1. On Banach spaces it should follow directly from the Banach-space characterization, since the structure already provides closed complements of the kernel and range.
- **The core isomorphism and the canonical generalized inverse (1.3).** What remains is `coreEquiv` and the reflexive generalized inverse built from chosen closed complements, with its two projection identities. The 2.3 route uses them to build the target chart. The tree already uses the name `TauCeti.generalizedInverse` for the Moore–Penrose inverse of inverse problems, so the new one needs a distinct name.
- **Classes of operators with a generalized inverse (1.4).** Still to come: Fredholm operators, Fredholm packages, operators of finite rank or with finite-dimensional source or target, and closed-range operators between Hilbert spaces. For finite rank, the input `ContinuousLinearMap.exists_comp_comp_eq_self` is already in Tau Ceti.
- **The Lyapunov–Schmidt chart and the Banach normal form theorem (2.2, 2.3).** These are the gateway to everything else: Layers 3–5 and the Fredholm refactor of 2.4 all depend on `exists_normalForm`.
- **Normal-form charts on manifolds (3.1, 3.2).** These come after 2.3, followed by the submersion, immersion and constant rank theorems of Layer 4.
