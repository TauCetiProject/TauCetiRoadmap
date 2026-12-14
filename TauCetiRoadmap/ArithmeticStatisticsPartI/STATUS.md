<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartI","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"lambda_n for n\u003e=3, elliptic congruence families and largeness, CongruenceConditions, binary alpha_n(p), and sections 0.6, 0.11, 0.13-0.22","state":"partial"}],"readme_sha":"d9d9f6b1f955622a569b434be0e1650c45e6ccb5a403bddcdbf1b8f846b9079d","roadmap":"ArithmeticStatisticsPartI","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: ArithmeticStatisticsPartI

This file documents the status of the ArithmeticStatisticsPartI roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Everything sits in Layer 0, which is partial. All three of the README's main theorems are now in: binary-quartic eligibility, Northcott for the squareclass height, and the monic local densities, including the quadratic Euler product 4/π². The counting framework, number fields ordered by discriminant and the monic discriminant formulas are complete. Elliptic invariant families, congruence conditions and the higher-degree Euler products are partial. The later sections have almost nothing.

### Named results

- **Bhargava–Shankar's eligibility theorem**: an integer pair (I, J) is the invariant pair of an integral binary quartic form exactly when it satisfies the congruences modulo 9 and 27 ([`isEligible_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/Eligible.html#TauCeti.BinaryQuartic.isEligible_iff)).
- **Northcott for the squareclass height**: a number field has only finitely many squareclasses of bounded height, the height being the product of the norms of the primes where the class has odd valuation ([`instNorthcottHeightRingOfIntegers`](https://taucetiproject.org/docs/TauCeti/FieldTheory/SquareClassGroup/Height.html#TauCeti.SquareClassGroup.instNorthcottHeightRingOfIntegers)).
- **The local maximal-order proportion**: for every prime p and n ≥ 2, exactly the proportion 1 − 1/p² of monic degree-n polynomials modulo p² are p-maximal ([`pMaximalProportion_eq_one_sub_one_div_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/PMaximal.html#TauCeti.pMaximalProportion_eq_one_sub_one_div_sq)).
- **The valuation-one discriminant proportion**: for odd p and n ≥ 3, the discriminant has valuation exactly one in the proportion (1 − 1/p)²(1 − (−p)^(2−n))/(p + 1) ([`monicProportion_one_eq_of_three_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/ValuationOne.html#TauCeti.monicProportion_one_eq_of_three_le)). Earlier results give 1 − 1/p for the unit-discriminant proportion, zero at p = 2 by Stickelberger's congruence, and the quadratic case.
- **The quadratic Euler product**: the local factors λ₂(p), which are ½ at 2 and 1 − 1/p² at odd primes, multiply to 4/π² ([`monicEulerProduct_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalDiscriminant/EulerProduct.html#TauCeti.monicEulerProduct_two)).

### Notable definitions and infrastructure

- **Arithmetic families and relative density.** An [arithmetic family](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Basic.html#TauCeti.ArithmeticFamily) is a type of classes with a Northcott height. It carries counts and [relative densities](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/Density.html#TauCeti.ArithmeticFamily.HasDensity) that do not depend on the cutoff convention, and every count in the later parts is stated in these terms. [Local specifications](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/LocalConditions.html#TauCeti.LocalConditions) and [congruence weights](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/CongruenceWeight.html#TauCeti.CongruenceWeight) cut out subfamilies and supply the sieve inputs.
- **The family of elliptic curves over ℚ.** The [family](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/EllipticCurve.html#TauCeti.EllipticFamily.family) has one minimal-pair equation y² = x³ + Ax + B for each ℚ-isomorphism class, ordered by max(4|A|³, 27B²). Its [invariant map](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/ArithmeticFamily/EllipticCurve.html#TauCeti.EllipticFamily.Carrier.invariants) (−3A, −27B) is injective and lands in the eligible quartic pairs. It rescales the height by exactly 27/4.
- **Number fields ordered by discriminant.** The [embedded](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/NumberFieldFamily.html#TauCeti.NumberFieldFamily.embeddedFamily) and [isomorphism-class](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/NumberFieldFamily.html#TauCeti.NumberFieldFamily.isoFamily) families are related by the weight [n/#Aut(K)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/NumberFieldFamily.html#TauCeti.NumberFieldFamily.count_ofDegree).

### Roadmap coverage

Layer 0 is the only layer, and it is partial.

- **Done.** These sections are done: §0.1; §0.7; §0.9, with [q^n − q^(n−1) squarefree monic polynomials](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Monic/Squarefree.html#Polynomial.ncard_monicSquarefreePolysOfDegree); and §0.23, with Stickelberger's congruence and ν₀, ν₁ in every degree.
- **Mostly done.** §0.3 lacks only the quartic families themselves. §0.5 lacks the normalisation over ℚ, where a squarefree n has height |n|. §0.10 has forms, Veronese vectors, local densities, their multiplicativity, and first and [second moments](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/FormDensity/SecondMoment.html#TauCeti.FormDensity.sum_localDensity_sub_one_sq_div_card_primitiveVectors_le_zmod_prime_pow), but its standalone minors and CRT lemmas were not found by name.
- **Partial.**
  - §0.2 lacks the coefficient-lattice `CongruenceConditions` with local masses.
  - §0.4 has the family, the invariant map and the height normalisation. Congruence-condition families, largeness and the eligible-pair family are missing.
  - §0.8 has maximality at a prime and a [Davenport–Heilbronn criterion](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/CubicMaximality.html#Cubic.CubicAlgebra.isMaximalAt_iff_mem_davenportHeilbronnSet) for cubic rings, but no content-map adapter was found.
  - §0.12 has both coefficient boxes, including the [weighted monic box](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/MonicWeightedBox/Basic.html#TauCeti.monicWeightedBox), the universal binary discriminant and the monic and p-maximal proportions. The binary proportion α_n(p) and κ-acceptable specifications were not found.
  - §0.24 has only n = 2.
  - The ℙ¹ bundle support has uniqueness of splitting types but not existence.
- **Nothing found.** No declarations were found for §0.6, §0.11 or §0.13–§0.19, and §0.20–§0.22 are not established here.

## The frontier

- **Euler products λ_n for n ≥ 3 (§0.24)**: every local factor is now known, so what remains is the uniform O(p⁻²) defect bound, convergence to a positive value, and the limit ½∏_{p odd}(1 − (3p − 1)/(p²(p + 1))).
- **Elliptic congruence families (§0.4)**: the p-adic invariant closures, largeness, the families F_Σ, and the theorem that all curves form a large family. Also the eligible-pair family.
- **Coefficient-lattice congruence conditions (§0.2)**: `CongruenceConditions` with local masses, the squarefree and residue-class presentations, and the bound on 1 − localMass.
- **Binary local proportions (§0.12)**: α_n(p) over all tuples modulo p², and the κ-acceptable monic specifications.
- **Splitting of rank-two bundles on ℙ¹**: existence still needs the largest twist with a nonzero section, which needs coherent finiteness and generation after a sufficiently positive twist. The bundle probabilities of §0.17 depend on it.
