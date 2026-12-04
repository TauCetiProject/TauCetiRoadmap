<!--tauceti-status:v1 {"roadmap":"GaloisActionOnEtaleCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"algebraic closedness of C, the tilde-limit presentation of Spa(C), and stalks at the geometric point via finite subextensions","state":"partial"},{"id":"Layer 1","remaining":"Lambda-module and derived coefficients, cup products, the rigid action and its functoriality, scheme analogues of 1.3","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"489972abe1139a1d693b569dbfbfb1ecc88bc2dcfc1b76694a8fcf36fecceb3d","roadmap":"GaloisActionOnEtaleCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: GaloisActionOnEtaleCohomology

This file documents the status of the GaloisActionOnEtaleCohomology roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first main theorem, which identifies `G_K` with the continuous automorphisms of the completed algebraic closure `C`, is proved, and so is the anti-isomorphism with the automorphisms of the adic geometric point. On the cohomology side only the scheme setting has started: covers and the Galois action on `Hⁿ(X_{k^sep}, −)` exist for abelian sheaves. The rigid action, discreteness, Hochschild–Serre, `ℓ`-adic coefficients and the comparison theorems have not begun.

### Named results

- **Galois automorphisms are the continuous automorphisms of `C`.** Every `σ ∈ G_K` extends uniquely and isometrically to `C`, and `σ ↦ σ̂` is a group isomorphism from `G_K` onto the continuous `K`-algebra automorphisms of `C`, for `K` of any characteristic ([`exists_galois_continuousAut_equiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/CompletedAlgClosure/Galois.html#TauCeti.CompletedAlgClosure.exists_galois_continuousAut_equiv)).
- **Joint continuity of the action on `C`.** The map `G_K × C → C` is continuous for the Krull topology ([`continuous_toContinuousAlgEquiv_apply`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/CompletedAlgClosure/Galois.html#Field.absoluteGaloisGroup.continuous_toContinuousAlgEquiv_apply)).
- **Density of the separable closure.** `K^sep` is dense in the algebraic closure and in `C`, the input that lets positive characteristic be treated like characteristic zero ([`dense_separableClosure`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/Approximation.html#TauCeti.dense_separableClosure)).
- **Automorphisms of the geometric point.** Every endomorphism of `Spa(C, C°)` over `Spa(K, K°)` comes from a unique Galois element, and `G_K` is anti-isomorphic to the group of these automorphisms ([`adicPointAutMulEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/CompletedAlgClosure.html#TauCeti.CompletedAlgClosure.adicPointAutMulEquiv)).
- **Morphisms of covers intertwine the actions.** If `h ∘ a′ = a ∘ h` over a commutative square of schemes, then `a′^♮ ∘ h^♯ = h^♯ ∘ a^♮` on étale cohomology, with no fibre product assumed ([`smallEtaleCoverAction_smallEtaleCoverMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Cover/Intertwine.html#AlgebraicGeometry.Scheme.Hom.smallEtaleCoverAction_smallEtaleCoverMap)).

### Notable definitions and infrastructure

- **The completed algebraic closure.** [`CompletedAlgClosure`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/CompletedAlgClosure/Basic.html#TauCeti.CompletedAlgClosure) completes the algebraic closure under its spectral norm, which is carried by a type synonym so that the norm never becomes an instance on `AlgebraicClosure K` itself. Every adic statement in the roadmap is made over this field.
- **Automorphisms of a cover acting on cohomology.** [`smallEtaleCoverAction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Cover/Action.html#AlgebraicGeometry.Scheme.Hom.smallEtaleCoverAction) defines `a^♮` by pulling back and then identifying coefficients. It rests on a general cover action on sheaf cohomology and on coherence lemmas for inverse images on small étale sites, and it is the template the rigid action will follow.
- **The scheme Galois action.** [`smallEtaleAbsoluteGaloisAction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Galois/Cohomology.html#TauCeti.smallEtaleAbsoluteGaloisAction) is the left action of `G_k` on `Hⁿ(X_{k^sep}, pr⁻¹F)`. It is natural in `F` and commutes with connecting maps, and it is a special case of an action of `Aut_R(Ω)` on any scalar extension `X_Ω`.

### Roadmap coverage

Layer 0 is partial. §0.2 is done, including the change of base field to a finite extension and the change of algebraic closure. §0.1 has `C` and the density of `K^sep`, but neither the algebraic closedness of `C` nor the tilde-limit presentation of `Spa(C, 𝒪_C)`. §0.3 has the automorphisms of the geometric point but not the description of stalks through finite subextensions. Layer 1 is partial, and only in the scheme setting (c) of §1.1. For abelian sheaves, one degree at a time, it has composition, identity, naturality, connecting maps, morphisms of covers with their composition law and intertwining, the degree-zero description and group representations, and it has the scheme action of §1.4. Still missing are `Λ`-module and derived coefficients, inverse image of tensor products and cup products, the adic and pro-étale settings, the rigid action of §§1.2–1.3, and the scheme analogues of §1.3 together with the comparison with `X_{k̄}`. Layers 2, 3 and 4 are untouched.

## The frontier

- **`C` is algebraically closed.** This is the last field-theoretic gap in §0.1. In characteristic zero the README points to Mathlib's `IsAlgClosed.of_denseRange`. In positive characteristic it needs PadicDifferentialEquationsAndRigidCohomology §RD.0.33. Making `ξ_C` a geometric point depends on it.
- **Scheme action with `Λ`-coefficients and cup products.** §1.1 and §1.4 ask for `Λ`-linearity, complexes in `D(X_ét, Λ)` and compatibility with cup products. What exists acts on abelian sheaves by additive maps only. The derived part needs the EnhancedDerivedSheaves supplier.
- **Scheme analogues of §1.3.** Pullback along `k`-morphisms, restriction to `G_L`, change of separable closure, and the equivariant isomorphism `H^i(X_{k^sep}, M) ≅ H^i(X_{k̄}, M)` all reduce to the morphism-of-covers result already proved.
- **Stalks at the geometric point (§0.3).** Identifying stalks with the colimit over finite subextensions needs an étale site on `Spa(K, 𝒪_K)`.
- **The rigid action (§§1.2–1.3) and everything after it.** `Suggested.lean` records that Tau Ceti has adic spaces but no étale site on them (AdicEtaleGeometry A1.6). That missing site blocks the rigid action, and with it Layers 2–4.
