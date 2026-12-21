<!--tauceti-status:v1 {"roadmap":"DerivedDeRhamCohomology","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"André–Quillen homology, the lci, Avramov and André regularity criteria (0.18–0.22), F-finiteness (0.24) and the ci defect (0.26)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer PD","remaining":"PD on the augmentation ideal of Γ, relative PD polynomial algebras, second-order thickenings, the universal envelope and rest of PD.6, general A_cris","state":"partial"},{"id":"Layer 2","remaining":"polynomial Künneth (2.20) and every derived de Rham construction from 2.22 on","state":"partial"},{"id":"Layer 3","remaining":"conjugate filtration, derived Frobenius twist, smooth Cartier (3.6) and 3.5–3.13; 3.4 lacks only the graded F^(1)-algebra packaging","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"31a8249b647d18aee1cf95d40e552e229f8376772b6fd84425a9168397776893","roadmap":"DerivedDeRhamCohomology","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: DerivedDeRhamCohomology

This file documents the status of the DerivedDeRhamCohomology roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The ordinary de Rham theory is in good shape, up to the Cartier isomorphism for polynomial rings. Divided powers now include base compatibility, square-zero extensions, products and sub-PD rings. Nothing derived exists yet, and there is no Hodge or conjugate filtration and no general divided power envelope. Layers 1 and 4–6 have not begun.

### Named results

- **The Cartier isomorphism for polynomial rings** — over a ring of characteristic p, the de Rham cohomology of a polynomial ring in any set of variables is free, with basis the inverse Cartier images of the monomial forms; see [`TauCeti.KaehlerDeRham.mvPolynomialCohomologyBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/CartierIsomorphism.html#TauCeti.KaehlerDeRham.mvPolynomialCohomologyBasis).
- **Compatibility of divided powers with a base** — for a ring map A → B, a structure on J ⊆ B is compatible with one on I ⊆ A exactly when γ extends to IB and agrees with δ on IB ∩ J, and the common structure on J + IB is then unique (Stacks 07HK); see [`DividedPowers.isCompatibleWith_iff_extends_agree`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/Compatibility.html#DividedPowers.isCompatibleWith_iff_extends_agree).
- **Gluing divided powers on a sum of ideals** — structures on I and on J extend to a unique structure on I + J exactly when they agree on I ∩ J (Stacks 07GQ); see [`DividedPowers.existsUnique_dividedPowers_sup_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/Glue.html#DividedPowers.existsUnique_dividedPowers_sup_iff).
- **Uniqueness of canonical divided powers on (p)** — when p is a non-zero-divisor, the structure γₙ(pa) = aⁿ·pⁿ/n! is the only divided power structure on pA; see [`TauCeti.DividedPowers.eq_spanNatCast_of_isSMulRegular`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/Padic/Canonical/Basic.html#TauCeti.DividedPowers.eq_spanNatCast_of_isSMulRegular).
- **The p-basis theorem for differentials** — the differentials of a p-basis of a field of characteristic p form a basis of Ω¹, so [k : kᵖ] = p^(dim Ω¹) when either side is finite; see [`TauCeti.IsPBasis.kaehlerBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/PBasis.html#TauCeti.IsPBasis.kaehlerBasis).

### Notable definitions and infrastructure

- **The ordinary de Rham complex** — [`TauCeti.DeRham.complex`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Complex.html#TauCeti.DeRham.complex). It has [pullback along algebra maps](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Pullback.html#TauCeti.DeRham.complexMap) and [base change](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/BaseChange.html#TauCeti.DeRham.complexBaseChangeIso).
- **The de Rham DG algebra and inverse Cartier** — the exterior algebra of Ω is a DG algebra with a [universal property](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/Basic.html#TauCeti.KaehlerDeRham.liftDGAlgHom). In characteristic p it carries the [inverse Cartier operator](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/InverseCartier.html#TauCeti.KaehlerDeRham.inverseCartier), on which the polynomial Cartier isomorphism rests.
- **Divided powers on a square-zero extension** — [`DividedPowers.trivSqZeroExt`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/TrivSqZeroExt.html#DividedPowers.trivSqZeroExt) puts δₙ₊₁(a + m) = γₙ₊₁(a) + γₙ(a)·m on I ⊕ M. A [derivation criterion](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/TrivSqZeroExt.html#DividedPowers.isDPMorphism_trivSqZeroExt_iff) says when a + θ(a) is a divided power morphism.

### Roadmap coverage

- **Layer 0 is partial.** The p-basis section §0.23 is done. André–Quillen homology, the lci and regularity criteria (§§0.18–0.22), F-finiteness (§0.24) and the complete-intersection defect (§0.26) are absent.
- **Layer PD is partial.** §§PD.1, PD.2 and PD.4 are done, PD-nilpotence of ℤ/pᵉ included. Of §PD.5, canonical divided powers on (p), base compatibility and square-zero extensions are done. Still missing are divided powers on the augmentation ideal of Γ_A(M), relative divided power polynomial algebras and second-order thickenings. Of §PD.6, only products and sub-PD rings are done. For §PD.7, the tree has a principal-case `A_cris` built from a generator of Fontaine's kernel, but not the envelope-based definition.
- **Layer 2 is partial.** The ordinary theory through §2.19 is done, as is the base-change half of §2.20. §2.21 has a universal property on the exterior-algebra model. The polynomial Künneth formula and everything from §2.22 on are missing.
- **Layer 3 is partial.** §3.1 is done, and §3.4 is done in substance: it is stated as a basis of cohomology, not as a graded isomorphism of F^(1)-algebras. The conjugate filtration, the derived Frobenius twist, the smooth Cartier isomorphism and §§3.5–3.13 have not been done.
- **Layers 1, 4, 5 and 6 are untouched.**

## The frontier

- **Divided powers on Γ_A(M)⁺ and relative PD polynomial algebras (§PD.5)** — what remains is the canonical structure on the augmentation ideal with its universal property, and then A⟨x_w⟩ with its basis and lift. The intersection IΓ ∩ Γ⁺ = IΓ·Γ⁺ needed for gluing [is already proved](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/Augmentation.html#DividedPowerAlgebra.map_algebraMap_inf_augmentationIdeal_eq_mul).
- **The universal base-compatible envelope (§PD.6)** — compatibility, products and sub-PD rings are now available. What remains is the envelope itself, then its quotient, base change, localization and regular-immersion calculations and its completion.
- **General `A_cris` (§PD.7)** — what remains is the envelope-based definition for a general p-adically complete ring. It is blocked on §PD.6.
- **Smooth Cartier isomorphism (§3.6)** — what remains is to extend the polynomial case to smooth algebras. The README routes this through the derived Frobenius twist (§3.3).
- **Polynomial Künneth and derived de Rham (§§2.20, 2.22)** — what remains is Ω•(B ⊗ C/A) ≃ Ω•(B/A) ⊗ Ω•(C/A) for polynomial algebras, then totalizing de Rham complexes of a simplicial polynomial resolution. The second needs DerivedModuleAlgebra's resolutions and K-flatness.
