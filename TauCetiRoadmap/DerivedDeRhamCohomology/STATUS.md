<!--tauceti-status:v1 {"roadmap":"DerivedDeRhamCohomology","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"André–Quillen transitivity, the criteria of §§0.19–0.22, almost perfectness for F-finiteness (§0.24), the ci defect (§0.26) and §0.27","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer PD","remaining":"PD on the augmentation ideal of Γ, relative PD polynomial algebras, second-order thickenings, the general universal envelope and rest of PD.6, general A_cris","state":"partial"},{"id":"Layer 2","remaining":"Künneth as a filtered DG-algebra iso with K-flatness (§2.20) and every derived de Rham construction from §2.22 on","state":"partial"},{"id":"Layer 3","remaining":"conjugate filtration, derived Frobenius twist, smooth Cartier (3.6) and 3.5, 3.7–3.13; 3.4 lacks only the graded F^(1)-algebra packaging","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"34698f85cba2e8a70818c6a94eb843e17d48a4a0c95bb85891954da3864cd37b","roadmap":"DerivedDeRhamCohomology","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: DerivedDeRhamCohomology

This file documents the status of the DerivedDeRhamCohomology roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The ordinary de Rham theory is in good shape, up to the Cartier isomorphism for polynomial rings, a Künneth formula for forms and good behaviour along étale maps. André–Quillen homology and much of the divided power layer exist. There is no derived de Rham theory, Hodge or conjugate filtration, or general divided power envelope. Layers 1 and 4–6 have not begun.

### Named results

- **The Cartier isomorphism for polynomial rings** — over a ring of characteristic p, the de Rham cohomology of a polynomial ring in any set of variables is free, with basis the inverse Cartier images of the monomial forms; see [`TauCeti.KaehlerDeRham.mvPolynomialCohomologyBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/Cartier/Isomorphism.html#TauCeti.KaehlerDeRham.mvPolynomialCohomologyBasis).
- **The Künneth formula for differential forms** — for any pushout D = B ⊗_A C, Ωⁿ_(D/A) ≃ ⨁ᵢ Ωⁱ_(B/A) ⊗_A Ω^(n−i)_(C/A) via α ⊗ β ↦ α ∧ β, compatibly with d up to the Koszul sign; see [`TauCeti.DeRham.kunnethEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Kunneth.html#TauCeti.DeRham.kunnethEquiv).
- **Étale base change of forms** — along a formally étale B → C, pullback identifies Ωⁿ_(C/A) with C ⊗_B Ωⁿ_(B/A), so forms commute with localization; see [`TauCeti.DeRham.isBaseChange_pullbackTowerLinear`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/FormallyEtale/BaseChange.html#TauCeti.DeRham.isBaseChange_pullbackTowerLinear).
- **Gluing divided powers on a sum of ideals** — structures on I and on J extend to a unique structure on I + J exactly when they agree on I ∩ J (Stacks 07GQ). See [`DividedPowers.existsUnique_dividedPowers_sup_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/Glue.html#DividedPowers.existsUnique_dividedPowers_sup_iff).
- **The p-basis theorem for differentials** — the differentials of a p-basis of a field of characteristic p form a basis of Ω¹, so [k : kᵖ] = p^(dim Ω¹); see [`TauCeti.IsPBasis.kaehlerBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/PBasis.html#TauCeti.IsPBasis.kaehlerBasis).

### Notable definitions and infrastructure

- **The ordinary de Rham complex** — [`TauCeti.DeRham.complex`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Complex.html#TauCeti.DeRham.complex) comes with [pullback](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Pullback.html#TauCeti.DeRham.complexMap) and [base change](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/BaseChange.html#TauCeti.DeRham.complexBaseChangeIso).
- **The inverse Cartier operator** — in characteristic p, the [inverse Cartier operator](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/InverseCartier.html#TauCeti.KaehlerDeRham.inverseCartier) drives the polynomial Cartier isomorphism. On a coordinate chart, a [local Cartier lift](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/Cartier/Lift.html#TauCeti.KaehlerDeRham.cartierLift) realizes it at the level of forms.
- **The divided monomial basis** — for a module with basis b, the monomials ∏ᵢ γ_(eᵢ)(bᵢ) form a [basis of Γ_R(M)](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/Basis.html#Module.Basis.dividedPowerAlgebra), the free case from which divided powers on Γ⁺ are to be built.

### Roadmap coverage

- **Layer 0 is partial.** §0.23 is done. §0.18 has André–Quillen homology with its coefficient functoriality and the degree-zero law, but not the transitivity sequence or the sample computations. §0.24 has only its Ω¹-level inputs. Nothing was found for §§0.19–0.22, almost perfectness (§0.24), §0.26 or §0.27.
- **Layer PD is partial.** §§PD.1, PD.2 and PD.4 are done. §PD.5 has canonical divided powers on (p), base compatibility and square-zero extensions, and now the divided monomial basis of Γ_A(M). It lacks the structure on Γ⁺, relative PD polynomial algebras and second-order thickenings. §PD.6 has products, sub-PD rings and a [completed envelope](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/RationalPreEnvelope/Envelope.html#TauCeti.completedPDEnvelope) for p-adically complete, torsion-free targets only. §PD.7 has only a principal-case `A_cris`.
- **Layer 2 is partial.** It is done through §2.19. §2.20 is done degree by degree, for base change and for Künneth, but it is not packaged as a filtered DG-algebra isomorphism and lacks the K-flatness comparison. §2.21 has a universal property on the exterior-algebra model. Nothing from §2.22 on has been found.
- **Layer 3 is partial.** §3.1 is done. §3.4 is done in substance, as a basis of cohomology rather than a graded isomorphism of F^(1)-algebras. For §3.6 there are the local Cartier lift and the vanishing of positive forms in the étale case, but not the isomorphism. §§3.2–3.3, 3.5 and 3.7–3.13 have not begun.
- **Layers 1, 4, 5 and 6 are untouched.**

## The frontier

- **Divided powers on Γ_A(M)⁺ (§PD.5)** — the free-module basis and the intersection [IΓ ∩ Γ⁺ = IΓ·Γ⁺](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/Augmentation.html#DividedPowerAlgebra.map_algebraMap_inf_augmentationIdeal_eq_mul) are in place. What remains is the canonical structure on Γ⁺ with its universal property and then the relative PD polynomial algebras A⟨x_w⟩.
- **Smooth Cartier isomorphism (§3.6)** — the polynomial case and a local Cartier lift exist. What remains is the graded isomorphism ∧Ω¹_(B^(1)/A) ≃ H^•(Ω•_(B/A)) for smooth B. The README routes it through §3.3.
- **André–Quillen transitivity (§0.18)** — the long exact sequence of D_n for A → B → C and the sample computations. They need DerivedModuleAlgebra's cotangent transitivity triangle (§0.8), not yet in the tree.
- **Künneth as DG algebras, then derived de Rham (§§2.20, 2.22)** — the degreewise equivalences must be assembled into a filtered DG-algebra isomorphism, with K-flatness in the polynomial case. Then come de Rham complexes of simplicial polynomial resolutions.
- **The universal envelope and general `A_cris` (§§PD.6–PD.7)** — the envelope for arbitrary targets and its standard calculations; the envelope-based `A_cris` depends on it.
