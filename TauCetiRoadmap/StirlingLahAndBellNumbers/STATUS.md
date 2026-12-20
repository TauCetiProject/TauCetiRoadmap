<!--tauceti-status:v1 {"roadmap":"StirlingLahAndBellNumbers","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"permutations of an n-element type with k cycles number [n k] (3.1)","state":"partial"},{"id":"Layer 4","remaining":"column-to-bivariate EGF (4.1), first-kind EGFs (4.2), symmetric-function forms (4.4), Eulerian-Stirling identity (4.5)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"complex Lah bridge (6.1), ordered-block partition count (6.2), Lah inverse matrices (6.3), Lah EGF (6.4)","state":"partial"}],"readme_sha":"26b5828fb35ed04bc2f1a90c5cbe5b1f23353f4218dceab378b6f4044d77862f","roadmap":"StirlingLahAndBellNumbers","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: StirlingLahAndBellNumbers

This file documents the status of the StirlingLahAndBellNumbers roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are done: the signed Stirling numbers with the factorial-power expansions, orthogonality and inversion (Layer 1), the binomial recurrences and special values (Layer 2), and the Bell numbers, with the row sums, Dobiński's formula and Touchard's congruence (Layer 5). Layers 3, 4 and 6 are partial. The surjection count, the ordinary generating function of the second kind and the Lah closed form and Stirling product are in. Still missing are the count of permutations by cycles, the exponential generating functions, the symmetric-function and Eulerian forms, and most of the Lah layer.

### Named results

- **Stirling orthogonality and inversion**: the matrices of second-kind and signed first-kind Stirling numbers are mutually inverse, ∑ₖ S(n, k) s(k, m) = δₙₘ ([`sum_stirlingSecond_mul_signedStirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.sum_stirlingSecond_mul_signedStirlingFirst)). Hence bₙ = ∑ₖ S(n, k) aₖ for all n exactly when aₙ = ∑ₖ s(n, k) bₖ for all n, for sequences in any ring ([`forall_eq_sum_stirlingSecond_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.forall_eq_sum_stirlingSecond_iff)).
- **Dobiński's formula**: ∑ⱼ jⁿ/j! = e ϖₙ, with 0⁰ = 1 ([`hasSum_natCast_pow_div_factorial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Dobinski.html#Nat.hasSum_natCast_pow_div_factorial)). Its Touchard-polynomial form ∑ⱼ jⁿ rʲ/j! = eʳ ∑ₖ S(n, k) rᵏ holds at every real r ([`hasSum_pow_mul_pow_div_factorial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Dobinski.html#Real.hasSum_pow_mul_pow_div_factorial)).
- **Touchard's congruence for prime powers**: ϖ(n + pᵐ) ≡ m ϖₙ + ϖ(n + 1) (mod p) for every prime p, so the classical congruence is the case m = 1 ([`bell_add_prime_pow_modEq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Bell.html#TauCeti.bell_add_prime_pow_modEq)).
- **Counting surjections**: the surjections from an n-element type onto a k-element type number k! S(n, k), entry 3 of Stanley's Twelvefold Way ([`card_surjective_eq_factorial_mul_stirlingSecond`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Surjection.html#TauCeti.card_surjective_eq_factorial_mul_stirlingSecond)).
- **Lah numbers as a Stirling product**: L(n, k) = ∑ⱼ [n j] S(j, k) ([`lah_eq_sum_stirlingFirst_mul_stirlingSecond`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Lah.html#Nat.lah_eq_sum_stirlingFirst_mul_stirlingSecond)).

### Notable definitions and infrastructure

- **Signed Stirling numbers of the first kind**: s(n, k) = (−1)^(n−k) [n k] in ℤ ([`signedStirlingFirst`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.signedStirlingFirst)). These are the coefficients of the falling factorial over every ring ([`coeff_descPochhammer`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.coeff_descPochhammer)), the basis for comparing coefficients across the roadmap.
- **Triangular inversion**: a general lemma inverting a pair of lower-triangular arrays whose product is the identity ([`eq_sum_of_eq_sum_of_lowerTriangular`](https://taucetiproject.org/docs/TauCeti/Algebra/BigOperators/TriangularInversion.html#Finset.eq_sum_of_eq_sum_of_lowerTriangular)). Stirling inversion is one instance.
- **Lah numbers and the Lah expansions**: the Lah numbers in ℕ, defined by their recurrence and satisfying the closed form L(n + 1, k + 1)(k + 1)! = C(n, k)(n + 1)! ([`lah_succ_succ_mul_factorial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Lah.html#Nat.lah_succ_succ_mul_factorial)). They come with the expansion of each factorial power in the other ([`descPochhammer_eq_sum_lah`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Pochhammer.html#TauCeti.descPochhammer_eq_sum_lah)).

### Roadmap coverage

Layers 1, 2 and 5 are done. The power-sum formula (2.3) is only a prose corollary. Layer 3 is partial: surjections (3.2) are done, but the count of permutations of an n-element type with k cycles as [n k] (3.1) is not in the tree index. Layer 4 is partial: only the ordinary generating function of the second kind (4.3) is done. The column-to-bivariate step (4.1), the first-kind exponential generating functions (4.2), the symmetric-function forms (4.4) and m! S(n, m) = ∑ₖ A(n, k) C(k, n − m) (4.5) have not landed. Layer 6 is partial. Done are the Lah numbers with their closed form (6.1), the Stirling product (6.3) and the two Lah expansions. Still missing are the bridge to the complex Lah numbers, the ordered-block partitions and their count (6.2), the inverse-matrix relations (6.3) and the exponential generating function (6.4).

## The frontier

- **Lah inverse relations (6.3).** The relations ∑ₖ (−1)^(n−k) L(n, k) L(k, m) = δₙₘ, in both orders, remain. The Lah expansions and the falling-factorial coordinate formula ([`eq_sum_coeff_mul_stirlingSecond`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Basic.html#TauCeti.eq_sum_coeff_mul_stirlingSecond)) are both in place, so this is the shortest remaining route.
- **Permutations by number of cycles (3.1).** The permutations with k cycles should number [n k]. The cycle count with its sign formula is already in Tau Ceti (BelyiMaps 0.5), so nothing else blocks it.
- **Lah exponential generating function (6.4).** The target is k! ∑ₙ L(n, k) Xⁿ/n! = (X/(1 − X))ᵏ. It needs only the closed form, which is done.
- **Generating-function forms of Layer 4 (4.1, 4.2, 4.4).** Three targets remain: the column-to-bivariate step, the first-kind columns (log(1/(1 − X)))ᵏ and (log(1 + X))ᵏ, and S(n + k, k) = hₙ(1, …, k) with [n, n − j] = e_j(0, …, n − 1). The second-kind symmetric form now has its input 4.3.
- **Ordered-block partitions and the complex bridge (6.1, 6.2).** The structure of partitions into linearly ordered blocks and their count L(n, k) are not in the tree index. The bridge to the complex Lah numbers of SpecialFunctionsGamma 4.3 also waits on those numbers, which the tree index does not contain.
