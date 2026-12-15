<!--tauceti-status:v1 {"roadmap":"DerivedDeRhamCohomology","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"André–Quillen homology, the lci, Avramov and André regularity criteria (0.18–0.22) and F-finiteness (0.24)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer PD","remaining":"base compatibility and the other constructions of PD.5, general divided power envelopes (PD.6) and envelope-based A_cris (PD.7)","state":"partial"},{"id":"Layer 2","remaining":"polynomial Künneth (2.20) and every derived de Rham construction from 2.22 on","state":"partial"},{"id":"Layer 3","remaining":"conjugate filtration, derived Frobenius twist, smooth Cartier (3.6) and 3.5–3.13; 3.4 lacks only the graded F^(1)-algebra packaging","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"31a8249b647d18aee1cf95d40e552e229f8376772b6fd84425a9168397776893","roadmap":"DerivedDeRhamCohomology","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: DerivedDeRhamCohomology

This file documents the status of the DerivedDeRhamCohomology roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The ordinary theory is in good shape. The de Rham complex has pullback and base change, the de Rham DG algebra has a universal property, and the Cartier isomorphism holds for polynomial rings. The first groups of divided-power results are done, including canonical divided powers on (p), and so are p-bases. Nothing derived exists yet: there is no de Rham complex built from polynomial resolutions, no Hodge or conjugate filtration and no general divided power envelope. Layers 1 and 4–6 have not begun.

### Named results

- **The Cartier isomorphism for polynomial rings** — over a ring of characteristic p, de Rham cohomology of a polynomial ring in any set of variables is free, with basis the inverse Cartier images of the monomial forms; see [`TauCeti.KaehlerDeRham.mvPolynomialCohomologyBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/CartierIsomorphism.html#TauCeti.KaehlerDeRham.mvPolynomialCohomologyBasis).
- **Uniqueness of canonical divided powers on (p)** — when p is a non-zero-divisor, the structure γₙ(pa) = aⁿ·pⁿ/n! is the only divided power structure on pA; see [`TauCeti.DividedPowers.eq_spanNatCast_of_isSMulRegular`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/Padic/Canonical/Basic.html#TauCeti.DividedPowers.eq_spanNatCast_of_isSMulRegular).
- **Gluing divided powers on a sum of ideals** — structures on I and on J extend to a unique structure on I + J exactly when they agree on I ∩ J (Stacks 07GQ); see [`DividedPowers.existsUnique_dividedPowers_sup_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/Glue.html#DividedPowers.existsUnique_dividedPowers_sup_iff).
- **The p-basis theorem for differentials** — the differentials of a p-basis of a field of characteristic p form a basis of Ω¹, so [k : kᵖ] = p^(dim Ω¹) when either side is finite; see [`TauCeti.IsPBasis.kaehlerBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/PBasis.html#TauCeti.IsPBasis.kaehlerBasis).
- **PD-nilpotence of ℤ/pᵉ** — the canonical divided powers on (p) are PD-nilpotent exactly when p is odd or e ≤ 1, so PD-nilpotence is strictly stronger than nilpotence; see [`ZMod.isPDNilpotent_dividedPowers_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/Padic/Filtration.html#ZMod.isPDNilpotent_dividedPowers_iff).

### Notable definitions and infrastructure

- **The ordinary de Rham complex** — [`TauCeti.DeRham.complex`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Complex.html#TauCeti.DeRham.complex), with [pullback along algebra maps](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Pullback.html#TauCeti.DeRham.complexMap) and [base change](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/BaseChange.html#TauCeti.DeRham.complexBaseChangeIso).
- **The de Rham DG algebra and inverse Cartier** — the exterior algebra of Ω is a DG algebra with a [universal property](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/Basic.html#TauCeti.KaehlerDeRham.liftDGAlgHom) among DG algebras, and in characteristic p it carries the [inverse Cartier operator](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/InverseCartier.html#TauCeti.KaehlerDeRham.inverseCartier). The polynomial Cartier isomorphism is proved for this model.
- **Canonical divided powers on (p)** — [`TauCeti.DividedPowers.spanNatCast`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/Padic/Canonical/Basic.html#TauCeti.DividedPowers.spanNatCast) is defined on any ring in which the integers prime to p are invertible. Envelopes and `A_cris` take it as their base.

### Roadmap coverage

- **Layer 0 is partial.** The p-basis section §0.23 is done. André–Quillen homology, the lci and regularity criteria (§§0.18–0.22) and F-finiteness (§0.24) were not found in the tree.
- **Layer PD is partial.** §§PD.1, PD.2 and PD.4 are done. Of §PD.5, the canonical divided powers on (p) are done. Base compatibility, divided powers on augmentation ideals, relative divided power polynomial algebras and the thickening constructions are not. General envelopes (§PD.6) are absent. For §PD.7, the tree has a [principal-case `A_cris`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/ACris/Basic.html#TauCeti.Perfectoid.ACris), built from a generator of Fontaine's kernel, but not the envelope-based definition for a general p-adically complete ring.
- **Layer 2 is partial.** The ordinary theory through §2.19 is done, as is the base-change half of §2.20. §2.21 has a universal property with uniqueness on the exterior-algebra model; the summaries do not show whether its hypothesis on the target is exactly odd-squares-zero. The polynomial Künneth formula and everything from §2.22 on are missing.
- **Layer 3 is partial.** §3.1 is done, and §3.4 is done in substance: it is stated as a basis of cohomology, not as the graded isomorphism of F^(1)-algebras. The conjugate filtration, the derived Frobenius twist, the smooth Cartier isomorphism and §§3.5–3.13 are untouched.
- **Layers 1, 4, 5 and 6 are untouched.**

## The frontier

- **Smooth Cartier isomorphism (§3.6)** — what remains is to extend the polynomial case to smooth algebras. The README routes this through the derived Frobenius twist (§3.3) and DerivedModuleAlgebra's smooth cotangent computation.
- **Polynomial Künneth (§2.20)** — what remains is Ω•(B ⊗ C/A) ≃ Ω•(B/A) ⊗ Ω•(C/A) for polynomial algebras, with its signed differential.
- **De Rham cohomology from polynomial resolutions (§2.22)** — what remains is to totalize the levelwise de Rham complexes of a simplicial polynomial resolution and to prove the result is independent of the resolution. It needs DerivedModuleAlgebra's resolutions and K-flatness.
- **The rest of §PD.5** — what remains is compatibility of divided powers with a base, the divided power structure on the augmentation ideal of Γ_A(M), relative divided power polynomial algebras, and square-zero and second-order thickenings.
- **Envelopes and `A_cris` (§§PD.6–PD.7)** — what remains is the universal base-compatible envelope, its calculation for regular immersions, its completion and the general `A_cris(R)`.
