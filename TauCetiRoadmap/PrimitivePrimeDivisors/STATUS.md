<!--tauceti-status:v1 {"roadmap":"PrimitivePrimeDivisors","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"97b710c5de6eb21cd3dec0221174cfe32d508432eae5dc1adfeeee6c864c06ca","roadmap":"PrimitivePrimeDivisors","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: PrimitivePrimeDivisors

This file documents the status of the PrimitivePrimeDivisors roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is reached. The Bang–Zsigmondy theorem for coprime `a > b > 0` is proved with both exceptions and their converses, along with its order-form, base-one and sums-of-powers corollaries. All four layers are complete against the current README, including its exact-valuation targets for `aᵏ − bᵏ` and `Φ_n(a,b)`.

### Named results

**The Bang–Zsigmondy theorem** — for coprime `a > b > 0` and `n ≥ 2`, `aⁿ − bⁿ` has a prime divisor dividing no `aᵏ − bᵏ` with `0 < k < n` exactly when neither `n = 2` with `a + b` a power of two nor `(a, b, n) = (2, 1, 6)` ([`TauCeti.exists_prime_dvd_pow_sub_pow_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Zsigmondy.html#TauCeti.exists_prime_dvd_pow_sub_pow_iff)).

**Primes of prescribed order** — outside the same exceptions there is a prime `p ∤ ab` modulo which `a/b` has order exactly `n` ([`TauCeti.exists_prime_orderOf_div_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Zsigmondy.html#TauCeti.exists_prime_orderOf_div_eq)). With `b = 1` this gives a prime modulo which `a` has order `n` for `a, n ≥ 3` ([`TauCeti.exists_prime_orderOf_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Zsigmondy.html#TauCeti.exists_prime_orderOf_eq)), and a prime modulo which `2` has order `n` for `n ≥ 2`, `n ≠ 6`. This is the form used in work on orders of finite linear groups.

**Primitive divisors of sums of powers** — for coprime `a > b > 0` there is a prime dividing `aⁿ + bⁿ` and no `aᵏ − bᵏ` with `0 < k < 2n`, except when `n = 1` with `a + b` a power of two, or at `(2, 1, 3)` ([`TauCeti.exists_prime_dvd_pow_add_pow_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Zsigmondy.html#TauCeti.exists_prime_dvd_pow_add_pow_iff)).

**Nonprimitive prime divisors of a cyclotomic value** — for coprime bases and `n ≠ 2`, a prime that divides `Φ_n(a,b)` and already divides an earlier `aᵏ − bᵏ` divides `n`, is its largest prime factor, and divides `Φ_n(a,b)` exactly once ([`Nat.Prime.multiplicity_homogeneousCyclotomic_of_not_primitive`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Cyclotomic.html#Nat.Prime.multiplicity_homogeneousCyclotomic_of_not_primitive)). This is the arithmetic core of the proof. The general formula for the multiplicity of any prime in `Φ_n(a,b)`, in terms of the order of `a/b`, is also proved ([`Nat.Prime.multiplicity_homogeneousCyclotomic_eq_ite`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Multiplicity.html#Nat.Prime.multiplicity_homogeneousCyclotomic_eq_ite)).

**The cyclotomic size estimate** — for `0 < b < a` and a prime `p ∣ n`, `p < Φ_n(a,b)` except at `(a, b, n, p) = (2, 1, 6, 3)`, which is the source of the sporadic exception ([`Nat.Prime.natCast_lt_homogeneousCyclotomic_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Zsigmondy.html#Nat.Prime.natCast_lt_homogeneousCyclotomic_iff)).

### Notable definitions and infrastructure

**The homogeneous cyclotomic value** — [`TauCeti.homogeneousCyclotomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Homogeneous.html#TauCeti.homogeneousCyclotomic) is the degree-`φ(n)` homogenization of `Φ_n` evaluated at `(a, b)`. It factors `aⁿ − bⁿ` over the divisors of `n` ([`TauCeti.prod_homogeneousCyclotomic_eq_pow_sub_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Homogeneous.html#TauCeti.prod_homogeneousCyclotomic_eq_pow_sub_pow)). It is symmetric for `n ≠ 1` because cyclotomic polynomials are palindromic, and it satisfies the expansion identities and the bounds `(a − b)^φ(n) < Φ_n(a,b) < (a + b)^φ(n)`. Every reduction in the proof passes through this definition.

**The order criterion** — for a prime `p ∤ b`, `p ∣ aᵏ − bᵏ` exactly when the order of `a/b` modulo `p` divides `k` ([`Nat.Prime.int_dvd_pow_sub_pow_iff_orderOf_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Order.html#Nat.Prime.int_dvd_pow_sub_pow_iff_orderOf_dvd)). For coprime bases, a prime is therefore primitive at `n` exactly when that order is `n` ([`Nat.Prime.primitive_divisor_iff_orderOf_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Order.html#Nat.Prime.primitive_divisor_iff_orderOf_eq)). This turns every divisibility question in the roadmap into one about multiplicative orders.

**Exact valuations of differences of powers** — for an odd prime, the valuation of `aᵏ − bᵏ` is zero off the multiples of the order of `a/b` and is given by lifting the exponent on them ([`Nat.Prime.multiplicity_pow_sub_pow_eq_ite_orderOf_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/Valuation.html#Nat.Prime.multiplicity_pow_sub_pow_eq_ite_orderOf_dvd)). Separate formulas handle `p = 2`.

### Roadmap coverage

All four layers are done. Layer 0 covers the cyclotomic value, its closed forms, symmetry, factorization, expansion identities and size bounds. Layer 1 covers the order criterion, primitivity as an order condition, nonprimitive divisors of `Φ_n(a,b)`, and exact valuations of both `aᵏ − bᵏ` and `Φ_n(a,b)`. Layer 2 covers the estimate `Φ_n(a,b) > P(n)`, existence, both converses, and exponents one and two. Layer 3 covers the order form, base one, sums of powers, and the `q^k ± 1` criteria. The README phrases its valuation targets with `padicValInt`, but the library states them with `multiplicity`, which carries the same content.

## The frontier

- **Large Zsigmondy primes** — primitive prime divisors that are large relative to `n`, in Feit's sense. The README places these in a separate roadmap. Nothing for them appears in the tree yet, and this roadmap supplies their foundation.
- **Downstream consumers** — the README names orders of finite linear groups and minimal faithful degrees as the intended users of the order-form corollaries. According to the README, no roadmap cites these results yet.
