<!--tauceti-status:v1 {"roadmap":"WeilConjectures","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer WC.0","remaining":"disjoint unions, base extension N_sr, reduced invariance, closed points as Frobenius orbits (§0.2), the rational geometric-Frobenius realization (§0.3)","state":"partial"},{"id":"Layer WC.1","remaining":"§1.1 Dirichlet carrier and q^(-s), products and base extension of the series, rationality §§1.4-1.6, stacks, twists, inverse zeta, sieve, curve numerator","state":"partial"},{"id":"Layer WC.2","remaining":"determinant multiplier, half exponent, rational descent and the exact sign of the functional equation","state":"untouched"},{"id":"Layer WC.3","remaining":"separating integral factors by weight and the projective Weil factors","state":"untouched"},{"id":"Layer WC.4","remaining":"transport of Betti numbers to a complex fibre","state":"untouched"},{"id":"Layer WC.5","remaining":"geometric applications §§5.17-5.29, including the geometric half of §5.20 and the surface route to curve RH","state":"partial"},{"id":"Layer WC.6","remaining":"integral factors and signed equation for smooth proper schemes, toric and mixed extensions","state":"untouched"},{"id":"Layer WC.7","remaining":"Enriques projectivity, b2=10 equivalence, b1=0 and b2=rho=10; numerical Picard local system and cycle map; §§7.1-7.11, 7.13-7.16","state":"partial"}],"readme_sha":"2d2b30a6dddbe9e102070507612411cc89a74d2cb5da39e8fda5460c4d531434","roadmap":"WeilConjectures","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: WeilConjectures

This file documents the status of the WeilConjectures roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** WC.5's numerical moment theory is essentially complete in its algebraic and analytic parts. WC.1's point-count arithmetic now has its Euler product, Möbius inversion and convergence theorem. WC.0 has its basic point counts, and WC.7 has the Enriques condition with full field-extension invariance. Integral rationality, the cohomological factors, the functional equation and the Weil conjectures themselves have not begun.

### Named results

- **The Euler product of the point-count zeta series** — for a scheme of finite type over a finite field, `exp(Σ Nₙ Xⁿ/n)` is the image in ℚ⟦X⟧ of the integral product `∏ₓ (1 − X^deg x)⁻¹` over closed points. No hypothesis on the counts is needed ([`pointCountZetaSeries_eq_map_closedPointEulerProduct`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/RationalPoint/Zeta.html#AlgebraicGeometry.Scheme.Hom.pointCountZetaSeries_eq_map_closedPointEulerProduct)).
- **Closed-point Möbius inversion** — the [divisor sum](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/RationalPoint/ClosedPoint.html#AlgebraicGeometry.Scheme.Hom.pointCount_eq_sum_closedPointDegrees) `N_r = Σ_{d∣r} d·a_d` inverts to `r·a_r = Σ_{d∣r} μ(d) N_{r/d}`, so that sum is divisible by `r` and nonnegative ([`natCast_mul_closedPointCount_eq_sum_moebius_mul_pointCount`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/RationalPoint/ClosedPoint.html#AlgebraicGeometry.Scheme.Hom.natCast_mul_closedPointCount_eq_sum_moebius_mul_pointCount)).
- **Absolute convergence of the arithmetic Euler product** — for a scheme of finite type over ℤ, the product of `(1 − #κ(x)^(−s))⁻¹` over closed points converges absolutely on some right half-plane.([`arithmeticZeta_absoluteConvergence`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ArithmeticZeta.html#AlgebraicGeometry.Scheme.Hom.arithmeticZeta_absoluteConvergence)).
- **The finite-spectrum moment criterion** — if the weighted power sums `Σ wᵢ αᵢⁿ` in a normed field are eventually bounded by `C·Rⁿ`, then every root whose copies have nonzero total weight has norm at most `R` ([`norm_le_of_grouped_moment_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Field/MomentBound.html#TauCeti.norm_le_of_grouped_moment_bound)).
- **Polynomial approximation of graded moments** — suppose graded alternating power sums of numbers of modulus `p^(i/2)` approximate `P(pⁿ)` to within `o(p^(sn/2))`. Then the odd degrees above the cutoff are empty, and the even ones consist of copies of `p^j` ([`graded_polynomial_approximation`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/GradedMomentApproximation.html#TauCeti.graded_polynomial_approximation)).

### Notable definitions and infrastructure

- **The point-count zeta series and the closed-point Euler product.** The [zeta series](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/RationalPoint/Zeta.html#AlgebraicGeometry.Scheme.Hom.pointCountZetaSeries) `exp(Σ Nₙ Tⁿ/n)` has a counterpart in ℤ⟦T⟧, the [Euler product](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/RationalPoint/Zeta.html#AlgebraicGeometry.Scheme.Hom.closedPointEulerProduct) `∏ᵣ (1 − Tʳ)^(−aᵣ)`. Its coefficients count effective zero-cycles, and integral rationality will be stated for it.
- **The moment numerator and denominator** ([`momentNumerator`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/MomentSeries.html#TauCeti.momentNumerator), [`momentDenominator`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/MomentSeries.html#TauCeti.momentDenominator)) present the weighted-moment series as `B/D` over any commutative ring. They carry the pole-cancellation criterion and the Newton and trace recurrences.
- **The Enriques condition** ([`IsEnriques`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EnriquesSurface/Basic.html#TauCeti.AlgebraicGeometry.IsEnriques)) asks for a smooth proper geometrically integral surface with a numerically trivial canonical class and `χ(𝒪_X) = 1`. This includes the nonclassical surfaces of characteristic two. The condition is [preserved and reflected by field extension](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EnriquesSurface/BaseChange.html#TauCeti.AlgebraicGeometry.isEnriques_iff_of_isPullback), because numerical equivalence on such surfaces is invariant under extending the ground field.

### Roadmap coverage

**WC.5** is partial. Its algebraic and analytic core, §§5.1–5.16 and the algebraic half of §5.20, is proved, including reciprocal pairing. None of the geometric applications in §§5.17–5.29 has landed.

**WC.1** is partial. Proved so far:
- the convergence theorem of §1.1;
- the unconditional Euler-product comparison of §1.2;
- all of §1.3, the divisor sum, Möbius inversion, divisibility and nonnegativity;
- groupoid mass (§1.7) and signed configurations (§1.12).

Still missing from WC.1:
- the formal Dirichlet carrier and the substitution `q^(−s)`;
- products over disjoint unions and base extension for the series;
- rationality (§§1.4–1.6);
- stacks, twists, inverse zeta, the sieve and the curve numerator.

**WC.0** is partial. It has finiteness, independence of the extension model, fibre-product multiplicativity, counts as Frobenius fixed points, and closed points of each degree. It lacks disjoint-union additivity, `N_{sr}` under base extension, invariance under reduction, closed points as Frobenius orbits, and §0.3.

**WC.7** is partial. Of §7.12 it has the Enriques condition with isomorphism and field-extension invariance, and the numerical group of line-bundle classes with torsion-freeness and base-field compatibility.

**WC.2, WC.3, WC.4 and WC.6** are untouched.

## The frontier

- **Finishing the finite-field zeta series (WC.0, WC.1 §§1.1–1.2).** What remains is additivity over disjoint unions and the product rule for open–closed decompositions, the `N_{sr}` substitution under base extension, and invariance under reduction. Then comes the formal Dirichlet-series carrier with agreement `ζ_X(s) = Z_X(q^(−s))` on the convergence half-plane.
- **Enriques invariants (WC.7 §7.12).** Prove projectivity of the surfaces, which the curve results still assume, then the equivalence with the `b₂ = 10` convention and the invariants `b₁ = 0`, `b₂ = ρ = 10`.
- **The numerical Picard local system (WC.7 §7.12).** The numerical quotient and its field-extension compatibility exist. Still needed are the continuous Galois action, finite rank, and the rational cycle map to `H²(1)`.
- **Inverse zeta and configuration coefficients (WC.1 §1.13).** The combinatorics is done; the identification with Frobenius on geometric points needs SchemeAndStackFoundations Layer 1.
- **Integral rationality (WC.1 §§1.4–1.6).** This needs the cohomological determinant comparison and `normalized_integral_zeta_presentation`, which wait on WC.0 §0.3, the supplied trace formula and DeligneWeightsAndPurity §1.10.
