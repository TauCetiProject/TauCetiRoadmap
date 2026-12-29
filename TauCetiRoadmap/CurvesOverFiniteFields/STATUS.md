<!--tauceti-status:v1 {"roadmap":"CurvesOverFiniteFields","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"P_real·P_cplx (§1.5); elevation and slope forms of p-rank (§1.6); weilNumberField and Galois group (§1.8); label prefix (§1.4); IsLPolynomialData link (§1.11)","state":"partial"},{"id":"Layer 2","remaining":"define P_F as reverse L_F with symmetry, roots and point counts; needs FunctionFieldArithmetic §5.3's L-polynomial","state":"untouched"},{"id":"Layer 3","remaining":"RH as IsWeilPolynomial q P_F; polynomial Serre, Ihara and Jacobian-compatibility results are ready to transfer; needs Layer 2 and FunctionFieldArithmetic §5.4","state":"untouched"},{"id":"Layer 4","remaining":"§4.3 minimal-polynomial form, and the elliptic-curve comparisons of §§4.1–4.2","state":"partial"}],"readme_sha":"ff6a15b9185b13db9be8203bf8efb509ad5a47cd3c862b6d266f86013ec317a2","roadmap":"CurvesOverFiniteFields","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: CurvesOverFiniteFields

This file documents the status of the CurvesOverFiniteFields roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the combinatorics of Weil polynomials on `ℤ[T]`, is nearly done. The polynomial forms of Serre's and Ihara's bounds are proved as well. What remains in Layer 1 is the real-rooted/non-real splitting, elevation, the Weil number field with its Galois group, and the label prefix as a defined invariant. Layers 2 and 3 have not begun, since they wait on the function-field `L`-polynomial. Layer 4 has only the Weil-number comparison.

### Named results

**Serre's bound for Weil polynomials**: a `q`-symmetric Weil `q`-polynomial of genus `g` has virtual curve counts with `|N_r − (q^r + 1)| ≤ g⌊2√(q^r)⌋`, and equality holds exactly when the `r`-th Weil power is `(X² ± mX + q^r)^g` ([`IsWeilPolynomial.abs_virtualCurveCount_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/SerreBound.html#TauCeti.IsWeilPolynomial.abs_virtualCurveCount_sub_le)).

**Ihara's bound for Weil polynomials**: the same polynomials satisfy Ihara's upper bound on `N_r`, under the hypothesis `N_r ≤ N_{2r}` that every curve satisfies ([`IsWeilPolynomial.virtualCurveCount_le_of_virtualCurveCount_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/IharaBound.html#TauCeti.IsWeilPolynomial.virtualCurveCount_le_of_virtualCurveCount_le)).

**Angle rank zero is supersingularity**: for a prime power `q`, a Weil `q`-polynomial has angle rank zero exactly when it satisfies the supersingular coefficient inequalities ([`IsWeilPolynomial.angleRank_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Supersingular.html#TauCeti.IsWeilPolynomial.angleRank_eq_zero_iff)). Equivalently, its Newton slopes are all one half ([`forall_mem_newtonSlopes_map_reverse_padicRealValuation_eq_iff_isSupersingular`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/NewtonSlopes.html#TauCeti.IsWeilPolynomial.forall_mem_newtonSlopes_map_reverse_padicRealValuation_eq_iff_isSupersingular)).

**The real Weil polynomial criterion**: for `q > 0`, a monic `q`-symmetric polynomial is Weil exactly when its real Weil polynomial has all its roots real and in `[−2√q, 2√q]` ([`isWeilPolynomial_iff_realWeilPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/RealWeil/Basic.html#TauCeti.isWeilPolynomial_iff_realWeilPolynomial)). Those roots are the `α + q/α`, one per reciprocal pair ([`IsWeilSymmetric.exists_aroots_eq_add_map_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/RealWeil/Roots.html#TauCeti.IsWeilSymmetric.exists_aroots_eq_add_map_div)).

**Kronecker's theorem for Weil polynomials**: the Weil `1`-polynomials are exactly the products of cyclotomic polynomials ([`isWeilPolynomial_one_iff_exists_eq_prod_cyclotomic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Cyclotomic.html#TauCeti.isWeilPolynomial_one_iff_exists_eq_prod_cyclotomic)).

### Notable definitions and infrastructure

**Weil `q`-polynomials**: [`IsWeilPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.IsWeilPolynomial) is a monic integer polynomial whose complex roots all have modulus `√q`, with no symmetry condition. Every layer is phrased in it.

**Weil powers and virtual counts**: [`weilPower`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Power.html#TauCeti.weilPower) is the polynomial side of base change. The virtual curve and abelian counts, twists and geometric irreducibility are all phrased through it, and Layer 2 is to identify the counts with `N_r(F)`.

**The Weil lift**: [`weilLift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Lift.html#TauCeti.weilLift) sends `h` to `∑ h_i (X² + q)^i X^{g−i}`, inverting the real Weil polynomial. It is multiplicative and turns linear factors into the quadratics `X² − uX + q`. This gives the description of the roots and the real quadratic factorization behind Serre's bound.

### Roadmap coverage

- **Layer 1 is partial.**
  - Done: §§1.1–1.3, 1.7 and 1.9, and §1.10 apart from the explicit matching description of twist exponents.
  - §1.11 is done apart from its link to FunctionFieldArithmetic's `IsLPolynomialData`, which was not found in the tree. The proved part covers nonnegative abelian counts, recovery from the first `g` curve counts and [Jacobian compatibility](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/JacobianCompatible.html#TauCeti.IsJacobianCompatible).
  - §1.4 has everything except the label prefix as a named invariant. The fact that the coefficients `c_1, …, c_g` determine the polynomial is proved.
  - §1.5 lacks only `P = P_real · P_cplx`.
  - §1.6 has the slope count, range, symmetry and the supersingular criterion. It lacks elevation and the slope forms of the `p`-rank and of almost ordinarity.
  - §1.8 has only the result that fields generated by Weil roots are [totally real or CM](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/SplittingField.html#TauCeti.IsWeilPolynomial.isTotallyReal_or_isCMField).
- **Layers 2 and 3 are untouched.** `FunctionField/Zeta` has the zeta series and the point, place and divisor counts, but no `L`-polynomial or `P_F`. The polynomial cores of §§3.2–3.4 are proved and wait for the link theorem.
- **Layer 4 is partial.** The [Weil-number characterisation](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.isWeilPolynomial_iff_isWeilNumber_of_one_lt) of §4.3 is done. Its minimal-polynomial form and the elliptic-curve comparisons of §§4.1–4.2 were not found.

## The frontier

- **The real-root splitting (§1.5)**: factor every Weil polynomial uniquely as `P_real · P_cplx`, and show that `P` is symmetric exactly when `P_real` is. The multiplicity facts at `±√q` that it needs are in place.
- **The Weil number field (§1.8)**: define `weilNumberField` as `AdjoinRoot P_ℚ`, prove that it is CM with maximal real subfield `ℚ(π + q/π)` when there is no real root, and add the Galois-group statements. The splitting-field CM dichotomy and the roots of `h_P` are already there.
- **Elevation and the slope forms of `p`-rank (§1.6)**: define elevation, compute it in the ordinary, almost ordinary and supersingular cases, and read the `p`-rank as the multiplicity of slope zero.
- **The Weil polynomial of a function field (Layer 2)**: reverse `L_F` into `P_F` and identify `N_r(F)` with the virtual counts. This needs FunctionFieldArithmetic §5.3's `L`-polynomial, which was not found in the tree. Once §5.4's Riemann hypothesis gives `IsWeilPolynomial q P_F`, the polynomial Serre and Ihara bounds apply directly.
- **Elliptic-curve comparisons (§§4.1–4.2, §4.3)**: show that `N_1(F)` is the Weierstrass point count, compare the two zeta functions, and add the minimal-polynomial form of the Weil-number dictionary.
