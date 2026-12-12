<!--tauceti-status:v1 {"roadmap":"ModularityAndLanglandsExtensionsPartII","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 6","remaining":"Thorne's p-adic level raising to an ordinary Steinberg lift (§6.9); needs definite unitary automorphic forms and their Galois representations","state":"untouched"},{"id":"Layer 9","remaining":"simultaneous patching of the rank-two and symmetric-power pseudodeformation rings, and regularity transferring automorphy","state":"untouched"},{"id":"Layer 11","remaining":"automorphy of the untwisted tensor r_π ⊗ Sym^{r−1} r_σ (§11.10)","state":"untouched"},{"id":"Layer 12","remaining":"functoriality lifting for a tensor with one factor fixed (§12.7)","state":"untouched"},{"id":"Layer 13","remaining":"residual twisted-tensor witnesses and the induction proving SP_n for all n (§13.10)","state":"untouched"},{"id":"Layer 14","remaining":"self-twist vs CM comparison; the holomorphy theorems of §§14.4–14.5; Theorems A, B, E (§§14.1–14.3); §14.6","state":"partial"}],"readme_sha":"fcec3f056cc78a0864dc267d975aacc6e6d23f1c67b005a2fb090995d66ac816","roadmap":"ModularityAndLanglandsExtensionsPartII","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: ModularityAndLanglandsExtensionsPartII

This file documents the status of the ModularityAndLanglandsExtensionsPartII roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the roadmap's headline theorems is proved. Symmetric power functoriality, Theorems A, B and E, and the holomorphy of symmetric power L-functions are all open. Layer 14 is partial: it has the two definitions in which its Lean targets are stated, their algebraic API, and the fact that level-one forms satisfy the non-CM hypothesis. Layers 6, 9 and 11–13, which make up the whole of the Newton–Thorne induction, have not begun.

### Named results

- **No quadratic self-twists in level one** — [a newform of level one has no quadratic self-twist](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/QuadraticSelfTwist.html#HeckeRing.GL2.Newform.not_hasQuadraticSelfTwist), so every level-one eigenform meets the coefficient form of the non-CM hypothesis. The README uses this check in §§14.1 and 14.5. The proof works with q-expansions rather than with ramification: [a level-one cusp form fixed by twisting by a nontrivial primitive character has a₁ = 0](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Twist/LevelOne.html#CuspForm.qExpansion_coeff_one_eq_zero_of_isPrimitive_of_mul_coeff_eq), via [a Gauss-sum identity at the cusp 0](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/GaussSum.html#DirichletCharacter.IsPrimitive.sum_units_dft_mul_stdAddChar_neg_inv).
- **The first symmetric power is L(s, f)** — the [Euler product of the first symmetric power factors equals L(s, f)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/SymPower.html#HeckeRing.GL2.Newform.LSeries_eulerProduct_hasProd_symPowerEulerFactor_one) for Re s > (k + 1)/2. This is the convergence half of the n = 1 case of §14.4.

### Notable definitions and infrastructure

- **The symmetric power Euler factor** ([`symPowerEulerFactor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerProduct/SymPower.html#TauCeti.symPowerEulerFactor)) is the product of the factors 1 − αʲβⁿ⁻ʲx over 0 ≤ j ≤ n, the factor at p of L(s, Symⁿ f) up to a shift. It [depends only on α + β and αβ](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerProduct/SymPower.html#TauCeti.symPowerEulerFactor_eq_of_add_eq_of_mul_eq), so the target statements do not depend on how the Satake parameters are ordered. For a newform, the n = 1 and n = 2 factors are computed from a_p and the nebentypus ([first](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/SymPower.html#HeckeRing.GL2.Newform.symPowerEulerFactor_one_of_satakeParameters_eq_pair), [second](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/SymPower.html#HeckeRing.GL2.Newform.symPowerEulerFactor_two_of_satakeParameters_eq_pair)).
- **Quadratic self-twists** ([`HasQuadraticSelfTwist`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/QuadraticSelfTwist.html#HeckeRing.GL2.Newform.HasQuadraticSelfTwist)) are the coefficient form of the non-CM hypothesis. A nontrivial quadratic character at a positive modulus fixes a_p away from the level and the modulus. The predicate holds [exactly when the form is its own primitive twist by such a character](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/QuadraticSelfTwist.html#HeckeRing.GL2.Newform.hasQuadraticSelfTwist_iff_exists_coe_primitiveTwist_eq). The identity [extends from primes to every index coprime to the level and modulus](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/QuadraticSelfTwist.html#HeckeRing.GL2.Newform.IsQuadraticSelfTwist.coeff_mul_eq_of_coprime).

### Roadmap coverage

Layers 6 (level raising to Steinberg), 9 (patching for symmetric powers), 11 (the untwisted tensor), 12 (tensor functoriality lifting) and 13 (residual witnesses and the induction proving SP_n) are untouched. The roadmap's target file records that their statements cannot yet be written against the current carriers. It lacks automorphic representations of GL_n and of definite unitary groups, their Galois representations, and deformation rings. Layer 14 is partial. The definitions and elementary API of §§14.4–14.5 are done, and so is the level-one non-self-twist check. Still open in Layer 14:

- the comparison of `HasQuadraticSelfTwist` with the automorphic non-CM condition;
- the two holomorphy theorems of §§14.4–14.5;
- Theorems A, B and E (§§14.1–14.3);
- the entireness of Λ(Symⁿ E, s) for non-CM elliptic curves (§14.6).

## The frontier

- **Self-twist equals CM.** Prove that π_f is CM in the sense of GL2AutomorphicRepresentationsAndTransfer §R16.4.6 exactly when `HasQuadraticSelfTwist f` holds. One direction compares Hecke eigenvalues. The other needs the trace, the determinant and strong multiplicity one (AutomorphicLFunctionsAndLocalFactors AL.3.7.1). This target is independent of the induction.
- **Holomorphy in level one (§14.4).** Prove `symPowerEulerProduct_levelOne_entire` for all n ≥ 1. The algebra of the Euler factors and the non-CM property of level-one forms are in place. The theorem still needs the cuspidal Symⁿ π_f of §14.2, and so §13.10, together with Godement–Jacquet entireness and the convergence bounds of AL.2.4.1, AL.3.3.8 and AL.3.6.1.
- **Holomorphy away from the level (§14.5).** Prove `symPowerEulerProduct_entire_of_not_hasQuadraticSelfTwist`. This needs the self-twist comparison above and functoriality for every non-CM newform (§14.3). With the level-one result now proved, the case N = 1 would contain §14.4.
- **Level raising to Steinberg (§6.9) and symmetric power patching (Layer 9).** These are the entry points of the induction. Both are blocked on carriers that the roadmap says are missing: automorphic representations of definite unitary groups with their Galois representations, and the residually reducible deformation theory of PotentialAutomorphyInfrastructurePartII.
- **The untwisted tensor and tensor functoriality lifting (Layers 11–12).** These are blocked on the same deformation, patching and Galois-representation carriers. Layer 11 also needs a Steinberg seed from Layer 6.
