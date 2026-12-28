<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartVIII","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 5","remaining":"§§5.13–5.22: abelian-variety statistics, Vasiu lifting and the similitude orbit, Hurwitz dictionary, large-q Cohen–Lenstra, nonabelian moments","state":"partial"}],"readme_sha":"83bd4d2d50d2a94f9621c1b76bffe849e5537d1623487ae3911a0b4a26da56c9","roadmap":"ArithmeticStatisticsPartVIII","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: ArithmeticStatisticsPartVIII

This file documents the status of the ArithmeticStatisticsPartVIII roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has one layer, and its first group, the hypersurface local densities of §5.12, is done. Moments, variance, gradient strata, Hensel lifting and both stratum estimates are all proved. The other four groups have not begun: abelian-variety statistics (§§5.13–5.14), the Ellenberg–Venkatesh–Westerland chain to the large-q Cohen–Lenstra theorem (§§5.15–5.19), and the nonabelian and semidirect-product moments (§§5.20–5.22).

### Named results

- **Concentration of local densities** — for a prime p, d ≥ 1 and n ≥ 2, the mean of (σ − 1)² over primitive forms of degree d in n + 1 variables modulo pʳ is at most 4p¹⁻ⁿ, uniformly in r. It is assembled from the first moment and the [second-moment bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/FormDensity/SecondMoment.html#TauCeti.FormDensity.sum_localDensity_sq_le_zmod_prime_pow) ([`sum_localDensity_sub_one_sq_div_card_primitiveVectors_le_zmod_prime_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/FormDensity/SecondMoment.html#TauCeti.FormDensity.sum_localDensity_sub_one_sq_div_card_primitiveVectors_le_zmod_prime_pow)).
- **The first moment of local densities** — the average density modulo pʳ is exactly (1 − p⁻⁽ⁿ⁺¹⁾)(1 − p⁻⁽ᴺ⁻¹⁾)/(1 − p⁻ᴺ), where N is the number of monomials of degree d ([`sum_localDensity_div_card_primitiveVectors_zmod_prime_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/FormDensity/FirstMoment.html#TauCeti.FormDensity.sum_localDensity_div_card_primitiveVectors_zmod_prime_pow)).
- **The density lower bound on a gradient stratum** — if a primitive form has a primitive zero modulo pʳ at which its gradient has capped valuation e, its local density is at least p^{−(e+1)n} ([`inv_pow_le_localDensity_of_mem_gradientStratum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/FormDensity/GradientStratum.html#TauCeti.FormDensity.inv_pow_le_localDensity_of_mem_gradientStratum)).
- **The high-gradient stratum count** — Browning–Le Boudec–Sawin's Lemma 5.6, which the roadmap states as #R^{(e)} ≤ 2p^{rN−e}. It is proved for the whole tail of valuations at least e, with imprimitive coefficient vectors allowed ([`card_le_of_le_cappedValuation_pderiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/FormDensity/SingularIncidence.html#TauCeti.FormDensity.card_le_of_le_cappedValuation_pderiv)).
- **Hensel lifting at a fixed gradient valuation** — when 2δ < m and ℓ + δ ≤ m, raising the level from pᵐ to pᵐ⁺¹ multiplies the number of solutions of F(t) = A with gradient of capped valuation δ and t ≡ a mod pˡ by p^{s−1} ([`card_gradientValuationSolutions_succ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/FormDensity/HenselLifting.html#TauCeti.FormDensity.card_gradientValuationSolutions_succ)).

The tree index has no `HypersurfaceDensity` declarations, so the signatures in `Suggested.lean` have not been restated against these results.

### Notable definitions and infrastructure

- **The minors ideal of a pair of vectors** — [`Submodule.minorsIdeal_span_pair`](https://taucetiproject.org/docs/TauCeti/RingTheory/FittingIdeal/Matrix.html#Submodule.minorsIdeal_span_pair) replaces the roadmap's capped gcd of 2 × 2 minors. This lets the two-point incidence count and the second moment be proved over any finite local ring.
- **Gradient strata** — [`gradientStratum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/FormDensity/GradientStratum.html#TauCeti.FormDensity.gradientStratum) is built on the [capped valuation](https://taucetiproject.org/docs/TauCeti/Data/ZMod/CappedValuation.html#TauCeti.ZMod.cappedValuation) of the gradient. The strata are unit-invariant, and they [cover the locally soluble forms](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticStatistics/FormDensity/GradientStratum.html#TauCeti.FormDensity.biUnion_range_gradientStratum) (5.18).
- **First-order Taylor estimates** — in several variables at points of any commutative algebra, the gradient linearises a polynomial up to an error divisible by a product of the step sizes ([`mul_dvd_aeval_sub_aeval_sub_sum_pderiv`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/PDeriv.html#MvPolynomial.mul_dvd_aeval_sub_aeval_sub_sum_pderiv)).

### Roadmap coverage

Layer 5 is partial. §5.12 is done, several items in the minors-ideal formulation. Nothing in §§5.13–5.22 is proved. A search of the tree turned up a few prerequisites:

- §5.14: a [Kolmogorov distance](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/KolmogorovDist.html#ProbabilityTheory.kolmogorovDist) on probability measures on ℝ, and an [eigenangle point measure](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Eigenangles.html#Matrix.eigenanglePointMeasure) for complex matrices.
- §5.18: a symplectic similitude group scheme with its [multiplier](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude.html#TauCeti.SymplecticSimilitude.multiplier).
- §§5.15–5.21: combinatorial fibres of Hurwitz spaces.

The search found none of the roadmap's own objects for these groups: normalized cyclic-gap spacing measures, the convex-concentration inequality, scalar-multiplier matrix subsets, Vasiu's lifting criterion, arithmetic Hurwitz schemes or the class-group dictionary.

## The frontier

- **Vasiu's integral symplectic lifting criterion** — a closed subgroup of Sp(2g, ℤ_ℓ) that maps onto Sp(2g, 𝔽_ℓ) is everything, with the extra mod-9 condition when g = 1 and ℓ = 3. It is stated in `Suggested.lean` and needs no Hurwitz or cohomological carriers. Nothing toward it was found.
- **The unique similitude-stable orbit** — EVW's lemma that the surjections V → A fixed by some multiplier-q similitude form one Sp-orbit. It is stated in `Suggested.lean`. It first needs §5.18's matrix subsets {h | hJhᵀ = mJ} for arbitrary m, and the similitude group scheme it should be reconciled with is present.
- **Spacing measures for abelian varieties** — §5.14's normalized eigenangle spacing measure, the zero-gap mass bound and the atom lower bound in the roadmap's form. The Kolmogorov distance is present, and its pointwise bound gives the atom bound in one step.
- **Concentration of polarized isogeny types** — §5.13, beginning with the convex-concentration inequality. Its later items are conditional on the Lipnowski–Tsimerman hypotheses, and principal polarizations and their isomorphism-class counts are not yet available.
- **The large-q Cohen–Lenstra theorem** — the summit, in §5.19. According to `Suggested.lean` it cannot yet be stated, because the arithmetic Hurwitz schemes and their compactly supported étale cohomology are absent. It also needs the uniform Betti bound from InverseGaloisAndArithmeticFundamentalGroupsPartII.
