<!--tauceti-status:v1 {"roadmap":"CohomologyOfGroupSchemesAndCurrentAlgebras","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2's compatibility with connecting maps, the colimit theorem (1.3), rational hypercohomology (1.5)","state":"partial"},{"id":"Layer 2","remaining":"Shapiro's lemma beyond induction-acyclic coefficients (2.3), invariants to the quotient (2.4), Hochschild–Serre (2.5), semidirect products (2.6)","state":"partial"},{"id":"Layer 3","remaining":"3.1's filtered colimits, Hochschild–Serre reduction and product theorem; the comparison map 3.2; Hochschild's theorems 3.3–3.4","state":"partial"},{"id":"Layer 4","remaining":"everything, starting with 4.1's currents g[t], tg[t] and their weight grading","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"fc79129b7fc39a9b771142b39783b73a3f5d9e0a906fe2063382ee53581567a4","roadmap":"CohomologyOfGroupSchemesAndCurrentAlgebras","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: CohomologyOfGroupSchemesAndCurrentAlgebras

This file documents the status of the CohomologyOfGroupSchemesAndCurrentAlgebras roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the summit theorems has landed. 1.1, 1.4, 2.1 and 2.2 are complete, and Layers 1–3 each have partial foundations around them. Hochschild–Serre (for groups and for Lie algebras), the comparison map, rational hypercohomology, current algebras and arc groups have not begun.

### Named results

- **Pro-unipotent groups are detected by additive characters (1.4)**: if `O(G)` is a directed union of unipotent Hopf subalgebras and `H¹(G, k) = 0`, then `O(G) = k` ([`algebraMap_bijective_of_directed_of_isZero_cohomology_one`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Unipotent/ProUnipotent.html#TauCeti.algebraMap_bijective_of_directed_of_isZero_cohomology_one)). The route is that such a directed union [is itself unipotent](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Unipotent/ProUnipotent.html#TauCeti.unipotentCommHopfAlgProperty_of_directed).
- **The injectivity criterion for unipotent groups**: a representation `V` of a unipotent group `U`, of arbitrary type, is injective exactly when `H¹(U, V) = 0`. In that case `V ≅ Vᵁ ⊗ O(U)` and all higher cohomology vanishes ([`injective_iff_isZero_cohomology_one`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Unipotent/Injective.html#TauCeti.unipotentCommHopfAlgProperty.injective_iff_isZero_cohomology_one)).
- **Injectivity of the coordinate ring over a normal subgroup (2.2)**: over a field, `O(G)` is an injective `O(N)`-comodule ([`injective_corestrict_self`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Coinvariants/Injective.html#TauCeti.HopfIdeal.IsNormal.injective_corestrict_self)), so restriction to `N` [preserves injectives](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Coinvariants/Injective.html#TauCeti.HopfIdeal.IsNormal.preservesInjectiveObjects_corestrict). The same holds for any closed subgroup with affine quotient.
- **The Takeuchi correspondence**: `B ↦ A·B⁺` is an order isomorphism from Hopf subalgebras onto normal Hopf ideals ([`orderIsoNormalHopfIdeal`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Coinvariants/Takeuchi/OrderIso.html#TauCeti.CommHopfAlgCat.HopfSubalgebra.orderIsoNormalHopfIdeal)), with [faithful flatness](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/Injective.html#Subalgebra.IsHopfSubalgebra.faithfullyFlat_val) over every Hopf subalgebra and no finiteness hypothesis.
- **The long exact sequence in Lie algebra cohomology**: for `L` projective over the base ring, a short exact sequence of `L`-modules gives a natural long exact sequence ([`cohomology_exact₂`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/LongExactSequence.html#TauCeti.LieModule.Cohomology.cohomology_exact₂)).

### Notable definitions and infrastructure

- **Restriction on rational cohomology**: [`cohomologyRestrict`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Cohomology/Restriction.html#TauCeti.Comodule.Cohomology.cohomologyRestrict), `Hⁿ(H, M) → Hⁿ(K, M)` along a bialgebra map. It is natural in the coefficients and is the inclusion of invariants in degree zero. In degree one it is pullback of primitive elements, through [`H¹(G, k)` ≅ primitives](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Cohomology/Primitive.html#TauCeti.Comodule.Cohomology.cohomologyOneEquivPrimitiveElements). 1.3, 2.3 and 3.2 build on it.
- **Shapiro's lemma for induction-acyclic coefficients**: [`cohomologyInducedIsoOfRightAcyclic`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Cohomology/Induced/Acyclic.html#BialgHom.cohomologyInducedIsoOfRightAcyclic) identifies `Hⁿ(G, Ind V)` with the subgroup's cohomology of `V` whenever induction has no higher derived functors on `V`. This is the abstract form of 2.3.
- **The relative complex of a semidirect sum**: for `L = H ⋉ I`, [`relativeCochainComplexIsoInvariant`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/SemiDirect.html#TauCeti.LieModule.Cohomology.relativeCochainComplexIsoInvariant) gives `C^•(L, H; M) ≅ C^•(I, M)^H`. This is the starting point for the Hochschild–Serre reduction and for 3.4.

### Roadmap coverage

Layers 1, 2 and 3 are partial, and Layers 4 and 5 are untouched.

- **Layer 1.** 1.1 is done, and so is 1.4: its pro-unipotent statement is in place, and its comparison with smooth unipotence exists as [`smoothUnipotentCommHopfAlgProperty_iff_smooth_and_unipotent`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Unipotent/GeometricPoints.html#TauCeti.smoothUnipotentCommHopfAlgProperty_iff_smooth_and_unipotent). 1.2 has its restriction map and its Checks on `H¹`. Searches found no compatibility of restriction with connecting maps. Nothing was found for the colimit theorem (1.3) or for rational hypercohomology (1.5).
- **Layer 2.** 2.1 and 2.2 are done. Shapiro's lemma (2.3) is present only for induction-acyclic coefficients. Nothing was found for 2.4–2.6.
- **Layer 3.** 3.1 has its long exact sequence and semidirect identification, and the standard complex `U(L) ⊗ ⋀L` is [exact for free `L` of any rank](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/StandardComplex/Exact.html#TauCeti.LieAlgebra.standardComplex_exactAt). 3.1 still lacks filtered colimits, the Hochschild–Serre reduction and the product theorem. Nothing was found for 3.2–3.4.
- **Layers 4 and 5.** Tau Ceti has supplier material: currents, continuous Lie cochains, and jet and positive-loop Hopf algebras. Nothing realising 4.1's statements about `t𝔤[t]`, or any cohomology of currents or jet groups, was found.

## The frontier

- **Shapiro's lemma for normal subgroups (2.3)**: what remains is to show that induction from `O(N)` to `O(G)` preserves epimorphisms when `O(G)` is injective over `O(N)`, which 2.2 now supplies. Then the existing induction-acyclic Shapiro isomorphism applies.
- **Finishing 1.2 and the colimit theorem (1.3)**: restriction still needs compatibility with connecting maps. After that, `colim Hⁿ(Aᵢ, M) ≅ Hⁿ(A, M)` should follow from 1.1's descent and the exactness of filtered colimits.
- **The invariants functor to the quotient (2.4), then Hochschild–Serre (2.5)**: `(−)^N` into `O(G/N)`-comodules as a right adjoint to inflation, with `G/N` acting on `H^q(N, M)`. The spectral sequence itself waits on SpectralSequencesAndConvergencePartII 3.2.
- **The Hochschild–Serre reduction for Lie algebras (3.1)**: `Hⁿ(𝔤, 𝔯; M) ≅ Hⁿ(𝔫, M)^𝔯` for semisimple `𝔯` and locally finite `M`, then the product theorem. What is missing is exactness of `𝔯`-invariants on locally finite modules.
- **The comparison map Φ (3.2)**: `M^G = M^𝔤` for connected `G`, then `Φ : Hⁿ(G, M) → Hⁿ(𝔤, M)` as a morphism of δ-functors. Both δ-functors exist, but the universality of rational cohomology is not yet stated.
