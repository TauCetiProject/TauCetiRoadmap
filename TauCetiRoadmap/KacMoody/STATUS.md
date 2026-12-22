<!--tauceti-status:v1 {"roadmap":"KacMoody","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the invariant form on 𝔤 (1.3), reindexing and Levi morphisms (1.1), the affine loop picture (1.5)","state":"partial"},{"id":"Layer 2","remaining":"convexity of the Tits cone; minimal coset representatives and the Bruhat order on W/W_J with its real-root exchange facts","state":"partial"},{"id":"Layer 3","remaining":"Weyl intertwiners on integrable modules, category O and complete reducibility, the contravariant form, finite-type comparisons","state":"partial"},{"id":"Layer 4","remaining":"characters of modules, the Verma character and Euler product, the Weyl–Kac formula and denominator identity","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"ad652c35c885ea4e0f4680f96c263a1c99ec13f213cb210288392dcb7ef61ed2","roadmap":"KacMoody","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: KacMoody

This file documents the status of the KacMoody roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. So are the root-space theory of Layer 1 and the Verma and simple-module part of Layer 3, now including root-partition multiplicities and the integrability criterion for `L(λ)`. Still missing in Layers 1–3 are the invariant form on `𝔤`, the affine loop picture, the parabolic Bruhat order, the Weyl intertwiners, category O and the contravariant form. Layer 4 has only its character ring, and Layers 5–9 have not begun.

### Named results

- **Integrability of `L(λ)`** ([`isIntegrable_irreducibleModule_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Integrable.html#TauCeti.KacMoody.isIntegrable_irreducibleModule_iff)) — for a generalized Cartan matrix, the simple highest-weight module `L(λ)` is integrable exactly when `λ(hᵢ) ∈ ℕ` for every `i` (Kac, §§3.5–3.6).
- **Root-partition multiplicities of Verma modules** ([`finrank_weightSpace_vermaModule`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Verma/Basis.html#TauCeti.KacMoody.finrank_weightSpace_vermaModule)) — over a field of characteristic zero, `dim M(λ)_μ` is the number of ways to write `λ − μ` as a sum of positive roots, each counted with its multiplicity (Kac, §9.2).
- **Real roots in `𝔤`** ([`finrank_rootSpace_of_mem_realRoots`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Reflection.html#TauCeti.KacMoody.finrank_rootSpace_of_mem_realRoots)) — real root spaces are lines, and the only root multiples of a real root are `±α`. The imaginary roots [are Weyl-stable](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Reflection.html#TauCeti.KacMoody.smul_mem_imaginaryRoots_iff), and every multiplicity is Weyl-invariant (Kac, Propositions 5.1–5.2).
- **Classification of simple highest-weight modules** ([`nonempty_lieModuleEquiv_irreducibleModule_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Irreducible.html#TauCeti.KacMoody.nonempty_lieModuleEquiv_irreducibleModule_iff)) — `L(λ) ≅ L(μ)` exactly when `λ = μ`, and every simple module with a highest-weight vector of weight `λ` is isomorphic to `L(λ)`.
- **The Weyl group is a Coxeter group** ([`weylCoxeterSystem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/Weyl/Coxeter.html#TauCeti.CartanRealization.weylCoxeterSystem)) — over a field of characteristic zero, the Coxeter matrix is read off from `A` (Kac, Proposition 3.13). Its length [counts inversions](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/Weyl/RealRoot.html#TauCeti.CartanRealization.ncard_inversionSet).

### Notable definitions and infrastructure

- **The presented Kac–Moody algebra** ([`PresentedLieAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Basic.html#TauCeti.KacMoody.PresentedLieAlgebra)) is built on the full realization. It has [Cartan injectivity](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/CartanInjective.html#TauCeti.KacMoody.cartanElement_injective), the [triangular decomposition](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Triangular.html#TauCeti.KacMoody.triangularEquiv), the Chevalley involutions, and functoriality in realizations.
- **Kac's simple Weyl automorphism** ([`weylAut`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Reflection.html#TauCeti.KacMoody.weylAut)) is the triple exponential `exp(ad eᵢ) exp(ad(−fᵢ)) exp(ad eᵢ)` of the adjoint action. It realizes every Weyl element as an automorphism of `𝔤` moving root spaces. It is the algebra-level model for the module intertwiners of 3.2.
- **The character ring** ([`CharacterRing`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/CharacterRing.html#TauCeti.CartanRealization.CharacterRing)) is made of cone-supported Hahn series, and in it `1 − e^{−β}` is invertible. It is the home for the Euler product and the Weyl–Kac formula.

### Roadmap coverage

- **Layer 0** is done.
- **Layer 1** is partial:
  - Done: 1.2 in full, and 1.4's PBW content, including the root-partition basis, realized on `M(λ) ≅ U(n⁻)`.
  - Missing: the invariant form on `𝔤` (1.3; the form exists only on `H` and `H*`), reindexing and Levi morphisms (1.1), and all of 1.5.
- **Layer 2** is partial. 2.1 is done. 2.2 lacks convexity of the Tits cone. 2.3 has `W_λ = W_J` and the orbit bijection, but not minimal coset representatives, the Bruhat order on `W/W_J` or its real-root exchange facts.
- **Layer 3** is partial:
  - 3.1 is done except for the finite-type comparison.
  - 3.2 has the integrability criterion. It lacks the presentation of `L(λ)` by `fᵢ^{λ(hᵢ)+1} v_λ`, the module intertwiners and the Weyl symmetry of weights.
  - 3.3 is untouched apart from the norm inequality its Casimir argument needs.
  - 3.4 has the contravariant duals but not the contravariant form.
- **Layer 4** has only 4.1.
- **Layers 5–9** are untouched.

## The frontier

- **The Verma character and Euler product (4.2–4.3).** The root-partition multiplicities are now proved. What remains is to define `ch M` in the character ring, build the Euler product `∏(1 − e^{−α})^{mult α}` and prove `ch M(λ) = e^λ ∏(1 − e^{−α})^{−mult α}`.
- **Weyl intertwiners and the Weyl symmetry of weights (3.2).** What remains is to lift the adjoint construction of `weylAut` to exponentials on integrable modules and prove `dim M_{wμ} = dim M_μ`. The presentation of `L(λ)` by the relations `fᵢ^{λ(hᵢ)+1} v_λ = 0` is also still to do.
- **The contravariant form (3.4).** The normalized form on `M(λ)` still has to be built, along with the proof that its radical is the maximal submodule. The anti-involution and contravariant dual are in place.
- **The invariant form on `𝔤` (1.3), then category O (3.3).** The form on `H` must be extended to `𝔤`. With it come the Casimir operator and complete reducibility. The strict [Casimir norm inequality](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/InvariantForm/Dual.html#TauCeti.CartanRealization.InvariantForm.dualForm_add_lt_of_rootLE) on `H*` already holds.
- **The parabolic Bruhat order (2.2–2.3).** What remains is convexity of the Tits cone, minimal coset representatives, and the Bruhat order on `W/W_J` with its real-root exchange facts. Layer 5's LS paths are built on these.
