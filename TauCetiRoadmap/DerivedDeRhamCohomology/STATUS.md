<!--tauceti-status:v1 {"roadmap":"DerivedDeRhamCohomology","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"André–Quillen homology, the lci, Avramov and André regularity criteria (0.18–0.22) and F-finiteness (0.24)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer PD","remaining":"PD.5 beyond ZMod (p^e), divided power envelopes (PD.6) and A_cris (PD.7)","state":"partial"},{"id":"Layer 2","remaining":"polynomial Künneth, the universal dg algebra and all derived de Rham constructions from 2.22 on","state":"partial"},{"id":"Layer 3","remaining":"the conjugate filtration, derived Frobenius twist and all Cartier theory from 3.2 on; these need derived de Rham (2.22)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"0a56d42da74aec2f4f83df2101f45a0734608fa4b7823ea31f84319baded4ad5","roadmap":"DerivedDeRhamCohomology","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: DerivedDeRhamCohomology

This file documents the status of the DerivedDeRhamCohomology roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are in place. The ordinary de Rham complex has pullback and base change, the first three groups of divided-power results are done, p-bases are done, and Cartier theory has its first input: the differential is Frobenius-linear. Nothing derived exists yet. There is no polynomial-resolution de Rham complex, no Hodge or conjugate filtration, no Cartier map, no envelope and no period ring, and Layers 1 and 4–6 have not begun.

### Named results

- **Gluing divided powers on a sum of ideals** — divided power structures on I and on J extend to a unique structure on I + J exactly when they agree on I ∩ J (Stacks 07GQ); [`DividedPowers.existsUnique_dividedPowers_sup_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/Glue.html#DividedPowers.existsUnique_dividedPowers_sup_iff).
- **Flat extension of divided powers** — a divided power structure on I extends uniquely to IB for any flat A-algebra B, and companion results do the same for localizations and for principal ideals along any ring map; [`DividedPowers.mapOfFlat`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/Extension.html#DividedPowers.mapOfFlat).
- **PD-nilpotence of ℤ/pᵉ** — the canonical divided powers on (p) ⊂ ℤ/pᵉ are PD-nilpotent exactly when p is odd or e ≤ 1, so PD-nilpotence is strictly stronger than ordinary nilpotence; [`ZMod.isPDNilpotent_dividedPowers_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/Padic/Filtration.html#ZMod.isPDNilpotent_dividedPowers_iff).
- **The p-basis theorem for differentials** — every field of characteristic p has a p-basis, the differentials of a p-basis form a basis of Ω¹, and so [k : kᵖ] = p^(dim Ω¹) whenever either side is finite; [`TauCeti.IsPBasis.kaehlerBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/PBasis.html#TauCeti.IsPBasis.kaehlerBasis), [`TauCeti.finrank_fieldRange_frobenius_eq_pow_finrank_kaehlerDifferential`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/PBasis.html#TauCeti.finrank_fieldRange_frobenius_eq_pow_finrank_kaehlerDifferential).
- **Frobenius-linearity of the de Rham differential** — in characteristic p, d(bᵖω) = bᵖ dω, so d is linear for the action of B through Frobenius; this is the algebraic input for the Cartier map. See [`TauCeti.DeRham.d_frobenius_smul`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Frobenius.html#TauCeti.DeRham.d_frobenius_smul).

### Notable definitions and infrastructure

- **The ordinary algebraic de Rham complex** — [`TauCeti.DeRham.complex`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Complex.html#TauCeti.DeRham.complex) is the complex of A-modules built from exterior powers of Kähler differentials. Its differential [squares to zero](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Differential.html#TauCeti.DeRham.d_comp_d) and satisfies the [graded Leibniz rule](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Differential.html#TauCeti.DeRham.d_leibniz). Layer 2's resolution construction will totalize it.
- **Functoriality and base change of de Rham complexes** — [pullback of forms](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Pullback.html#TauCeti.DeRham.pullback) gives a [map of complexes](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Pullback.html#TauCeti.DeRham.complexMap) for every algebra map, and [the base-change isomorphism](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/BaseChange.html#TauCeti.DeRham.complexBaseChangeIso) identifies the scalar extension of Ω•(B/A) with Ω•(B′/A′). With these, de Rham complexes can be applied levelwise to simplicial resolutions.
- **The divided power filtration** — [`DividedPowers.pdFiltration`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/PDFiltration.html#DividedPowers.pdFiltration) is the weighted filtration I^[n]. It agrees with ordinary powers over ℚ and defines [PD-nilpotence](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowers/Nilpotent.html#DividedPowers.IsPDNilpotent). The completed PD envelopes and `A_cris` will need it.

### Roadmap coverage

- **Layer 0 is partial.** The p-basis section §0.23 is done. André–Quillen homology, the lci and regularity criteria (§§0.18–0.22) and F-finiteness (§0.24) are untouched.
- **Layer PD is partial.** §§PD.1, PD.2 and PD.4 are done. Of §PD.5, only the canonical divided powers on (p) ⊂ ℤ/pᵉ have landed. Envelopes (§PD.6) and `A_cris` (§PD.7) are untouched.
- **Layer 2 is partial.** The ordinary theory through §2.19 is done, as is the base-change half of §2.20. The polynomial Künneth formula, the universal dg algebra and every derived construction from §2.22 on are missing.
- **Layer 3 is partial.** Only §3.1, the Frobenius-linear differential, is done. The conjugate filtration, the Frobenius twist and Cartier theory (§§3.2–3.13) are untouched.
- **Layers 1, 4, 5 and 6 are untouched.**

## The frontier

- **Polynomial Künneth and the universal dg algebra (§§2.20–2.21)** — what remains is Ω•(B ⊗ C/A) ≃ Ω•(B/A) ⊗ Ω•(C/A) for polynomial algebras, and the initiality of Ω• among dg algebras that are graded-commutative with odd squares zero. The second needs the dg-algebra carrier from DGAInfinity Layer 1.
- **De Rham cohomology from polynomial resolutions (§2.22)** — what remains is to totalize the levelwise de Rham complexes of a simplicial polynomial resolution and to prove the result does not depend on the resolution. This needs DerivedModuleAlgebra's resolutions and K-flatness. It opens the Hodge graded pieces (§2.24) and, through the derived Frobenius twist and the conjugate filtration (§§3.2–3.3), the rest of Layer 3.
- **Canonical divided powers over ℤ₍p₎-algebras (§PD.5)** — what remains is to extend the ℤ/pᵉ construction to every ring in which the integers prime to p are invertible, then to add base compatibility, divided powers on augmentation ideals and relative divided power polynomial algebras.
- **Divided power envelopes and `A_cris` (§§PD.6–PD.7)** — what remains is the universal base-compatible envelope, its calculation for regular immersions, p-adic completion and the crystalline period ring. These depend on §PD.5.
- **André–Quillen criteria and filtered derived categories (§§0.18–0.22, §1.14)** — what remains is the cotangent-complex criteria of Layer 0, and the filtered derived category in which the Hodge and conjugate filtrations live. Both rely on DerivedModuleAlgebra's cotangent complex and derived modules.
