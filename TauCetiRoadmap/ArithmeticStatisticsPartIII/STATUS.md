<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartIII","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 2","remaining":"assembled Ekedahl sieve; codim-two loci over ℤ; weighted κ-acceptability; monic tails in degree 3+; orbit counts (2.2-2.11, 2.17-2.22); binary-form sieves; hypersurface densities","state":"partial"}],"readme_sha":"76afc2ab8eb9ca606159a997f6f1f65858eb5bd3c5cc43ce7d778afe861a979b","roadmap":"ArithmeticStatisticsPartIII","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: ArithmeticStatisticsPartIII

This file documents the status of the ArithmeticStatisticsPartIII roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has a single layer, Layer 2, and it is partial. Every ingredient of the §2.1 geometric sieve is now proved: lattice points on a subvariety, the uniform 𝔽_p-point bound, the small-prime and large-prime sieves, and the p² local density. The assembled quantitative Ekedahl sieve has not been stated, and the first polynomial-discriminant tails of §§2.12–2.13 are in. No orbit count, binary-form sieve or hypersurface density has begun.

### Named results

- **The large-prime geometric sieve**: for Y ⊆ 𝔸ⁿ_ℤ of codimension k and bounded B, the pairs (a, p) with a an integer point of rB and p > r a prime modulo which a lands on Y number O(r^{n−k+1}). A variant needs only a small generic fibre ([`exists_finite_and_ncard_pairs_large_prime_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometricSieve/LargePrimes.html#TauCeti.GeometricSieve.exists_finite_and_ncard_pairs_large_prime_le), [`exists_finite_and_ncard_pairs_large_prime_le_of_ringKrullDim_map_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometricSieve/LargePrimes.html#TauCeti.GeometricSieve.exists_finite_and_ncard_pairs_large_prime_le_of_ringKrullDim_map_le)).
- **The small-prime geometric sieve**: pairs (a, p) with M < p ≤ r and a reducing into a residue set of size at most C₀·p^{n−k} number at most C·r^n/(M^{k−1} log M) when k ≥ 2. The residue-set bound is still a hypothesis ([`exists_ncard_pairs_reduction_mem_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometricSieve/SmallPrimes.html#TauCeti.GeometricSieve.exists_ncard_pairs_reduction_mem_le)).
- **The uniform bound for points of a subscheme modulo p**: a closed subscheme of 𝔸ⁿ over ℤ of codimension at least k has O(p^{n−k}) points over 𝔽_p for large p ([`exists_ncard_zmod_points_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometricSieve/PointsModPrime.html#TauCeti.GeometricSieve.exists_ncard_zmod_points_le)).
- **The p² local density**: if f is coprime over ℚ to a partial derivative, the residues modulo p² where f vanishes make up a proportion O(1/p²). It is proved, for every prime p, for the [binary cubic](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/Cubic/DiscriminantDensity.html#TauCeti.Cubic.exists_sq_mul_ncard_discr_eq_zero_le) and [binary quartic](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/DiscriminantDensity.html#TauCeti.BinaryQuartic.exists_sq_mul_ncard_disc_eq_zero_le) discriminants ([`exists_sq_mul_ncard_zmod_sq_points_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometricSieve/SquareDensity.html#TauCeti.GeometricSieve.exists_sq_mul_ncard_zmod_sq_points_le)).
- **The monic rational root bound**: among monic integer polynomials of degree n with |aᵢ| < X^i, at most 3^n(n+2)X^{D−n+1} log X have a rational root, where D = n(n+1)/2 ([`ncard_monicWeightedBox_rat_root_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/MonicWeightedBox/RationalRoot.html#TauCeti.ncard_monicWeightedBox_rat_root_le)).

### Notable definitions and infrastructure

- **Strong and weak divisibility of polynomial values, with the gradient criterion**: strong divisibility by p² holds exactly when p² divides the value and p divides every partial derivative ([`StronglyDvdAt`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/StronglyDvd.html#MvPolynomial.StronglyDvdAt), [`stronglyDvdAt_sq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/StronglyDvd.html#MvPolynomial.stronglyDvdAt_sq_iff)).
- **Dimension bounds through the generic fibre**: over a Jacobson domain that is not a field, such as ℤ, the generic fibre of an affine scheme has smaller dimension than the scheme. Separately, two relatively prime elements of a unique factorization domain cut out codimension at least two. Together these carry dimension bounds from ℚ to 𝔽_p and supply the codimension-two input for the p² density ([`ringKrullDim_quotient_map_map_algebraMap_add_one_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/KrullDimension/GenericFiber.html#TauCeti.ringKrullDim_quotient_map_map_algebraMap_add_one_le), [`ringKrullDim_quotient_span_pair_add_two_le_of_isRelPrime`](https://taucetiproject.org/docs/TauCeti/RingTheory/KrullDimension/Quotient.html#Ideal.ringKrullDim_quotient_span_pair_add_two_le_of_isRelPrime)).
- **The square-divisor multiplicity**: it counts the squarefree m > M with m² dividing a nonzero invariant, which is the quantity the summed tails of §§2.12–2.16 bound ([`squareDivisorMultiplicity`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SquareDivisorTail.html#TauCeti.squareDivisorMultiplicity)).

### Roadmap coverage

Layer 2 is partial.

- **§2.1** has the Chebyshev prime-sum bounds, lattice points on a subvariety, the uniform 𝔽_p-point bound, both halves of the sieve, strong and weak divisibility, part (a) of the codimension-two statement, primitivity and coprimality of the cubic and quartic discriminants, and the p² local density. It still lacks the assembled quantitative Ekedahl sieve. It also lacks the codimension-two statements for V(f, ∂f/∂xₙ) and the discriminant loci, stated as statements about subschemes of 𝔸ⁿ_ℤ; their content over ℚ is proved.
- **§2.12** has the square-divisor tail but not weighted κ-acceptability.
- **§2.13** has the rational root bound and the degree-two summed tail (72X³/(M+1) + 12X²). The strong, weak and summed tails in degree three and higher, and the fixed-modulus sieve, are missing.
- **Not begun**: the tree index has nothing for the orbit counts (§§2.2–2.11, 2.17–2.22), the invariant criterion and binary-form sieves (§§2.14–2.16), or the hypersurface densities (§2.23).

## The frontier

- **The quantitative Ekedahl sieve**: what remains is to feed the 𝔽_p-point bound into the small-prime sieve's residue-set hypothesis and add up the three bounds. Every input is proved.
- **Codimension-two loci over ℤ**: part (b) of "strong divisibility lies on a codimension two locus" and part (c) of the discriminant-loci target, as statements about subschemes of 𝔸ⁿ_ℤ. These are needed to apply the assembled sieve to Y_f. The generic-fibre half is already proved.
- **Monic summed tail in degree n ≥ 3**: this needs the monic strong and weak tails of §2.13. The degree-two case is in place.
- **Weighted κ-acceptability (§2.12)**: this extends Part I's κ-acceptable specifications to [0,1]-valued weights and to κ = 0, 1. The fixed-modulus monic sieve needs it.
- **Real quartic orbits and fundamental sets (§2.2)**: this is the entry point to the quartic and cubic orbit counts. No real root types, stabilizers or fundamental sets exist yet.
