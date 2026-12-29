<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartI","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.3 quartic orbit families, §0.4 congruence families and largeness, §0.12 alpha_n(p), P^1 splitting existence, and §0.6, §0.11, §0.13-0.22","state":"partial"}],"readme_sha":"d9d9f6b1f955622a569b434be0e1650c45e6ccb5a403bddcdbf1b8f846b9079d","roadmap":"ArithmeticStatisticsPartI","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: ArithmeticStatisticsPartI

This file documents the status of the ArithmeticStatisticsPartI roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Everything sits in Layer 0, which is partial. All three of the README's main theorems are proved: binary-quartic eligibility, Northcott for the squareclass height, and the monic local densities together with their Euler products. The counting framework, local specifications and congruence conditions, squareclasses, number fields ordered by discriminant and the monic local formulas are complete. Quartic orbit families, elliptic congruence families and the binary local proportions are partial. The sections from §0.13 on, apart from the last two, have nothing.

### Named results

- **Bhargava–Shankar's eligibility theorem** — an integer pair (I, J) is the invariant pair of an integral binary quartic form exactly when it satisfies the congruences modulo 9 and 27 ([`isEligible_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/Eligible.html#TauCeti.BinaryQuartic.isEligible_iff)).
- **Northcott for the squareclass height** — a number field has only finitely many squareclasses of bounded height, the height being the product of the norms of the primes where the class has odd valuation ([`instNorthcottHeightRingOfIntegers`](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Height/Basic.html#TauCeti.SquareClassGroup.instNorthcottHeightRingOfIntegers)). Over ℚ the class of a squarefree n [has height |n|](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Height/Rat.html#TauCeti.SquareClassGroup.height_squareClass_intCast).
- **The monic Euler products** — in every degree the product λ_n of the local factors converges to a [positive value](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/EulerProduct.html#TauCeti.monicEulerProduct_pos), since |λ_n(p) − 1| ≤ 4/p². As n grows it [tends to ½∏_{p odd}(1 − (3p − 1)/(p²(p + 1)))](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/EulerProduct.html#TauCeti.tendsto_monicEulerProduct), and in degree two it [equals 4/π²](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/EulerProduct.html#TauCeti.monicEulerProduct_two).
- **The local maximal-order proportion** — for every prime p and n ≥ 2, monic degree-n polynomials are p-maximal in exactly the proportion 1 − 1/p² ([`pMaximalProportion_eq_one_sub_one_div_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/PMaximal.html#TauCeti.pMaximalProportion_eq_one_sub_one_div_sq)).
- **Weighted against unweighted orbit counts** — stabilizer-weighted and ordinary orbit counts are asymptotically equivalent exactly when orbits with nontrivial stabilizer have relative density zero ([`weightedOrbitCount_isEquivalent_count_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Orbit.html#TauCeti.ArithmeticFamily.weightedOrbitCount_isEquivalent_count_iff)).

### Notable definitions and infrastructure

- **Arithmetic families and relative density.** An [arithmetic family](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Basic.html#TauCeti.ArithmeticFamily) is a type of classes with a Northcott height. Its counts and [relative densities](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Density.html#TauCeti.ArithmeticFamily.HasDensity) do not depend on the cutoff convention, and every count in the later parts is stated in these terms.
- **Congruence conditions on coefficient lattices.** A [presentation](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/Congruence/Conditions.html#TauCeti.CongruenceConditions) of a function on ℤⁿ by local factors at the primes carries local masses, acceptability and the tail bound on 1 − localMass. It covers squarefree-value and residue-class conditions and supplies the sieve inputs.
- **Stabilizer weights.** The [weight](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Orbit/Mass.html#MulAction.orbitRel.Quotient.stabilizerWeight) 1/#Stab of an orbit satisfies the mass formula Σ w = #V/#Γ. On integral quartics, PGL₂(ℤ)-orbits are the GL₂(ℤ)-orbits, with the factor two between the two weights made explicit.

### Roadmap coverage

Layer 0 is the only layer, and it is partial.

- **Done.** §0.1, now including the stabilizer-weighted orbit counts. §0.2, now including coefficient-lattice congruence conditions. §0.5, now including the normalisation over ℚ. Also §0.7, §0.9, §0.23, and §0.24, with defect bound, convergence, positivity and large-degree limit.
- **Mostly done.** §0.3 lacks only the integral quartic height on forms and the orbit families themselves. §0.10's standalone minors and CRT lemmas were not found by name.
- **Partial.** §0.4 has the elliptic family, its invariant map and the height normalisation, but no congruence-condition families, largeness or eligible-pair family. §0.8 has maximality at a prime and a [Davenport–Heilbronn criterion](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/Cubic/Maximality.html#Cubic.CubicAlgebra.isMaximalAt_iff_mem_davenportHeilbronnSet), but no content-map adapter was found. §0.12 has both coefficient boxes and the monic and p-maximal proportions, but not the binary proportion α_n(p) or the κ-acceptable specifications. For rank-two bundles on ℙ¹, uniqueness of the splitting type and the maximal-subbundle step are proved, but existence is not.
- **Nothing found.** No declarations were found for §0.6, §0.11 or §0.13–§0.22.

## The frontier

- **Quartic orbit families (§0.3)**: the height H(f) on integral forms and the Northcott family of GL₂(ℤ)-classes of irreducible forms, with the height-zero locus excluded. Northcott here rests on reduction theory. Once the family exists, the weighted-count comparison applies to it, with Bhargava–Shankar's Lemma 2.4 as an explicit hypothesis.
- **Elliptic congruence families (§0.4)**: the p-adic invariant closures, largeness, the families F_Σ, and the theorem that all curves form a large family; also the eligible pairs as a family of their own. Congruence conditions (§0.2) are now available as input.
- **Binary local proportions (§0.12)**: α_n(p) over all coefficient tuples modulo p², and the κ-acceptable monic specifications.
- **Splitting of rank-two bundles on ℙ¹**: what remains is existence of the largest twist with a nonzero section. That needs coherent finiteness and generation after a sufficiently positive twist. The bundle probabilities of §0.17 depend on it.
- **Squarefree integer denominators (§0.6)**: nothing has landed, though its input, the height |n| of squarefree classes over ℚ, is in place.
