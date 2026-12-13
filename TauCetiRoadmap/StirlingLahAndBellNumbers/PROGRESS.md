# Progress log: StirlingLahAndBellNumbers

An append-only record of what landed on the StirlingLahAndBellNumbers roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"25ba0ee090514bdef3118a90965c33d737fd9002","prs":[57143],"roadmap":"StirlingLahAndBellNumbers","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
## StirlingLahAndBellNumbers: 2026-12-10 to 2026-12-10 (`25ba0ee` to `fd6b18a`)

Touchard's congruence for the Bell numbers is now proved in its prime-power form: [`bell_add_prime_pow_modEq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Bell.html#TauCeti.bell_add_prime_pow_modEq) says that ϖ(n + pᵐ) ≡ m ϖₙ + ϖ(n + 1) (mod p) for every prime p and all m, n, and the classical ϖ(n + p) ≡ ϖₙ + ϖ(n + 1) is the case m = 1 (TauCeti#57143). It is the first target of this roadmap to land, and it closes section 5.3.

The argument works with the linear functional on polynomials that sends Xⁿ to ϖₙ. Under it, the Bell recurrence becomes the statement that multiplying by X has the same effect as the shift X ↦ X + 1 ([`rieszFunctional_bell_X_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Bell.html#TauCeti.rieszFunctional_bell_X_mul)). More generally, multiplying by the falling factorial X^(k↓) has the same effect as the shift by k ([`rieszFunctional_bell_descPochhammer_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Bell.html#TauCeti.rieszFunctional_bell_descPochhammer_mul)). In characteristic p the falling factorial of degree p is Xᵖ − X ([`descPochhammer_eq_X_pow_sub_X`](https://taucetiproject.org/docs/TauCeti/Algebra/CharP/ZModCast.html#TauCeti.descPochhammer_eq_X_pow_sub_X)), so multiplying by Xᵖ acts like multiplying by X + 1. Iterating gives the prime-power identity ([`rieszFunctional_bell_X_pow_char_pow_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Bell.html#TauCeti.rieszFunctional_bell_X_pow_char_pow_mul)), from which the congruence is read off at q = Xⁿ. The roadmap had planned to go through the Stirling expansions of Layer 1 and the row-sum formula of 5.1. This proof needs neither, and both are still open, as is everything else on the roadmap.
