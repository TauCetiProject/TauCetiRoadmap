<!--tauceti-status:v1 {"roadmap":"OrthogonalPolynomialsOnTheUnitCircle","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the named arcMeasure definition; prose targets (Geronimus uniqueness, first Szegő limit theorem) not formalized","state":"done"},{"id":"Layer 2","remaining":"Geronimus' theorem, Verblunsky's theorem, finite-support measures and Bernstein–Szegő approximations","state":"partial"},{"id":"Layer 3","remaining":"paraorthogonal polynomials (§3.2) and the CMV matrix (§3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"9f4aaa6d0dad0cc6f4524f43a1ee55ade160fcc55d936a5c54ce95b220d31d44","roadmap":"OrthogonalPolynomialsOnTheUnitCircle","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: OrthogonalPolynomialsOnTheUnitCircle

This file documents the status of the OrthogonalPolynomialsOnTheUnitCircle roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every headline theorem of Layer 1 is proved: orthogonality, the extremal property, the Szegő recursion, the norm formula with `|αₙ| < 1`, zeros in the disc and the Toeplitz determinants. Layer 2 has only the Schur function of a measure. Layer 3 has §3.1 on the Christoffel–Darboux formula and the Christoffel function, but no paraorthogonal polynomials and no CMV matrix. Layer 4, Szegő's theorems, has not begun.

### Named results

- **The Szegő recursion**: for a nontrivial measure on the circle, `Φₙ₊₁ = z Φₙ − conj(αₙ) Φₙ*` ([`monicOP_succ`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/Recursion.html#TauCeti.monicOP_succ)). Its reversed form `Φₙ₊₁* = Φₙ* − αₙ z Φₙ` is [`reversedPoly_monicOP_succ`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/Recursion.html#TauCeti.reversedPoly_monicOP_succ).
- **Norms and Verblunsky coefficients**: `‖Φₙ‖² = μ(circle) ∏_{j<n} (1 − |αⱼ|²)` ([`polyInner_monicOP_self`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/Recursion.html#TauCeti.polyInner_monicOP_self)), and the coefficients [lie in the open disc](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/Recursion.html#TauCeti.norm_verblunsky_lt_one). The README asks for one combined statement; here it is two theorems.
- **Zeros in the disc**: for a nontrivial measure, every zero of `Φₙ` lies in the open unit disc ([`norm_lt_one_of_isRoot_monicOP`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/Zeros.html#MeasureTheory.Measure.norm_lt_one_of_isRoot_monicOP)).
- **Toeplitz determinants**: for every measure, the `n × n` Toeplitz section of the moments has determinant `∏_{j<n} ‖Φⱼ‖²` ([`det_toeplitzSection_circleMoment_eq_prod_polyInner`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/ToeplitzDeterminant.html#TauCeti.det_toeplitzSection_circleMoment_eq_prod_polyInner)). For a nontrivial probability measure this is `∏_{j<n} ∏_{i<j} (1 − |αᵢ|²)` ([`det_toeplitzSection_circleMoment`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/ToeplitzDeterminant.html#TauCeti.det_toeplitzSection_circleMoment)).
- **The Christoffel–Darboux formula**: for a nontrivial measure, it expresses `(1 − conj(ζ) z)` times the kernel `∑_{k≤n} conj(Φₖ(ζ)) Φₖ(z)/‖Φₖ‖²` through `Φₙ₊₁` and `Φₙ₊₁*` ([`christoffelDarboux`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/ChristoffelDarboux.html#MeasureTheory.Measure.christoffelDarboux)). The Christoffel function is [the reciprocal of the kernel's diagonal](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/ChristoffelDarboux.html#MeasureTheory.Measure.christoffel_eq).

### Notable definitions and infrastructure

- **Nontriviality and reversal.** [`IsNontrivial`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/Basic.html#TauCeti.IsNontrivial) says no finite set carries the measure, which makes the inner product definite. [`reversedPoly`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Polynomial/ConjugateReflection.html#TauCeti.reversedPoly) is the conjugate reflection at a given degree, and it is [antiunitary](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/Recursion.html#TauCeti.polyInner_reversedPoly_reversedPoly) on the polynomials of that degree. These are the two ingredients the recursion needed.
- **The Schur function of a measure.** [`measureSchur`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/SchurFunction.html#MeasureTheory.Measure.measureSchur) is built from the Herglotz transform, and for a probability measure it [is a Schur function](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/SchurFunction.html#MeasureTheory.Measure.isSchurFunction_measureSchur). Its value at `0` is [the moment `∫ ζ⁻¹ dμ`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/SchurFunction.html#MeasureTheory.Measure.measureSchur_zero). This is the measure-side input to Geronimus' theorem.
- **The Christoffel function** [`christoffel`](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/ChristoffelDarboux.html#MeasureTheory.Measure.christoffel) is defined as an infimum. Its [extremal problem](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/UnitCircle/ChristoffelDarboux.html#TauCeti.isLeast_integral_norm_sq_eval) is solved, which is what §4.3's limit of the Christoffel function will need.

### Roadmap coverage

- **Layer 1** is done. The one exception is §1.1's named normalized arc length `arcMeasure`: a search finds no such declaration. The prose targets have not been formalized either, namely Geronimus' uniqueness theorem and the first Szegő limit theorem for Toeplitz determinants.
- **Layer 2** is partial. §2.1 has the Schur function of a measure, but not Geronimus' theorem or the finite-support target. Verblunsky's theorem (§2.2), measures with finitely many points (§2.3) and the Bernstein–Szegő approximations (§2.4) have no declarations.
- **Layer 3** is partial. §3.1 is done. Paraorthogonal polynomials (§3.2) and the CMV matrix (§3.3) are absent.
- **Layer 4** is untouched. No Szegő condition, weight, Szegő function or Kolmogorov–Krein theorem was found.

## The frontier

- **Geronimus' theorem (§2.1)**: prove `schurParam (measureSchur μ) = verblunsky μ` for nontrivial probability measures. The finite-support target (that `z · measureSchur μ` is a finite Blaschke product) comes first. Both the Schur function and the recursion are now available.
- **Uniqueness in Verblunsky's theorem (§2.2)**: the recursion determines every `Φₙ` from the `αⱼ`, so this needs the moments recovered from `∫ Φₙ dμ = 0` and the Stone–Weierstrass density step. It does not depend on Geronimus.
- **The CMV matrix (§3.3)**: define `cmvTheta`, `cmvL`, `cmvM` and `cmvMatrix`, then prove unitarity. Unitarity needs only coefficients in the closed disc. The representation and the characteristic polynomial need Layer 1 alone.
- **`arcMeasure` (§1.1)**: give `TauCeti.circleDensityMeasure` with density `1` its name and prove the Checks. Bernstein–Szegő (§2.4) and all of Layer 4 are stated against it.
- **Paraorthogonal polynomials (§3.2)**: these wait on the finite Verblunsky theorem of §2.3.
