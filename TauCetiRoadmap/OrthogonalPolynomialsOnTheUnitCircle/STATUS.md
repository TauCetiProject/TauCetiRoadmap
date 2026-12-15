<!--tauceti-status:v1 {"roadmap":"OrthogonalPolynomialsOnTheUnitCircle","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"arcMeasure and IsNontrivial; reversedPoly, verblunsky and the Szegő recursion; the norm formula, zeros in the disc, Toeplitz determinants","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"9f4aaa6d0dad0cc6f4524f43a1ee55ade160fcc55d936a5c54ce95b220d31d44","roadmap":"OrthogonalPolynomialsOnTheUnitCircle","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: OrthogonalPolynomialsOnTheUnitCircle

This file documents the status of the OrthogonalPolynomialsOnTheUnitCircle roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening section of Layer 1 is in place: the monic orthogonal polynomials of a measure on the circle, with orthogonality and the extremal property. The Szegő recursion and everything that depends on it (Verblunsky coefficients, norms, zeros, Toeplitz determinants) have not begun. Layers 2–4, covering Geronimus, Verblunsky, the CMV matrix and Szegő's theorems, are untouched.

### Named results

- **Orthogonality of the monic orthogonal polynomials**: `Φₙ` is monic of degree `n` and orthogonal in `L²(μ)` to `1, z, …, zⁿ⁻¹`. No nontriviality hypothesis is needed ([`monicOP_monic_and_orthogonal`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/Basic.html#TauCeti.monicOP_monic_and_orthogonal)). For a finite measure it extends to [orthogonality against every polynomial of lower degree](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/Basic.html#TauCeti.polyInner_monicOP_eq_zero_of_degree_lt).
- **The extremal property**: among monic polynomials of degree `n`, `Φₙ` has the least `L²(μ)` norm (Golinskii, Theorem 9.1.1) ([`polyInner_monicOP_le`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/Basic.html#TauCeti.polyInner_monicOP_le)).

### Notable definitions and infrastructure

- **The circle inner product** [`polyInner`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/Basic.html#TauCeti.polyInner) is `∫ conj(p z) q z dμ`, antilinear on the left as in Simon. The inner product of two monomials is [a circle moment of `μ`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/Basic.html#TauCeti.polyInner_X_pow_X_pow), and this is the bridge the Toeplitz-determinant headline of §1.5 will need.
- **The monic orthogonal polynomials** [`monicOP`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/Basic.html#TauCeti.monicOP) are defined by Gram–Schmidt with no hypotheses on `μ`. For infinite mass they degenerate to `Xⁿ`. The [triangular expansion of `Xⁿ`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/Basic.html#TauCeti.X_pow_eq_monicOP_add_sum) in the `Φₖ` gives the unitriangular change of basis that the routes of §§1.2 and 1.5 use.

### Roadmap coverage

Layer 1 is partial. Section 1.1 is done except for its two auxiliary definitions, normalized arc length `arcMeasure` and the predicate `IsNontrivial`, which a search of the library does not find. Sections 1.2–1.5 have no declarations: the reversed polynomial, the Verblunsky coefficients, the Szegő recursion, the norm formula with `|αₙ| < 1`, zeros in the disc and the Toeplitz determinants are all missing. Layers 2, 3 and 4 are untouched. The library has no Schur function of a measure, Verblunsky coefficients, Bernstein–Szegő measures, paraorthogonal polynomials, CMV matrices, Szegő condition or Szegő function.

## The frontier

- **The Szegő recursion (§1.2)**: define `reversedPoly` and `verblunsky` and prove `Φₙ₊₁ = z Φₙ − conj(αₙ) Φₙ*` for a nontrivial finite measure. This needs the missing `IsNontrivial`. Tau Ceti's [positive-definiteness criterion for circle-moment Toeplitz sections](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/CircleMoment.html#MeasureTheory.Measure.posDef_toeplitzSection_circleMoment_iff) already uses the same finite-set condition.
- **Norms and `|αₙ| < 1` (§1.3)**: `‖Φₙ‖² = ∏_{j<n} (1 − |αⱼ|²)` for nontrivial probability measures. It follows from the recursion.
- **Zeros in the disc and Toeplitz determinants (§§1.4–1.5)**: both need only §§1.1 and 1.3. The determinant formula can use the monomial-moment identity and the triangular expansion that are already proved.
- **Geronimus' theorem (§2.1)**: the Schur-side supplier is available. Tau Ceti has [Schur parameters](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Parameters.html#TauCeti.schurParam), Schur's theorem in the form [Schur sequences are exactly parameter sequences](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Existence.html#TauCeti.isSchurSequence_iff_exists_isSchurFunction_schurParam_eq), and the [Herglotz representation](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Herglotz/Basic.html#TauCeti.exists_isFiniteMeasure_eq_herglotzTransform_add). What remains is `measureSchur` and the link to measures, which waits on Layer 1.
