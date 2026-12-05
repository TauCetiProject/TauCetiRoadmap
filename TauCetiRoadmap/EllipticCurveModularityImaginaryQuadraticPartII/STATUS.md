<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityImaginaryQuadraticPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Theorem 1.2(b), descent of absolute irreducibility; 1.2(a) is proved only for representations of a finite Galois group Gal(L/K)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"e721a7d9a7e081cfcdb9d8a4f40724172f3103a0dab3932ce8037a1c42a4382c","roadmap":"EllipticCurveModularityImaginaryQuadraticPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: EllipticCurveModularityImaginaryQuadraticPartII

This file documents the status of the EllipticCurveModularityImaginaryQuadraticPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly complete. Theorem 1.1 is done: cyclotomic extensions of CM fields are CM, and so are their totally complex subfields. Theorem 1.2(a), the descent of decomposed genericity, is proved for representations of a finite Galois group. Theorem 1.2(b) has not appeared, and nothing has landed for Layers 2–8, so neither main theorem has begun.

### Named results

- **Cyclotomic extensions of CM fields are CM** — if `K` is CM and `L/K` is a cyclotomic extension for any set of orders of roots of unity, then `L` is CM. This is Theorem 1.1(a), which makes `F = K(μ₃ₚ)` a CM field in Layers 2 and 8 ([`NumberField.IsCMField.of_isCyclotomicExtension`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/Extension.html#NumberField.IsCMField.of_isCyclotomicExtension)).
- **Totally complex subfields of CM fields are CM** — a totally complex field embedded in a CM field is itself CM. As an instance, every intermediate field of a CM field over a totally complex base is CM, which is Theorem 1.1(b) ([`NumberField.IsCMField.of_algebra`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/Extension.html#NumberField.IsCMField.of_algebra), [`IntermediateField.isCMField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/Extension.html#IntermediateField.isCMField)).
- **Descent of decomposed genericity** — for number fields `K ⊆ F ⊆ L` with `L/K` Galois, a representation `r` of `Gal(L/K)` whose restriction to `Gal(L/F)` is decomposed generic is decomposed generic itself. Variants allow `F` outside `L` ([`MonoidHom.IsDecomposedGeneric.of_comp_restrictScalarsHom`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/Restriction.html#MonoidHom.IsDecomposedGeneric.of_comp_restrictScalarsHom)).
- **Descent of decomposed-generic primes** — the prime-by-prime form of the same statement, which is Theorem 1.2(a) as written ([`MonoidHom.IsDecomposedGenericPrime.of_comp_restrictScalarsHom`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/Restriction.html#MonoidHom.IsDecomposedGenericPrime.of_comp_restrictScalarsHom)).

### Notable definitions and infrastructure

- **The totally-real-or-CM criterion** — a field embedded in a totally real or CM field is totally real or CM, and the same holds for cyclotomic extensions. Both CM results above follow from it by ruling out the totally real case. This is the criterion the README takes from MordellLawrenceVenkatesh §1.3 ([`TauCeti.NumberField.isTotallyReal_or_isCMField_of_algebra`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/Extension.html#TauCeti.NumberField.isTotallyReal_or_isCMField_of_algebra)).
- **Invariance under inflation** — a prime is decomposed generic for `r` on `Gal(L/K)` exactly when it is decomposed generic for the inflation of `r` to a larger `Gal(M/K)`. This lets genericity move between finite levels ([`MonoidHom.isDecomposedGenericPrime_comp_restrictNormalHom_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/Restriction.html#MonoidHom.isDecomposedGenericPrime_comp_restrictNormalHom_iff)).
- **Splitting of primes in towers** — complete splitting passes to the top of a tower and can be read off decomposition groups. In addition, restriction maps inertia groups onto inertia groups. Together these supply the local step of the descent ([`Ideal.ncard_primesOver_eq_finrank_tower_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/RamificationInertia/Splitting.html#Ideal.ncard_primesOver_eq_finrank_tower_top), [`NumberField.map_inertia_restrictNormalHom`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Frobenius/Restriction.html#NumberField.map_inertia_restrictNormalHom)).

### Roadmap coverage

Layer 1 is partial. Theorem 1.1 is done in both parts. Theorem 1.2(a) is done in a form stated for representations of a finite Galois group `Gal(L/K)`, rather than for continuous `r̄ : G_K → GL_n(k)`. Theorem 1.2(b), the descent of absolute irreducibility, has not been seen. Layers 2–8 are untouched: the switch over an arbitrary CM field, the finite-group and local cohomology at a protected place, the global cohomology and Taylor–Wiles primes, protected patching, the lifting theorem at five, the protected auxiliary curve and the headline.

## The frontier

- **Theorem 1.2(b)** — still needed: if `r̄` restricted to `G_{F(ζ_ℓ)}` is absolutely irreducible, then so is `r̄` restricted to `G_{K(ζ_ℓ)}`. The README's argument is the inclusion of the two Galois groups. Layer 2 also needs a bridge from the finite-level form of 1.2(a) to a continuous `r̄` on `G_K`, if that is how it consumes the result.
- **Theorem 2.1, the auxiliary curve made modular over `K`** — when `ζ₅ ∉ K`, prove that `A_t` is modular over `K` and that its base change to `F` is cuspidal. Layer 1 now supplies the CM-ness of `F` and the genericity descent. The remaining inputs are the parent roadmap's §§4.2, 5.3, 7.4 and 0.3 and PotentialAutomorphyInfrastructure §2.3.
- **Theorem 2.5, modularity over CM fields not containing `ζ₅`** — the second main theorem. It needs Theorems 2.2–2.4: the three lifts over `F` with descent and untwisting, the full local-global comparison, and the CM case through Hecke characters.
- **Layer 3.1–3.2, the exceptional class of `SL₂(𝔽₅)`** — this is independent of Layers 1–2. Prove that `ad⁰` has no invariants when `2` is invertible. Then prove that restriction from `H¹(SL₂(𝔽₅), ad⁰)` to an order-five unipotent subgroup is bijective. The inputs are ArithmeticGaloisRepresentations §§7.2, 7.7 and 7.9.
- **Theorem 8.1, every elliptic curve over every CM field** — far off. It needs Layer 2 and the protected lifting theorem of Layers 3–6, applied through Layer 7.
