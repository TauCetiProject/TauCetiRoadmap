<!--tauceti-status:v1 {"roadmap":"AnticyclotomicLocalUnits","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"conductor exponent and Ξ±, ω-projector and Λ₂-action, rank-two freeness, Tate twist specialized to T_πF with topology, quotient V∞*","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"assemble the auxiliary field with NCM.0/NCM.2 CM data; early zeta classes, Wiles reciprocity and the plus unit ξ* (§§4.2–4.6)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"048c7eb2a6b11177b37e4bddb7caf2908dbeac22d12b0229abf451b6edb514e8","roadmap":"AnticyclotomicLocalUnits","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: AnticyclotomicLocalUnits

This file documents the status of the AnticyclotomicLocalUnits roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is still at an early stage. Layer 0 has the following:

- the compact O-coefficient norm limit of principal units, with a continuous Galois action;
- the abstract character theory behind conductor parity;
- a general algebraic form of the inverse Tate twist.

Layer 0 still lacks the conductor exponent, the ω-component, the Λ₂-action, freeness and the anticyclotomic quotient. Layer 4 has only the auxiliary imaginary quadratic field. Nothing has landed for Layers 1–3 or 5–8, and neither main theorem is in sight.

### Named results

- **The auxiliary imaginary quadratic field**: for every odd prime p there is an imaginary quadratic field in which 2 splits into two distinct primes, p is inert, and p does not divide the class number. [`exists_auxiliaryQuadraticField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/AuxiliaryField.html#TauCeti.NumberField.exists_auxiliaryQuadraticField)
- **Splitting by the quadratic character**: in a quadratic field of discriminant D, a prime p splits when χ_D(p) = 1 and stays prime when χ_D(p) = −1. [`exists_span_natCast_eq_mul_of_fundamentalDiscriminantChar_discr_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/Character.html#TauCeti.Multiquadratic.exists_span_natCast_eq_mul_of_fundamentalDiscriminantChar_discr_eq_one), [`isPrime_span_natCast_of_fundamentalDiscriminantChar_discr_eq_neg_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/Character.html#TauCeti.Multiquadratic.isPrime_span_natCast_of_fundamentalDiscriminantChar_discr_eq_neg_one)
- **Evaluation untwists Hom out of a rank-one representation**: if V has rank one with character κ, then evaluation at a basis vector identifies Hom(V, P), with the conjugation action, with P twisted by κ⁻¹. This is §0.4 in general form. [`linHomEquivCharTwist`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/RankOneTwist.html#Representation.linHomEquivCharTwist)
- **Joint continuity of the Galois action on norm-compatible units**: compatible Galois actions on the levels give a coordinatewise action on the norm limit that is jointly continuous in the group and the module. [`continuous_uncurry_galoisRep`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Norm/GaloisAction.html#TauCeti.PrincipalUnitNormLimit.continuous_uncurry_galoisRep)
- **Characters of ℤ_p and their levels**: a continuous character of ℤ_p with finite image has order pʳ and kernel pʳℤ_p. It first factors through the level-r quotient, which is the counting step behind c(χ) = r + 1 in §0.1. [`exists_orderOf_eq_pow_and_ker_eq_padicIntLevel`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/ProP/PadicInt/Character.html#ContinuousMonoidHom.exists_orderOf_eq_pow_and_ker_eq_padicIntLevel), [`isLeast_level_of_orderOf_eq_pow`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/ContinuousMonoidHom/CyclicQuotient.html#ContinuousMonoidHom.isLeast_level_of_orderOf_eq_pow)

### Notable definitions and infrastructure

- **Principal units as ℤ_p-modules.** Principal units of positive depth form a ℤ_p-module under p-adic exponentiation, and the field norm is a continuous ℤ_p-linear map on them. [`instModulePadicIntUnitFiltration`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/UnitFiltration/PadicModule.html#TauCeti.instModulePadicIntUnitFiltration)
- **The principal-unit norm limit.** The norm-compatible families form a closed, compact submodule of the product of the levels. [`principalUnitNormLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Norm/Limit.html#TauCeti.principalUnitNormLimit)
- **The contraction topology and the finite free comparison.** The contraction topology on O ⊗ M makes tensoring with a finite free module commute with the limit as a homeomorphism. This identifies Ũ∞ with (lim P_n) ⊗ O as a compact Hausdorff group. [`contractionTopology`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/ContractionTopology.html#TauCeti.contractionTopology), [`lTensorLimWithTopologyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/Tower/ContractionTopology.html#TauCeti.ModuleTower.lTensorLimWithTopologyEquiv)

### Roadmap coverage

- **Layer 0 is partial.**
  - §0.2 has the O-coefficient norm limit, its compact topology, projections, extensionality and the coordinatewise Galois action. It lacks the ω-projector and the extension of the action to Λ₂; neither is in the tree index.
  - §0.4 has its algebraic API in general form. The specialization to T = T_πF and the unit limit is missing, as is compatibility with the compact topology.
  - §0.1 has its abstract input on ℤ_p-characters. The tree index has a local conductor exponent for characters in class field theory, but no anticyclotomic c(χ) and no parity sets Ξ⁺ and Ξ⁻.
  - §0.3 (rank-two freeness) and §0.5 (the quotient V∞*) are untouched.
- **Layer 4 is partial.** Only the field-existence half of §4.1 is in place. The assembly with the CM character, period and auxiliary prime is missing, and so are §§4.2–4.6.
- **Layers 1, 2, 3, 5, 6, 7 and 8 are untouched.** The tree index has no Lubin–Tate Coleman interpolation, Coates–Wiles derivatives, formal Kummer pairing, signed point modules or quasi-canonical trace system.

## The frontier

- **Specialize the Tate twist (§0.4)**: apply the general evaluation equivalence to the Tate module T of F and the unit limit Ũ∞. Show that postcomposition preserves the compact topology, and deduce U∞* = (Ũ∞*)^Δ from the invariants lemma. This needs T from LubinTateFormalModulesAndQuasiCanonicalLifts Layer 2.
- **Conductor parity (§0.1)**: define c(χ) on finite characters of Γ⁻ through the levels Ψ_n, define Ξ⁺ and Ξ⁻, and prove c(χ⁻¹) = c(χ). The ℤ_p-character lemmas handle the counting. The identification of Γ⁻ and its quotients with Gal(Ψ_n/Φ) must come from LubinTateFormalModulesAndQuasiCanonicalLifts LT.2 and LT.8.
- **Finish §0.2**: define the ω-projector and the ω-component U∞, then extend the Galois action to a continuous Λ₂-module structure. The last step needs the completed-group-algebra modules supplier contract.
- **Complete §4.1**: attach to the auxiliary field the CM Hecke character with φ(pO_K) = −p and root number +1, together with its period and the auxiliary split prime l. These come from NonordinaryCMSpecialValues NCM.0 and NCM.2.
- **Two-variable freeness (§0.3)**: show that U∞ is free of rank two over Λ₂. This is blocked on the unit norm-control target of SelmerIwasawaCohomology §4.30.
