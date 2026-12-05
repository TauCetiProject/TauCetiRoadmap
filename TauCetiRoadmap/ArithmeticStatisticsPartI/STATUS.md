<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartI","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"elliptic invariant families, quadratic twist models, acceptable weights, lambda_n(p) and its Euler product, and sections 0.6-0.11, 0.13-0.22 and 0.24","state":"partial"}],"readme_sha":"174ce2488731c91580609fbb3179af76b7896b722b5f166e137bf42cdf4ea498","roadmap":"ArithmeticStatisticsPartI","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ArithmeticStatisticsPartI

This file documents the status of the ArithmeticStatisticsPartI roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Everything sits in Layer 0, and it is partial. The counting framework (§0.1), the binary-quartic eligibility theorem (§0.3) and Northcott for the squareclass height (§0.5) are proved. The local discriminant formulas (§0.12, §0.23) are partly done. Elliptic invariant families, quadratic twist models, acceptable weights and most of the later sections have nothing recorded yet.

### Named results

- **Bhargava–Shankar's eligibility theorem** — an integer pair (I, J) is the invariant pair of an integral binary quartic form, irreducible or not, exactly when it satisfies the congruences modulo 9 and 27 ([`isEligible_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/Eligible.html#TauCeti.BinaryQuartic.isEligible_iff)). Equivalently, its residues form one of nine pairs ([`isEligible_iff_mem_eligibleResidues`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/Eligible.html#TauCeti.BinaryQuartic.isEligible_iff_mem_eligibleResidues)).
- **Northcott for the squareclass height** — a number field has only finitely many squareclasses whose odd-valuation primes have norm product at most any given bound ([`instNorthcottHeightRingOfIntegers`](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Height.html#TauCeti.SquareClassGroup.instNorthcottHeightRingOfIntegers)). The general form ([`northcott_height`](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Height.html#TauCeti.SquareClassGroup.northcott_height)) only needs finite residue rings and a finite Selmer group K(∅, 2).
- **The local maximal-order proportion** — for every prime p and n ≥ 2, exactly the proportion 1 − 1/p² of monic degree-n polynomials modulo p² are p-maximal ([`pMaximalProportion_eq_one_sub_one_div_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/PMaximal.html#TauCeti.pMaximalProportion_eq_one_sub_one_div_sq)).
- **The unit-discriminant proportion** — for n ≥ 2, the discriminant of a monic polynomial over ℤ_p is prime to p in the proportion 1 − 1/p ([`monicProportion_zero_eq_one_sub_one_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/Monic.html#TauCeti.monicProportion_zero_eq_one_sub_one_div)).
- **Stickelberger's congruence** — the discriminant of an integral binary form is 0 or 1 modulo 4, also when the leading coefficient vanishes ([`formDiscr_emod_four_eq_zero_or_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/Stickelberger.html#Polynomial.formDiscr_emod_four_eq_zero_or_one)).

### Notable definitions and infrastructure

- **Arithmetic families and relative density.** An [arithmetic family](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Basic.html#TauCeti.ArithmeticFamily) is a type of classes with a Northcott height. It has inclusive, strict and weighted counts, pullbacks with fibre multiplicities, and descent to quotients. On it, [relative density](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Density.html#TauCeti.ArithmeticFamily.HasDensity) does not depend on the cutoff convention, survives rescaling of the height and multiplies in towers. Every later count in the roadmap is stated in these terms.
- **Local specifications.** [`LocalConditions`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalConditions.html#TauCeti.LocalConditions) cuts subfamilies out by conditions at places. It provides local densities, regularity (boundaries of measure zero) and largeness relative to bad loci, which is the input sieve arguments need.
- **The p-maximality predicate.** [`IsPMaximal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/PMaximal.html#TauCeti.Polynomial.IsPMaximal) means lying in no ideal (p², pu, u²). It comes with a [Dedekind-type criterion](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/PMaximal.html#TauCeti.Polynomial.isPMaximal_sq_mul_add_C_mul_iff) for E²D + pS, which is what turns the maximal-order count into a count of coprime pairs over 𝔽_p.

### Roadmap coverage

Layer 0 is the only layer, and it is partial. Done: §0.1. Mostly done: §0.3, where eligibility, the invariants and both GL₂ actions are proved but the quartic families themselves are not recorded. Partial: §0.2, which has local specifications but not the congruence weights and acceptable presentations. Also partial: §0.5, which has the squareclass height and Northcott but no twist models or twist family. §0.12 and §0.23 are partial too, with the p-maximal and unit-discriminant proportions and Stickelberger but not λ_n(p), coefficient boxes or the binary local proportions. Nothing is recorded for §0.4, §0.6–§0.11, §0.13–§0.22 or §0.24. This is the roadmap's first report and it surveys only recent work, so earlier Tau Ceti code may already supply some targets in those sections; that is not established here.

## The frontier

- **The proportion λ_n(p) and its Euler product** — the valuation-one proportion ν₁ still has to be computed, along with the convergence and positivity of ∏_p λ_n(p), its value 4/π² at n = 2 and its large-n limit. The unit-discriminant case and Stickelberger's congruence, which supplies the factor ½ at 2, are already in place.
- **Elliptic invariant families (§0.4)** — the family of minimal short Weierstrass equations ordered by max(4|A|³, 27B²) still has to be built, with its invariant map to (−3A, −27B), which now lands in the eligible pairs, and with largeness. The minimal model comes from the EllipticCurves supplier.
- **Quadratic twists (§0.5)** — twist models E^(u), the twist family ordered by the squareclass height, and the normalisation over ℚ under which the class of a squarefree n has height |n|.
- **Acceptable weights (§0.2)** — `CongruenceWeight` and `CongruenceConditions` with local masses, the squarefree presentation and closure under products.
- **The later sections** — discriminant-ordered fields, squarefree polynomials over finite fields, and the finiteness of isomorphism classes of abelian varieties over a finite field that AbelianVarietiesOverFiniteFields consumes. The supplied material does not say whether any of these is already provided elsewhere.
