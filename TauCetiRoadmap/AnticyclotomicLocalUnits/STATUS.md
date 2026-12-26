<!--tauceti-status:v1 {"roadmap":"AnticyclotomicLocalUnits","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Λ₂-action on the ω-component, §0.1 and §0.4 specialized to Γ⁻ and T_πF, rank-two freeness (§0.3), topological quotient V∞* (§0.5)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"assemble the auxiliary field with NCM.0/NCM.2 CM data; early zeta classes, Wiles reciprocity and the plus unit ξ* (§§4.2–4.6)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"048c7eb2a6b11177b37e4bddb7caf2908dbeac22d12b0229abf451b6edb514e8","roadmap":"AnticyclotomicLocalUnits","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: AnticyclotomicLocalUnits

This file documents the status of the AnticyclotomicLocalUnits roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is the only layer with substantial work, and it is still partial. The general algebra and topology for §§0.1, 0.2, 0.4 and 0.5 are in place: conductor parity, the ω-component and its projector, the completed-group-algebra action, the Tate-twist evaluation and the twisted quotient comparison. Rank-two freeness and the specializations to the Lubin–Tate tower are not. Layer 4 has only the auxiliary imaginary quadratic field. Nothing has landed for Layers 1–3 or 5–8, and neither main theorem is in sight.

### Named results

- **The auxiliary imaginary quadratic field**: for every odd prime p, there is an imaginary quadratic field in which 2 splits into two distinct primes, p is inert, and p does not divide the class number. [`exists_auxiliaryQuadraticField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/AuxiliaryField.html#TauCeti.NumberField.exists_auxiliaryQuadraticField)
- **Conductor parity in a ℤ_p-extension**: a nontrivial character of exact order pʳ has conductor exponent r + 1, so it is even exactly when r = 0 or r is odd. The even and odd characters partition the characters of finite order, and inversion preserves parity. [`conductorExponent_eq_of_orderOf_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/ZpExtension.html#TauCeti.ZpExtension.conductorExponent_eq_of_orderOf_eq), [`mem_evenConductorCharacters_iff_of_orderOf_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/ZpExtension.html#TauCeti.ZpExtension.mem_evenConductorCharacters_iff_of_orderOf_eq)
- **The ω-projector cuts out the ω-component**: when #Δ is a unit of O, the image of e_ω on the O-coefficient unit limit is exactly the ω-component, and e_ω kills every other character's component. [`range_charProjector_eq_charComponent`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Norm/CharComponent.html#TauCeti.PrincipalUnitNormLimit.range_charProjector_eq_charComponent)
- **Evaluation untwists Hom out of a rank-one representation**: if V has rank one with character κ, evaluation at a basis vector identifies Hom(V, P), with the conjugation action, with P twisted by κ⁻¹. This is §0.4 in general form. [`linHomEquivCharTwist`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/RankOneTwist.html#Representation.linHomEquivCharTwist)
- **Twisting commutes with the quotient**: Hom(V, M) modulo g − 1 is Hom(V, M/(g − κ(g))), which is the identity (U∞/(σ − κ(σ)))* = U∞*/(σ − 1) of §0.5 in algebraic form. [`linHomQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/RankOneTwist.html#Representation.linHomQuotientEquiv)

### Notable definitions and infrastructure

- **The principal-unit norm limit.** The norm-compatible families of principal units form a compact submodule of the product of the levels. With O coefficients they carry a jointly continuous Galois action. [`principalUnitNormLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Norm/Limit.html#TauCeti.principalUnitNormLimit), [`continuous_uncurry_tensorGaloisRep`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Norm/CharComponent.html#TauCeti.PrincipalUnitNormLimit.continuous_uncurry_tensorGaloisRep)
- **Completed group algebra actions.** A compact module with a jointly continuous representation becomes a topological module over R[[Γ]]. Closed Γ-stable submodules are submodules for this structure, and intertwining maps are R[[Γ]]-linear. This is the route to the Λ₂-module structure. [`ContRepresentation.completedGroupAlgebraModule`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/ContRepresentation.html#ContRepresentation.completedGroupAlgebraModule)
- **The contraction topology.** Tensoring with a finite free module commutes with the inverse limit as a homeomorphism, so the O-coefficient limit is a compact Hausdorff group. [`lTensorLimWithTopologyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/Tower/ContractionTopology.html#TauCeti.ModuleTower.lTensorLimWithTopologyEquiv)

### Roadmap coverage

- **Layer 0 is partial.**
  - **§0.1** is done in general form for any ℤ_p-extension. This covers c(1) = 0, c(χ) = r + 1, the parity sets, their disjointness and exhaustion, and invariance under inversion and coefficient embeddings. It still has to be applied to Γ⁻ and the fields Ψ_n.
  - **§0.2** has the O-coefficient limit, its Galois action, the ω-component and the projector. Idempotence is in the general [`charProjector_charProjector`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Char/Projector.html#ContRepresentation.charProjector_charProjector). The completed action is stated only for ℤ_p[[G]] on the ℤ_p-coefficient limit. No Λ₂ = O[[Γ]] structure on the ω-component is in the tree index.
  - **§0.4 and §0.5** have their algebra in general form. They lack the specialization to T = T_πF, closed images, the topology and independence of σ.
  - **§0.3**, rank-two freeness, is untouched.
- **Layer 4 is partial.** Only the field-existence half of §4.1 is there. The CM character, period and auxiliary split prime are missing, and so are §§4.2–4.6.
- **Layers 1, 2, 3, 5, 6, 7 and 8 are untouched.** The tree index has no Coates–Wiles derivatives, formal Kummer pairing, signed point modules or quasi-canonical trace system.

## The frontier

- **The Λ₂-action on U∞ (§0.2)**: apply the general completed-group-algebra construction to the ω-component with O coefficients. The closed-submodule lemma should carry the action from the full limit to the ω-component.
- **Specialize conductor parity (§0.1)**: present the anticyclotomic tower Ψ∞/Φ as a ℤ_p-extension so that the general exponent becomes the roadmap's c(χ) on Γ⁻. This needs LubinTateFormalModulesAndQuasiCanonicalLifts LT.2 and LT.8.
- **Specialize the Tate twist (§0.4)**: apply evaluation to T = T_πF and the unit limit, show that postcomposition preserves the compact topology, and deduce U∞* = (Ũ∞*)^Δ. This needs T from LubinTateFormalModulesAndQuasiCanonicalLifts Layer 2.
- **The topological quotient V∞* (§0.5)**: upgrade the algebraic quotient comparison to closed relation images with the completed quotient action, and prove independence of σ. Freeness of rank two over Λ waits on §0.3.
- **Two-variable freeness (§0.3)**: show that U∞ is free of rank two over Λ₂. This is blocked on the unit norm-control target of SelmerIwasawaCohomology §4.30.
