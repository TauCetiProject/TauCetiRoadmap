<!--tauceti-status:v1 {"roadmap":"KacMoody","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"real and imaginary roots, the invariant form on 𝔤, the root-partition PBW basis, the Chevalley anti-involution, the affine loop isomorphism (1.5)","state":"partial"},{"id":"Layer 2","remaining":"Tits cone convexity, inversion sets and ℓ(w) = #inversions, Bruhat intervals, minimal coset representatives","state":"partial"},{"id":"Layer 3","remaining":"L(λ) and its classification, U(n⁻) ≅ M(λ), root-partition multiplicities; integrability, category O, complete reducibility","state":"partial"},{"id":"Layer 4","remaining":"characters of modules, the Euler product and Verma character, the Weyl–Kac formula","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"ad652c35c885ea4e0f4680f96c263a1c99ec13f213cb210288392dcb7ef61ed2","roadmap":"KacMoody","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: KacMoody

This file documents the status of the KacMoody roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. Layers 1 and 2 are well advanced: Cartan injectivity, the triangular decomposition and the Weyl group as a Coxeter group are all proved. Verma modules and the character ring have started Layers 3 and 4. Nothing exists yet for paths, groups or the affine loop picture (Layers 5–9 and Section 1.5).

### Named results

- **Cartan injectivity** ([`cartanElement_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/CartanInjective.html#TauCeti.KacMoody.cartanElement_injective)) — for a generalized Cartan matrix, the realization `H` embeds in the Kac–Moody algebra presented by the Chevalley and Serre relations (Kac, Theorems 1.2 and 9.11).
- **The Weyl group is a Coxeter group** ([`weylCoxeterSystem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/Weyl/Coxeter.html#TauCeti.CartanRealization.weylCoxeterSystem)) — over a field of characteristic zero, the Weyl group is a Coxeter group with Coxeter matrix read off from `A` (Kac, Proposition 3.13). The proof goes through the descent criterion of [Kac's Lemma 3.11](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/Weyl/Coxeter.html#TauCeti.CartanRealization.isRightDescent_weylCoxeterSystem_iff), and the Weyl group [does not depend on the realization](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/Weyl/Coxeter.html#TauCeti.CartanRealization.weylGroupEquiv).
- **The triangular decomposition** ([`triangularEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Triangular.html#TauCeti.KacMoody.triangularEquiv)) — `𝔤 = n⁻ ⊕ 𝔥 ⊕ n⁺` for any integer matrix, with [finite-dimensional root spaces](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/RootSpace.html#TauCeti.KacMoody.finiteDimensional_rootSpace_of_ne_zero) and the [center equal to the Cartan center](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/RootSpace.html#TauCeti.KacMoody.center_toSubmodule_eq_map_cartanCenter) (Kac, Proposition 1.6).
- **Uniqueness of the invariant form on a minimal realization** ([`exists_isometryEquiv_map_eq_self`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/InvariantForm/Uniqueness.html#TauCeti.CartanRealization.InvariantForm.exists_isometryEquiv_map_eq_self)) — any two standard invariant forms on `H` are related by an isometry fixing every simple root and coroot. Each is [nondegenerate](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/InvariantForm/Basic.html#TauCeti.CartanRealization.InvariantForm.nondegenerate_of_isMinimal) (Kac, Lemma 2.1); on non-minimal realizations uniqueness [fails](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/InvariantForm/Uniqueness.html#TauCeti.CartanRealization.InvariantForm.exists_nondegenerate_not_isometryEquiv_of_not_isMinimal).
- **Uniqueness of minimal realizations** ([`IsMinimal.exists_map_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/Uniqueness.html#TauCeti.CartanRealization.IsMinimal.exists_map_eq)) — any two minimal realizations of the same matrix are isomorphic by a map preserving roots and coroots, singular matrices included.

### Notable definitions and infrastructure

- **The presented Kac–Moody algebra** ([`PresentedLieAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Basic.html#TauCeti.KacMoody.PresentedLieAlgebra)) is built on the full realization. Its universal property now also yields the [Chevalley involution](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Triangular.html#TauCeti.KacMoody.chevalleyInvolution) and the [splitting off of central directions](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/CentralSplitting.html#TauCeti.KacMoody.exists_isMinimal_restrict_lieEquiv_prod).
- **Verma modules** ([`VermaModule`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Verma.html#TauCeti.KacMoody.VermaModule)) are quotients of the enveloping algebra by a left ideal, and they are nonzero and universal. Their weights lie below the highest weight, in finite-dimensional weight spaces.
- **The character ring** ([`CharacterRing`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/CharacterRing.html#TauCeti.CartanRealization.CharacterRing)) is made of Hahn series over weights ordered by the positive root cone. It has formal exponentials, [geometric-series inverses of `1 − e^{−β}`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/CharacterRing.html#TauCeti.CartanRealization.ringInverse_one_sub_formalExp_neg) and an extension-by-zero embedding of the `P`-indexed ring.

### Roadmap coverage

**Layer 0** is done. **Layer 1** is partial:
- Section 1.1 is complete apart from the functoriality morphisms, which do not appear in the recorded material.
- Section 1.2 has the triangular decomposition, root-space finiteness and sign, simple-root multiplicity one and local nilpotence of `ad eᵢ` and `ad fᵢ`. Real and imaginary roots are missing.
- Section 1.3 has the form on `H` but not its extension to `𝔤`.
- Section 1.4 has the triangular factorization of `U(𝔤)` and the Chevalley involution. The root-partition basis and the anti-involution are missing.
- Section 1.5 is untouched.

**Layer 2** is partial. Section 2.1 is done. Section 2.2 has the Tits cone and the dominant chamber as a fundamental domain, but not convexity, inversion sets or Bruhat intervals. Section 2.3 has `W_λ = W_J` and the orbit bijection, but not minimal coset representatives or the quotient Bruhat order.

**Layers 3 and 4** are partial, each at its first section only: Verma modules in 3.1, and the character ring in 4.1. **Layers 5–9** are untouched. This window's record omits some declarations, so an item listed as missing may exist unseen.

## The frontier

- **The simple quotient `L(λ)` (3.1).** Still needed: the maximal submodule, `L(λ)` and its classification, `U(n⁻) ≅ M(λ)`, and the root-partition formula for weight multiplicities. The triangular factorization of `U(𝔤)` is the main input.
- **Real and imaginary roots (1.2).** These are defined as the Weyl orbits of simple roots and the remaining roots. Still needed: real roots have multiplicity one, their only multiples are `±α`, and the imaginary roots are `W`-stable. The Coxeter identification in 2.1 is now available for this.
- **The invariant form on `𝔤` (1.3).** The form on `H` has to be extended to an invariant form on `𝔤`, with nondegenerate pairings `𝔤_α × 𝔤_{−α}`. The simple reflections already act as [isometries of the dual form](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/InvariantForm/Dual.html#TauCeti.CartanRealization.InvariantForm.dualReflectionIsometryEquiv).
- **Inversion sets and parabolic quotients (2.2–2.3).** Still needed: convexity of the Tits cone, `ℓ(w)` as the number of inversions, finite Bruhat intervals, and minimal coset representatives with their exchange facts.
- **The Euler product and Verma characters (4.3).** These need the root multiplicities from 1.2 and the root-partition basis from 1.4. The character ring itself is ready.
