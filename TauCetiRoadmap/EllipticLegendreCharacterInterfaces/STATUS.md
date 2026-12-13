<!--tauceti-status:v1 {"roadmap":"EllipticLegendreCharacterInterfaces","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"unit parameters at good odd primes, then odd support and divisibility of the character conductor","state":"untouched"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the half (i, 1 - i) on y^2 = x^3 - x, no order-eight point and exact 2-adic valuation 3 of the count for q = 5 mod 8","state":"partial"},{"id":"Layer 4","remaining":"the corrected order-four point on L(2, lambda) with its doubling, exact order and third descent class","state":"untouched"},{"id":"Layer 5","state":"done"}],"readme_sha":"19c0a9391ba21273ade704ec69052c2c3c9676fb38ec695903de9e1e3c900e8b","roadmap":"EllipticLegendreCharacterInterfaces","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: EllipticLegendreCharacterInterfaces

This file documents the status of the EllipticLegendreCharacterInterfaces roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are complete: the Legendre models and normalization (Layer 0), the root-by-root reading of two-descent ending in the halving criterion (Layer 2), and the character-sum point count with the twist trace formula (Layer 5). Layer 3 has its general subgroup theorem but not the finer statements about y² = x³ − x. Good reduction and character conductors (Layer 1) and the order-four witness (Layer 4) have not begun.

### Named results

- **The Legendre normalization** — over a field with 2 ≠ 0, an elliptic curve with exactly four rational points killed by 2 is carried by a change of coordinates to y² = x(x − d)(x − dλ) with d ≠ 0 and λ ≠ 0, 1 ([`exists_scaledLegendre_of_full_two_torsion`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Legendre/Normalization.html#WeierstrassCurve.exists_scaledLegendre_of_full_two_torsion)).
- **The Legendre halving criterion** — a point (x, y) of the scaled Legendre curve is twice a rational point exactly when x, x − d and x − dλ are all squares in the field, zero counting as a square ([`scaledLegendre_halving_iff_squares`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Legendre/Descent.html#TauCeti.scaledLegendre_halving_iff_squares)).
- **The two-by-four subgroup over finite fields** — over a finite field with 2 ≠ 0, the points of y² = x(x − 1)(x − η²) with η ≠ 0 and η² ≠ 1 contain a copy of ℤ/2 × ℤ/4 ([`legendre_two_by_four_subgroup`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Legendre/FiniteFieldTorsion.html#TauCeti.legendre_two_by_four_subgroup)), so [8 divides the point count](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Legendre/FiniteFieldTorsion.html#TauCeti.eight_dvd_pointCount_legendre_sq).
- **The point count as a character sum** — over an odd finite field with q elements, y² = f(x) with f a monic cubic has q + 1 + Σₓ χ(f(x)) projective points, singular equations included ([`pointCount_eq_card_add_sum_quadraticChar_of_isCharNeTwoNF`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CharacterSum.html#WeierstrassCurve.pointCount_eq_card_add_sum_quadraticChar_of_isCharNeTwoNF)).
- **The trace of a quadratic twist** — over an odd finite field, twisting by parameters (t, n) multiplies the Frobenius trace by χ(t² − 4n) ([`frobeniusTrace_quadraticTwistOf`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CharacterSum.html#WeierstrassCurve.frobeniusTrace_quadraticTwistOf)).

### Notable definitions and infrastructure

- The [scaled Legendre equation](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Legendre/Equation.html#TauCeti.scaledLegendre) L(d, λ), defined over every commutative ring. It is identified with a quadratic twist of the [Legendre equation](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Legendre/Equation.html#TauCeti.legendre) of twisting discriminant d, and with the Frey curve at (A, B) = (d, −dλ). Rescaling d by a square gives an [isomorphism of point groups](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Legendre/Equation.html#TauCeti.scaledLegendrePointEquiv).
- The [split square-class reading](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Legendre/Descent.html#TauCeti.scaledLegendreSquareClassEquiv), which identifies the square classes of the cubic algebra with triples of square classes of the field, in the root order 0, d, dλ. The descent map then has explicit formulas away from the roots and at each root, with product one. This turns the existing descent kernel theorem into the halving criterion.
- The [three labelled points of order two](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Legendre/TwoTorsion.html#TauCeti.scaledLegendreRootPoint), proved to be exactly the nonzero points killed by 2. Together with the six [labelled Legendre parameters](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Legendre/Parameters.html#TauCeti.legendreParameters) of the root orderings, they give later layers the actual points rather than a count.

### Roadmap coverage

Layers 0, 2 and 5 are done. In Layer 5 the symmetric-cubic statement of §5.1 is proved in a more general form: any model with b₂ = b₆ = 0 has trace zero and q + 1 points when −1 is a nonsquare. It is not proved under the roadmap's name `symmetric_cubic_trace_zero`. Layer 3 is partial. §3.1 is done, but the explicit half (i, 1 − i) of (0, 0) on y² = x³ − x (§3.2), the absence of order-eight points for q ≡ 5 mod 8 (§3.6) and the exact 2-adic valuation of the count (§3.7) are missing. Layers 1 and 4 are untouched.

## The frontier

- **The minus-one half (§3.2)** — the point (i, 1 − i) on y² = x³ − x for i² = −1, with 2P = (0, 0), exact order four and first descent class [i]. Its inputs, including the nonroot descent formula, are in place.
- **No order-eight point and the exact two-part (§§3.6–3.7)** — for q ≡ 5 mod 8, rule out order eight via the halving criterion and the root descent tuples, then show that the count of y² = x³ − x has 2-adic valuation exactly 3. This follows §3.2.
- **The order-four witness on the twist by two (§4.1)** — the point (2λ + 4itv, 8itv(t + iv)) on L(2, λ), with the corrected y-coordinate. Its inputs from Layers 0 and 2 are in place.
- **Unit parameters at good odd primes (§§1.1–1.3)** — nonintegral parameters force nonintegral j, then good reduction gives unit parameters. The roadmap draws the potential-good-reduction input from EllipticCurves Layer 4.
- **Character conductors (§§1.4–1.5)** — odd conductor primes of the character of ωλ are bad primes, and divide the elliptic conductor. They need the square-class character of ClassicalArithmeticCompletion §1.51 and the conductor comparison of NeronModelsAndSemistableAbelianVarieties §5.3g, whose status is not established here.
