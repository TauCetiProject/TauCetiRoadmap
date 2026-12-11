<!--tauceti-status:v1 {"roadmap":"AnticyclotomicLocalUnits","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"ω-projector and Λ₂-action (§0.2), conductor parity, rank-two freeness, inverse Tate twist, anticyclotomic quotient V∞*","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"assemble the auxiliary field with NCM.0/NCM.2 CM data; early zeta classes, Wiles reciprocity and the plus unit ξ* (§§4.2–4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"c8619aef7d6140b228bc9227c6852dc88b4167218b2a608809e02cfc364a7521","roadmap":"AnticyclotomicLocalUnits","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: AnticyclotomicLocalUnits

This file documents the status of the AnticyclotomicLocalUnits roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun. Layer 0 has its compact norm limit of principal units, with coefficients in O and a continuous coordinatewise Galois action, but it still lacks the ω-component, the Iwasawa-algebra action, freeness, the Tate twist and the anticyclotomic quotient. Layer 4 has the auxiliary imaginary quadratic field. Nothing has landed for Layers 1–3 or 5–8, and neither main theorem is in sight.

### Named results

- **The auxiliary imaginary quadratic field**: for every odd prime p there is an imaginary quadratic field in which 2 splits into two distinct primes, p is inert, and p does not divide the class number. This is the field the CM argument of Layer 4 runs in. [`exists_auxiliaryQuadraticField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/AuxiliaryField.html#TauCeti.NumberField.exists_auxiliaryQuadraticField)
- **Splitting by the quadratic character**: in a quadratic field of discriminant D, a prime p splits into two distinct primes when χ_D(p) = 1, stays prime when χ_D(p) = −1, and is unramified exactly when χ_D(p) ≠ 0. [`exists_span_natCast_eq_mul_of_fundamentalDiscriminantChar_discr_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/Character.html#TauCeti.Multiquadratic.exists_span_natCast_eq_mul_of_fundamentalDiscriminantChar_discr_eq_one), [`isPrime_span_natCast_of_fundamentalDiscriminantChar_discr_eq_neg_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/Character.html#TauCeti.Multiquadratic.isPrime_span_natCast_of_fundamentalDiscriminantChar_discr_eq_neg_one), [`isUnramifiedIn_iff_fundamentalDiscriminantChar_discr_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/Character.html#TauCeti.Multiquadratic.isUnramifiedIn_iff_fundamentalDiscriminantChar_discr_ne_zero)
- **The class numbers of ℚ(√−15) and ℚ(√−31)**: they are 2 and 3, each certified by its reduced binary quadratic forms. These are the worked checks that §4.1 asks for. [`classNumber_neg_fifteen_eq_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/Ideal/ClassNumber.html#TauCeti.BinaryQuadraticForm.classNumber_neg_fifteen_eq_two), [`classNumber_neg_thirty_one_eq_three`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/Ideal/ClassNumber.html#TauCeti.BinaryQuadraticForm.classNumber_neg_thirty_one_eq_three)
- **Finite free coefficients commute with limits, topologically**: for a finite free module M, the comparison M ⊗ lim F_n → lim (M ⊗ F_n) is a continuous linear equivalence. This is the "finite-free tensor comparison" that §0.2 uses to identify Ũ∞ with (lim P_n) ⊗ O. [`lTensorLimWithTopologyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/Tower/ContractionTopology.html#TauCeti.ModuleTower.lTensorLimWithTopologyEquiv)
- **Joint continuity of the Galois action on norm-compatible units**: a compatible system of Galois actions on the levels gives an action on the norm limit, computed coordinatewise and jointly continuous in the group and the module. [`continuous_uncurry_galoisRep`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Norm/GaloisAction.html#TauCeti.PrincipalUnitNormLimit.continuous_uncurry_galoisRep)

### Notable definitions and infrastructure

- **Principal units as ℤ_p-modules.** Principal units of positive depth carry a ℤ_p-module structure, with scalars acting by p-adic exponentiation, and the field norm becomes a continuous ℤ_p-linear map on them. Everything additive in Layers 0 and 1 is stated on top of this. [`instModulePadicIntUnitFiltration`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/UnitFiltration/PadicModule.html#TauCeti.instModulePadicIntUnitFiltration)
- **The principal-unit norm limit.** The norm-compatible families form a closed submodule of the product of the levels. The limit is compact, and its universal property is phrased with continuous linear maps. [`principalUnitNormLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Norm/Limit.html#TauCeti.principalUnitNormLimit)
- **The contraction topology.** On O ⊗ M this is the coarsest topology making every contraction against a linear form on O continuous. With it, the O-coefficient units and their norm limit are compact Hausdorff topological groups. [`contractionTopology`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/ContractionTopology.html#TauCeti.contractionTopology)

### Roadmap coverage

- **Layer 0 is partial.** Most of §0.2 is in place: the norm limit with O-coefficients, its compact topology, the API for projections and extensionality, and a coordinatewise Galois action that is compatible with norms. The ω-projector and the extension of the action to Λ₂ do not appear among the landed declarations. §0.1 (conductor parity), §0.3 (rank-two freeness), §0.4 (the inverse Tate twist) and §0.5 (the anticyclotomic quotient V∞*) are untouched.
- **Layer 4 is partial.** Only the auxiliary-field existence in §4.1 has landed. Its assembly with the CM character, period and auxiliary prime from NonordinaryCMSpecialValues is not done, and neither are §§4.2–4.5.
- **Layers 1, 2, 3, 5, 6, 7 and 8 are untouched.**

## The frontier

- **Finish §0.2**: define the ω-projector e_ω and the ω-component U∞. Then extend the coordinatewise Galois action to a continuous Λ₂-module structure. This needs the completed-group-algebra modules supplier contract.
- **Conductor parity (§0.1)**: define the conductor exponent of anticyclotomic characters and the sets Ξ⁺ and Ξ⁻. This needs the tower's fixed fields from LubinTateFormalModulesAndQuasiCanonicalLifts LT.2 and LT.8.
- **Two-variable freeness (§0.3)**: show that U∞ is free of rank two over Λ₂. This is blocked on the general unit norm-control gap (IntegralIwasawaTheory §7.2).
- **Complete §4.1**: attach to the auxiliary field the CM Hecke character with φ(pO_K) = −p and root number +1, its period, and the auxiliary split prime l. These are supplied by NonordinaryCMSpecialValues NCM.0 and NCM.2.
- **Lubin–Tate Coleman interpolation (§1.1)**: build the unit power series interpolating a norm-compatible family at the torsion of F, which opens Layer 1. This needs ColemanPowerSeries Layer 1 and LT.0–LT.2.
