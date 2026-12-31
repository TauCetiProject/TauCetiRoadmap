<!--tauceti-status:v1 {"roadmap":"ImaginaryQuadraticClassNumber","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"small-power inclusion for 2 inert and 3 unramified (the real cubic generator), then the field theorem and the thirteen-orders theorem","state":"partial"}],"readme_sha":"80734c9d8a1cf8a3676cb31108cc6870c123c47c17643c70309d402bcfb0f3c8","roadmap":"ImaginaryQuadraticClassNumber","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: ImaginaryQuadraticClassNumber

This file documents the status of the ImaginaryQuadraticClassNumber roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the arithmetic of imaginary quadratic orders, the analytic class number formula, and Siegel's theorem with finiteness of fields of bounded class number. Layer 3 is partial. Both branch exclusions of §3.4 are proved, so a class-number-one field outside the known list must have 2 inert and 3 unramified. That six-value branch and the final field and order theorems are not proved, so the list of nine fields is not yet known to be complete.

### Named results

- **Siegel's theorem** — for every ε > 0 there is c > 0 with c N^(−ε) ≤ Re L(1, χ) for every nonprincipal quadratic character χ of level N ([`quadratic_LFunction_siegel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/Siegel.html#TauCeti.Multiquadratic.quadratic_LFunction_siegel)). With the class number formula, it gives finitely many imaginary quadratic fields of class number at most B, with ineffective constants.
- **The analytic class number formula** — h = w√|D| L(1, χ_D)/(2π) for an imaginary quadratic field of discriminant D ([`classNumber_eq_card_units_mul_LFunction_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/DedekindZeta.html#TauCeti.NumberField.classNumber_eq_card_units_mul_LFunction_one)).
- **Singular moduli generate class fields** (Cox, Theorem 11.1) — the Hilbert class field of K is K(j(τ_D)) ([`adjoin_j_cmPoint_eq_hilbertClassField_fieldRange`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ComplexMultiplication/RingClassField/CMPoint.html#TauCeti.ClassFieldTheory.adjoin_j_cmPoint_eq_hilbertClassField_fieldRange)), and the ring class field of ℤ + f𝒪_K is K(j(fτ_D)).
- **The two branch exclusions** (Shin, Theorem 5.2) — a class-number-one field with 2 not inert has D > −31 ([`neg_thirty_one_lt_discr_of_classNumber_eq_one_of_discr_emod_eight_ne_five`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassNumberOne/LevelTwo.html#TauCeti.NumberField.neg_thirty_one_lt_discr_of_classNumber_eq_one_of_discr_emod_eight_ne_five)), and one with 3 ramified has D = −3 ([`discr_eq_neg_three_of_classNumber_eq_one_of_three_dvd_discr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassNumberOne/ThreeRamified.html#TauCeti.NumberField.discr_eq_neg_three_of_classNumber_eq_one_of_three_dvd_discr)). Both use conjugate products of Siegel values at τ_D, not the norm x of §3.3.
- **The easy direction of class number one** — the nine Heegner discriminants have class number one ([`classNumber_eq_one_of_mem_heegnerDiscriminants`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassNumberOne/HeegnerNumbers.html#TauCeti.NumberField.classNumber_eq_one_of_mem_heegnerDiscriminants)), and so do the thirteen order discriminants. Completeness is known for D > −51 and in the two excluded branches.

### Notable definitions and infrastructure

- **Multiplication-matrix reciprocity** ([`periodMatrixQuotientArtinEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/MatrixReciprocity/Basic.html#TauCeti.ClassFieldTheory.periodMatrixQuotientArtinEquiv)) identifies Gal(K_(N)/H_K) with the level-N multiplication matrices modulo the actual units, with a relative version for N ∣ N′. A ring endomorphism of ℂ fixing a quadratic point τ and j(τ) acts on values of F_N through a multiplication matrix ([`exists_mem_periodMatrixGroup_forall_unop_modularFunctionFieldGLAction_apply_ofQuotient_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/FunctionField/Value/QuadraticConjugate.html#TauCeti.exists_mem_periodMatrixGroup_forall_unop_modularFunctionFieldGLAction_apply_ofQuotient_eq)). This is what drives both branch exclusions.
- **Weber's γ₂ at CM points** — γ₂(τ_D) lies in K(j(τ_D)) when 3 ∤ D ([`gammaTwo_cmPoint_mem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassNumberOne/GammaTwo.html#TauCeti.ModularForm.gammaTwo_cmPoint_mem)), so it is a rational integer at class number one ([`exists_intCast_eq_gammaTwo_cmPoint_of_classNumber_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassNumberOne/GammaTwo.html#TauCeti.NumberField.exists_intCast_eq_gammaTwo_cmPoint_of_classNumber_eq_one)). It rests on the cubic character of γ₂ under SL₂(ℤ), which factors through SL(2, ℤ/3).
- **The cubic-generator step** ([`mem_of_map_minpoly_pow_four_eq_gammaTwo`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassNumberOne/CubicGenerator.html#TauCeti.ModularForm.mem_of_map_minpoly_pow_four_eq_gammaTwo)) recovers D from a real algebraic integer of degree 3 over K whose fourth-power cubic is X³ − γ₂(τ_D)X − 16. The six-value branch reduces to it once that generator is supplied.

### Roadmap coverage

**Layers 1 and 2** are done. **Layer 3** is partial.

- §3.2 and §3.4 are complete. §3.4's second branch is proved for every field in which 3 ramifies, not only for those in which 2 is also inert.
- §3.1 is complete except for the Artin-symbol form of reciprocity on all of F_N, which is proved on ℚ(ζ_N)(j). The field of holomorphic modular-function values at τ_D is now known to be finite abelian over H_K.
- In §3.3, integrality at CM points, j(τ_D) ∈ ℤ and γ₂(τ_D) ∈ ℤ at h = 1 are in place. Not proved: the norm x, its divisibility of 2¹², the two j-formulas, and the small-power inclusion for ξ = ζ₈g₀(τ_D).
- §3.5's application is available given a real cubic generator, and §3.6 recovers D from j = v³. The field theorem and the thirteen-orders theorem are not proved.

## The frontier

- **The small-power inclusion for 2 inert, 3 unramified (§3.3)**: show that ξ = ζ₈g₀(τ_D) lies in K_(2), is real and integral, and generates K_(2) over H_K. Then show that the conjugates of ξ⁴ are the roots of X³ − γ₂(τ_D)X − 16. With γ₂(τ_D) ∈ ℤ now proved, the cubic-generator theorem would then give the six values and recover D. This is the last mathematical gap in the classification.
- **The field theorem (§3.6)**: assemble `classNumber_eq_one_iff_discr_mem` from the two proved branch exclusions, the six-value branch and the exceptional fields, with its radicand, PID and UFD forms.
- **The thirteen orders (§3.6)**: `pic_eq_one_iff_discr_mem` should then follow from the field theorem and [`card_pic_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/Quadratic/ClassNumberOne.html#TauCeti.GlobalNumberFields.NumberFieldOrder.card_pic_eq_one_iff).
- **The README's own §3.1 and §3.3 statements**: the Artin-symbol law on all of F_N and the norm x with its j-formulas are unproved. Both branch exclusions were proved without them, so the classification may not need them.
