<!--tauceti-status:v1 {"roadmap":"Multiquadratic","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"70c6c5d47e71a91eb281869a762c121d221802adf4bf2fda0e997500c3fece87","roadmap":"Multiquadratic","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: Multiquadratic

This file documents the status of the Multiquadratic roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done: the degree and Galois theory of multiquadratic fields, the decomposition law at every prime including a ramified 2, the class group modulo squares, and the genus field with the 2-rank theorem for real and imaginary quadratic fields, together with every worked example the roadmap lists. Only the long horizon is open. Multiquadratic fields and the genus field sit inside explicit cyclotomic fields, but Kronecker–Weber beyond exponent two and the general Hilbert and ring class fields are not established here.

### Named results

- **The multiquadratic degree formula** — if no nonempty product of the radicands d₁, …, dₙ is a square in K, then K(√d₁, …, √dₙ) has degree 2ⁿ over K; the sign-change Galois group (ℤ/2)ⁿ rests on this. [`finrank_adjoin_range`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/NumberTheory/Multiquadratic/Degree.html#TauCeti.Multiquadratic.finrank_adjoin_range)

- **The multiquadratic decomposition law** — for squarefree radicands, the ramification index and residue degree at every rational prime are read off the radicands: by Legendre symbols at odd primes, and by residues mod 4 and mod 8 at 2, ramified or not. [`inertiaDeg_eq_one_iff_forall_legendreSym_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/ResidueDegree.html#TauCeti.Multiquadratic.inertiaDeg_eq_one_iff_forall_legendreSym_eq_one), [`ncard_primesOver_two_eq_two_pow_sub`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/NumberTheory/Multiquadratic/Dyadic/Decomposition.html#TauCeti.Multiquadratic.ncard_primesOver_two_eq_two_pow_sub)

- **The genus field** — for imaginary ℚ(√d), the compositum of the quadratic fields of the prime discriminants dividing its discriminant is abelian over ℚ, unramified over ℚ(√d) at every place, and maximal with these properties; for real ℚ(√d) its maximal totally real subfield plays this role. Maximality rests on Minkowski's theorem that ℚ has no unramified extension. [`isGenusField_candidateGenusField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/GenusField.html#TauCeti.Multiquadratic.isGenusField_candidateGenusField), [`finrank_eq_one_of_finrank_eq_one_of_isUnramifiedIn`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ExistsRamified.html#NumberField.finrank_eq_one_of_finrank_eq_one_of_isUnramifiedIn)

- **The genus-field isomorphism** — over K = ℚ(√d), the compositum has Galois group Cl⁺(K)/Cl⁺(K)², which is the classical Cl(K)/Cl(K)² for imaginary K. For real K, the totally real genus field has Galois group Cl(K)/Cl(K)². In both cases it inverts the Artin map. [`autCandidateGenusFieldEquivNarrowElementaryTwoQuotient`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/NumberTheory/Multiquadratic/CandidateGenusField/Relative/GenusCharacter.html#TauCeti.Multiquadratic.autCandidateGenusFieldEquivNarrowElementaryTwoQuotient)

- **The narrow 2-rank formula** — for a quadratic field of either signature, the narrow class group has 2-rank t − 1, where t is the number of ramified rational primes; the ordinary 2-rank is t − 1 or t − 2, and exactly t − 1 for imaginary fields. [`narrowTwoRank_eq_ncard_ramifiedPrimes_sub_one`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/TwoRank.html#TauCeti.Multiquadratic.narrowTwoRank_eq_ncard_ramifiedPrimes_sub_one)

### Notable definitions and infrastructure

- **The narrow class group** — fractional ideals modulo principal ideals with a totally positive generator. This is where the t − 1 count holds for real fields, and where the genus characters are defined. [`NumberField.NarrowClassGroup`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/NumberTheory/NumberField/NarrowClassGroup/Basic.html#NumberField.NarrowClassGroup)

- **Prime-discriminant factorization over Mathlib's fundamental discriminants** — every fundamental discriminant, in the sense of Mathlib's `Int.IsFundamentalDiscr`, is uniquely a product of prime discriminants. This supplies the generators of the genus field. [`existsUnique_finset_primeDiscriminant`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/FundamentalDiscriminant/Factorization.html#Int.IsFundamentalDiscr.existsUnique_finset_primeDiscriminant)

- **The 2-rank and the elementary-2 quotient** — the 2-rank of a group as the 𝔽₂-dimension of G/G², with its behaviour under surjections: it is preserved exactly when the kernel consists of squares. It turns the narrow-versus-ordinary comparison into the t − 1 or t − 2 dichotomy. [`twoRank_eq_twoRank_iff_ker_le_square`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/ElementaryTwoQuotient/Basic.html#MonoidHom.twoRank_eq_twoRank_iff_ker_le_square)

### Roadmap coverage

All four layers are done. Layer 0 has square-class descent, the degree 2ⁿ, the sign-change isomorphism Gal ≅ (ℤ/2)ⁿ, the subfield lattice, and the converse that every exponent-two Galois extension is multiquadratic. Layer 1 has the splitting law and Frobenius sign vector for rational radicands, the full decomposition type at every prime including a ramified 2 and the conjugate-ideal transversal count. Layer 2 has Cl/Cl², kept distinct from Cl[2], the unit-square index, and the ambiguous class number formula for imaginary fields, real fields and the narrow class group. Layer 3 has the genus and narrow genus fields in both signatures with their Galois groups and Artin maps, the narrow t − 1 theorem and the ordinary t − 1 or t − 2 dichotomy. Every worked example is proved, including ℚ(√3).

## The frontier

- **Genus field versus Hilbert class field** — for imaginary quadratic fields the genus field is already identified with the Hilbert class field when its degree over K equals the class number, that is, when the class group is elementary 2-abelian ([`fieldRange_candidateGenusField_eq_hilbertClassField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/GenusField.html#TauCeti.ClassFieldTheory.fieldRange_candidateGenusField_eq_hilbertClassField)). Realising the genus field as the subfield of the Hilbert class field cut out by Cl/Cl² in general is not established here.
- **Kronecker–Weber beyond exponent two** — only multiquadratic fields and the genus field are placed in cyclotomic fields. The ClassFieldTheory roadmap plans the general case as a consequence of its global class field correspondence.
- **Ring class fields** — untouched. They rest on the existence theorem of class field theory, which the ClassFieldTheory roadmap plans to supply.
