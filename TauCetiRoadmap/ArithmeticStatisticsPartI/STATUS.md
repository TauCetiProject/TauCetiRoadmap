<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartI","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.3 form height and orbit family, §0.12 odd-prime α_n(p) and κ-acceptable specs, P^1 splitting existence, and §0.11, §0.13-§0.22","state":"partial"}],"readme_sha":"d9d9f6b1f955622a569b434be0e1650c45e6ccb5a403bddcdbf1b8f846b9079d","roadmap":"ArithmeticStatisticsPartI","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: ArithmeticStatisticsPartI

This file documents the status of the ArithmeticStatisticsPartI roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is the only layer, and it is partial. All three of the README's main theorems are proved: binary-quartic eligibility, Northcott for the squareclass height, and the monic local densities with their Euler products. The elliptic invariant families of §0.4 and the squarefree denominators of §0.6 are now done. Still partial are the quartic orbit family, the binary local proportions away from 2, and the splitting of bundles on ℙ¹. Nothing was found for §0.11 or for §0.13–§0.22.

### Named results

- **Bhargava–Shankar's eligibility theorem** — an integer pair (I, J) is the invariant pair of an integral binary quartic form exactly when it satisfies the congruences modulo 9 and 27 ([`isEligible_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/Eligible.html#TauCeti.BinaryQuartic.isEligible_iff)).
- **Northcott for the squareclass height** — a number field has only finitely many squareclasses of bounded height, the height being the product of the norms of the primes where the class has odd valuation ([`instNorthcottHeightRingOfIntegers`](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Height/Basic.html#TauCeti.SquareClassGroup.instNorthcottHeightRingOfIntegers)).
- **The monic Euler products** — in every degree the product λ_n of the local factors converges to a [positive value](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/EulerProduct.html#TauCeti.monicEulerProduct_pos). It [equals 4/π² in degree two](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/EulerProduct.html#TauCeti.monicEulerProduct_two) and [tends to ½∏_{p odd}(1 − (3p − 1)/(p²(p + 1)))](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/EulerProduct.html#TauCeti.tendsto_monicEulerProduct) as n grows.
- **The local maximal-order proportion** — for every prime p and n ≥ 2, monic degree-n polynomials are p-maximal in exactly the proportion 1 − 1/p² ([`pMaximalProportion_eq_one_sub_one_div_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/PMaximal.html#TauCeti.pMaximalProportion_eq_one_sub_one_div_sq)).
- **All elliptic curves over ℚ form a large family** — at almost every prime p, each pair (I, J) ∈ ℤ_p² with p² ∤ 4I³ − J² is a p-adic limit of invariant pairs of curves ([`isLarge_univ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/EllipticCurve/Large.html#TauCeti.EllipticFamily.isLarge_univ)). With it, Bhargava–Shankar's theorem for large families contains their average over all curves.

### Notable definitions and infrastructure

- **Arithmetic families and relative density.** An [arithmetic family](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Basic.html#TauCeti.ArithmeticFamily) is a type of classes with a Northcott height. Its counts and [relative densities](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Density.html#TauCeti.ArithmeticFamily.HasDensity) do not depend on the cutoff convention.
- **Congruence conditions on coefficient lattices.** A [presentation](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/Congruence/Conditions.html#TauCeti.CongruenceConditions) of a function on ℤⁿ by local factors at the primes carries local masses, acceptability and the tail bound. Together with the elliptic [congruence families F_Σ](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/EllipticCurve/Large.html#TauCeti.EllipticFamily.congruenceFamily), it supplies the local conditions that later parts sieve with.
- **Stabilizer weights.** The [weight](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Orbit/Mass.html#MulAction.orbitRel.Quotient.stabilizerWeight) 1/#Stab of an orbit satisfies the mass formula Σ w = #V/#Γ. [Weighted and unweighted orbit counts agree asymptotically](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Orbit.html#TauCeti.ArithmeticFamily.weightedOrbitCount_isEquivalent_count_iff) exactly when orbits with nontrivial stabilizer have density zero.

### Roadmap coverage

Layer 0 is the only layer, and it is partial.

- **Done.** §0.1, §0.2, §0.5, §0.7, §0.9, §0.23 and §0.24, as before. §0.4 is now complete: largeness, F_Σ, the semistable and B = 0 examples, and the [eligible-pair family](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/EligiblePair.html#TauCeti.BinaryQuartic.eligibleFamily) with its pullback to curves. §0.6 is now complete too: the squarefree indicator as a Möbius sum ([`coe_zeta_mul_dilateSq_moebius_apply`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/Moebius.html#ArithmeticFunction.coe_zeta_mul_dilateSq_moebius_apply)), squarefree counts in residue classes with an explicit uniform error, and [half density](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Squarefree.html#TauCeti.SquarefreeFamily.hasDensity_evenParityClasses) of Burungale–Tian's classes 1, 2, 3 mod 8.
- **Mostly done.** §0.3 lacks the height H(f) on integral forms and the GL₂(ℤ)-orbit family of quartics. In §0.10, the standalone minors and CRT lemmas for primitive vectors were not found by name.
- **Partial.** In §0.8, no content-map adapter was found. In §0.12, [α_n(p)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/Binary.html#TauCeti.binaryLocalProportion) is defined but evaluated only at p = 2, and the strong/weak square-divisibility loci and κ-acceptable specifications were not found. For rank-two bundles on ℙ¹, uniqueness of the splitting type is proved, but existence is not.
- **Nothing found.** §0.11 and §0.13–§0.22.

## The frontier

- **Binary local proportions at odd primes (§0.12)**: α_n(p) has its definition, lift lemma and values at 2, but no odd-prime values, so the roadmap's check that quartics at 3 have density 176/243 is open. The strong/weak square-divisibility loci and κ-acceptable monic specifications are also still missing.
- **Quartic orbit families (§0.3)**: the height H(f) = H(I(f), J(f)) on integral forms and the Northcott family of GL₂(ℤ)-classes of irreducible forms, with the null cone excluded. Northcott here rests on reduction theory.
- **Splitting of rank-two bundles on ℙ¹**: existence of the largest twist with a nonzero section remains. That needs generation after a sufficiently positive twist, and the bundle probabilities of §0.17 depend on it.
- **Exact quadratic function-field slices (§0.11)**: the squarefree polynomials of a given degree up to squareclass, as a family of quadratic function fields. Nothing has landed; the squarefree counts of §0.9 are in place.
- **Hypersurface and hyperelliptic model families (§0.13–§0.14)**: the heights on coefficient vectors and their Northcott property. No declarations were found.
