<!--tauceti-status:v1 {"roadmap":"SelmerIwasawaCohomologyPartII","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"very special inertness, the local residue/completion statement, the quartic examples, and §1.6 Rankin–Selberg admissibility","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"e183cea932cc8180dfc2794e5c876807e0b87c5521903655fe16dc72b23fb806","roadmap":"SelmerIwasawaCohomologyPartII","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: SelmerIwasawaCohomologyPartII

This file documents the status of the SelmerIwasawaCohomologyPartII roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has begun at the bottom of Layer 1. The special-inert predicate on number-field primes and its basic API are done. Very special inertness, the local residue-field statement and admissibility of coefficient primes are still open. Layers 2–8 are untouched: unitary models, level raising, diagonal cycles, both reciprocity laws and the rank theorems.

### Named results

- **Recognising special inert primes** — a prime v of odd prime absolute norm p, with p unramified in F, is special inert as soon as some prime of 𝓞 F above v has residue degree [F : K] over v ([`Ideal.IsSpecialInert.of_inertiaDeg_eq_finrank`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Ideal/SpecialInert.html#Ideal.IsSpecialInert.of_inertiaDeg_eq_finrank)). It rests on the general fact that v then stays prime in F ([`Ideal.map_algebraMap_eq_of_inertiaDeg_eq_finrank`](https://taucetiproject.org/docs/TauCeti/NumberTheory/RamificationInertia/NumberField.html#Ideal.map_algebraMap_eq_of_inertiaDeg_eq_finrank)).
- **Special inert primes of ℚ(i)** — a rational prime q is special inert in ℚ(i) exactly when q ≡ 3 (mod 4) ([`TauCeti.NumberField.isSpecialInert_span_natCast_iff_of_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Four/SpecialInert.html#TauCeti.NumberField.isSpecialInert_span_natCast_iff_of_four)). This covers the roadmap's Gaussian checks: 3 is accepted, while the split prime 5 and the even prime 2 are rejected.
- **Transport of special inertness** — the predicate is invariant under an isomorphism of base fields together with a compatible isomorphism of extensions ([`Ideal.isSpecialInert_map_ringEquiv_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Ideal/SpecialInert.html#Ideal.isSpecialInert_map_ringEquiv_iff)). This is the ideal-level half of the README's transport statement. Transport of local embeddings, and of very special inertness, is not covered.
- **Norm of an extended ideal** — extending v to F raises its absolute norm to the power [F : K] ([`Ideal.absNorm_algebraMap_ringOfIntegers`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Ideal/Norm.html#Ideal.absNorm_algebraMap_ringOfIntegers)). For a CM quadratic extension, the prime above a special inert v therefore has norm p².

### Notable definitions and infrastructure

- [`Ideal.IsSpecialInert`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Ideal/SpecialInert.html#Ideal.IsSpecialInert) is the special-inert predicate for an arbitrary extension of number fields K ⊆ F, as the README specifies: odd prime absolute norm, unramified in F, and prime in 𝓞 F. Its projections give maximality, residue field 𝔽_p over ℤ, and residue degree [F : K] with no ramification for v𝓞 F. These are the local facts that later layers need at the place p.
- General lemmas on ideals of prime absolute norm in a Dedekind domain finite over ℤ show that such an ideal is nonzero and maximal, lies over p, and has residue degree one, for example [`Ideal.isMaximal_of_prime_absNorm`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Norm/AbsNorm.html#Ideal.isMaximal_of_prime_absNorm). These make the predicate's norm clause usable in practice.

### Roadmap coverage

Layer 1 is partial. In §1.5 the special-inert predicate, its transport along isomorphisms and the ℚ(i) checks are in place, and the residue size p² is available as a residue degree. Not yet done in §1.5: very special inertness and its two comparison lemmas, the identification of the completion at v with ℚ_p and of the place above it with the unramified quadratic extension, and the quartic examples over ℚ(√2). §1.6, Rankin–Selberg admissibility, is untouched. Layers 2 through 8 are untouched: unitary integral models and incidence, level raising, diagonal Abel–Jacobi classes, the first and second reciprocity laws, auxiliary places, and the rank-zero and rank-one theorems.

## The frontier

- **Very special inertness** — define the predicate using the supplied reflex closure and prove that very special implies special, with equality when the reflex closure is F. It needs the imported reflex-closure carrier (PELModuli, ShimuraVarieties §5.1).
- **Special inert residue, locally** — upgrade the residue-degree statements to the README's form: the completion of F⁺ at v is ℚ_p, and the completion of F at the place above it is the unramified quadratic extension of ℚ_p.
- **Quartic separation checks** — over F⁺ = ℚ(√2) and F = ℚ(α) with α² = −3 + √2, show that (17, √2 − 6) is special inert but not very special, and that (103, √2 − 38) is very special. This needs very special inertness first.
- **Rankin–Selberg admissibility (§1.6)** — the seven clauses L1–L7 as separate constructors, plus invariance under change of basis and the small-prime exclusion. It depends on imported Galois-representation and rigidity predicates from AutomorphicGaloisRepresentationsPartII and LocalGaloisDeformationRings.
- **Layer 2 geometry at a special inert place** — this layer consumes the new predicate, but it also depends on the PELModuliPartII integral models.
