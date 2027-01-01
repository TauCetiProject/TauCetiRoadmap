<!--tauceti-status:v1 {"roadmap":"KacMoody","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"unconditional nondegeneracy of the invariant form (1.3), Levi embeddings (1.1), the affine loop picture (1.5)","state":"partial"},{"id":"Layer 2","remaining":"the criterion that the Tits cone is all of H* exactly in finite type","state":"partial"},{"id":"Layer 3","remaining":"braid relations and the presentation of L(λ); direct sums in O, the Casimir and complete reducibility; the weight-negating dual M^∨","state":"partial"},{"id":"Layer 4","remaining":"the scalar-change formula for ch, the Weyl–Kac formula and denominator identity, the affine grading","state":"partial"},{"id":"Layer 5","remaining":"LS paths, chains and bonds over a Kac–Moody realization with possibly infinite Weyl group (5.3–5.4)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"ad652c35c885ea4e0f4680f96c263a1c99ec13f213cb210288392dcb7ef61ed2","roadmap":"KacMoody","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: KacMoody

This file documents the status of the KacMoody roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. The Verma half of the character theory is done too, and the invariant form, tensor products in `O` and the simple Weyl intertwiners have now joined it. Still missing are the Casimir operator, complete reducibility and the Weyl–Kac formula. Of the path layers only generic path machinery exists, and Layers 6–9 have not begun.

### Named results

- **The invariant form on `𝔤`** ([`existsUnique_lieInvariant`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/InvariantForm.html#TauCeti.KacMoody.existsUnique_lieInvariant)) — a standard invariant form on `H` extends uniquely to an invariant bilinear form on the Kac–Moody algebra, with [`[x, y] = (x, y) ν⁻¹(α)`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/InvariantForm.html#TauCeti.KacMoody.lie_eq_invariantForm_smul_toDual_symm) for opposite root vectors (Kac, Theorem 2.2).
- **The Verma character formula** ([`formalCharacter_vermaModule_eq_formalExp_mul_ringInverse`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Verma/Character.html#TauCeti.KacMoody.formalCharacter_vermaModule_eq_formalExp_mul_ringInverse)) — `ch M(λ) = e^λ ∏_{α>0}(1 − e^{−α})^{−mult α}` for every weight `λ` (Kac, §9.2).
- **Multiplicativity of characters** ([`formalCharacter_tensorProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/TensorProduct.html#TauCeti.KacMoody.formalCharacter_tensorProduct)) — `ch(M ⊗ N) = ch M · ch N` in category `O`, which is [closed under tensor products](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/TensorProduct.html#TauCeti.KacMoody.IsCategoryO.tensorProduct), as its integrable part is.
- **Integrability of `L(λ)`** ([`isIntegrableO_irreducibleModule_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/CategoryO.html#TauCeti.KacMoody.isIntegrableO_irreducibleModule_iff)) — `L(λ)` lies in integrable `O` exactly when `λ` is dominant integral. On integrable modules, [weight multiplicities are Weyl-symmetric](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Integrable/Weyl.html#TauCeti.KacMoody.rank_weightSpace_smul) (Kac, §§3.5–3.7).
- **The Weyl group is a Coxeter group** ([`weylCoxeterSystem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/Weyl/Coxeter.html#TauCeti.CartanRealization.weylCoxeterSystem)) — its reflections are exactly the [reflections in positive real roots](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/Weyl/RealCoroot.html#TauCeti.CartanRealization.exists_realReflection_of_isReflection), and its Tits cone is [convex](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/Weyl/RealCoroot.html#TauCeti.CartanRealization.convex_titsCone) (Kac, Propositions 3.12–3.13).

### Notable definitions and infrastructure

- **The presented Kac–Moody algebra** ([`PresentedLieAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Basic.html#TauCeti.KacMoody.PresentedLieAlgebra)) is built on the full realization. It has Cartan injectivity, the triangular decomposition, Chevalley involutions and functoriality in realizations.
- **Category `O` and its characters** ([`IsCategoryO`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/CategoryO.html#TauCeti.KacMoody.IsCategoryO), [`formalCharacter`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Character.html#TauCeti.KacMoody.formalCharacter)) are closed under submodules, quotients and tensor products. Characters are additive on exact sequences and multiplicative.
- **The simple Weyl intertwiner** ([`simpleWeylIntertwiner`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Integrable/Intertwiner.html#TauCeti.KacMoody.simpleWeylIntertwiner)), `exp(eᵢ) exp(−fᵢ) exp(eᵢ)`, carries `M_μ` onto `M_{sᵢμ}` and implements the Weyl automorphism of the algebra. Through it, [real root vectors act locally nilpotently](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/Integrable/Intertwiner.html#TauCeti.KacMoody.locallyNilpotent_toEnd_of_mem_realRootSpace).

### Roadmap coverage

- **Layer 0** is done.
- **Layer 1** is partial. The invariant form of 1.3 now exists, is unique and has its Gram identities. Its nondegeneracy is only [reduced to the absence of nonzero ideals meeting `H` trivially](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/KacMoody/InvariantForm.html#TauCeti.KacMoody.nondegenerate_invariantForm_iff). Still missing are the Levi embeddings of 1.1 and the affine loop picture of 1.5.
- **Layer 2** is partial, with one gap left. It has the Tits cone with convexity and Kac's finiteness description, minimal coset representatives with the [orbit bijection](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/Weyl/TitsCone.html#TauCeti.CartanRealization.parabolicQuotientEquivOrbit), and the real-root sign tests and cover theorem for the parabolic Bruhat order. The missing piece is the criterion that the Tits cone is everything exactly in finite type.
- **Layer 3** is partial:
  - 3.1 is done except for the finite-type comparison.
  - 3.2 has the integrability criterion, Weyl symmetry, the simple intertwiners and local nilpotence of real root vectors. It lacks the braid relations and the presentation of `L(λ)` by `fᵢ^{λ(hᵢ)+1} v_λ`.
  - 3.3 has `O` and integrable `O`, closed under submodules, quotients and tensor products. It lacks direct sums, the Casimir operator and complete reducibility.
  - 3.4 has the contravariant duals and form. It lacks the weight-negating dual `M^∨`.
- **Layer 4** is partial. 4.1 and 4.3 are done. 4.2 has additivity and the tensor formula but not the scalar-change formula. 4.4 and 4.5 have not begun.
- **Layer 5** is partial. Root operators and path analysis exist for generic linear forms. The LS paths of 5.3–5.4 are not established over Kac–Moody realizations.
- **Layers 6–9** are untouched.

## The frontier

- **The Casimir operator and complete reducibility (3.3).** The form on `𝔤` and the [strict Casimir norm inequality](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Realization/InvariantForm/Dual.html#TauCeti.CartanRealization.InvariantForm.dualForm_add_lt_of_rootLE) are in place. Building `Ω` from dual bases of `𝔤_α` and `𝔤_{−α}` needs those pairings to be nondegenerate, and that is still conditional on the ideal hypothesis above.
- **The Weyl–Kac formula and the denominator identity (4.4).** The Verma character, the Euler product, Weyl symmetry and multiplicative characters are ready. The proof waits on the Casimir.
- **Braid relations and the presentation of `L(λ)` (3.2).** The simple intertwiners exist. What remains is their braid relations and the quotient description of `L(λ)` by the relations `fᵢ^{λ(hᵢ)+1} v_λ = 0`.
- **The rest of `O` and its duals (3.3, 3.4, 4.2).** What remains is direct sums, the weight-negating dual `M^∨` and the scalar-change formula for characters.
- **Kac–Moody LS paths (5.3–5.4).** The parabolic Bruhat order with its real-root exchange facts is now available for a possibly infinite `W`. LS paths, chains and bonds over a realization are the next step.
