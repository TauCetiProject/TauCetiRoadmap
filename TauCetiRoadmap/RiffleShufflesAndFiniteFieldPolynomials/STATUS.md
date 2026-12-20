<!--tauceti-status:v1 {"roadmap":"RiffleShufflesAndFiniteFieldPolynomials","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73","ts":"2026-12-15T01:00:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1 (standardization classes as fundamental quasisymmetric polynomials) and 1.2 (the Bayer–Diaconis formula)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the Gessel–Reutenauer bijection, the Chen–Fox–Lyndon length comparison and the Diaconis–McGrath–Pitman theorem","state":"untouched"},{"id":"Layer 4","remaining":"expected fixed points of a q-shuffle and the separation/total-variation bound after k shuffles","state":"untouched"}],"readme_sha":"f0022742e4a6cb70525cf4c3e9c907969d9ee8169a261479b24e72b862c1b490","roadmap":"RiffleShufflesAndFiniteFieldPolynomials","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73"}-->
# Status: RiffleShufflesAndFiniteFieldPolynomials

This file documents the status of the RiffleShufflesAndFiniteFieldPolynomials roadmap up until `ad61038` (2026-12-15T01:00:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done: monic irreducible polynomials over a finite field and Lyndon words are equinumerous in every degree. Layer 1 is partial: the q-shuffle is defined and its composition law is proved, but the Bayer–Diaconis formula and the quasisymmetric generating polynomial behind it are not. The Gessel–Reutenauer bijection, the Diaconis–McGrath–Pitman theorem and the Layer 4 consequences have not begun.

### Named results

- **Irreducible polynomials versus Lyndon words.** Over a finite domain with q elements, the number of monic irreducible polynomials of degree d equals the number of Lyndon words of length d on q letters ([`Polynomial.ncard_monicIrreduciblesOfDegree_eq_card_isLyndon`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Irreducible/Lyndon.html#Polynomial.ncard_monicIrreduciblesOfDegree_eq_card_isLyndon)). This is the numerical bridge on which the Diaconis–McGrath–Pitman theorem rests.
- **Shuffles compose by multiplying the number of piles.** The convolution of the a-shuffle and the b-shuffle is the ab-shuffle ([`TauCeti.Probability.riffleShuffle_mconv`](https://taucetiproject.org/docs/TauCeti/Probability/RiffleShuffle/Basic.html#TauCeti.Probability.riffleShuffle_mconv)). This is the step that will turn k repeated q-shuffles into a single q^k-shuffle in Layer 4.

### Notable definitions and infrastructure

- **Standardization of a word.** [`Tuple.standardize`](https://taucetiproject.org/docs/TauCeti/Data/Fin/Tuple/Standardize.html#Tuple.standardize) ranks the positions of a word by letter, breaking ties from left to right. Its multiplicativity ([`Tuple.standardize_mul_standardize`](https://taucetiproject.org/docs/TauCeti/Data/Fin/Tuple/Standardize.html#Tuple.standardize_mul_standardize): a product of standardizations is the standardization of a word on the lexicographic product alphabet) is what drives the composition law, and it is also the object the Gessel–Reutenauer bijection will read cycles from.
- **The q-shuffle as a measure.** [`TauCeti.Probability.riffleShuffle`](https://taucetiproject.org/docs/TauCeti/Probability/RiffleShuffle/Basic.html#TauCeti.Probability.riffleShuffle) is the image of the uniform law on words of length n over q letters under standardization. It is a probability measure for q ≠ 0, it is the zero measure for q = 0 and n ≠ 0, and the 1-shuffle is the point mass at the identity.

### Roadmap coverage

Layer 2 (2.1) is done. In Layer 1, 1.3 (the composition law) is done, while 1.1 and 1.2 are open: neither the identity between a standardization class and a fundamental quasisymmetric polynomial nor the Bayer–Diaconis mass formula appears in the tree, and no fundamental quasisymmetric polynomial or descent set of the kind 1.1 uses is defined there. The tree does have monomial quasisymmetric polynomials and permutation descent counts. Layers 3 and 4 are untouched: the tree has nothing for the Gessel–Reutenauer bijection, the Chen–Fox–Lyndon comparison, the Diaconis–McGrath–Pitman theorem, the fixed-point expectation or the separation bound. Their combinatorial inputs are present, though: Lyndon words, [the Chen–Fox–Lyndon factorization](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/CFLFactorization.html#List.existsUnique_isCFLFactorization), uniqueness of the Lyndon rotation of a primitive necklace, and the bound of total variation by separation distance.

## The frontier

- **The Bayer–Diaconis formula (1.2).** Prove that a q-shuffle gives w the mass C(q + n − 1 − des(w⁻¹), n)/qⁿ. The route goes through 1.1, which needs the fundamental quasisymmetric polynomials of SymmetricFunctions 5.1. The tree does not have these, so they must first be copied in or supplied. The counting argument itself (weakly increasing maps with forced strict steps, counted by multichoose) needs only Mathlib.
- **The Gessel–Reutenauer bijection (3.1).** Build the bijection from words to multisets of Lyndon words that matches cycle lengths of the standardization with Lyndon word lengths. Standardization and the necklace lemmas it needs are now in place, so it depends only on work already in the tree.
- **The Diaconis–McGrath–Pitman theorem (3.3).** Once 3.1 is in, this is a multichoose count on both sides joined by the Layer 2 identity. The polynomial side uses unique factorization and the parametrisation of monic polynomials by their coefficients, which is already in the tree.
- **Chen–Fox–Lyndon lengths (3.2) and fixed points (4.1).** Both are short corollaries of 3.1. 3.2 adds the existing Chen–Fox–Lyndon uniqueness theorem; 4.1 adds a removal-of-letters count.
- **Separation and total variation after k shuffles (4.2).** This needs 1.2 and the composition law. The composition law is done, so 1.2 is the blocker.
