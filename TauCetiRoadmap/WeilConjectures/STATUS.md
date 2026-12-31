<!--tauceti-status:v1 {"roadmap":"WeilConjectures","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer WC.0","remaining":"disjoint unions, base extension N_sr, reduced invariance, closed points as Frobenius orbits (§0.2), the rational geometric-Frobenius realization (§0.3)","state":"partial"},{"id":"Layer WC.1","remaining":"unconditional Euler/point-count identity, Möbius inversion, §1.1 carrier and q^(-s), rationality §§1.4-1.6, stacks, twists, inverse zeta, sieve, curve numerator","state":"partial"},{"id":"Layer WC.2","remaining":"determinant multiplier, half exponent, rational descent and the exact sign of the functional equation","state":"untouched"},{"id":"Layer WC.3","remaining":"separating integral factors by weight and the projective Weil factors","state":"untouched"},{"id":"Layer WC.4","remaining":"transport of Betti numbers to a complex fibre","state":"untouched"},{"id":"Layer WC.5","remaining":"geometric applications §§5.17-5.29, including the geometric half of §5.20 and the surface route to curve RH","state":"partial"},{"id":"Layer WC.6","remaining":"integral factors and signed equation for smooth proper schemes, toric and mixed extensions","state":"untouched"},{"id":"Layer WC.7","remaining":"Enriques projectivity, ascent, b2=10 equivalence and b1=0, b2=rho=10; numerical divisor descent; §§7.1-7.11 and 7.13-7.16","state":"partial"}],"readme_sha":"2d2b30a6dddbe9e102070507612411cc89a74d2cb5da39e8fda5460c4d531434","roadmap":"WeilConjectures","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: WeilConjectures

This file documents the status of the WeilConjectures roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** WC.5's numerical moment theory is essentially complete through its algebraic and analytic parts. WC.0 and WC.1 have their basic point-count and Euler-product theorems, and WC.7 has its first piece, the Enriques condition. Integral rationality, the cohomological factors, the functional equation and the Weil conjectures themselves have not been started.

### Named results

- **Absolute convergence of the arithmetic Euler product** — for a scheme of finite type over ℤ, the product of `(1 − #κ(x)^(−s))⁻¹` over closed points converges absolutely on some right half-plane. This is the acceptance statement of WC.1 §1.1 ([`arithmeticZeta_absoluteConvergence`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ArithmeticZeta.html#AlgebraicGeometry.Scheme.Hom.arithmeticZeta_absoluteConvergence)).
- **The closed-point divisor sum** — over a finite field, the number of points over the degree-`r` extension is `Σ_{d∣r} d·a_d`, where `a_d` counts the closed points of degree `d` ([`pointCount_eq_sum_closedPointDegrees`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/RationalPoint/ClosedPoint.html#AlgebraicGeometry.Scheme.Hom.pointCount_eq_sum_closedPointDegrees)).
- **The finite-spectrum moment criterion** — if the weighted power sums `Σ wᵢ αᵢⁿ` in a normed field are eventually bounded by `C·Rⁿ`, then every root whose copies have nonzero total weight has norm at most `R` ([`norm_le_of_grouped_moment_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/MomentBound.html#TauCeti.norm_le_of_grouped_moment_bound)).
- **Polynomial approximation of graded moments** — if graded alternating power sums of numbers of modulus `p^(i/2)` approximate `P(pⁿ)` to within `o(p^(sn/2))`, then the odd degrees above the cutoff are empty and the even ones consist of copies of `p^j` ([`graded_polynomial_approximation`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/GradedMomentApproximation.html#TauCeti.graded_polynomial_approximation)).
- **Reciprocal pairing forces equality** — in characteristic zero, bounded power sums together with a pairing `αᵢ·α_τ(i) = R²` give `|αᵢ| = R`. This is the numerical heart of curve RH ([`norm_eq_of_sum_pow_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/MomentBound.html#TauCeti.norm_eq_of_sum_pow_bound)).

### Notable definitions and infrastructure

- **The point-count zeta series** ([`pointCountZetaSeries`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/RationalPoint/Zeta.html#AlgebraicGeometry.Scheme.Hom.pointCountZetaSeries)) is `exp(Σ Nₙ Tⁿ/n)`. Whenever the counts satisfy the divisor sum, it is [the image of the integral Euler product](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/RationalPoint/Zeta.html#AlgebraicGeometry.Scheme.Hom.pointCountZetaSeries_eq_map_of_hasProd) `∏(1 − T^r)^(−e_r)` from ℤ⟦T⟧. Integral rationality will be stated for this series.
- **The moment numerator and denominator** ([`momentNumerator`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/MomentSeries.html#TauCeti.momentNumerator), [`momentDenominator`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/MomentSeries.html#TauCeti.momentDenominator)) present the weighted-moment series as `B/D` over any commutative ring. They carry the pole-cancellation criterion and the Newton and trace recurrences that link `det(1 − TF)` to its moments.
- **The Enriques condition** ([`IsEnriques`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EnriquesSurface/Basic.html#TauCeti.AlgebraicGeometry.IsEnriques)) asks for a smooth proper geometrically integral surface with a numerically trivial canonical class and `χ(𝒪_X) = 1`, which includes the nonclassical surfaces of characteristic two. It is invariant under isomorphism and [descends along field extensions](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EnriquesSurface/BaseChange.html#TauCeti.AlgebraicGeometry.isEnriques_of_isPullback), and it already gives adjunction and the `−2`-curve characterization on projective Enriques surfaces.

### Roadmap coverage

**WC.5** is partial. Its algebraic and analytic core is proved: §§5.1–5.16 and the algebraic half of §5.20. None of the geometric applications in §§5.17–5.29 has landed.

**WC.1** is partial. Proved so far are:
- the convergence theorem of §1.1;
- the closed-point divisor sum of §1.3, but not its Möbius-inverted form;
- the Euler-product comparison of §1.2, under a divisor-sum hypothesis;
- groupoid mass (§1.7) and signed configurations (§1.12).

**WC.0** is partial. The tree index has:
- finiteness of points over finite fields;
- [independence of the count from the model of the extension](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/RationalPoint/Frobenius.html#AlgebraicGeometry.Scheme.Hom.pointCount_eq_numberOfRationalPoints);
- multiplicativity in fibre products;
- [point counts as Frobenius fixed points](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/RationalPoint/Frobenius.html#AlgebraicGeometry.Scheme.Hom.pointCount_eq_natCard_fixedPoints_frobeniusAlgEquivOfAlgebraic_pow);
- closed points of each degree.

Missing from WC.0 are disjoint-union additivity, `Nₛᵣ` under base extension, invariance under passing to the reduced scheme, the explicit identification of closed points with Frobenius orbits, and the cohomological realization of §0.3.

**WC.7** is partial, with only the Enriques definition and its first API from §7.12.

**WC.2, WC.3, WC.4 and WC.6** are untouched.

## The frontier

- **Assembling the Euler product and the point-count series (WC.1 §§1.1–1.3).** Combine the divisor sum with the conditional comparison into an unconditional identity. Then add the Möbius-inverted count, disjoint unions and base extension, the formal Dirichlet-series carrier, and agreement `ζ_X(s) = Z_X(q^(−s))` on the convergence half-plane.
- **Enriques invariants (WC.7 §7.12).** Prove projectivity, which the curve results currently assume. Then prove ascent along field extensions, the equivalence with the `b₂ = 10` convention, and `b₁ = 0` and `b₂ = ρ = 10`. The invariants also need the numerical Picard local system, which is not yet present.
- **Inverse zeta and configuration coefficients (WC.1 §1.13).** The combinatorics is done. What remains is the identification with Frobenius on geometric points, which needs SchemeAndStackFoundations Layer 1.
- **Integral rationality (WC.1 §§1.4–1.6).** This needs the cohomological determinant comparison and `normalized_integral_zeta_presentation`. They wait on WC.0 §0.3, the supplied trace formula and DeligneWeightsAndPurity §1.10.
- **Geometric uses of the moment theory (WC.5 §§5.17–5.29).** The all-extension Weil estimate and the polynomial-count theorems need WC.3's projective factors. The surface route to curve RH needs the Hodge index theorem.
