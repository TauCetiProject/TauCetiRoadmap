<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityTotallyReal","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"abelianness of M/k and L/k in 1.1; the reflection twist, descended systems, lattices, congruences and elliptic endpoints of 1.2-1.6","state":"partial"},{"id":"Layer 2","remaining":"the 3-5 switch of 2.3 is statable now; the rest waits on the Hilbert attachment","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"9aeaa601a814df77bf45a80c13485fb91f354be49d079c8e1ec1e5bdea2cde17","roadmap":"EllipticCurveModularityTotallyReal","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: EllipticCurveModularityTotallyReal

This file documents the status of the EllipticCurveModularityTotallyReal roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The real cyclotomic subfield over a totally real base (README §1.1) is essentially done, including its headline CM statement. The rest of Layer 1, from the reflection twist through the elliptic endpoints, has not begun, and neither have Layers 2–4.

### Named results

- **Cyclotomic extensions of totally real fields are CM** — for k totally real and n > 2, the field k(μₙ) is a CM field. This generalises the case k = ℚ to any totally real base, and it is the first half of the roadmap's acceptance target `realCyclotomic_isCMField` ([`IsCyclotomicExtension.isCMField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.html#IsCyclotomicExtension.isCMField)).
- **The maximal real subfield of k(μₙ) is k(ζ + ζ⁻¹)** — over a totally real k, this holds for every primitive n-th root of unity ζ. It is the second half of the same target, so L is the totally real field the whole descent runs over ([`IsPrimitiveRoot.toSubfield_adjoin_add_inv_eq_maximalRealSubfield`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.html#IsPrimitiveRoot.toSubfield_adjoin_add_inv_eq_maximalRealSubfield)).
- **M is quadratic over L** — over a totally real base, [M : L] = 2 for n > 2 ([`IsPrimitiveRoot.finrank_adjoin_add_inv_eq_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.html#IsPrimitiveRoot.finrank_adjoin_add_inv_eq_two)).
- **Any root of unity of order greater than two generates M over L** — L(η) = M for every such η in M. This covers the roadmap's L(μ_ℓ) = M for odd primes ℓ dividing n ([`IsPrimitiveRoot.adjoin_adjoin_add_inv_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.html#IsPrimitiveRoot.adjoin_adjoin_add_inv_eq_top)).

### Notable definitions and infrastructure

- **The cyclotomic quadratic character δ** ([`IsPrimitiveRoot.cyclotomicQuadraticCharacter`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/Sign.html#IsPrimitiveRoot.cyclotomicQuadraticCharacter)) — a continuous sign character on the Galois group that records whether an automorphism fixes or inverts ζ, defined whenever ζ + ζ⁻¹ lies in the base. It acts on all n-th roots of unity by the corresponding power. It is trivial exactly when M = L, its kernel is the subgroup fixing the cyclotomic field, and it is compatible with base enlargement and with divisors of n. This is the character whose cocycle will define the reflection twist of §1.2.
- **The quadratic-degree bound for ζ over K(ζ + ζ⁻¹)** ([`TauCeti.IntermediateField.finrank_adjoin_add_inv_le_two`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/Adjoin/EqTop.html#TauCeti.IntermediateField.finrank_adjoin_add_inv_le_two)) — this holds over any field. It gives [M : L] ≤ 2 without a totally real hypothesis, which is the general-base half of §1.1's second item.

### Roadmap coverage

Layer 1 is partial. In §1.1, the CM statement, the identification with the maximal real subfield, [M : L] = 2, L(μ_ℓ) = M and the character δ with most of its API are proved. Two items are not established in the record: that M/k and L/k are abelian, and that L is independent of ζ over a base that is not totally real. §§1.2–1.6 (the reflection twist, the descended character systems, their lattices, congruences and elliptic endpoints) are untouched. Layers 2, 3 and 4 are untouched. `Suggested.lean` records that most of their statements cannot yet be written at the pins, because neither library has the Hilbert attachment of Galois representations to cuspidal automorphic representations of GL₂(𝔸_K).

## The frontier

- **Finish §1.1** — prove that M/k and L/k are abelian and that L does not depend on the choice of ζ over an arbitrary number field. Also state explicitly that δ(c) = −1 at every complex conjugation, which follows from the CM theorem but does not appear as a result.
- **The 3–5 switch (§2.3)** — `three_five_switch` is statable at the pins and is the only Layer 2 target that is. It needs the fixed-pairing twist of EllipticCurveModularityImaginaryQuadratic §0.2, the geometric connectedness of the level-15 fixed-pairing curve, and Hilbert irreducibility over a number field.
- **The reflection twist (§1.2)** — this is blocked on the cyclic covers of EllipticCurveModularityImaginaryQuadratic §1.3, on descent of twisted curves, and on Jacobians. Once those exist, δ supplies the cocycle.
- **The descended character systems and their congruences (§§1.3–1.6)** — these additionally need étale H¹ of higher-genus curves with ℤ_ℓ and ℚ̄_ℓ coefficients, which `Suggested.lean` lists as absent.
- **The lifting tools and the endpoint (Layers 2–4)** — modularity over a totally real field is defined through the Hilbert attachment, which is missing at the pins. Until a supplier roadmap provides it, these layers cannot be stated, let alone proved.
