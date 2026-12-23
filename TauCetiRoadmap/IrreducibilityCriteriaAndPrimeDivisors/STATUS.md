<!--tauceti-status:v1 {"roadmap":"IrreducibilityCriteriaAndPrimeDivisors","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Laurent polynomials (1.4): a Newton polytope on AddMonoidAlgebra R (σ →₀ ℤ) without the origin, and Ostrowski's theorem for it","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the truncated exponential (3.3): slope multiplicities, its p-adic slopes, factor degrees and irreducibility","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"3ec39e457733c36c795cdff4e62916f760f0f1985a86b06905358b41da569385","roadmap":"IrreducibilityCriteriaAndPrimeDivisors","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: IrreducibilityCriteriaAndPrimeDivisors

This file documents the status of the IrreducibilityCriteriaAndPrimeDivisors roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 (a dominant coefficient) is done, with both Osada's and Brauer's criteria. Layers 1 (Newton polytopes) and 3 (small values) are done except for one section each: the Laurent form of Ostrowski's theorem and the truncated exponential. Layers 4–7, on trinomials, integer-valued polynomials, prime divisors and Hilbert's theorem on a progression, have not begun.

### Named results

- **Ostrowski's theorem** — over a commutative semiring without zero divisors, the Newton polytope of a product of polynomials in several variables is the Minkowski sum of the Newton polytopes ([`MvPolynomial.newtonPolytope_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/NewtonPolytope.html#MvPolynomial.newtonPolytope_mul)). The segment criterion is a consequence: over a field, a polynomial no variable divides whose polytope is a lattice segment with no interior lattice points is irreducible ([`MvPolynomial.irreducible_of_newtonPolytope_eq_segment`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/NewtonPolytope.html#MvPolynomial.irreducible_of_newtonPolytope_eq_segment)).
- **Brauer's criterion** — for integers c₁ ≥ ⋯ ≥ cₙ ≥ 1, xⁿ − c₁xⁿ⁻¹ − ⋯ − cₙ has exactly one complex root in |z| ≥ 1 and is irreducible ([`TauCeti.irreducible_of_brauer`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Irreducible/Brauer.html#TauCeti.irreducible_of_brauer)).
- **Osada's criterion** — a monic integer polynomial with constant term ±p, p prime and p > 1 + |a₁| + ⋯ + |aₙ₋₁|, is irreducible; with equality it is irreducible when no root is a root of unity ([`Polynomial.Monic.irreducible_of_osada`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/OsadaCriterion.html#Polynomial.Monic.irreducible_of_osada)).
- **Schur's theorem with the plus sign** — for distinct integers aᵢ, (x − a₁)⋯(x − aₙ) + 1 is irreducible in ℤ[X] exactly when the aᵢ are neither {c, c + 2} nor four consecutive integers ([`TauCeti.irreducible_prod_X_sub_C_add_one_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Irreducible/SchurProducts.html#TauCeti.irreducible_prod_X_sub_C_add_one_iff)). The minus-sign product and the product of squares plus one are always irreducible.
- **Pólya's theorem** — an integer polynomial of degree n ≥ 1 whose values at n distinct integers are nonzero and below m!/2ᵐ in absolute value, m = ⌈n/2⌉, is irreducible over ℚ ([`TauCeti.irreducible_of_abs_eval_lt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Polya.html#TauCeti.irreducible_of_abs_eval_lt)).

### Notable definitions and infrastructure

- **Rouché's theorem for complex polynomials** counts roots with multiplicity in an open disc when |p − q| < |p| + |q| on its boundary circle ([`Polynomial.countP_roots_dist_lt_eq_of_norm_sub_lt_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ContinuousLog/Rouche.html#Polynomial.countP_roots_dist_lt_eq_of_norm_sub_lt_add)). It is what turns Brauer's estimate on a circle into a root count.
- **Unique decomposition at extreme points**: an extreme point of conv A + conv B is a + b for exactly one pair ([`TauCeti.existsUnique_add_of_mem_extremePoints`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Extreme.html#TauCeti.existsUnique_add_of_mem_extremePoints)). This is the convexity input to Ostrowski's theorem and to the rule that coefficients multiply at extreme points.
- **The Mahler measure of a polynomial with no roots inside the unit disc** is the absolute value of its constant coefficient ([`Polynomial.mahlerMeasure_eq_norm_coeff_zero_of_one_le_norm`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/MahlerMeasure.html#Polynomial.mahlerMeasure_eq_norm_coeff_zero_of_one_le_norm)). Through it the equality case of Osada's criterion reaches Kronecker's theorem.

### Roadmap coverage

Layer 2 is done: Osada's criterion with its equality case and root location, and Brauer's root count and criterion. Layer 1 is partial. Ostrowski's theorem for polynomials is done, together with the inclusion, coefficients at extreme points, powers, direction spaces and the segment criterion (1.2–1.3). The Laurent section 1.4 is missing: the tree has no Newton polytope on `AddMonoidAlgebra R (σ →₀ ℤ)` and no product theorem for Laurent polynomials. Layer 3 is partial. Pólya's lemma and theorem (3.1) and all three of Schur's product theorems with the exceptional sets (3.2) are done. The truncated exponential (3.3) is missing: neither its slopes, nor the degrees of its factors, nor its irreducibility are in the tree, and the slope-multiplicity lemma it needs is not there either. Layers 4–7 are untouched: the tree has no Ljunggren exceptional set, fixed-divisor theorem, `primeDivisors` or parameter specialization.

## The frontier

- **The truncated exponential** — the irreducibility of 1 + x + ⋯ + xⁿ/n! over ℚ through its p-adic Newton polygons. The README's route first needs the multiplicity form of the denominator lemma for Newton slopes, then the slopes of the polygon and the divisibility of factor degrees. Tau Ceti's Newton-slope API is the supplier.
- **Ostrowski's theorem for Laurent polynomials** — a Newton polytope on `AddMonoidAlgebra R (σ →₀ ℤ)` without the origin adjoined, with the inclusion and the product equality. The existing Laurent polytope [`TauCeti.LaurentRing.newtonPolytope`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/NewtonPolytope.html#TauCeti.LaurentRing.newtonPolytope) adjoins the origin, so it is not the roadmap's object. The README suggests clearing negative exponents and reducing to the polynomial case, which is now done.
- **Ljunggren's theorem** — Layer 4: the exceptional pattern, common roots with the mirror, and the irreducibility of non-exceptional xⁿ + εxᵐ + ε′ via Mathlib's unit-trinomial criterion. It is independent of the other layers.
- **The fixed divisor** — Layer 5: a primitive integer polynomial's fixed divisor divides (deg f)!. With the rational-function statement it opens Layer 6, which in turn feeds Hilbert's theorem on a progression in Layer 7.
