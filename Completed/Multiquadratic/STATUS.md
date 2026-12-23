<!--tauceti-status:v1 {"roadmap":"Multiquadratic","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"70c6c5d47e71a91eb281869a762c121d221802adf4bf2fda0e997500c3fece87","roadmap":"Multiquadratic","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: Multiquadratic

This file documents the status of the Multiquadratic roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done, together with every worked example the roadmap lists. Proved so far: the degree and Galois theory of multiquadratic fields, the decomposition law at every prime including a ramified 2, the class group modulo squares, and the genus field with the 2-rank theorem for real and imaginary quadratic fields. Two of the three long-horizon items now exist elsewhere in the tree: Kronecker–Weber and ring class fields. The general identification of the genus field inside the Hilbert class field is still open.

### Named results

- **The multiquadratic degree formula** — if no nonempty product of the radicands d₁, …, dₙ is a square in K, then K(√d₁, …, √dₙ) has degree 2ⁿ over K. The sign-change Galois group (ℤ/2)ⁿ rests on this. [`finrank_adjoin_range`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Degree.html#TauCeti.Multiquadratic.finrank_adjoin_range)

- **The multiquadratic decomposition law** — for squarefree radicands, the ramification index and residue degree at every rational prime can be read off the radicands. At odd primes they come from Legendre symbols, and at 2 from residues mod 4 and mod 8, whether or not 2 ramifies. [`inertiaDeg_eq_one_iff_forall_legendreSym_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/ResidueDegree.html#TauCeti.Multiquadratic.inertiaDeg_eq_one_iff_forall_legendreSym_eq_one), [`ncard_primesOver_two_eq_two_pow_sub`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Dyadic/Decomposition.html#TauCeti.Multiquadratic.ncard_primesOver_two_eq_two_pow_sub)

- **The genus field** — for imaginary ℚ(√d), the compositum of the quadratic fields of the prime discriminants dividing the discriminant is abelian over ℚ, unramified over ℚ(√d) at every place, and maximal with these properties. For real ℚ(√d), its maximal totally real subfield plays this role. Maximality rests on Minkowski's theorem that ℚ has no unramified extension. [`isGenusField_candidateGenusField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/GenusField.html#TauCeti.Multiquadratic.isGenusField_candidateGenusField), [`finrank_eq_one_of_finrank_eq_one_of_isUnramifiedIn`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ExistsRamified.html#NumberField.finrank_eq_one_of_finrank_eq_one_of_isUnramifiedIn)

- **The genus-field isomorphism** — over K = ℚ(√d), the compositum has Galois group Cl⁺(K)/Cl⁺(K)², the classical Cl(K)/Cl(K)² when K is imaginary. For real K, the totally real genus field has Galois group Cl(K)/Cl(K)². In both cases the isomorphism inverts the Artin map. [`autCandidateGenusFieldEquivNarrowElementaryTwoQuotient`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/CandidateGenusField/Relative/GenusCharacter.html#TauCeti.Multiquadratic.autCandidateGenusFieldEquivNarrowElementaryTwoQuotient)

- **The narrow 2-rank formula** — for a quadratic field of either signature, the narrow class group has 2-rank t − 1, where t is the number of ramified rational primes. The ordinary 2-rank is t − 1 or t − 2, and exactly t − 1 for imaginary fields. [`narrowTwoRank_eq_ncard_ramifiedPrimes_sub_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/TwoRank.html#TauCeti.Multiquadratic.narrowTwoRank_eq_ncard_ramifiedPrimes_sub_one)

### Notable definitions and infrastructure

- **The narrow class group** — fractional ideals modulo principal ideals with a totally positive generator. The t − 1 count holds here for real fields, and the genus characters are defined here. [`NumberField.NarrowClassGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/NarrowClassGroup/Basic.html#NumberField.NarrowClassGroup)

- **Prime-discriminant factorization** — every fundamental discriminant, in the sense of Mathlib's `Int.IsFundamentalDiscr`, is uniquely a product of prime discriminants. These factors supply the generators of the genus field. [`existsUnique_finset_primeDiscriminant`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/FundamentalDiscriminant/Factorization.html#Int.IsFundamentalDiscr.existsUnique_finset_primeDiscriminant)

- **The 2-rank and the elementary-2 quotient** — the 2-rank of a group is the 𝔽₂-dimension of G/G². A surjection preserves it exactly when the kernel consists of squares, which turns the comparison of narrow and ordinary class groups into the t − 1 or t − 2 dichotomy. [`twoRank_eq_twoRank_iff_ker_le_square`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/ElementaryTwoQuotient/Basic.html#MonoidHom.twoRank_eq_twoRank_iff_ker_le_square)

### Roadmap coverage

All four layers are done. Layer 0 has:
- square-class descent and the degree 2ⁿ;
- the sign-change isomorphism Gal ≅ (ℤ/2)ⁿ and the subfield lattice;
- the converse, that every exponent-two Galois extension is multiquadratic.

Layer 1 has the splitting law and Frobenius sign vector for rational radicands, the full decomposition type at every prime including a ramified 2, and the conjugate-ideal transversal count.

Layer 2 has Cl/Cl², kept distinct from Cl[2], the unit-square index, and the ambiguous class number formula.

Layer 3 has:
- the genus and narrow genus fields in both signatures, with their Galois groups and Artin maps;
- the narrow t − 1 theorem and the ordinary t − 1 or t − 2 dichotomy.

Every worked example is proved, including ℚ(√−5), ℚ(√−21) and ℚ(√3).

## The frontier

- **Genus field inside the Hilbert class field** — the tree defines the [Hilbert class field](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RayClassField.html#TauCeti.ClassFieldTheory.hilbertClassField). The genus field of an imaginary quadratic field is shown to [equal it when its degree over K is the class number](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/GenusField.html#TauCeti.ClassFieldTheory.fieldRange_candidateGenusField_eq_hilbertClassField), that is, when the class group is elementary 2-abelian. The narrow analogue is also proved. A search of the tree found no statement of the general fact that the genus field is the subfield cut out by Cl/Cl².
- **Kronecker–Weber** — no longer open. The class field theory development proves [the Kronecker–Weber theorem](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/KroneckerWeber.html#TauCeti.ClassFieldTheory.kroneckerWeber), that every finite abelian extension of ℚ embeds in a cyclotomic field.
- **Ring class fields** — no longer untouched. They are defined for orders of number fields. For imaginary quadratic orders, the degree of the ring class field [equals the number of reduced forms](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/Ideal/RingClassField.html#TauCeti.BinaryQuadraticForm.finrank_ringClassField_eq_card_primitiveReducedForms), and its Galois group is described by form classes.
