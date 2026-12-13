<!--tauceti-status:v1 {"roadmap":"StirlingLahAndBellNumbers","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"factorial-power coefficients (1.2), power expansions in factorial powers (1.3), orthogonality and Stirling inversion (1.4)","state":"untouched"},{"id":"Layer 2","remaining":"binomial recurrences (2.1) and the special values S(n+1, 2), [n+1, 2] (2.2)","state":"untouched"},{"id":"Layer 3","remaining":"permutations with k cycles number [n k] (3.1); surjections number k! S(n, k) (3.2)","state":"untouched"},{"id":"Layer 4","remaining":"column-to-bivariate EGF, first-kind EGFs, OGF of S(n, k), symmetric-function forms, Eulerian-Stirling identity","state":"untouched"},{"id":"Layer 5","remaining":"row sums ϖₙ = ∑ₖ S(n, k) (5.1) and Dobiński's formula (5.2)","state":"partial"},{"id":"Layer 6","remaining":"Lah closed form and complex bridge, ordered-block partition count, inverse relations, EGF","state":"untouched"}],"readme_sha":"26b5828fb35ed04bc2f1a90c5cbe5b1f23353f4218dceab378b6f4044d77862f","roadmap":"StirlingLahAndBellNumbers","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: StirlingLahAndBellNumbers

This file documents the status of the StirlingLahAndBellNumbers roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One headline has landed: Touchard's congruence for Bell numbers, in its prime-power form (section 5.3). Nothing else has landed: not the signed Stirling expansions and orthogonality of Layer 1, the identities, cycle and surjection counts, generating functions or Lah numbers of Layers 2, 3, 4 and 6, nor the other two Bell-number sections, the row sums and Dobiński's formula.

### Named results

- **Touchard's congruence for prime powers**: for every prime p and all m, n, ϖ(n + pᵐ) ≡ m ϖₙ + ϖ(n + 1) (mod p). The classical congruence ϖ(n + p) ≡ ϖₙ + ϖ(n + 1) is the case m = 1 ([`bell_add_prime_pow_modEq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Bell.html#TauCeti.bell_add_prime_pow_modEq)).

### Notable definitions and infrastructure

- **Shift identities for the Bell functional.** Take the linear functional on polynomials that sends Xⁿ to ϖₙ. Under it, multiplying by the falling factorial X^(k↓) has the same effect as substituting X + k for X ([`rieszFunctional_bell_descPochhammer_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Bell.html#TauCeti.rieszFunctional_bell_descPochhammer_mul)). In characteristic p, multiplying by X^(pᵐ) has the effect of multiplying by X and adding m times the original value ([`rieszFunctional_bell_X_pow_char_pow_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Bell.html#TauCeti.rieszFunctional_bell_X_pow_char_pow_mul)). These identities carry the congruence, and they come straight from the Bell recurrence, without the Stirling layers.
- **The falling factorial in characteristic p.** Over a field of characteristic p, X^(p↓) = Xᵖ − X ([`descPochhammer_eq_X_pow_sub_X`](https://taucetiproject.org/docs/TauCeti/Algebra/CharP/ZModCast.html#TauCeti.descPochhammer_eq_X_pow_sub_X)). Over any commutative ring, X^(n↓) is the product of the linear factors X − j for j < n ([`descPochhammer_eq_prod_range`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Pochhammer.html#TauCeti.descPochhammer_eq_prod_range)). Both are general facts about falling factorials and should be useful beyond the congruence.

### Roadmap coverage

Layer 5 is partial: Touchard's congruence (5.3) is done, while the row-sum formula ϖₙ = ∑ₖ S(n, k) (5.1) and Dobiński's formula (5.2) have not landed. Layers 1, 2, 3, 4 and 6 are untouched: none of their targets has landed since the roadmap was set up. That covers the factorial-power coefficients, power expansions and Stirling inversion; the binomial recurrences and special values; the counts of permutations by cycles and of surjections; the generating functions and symmetric-function forms; and the Lah closed form, counting statement and inverse relations. The proof of 5.3 avoids the planned route through 1.2, 1.4 and 5.1, so it gives none of them as a by-product.

## The frontier

- **Factorial-power coefficients and power expansions (1.2, 1.3).** The coefficients of X^(n↑) and X^(n↓) should be [n k] and s(n, k), and Xⁿ should expand in falling and rising factorials. These need only Mathlib and the signed-Stirling definition, whose API `Suggested.lean` already proves. They unlock orthogonality and inversion (1.4) and, through them, most of Layers 2, 4 and 5.
- **Bell numbers as row sums (5.1).** ϖₙ = ∑ₖ S(n, k) remains. The roadmap routes it through the binomial recurrence 2.1, so it waits on 1.2–1.4 and 2.1.
- **Dobiński's formula (5.2).** ∑ⱼ jⁿ rʲ/j! = eʳ ∑ₖ S(n, k) rᵏ for every real r. The general-r form needs only Mathlib's expansion of powers in descending factorials and the exponential series. The Bell-number form ∑ⱼ jⁿ/j! = e ϖₙ also needs 5.1.
- **Permutations by cycles and surjections (3.1, 3.2).** Two counts remain: the permutations with k cycles number [n k], and the surjections onto a k-element type number k! S(n, k). The cycle count and its transport and swap lemmas are already in Tau Ceti (BelyiMaps 0.5), so neither waits on another layer.
- **Ordinary generating function of the second kind (4.3).** (∑ₙ S(n, k) Xⁿ)(1 − X)⋯(1 − kX) = Xᵏ over every commutative ring. This is an induction from Mathlib's recurrence, and it is the input for the symmetric-function form S(n + k, k) = hₙ(1, …, k) in 4.4.
