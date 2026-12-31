<!--tauceti-status:v1 {"roadmap":"KacMoody","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the invariant form on 𝔤 (1.3), reindexing and Levi morphisms (1.1), the affine loop picture (1.5)","state":"partial"},{"id":"Layer 2","remaining":"convexity of the Tits cone; minimal coset representatives and the Bruhat order on W/W_J with its real-root exchange facts","state":"partial"},{"id":"Layer 3","remaining":"Weyl intertwiners and the presentation of L(λ); direct sums and tensor products in O, the Casimir and complete reducibility; the dual M^∨","state":"partial"},{"id":"Layer 4","remaining":"the tensor and scalar-change formulas for ch, the Weyl–Kac formula and denominator identity, the affine grading","state":"partial"},{"id":"Layer 5","remaining":"LS paths, chains and bonds over a Kac–Moody realization with possibly infinite Weyl group (5.3–5.4)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"ad652c35c885ea4e0f4680f96c263a1c99ec13f213cb210288392dcb7ef61ed2","roadmap":"KacMoody","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: KacMoody

This file documents the status of the KacMoody roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. The Verma half of the character theory is now complete: Verma modules have their character formula, their contravariant form and their place in category `O`. Integrable modules have Weyl-symmetric weights. Still missing are the invariant form on `𝔤`, the Casimir operator, complete reducibility, the Weyl–Kac formula and the parabolic Bruhat order. Of the path layers, only generic path machinery exists, and Layers 6–9 have not begun.

### Named results

- **The Verma character formula** ([`formalCharacter_vermaModule_eq_formalExp_mul_ringInverse`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Verma/Character.html#TauCeti.KacMoody.formalCharacter_vermaModule_eq_formalExp_mul_ringInverse)) — `ch M(λ) = e^λ ∏_{α>0}(1 − e^{−α})^{−mult α}` for every weight `λ` (Kac, §9.2).
- **The contravariant form on `M(λ)`** ([`ker_contravariantForm`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Verma/ContravariantForm.html#TauCeti.KacMoody.ker_contravariantForm)) — the unique normalized symmetric contravariant form has the maximal submodule as its kernel, so it is [nondegenerate on `L(λ)`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Verma/ContravariantForm.html#TauCeti.KacMoody.irreducibleContravariantForm_nondegenerate) (Kac, §9.4).
- **Weyl symmetry of weight multiplicities** ([`rank_weightSpace_smul`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Integrable/Weyl.html#TauCeti.KacMoody.rank_weightSpace_smul)) — on a module where every `eᵢ` and `fᵢ` acts locally nilpotently, `M_{wμ} ≅ M_μ` for every `w` in the Weyl group, which may be infinite (Kac, Proposition 3.7).
- **Integrability of `L(λ)`** ([`isIntegrableO_irreducibleModule_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/CategoryO.html#TauCeti.KacMoody.isIntegrableO_irreducibleModule_iff)) — for a generalized Cartan matrix, `L(λ)` lies in integrable `O` exactly when `λ` is dominant integral (Kac, §§3.5–3.6).
- **The Weyl group is a Coxeter group** ([`weylCoxeterSystem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/Weyl/Coxeter.html#TauCeti.CartanRealization.weylCoxeterSystem)) — with the Coxeter matrix read off from `A` (Kac, Proposition 3.13). Its length [counts inversions](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/Weyl/RealRoot.html#TauCeti.CartanRealization.ncard_inversionSet), and [real root spaces are lines](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Reflection.html#TauCeti.KacMoody.finrank_rootSpace_of_mem_realRoots).

### Notable definitions and infrastructure

- **The presented Kac–Moody algebra** ([`PresentedLieAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Basic.html#TauCeti.KacMoody.PresentedLieAlgebra)) is built on the full realization. It has Cartan injectivity, the triangular decomposition, Chevalley involutions and functoriality in realizations.
- **Category `O` and its characters** ([`IsCategoryO`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/CategoryO.html#TauCeti.KacMoody.IsCategoryO), [`formalCharacter`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Character.html#TauCeti.KacMoody.formalCharacter)) are closed under submodules, quotients and images. Characters live in the cone-supported character ring and are additive on short exact sequences.
- **Littelmann's root operators on piecewise-linear paths** ([`PLPath.lower`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/RootOperator.html#TauCeti.PLPath.lower)) are defined for any linear form and vector. They come with reparametrization, concatenation, string lengths and, now, continuity under uniform limits.

### Roadmap coverage

- **Layer 0** is done.
- **Layers 1 and 2** are partial, with the same gaps as before:
  - Layer 1 lacks the invariant form on `𝔤` (1.3), the reindexing and Levi morphisms (1.1) and the affine loop picture (1.5).
  - Layer 2 lacks convexity of the Tits cone, minimal coset representatives and the Bruhat order on `W/W_J`.
- **Layer 3** is partial:
  - 3.1 is done except for the finite-type comparison.
  - 3.2 has the integrability criterion and the Weyl symmetry of weights. It lacks the presentation of `L(λ)` by `fᵢ^{λ(hᵢ)+1} v_λ` and the exponential intertwiners.
  - 3.3 has the definitions of `O` and integrable `O`, with closure under submodules and quotients. It lacks direct sums, tensor products, the Casimir operator and complete reducibility.
  - 3.4 has the contravariant duals and form. It lacks the weight-negating restricted dual `M^∨` and the finite-type comparisons.
- **Layer 4** is partial. 4.1 and 4.3 are done. 4.2 has `ch` and its additivity but not the tensor or scalar-change formulas. 4.4 and 4.5 have not begun.
- **Layer 5** is partial. The path carrier, reparametrization and record root operators exist for generic linear forms. The existing LS path library works over root pairings, not over the realizations of Layer 0. So 5.3–5.4 are not established in Kac–Moody generality.
- **Layers 6–9** are untouched. Littelmann's character formula is in the tree for root-pairing LS paths, but it is not connected to `L(λ)` of a Kac–Moody algebra.

## The frontier

- **Weyl intertwiners and the presentation of `L(λ)` (3.2).** The weight symmetry is proved without them. What remains is the locally finite exponentials `exp(eᵢ) exp(−fᵢ) exp(eᵢ)` with their braid relations, and the quotient description of `L(λ)` by the relations `fᵢ^{λ(hᵢ)+1} v_λ = 0`. The relations themselves already [hold in `L(λ)`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Integrable.html#TauCeti.KacMoody.pow_negativeGenerator_eq_zero_of_isIrreducible).
- **The invariant form on `𝔤` (1.3), then the Casimir operator and complete reducibility (3.3).** The form exists only on `H` and `H*`. The strict [Casimir norm inequality](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/InvariantForm/Dual.html#TauCeti.CartanRealization.InvariantForm.dualForm_add_lt_of_rootLE) on `H*` is already in place.
- **Tensor products in `O` and the character tensor formula (3.3, 4.2).** `O` has no direct sums or tensor products yet, and `ch(M ⊗ N) = ch M · ch N` is unproved.
- **The Weyl–Kac formula (4.4).** The Verma side, the Euler product and Weyl symmetry are ready. The proof still needs the Casimir operator of 3.3.
- **The parabolic Bruhat order (2.2–2.3), then Kac–Moody LS paths (5.3–5.4).** What remains is minimal coset representatives and the Bruhat order on `W/W_J` for a possibly infinite `W`, and then LS paths over a realization.
