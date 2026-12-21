<!--tauceti-status:v1 {"roadmap":"StirlingLahAndBellNumbers","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"column-to-bivariate step (4.1) and first-kind exponential generating functions with log(1/(1-X)) and log(1+X) (4.2)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"partitions into linearly ordered blocks and their count L(n, k) (6.2); bridge to the complex Lah numbers of SpecialFunctionsGamma 4.3 (6.1)","state":"partial"}],"readme_sha":"26b5828fb35ed04bc2f1a90c5cbe5b1f23353f4218dceab378b6f4044d77862f","roadmap":"StirlingLahAndBellNumbers","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: StirlingLahAndBellNumbers

This file documents the status of the StirlingLahAndBellNumbers roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the six layers are done. Layer 1 covers the signed Stirling numbers, factorial-power expansions, orthogonality and inversion. Layer 2 has the binomial recurrences and special values, Layer 3 the counts of permutations by cycles and of surjections, and Layer 5 the Bell numbers. Layers 4 and 6 are partial. The first-kind exponential generating functions, the column-to-bivariate step, partitions into linearly ordered blocks and the bridge to the complex Lah numbers are not in the tree index.

### Named results

- **Permutations by number of cycles**: the permutations of an n-element type with k cycles, fixed points counted, number [n k]. This is Stanley's Lemma 1.3.6 ([`card_orbitCount_eq_stirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Cycles.html#Nat.card_orbitCount_eq_stirlingFirst)).
- **Stirling orthogonality and inversion**: ∑ₖ S(n, k) s(k, m) = δₙₘ ([`sum_stirlingSecond_mul_signedStirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.sum_stirlingSecond_mul_signedStirlingFirst)). Hence bₙ = ∑ₖ S(n, k) aₖ for all n exactly when aₙ = ∑ₖ s(n, k) bₖ for all n, for sequences in any ring ([`forall_eq_sum_stirlingSecond_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.forall_eq_sum_stirlingSecond_iff)).
- **Dobiński's formula**: ∑ⱼ jⁿ/j! = e ϖₙ ([`hasSum_natCast_pow_div_factorial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Dobinski.html#Nat.hasSum_natCast_pow_div_factorial)). Its Touchard-polynomial form holds at every real r.
- **Touchard's congruence for prime powers**: ϖ(n + pᵐ) ≡ m ϖₙ + ϖ(n + 1) (mod p) for every prime p ([`bell_add_prime_pow_modEq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Bell.html#TauCeti.bell_add_prime_pow_modEq)).
- **Eulerian numbers and Stirling numbers**: m! S(n, m) = ∑ₖ A(n, k) C(k, n − m) for m ≤ n, obtained through Worpitzky's identity ([`factorial_mul_stirlingSecond_eq_sum_eulerianNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Eulerian.html#TauCeti.factorial_mul_stirlingSecond_eq_sum_eulerianNumber)).

### Notable definitions and infrastructure

- **Signed Stirling numbers of the first kind**: s(n, k) = (−1)^(n−k) [n k] in ℤ ([`signedStirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.signedStirlingFirst)). They are the coefficients of the falling factorial over every ring, which makes comparing coefficients the common tool across the roadmap.
- **Falling-factorial coordinates**: the coordinates of a polynomial in the falling-factorial basis are recovered by the second-kind numbers ([`eq_sum_coeff_mul_stirlingSecond`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.eq_sum_coeff_mul_stirlingSecond)). This uniqueness drives the binomial recurrences, the Eulerian relation and the Lah inverse relations.
- **Lah numbers**: the Lah numbers in ℕ, defined by their recurrence. They come with the closed form L(n + 1, k + 1)(k + 1)! = C(n, k)(n + 1)! ([`lah_succ_succ_mul_factorial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Lah.html#Nat.lah_succ_succ_mul_factorial)) and the two Lah expansions between rising and falling factorials. The inverse relations ([`sum_neg_one_pow_mul_lah_mul_lah`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Lah.html#Nat.sum_neg_one_pow_mul_lah_mul_lah)) and the column generating function ([`egf_lah`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula/Lah.html#TauCeti.egf_lah)) build on these.

### Roadmap coverage

Layers 1, 2, 3 and 5 are done. The power-sum formula (2.3) and the counting forms of 3.1 are prose corollaries. Layer 4 is partial. The ordinary generating function of the second kind (4.3) is done, and so are both symmetric-function forms (4.4), [n, n − j] = e_j(0, …, n − 1) and S(n + k, k) = hₙ(1, …, k). The Eulerian–Stirling relation (4.5) is also done. Two targets remain: the column-to-bivariate step (4.1) and the first-kind exponential generating functions (4.2). Layer 6 is partial. Done are the Lah numbers with their closed form (6.1), the inverse relations and Stirling product (6.3), and the exponential generating function (6.4). Still missing are the bridge to the complex Lah numbers (6.1) and the partitions into linearly ordered blocks with their count (6.2).

## The frontier

- **First-kind exponential generating functions (4.2).** Two identities remain: k! ∑ₙ [n k] Xⁿ/n! = (log (1/(1 − X)))ᵏ and k! ∑ₙ s(n, k) Xⁿ/n! = (log (1 + X))ᵏ. The roadmap's derivative argument needs only the recurrences and the formal logarithm, so nothing blocks it.
- **Column to bivariate (4.1).** The step from column generating functions Lᵏ to exp (y L) is open. With 6.4 already in place and 4.2 to come, it would give the bivariate generating functions of the Lah numbers and of the first kind as one-step corollaries.
- **Partitions into linearly ordered blocks (6.2).** Neither the structure `Finpartition.WithBlockOrders` nor its count L(n, k) is in the tree index. The recurrence the insertion argument needs is already available.
- **Bridge to the complex Lah numbers (6.1).** This waits on the complex Lah numbers of SpecialFunctionsGamma 4.3, which the tree index does not contain.
