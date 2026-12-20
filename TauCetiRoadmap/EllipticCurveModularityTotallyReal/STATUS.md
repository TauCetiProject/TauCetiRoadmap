<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityTotallyReal","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"an explicit statement that L/k is abelian in 1.1; the reflection twist, descended systems, lattices, congruences and elliptic endpoints of 1.2-1.6","state":"partial"},{"id":"Layer 2","remaining":"the 3-5 switch of 2.3 is statable now; the rest waits on the Hilbert attachment","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"2cb16850cd066b10ad84223d04d7f94ef54320a8f18910c549838ed38c6c65cf","roadmap":"EllipticCurveModularityTotallyReal","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: EllipticCurveModularityTotallyReal

This file documents the status of the EllipticCurveModularityTotallyReal roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The real cyclotomic subfield over a base (README §1.1) is done apart from an explicit statement that L/k is abelian. That includes its headline CM statement, the independence of L from ζ, and δ(c) = −1 at complex conjugation. The rest of Layer 1, from the reflection twist through the elliptic endpoints, has not begun, and neither have Layers 2–4.

### Named results

- **Cyclotomic extensions of totally real fields are CM** — for k totally real and n > 2, the field k(μₙ) is a CM field. It is the first half of the acceptance target `realCyclotomic_isCMField` ([`IsCyclotomicExtension.isCMField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.html#IsCyclotomicExtension.isCMField)).
- **The maximal real subfield of k(μₙ) is k(ζ + ζ⁻¹)** — over a totally real k, for every primitive n-th root of unity ζ. This is the second half of the same target ([`IsPrimitiveRoot.toSubfield_adjoin_add_inv_eq_maximalRealSubfield`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.html#IsPrimitiveRoot.toSubfield_adjoin_add_inv_eq_maximalRealSubfield)).
- **L does not depend on ζ** — over any field, k(ζ + ζ⁻¹) is the same for every primitive n-th root of unity, because ξ + ξ⁻¹ is a Dickson polynomial in ζ + ζ⁻¹ ([`IsPrimitiveRoot.adjoin_add_inv_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/Adjoin/AddInv.html#IsPrimitiveRoot.adjoin_add_inv_eq)).
- **δ is −1 at complex conjugation** — for n > 2, an automorphism fixing k(ζ + ζ⁻¹) that acts as complex conjugation under some complex embedding inverts ζ. ([`IsPrimitiveRoot.addInvCharacter_apply_eq_neg_one_of_isConj`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/Cyclotomic.html#IsPrimitiveRoot.addInvCharacter_apply_eq_neg_one_of_isConj)).
- **M is quadratic over L, and any root of unity of order greater than two generates it** — over a totally real base, [M : L] = 2 and L(η) = M for every such η in M. This covers the roadmap's L(μ_ℓ) = M for odd primes ℓ dividing n ([`IsPrimitiveRoot.finrank_adjoin_add_inv_eq_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.html#IsPrimitiveRoot.finrank_adjoin_add_inv_eq_two), [`IsPrimitiveRoot.adjoin_adjoin_add_inv_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.html#IsPrimitiveRoot.adjoin_adjoin_add_inv_eq_top)).

### Notable definitions and infrastructure

- **The quadratic character of k(x) over k(x + x⁻¹)** ([`TauCeti.IntermediateField.addInvCharacter`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/Adjoin/AddInv.html#TauCeti.IntermediateField.addInvCharacter)) — for any nonzero x, it records whether an automorphism fixing x + x⁻¹ fixes or inverts x. It is trivial exactly when x lies in k(x + x⁻¹), and [k(x) has degree at most two over k(x + x⁻¹)](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/Adjoin/AddInv.html#TauCeti.IntermediateField.finrank_adjoin_add_inv_le_two), with no hypothesis on the base. Specialised to a root of unity, it acts on all n-th roots of unity by the corresponding power, which is §1.1's δ over an arbitrary base.
- **The cyclotomic quadratic character** ([`IsPrimitiveRoot.cyclotomicQuadraticCharacter`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/Sign.html#IsPrimitiveRoot.cyclotomicQuadraticCharacter)) — the continuous version of δ on the absolute Galois group. Its kernel fixes the cyclotomic field, it is trivial exactly when M = L, and it is compatible with base enlargement and with divisors of n. Its cocycle will define the reflection twist of §1.2.

### Roadmap coverage

Layer 1 is partial. In §1.1 the CM statement, the identification with the maximal real subfield, [M : L] = 2, L(μ_ℓ) = M, independence of ζ and the character δ with δ(c) = −1 are all proved. M/k being abelian follows from Tau Ceti's general theorem that [cyclotomic extensions of abelian extensions are abelian](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/Basic.html#IsCyclotomicExtension.isAbelianGalois_of_isAbelianGalois). I found no explicit statement that L/k is abelian. §§1.2–1.6 (the reflection twist, the descended character systems, their lattices, congruences and elliptic endpoints) are untouched, and so are Layers 2, 3 and 4. `Suggested.lean` records that most of their statements cannot yet be written at the pins: neither library has the Hilbert attachment of Galois representations to cuspidal automorphic representations of GL₂(𝔸_K), nor étale H¹ of higher-genus curves.

## The frontier

- **Close §1.1** — state that L/k is abelian. It follows from M/k abelian, since L lies between k and M.
- **The 3–5 switch (§2.3)** — `three_five_switch` is statable at the pins and is the only Layer 2 target that is. It needs the fixed-pairing twist of EllipticCurveModularityImaginaryQuadratic §0.2, the geometric connectedness of the level-15 fixed-pairing curve, and Hilbert irreducibility over a number field. A search of the tree under the names the README uses for the first two found nothing.
- **The reflection twist (§1.2)** — blocked on the cyclic covers of EllipticCurveModularityImaginaryQuadratic §1.3 as curves with their rotations and reflection, on descent of twisted curves, and on Jacobians. Affine coordinate rings of cyclic covers and the switch-parameter sets already exist in Tau Ceti. Once the covers are in place, δ supplies the cocycle.
- **The descended character systems and their congruences (§§1.3–1.6)** — these also need étale H¹ of higher-genus curves with ℤ_ℓ and ℚ̄_ℓ coefficients, which `Suggested.lean` lists as absent.
- **The lifting tools and the endpoint (Layers 2–4)** — modularity over a totally real field is defined through the Hilbert attachment, which is missing at the pins.
