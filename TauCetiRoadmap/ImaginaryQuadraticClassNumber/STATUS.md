<!--tauceti-status:v1 {"roadmap":"ImaginaryQuadraticClassNumber","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"small-power inclusion for 2 inert, the 2-inert 3-ramified level-three norm, then the field and thirteen-orders theorems","state":"partial"}],"readme_sha":"80734c9d8a1cf8a3676cb31108cc6870c123c47c17643c70309d402bcfb0f3c8","roadmap":"ImaginaryQuadraticClassNumber","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: ImaginaryQuadraticClassNumber

This file documents the status of the ImaginaryQuadraticClassNumber roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the arithmetic of imaginary quadratic orders, the analytic class number formula, and Siegel's theorem with finiteness of fields of bounded class number. Layer 3 is partial. The branch of the effective proof where 2 is not inert is now closed. The branches with 2 inert, and the final field and order theorems, are not proved, so completeness of the list of nine fields is not yet proved in general.

### Named results

- **Siegel's theorem** — for every ε > 0 there is c > 0 with c N^(−ε) ≤ Re L(1, χ) for every nonprincipal quadratic character χ of level N ([`quadratic_LFunction_siegel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/Siegel.html#TauCeti.Multiquadratic.quadratic_LFunction_siegel)). With the class number formula, it shows that only finitely many imaginary quadratic fields have class number at most B, with ineffective constants.
- **The analytic class number formula** — h = w√|D| L(1, χ_D)/(2π) for an imaginary quadratic field of discriminant D ([`classNumber_eq_card_units_mul_LFunction_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/DedekindZeta.html#TauCeti.NumberField.classNumber_eq_card_units_mul_LFunction_one)).
- **Singular moduli generate class fields** (Cox, Theorem 11.1) — the Hilbert class field of K is K(j(τ_D)) ([`adjoin_j_cmPoint_eq_hilbertClassField_fieldRange`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ComplexMultiplication/RingClassField/CMPoint.html#TauCeti.ClassFieldTheory.adjoin_j_cmPoint_eq_hilbertClassField_fieldRange)), and the ring class field of ℤ + f𝒪_K is K(j(fτ_D)).
- **Shin's Theorem 5.2(i)** — an imaginary quadratic field of class number one in which 2 is not inert has D > −31 ([`neg_thirty_one_lt_discr_of_classNumber_eq_one_of_discr_emod_eight_ne_five`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassNumberOne/LevelTwo.html#TauCeti.NumberField.neg_thirty_one_lt_discr_of_classNumber_eq_one_of_discr_emod_eight_ne_five)).
- **The easy direction of class number one** — the nine Heegner discriminants have class number one ([`classNumber_eq_one_of_mem_heegnerDiscriminants`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassNumberOne/HeegnerNumbers.html#TauCeti.NumberField.classNumber_eq_one_of_mem_heegnerDiscriminants)), and so do the thirteen order discriminants. Completeness is proved for D > −51 and, by the theorem above, whenever 2 is not inert.

### Notable definitions and infrastructure

- **Multiplication-matrix reciprocity** ([`periodMatrixQuotientArtinEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/MatrixReciprocity/Basic.html#TauCeti.ClassFieldTheory.periodMatrixQuotientArtinEquiv)) identifies Gal(K_(N)/H_K) with the level-N multiplication matrices modulo the actual units. The relative version for N ∣ N′ also holds, and in both versions norms are products over the group. At any quadratic point τ, a ring endomorphism of ℂ fixing τ and j(τ) acts on values of F_N through a multiplication matrix ([`exists_mem_periodMatrixGroup_forall_unop_modularFunctionFieldGLAction_apply_ofQuotient_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/FunctionField/Value/QuadraticConjugate.html#TauCeti.exists_mem_periodMatrixGroup_forall_unop_modularFunctionFieldGLAction_apply_ofQuotient_eq)). This closed the branch where 2 is not inert.
- **Siegel functions** are integral over ℤ[j] at every level ([`isIntegral_siegelFunction_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SiegelFunction/Integral.html#TauCeti.ModularForm.isIntegral_siegelFunction_div)). Shin's normalized Siegel units lie in F_N, carrying the explicit action of GL₂(ℤ/N) on F_N.
- **The cubic-generator step** ([`mem_of_map_minpoly_pow_four_eq_gammaTwo`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassNumberOne/CubicGenerator.html#TauCeti.ModularForm.mem_of_map_minpoly_pow_four_eq_gammaTwo)) recovers D from a real algebraic integer of degree 3 over K whose fourth-power cubic is X³ − γ₂(τ_D)X − 16. The inert branch reduces to it once §3.3 supplies the generator.

### Roadmap coverage

**Layers 1 and 2** are done. **Layer 3** is partial.

- §3.2 is complete.
- §3.1 is complete except for the Artin-symbol form of the reciprocity law, that the symbol of M sends F(τ_D) to F^M(τ_D), on all of F_N. That form is proved on ℚ(ζ_N)(j), and the Galois-conjugate form above holds for every F_N.
- In §3.3, integrality at CM points and j(τ_D) ∈ ℤ at h = 1 are in place. The norm x, its divisibility of 2¹², the two j-formulas and the small-power inclusion for 2 inert are not proved.
- §3.4's branch with 2 not inert is done. The branch with 2 inert and 3 ramified is not.
- §3.5's application is available given a real cubic generator, and §3.6 recovers D from j = v³.
- The field theorem and the thirteen-orders theorem are not proved.

## The frontier

- **The small-power inclusion for 2 inert (§3.3)**: show that ξ = ζ₈g₀(τ_D) lies in K_(2), is real and integral, and generates K_(2) over H_K. Also show that the conjugates of ξ⁴ are the roots of X³ − γ₂(τ_D)X − 16. The cubic-generator theorem then gives the six values of γ₂ and recovers D. Relative reciprocity between levels and the Galois action on values are in place.
- **The branch with 2 inert and 3 ramified (§3.4)**: prove D ≡ 21 mod 24 and compute the three conjugates of g_(0,1/3)(τ_D)¹² through the level-three matrices. Then bound their product with the level-three estimate already proved, which rules out D ≤ −51.
- **The field and order theorems (§3.6)**: assemble `classNumber_eq_one_iff_discr_mem` from the three branches and the exceptional fields. The thirteen-orders theorem then follows from [`card_pic_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/Quadratic/ClassNumberOne.html#TauCeti.GlobalNumberFields.NumberFieldOrder.card_pic_eq_one_iff).
- **The README's own §3.1 and §3.3 statements**: two items are still unproved, the Artin-symbol law on all of F_N and the norm x with its j-formulas. The branch with 2 not inert was closed without them, so they may not be needed for the classification.
