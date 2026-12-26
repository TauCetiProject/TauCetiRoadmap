<!--tauceti-status:v1 {"roadmap":"CurvesOverFiniteFields","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§§1.8–1.9; P_real·P_cplx (§1.5); roots of h_P and label prefix (§1.4); Newton slopes and elevation (§1.6); A_r ≥ 0, curve-count recovery, Jacobian compatibility","state":"partial"},{"id":"Layer 2","remaining":"define P_F as reverse L_F with symmetry, roots and point counts; needs FunctionFieldArithmetic §5.3","state":"untouched"},{"id":"Layer 3","remaining":"RH as IsWeilPolynomial q P_F and the Serre and Ihara bounds; needs Layer 2 and FunctionFieldArithmetic §5.4","state":"untouched"},{"id":"Layer 4","remaining":"§4.3 minimal-polynomial form, and the elliptic-curve comparisons of §§4.1–4.2","state":"partial"}],"readme_sha":"ff6a15b9185b13db9be8203bf8efb509ad5a47cd3c862b6d266f86013ec317a2","roadmap":"CurvesOverFiniteFields","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: CurvesOverFiniteFields

This file documents the status of the CurvesOverFiniteFields roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the combinatorics of Weil polynomials on `ℤ[T]`, is now mostly done. §§1.1–1.3, 1.7 and 1.10 are complete, and §§1.4–1.6 and 1.11 are partly done. The number field and the factorization predicates (§§1.8–1.9) have not begun. Layers 2 and 3 are untouched, because they wait on the function-field `L`-polynomial. Layer 4 has only the Weil-number comparison.

### Named results

**Angle rank zero is supersingularity**: for a prime power `q`, a Weil `q`-polynomial has angle rank zero exactly when its coefficients satisfy the supersingular valuation inequalities ([`IsWeilPolynomial.angleRank_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Supersingular.html#TauCeti.IsWeilPolynomial.angleRank_eq_zero_iff)). The proof goes through Kronecker's theorem for the numbers `z²/q`, not through Newton slopes.

**Kronecker's theorem for Weil polynomials**: the Weil `1`-polynomials are exactly the products of cyclotomic polynomials ([`isWeilPolynomial_one_iff_exists_eq_prod_cyclotomic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Cyclotomic.html#TauCeti.isWeilPolynomial_one_iff_exists_eq_prod_cyclotomic)).

**The real Weil polynomial criterion**: for `q > 0`, take a monic `q`-symmetric polynomial of genus `g`. It is a Weil polynomial exactly when its real Weil polynomial has all its roots real and in `[−2√q, 2√q]` ([`isWeilPolynomial_iff_realWeilPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/RealWeil.html#TauCeti.isWeilPolynomial_iff_realWeilPolynomial)).

**The Weil bound and recovery from abelian counts**: the virtual curve counts satisfy `|N_r − q^r − 1| ≤ n √q^r` ([`IsWeilPolynomial.virtualCurveCount_sub_sq_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/PointCount.html#TauCeti.IsWeilPolynomial.virtualCurveCount_sub_sq_le)). For `q > 1`, finitely many abelian counts determine a Weil polynomial ([`IsWeilPolynomial.eq_of_virtualAbvarCount_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/PointCount.html#TauCeti.IsWeilPolynomial.eq_of_virtualAbvarCount_eq)).

**Finiteness of Weil polynomials**: there are only finitely many Weil `q`-polynomials of each degree ([`finite_setOf_isWeilPolynomial_natDegree_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Finiteness.html#TauCeti.finite_setOf_isWeilPolynomial_natDegree_eq)). Polynomial twists and Weil roots are finite in the same way.

### Notable definitions and infrastructure

**Weil `q`-polynomials**: [`IsWeilPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.IsWeilPolynomial) is the predicate that every layer is phrased in. It asks for a monic integer polynomial whose complex roots all have modulus `√q`, with no symmetry or parity condition.

**Weil powers and virtual counts**: [`weilPower`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Power.html#TauCeti.weilPower) is the polynomial side of base change. Twists, Weil roots, geometric irreducibility and the point counts are all phrased through it, and Layer 2 will identify the counts with `N_r(F)`.

**The `p`-adic predicates**: the [`p`-rank](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/PRank.html#TauCeti.pRank), ordinarity and [supersingularity](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Supersingular.html#TauCeti.IsSupersingular) are defined directly on coefficients. This makes them available to §4.1's elliptic-curve comparison before any Newton polygon is attached.

### Roadmap coverage

- **Layer 1 is partial.** §§1.1, 1.2, 1.3, 1.7 and 1.10 are done. Within §1.10, the explicit description of the set of twist exponents through matchings of roots was not found.
- **§1.4** lacks the roots of `h_P` as the `α + q/α` and the intrinsic label prefix.
- **§1.5** has the classification of irreducible Weil polynomials with a real root, the parity of the multiplicities of `±√q`, and the criterion that symmetry is decided by the real roots. It lacks the factorization `P = P_real · P_cplx` and the matching divisibility of `h_P`.
- **§1.6** has the `p`-rank, ordinary, almost ordinary and supersingular predicates with their coefficient criteria. It lacks the slope multiset, the equivalence of supersingularity with all slopes being `1/2`, and elevation.
- **§1.11** lacks three things: the nonnegativity of `A_r` for symmetric `P`, recovery from the first `g` curve counts, and Jacobian compatibility.
- **§§1.8 and 1.9 are untouched.** No `weilNumberField` or isotypy predicate was found.
- **Layers 2 and 3 are untouched.** `FunctionField/Zeta` has the zeta series and the counts of points, places and divisors, but no `L`-polynomial or `P_F`.
- **Layer 4 is partial.** The first clause of §4.3, the [Weil-number characterisation](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.isWeilPolynomial_iff_isWeilNumber_of_one_lt), is done. Still missing are its minimal-polynomial form and the elliptic-curve comparisons of §§4.1–4.2.

## The frontier

- **Newton slopes for Weil polynomials (§1.6)**: attach the slope multiset to `reverse P`, show that supersingularity means all slopes are `1/2`, and define elevation. The supplier's [`Polynomial.newtonSlopes`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NewtonPolygon/Slopes.html#Polynomial.newtonSlopes), together with its product and root formulas, is now in the tree.
- **The real-root splitting and the roots of `h_P` (§§1.4–1.5)**: factor `P = P_real · P_cplx` uniquely. Show that the roots of `h_P` are the `α + q/α`, one per reciprocal pair, so that `±√q` of multiplicity `2m` gives `±2√q` of multiplicity `m`. Then define the label prefix.
- **The number field and factorization predicates (§§1.8–1.9)**: define `weilNumberField`, with its CM structure when there is no real root, and define the isotypy and factor-multiset predicates. Their Layer 1 inputs are all present.
- **The rest of §1.11**: prove that `A_r ≥ 0` for symmetric `P` and define Jacobian compatibility. Recovery from curve counts needs FunctionFieldArithmetic §5.6's `IsLPolynomialData`, which was not found in the tree.
- **The Weil polynomial of a function field (Layer 2)**: reverse `L_F` into `P_F`. This needs FunctionFieldArithmetic §5.3's `L`-polynomial, which was not found in the tree. Layer 3 also needs §5.4's Riemann hypothesis.
