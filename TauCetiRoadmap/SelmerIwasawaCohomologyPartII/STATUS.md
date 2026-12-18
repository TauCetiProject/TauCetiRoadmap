<!--tauceti-status:v1 {"roadmap":"SelmerIwasawaCohomologyPartII","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"very special inertness and its comparison lemmas, transport of local embeddings, the very-special quartic checks, and §1.6 Rankin–Selberg admissibility","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"e183cea932cc8180dfc2794e5c876807e0b87c5521903655fe16dc72b23fb806","roadmap":"SelmerIwasawaCohomologyPartII","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: SelmerIwasawaCohomologyPartII

This file documents the status of the SelmerIwasawaCohomologyPartII roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of §1.5 of Layer 1 is done. Special inert primes are defined, their completions are identified with ℚ_p and its unramified extension, and the Gaussian and quartic special-inert checks are proved. Very special inertness, transport of local embeddings and all of §1.6 (admissibility of coefficient primes) are still open. Layers 2–8 have not begun.

### Named results

- **The completion at a special inert prime** — if v is special inert in F over p, the completion at v is ℚ_p ([`Ideal.IsSpecialInert.nonempty_continuousAlgEquiv_padic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Ideal/SpecialInert/Completion.html#Ideal.IsSpecialInert.nonempty_continuousAlgEquiv_padic)). The completion of F above it is the unramified extension of ℚ_p of degree [F : K] ([`Ideal.IsSpecialInert.fieldRange_eq_unramifiedExtension`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Ideal/SpecialInert/Completion.html#Ideal.IsSpecialInert.fieldRange_eq_unramifiedExtension)), with residue field of size p^[F : K]. For a CM quadratic extension this is the README's special-inert residue statement.
- **Recognising special inert primes** — a prime v of odd prime norm p, with p unramified in F, is special inert as soon as one prime above it has residue degree [F : K] ([`Ideal.IsSpecialInert.of_inertiaDeg_eq_finrank`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Ideal/SpecialInert.html#Ideal.IsSpecialInert.of_inertiaDeg_eq_finrank)).
- **Special inert primes of ℚ(i)** — a rational prime q is special inert in ℚ(i) exactly when q ≡ 3 (mod 4) ([`TauCeti.NumberField.isSpecialInert_span_natCast_iff_of_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Four/SpecialInert.html#TauCeti.NumberField.isSpecialInert_span_natCast_iff_of_four)). This settles the roadmap's Gaussian checks at 3, 5 and 2.
- **Special inert primes in the quartic field** — over ℚ(√2), with α² = √2 − 3, the primes (17, √2 − 6) ([`TauCeti.NumberField.Sqrt2.isSpecialInert_span_seventeen_sub_six`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/WorkedExamples/Sqrt2/SpecialInert.html#TauCeti.NumberField.Sqrt2.isSpecialInert_span_seventeen_sub_six)) and (103, √2 − 38) are special inert, while (17, √2 + 6) splits. These are the special-inert halves of the README's quartic checks; the very-special halves are not stated.
- **Transport of special inertness** — the predicate is invariant under an isomorphism of base fields with a compatible isomorphism of extensions ([`Ideal.isSpecialInert_map_ringEquiv_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Ideal/SpecialInert.html#Ideal.isSpecialInert_map_ringEquiv_iff)). This covers ideals only, not local embeddings.

### Notable definitions and infrastructure

- [`Ideal.IsSpecialInert`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Ideal/SpecialInert.html#Ideal.IsSpecialInert) is the special-inert predicate for any extension of number fields K ⊆ F: odd prime absolute norm, p unramified in F, and v prime in 𝓞 F. Layer 2's geometry at a special inert place is meant to consume it.
- A general local theory of inert primes: for a prime that stays prime in a number-field extension, the place above it is the extended ideal, it is unramified, and the local degree equals the global one ([`IsDedekindDomain.HeightOneSpectrum.finrank_adicCompletion_of_isPrime_map`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Ideal/Inert/Completion.html#IsDedekindDomain.HeightOneSpectrum.finrank_adicCompletion_of_isPrime_map)). The special-inert completion results are corollaries of it.

### Roadmap coverage

Layer 1 is partial. In §1.5 the special-inert predicate, its recognition criterion, the local residue and completion statement, the ℚ(i) checks and the special-inert parts of the quartic checks are done. Still open in §1.5: very special inertness with its two comparison lemmas, transport of local embeddings, and the very-special halves of the quartic checks. No very-special predicate or reflexive closure (the intersection of the reflex fields of all CM types) was found in the tree. §1.6, Rankin–Selberg admissibility, is untouched. Layers 2–8 are untouched: a search for unitary Shimura sets and varieties, incidence maps, diagonal Abel–Jacobi classes, explicit reciprocity laws and Bloch–Kato Selmer groups in the sense of this roadmap found nothing.

## The frontier

- **Very special inertness** — define it using the reflexive closure, prove that very special implies special, and prove that the two agree when the reflexive closure is F. The reflexive closure is to be imported from PELModuli §M0.26 and ShimuraVarieties §5.1.
- **Quartic separation** — with the predicate in hand, show that (17, √2 − 6) is not very special and (103, √2 − 38) is, over F⁺rflx = ℚ(√2, √7). The special-inert halves and the ramification data are already proved.
- **Transport of local embeddings** — extend the transport statement from ideals to the local embeddings, along isomorphisms that preserve the CM involution, and later to very special inertness.
- **Rankin–Selberg admissibility (§1.6)** — the clauses L1–L7 with separate constructors, invariance under change of basis, and the small-prime exclusion ℓ ≤ 4n. This depends on imported Galois-representation and rigidity predicates from AutomorphicGaloisRepresentationsPartII and LocalGaloisDeformationRings.
- **Layer 2 at a special inert place** — the local input is now ready. The layer still needs the smooth and strictly semistable unitary integral models from PELModuliPartII.
