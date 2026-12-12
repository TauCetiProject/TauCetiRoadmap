<!--tauceti-status:v1 {"roadmap":"IrreducibilityCriteriaAndPrimeDivisors","to_sha":"0ad56898acd612932cd1b43df90a95bf37ea0ad9","ts":"2026-12-11T01:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Ostrowski's theorem for products, the segment criterion and the Laurent form","state":"unassessed"},{"id":"Layer 2","remaining":"Brauer's criterion (2.2): the one-outer-root count and the irreducibility it implies","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"3ec39e457733c36c795cdff4e62916f760f0f1985a86b06905358b41da569385","roadmap":"IrreducibilityCriteriaAndPrimeDivisors","to_sha":"0ad56898acd612932cd1b43df90a95bf37ea0ad9"}-->
# Status: IrreducibilityCriteriaAndPrimeDivisors

This file documents the status of the IrreducibilityCriteriaAndPrimeDivisors roadmap up until `0ad5689` (2026-12-11T01:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is new. Osada's criterion, the first section of Layer 2, is the only part with recorded work, and it is complete. Brauer's criterion, the rest of Layer 2, has not started, and no work on Layers 3–7 has been reported.

### Named results

- **Osada's criterion** — a monic integer polynomial whose constant term is ±p, with p prime and p > 1 + |a₁| + ⋯ + |aₙ₋₁|, is irreducible ([`Polynomial.Monic.irreducible_of_osada`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/OsadaCriterion.html#Polynomial.Monic.irreducible_of_osada)).
- **Osada's criterion with equality** — with the weak inequality the same conclusion holds provided no complex root is a root of unity ([`Polynomial.Monic.irreducible_of_osada_of_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/OsadaCriterion.html#Polynomial.Monic.irreducible_of_osada_of_le)).
- **Osada's root location** — under the strict inequality every complex root lies outside the closed unit disc ([`Polynomial.Monic.one_lt_norm_of_osada`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/OsadaCriterion.html#Polynomial.Monic.one_lt_norm_of_osada)); under the weak one, outside the open disc.
- **Kronecker's theorem for a unit constant coefficient** — if an integer polynomial has constant term ±1 and no root inside the open unit disc, every root is a root of unity ([`Polynomial.pow_eq_one_of_isUnit_coeff_zero_of_one_le_norm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MahlerMeasure.html#Polynomial.pow_eq_one_of_isUnit_coeff_zero_of_one_le_norm)).

### Notable definitions and infrastructure

- **The Mahler measure of a polynomial with no roots inside the unit disc** is the absolute value of its constant coefficient ([`Polynomial.mahlerMeasure_eq_norm_coeff_zero_of_one_le_norm`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/MahlerMeasure.html#Polynomial.mahlerMeasure_eq_norm_coeff_zero_of_one_le_norm)). This lets the equality case reach Kronecker's theorem through the Mahler measure, where the roadmap had suggested a route through number-field embeddings.

### Roadmap coverage

Layer 2 (a dominant coefficient) is partial. Section 2.1, Osada's criterion, is done: all three targets are proved, including the equality case. Section 2.2, Brauer's criterion and its root count, is open. Perron's criterion (2.3) belongs to another roadmap and is not a target here. Layer 1 (Newton polytopes and Ostrowski's theorem) is unassessed. Tau Ceti has Newton-polytope modules for polynomials and Laurent polynomials, but the material available here does not show any of Ostrowski's statements. Layers 3 (small values), 4 (trinomials), 5 (integer-valued polynomials), 6 (prime divisors) and 7 (Hilbert's irreducibility theorem on a progression) have no reported work.

## The frontier

- **Brauer's criterion** — needs the root count (`card_outer_roots_brauer`): the polynomial xⁿ − c₁xⁿ⁻¹ − ⋯ − cₙ with c₁ ≥ ⋯ ≥ cₙ ≥ 1 has exactly one root in |z| ≥ 1. The proof uses Rouché's theorem plus a separate argument on the unit circle. Irreducibility then follows from Tau Ceti's outer-root criterion, and all three suppliers are already in Tau Ceti.
- **Ostrowski's theorem** — the Newton polytope of a product is the Minkowski sum of the factors' polytopes, over a commutative semiring without zero divisors. The segment criterion and the Laurent form follow from it. Layer 1 is independent of the other layers.
- **Pólya's theorem and Schur's products** — Layer 3's elementary half, starting from Pólya's lemma (some value |g(d)| ≥ k!/2ᵏ among any k + 1 integers). The truncated exponential also needs Tau Ceti's Newton slopes.
- **The fixed divisor** — the gcd of the values of a primitive integer polynomial divides (deg f)!. This Layer 5 result is a prerequisite for the prime-divisor theorems of Layer 6, which in turn feed Hilbert's theorem on a progression in Layer 7.
- **Ljunggren's theorem** — Layer 4: the trinomial xⁿ + εxᵐ + ε′ is irreducible outside three explicit families. This layer is independent of the others.
