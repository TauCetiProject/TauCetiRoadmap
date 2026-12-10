<!--tauceti-status:v1 {"roadmap":"PrimitivePrimeDivisors","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"11680de6e7d4e2d362f302ca594232179b5dc6ef3d248ca9058aca710d47a639","roadmap":"PrimitivePrimeDivisors","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: PrimitivePrimeDivisors

This file documents the status of the PrimitivePrimeDivisors roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is reached. The Bang–Zsigmondy theorem for coprime `a > b > 0` is proved with both exceptions and their converses, together with its order-form, base-one and sums-of-powers corollaries. All four layers are complete, and recent work only adds to the cyclotomic arithmetic underneath.

### Named results

**The Bang–Zsigmondy theorem** — for coprime `a > b > 0` and `n ≥ 2`, `aⁿ − bⁿ` has a prime divisor that divides no `aᵏ − bᵏ` with `0 < k < n` exactly when neither `n = 2` with `a + b` a power of two nor `(a, b, n) = (2, 1, 6)` ([`TauCeti.exists_prime_dvd_pow_sub_pow_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Zsigmondy.html#TauCeti.exists_prime_dvd_pow_sub_pow_iff)).

**Primes of prescribed order** — outside the same exceptions there is a prime `p ∤ ab` modulo which `a/b` has order exactly `n` ([`TauCeti.exists_prime_orderOf_div_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Zsigmondy.html#TauCeti.exists_prime_orderOf_div_eq)). With `b = 1` this gives a prime modulo which `a` has order `n` for `a, n ≥ 3` ([`TauCeti.exists_prime_orderOf_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Zsigmondy.html#TauCeti.exists_prime_orderOf_eq)), and one modulo which `2` has order `n` for `n ≥ 2`, `n ≠ 6`. This is the form that work on orders of finite linear groups uses.

**Primitive divisors of sums of powers** — for coprime `a > b > 0` there is a prime dividing `aⁿ + bⁿ` and no `aᵏ − bᵏ` with `0 < k < 2n`, except when `n = 1` with `a + b` a power of two, or at `(2, 1, 3)` ([`TauCeti.exists_prime_dvd_pow_add_pow_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Zsigmondy.html#TauCeti.exists_prime_dvd_pow_add_pow_iff)).

**Nonprimitive prime divisors of a cyclotomic value** — for coprime bases and `n ≠ 2`, a prime dividing `Φ_n(a,b)` that already divides an earlier `aᵏ − bᵏ` divides `n`, is its largest prime factor, and divides `Φ_n(a,b)` exactly once ([`Nat.Prime.multiplicity_homogeneousCyclotomic_of_not_primitive`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Cyclotomic.html#Nat.Prime.multiplicity_homogeneousCyclotomic_of_not_primitive)). This is the arithmetic core of the proof.

**The cyclotomic size estimate** — for `0 < b < a` and a prime `p ∣ n`, `p < Φ_n(a,b)` except at `(a, b, n, p) = (2, 1, 6, 3)`, which is where the sporadic exception comes from ([`Nat.Prime.natCast_lt_homogeneousCyclotomic_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Zsigmondy.html#Nat.Prime.natCast_lt_homogeneousCyclotomic_iff)). Birkhoff and Vandiver's easier case `a − b ≥ 2` also holds for real arguments ([`Nat.Prime.natCast_lt_homogeneousCyclotomic_of_two_le_sub_real`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Eval.html#Nat.Prime.natCast_lt_homogeneousCyclotomic_of_two_le_sub_real)).

### Notable definitions and infrastructure

**The homogeneous cyclotomic value** — `TauCeti.homogeneousCyclotomic n a b` is the degree-`φ(n)` homogenization of `Φ_n` evaluated at `(a, b)`. Its theory is complete: it factors `aⁿ − bⁿ`, satisfies the expansion identities relating `Φ_{np}(a,b)` to `Φ_n(aᵖ, bᵖ)`, and obeys `(a − b)^φ(n) < Φ_n(a,b) < (a + b)^φ(n)` ([`TauCeti.sub_pow_totient_lt_homogeneousCyclotomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Eval.html#TauCeti.sub_pow_totient_lt_homogeneousCyclotomic)). Lower bounds at prime powers, `p < Φ_{pᵏ}(a,b)` for `a > 1`, `b ≥ 1` in any ordered commutative ring, are also in place ([`Nat.Prime.natCast_lt_homogeneousCyclotomic_prime_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Eval.html#Nat.Prime.natCast_lt_homogeneousCyclotomic_prime_pow)).

**Partial factorization of differences of powers** — for `d ∣ n`, `aⁿ − bⁿ` equals `aᵈ − bᵈ` times the product of the `Φ_e(a,b)` over the divisors `e` of `n` not dividing `d` ([`TauCeti.pow_sub_pow_mul_prod_homogeneousCyclotomic_eq_pow_sub_pow_of_dvd`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Homogeneous.html#TauCeti.pow_sub_pow_mul_prod_homogeneousCyclotomic_eq_pow_sub_pow_of_dvd)). This isolates the cyclotomic factors that are new at exponent `n`, which is the step valuation arguments compare against.

**Prime divisors through orders** — a prime `p ∤ b` divides `Φ_n(a,b)` exactly when the order of `a/b` modulo `p` is the `p`-free part of `n` ([`Nat.Prime.dvd_homogeneousCyclotomic_iff_orderOf_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Cyclotomic.html#Nat.Prime.dvd_homogeneousCyclotomic_iff_orderOf_eq)). This turns divisibility questions into statements about multiplicative orders.

### Roadmap coverage

All four layers are done. Layer 0 (the cyclotomic value, its factorization, expansion identities and size bounds) and Layer 1 (the order criterion, primitivity as an order condition, nonprimitive divisors of `Φ_n(a,b)` and exact valuations) are complete. Layer 2 (the estimate `Φ_n(a,b) > P(n)`, existence, both converses, and exponents one and two) and Layer 3 (order form, base one, sums of powers, and the `q^k ± 1` criteria) are complete as well. The README plans a `padicValInt` form of the nonprimitive-divisor valuation; the library states it with `multiplicity` instead, which carries the same content.

## The frontier

- **Large Zsigmondy primes** — primitive prime divisors that are large relative to `n`, in Feit's sense. The README leaves these to a separate roadmap, and this one supplies their foundation.
- **Downstream consumers** — the README names orders of finite linear groups and minimal faithful degrees as the intended users of the order-form corollaries. The supplied material shows no roadmap using them yet.
