<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartIII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 2","remaining":"uniform F_p point bound and large-prime half of the Ekedahl sieve; all orbit counts (2.2-2.11, 2.17-2.22); monic tails in degree 3+; binary-form sieves; hypersurface densities","state":"partial"}],"readme_sha":"e211963d697ebdb28944e462589c34d3e5974acd1239fddaee3e4c8c57edc7a1","roadmap":"ArithmeticStatisticsPartIII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ArithmeticStatisticsPartIII

This file documents the status of the ArithmeticStatisticsPartIII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has one layer, Layer 2, and it is partial. Most of the groundwork for the §2.1 geometric sieve is in, as are the first polynomial-discriminant tails in §§2.12–2.13. No headline count has begun: not the full Ekedahl sieve, the cubic and quartic counts, the general monic tail or the hypersurface densities.

### Named results

- **The small-prime geometric sieve** — integer points a of a dilated bounded region rB, paired with primes M < p ≤ r for which a reduces into a residue set of size at most C₀·p^{n−k}, number at most C·r^n/(M^{k−1} log M) when k ≥ 2. The residue-set bound is still a hypothesis ([`exists_ncard_pairs_reduction_mem_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometricSieve/SmallPrimes.html#TauCeti.GeometricSieve.exists_ncard_pairs_reduction_mem_le)).
- **Lattice points on a subvariety in a dilated region** — if the coordinate ring over ℚ of an affine zero locus has Krull dimension at most d, its integer points in rB number O(r^d) for r ≥ 1 ([`exists_ncard_intCast_mem_smul_zeroLocus_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometricSieve/LatticePoints.html#TauCeti.GeometricSieve.exists_ncard_intCast_mem_smul_zeroLocus_le)).
- **The gradient criterion for strong divisibility** — when p is a non-zero-divisor, p² divides f at every point congruent to a modulo p exactly when p² divides f(a) and p divides every partial derivative of f at a ([`stronglyDvdAt_sq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/StronglyDvd.html#MvPolynomial.stronglyDvdAt_sq_iff)).
- **The monic rational root bound** — among monic integer polynomials of degree n with |aᵢ| < X^i, at most 3^n(n+2)X^{D−n+1} log X have a rational root, where D = n(n+1)/2 ([`ncard_monicWeightedBox_rat_root_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/MonicWeightedBox/RationalRoot.html#TauCeti.ncard_monicWeightedBox_rat_root_le)).
- **The degree-two summed square-divisor tail** — over monic quadratics x² + ax + b with |a| < X and |b| < X², the squarefree m > M with m² dividing a nonzero discriminant number at most 72X³/(M+1) + 12X² in total. This beats the general target's X^{3+ε}/√M shape ([`sum_squareDivisorMultiplicity_monicWeightedBox_two_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/MonicWeightedBox/QuadraticTail.html#TauCeti.sum_squareDivisorMultiplicity_monicWeightedBox_two_le)).

### Notable definitions and infrastructure

- **Strong and weak divisibility of polynomial values** — these split values divisible by p² into the part the codimension-two sieve controls and the part needing height-lowering ([`StronglyDvdAt`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/StronglyDvd.html#MvPolynomial.StronglyDvdAt), [`WeaklyDvdAt`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/StronglyDvd.html#MvPolynomial.WeaklyDvdAt)).
- **The square-divisor multiplicity** — it counts the squarefree m > M with m² dividing a nonzero invariant. The summed tails of §§2.12–2.16 bound this count, not the union of bad loci ([`squareDivisorMultiplicity`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SquareDivisorTail.html#TauCeti.squareDivisorMultiplicity)).
- **The generic binary cubic and quartic discriminants** — as integer polynomials they are primitive and coprime to their derivative in the last coefficient over fields where 2 and 3 are nonzero. These are the inputs for codimension-two discriminant loci ([`discPoly`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/DiscriminantLocus.html#TauCeti.BinaryQuartic.discPoly)).

### Roadmap coverage

Layer 2 is partial, with progress in three sections.

- **§2.1** has the Chebyshev bounds for prime sums (all three parts), lattice points on a subvariety, the small-prime sieve with its residue-set bound taken as a hypothesis, and strong and weak divisibility with the gradient criterion. It also has parts (a) and (b) of the discriminant-loci target. Missing: the uniform 𝔽_p-point bound for subschemes, the large-prime sieve, the quantitative Ekedahl sieve, the codimension-two consequence for the discriminant loci and the p²-local density bound.
- **§2.12** has the square-divisor tail, but not weighted κ-acceptability.
- **§2.13** has the rational root bound and the degree-two summed tail, which implies the degree-two weak tail. The tails in degree three and higher, and the fixed-modulus sieve, are missing.
- **Untouched**, as far as the supplied evidence shows: the orbit counts (§§2.2–2.11, 2.17–2.22), the invariant criterion and binary-form sieves (§§2.14–2.16) and the hypersurface densities (§2.23).

## The frontier

- **Uniform bound for points of a subscheme modulo p** — #Y(𝔽_p) ≤ C·p^{n−k} for large p. With it, the small-prime sieve applies to actual subschemes. It needs the dimension-theory and finite-presentation spreading interfaces from SchemeAndStackFoundations §§0.7 and 0.9.
- **Large-prime sieve and the quantitative Ekedahl sieve** — the O(r^{n−k+1}) bound for primes p > r is still needed. The three-term assembly is then short, and it has the same prerequisites as the item above.
- **Codimension-two discriminant loci and the p² local density** — the coprimality inputs are proved. What remains is part (b) of "strong divisibility lies on a codimension two locus" and the uniform O(p^{2n−2}) count of residues where the discriminant vanishes mod p², which also needs the 𝔽_p-point bound.
- **Monic summed tail in degree n ≥ 3** — this needs the monic strong and weak tails of §2.13. The divisor-sum bound, the rational-root bound and the degree-two case are in place.
- **Real quartic orbits and fundamental sets (§2.2)** — this is the entry point to the quartic and cubic counts, and none of it appears in the evidence so far.
