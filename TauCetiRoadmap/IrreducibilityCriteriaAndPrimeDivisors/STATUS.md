<!--tauceti-status:v1 {"roadmap":"IrreducibilityCriteriaAndPrimeDivisors","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Schur's example (6.3): every prime is a prime divisor of (x² − 2)(x² − 3)(x² − 6)","state":"partial"},{"id":"Layer 7","remaining":"MvPolynomial.specialize (7.1), integral specializations and Schinzel's Lemma 2 (7.2), and Theorem 46 (7.4)","state":"partial"}],"readme_sha":"3ec39e457733c36c795cdff4e62916f760f0f1985a86b06905358b41da569385","roadmap":"IrreducibilityCriteriaAndPrimeDivisors","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: IrreducibilityCriteriaAndPrimeDivisors

This file documents the status of the IrreducibilityCriteriaAndPrimeDivisors roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 5 are done: Newton polytopes, the dominant-coefficient criteria, small values with the truncated exponential, Ljunggren's trinomials, and integer-valued polynomials. Layer 6 (prime divisors) lacks only Schur's example. Of Layer 7 (Hilbert's theorem on a progression), only the resolvent reduction is in.

### Named results

- **Schur's theorem on the truncated exponential** — 1 + x + ⋯ + xⁿ/n! is irreducible over ℚ for every n ≥ 1. The proof is Coleman's through p-adic Newton polygons, which show that n divides the degree of every factor ([`PowerSeries.irreducible_trunc_exp`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NewtonPolygon/TruncatedExp.html#PowerSeries.irreducible_trunc_exp)).
- **Ljunggren's theorem** — for 0 < m < n, xⁿ + εxᵐ + ε′ is irreducible unless it fits the exceptional pattern ([`TauCeti.irreducible_X_pow_add_C_mul_X_pow_add_C`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Irreducible/Ljunggren.html#TauCeti.irreducible_X_pow_add_C_mul_X_pow_add_C)). When n ≠ 2m, an exceptional trinomial is x^(2d) + cx^d + 1 times an irreducible cofactor, d = gcd(n, m) ([`IsLjunggrenExceptional.exists_eq_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Irreducible/Ljunggren/Factorization.html#TauCeti.IsLjunggrenExceptional.exists_eq_mul)). In particular, xⁿ + x + 1 is irreducible exactly when n = 2 or n ≢ 2 mod 3.
- **Ostrowski's theorem** — over a semiring without zero divisors, the Newton polytope of a product is the Minkowski sum of the polytopes of the factors. This holds for polynomials in several variables ([`MvPolynomial.newtonPolytope_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/NewtonPolytope.html#MvPolynomial.newtonPolytope_mul)) and for Laurent polynomials.
- **Schur's theorem on prime divisors** — a nonconstant integer-valued polynomial has infinitely many prime divisors. It is the one-polynomial case of the infinitude of common prime divisors of a finite family ([`Polynomial.infinite_primeDivisors`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeFactors/Common.html#Polynomial.infinite_primeDivisors)).
- **Primes without roots** — by Jordan's lemma and Chebotarev, a polynomial over the integers of a number field K that is irreducible over K and has degree at least two has no root modulo infinitely many primes ([`TauCeti.infinite_setOf_forall_eval_notMem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Primes/WithoutRoots.html#TauCeti.infinite_setOf_forall_eval_notMem)). Over ℚ, such a polynomial misses infinitely many primes as prime divisors.

### Notable definitions and infrastructure

- **Prime divisors of a polynomial**: the primes dividing some nonzero integer value of f ∈ ℚ[X] at an integer ([`Polynomial.primeDivisors`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeFactors/PolynomialValues.html#Polynomial.primeDivisors)). For an integer polynomial they are exactly the primes modulo which f has a root, and this lets every theorem of Layer 6 be stated as a statement about roots modulo p.
- **The factor resolvent** of a monic polynomial is a monic polynomial whose roots are the products of a transform over the proper sub-multisets of roots ([`Polynomial.factorResolvent`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resolvent.html#Polynomial.factorResolvent)). It commutes with ring maps, so irreducibility after specialization reduces to the absence of a root, which is what Theorem 46 needs.
- **Slope multiplicities**: when the coefficient heights are integers, the denominator of a Newton slope divides its multiplicity ([`Polynomial.den_dvd_count_newtonSlopes`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NewtonPolygon/Slopes.html#Polynomial.den_dvd_count_newtonSlopes)). The truncated exponential has several slopes, so it needs this lemma.

### Roadmap coverage

Layers 1 to 5 are done. Layer 1 has Ostrowski's theorem in both forms and the segment criterion. Layer 2 has Osada's and Brauer's criteria. Layer 3 has Pólya's theorem, Schur's three product theorems and the truncated exponential. Layer 4 has Ljunggren's irreducibility, the exceptional factorization and the classification of xⁿ + x + 1. Layer 5 has the fixed divisor of a primitive polynomial ([`IsPrimitive.dvd_factorial_of_forall_dvd_eval`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/FixedDivisor.html#Polynomial.IsPrimitive.dvd_factorial_of_forall_dvd_eval)) and the theorem on rational functions with integer values. Layer 6 is partial. Sections 6.1, 6.2 and 6.4 are done, as is the rational-root half of 6.3. The tree has nothing for Schur's example `mem_primeDivisors_X_sq_sub_two_mul`. Layer 7 is partial. The resolvent reduction (7.3) is done ([`Polynomial.exists_monic_resolvent`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resolvent.html#Polynomial.exists_monic_resolvent)). The tree has no `MvPolynomial.specialize`, no integral specialization or Schinzel's Lemma 2 (7.2), and no Theorem 46 (7.4).

## The frontier

- **Schur's example** — every prime is a prime divisor of (x² − 2)(x² − 3)(x² − 6). For odd p, one of 2, 3, 6 is a square mod p by multiplicativity of the Legendre symbol, and 2 divides f(0) = −36. This is the last piece of Layer 6.
- **Specialization** — the map `MvPolynomial.specialize` sends the parameter variables to t and keeps the others, with its two evaluation lemmas. The tree has a related `MvPolynomial.specializeExcept`, which may serve as its implementation.
- **Integral specializations and Schinzel's Lemma 2** — an irreducible monic H over a number field has an irreducible specialization at an integer point, and a residue class on which H has no root in K. Primes without roots (6.4) is now available. The route also needs the thin-set count of [InverseGaloisAndArithmeticFundamentalGroups] IG.2.5, which a search of the tree did not turn up.
- **Hilbert's irreducibility theorem on a progression** — Schinzel's Theorem 46 and its one-parameter corollary. These need 7.1 and 7.2. The resolvent reduction and the Kronecker substitution it uses are in place.
