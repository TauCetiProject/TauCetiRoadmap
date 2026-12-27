<!--tauceti-status:v1 {"roadmap":"DerivedDeRhamCohomology","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"André–Quillen transitivity sequence, the criteria of §§0.19–0.22, almost perfectness for F-finiteness (§0.24) and the ci defect (§0.26)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer PD","remaining":"PD on the augmentation ideal of Γ, relative PD polynomial algebras, second-order thickenings, the general universal envelope and rest of PD.6, general A_cris","state":"partial"},{"id":"Layer 2","remaining":"Künneth as a filtered DG-algebra iso with K-flatness (§2.20) and every derived de Rham construction from §2.22 on","state":"partial"},{"id":"Layer 3","remaining":"conjugate filtration, derived Frobenius twist, smooth Cartier (3.6) and 3.5–3.13; 3.4 lacks only the graded F^(1)-algebra packaging","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"31a8249b647d18aee1cf95d40e552e229f8376772b6fd84425a9168397776893","roadmap":"DerivedDeRhamCohomology","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: DerivedDeRhamCohomology

This file documents the status of the DerivedDeRhamCohomology roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The ordinary de Rham theory is in good shape, up to the Cartier isomorphism for polynomial rings and a Künneth formula for forms. André–Quillen homology and much of the divided power layer exist. There is no derived de Rham theory, Hodge or conjugate filtration, or general divided power envelope. Layers 1 and 4–6 have not begun.

### Named results

- **The Cartier isomorphism for polynomial rings** — over a ring of characteristic p, the de Rham cohomology of a polynomial ring in any set of variables is free, with basis the inverse Cartier images of the monomial forms; see [`TauCeti.KaehlerDeRham.mvPolynomialCohomologyBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/CartierIsomorphism.html#TauCeti.KaehlerDeRham.mvPolynomialCohomologyBasis).
- **The Künneth formula for differential forms** — for any pushout D = B ⊗_A C, Ωⁿ_(D/A) ≃ ⨁ᵢ Ωⁱ_(B/A) ⊗_A Ω^(n−i)_(C/A) via α ⊗ β ↦ α ∧ β, compatibly with d up to the Koszul sign; see [`TauCeti.DeRham.kunnethEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Kunneth.html#TauCeti.DeRham.kunnethEquiv).
- **Compatibility of divided powers with a base** — a structure on J ⊆ B is compatible with one on I ⊆ A exactly when γ extends to IB and agrees with δ on IB ∩ J (Stacks 07HK); see [`DividedPowers.isCompatibleWith_iff_extends_agree`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/Compatibility.html#DividedPowers.isCompatibleWith_iff_extends_agree).
- **Gluing divided powers on a sum of ideals** — structures on I and on J extend to a unique structure on I + J exactly when they agree on I ∩ J (Stacks 07GQ); see [`DividedPowers.existsUnique_dividedPowers_sup_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/Glue.html#DividedPowers.existsUnique_dividedPowers_sup_iff).
- **The p-basis theorem for differentials** — the differentials of a p-basis of a field of characteristic p form a basis of Ω¹, so [k : kᵖ] = p^(dim Ω¹); see [`TauCeti.IsPBasis.kaehlerBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/PBasis.html#TauCeti.IsPBasis.kaehlerBasis).

### Notable definitions and infrastructure

- **The ordinary de Rham complex** — [`TauCeti.DeRham.complex`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Complex.html#TauCeti.DeRham.complex), with [pullback](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Pullback.html#TauCeti.DeRham.complexMap) and [base change](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/BaseChange.html#TauCeti.DeRham.complexBaseChangeIso).
- **The inverse Cartier operator** — in characteristic p, the de Rham DG algebra carries the [inverse Cartier operator](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/InverseCartier.html#TauCeti.KaehlerDeRham.inverseCartier), the engine of the polynomial Cartier isomorphism.
- **André–Quillen homology** — [`TauCeti.DerivedDeRham.andreQuillenHomology`](https://taucetiproject.org/docs/TauCeti/RingTheory/CotangentComplex/AndreQuillen.html#TauCeti.DerivedDeRham.andreQuillenHomology) is D_n(B|A, N) = H^(−n)(N ⊗^L_B L_(B/A)), with D₀ ≅ N ⊗_B Ω_(B/A).

### Roadmap coverage

- **Layer 0 is partial.** §0.23 is done. In §0.18 the definition, its coefficient functoriality and the degree-zero law are done. The transitivity sequence and the sample computations are missing. §0.24 has only its Ω¹-level inputs: finite Frobenius gives finite differentials, and finite differentials at a prime make the residue field F-finite. Almost perfectness of the cotangent complex is not stated. §§0.19–0.22 and §0.26 are absent.
- **Layer PD is partial.** §§PD.1, PD.2 and PD.4 are done. Of §PD.5, canonical divided powers on (p), base compatibility and square-zero extensions are done. Divided powers on Γ_A(M)⁺, relative PD polynomial algebras and second-order thickenings are missing. Of §PD.6, products and sub-PD rings are done. There is also a [completed envelope](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/RationalPreEnvelope/Envelope.html#TauCeti.completedPDEnvelope) inside T ⊗ ℚ that lifts only to p-adically complete, ℤ-torsion-free targets. The general universal envelope is missing. §PD.7 has only a principal-case `A_cris`.
- **Layer 2 is partial.** It is done through §2.19. §2.20 is done degree by degree, for base change and for Künneth, but it is not packaged as a filtered DG-algebra isomorphism and lacks the K-flatness comparison. §2.21 has a universal property on the exterior-algebra model. Everything from §2.22 on is missing.
- **Layer 3 is partial.** §3.1 is done. §3.4 is done in substance, as a basis of cohomology rather than a graded isomorphism of F^(1)-algebras. §§3.2–3.3 and 3.5–3.13 have not begun.
- **Layers 1, 4, 5 and 6 are untouched.**

## The frontier

- **André–Quillen transitivity (§0.18)** — what remains is the long exact sequence of D_n for A → B → C and the roadmap's sample computations. It needs the cotangent transitivity triangle of DerivedModuleAlgebra §0.8, which does not appear in the tree yet.
- **Künneth as DG algebras, then derived de Rham (§§2.20, 2.22)** — the degreewise equivalences must be assembled into Ω•(B/A) ⊗_A Ω•(C/A) ≃ Ω•(D/A) with its degree-sum filtration, with K-flatness in the polynomial case. After that comes totalizing de Rham complexes of simplicial polynomial resolutions.
- **Divided powers on Γ_A(M)⁺ and relative PD polynomial algebras (§PD.5)** — what remains is the canonical structure on the augmentation ideal with its universal property, then A⟨x_w⟩. The intersection IΓ ∩ Γ⁺ = IΓ·Γ⁺ needed for gluing [is already proved](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/Augmentation.html#DividedPowerAlgebra.map_algebraMap_inf_augmentationIdeal_eq_mul).
- **The universal envelope and general `A_cris` (§§PD.6–PD.7)** — what remains is the envelope for arbitrary targets, then its quotient, base change, localization and regular-immersion calculations. The envelope-based `A_cris` depends on it.
- **Smooth Cartier isomorphism (§3.6)** — what remains is to extend the polynomial case to smooth algebras. The README routes it through the derived Frobenius twist (§3.3).
