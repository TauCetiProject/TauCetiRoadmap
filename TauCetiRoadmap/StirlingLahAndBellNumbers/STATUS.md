<!--tauceti-status:v1 {"roadmap":"StirlingLahAndBellNumbers","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"words and unit-step paths (3.3), compositions by parts (3.4), the twelvefold way (3.5) and fibre profiles (3.6)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the bridge Complex.lah_eq_natCast to the complex Lah numbers, waiting on SpecialFunctionsGamma 4.3","state":"partial"}],"readme_sha":"af6141a3665822139bc7814dab0bd57a18e03940ae839571e5cbce96c2b1dc02","roadmap":"StirlingLahAndBellNumbers","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: StirlingLahAndBellNumbers

This file documents the status of the StirlingLahAndBellNumbers roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the six layers are done: the signed Stirling numbers and factorial powers, the further identities, the generating functions and the Bell numbers. The Lah layer is done except for the bridge to the complex Lah numbers. Layer 3 is partial. Its original targets, permutations by cycles and surjections, are proved, but none of the four sections the revised roadmap added (words and paths, compositions, the twelvefold way and fibre profiles) has started.

### Named results

- **Permutations by number of cycles** — the permutations of an n-element type with k cycles, fixed points counted, number [n k] ([`card_orbitCount_eq_stirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Cycles.html#Nat.card_orbitCount_eq_stirlingFirst)).
- **Stirling orthogonality and inversion** — ∑ₖ S(n, k) s(k, m) = δₙₘ ([`sum_stirlingSecond_mul_signedStirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.sum_stirlingSecond_mul_signedStirlingFirst)). Hence bₙ = ∑ₖ S(n, k) aₖ for all n exactly when aₙ = ∑ₖ s(n, k) bₖ for all n, for sequences in any ring ([`forall_eq_sum_stirlingSecond_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.forall_eq_sum_stirlingSecond_iff)).
- **Exponential generating functions of the first kind** — k! ∑ₙ [n k] Xⁿ/n! = (log (1/(1 − X)))ᵏ and k! ∑ₙ s(n, k) Xⁿ/n! = (log (1 + X))ᵏ ([`egf_stirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/StirlingFirst.html#TauCeti.egf_stirlingFirst)). The bivariate forms (1 − X)^(−y) ([`egf_sum_stirlingFirst_mul_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/StirlingFirst.html#TauCeti.egf_sum_stirlingFirst_mul_pow)) and (1 + X)^y follow.
- **Dobiński's formula** — ∑ⱼ jⁿ/j! = e ϖₙ ([`hasSum_natCast_pow_div_factorial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Dobinski.html#Nat.hasSum_natCast_pow_div_factorial)), with its Touchard-polynomial form at every real r.
- **Touchard's congruence for prime powers** — ϖ(n + pᵐ) ≡ m ϖₙ + ϖ(n + 1) (mod p) for every prime p ([`bell_add_prime_pow_modEq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Bell.html#TauCeti.bell_add_prime_pow_modEq)).

### Notable definitions and infrastructure

- **Signed Stirling numbers of the first kind** — s(n, k) = (−1)^(n−k) [n k] in ℤ ([`signedStirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.signedStirlingFirst)). They are the coefficients of the falling factorial over every ring, so comparing coefficients works the same way across the whole roadmap.
- **Partitions into linearly ordered blocks** — a set partition with an enumeration of each block ([`Finpartition.WithBlockOrders`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/OrderedBlockPartitions.html#Finpartition.WithBlockOrders)). This gives the Lah numbers their meaning: those with k blocks number L(n, k) ([`card_withBlockOrders_eq_lah`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/OrderedBlockPartitions.html#Finset.card_withBlockOrders_eq_lah)).
- **From columns to rows** — if the column exponential generating functions of a triangle are Lᵏ/k!, with L having no constant term, then the row polynomials have exponential generating function exp (yL) ([`egf_sum_mul_pow_eq_exp`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf_sum_mul_pow_eq_exp)). It turns each column identity into a bivariate one in a single step.

### Roadmap coverage

Layers 1, 2, 4 and 5 are done. In Layer 4 that covers the column-to-row step (4.1), the first-kind exponential generating functions (4.2), the ordinary generating function of the second kind (4.3), both symmetric-function forms (4.4) and the Eulerian–Stirling relation (4.5). Layer 6 is done except for the bridge to the complex Lah numbers in 6.1. The closed form, the count of partitions into ordered blocks (6.2), the inverse relations and Stirling product (6.3) and the exponential generating function (6.4) are all proved. Layer 3 is partial. Sections 3.1 (cycles) and 3.2 (surjections) are done, but the tree index holds none of the named declarations of 3.3–3.6: `wordsOfContent`, `unitStepPaths`, the composition count, `fibrePartition`, the orbit bijections, the twelvefold-way counts, the fibre decomposition and S(n + 2, n).

## The frontier

- **Words of given content and unit-step paths (3.3).** The definitions `wordsOfContent` and `unitStepPaths` and their multinomial counts are open, and so is the count of maps with prescribed fibre sizes. Only Mathlib is needed. A related count is already in Tau Ceti: the words in which each letter occurs a prescribed number of times number the multinomial coefficient ([`card_filter_forall_card_filter_eq`](https://taucetiproject.org/docs/TauCeti/Data/Nat/Choose/Multinomial.html#Finset.card_filter_forall_card_filter_eq)).
- **Compositions by number of parts (3.4).** The separator bijection and the count C(n − 1, k − 1) for n, k ≥ 1 remain. Only Mathlib is needed.
- **The twelvefold way (3.5).** The relabelling action, the three orbit bijections, the counts in the last three rows of the table and S(n + 2, n) remain. It needs 3.4. The set-partition count it also uses is in the tree ([`card_finpartition_filter_card_parts`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/SetPartitions.html#Finset.card_finpartition_filter_card_parts)).
- **Fibre profiles (3.6).** The fibre decomposition into a partition with an injection of its blocks, its refinement by profile, and the count m(m − 1)⋯(m − k + 1) S(n, k) of maps with k values remain. This section comes after 3.5.
- **Bridge to the complex Lah numbers (6.1).** It is blocked: the complex Lah numbers of SpecialFunctionsGamma 4.3 are not in the tree index.
