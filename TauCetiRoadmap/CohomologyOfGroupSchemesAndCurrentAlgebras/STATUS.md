<!--tauceti-status:v1 {"roadmap":"CohomologyOfGroupSchemesAndCurrentAlgebras","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2's compatibility with connecting maps, the colimit theorem (1.3), 1.4 in pro-unipotent form, rational hypercohomology (1.5)","state":"partial"},{"id":"Layer 2","remaining":"injectivity of O(G) over O(N) (2.2), Shapiro's lemma, invariants to the quotient, the Hochschild–Serre spectral sequence, semidirect products (2.6)","state":"partial"},{"id":"Layer 3","remaining":"3.1's filtered colimits, Hochschild–Serre reduction and product theorem; the comparison map 3.2; Hochschild's theorems 3.3–3.4","state":"partial"},{"id":"Layer 4","remaining":"everything, starting with 4.1's currents g[t], tg[t] and their weight grading","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"23c567b767c1220a1fd36412fdb770c9053b82be776365c021068105c28ba900","roadmap":"CohomologyOfGroupSchemesAndCurrentAlgebras","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: CohomologyOfGroupSchemesAndCurrentAlgebras

This file documents the status of the CohomologyOfGroupSchemesAndCurrentAlgebras roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the summit theorems has landed. Layers 1–3 have real foundations. The group side has comodule descent (1.1), restriction on rational cohomology (1.2), 2.1's quotients, and a cohomological criterion for injectivity over unipotent groups that gives 1.4's vanishing statement. The Lie side has 3.1's long exact sequence and semidirect identification. Hochschild–Serre (for groups and for Lie algebras), the comparison map, current algebras and arc groups have not begun.

### Named results

- **The injectivity criterion for unipotent groups** — a representation `V` of a unipotent group `U`, of arbitrary type, is injective exactly when `H¹(U, V) = 0`. In that case `V ≅ Vᵁ ⊗ O(U)` is cofree and every `Hⁿ(U, V)` with `n > 0` vanishes ([`injective_iff_isZero_cohomology_one`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Unipotent/Injective.html#TauCeti.unipotentCommHopfAlgProperty.injective_iff_isZero_cohomology_one)). With trivial coefficients, a unipotent group with `H¹(U, k) = 0` has `O(U) = k` ([`algebraMap_bijective_of_isZero_cohomology_one`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Unipotent/Injective.html#TauCeti.unipotentCommHopfAlgProperty.algebraMap_bijective_of_isZero_cohomology_one)).
- **The long exact sequence in Lie algebra cohomology** — a short exact sequence of `L`-modules, with `L` projective over the base ring, gives `Hⁱ(L, M₁) → Hⁱ(L, M₂) → Hⁱ(L, M₃) → Hⁱ⁺¹(L, M₁)` naturally ([`cohomology_exact₂`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/LongExactSequence.html#TauCeti.LieModule.Cohomology.cohomology_exact₂)).
- **The relative complex of a semidirect sum** — for `L = H ⋉ I`, restriction to `I` is an isomorphism of complexes `C^•(L, H; M) ≅ C^•(I, M)^H` ([`relativeCochainComplexIsoInvariant`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/SemiDirect.html#TauCeti.LieModule.Cohomology.relativeCochainComplexIsoInvariant)).
- **Takeuchi's faithful flatness theorem** — a commutative Hopf algebra over a field is faithfully flat over each of its Hopf subalgebras, with no finiteness hypothesis ([`faithfullyFlat_val`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/Injective.html#Subalgebra.IsHopfSubalgebra.faithfullyFlat_val)).
- **The Takeuchi correspondence** — `B ↦ A·B⁺` is an order isomorphism from Hopf subalgebras onto normal Hopf ideals ([`orderIsoNormalHopfIdeal`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Coinvariants/Takeuchi/OrderIso.html#TauCeti.CommHopfAlgCat.HopfSubalgebra.orderIsoNormalHopfIdeal)), and `G → G/N` [is an `N`-torsor](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Coinvariants/Takeuchi/Kernel.html#TauCeti.HopfIdeal.IsNormal.canonicalMap_bijective).

### Notable definitions and infrastructure

- **Restriction on rational cohomology** — [`cohomologyRestrict`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Cohomology/Restriction.html#TauCeti.Comodule.Cohomology.cohomologyRestrict) is the map `Hⁿ(H, M) → Hⁿ(K, M)` along a bialgebra map `φ : H → K`. It is functorial, [natural in the coefficients](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Cohomology/Restriction.html#TauCeti.Comodule.Cohomology.cohomologyRestrict_naturality), and in degree zero it is [the inclusion of invariants](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Cohomology/Restriction.html#TauCeti.Comodule.Cohomology.coe_cohomologyZeroIso_hom_cohomologyRestrict). 1.3, 2.3, 2.6 and 3.2 build on it.
- **Descent of comodules to a finite stage** — a finitely presented comodule over a directed colimit of coalgebras [descends to some stage](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/DirectLimit.html#TauCeti.Comodule.exists_comoduleFactor_ofCoalgHom), 1.1's input to the colimit theorem.
- **The invariant subcomplex** — [`invariantCochainComplex`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/Basic.html#TauCeti.LieModule.Cohomology.invariantCochainComplex), the subcomplex `C^•(L, M)^{L'}` that the Hochschild–Serre reduction will compare with `Hⁿ(L, M)^{L'}`.

### Roadmap coverage

Layers 1, 2 and 3 are partial, and Layers 4 and 5 are untouched.

- **Layer 1.** 1.1 is in place. 1.2's restriction map is present, but searches found no compatibility with connecting maps. 1.4 is proved for groups that are unipotent in the comodule sense, but not in its pro-unipotent form. Nothing was found for the colimit theorem (1.3) or for rational hypercohomology (1.5).
- **Layer 2.** 2.1 is present. Nothing was found for 2.2–2.6, from injectivity of `O(G)` over `O(N)` through Hochschild–Serre to semidirect products.
- **Layer 3.** 3.1 has its long exact sequence and semidirect identification. It lacks filtered colimits, the Hochschild–Serre reduction and the product theorem. Nothing was found for 3.2–3.4.
- **Layers 4 and 5.** Tau Ceti's currents, continuous Lie cochains and jet and positive-loop Hopf algebras are supplier material. Nothing realising 4.1's statements about `t𝔤[t]`, or any cohomology of currents or jet groups, was found.

## The frontier

- **Pro-unipotent detection (1.4)** — the vanishing theorem exists for unipotent groups of arbitrary type. What remains is that a directed union of unipotent Hopf subalgebras is unipotent in this sense, and the comparison with smooth unipotence over a general field. The tree has the latter only over algebraically closed fields.
- **Finishing 1.2 and the colimit theorem (1.3)** — the restriction map still needs compatibility with connecting maps. Then `colim Hⁿ(Aᵢ, M) ≅ Hⁿ(A, M)` should follow from 1.1's descent and exactness of filtered colimits.
- **The Hochschild–Serre reduction for Lie algebras (3.1)** — `Hⁿ(𝔤, 𝔯; M) ≅ Hⁿ(𝔫, M)^𝔯` for semisimple `𝔯` and locally finite `M`, then the product theorem. What remains is exactness of `𝔯`-invariants on locally finite modules.
- **Injectivity of `O(G)` over a normal subgroup (2.2)** — the next step toward Shapiro's lemma and the Hochschild–Serre spectral sequence (2.3–2.5), using 2.1's faithful flatness and torsor statement.
- **The comparison map Φ (3.2)** — `M^G = M^𝔤` for connected `G`, then `Φ : Hⁿ(G, M) → Hⁿ(𝔤, M)` as a morphism of δ-functors. The Lie-side δ-functor and the group-side restriction now exist. Universality of rational cohomology is still needed.
