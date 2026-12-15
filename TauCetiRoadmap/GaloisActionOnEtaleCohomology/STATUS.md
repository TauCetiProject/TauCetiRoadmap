<!--tauceti-status:v1 {"roadmap":"GaloisActionOnEtaleCohomology","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"algebraic closedness of C, the tilde-limit presentation of Spa(C), and stalks at the geometric point via finite subextensions","state":"partial"},{"id":"Layer 1","remaining":"Lambda-module and derived coefficients, cup products, the k^sep-to-kbar comparison isomorphism, and the rigid action of 1.2-1.3","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"55388bf75c70cc67bdbeba8ae11a966b70ff061510f39bc3bfdb8e2e86b13139","roadmap":"GaloisActionOnEtaleCohomology","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: GaloisActionOnEtaleCohomology

This file documents the status of the GaloisActionOnEtaleCohomology roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first main theorem is proved: it identifies `G_K` with the continuous automorphisms of the completed algebraic closure `C`. So is the anti-isomorphism with the automorphisms of the adic geometric point. On the cohomology side only schemes have been treated. The Galois action on `Hⁿ(X_{k^sep}, −)` exists for abelian sheaves, and it now commutes with pullback, with change of separable closure and with change of base field. The rigid action, discreteness, Hochschild–Serre, `ℓ`-adic coefficients and the comparison theorems have not begun.

### Named results

- **Galois automorphisms are the continuous automorphisms of `C`.** For `K` of any characteristic, every `σ ∈ G_K` extends uniquely and isometrically to `C`. The map `σ ↦ σ̂` is a group isomorphism from `G_K` onto the continuous `K`-algebra automorphisms of `C` ([`exists_galois_continuousAut_equiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/CompletedAlgClosure/Galois.html#TauCeti.CompletedAlgClosure.exists_galois_continuousAut_equiv)), and the resulting action on `C` is [jointly continuous](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/CompletedAlgClosure/Galois.html#Field.absoluteGaloisGroup.continuous_toContinuousAlgEquiv_apply).
- **Density of the separable closure.** `K^sep` is dense in the algebraic closure and in `C`. It lets positive characteristic be treated like characteristic zero ([`dense_separableClosure`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/Approximation.html#TauCeti.dense_separableClosure)).
- **Automorphisms of the geometric point.** `G_K` is anti-isomorphic to the group of automorphisms of `Spa(C, C°)` over `Spa(K, K°)` ([`adicPointAutMulEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Spa/CompletedAlgClosure.html#TauCeti.CompletedAlgClosure.adicPointAutMulEquiv)).
- **Morphisms of covers intertwine the actions.** If `h ∘ a′ = a ∘ h` over a commutative square of schemes, then `a′^♮ ∘ h^♯ = h^♯ ∘ a^♮` on étale cohomology, with no fibre product assumed ([`smallEtaleCoverAction_smallEtaleCoverMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Cover/Intertwine.html#AlgebraicGeometry.Scheme.Hom.smallEtaleCoverAction_smallEtaleCoverMap)).
- **Pullback is Galois-equivariant.** For a morphism `f : X′ → X` of schemes over a base ring `R` and an automorphism `σ` of an `R`-algebra `Ω`, pullback along `f_Ω` commutes with the Galois actions ([`smallEtaleGaloisAction_smallEtaleCoverMap_genericFiberMapOfHom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Galois/Functoriality.html#TauCeti.smallEtaleGaloisAction_smallEtaleCoverMap_genericFiberMapOfHom)). Companion results handle change of the algebra, change of separable closure via `ρ(σ) ↦ ρ(τστ⁻¹)`, and change of the base ring.

### Notable definitions and infrastructure

- **The completed algebraic closure.** [`CompletedAlgClosure`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/CompletedAlgClosure/Basic.html#TauCeti.CompletedAlgClosure) completes the algebraic closure under its spectral norm. Every adic statement in the roadmap is made over this field.
- **The scheme Galois action.** [`smallEtaleAbsoluteGaloisAction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Galois/Cohomology.html#TauCeti.smallEtaleAbsoluteGaloisAction) is the left action of `G_k` on `Hⁿ(X_{k^sep}, pr⁻¹F)`. It is the case `Ω = k^sep` of an action of `Aut_R(Ω)` on any scalar extension `X_Ω`, which is built from the [action of a cover's automorphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Cover/Action.html#AlgebraicGeometry.Scheme.Hom.smallEtaleCoverAction) on cohomology.
- **Scalar extension of morphisms.** [`genericFiberMapOfHom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Fibers.html#TauCeti.genericFiberMapOfHom) sends `f` to `f_K = f × id`. It is functorial and [is a base change](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Fibers.html#TauCeti.isPullback_genericFiberMapOfHom) of `f`, and this is what lets the morphism-of-covers theorem specialise to pullback along `k`-morphisms.

### Roadmap coverage

**Layer 0 is partial.**
- §0.2 is done.
- §0.1 has `C` and the density of `K^sep`, but neither the algebraic closedness of `C` nor the tilde-limit presentation of `Spa(C, 𝒪_C)`.
- §0.3 has the automorphisms of the geometric point but not the description of stalks through finite subextensions.

**Layer 1 is partial, and only in the scheme setting (c).** It covers abelian sheaves, one degree at a time.
- §1.1 has composition, naturality, connecting maps, morphisms of covers and the empty-scheme check.
- §1.4 has the action itself and the scheme analogues of §1.3 (a), (b), (c) and (f), together with change of base field.
- The comparison `X_{k̄} → X_{k^sep}` is equivariant, but it is not yet shown to induce an isomorphism.
- Still missing: `Λ`-module and derived coefficients, inverse images of tensor products and cup products, the adic and pro-étale settings, and the rigid action of §§1.2–1.3.

**Layers 2, 3 and 4 are untouched.**

## The frontier

- **The `k^sep`-to-`k̄` comparison as an isomorphism.** Equivariance of `H^i(X_{k^sep}, M) → H^i(X_{k̄}, M)` is proved. What remains is that the map is bijective. That follows because `X_{k̄} → X_{k^sep}` is a universal homeomorphism (SchemeAndStackFoundations §0.23a, EtaleCohomologyFoundations §F.0.4).
- **`C` is algebraically closed.** In characteristic zero the README points to Mathlib's `IsAlgClosed.of_denseRange`. In positive characteristic it needs PadicDifferentialEquationsAndRigidCohomology §RD.0.33.
- **Scheme action with `Λ`-coefficients and cup products.** §§1.1 and 1.4 ask for `Λ`-linearity, complexes in `D(X_ét, Λ)` and compatibility with cup products. What exists acts on abelian sheaves by additive maps. The derived part needs the EnhancedDerivedSheaves supplier.
- **Discreteness for schemes (§2.2).** This does not need adic spaces. It asks that `H^i(X_{k^sep}, M)` be the colimit of the finite levels `H^i(X_L, M)` and a discrete `G_k`-module, via SchemeAndStackFoundations §2.15 (`etale_cohomology_limits`) and ProfiniteCohomology Layer 0.
- **The rigid action (§§1.2–1.3) and the adic half of Layers 2–4.** Tau Ceti has adic spaces but no étale site on them (AdicEtaleGeometry A1.6), and that missing site blocks the rigid action. The stalk description of §0.3 needs it too.
