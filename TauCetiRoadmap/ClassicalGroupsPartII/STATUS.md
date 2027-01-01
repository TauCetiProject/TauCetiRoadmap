<!--tauceti-status:v1 {"roadmap":"ClassicalGroupsPartII","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer CG.0","remaining":"GSp base-change Hopf comparison, maximality/Borel/Sp comparison of the diagonal torus, normalizer Weyl group, representation descent along the cover","state":"partial"},{"id":"Layer CG.1","state":"untouched"},{"id":"Layer CG.2","remaining":"formal torus character, injectivity of character restriction, characters of primitive representations, rational character isomorphism","state":"partial"},{"id":"Layer CG.3","remaining":"tensor-constituent subring, tensor-occurrence criterion, constituent character isomorphism, tensor generation","state":"partial"}],"readme_sha":"622d2089641bf305e5747ed62d14101d5787c70ff0c25f8b9fa7d3fc26708569","roadmap":"ClassicalGroupsPartII","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: ClassicalGroupsPartII

This file documents the status of the ClassicalGroupsPartII roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The integral Laurent side is complete. The support criterion, the full invariant presentation and the positive invariant presentation, which are the three Laurent-polynomial headlines of the roadmap, are all proved. GSp₂g has its coordinate Hopf algebra, central isogeny, reductivity over every field and a diagonal torus. The torus is not yet shown to be maximal, and the field-extension comparison, the normalizer Weyl group and all of the representation theory (Layer CG.1 and the comodule halves of CG.2 and CG.3) have not begun.

### Named results

- **The positive invariant presentation** (Yu, Remark 7.1.1): B_g^W is a polynomial ring over ℤ in t and F₁,…,F_g. Composed with the inclusion, it is the full presentation with coefficients extended to ℤ[T^±1] ([`positiveFundamentalCharacterEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/InvariantPresentation/Positive.html#TauCeti.SymplecticSimilitude.positiveFundamentalCharacterEquiv)).
- **The full invariant presentation** (Yu, Remark 7.1.1): the Weyl-invariant Laurent polynomials form a polynomial ring over ℤ[T^±1] in F₁,…,F_g, with T sent to the multiplier t ([`fundamentalCharacterEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/InvariantPresentation.html#TauCeti.SymplecticSimilitude.fundamentalCharacterEquiv)).
- **The support criterion** (Yu, (7.1.1)): for g ≥ 1, a Laurent polynomial lies in B_g exactly when each of its monomials t^m z^u has m + Σ min(u_i, 0) ≥ 0. Its coefficients may be negative ([`mem_positiveSubring`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/PositiveSubring.html#TauCeti.SymplecticSimilitude.mem_positiveSubring)).
- **Reductivity of GSp₂g**: the symplectic similitude group is reductive over every field, for every rank ([`reductiveCommHopfAlgProperty_finiteTypeCoordinateHopfAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/Reductive.html#TauCeti.SymplecticSimilitude.reductiveCommHopfAlgProperty_finiteTypeCoordinateHopfAlgebra)). It is proved directly over every field, not by the roadmap's planned transfer from ℚ through PELModuli.
- **The μ₂ central isogeny**: scalar multiplication 𝔾_m × G_C → GSim(C) is a finite, faithfully flat central isogeny, and its target is the fppf quotient by μ₂ ([`isCentralIsogeny_scalarMulMap`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/ConstantForm/Similitude/ScalarIsogeny.html#TauCeti.ConstantFormSimilitude.isCentralIsogeny_scalarMulMap)). For GSp on ℚ-points it is [not surjective](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/ScalarIsogeny.html#TauCeti.SymplecticSimilitude.not_surjective_scalarMulPoints_rat).

### Notable definitions and infrastructure

- **The GSp coordinate Hopf algebra** ([`coordinateHopfAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude.html#TauCeti.SymplecticSimilitude.coordinateHopfAlgebra)). Its points are the similitudes, and its multiplier kernel is Sp. It splits as [R[T^±1] ⊗ O(Sp₂g)](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/ShortExact.html#TauCeti.SymplecticSimilitude.tensorCoordinateAlgEquiv), and in rank one it is O(GL₂). CG.1's comodule theory has to be built on this algebra.
- **The diagonal torus of GSp₂g** ([`diagonalTorusCoordinateMap`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/DiagonalTorus.html#TauCeti.SymplecticSimilitude.diagonalTorusCoordinateMap)): a surjective coordinate morphism onto the group algebra of the weight lattice, taking the generic matrix to diag(z_i, t/z_i) and the multiplier to t. Formal torus characters of comodules (CG.2.1) can be defined through it.
- **The Laurent character algebra with its Weyl action** ([`weylLaurent`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/WeylAction.html#TauCeti.SymplecticSimilitude.weylLaurent)), together with the [positive invariant subring](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/PositiveSubring.html#TauCeti.SymplecticSimilitude.positiveInvariantSubring). They are the common carriers for every fixed-ring theorem in CG.2 and CG.3.

### Roadmap coverage

Layer CG.0 is partial:

- **Done:** CG.0.2 and CG.0.3. CG.0.2 has the isogeny, the fppf quotient and reductivity; CG.0.3 is the weight lattice and cover parity.
- **Done except one part:**
  - CG.0.1 lacks the field-extension comparison O_g(K) ≃ K ⊗_F O_g(F).
  - CG.0.5 lacks the identification of W_g with N(T)(K)/T(K).
- **Partial:** CG.0.4. The torus exists as a closed subgroup on points and coordinates. The maximal-torus property, the Borel and the Hopf-level comparison with the Sp₂g torus are missing.
- **Not begun:** CG.0.6, representation descent along the cover.

Layer CG.1 is untouched. Layer CG.2 is partial: CG.2.3 and CG.2.4 are done, and CG.2.1, 2.2, 2.5 and 2.6 are open. Layer CG.3 is partial: CG.3.1 and CG.3.2 are done, and CG.3.3–3.6 are open. All of the open parts of CG.2 and CG.3 need comodule representations.

## The frontier

- **Maximality of the GSp torus** (rest of CG.0.4): show that the kernel of the torus coordinate map is a maximal torus, choose the Borel, and compare with the Sp₂g torus at t = 1. The Sp₂g centralizer proof of [maximality of its diagonal torus](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/DiagonalTorus/Maximal.html#TauCeti.Symplectic.isMaximalTorus_diagonalTorusDefiningIdeal) is the model the roadmap names.
- **The normalizer Weyl group** (rest of CG.0.5): identify W_g = (S₂)^g ⋊ S_g with N(T)(K)/T(K) through the Sp₂g normalizer quotient, now that T exists.
- **Base change for GSp** (rest of CG.0.1): the Hopf comparison O_g(K) ≃ K ⊗_F O_g(F). The Sp analogue, [`coordinateHopfAlgebraBaseChangeIso`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/BaseChange.html#TauCeti.Symplectic.coordinateHopfAlgebraBaseChangeIso), is in the tree.
- **Algebraic representations** (CG.1, CG.2.1): the standard representation, the multiplier twists ν^m, the primitive powers P_k and the formal torus character on comodules. The torus is no longer the obstacle. The Hom-space and weight-space comparison over field extensions (CG.1.6) is still missing.
- **Representation descent along the cover** (CG.0.6): this needs ReductiveGroups' central-quotient-representations contract. No GSp instance of it was found.
