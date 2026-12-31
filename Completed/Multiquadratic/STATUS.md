<!--tauceti-status:v1 {"roadmap":"Multiquadratic","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"70c6c5d47e71a91eb281869a762c121d221802adf4bf2fda0e997500c3fece87","roadmap":"Multiquadratic","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: Multiquadratic

This file documents the status of the Multiquadratic roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done, with every worked example the roadmap lists: the degree and Galois theory of multiquadratic fields, the decomposition law at every prime including a ramified 2, the class group modulo squares with the ambiguous class number formula, and the genus field with the 2-rank theorem for real and imaginary quadratic fields. Of the long-horizon items, Kronecker–Weber and ring class fields exist elsewhere in the tree; the general placement of the genus field inside the Hilbert class field is still open.

### Named results

- **The multiquadratic degree formula** — if no nonempty product of the radicands d₁, …, dₙ is a square in K, then K(√d₁, …, √dₙ) has degree 2ⁿ over K; the sign-change Galois group (ℤ/2)ⁿ rests on this. [`finrank_adjoin_range`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Degree.html#TauCeti.Multiquadratic.finrank_adjoin_range)

- **The multiquadratic decomposition law** — for squarefree radicands, ramification index and residue degree at every rational prime are read off the radicands: Legendre symbols at odd primes, residues mod 4 and mod 8 at 2, whether or not 2 ramifies. [`inertiaDeg_eq_one_iff_forall_legendreSym_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/ResidueDegree.html#TauCeti.Multiquadratic.inertiaDeg_eq_one_iff_forall_legendreSym_eq_one), [`ncard_primesOver_two_eq_two_pow_sub`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Dyadic/Decomposition.html#TauCeti.Multiquadratic.ncard_primesOver_two_eq_two_pow_sub)

- **The genus field** — for imaginary ℚ(√d), the compositum of the quadratic fields of the prime discriminants dividing the discriminant is abelian over ℚ, unramified over ℚ(√d) at every place, and maximal with these properties; for real ℚ(√d) its maximal totally real subfield plays this role. Maximality rests on Minkowski's theorem that ℚ has no unramified extension. [`isGenusField_candidateGenusField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/GenusField.html#TauCeti.Multiquadratic.isGenusField_candidateGenusField)

- **The genus-field isomorphism** — over K = ℚ(√d), the compositum has Galois group Cl⁺(K)/Cl⁺(K)², the classical Cl(K)/Cl(K)² when K is imaginary, and for real K the totally real genus field has Galois group Cl(K)/Cl(K)²; in both cases the isomorphism inverts the Artin map. [`autCandidateGenusFieldEquivNarrowElementaryTwoQuotient`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/CandidateGenusField/Relative/GenusCharacter.html#TauCeti.Multiquadratic.autCandidateGenusFieldEquivNarrowElementaryTwoQuotient)

- **The narrow 2-rank formula** — for a quadratic field of either signature, the narrow class group has 2-rank t − 1, with t the number of ramified rational primes; the ordinary 2-rank is t − 1 or t − 2, and exactly t − 1 for imaginary fields. [`narrowTwoRank_eq_ncard_ramifiedPrimes_sub_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/TwoRank.html#TauCeti.Multiquadratic.narrowTwoRank_eq_ncard_ramifiedPrimes_sub_one)

### Notable definitions and infrastructure

- **The narrow class group** — fractional ideals modulo principal ideals with a totally positive generator. The t − 1 count holds here for real fields, and the genus characters live here. [`NumberField.NarrowClassGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/NarrowClassGroup/Basic.html#NumberField.NarrowClassGroup)

- **Narrow ambiguous descent** — every 2-torsion narrow class of a quadratic field is the class of an ambiguous ideal, with no hypothesis on the signature. This is the Hilbert-90 step of the narrow ambiguous class number formula, and so of the upper bound t − 1. [`exists_map_ringOfIntegersQuadraticConj_eq_self_of_sq_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/Conjugation/Ambiguous/Narrow.html#NumberField.NarrowClassGroup.exists_map_ringOfIntegersQuadraticConj_eq_self_of_sq_eq_one)

- **Prime-discriminant factorization** — every fundamental discriminant is uniquely a product of prime discriminants, which supply the generators of the genus field. [`existsUnique_finset_primeDiscriminant`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/FundamentalDiscriminant/Factorization.html#Int.IsFundamentalDiscr.existsUnique_finset_primeDiscriminant)

### Roadmap coverage

All four layers are done. Layer 0 has square-class descent, the degree 2ⁿ, the sign-change isomorphism Gal ≅ (ℤ/2)ⁿ with the subfield lattice, and the converse that every exponent-two Galois extension is multiquadratic. Layer 1 has the splitting law and Frobenius sign vector, the full decomposition type at every prime including a ramified 2, and the conjugate-ideal transversal count. Layer 2 has Cl/Cl², kept distinct from Cl[2], the unit-square index, and the ambiguous class number formula in ordinary and narrow forms. Layer 3 has the genus and narrow genus fields in both signatures with their Galois groups and Artin maps, the narrow t − 1 theorem and the ordinary t − 1 or t − 2 dichotomy. Every worked example is proved, including ℚ(√−5), ℚ(√−21) and ℚ(√3).

## The frontier

- **Genus field inside the Hilbert class field** — the tree defines the [Hilbert class field](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RayClassField.html#TauCeti.ClassFieldTheory.hilbertClassField) and shows the genus field of an imaginary quadratic field [equals it when its degree over K is the class number](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/GenusField.html#TauCeti.ClassFieldTheory.fieldRange_candidateGenusField_eq_hilbertClassField), that is, when the class group is elementary 2-abelian; the narrow analogue is also proved, and ℚ(√−5) and ℚ(√3) are worked explicitly. A search of the tree found no statement of the general fact that the genus field is the subfield of the Hilbert class field cut out by Cl/Cl².
- **Kronecker–Weber** — no longer open: the class field theory development proves [the Kronecker–Weber theorem](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/KroneckerWeber.html#TauCeti.ClassFieldTheory.kroneckerWeber), that every finite abelian extension of ℚ embeds in a cyclotomic field.
- **Ring class fields** — no longer untouched: they are defined for orders of number fields, and for imaginary quadratic orders the degree of the ring class field [equals the number of reduced forms](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/Ideal/RingClassField.html#TauCeti.BinaryQuadraticForm.finrank_ringClassField_eq_card_primitiveReducedForms).
