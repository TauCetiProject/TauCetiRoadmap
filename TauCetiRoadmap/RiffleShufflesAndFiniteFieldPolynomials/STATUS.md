<!--tauceti-status:v1 {"roadmap":"RiffleShufflesAndFiniteFieldPolynomials","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"6f7f34354db6fdf633f6f1ef9e222213e62c766a9aaa7f955a208faf493f3b7d","roadmap":"RiffleShufflesAndFiniteFieldPolynomials","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: RiffleShufflesAndFiniteFieldPolynomials

This file documents the status of the RiffleShufflesAndFiniteFieldPolynomials roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone of the roadmap is proved, including the summit, the Diaconis–McGrath–Pitman theorem, and both consequences for fixed points and mixing. All four layers are done. What remains lies beyond the README's milestones: its numerical checks and the topics it explicitly sets aside.

### Named results

- **The Diaconis–McGrath–Pitman theorem** — over a finite field with q elements, the cycle type of a q-shuffle of n cards, fixed points included, has the same law as the multiset of irreducible factor degrees of a uniformly random monic polynomial of degree n ([`TauCeti.Probability.riffleShuffle_partition_eq_factorDegrees`](https://taucetiproject.org/docs/TauCeti/Probability/RiffleShuffle/FactorDegrees.html#TauCeti.Probability.riffleShuffle_partition_eq_factorDegrees)).
- **The Gessel–Reutenauer bijection** — words of length n correspond to multisets of Lyndon words of total length n, preserving letter counts and sending the cycle lengths of the standardization to the Lyndon lengths ([`TauCeti.exists_equiv_lyndonMultiset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/GesselReutenauer.html#TauCeti.exists_equiv_lyndonMultiset)).
- **The Bayer–Diaconis formula** — a q-shuffle of n cards is the permutation w with probability C(q + n − 1 − d, n)/qⁿ, where d is the number of descents of w⁻¹ ([`TauCeti.Probability.riffleShuffle_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/RiffleShuffle/BayerDiaconis.html#TauCeti.Probability.riffleShuffle_singleton)).
- **Separation and total variation after k shuffles** — after k q-shuffles every permutation has probability at least ∏_{i<n}(1 − i/q^k)/n!, the reversal attains it, and the distance to uniform is at most n(n − 1)/(2q^k) ([`TauCeti.Probability.mconvolutionPower_riffleShuffle_bounds`](https://taucetiproject.org/docs/TauCeti/Probability/RiffleShuffle/Separation.html#TauCeti.Probability.mconvolutionPower_riffleShuffle_bounds)).
- **Expected fixed points of a shuffle** — a q-shuffle of n cards has on average 1 + 1/q + ⋯ + 1/q^(n−1) fixed points, for every q ≥ 1, prime power or not ([`TauCeti.Probability.sum_riffleShuffle_mul_card_fixed`](https://taucetiproject.org/docs/TauCeti/Probability/RiffleShuffle/FixedPoints.html#TauCeti.Probability.sum_riffleShuffle_mul_card_fixed)).

### Notable definitions and infrastructure

- **The q-shuffle as a measure.** [`TauCeti.Probability.riffleShuffle`](https://taucetiproject.org/docs/TauCeti/Probability/RiffleShuffle/Basic.html#TauCeti.Probability.riffleShuffle) is the image of the uniform law on words under [standardization](https://taucetiproject.org/docs/TauCeti/Data/Fin/Tuple/Standardize.html#Tuple.standardize). With this definition every probability in the roadmap becomes a count of words divided by qⁿ.
- **Standardization classes as fundamental quasisymmetric polynomials.** [`TauCeti.sum_prod_X_filter_standardize_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/PPartition/Fundamental.html#TauCeti.sum_prod_X_filter_standardize_eq) identifies the generating polynomial of the words with standardization w. Its counting shadow, through P-partitions of a labelled chain, gives the Bayer–Diaconis formula.
- **Multisets of Lyndon words.** [`TauCeti.LyndonMultiset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/CFLFactorization.html#TauCeti.LyndonMultiset) is the common target of the Gessel–Reutenauer bijection and the Chen–Fox–Lyndon factorization. Fixed points become one-letter factors there, which is how the expectation in 4.1 is counted.

### Roadmap coverage

All four layers are done. Layer 1 has the generating polynomial of a standardization class (1.1), the Bayer–Diaconis formula (1.2) and the composition law [`TauCeti.Probability.riffleShuffle_mconv`](https://taucetiproject.org/docs/TauCeti/Probability/RiffleShuffle/Basic.html#TauCeti.Probability.riffleShuffle_mconv) (1.3). Layer 2 has [the equality of the numbers of monic irreducible polynomials and of Lyndon words](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Irreducible/Lyndon.html#Polynomial.ncard_monicIrreduciblesOfDegree_eq_card_isLyndon) (2.1). Layer 3 has the Gessel–Reutenauer bijection, [the Chen–Fox–Lyndon comparison](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/GesselReutenauer.html#TauCeti.card_partition_standardize_eq_card_isCFLFactorization_map_length) and the Diaconis–McGrath–Pitman theorem (3.1–3.3). Layer 4 has the fixed-point expectation and the separation and total-variation bounds (4.1, 4.2). In 4.2 the k-fold shuffle is expressed as [a convolution power that equals the q^k-shuffle](https://taucetiproject.org/docs/TauCeti/Probability/RiffleShuffle/Basic.html#TauCeti.Probability.mconvolutionPower_riffleShuffle). The separation distance of the shuffling walk is [computed exactly](https://taucetiproject.org/docs/TauCeti/Probability/RiffleShuffle/Separation.html#TauCeti.Probability.sepDist_multiplicativeWalk_riffleShuffle).

## The frontier

- **The 52-card numerics.** The README's checks give the exact distance to uniform after seven 2-shuffles of 52 cards, between 0.334 and 0.335, and bracket the separation at k = 11 and 12. The formula and the bound are proved, but the tree index shows no such computation.
- **Biased shuffles as a law.** 1.1 is proved as a polynomial identity. The README reads its value at a probability vector as Stanley's law of a biased shuffle, but the tree has no measure for biased shuffles. Their cycle-structure generating function is explicitly out of scope.
- **Beyond the roadmap's scope.** The README sets aside the Bayer–Diaconis cutoff at (3/2) log₂ n two-shuffles, shuffles followed by a cut, and Stanley's Robinson–Schensted–Knuth shape theorem. The last is blocked because no Robinson–Schensted–Knuth correspondence is available at the pins.
