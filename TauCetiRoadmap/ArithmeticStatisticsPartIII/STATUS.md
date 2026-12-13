<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartIII","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 2","remaining":"large-prime and assembled Ekedahl sieve; p² local density; orbit counts (2.2-2.11, 2.17-2.22); monic tails in degree 3+; binary-form sieves; hypersurface densities","state":"partial"}],"readme_sha":"76afc2ab8eb9ca606159a997f6f1f65858eb5bd3c5cc43ce7d778afe861a979b","roadmap":"ArithmeticStatisticsPartIII","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: ArithmeticStatisticsPartIII

This file documents the status of the ArithmeticStatisticsPartIII roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has one layer, Layer 2, and it is partial. The §2.1 sieve groundwork is nearly complete: the small-prime estimate, the lattice-point bound and the uniform 𝔽_p-point bound are proved. The large-prime half and the assembled Ekedahl sieve have not landed. The first polynomial-discriminant tails of §§2.12–2.13 are in. No orbit count, binary-form sieve or hypersurface density has begun.

### Named results

- **The uniform bound for points of a subscheme modulo p** — a closed subscheme of 𝔸ⁿ over ℤ of codimension at least k has O(p^{n−k}) points over 𝔽_p, uniformly in large primes p. A variant needs only that the generic fibre over ℚ be small ([`exists_ncard_zmod_points_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometricSieve/PointsModPrime.html#TauCeti.GeometricSieve.exists_ncard_zmod_points_le), [`exists_ncard_zmod_points_le_of_ringKrullDim_map_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometricSieve/PointsModPrime.html#TauCeti.GeometricSieve.exists_ncard_zmod_points_le_of_ringKrullDim_map_le)).
- **The small-prime geometric sieve** — integer points a of a dilated bounded region rB, paired with primes M < p ≤ r for which a reduces into a residue set of size at most C₀·p^{n−k}, number at most C·r^n/(M^{k−1} log M) when k ≥ 2. The residue-set bound is a hypothesis; the 𝔽_p-point bound supplies it, but no theorem yet combines them ([`exists_ncard_pairs_reduction_mem_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometricSieve/SmallPrimes.html#TauCeti.GeometricSieve.exists_ncard_pairs_reduction_mem_le)).
- **Lattice points on a subvariety in a dilated region** — if the coordinate ring over ℚ of an affine zero locus has Krull dimension at most d, its integer points in rB number O(r^d) for r ≥ 1 ([`exists_ncard_intCast_mem_smul_zeroLocus_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometricSieve/LatticePoints.html#TauCeti.GeometricSieve.exists_ncard_intCast_mem_smul_zeroLocus_le)).
- **The monic rational root bound** — among monic integer polynomials of degree n with |aᵢ| < X^i, at most 3^n(n+2)X^{D−n+1} log X have a rational root, where D = n(n+1)/2 ([`ncard_monicWeightedBox_rat_root_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/MonicWeightedBox/RationalRoot.html#TauCeti.ncard_monicWeightedBox_rat_root_le)).
- **The degree-two summed square-divisor tail** — over monic quadratics x² + ax + b with |a| < X and |b| < X², the squarefree m > M with m² dividing a nonzero discriminant number at most 72X³/(M+1) + 12X² in total, better than the general target's X^{3+ε}/√M ([`sum_squareDivisorMultiplicity_monicWeightedBox_two_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/MonicWeightedBox/QuadraticTail.html#TauCeti.sum_squareDivisorMultiplicity_monicWeightedBox_two_le)).

### Notable definitions and infrastructure

- **Strong and weak divisibility of polynomial values, with the gradient criterion** — they split values divisible by p² into the part the codimension-two sieve controls and the part needing height-lowering. Strong divisibility by p² holds exactly when p² divides the value and p divides every partial derivative ([`StronglyDvdAt`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/StronglyDvd.html#MvPolynomial.StronglyDvdAt), [`stronglyDvdAt_sq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/StronglyDvd.html#MvPolynomial.stronglyDvdAt_sq_iff)).
- **Dimension drop in the generic fibre over a Jacobson domain** — over a Jacobson domain that is not a field, such as ℤ, the generic fibre of an affine scheme has smaller dimension than the scheme. This carries dimension bounds from ℚ to 𝔽_p ([`ringKrullDim_quotient_map_map_algebraMap_add_one_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/KrullDimension/GenericFiber.html#TauCeti.ringKrullDim_quotient_map_map_algebraMap_add_one_le)).
- **The square-divisor multiplicity and the generic discriminants** — the first counts the squarefree m > M with m² dividing a nonzero invariant that the summed tails of §§2.12–2.16 bound. The binary cubic and quartic discriminants, written as integer polynomials, are primitive and coprime to their derivative in the last coefficient ([`squareDivisorMultiplicity`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SquareDivisorTail.html#TauCeti.squareDivisorMultiplicity), [`discPoly`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/DiscriminantLocus.html#TauCeti.BinaryQuartic.discPoly)).

### Roadmap coverage

Layer 2 is partial. **§2.1** has the Chebyshev prime-sum bounds, lattice points on a subvariety, the uniform 𝔽_p-point bound, the small-prime sieve with its residue-set hypothesis, strong and weak divisibility with the gradient criterion, part (a) of the codimension-two statement, and parts (a) and (b) of the discriminant-loci target. Still missing from §2.1 are the large-prime sieve, the quantitative Ekedahl sieve, part (b) of the codimension-two statement and the p² local density bound. **§2.12** has the square-divisor tail but not weighted κ-acceptability. **§2.13** has the rational root bound and the degree-two summed tail; the tails in degree three and higher and the fixed-modulus sieve are missing. The tree index has nothing for the orbit counts (§§2.2–2.11, 2.17–2.22), the invariant criterion and binary-form sieves (§§2.14–2.16) or the hypersurface densities (§2.23).

## The frontier

- **Large-prime sieve and the quantitative Ekedahl sieve** — the O(r^{n−k+1}) bound for primes p > r is what remains. The small-prime half can now be applied to actual subschemes, and the assembly should then be short.
- **The p² local density and codimension-two discriminant loci** — the uniform O(p^{2n−2}) count of residues where a primitive f, coprime to ∂f/∂xₙ, vanishes modulo p², and part (b) of "strong divisibility lies on a codimension two locus". The coprimality inputs and the 𝔽_p-point bound are both in place.
- **Monic summed tail in degree n ≥ 3** — this needs the monic strong and weak tails of §2.13. The divisor-sum bound, the rational root bound and the degree-two case are in place.
- **Real quartic orbits and fundamental sets (§2.2)** — the entry point to the quartic and cubic counts. Quartic invariants, their height and the projective action exist, but no real root types, stabilizers or fundamental sets.
