<!--tauceti-status:v1 {"roadmap":"SelmerIwasawaCohomology","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"S-unit Kummer (0.9), the G_{F,S} case of 0.10, cup/Shapiro (0.11), restriction and corestriction for the 0.8 composite","state":"partial"},{"id":"Layer 2","remaining":"compact/rational 2.7, saturation (2.6), Sigma-enlargement in 2.9, ordinary filtrations, Pontryagin duals, coranks, Poitou-Tate, Selmer complexes","state":"partial"},{"id":"Layer 2A","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"d6a77e002e306c8afb0ca46085a1a3089e1528b4c3a4003eac1f330850a41dbf","roadmap":"SelmerIwasawaCohomology","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: SelmerIwasawaCohomology

This file documents the status of the SelmerIwasawaCohomology roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0 is done. p-adic Kummer theory is proved both algebraically and topologically, the local tensor comparison is known to be surjective but not injective, and the weak-semisimplicity theory of §§0.12–0.13 is complete. S-units, cup products and the compatibilities of the composite are still to come. Layer 2 has the Selmer-structure interface, the change-of-conditions sequence, the unramified and Greenberg conditions, duality for abstract Selmer data, and Rubin's description of Selmer groups over `G_{K,S}`. Saturation, coranks, Poitou–Tate and Selmer complexes are not there yet. Layers 2A, 3 and 4 have not begun.

### Named results

- **p-adic Kummer theory** — for every field K in which p is invertible, [continuous `H¹(G_K, ℤ_p(1))` is isomorphic to the multiplicative completion](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MultiplicativeCompletion/Kummer/Cohomology.html#TauCeti.padicKummerCohomologyEquiv) `(Kˣ)^ = lim_m Kˣ/(Kˣ)^(p^m)`. When the power-class quotients are discrete, the [topological version](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MultiplicativeCompletion/Kummer/Homeomorphism.html#TauCeti.padicKummerCohomologyContinuousLinearEquiv) is a homeomorphism.
- **Rubin's Lemma I.5.3** — let M be a T₁ (for instance discrete) `G_{K,S}`-module. The classes of `H¹(G_K, M)` inflated from `G_{K,S}` are [exactly those unramified at every finite place outside S](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RestrictedRamification/Unramified/Inflation.html#TauCeti.RestrictedRamification.range_explicitMap1_restrictionS). As a consequence, Selmer groups over `G_{K,S}` sit inside `H¹(K, M)`.
- **The change-of-conditions exact sequence** — if `L_v ≤ L'_v` at every place, then [`Sel_L → Sel_{L'} → ∏_v L'_v/L_v` is exact](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SelmerData/ChangeOfConditions.html#TauCeti.SelmerData.exact_inclusion_localConditionComparison). This generalises Mazur–Rubin (2.4).
- **Integral lifting of weak semisimplicity** — let σ be an endomorphism of a finite free module over a DVR. Suppose σ is weakly semisimple modulo the uniformizer and its generic fixed space is at least as large as the residual one. Then [σ is weakly semisimple](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FixedSubmodule/IntegralLifting.html#Module.End.isWeaklySemisimple_and_finrank_eq_of_residueField) both integrally and generically (Liu–Tian–Xiao–Zhang–Zhu, Lemma 2.1.5). On finite modules over a commutative ring, the property also passes to [invariant subquotients](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FixedSubmodule/WeaklySemisimple.html#Module.End.IsWeaklySemisimple.mapQ_restrict).
- **The local tensor comparison is not injective** — for every finite extension K of `ℚ_ℓ` and every prime p, the surjection from `Kˣ ⊗ ℤ_p` onto the completion [has a nonzero kernel](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MultiplicativeCompletion/Noninjective.html#TauCeti.padicCompletionUnitsOfTensorProduct_not_injective).

### Notable definitions and infrastructure

- **Selmer structures** — [`TopSelmerStructure`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SelmerStructure/Continuous/Basic.html#TauCeti.ContinuousCohomology.TopSelmerStructure) records local coefficient maps and local conditions on continuous `H¹`. Discrete Selmer structures can also be [pulled back along any continuous homomorphism of the global group](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SelmerStructure/Basic.html#TauCeti.ContCohomology.SelmerStructure.compGroupHom), which is how Selmer groups move between `G_{K,S}` and `G_K`.
- **The unramified condition** — the [unramified condition](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SelmerStructure/Continuous/Unramified.html#TauCeti.ContinuousCohomology.unramifiedCondition) is the kernel of restriction to a subgroup, and for discrete modules it is the image of inflation. Over a nonarchimedean local field with discrete inertia invariants, unramified `H¹` is the [Frobenius coinvariant quotient of `M^{I_K}`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/Cohomology.html#TauCeti.unramifiedH1AddEquivCoinvariants).
- **Dual Selmer data** — [`SelmerData.dual`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SelmerData/Dual.html#TauCeti.SelmerData.dual) takes orthogonal complements of the local conditions under supplied local pairings. It satisfies double duality and exchanges strict and relaxed modifications (the algebraic half of §2.13).

### Roadmap coverage

**Layer 0 is partial.** §§0.4–0.7, 0.12 and 0.13 are done. §0.5 includes the global fact that a number field has [infinitely many nth power classes for every n ≥ 2](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/PowerClasses.html#TauCeti.finite_powerClassQuotient_numberField_iff). §0.8 is done apart from its compatibilities, and §0.10 is done for the full `G_K`. Searches found nothing for the S-unit identification (§0.9), the `G_{F,S}` case of §0.10, or the cup-product and Shapiro compatibilities (§0.11). Restriction and corestriction are proved only for the limit Kummer map, not for the §0.8 composite.

**Layer 2 is partial.** §§2.1–2.5 and §2.8 have their library targets. §2.7 has the definition, the discrete inflation description and, over local fields, the coinvariant formula for discrete inertia invariants. §2.9 has Rubin's Lemma I.5.3. §2.13 has its algebraic duality. Searches found nothing for saturation (§2.6), ordinary filtrations (§2.8a), Pontryagin duals (§2.10), coranks (§2.11), Poitou–Tate (§§2.19–2.20) or Selmer complexes (§2.21 onward).

**Layers 2A, 3 and 4 are untouched.**

## The frontier

- **Compatibilities of p-adic Kummer theory (§0.8)** — restate restriction, and corestriction against the norm, for the composite isomorphism. They should follow from the existing limit-map versions through the compact-coefficient comparison.
- **Finishing Galois Selmer groups (§2.9)** — prove that enlarging Σ with unramified conditions leaves `Sel` unchanged, and do the roadmap's `μ₃` checks over ℚ.
- **Compact and rational unramified classes (§2.7)** — extend the inflation description and the formula `B^I/(Fr − 1)B^I` from discrete coefficients to finitely generated `ℤ_p`-modules and `ℚ_p`-spaces, through ArithmeticGaloisDuality §R02.2.3.
- **Saturation and divisibility (§2.6)** — show that the preimage `L_T` of an E-subspace is saturated and that the image `L_W` is divisible.
- **S-units and cup products (§§0.9, 0.11)** — prove `H¹(G_{F,S}, ℤ_p(1)) ≅ ℤ_p ⊗ 𝓞_{F,S}^×` and the norm–cup projection formula. Both wait on the S-unit Kummer sequence of ArithmeticGaloisDuality §R02.3.
