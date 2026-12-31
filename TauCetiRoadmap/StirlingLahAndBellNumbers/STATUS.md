<!--tauceti-status:v1 {"roadmap":"StirlingLahAndBellNumbers","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.5: the relabelling action, orbitsMeeting, the three orbit bijections and the twelvefold-way counts","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the bridge to the complex Lah numbers, waiting on SpecialFunctionsGamma 4.3","state":"partial"}],"readme_sha":"af6141a3665822139bc7814dab0bd57a18e03940ae839571e5cbce96c2b1dc02","roadmap":"StirlingLahAndBellNumbers","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: StirlingLahAndBellNumbers

This file documents the status of the StirlingLahAndBellNumbers roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the six layers are done: the signed Stirling numbers and factorial powers, the further identities, the generating functions and the Bell numbers. Layer 3 is done except for the orbits of maps under relabelling in 3.5, where the twelvefold-way table is still open. The Lah layer is done except for the bridge to the complex Lah numbers.

### Named results

- **Permutations by number of cycles** — the permutations of an n-element type with k cycles, fixed points counted, number [n k] ([`card_orbitCount_eq_stirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Cycles.html#Nat.card_orbitCount_eq_stirlingFirst)).
- **Stirling orthogonality and inversion** — ∑ₖ S(n, k) s(k, m) = δₙₘ ([`sum_stirlingSecond_mul_signedStirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.sum_stirlingSecond_mul_signedStirlingFirst)). Hence bₙ = ∑ₖ S(n, k) aₖ for all n exactly when aₙ = ∑ₖ s(n, k) bₖ for all n, for sequences in any ring ([`forall_eq_sum_stirlingSecond_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.forall_eq_sum_stirlingSecond_iff)).
- **Exponential generating functions of the first kind** — k! ∑ₙ [n k] Xⁿ/n! = (log (1/(1 − X)))ᵏ and k! ∑ₙ s(n, k) Xⁿ/n! = (log (1 + X))ᵏ ([`egf_stirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/StirlingFirst.html#TauCeti.egf_stirlingFirst)), with the bivariate forms (1 − X)^(−y) and (1 + X)^y.
- **Touchard's congruence for prime powers** — ϖ(n + pᵐ) ≡ m ϖₙ + ϖ(n + 1) (mod p) for every prime p ([`bell_add_prime_pow_modEq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Bell/Basic.html#TauCeti.bell_add_prime_pow_modEq)).
- **Maps by number of values** — for #X = m, the maps N → X with exactly k values number m(m − 1)⋯(m − k + 1) S(n, k) ([`card_ncard_range_eq_descFactorial_mul_stirlingSecond`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Surjection.html#TauCeti.card_ncard_range_eq_descFactorial_mul_stirlingSecond)). At k = m this is the count k! S(n, k) of surjections.

### Notable definitions and infrastructure

- **Signed Stirling numbers of the first kind** — s(n, k) = (−1)^(n−k) [n k] in ℤ ([`signedStirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.signedStirlingFirst)). They are the coefficients of the falling factorial over every ring, so comparing coefficients works the same way across the whole roadmap.
- **Partitions into linearly ordered blocks** — a set partition with an enumeration of each block ([`Finpartition.WithBlockOrders`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/OrderedBlockPartitions.html#Finpartition.WithBlockOrders)). This gives the Lah numbers their meaning: those with k blocks number L(n, k) ([`card_withBlockOrders_eq_lah`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/OrderedBlockPartitions.html#Finset.card_withBlockOrders_eq_lah)).
- **The fibre decomposition** — a map is the same as its [`fibrePartition`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Fibre.html#TauCeti.fibrePartition) into nonempty fibres together with an injective labelling of the blocks ([`labelledEquivMap`](https://taucetiproject.org/docs/TauCeti/Order/Partition/Fibre.html#Finpartition.labelledEquivMap)). The decomposition also holds for each fixed profile of fibre sizes. It reduces counting maps to counting set partitions, and BellPolynomialsAndRiordanArrays consumes it.

### Roadmap coverage

Layers 1, 2, 4 and 5 are done. Dobiński's formula ([`hasSum_natCast_pow_div_factorial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Dobinski.html#Nat.hasSum_natCast_pow_div_factorial)) is among the Layer 5 results. Layer 3 is partial. Sections 3.1 (cycles), 3.2 (surjections) and 3.6 (fibre profiles) are done, and so are 3.3 and 3.4. Section 3.3 covers [`wordsOfContent`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/WordsOfContent/Basic.html#TauCeti.wordsOfContent) with its multinomial count, the maps with prescribed fibre sizes and the unit-step paths ([`card_unitStepPaths`](https://taucetiproject.org/docs/TauCeti/Combinatorics/LatticePath/UnitStep.html#TauCeti.card_unitStepPaths)). Section 3.4 is the separator bijection with the count C(n − 1, k − 1) of compositions of n with k parts ([`card_composition_length`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Composition/Length.html#TauCeti.card_composition_length)). In 3.5 only the fibre partition, the fibre sizes and S(n + 2, n) ([`stirlingSecond_add_two_left`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Binomial.html#Nat.stirlingSecond_add_two_left)) are in the tree. Layer 6 is done except for the bridge to the complex Lah numbers in 6.1.

## The frontier

- **Orbits of maps under relabelling (3.5).** The relabelling action, `orbitsMeeting`, the three orbit bijections (source, target, both) and the counts in the last three rows of the twelvefold-way table all remain. Everything they rest on is in place: the surjection and composition counts, the fibre partition and fibre sizes, and the set-partition counts. One nearby count is in the tree, equivalence relations with j classes counted by S(n, j) ([`card_subtype_card_quotient_eq_stirlingSecond`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Setoid.html#Setoid.card_subtype_card_quotient_eq_stirlingSecond)). It is not stated for orbits of maps.
- **Bridge to the complex Lah numbers (6.1).** It is blocked, because the complex Lah numbers of SpecialFunctionsGamma 4.3 are not in the tree index.
