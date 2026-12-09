<!--tauceti-status:v1 {"roadmap":"ModularityAndLanglandsExtensionsPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 6","remaining":"Thorne's p-adic level raising to an ordinary Steinberg lift (§6.9); needs definite unitary automorphic forms and their Galois representations","state":"untouched"},{"id":"Layer 9","remaining":"simultaneous patching of the rank-two and symmetric-power pseudodeformation rings, and regularity transferring automorphy","state":"untouched"},{"id":"Layer 11","remaining":"automorphy of the untwisted tensor r_π ⊗ Sym^{r−1} r_σ (§11.10)","state":"untouched"},{"id":"Layer 12","remaining":"functoriality lifting for a tensor with one factor fixed (§12.7)","state":"untouched"},{"id":"Layer 13","remaining":"residual twisted-tensor witnesses and the induction proving SP_n for all n (§13.10)","state":"untouched"},{"id":"Layer 14","remaining":"self-twist vs CM comparison; the entireness theorems of §§14.4–14.5; Theorems A, B, E (§§14.1–14.3); §14.6","state":"partial"}],"readme_sha":"33df6db9dbca2b4fe75163c3f9c344c347419522cf0ae5ad37aa1012628d3ce1","roadmap":"ModularityAndLanglandsExtensionsPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: ModularityAndLanglandsExtensionsPartII

This file documents the status of the ModularityAndLanglandsExtensionsPartII roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the roadmap's headline theorems is proved. Symmetric power functoriality, Theorems A, B and E, and the holomorphy of symmetric power L-functions are all still open. What exists is the elementary layer that the README says can be built first: the two definitions in which Layer 14's Lean targets are stated, with their algebraic API. Layer 14 is therefore partial, and Layers 6, 9 and 11–13, which make up the whole of the Newton–Thorne induction, have not begun.

### Notable definitions and infrastructure

- **The symmetric power Euler factor** ([`symPowerEulerFactor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerProduct/SymPower.html#TauCeti.symPowerEulerFactor)) is the product of 1 − αʲβⁿ⁻ʲx over 0 ≤ j ≤ n, the factor at p of L(s, Symⁿ f) up to a shift. It comes with an [Euler polynomial](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerProduct/SymPower.html#TauCeti.symPowerEulerPolynomial) of [exact degree n + 1](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerProduct/SymPower.html#TauCeti.natDegree_symPowerEulerPolynomial). It also comes with the fact that the factor [depends only on α + β and αβ](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerProduct/SymPower.html#TauCeti.symPowerEulerFactor_eq_of_add_eq_of_mul_eq), so the target statements do not depend on how the Satake parameters are ordered.
- **Symmetric power factors of newforms.** For n = 1 and n = 2 the factor is computed from a_p and the nebentypus ([first](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/SymPower.html#HeckeRing.GL2.Newform.symPowerEulerFactor_one_of_satakeParameters_eq_pair), [second](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/SymPower.html#HeckeRing.GL2.Newform.symPowerEulerFactor_two_of_satakeParameters_eq_pair)). The [Euler product of the first symmetric power equals L(s, f)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/SymPower.html#HeckeRing.GL2.Newform.LSeries_eulerProduct_hasProd_symPowerEulerFactor_one) for Re s > (k + 1)/2. This is the convergence half of the n = 1 case of §14.4.
- **Quadratic self-twists** ([`HasQuadraticSelfTwist`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/QuadraticSelfTwist.html#HeckeRing.GL2.Newform.HasQuadraticSelfTwist)) are the coefficient form of the non-CM hypothesis: a nontrivial quadratic Dirichlet character at a positive modulus that fixes a_p away from the level and the modulus. The witness survives enlarging the modulus. The predicate holds [exactly when the form is its own primitive twist by such a character](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/QuadraticSelfTwist.html#HeckeRing.GL2.Newform.hasQuadraticSelfTwist_iff_exists_coe_primitiveTwist_eq), which ties it to the existing theory of twisting newforms.

### Roadmap coverage

Layers 6 (level raising to Steinberg), 9 (patching for symmetric powers), 11 (the untwisted tensor), 12 (tensor functoriality lifting) and 13 (residual witnesses and the induction proving SP_n) are untouched. The roadmap's own target file records that their statements cannot yet be written down against the current carriers, because it lacks automorphic representations of GL_n and of definite unitary groups, their Galois representations, and deformation rings. Layer 14 is partial. The definitions and elementary API of §§14.4–14.5 are done, including enlarging the modulus and the comparison with primitive twists. Still open in Layer 14:

- the comparison of `HasQuadraticSelfTwist` with the automorphic non-CM condition;
- the two analytic theorems of §§14.4–14.5;
- Theorems A, B and E (§§14.1–14.3);
- the entireness of Λ(Symⁿ E, s) for non-CM elliptic curves (§14.6).

## The frontier

- **Self-twist equals CM.** Prove that π_f is CM in the sense of GL2AutomorphicRepresentationsAndTransfer §R16.4.6 exactly when `HasQuadraticSelfTwist f` holds. One direction compares Hecke eigenvalues. The other needs both the trace and the determinant, plus strong multiplicity one (AutomorphicLFunctionsAndLocalFactors AL.3.7.1). This target does not depend on the induction.
- **Holomorphy in level one (§14.4).** Prove `symPowerEulerProduct_levelOne_entire` for all n ≥ 1. The algebra of the Euler factors is in place, but the theorem needs the cuspidal Symⁿ π_f of §14.2, and so §13.10, together with Godement–Jacquet entireness and the convergence bounds of AL.2.4.1, AL.3.3.8 and AL.3.6.1.
- **Holomorphy away from the level (§14.5).** Prove `symPowerEulerProduct_entire_of_not_hasQuadraticSelfTwist`. This needs the self-twist comparison above and functoriality for every non-CM newform (§14.3).
- **Level raising to Steinberg (§6.9) and symmetric power patching (Layer 9).** These are the entry points of the induction. Both are blocked on carriers that the roadmap says are missing: automorphic representations of definite unitary groups with their Galois representations, and the residually reducible deformation theory of PotentialAutomorphyInfrastructurePartII.
- **The untwisted tensor and tensor functoriality lifting (Layers 11–12).** These are blocked on the same deformation, patching and Galois-representation carriers, and Layer 11 also needs a Steinberg seed from Layer 6.
