<!--tauceti-status:v1 {"roadmap":"AnticyclotomicLocalUnits","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"conductor exponent and parity sets Ξ±, ω-projector and Λ₂-action (§0.2), rank-two freeness, inverse Tate twist, anticyclotomic quotient V∞*","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"assemble the auxiliary field with NCM.0/NCM.2 CM data; early zeta classes, Wiles reciprocity and the plus unit ξ* (§§4.2–4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"5bb3c543c6a416426cf8c9c709513529e6bc0e69b69a47c617cd7bea37fd10ad","roadmap":"AnticyclotomicLocalUnits","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: AnticyclotomicLocalUnits

This file documents the status of the AnticyclotomicLocalUnits roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is at an early stage. Layer 0 has the compact norm limit of principal units with coefficients in O and a continuous coordinatewise Galois action, plus the group-theoretic input to conductor parity. It still lacks the conductor exponent itself, the ω-component, the Iwasawa-algebra action, freeness, the Tate twist and the anticyclotomic quotient. Layer 4 has the auxiliary imaginary quadratic field. Nothing has landed for Layers 1–3 or 5–8, and neither main theorem is in sight.

### Named results

- **The auxiliary imaginary quadratic field**: for every odd prime p there is an imaginary quadratic field in which 2 splits into two distinct primes, p is inert, and p does not divide the class number. [`exists_auxiliaryQuadraticField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/AuxiliaryField.html#TauCeti.NumberField.exists_auxiliaryQuadraticField)
- **Splitting by the quadratic character**: in a quadratic field of discriminant D, a prime p splits when χ_D(p) = 1, stays prime when χ_D(p) = −1, and is unramified exactly when χ_D(p) ≠ 0. [`exists_span_natCast_eq_mul_of_fundamentalDiscriminantChar_discr_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/Character.html#TauCeti.Multiquadratic.exists_span_natCast_eq_mul_of_fundamentalDiscriminantChar_discr_eq_one), [`isPrime_span_natCast_of_fundamentalDiscriminantChar_discr_eq_neg_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/Character.html#TauCeti.Multiquadratic.isPrime_span_natCast_of_fundamentalDiscriminantChar_discr_eq_neg_one)
- **Finite free coefficients commute with limits, topologically**: for a finite free module M, the comparison M ⊗ lim F_n → lim (M ⊗ F_n) is a continuous linear equivalence. This is the comparison §0.2 uses to identify Ũ∞ with (lim P_n) ⊗ O. [`lTensorLimWithTopologyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/Tower/ContractionTopology.html#TauCeti.ModuleTower.lTensorLimWithTopologyEquiv)
- **Joint continuity of the Galois action on norm-compatible units**: compatible Galois actions on the levels give a coordinatewise action on the norm limit that is jointly continuous in the group and the module. [`continuous_uncurry_galoisRep`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Norm/GaloisAction.html#TauCeti.PrincipalUnitNormLimit.continuous_uncurry_galoisRep)
- **Characters of ℤ_p and their levels**: a continuous character of ℤ_p with finite image has order pʳ and kernel pʳℤ_p. In a family of quotients of sizes pⁿ of a topologically cyclic group, the first level through which such a character factors is r. This is the counting step behind c(χ) = r + 1 in §0.1. [`exists_orderOf_eq_pow_and_ker_eq_padicIntLevel`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/ProP/PadicInt/Character.html#ContinuousMonoidHom.exists_orderOf_eq_pow_and_ker_eq_padicIntLevel), [`isLeast_level_of_orderOf_eq_pow`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/ContinuousMonoidHom/CyclicQuotient.html#ContinuousMonoidHom.isLeast_level_of_orderOf_eq_pow)

### Notable definitions and infrastructure

- **Principal units as ℤ_p-modules.** Principal units of positive depth carry a ℤ_p-module structure, with p-adic exponentiation as scalar action, and the field norm is a continuous ℤ_p-linear map on them. Everything additive in Layers 0 and 1 is meant to rest on this. [`instModulePadicIntUnitFiltration`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/UnitFiltration/PadicModule.html#TauCeti.instModulePadicIntUnitFiltration)
- **The principal-unit norm limit.** The norm-compatible families form a closed, compact submodule of the product of the levels, with a universal property phrased in continuous linear maps. [`principalUnitNormLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Norm/Limit.html#TauCeti.principalUnitNormLimit)
- **The contraction topology.** On O ⊗ M this is the coarsest topology that makes every contraction against a linear form on O continuous. With it, the O-coefficient norm limit is a compact Hausdorff topological group. [`contractionTopology`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/ContractionTopology.html#TauCeti.contractionTopology)

### Roadmap coverage

- **Layer 0 is partial.** Most of §0.2 is in place: the O-coefficient norm limit, its compact topology, projections and extensionality, and a norm-compatible coordinatewise Galois action. The ω-projector e_ω and the extension of the action to Λ₂ are not in the tree index. §0.1 has its abstract input on characters of ℤ_p, but the conductor exponent and the sets Ξ⁺ and Ξ⁻ are not defined. §0.3 (rank-two freeness), §0.4 (the inverse Tate twist) and §0.5 (the anticyclotomic quotient V∞*) are untouched.
- **Layer 4 is partial.** Only the field-existence half of §4.1 has landed. Assembly with the CM character, period and auxiliary prime is missing, as are §§4.2–4.5.
- **Layers 1, 2, 3, 5, 6, 7 and 8 are untouched.** The tree index has no Lubin–Tate Coleman interpolation, Coates–Wiles derivatives, formal Kummer pairing or signed point modules.

## The frontier

- **Conductor parity (§0.1)**: define c(χ) on finite characters of Γ⁻ via the first level Ψ_n through which χ factors, then define Ξ⁺ and Ξ⁻ and prove c(χ⁻¹) = c(χ). The new ℤ_p-character lemmas handle the counting. The identification of Γ⁻ and its quotients with Gal(Ψ_n/Φ) still has to come from LubinTateFormalModulesAndQuasiCanonicalLifts LT.2 and LT.8.
- **Finish §0.2**: define the ω-projector and the ω-component U∞, then extend the coordinatewise Galois action to a continuous Λ₂-module structure. The last step needs the completed-group-algebra modules supplier contract.
- **Complete §4.1**: attach to the auxiliary field the CM Hecke character with φ(pO_K) = −p and root number +1, its period, and the auxiliary split prime l. These come from NonordinaryCMSpecialValues NCM.0 and NCM.2.
- **Two-variable freeness (§0.3)**: show that U∞ is free of rank two over Λ₂. This is blocked on the general unit norm-control target of IntegralIwasawaTheory §7.2.
- **Lubin–Tate Coleman interpolation (§1.1)**: construct the unit power series that interpolates a norm-compatible family at the torsion of F. This opens Layer 1 and needs ColemanPowerSeries Layer 1 and LT.0–LT.2.
