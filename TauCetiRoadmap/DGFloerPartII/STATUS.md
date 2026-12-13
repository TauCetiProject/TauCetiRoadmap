<!--tauceti-status:v1 {"roadmap":"DGFloerPartII","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.0 exponential homeomorphism, product criterion and smash closed monoidal structure; all of 1.1–1.5","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"fd9559c660a5dc0620e1997b808bffdb1ad1c781e1c2b7a9aef71bb57284d363","roadmap":"DGFloerPartII","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: DGFloerPartII

This file documents the status of the DGFloerPartII roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has only just begun, inside Layer 1's foundation on compactly generated spaces (1.0): convenient products are now known to preserve quotient maps. Nothing has landed toward Theorems B, G, H or I. None of the roadmap's carriers, explicit degree computations or loop-space Morse–Bott theory has landed either.

### Named results

- **Convenient products preserve quotient maps** — the product of two quotient maps, taken with the compactly generated product topologies on source and target, is a quotient map ([`Topology.IsQuotientMap.tensorHom`](https://taucetiproject.org/docs/TauCeti/Topology/Category/CompactlyGenerated/Quotient.html#Topology.IsQuotientMap.tensorHom)). The one-sided cases are [`whiskerLeft`](https://taucetiproject.org/docs/TauCeti/Topology/Category/CompactlyGenerated/Quotient.html#Topology.IsQuotientMap.whiskerLeft) and [`whiskerRight`](https://taucetiproject.org/docs/TauCeti/Topology/Category/CompactlyGenerated/Quotient.html#Topology.IsQuotientMap.whiskerRight). This is the property that fails for ordinary products (Strickland, Proposition 2.20).
- **Effective epimorphisms of compactly generated spaces** — a morphism is an effective epimorphism exactly when its underlying map is a quotient map ([`CompactlyGenerated.effectiveEpi_iff_isQuotientMap`](https://taucetiproject.org/docs/TauCeti/Topology/Category/CompactlyGenerated/Quotient.html#CompactlyGenerated.effectiveEpi_iff_isQuotientMap)).

### Notable definitions and infrastructure

- **Regular epimorphisms under coequalizer-preserving functors** — a general categorical instance that lets regular epimorphisms be transported along a functor that preserves coequalizers ([`CategoryTheory.Functor.isRegularEpi_map`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Limits/Preserves/Shapes/RegularEpi.html#CategoryTheory.Functor.isRegularEpi_map)). It is the categorical side of moving quotient maps between topological categories.

### Roadmap coverage

Layer 1 is partial. In 1.0 the preservation of quotient maps by convenient products is done. The record does not show the product criterion for a locally compact Hausdorff factor, the exponential law as a homeomorphism with cartesian closedness, the closed symmetric monoidal smash product, or the comparison with raw mapping spaces. Sections 1.1–1.5 are untouched: the convenient-to-raw carrier comparison, the James ring on `ΩSⁿ`, the frame and projective quotients with their Hopf metrics, the degrees of the rotation family and the Stiefel-domain map, and the collapse comparison. Layers 2, 3 and 4 are untouched. Those layers hold the Morse–Bott energy on `ΩCPᵈ` and `ΩHPᵈ`, Theorem B, and Theorems G, H and I.

## The frontier

- **The exponential homeomorphism (1.0)** — prove that the convenient currying bijection is a homeomorphism `Map_k(X ×_k Y, Z) ≅ Map_k(X, Map_k(Y, Z))`, natural in all three variables, with evaluation continuous. Cartesian closedness and the pointed exponential law follow from it, and it consumes AlgebraicTopology Stage 4 item 8's convenient category.
- **The smash product as a closed symmetric monoidal structure (1.0)** — the pointed exponential law as a homeomorphism, then associativity, unitality and symmetry of `∧`. Associativity needs `X ∧ −` to preserve quotients, the pointed analogue of what has just landed.
- **The product criterion (1.0)** — `X ×_k Y = X × Y` when `Y` is locally compact Hausdorff, via Mathlib's `Topology.IsQuotientMap.continuous_lift_prod_left`. 1.1 uses it in every parameter-family transport.
- **Degrees of explicit maps (1.4)** — the rotation family `T¹_pSⁿ × S¹ → SO(n+1)`, with evaluation degree `1 + (−1)^(n−1)`, and the Stiefel-domain map of Proposition 6.17. These need 1.3's frame comparison and the base roadmap's homological degree interface, but not the convenient category.
- **Layers 2–4** — nothing has started. Layer 2 waits on RiemannianGeometry R1–R3 and MorseTheory M5. Theorem B in Layer 3 waits on GeneralizedCohomology G5, TangentialBordism B5 and B6.3, and the base roadmap's Theorem 5.10.
