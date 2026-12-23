<!--tauceti-status:v1 {"roadmap":"CurvesOverFiniteFields","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§§1.5, 1.6, 1.8, 1.9; roots of h_P and label prefix (§1.4); supersingular case and angle-power rule (§1.7); twists and Weil roots; count recovery","state":"partial"},{"id":"Layer 2","remaining":"define P_F as reverse L_F with symmetry, roots and point counts; needs FunctionFieldArithmetic §5.3","state":"untouched"},{"id":"Layer 3","remaining":"RH as IsWeilPolynomial q P_F and the Serre and Ihara bounds; needs Layer 2 and FunctionFieldArithmetic §5.4","state":"untouched"},{"id":"Layer 4","remaining":"§4.3 minimal-polynomial form, and the elliptic-curve comparisons of §§4.1–4.2","state":"partial"}],"readme_sha":"ff6a15b9185b13db9be8203bf8efb509ad5a47cd3c862b6d266f86013ec317a2","roadmap":"CurvesOverFiniteFields","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: CurvesOverFiniteFields

This file documents the status of the CurvesOverFiniteFields roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the combinatorics of Weil polynomials on `ℤ[T]`, is more than half done. §§1.1–1.3 are complete, and the symmetry theory, Weil powers, Frobenius angles and the definitions and bounds of the point counts are in place. The `±√q` dictionary, Newton polygons, number fields and factorization predicates have not begun. Layers 2 and 3 wait on the function-field `L`-polynomial and are untouched. Layer 4 has only the Weil-number comparison.

### Named results

**Kronecker's theorem for Weil polynomials**: the Weil `1`-polynomials are exactly the products of cyclotomic polynomials ([`isWeilPolynomial_one_iff_exists_eq_prod_cyclotomic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Cyclotomic.html#TauCeti.isWeilPolynomial_one_iff_exists_eq_prod_cyclotomic)).

**The real Weil polynomial criterion**: for `q > 0`, a monic `q`-symmetric polynomial of genus `g` is a Weil polynomial exactly when its real Weil polynomial has all its roots real and in `[−2√q, 2√q]` ([`isWeilPolynomial_iff_realWeilPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/RealWeil.html#TauCeti.isWeilPolynomial_iff_realWeilPolynomial)).

**The Weil bound for point counts**: for a Weil `q`-polynomial of degree `n`, the virtual curve counts satisfy `|N_r − q^r − 1| ≤ n √q^r`, in squared form ([`IsWeilPolynomial.virtualCurveCount_sub_sq_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/PointCount.html#TauCeti.IsWeilPolynomial.virtualCurveCount_sub_sq_le)). The abelian counts satisfy matching two-sided bounds on `|A_r|`.

**Finiteness of Weil polynomials**: there are only finitely many Weil `q`-polynomials of each degree ([`finite_setOf_isWeilPolynomial_natDegree_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Finiteness.html#TauCeti.finite_setOf_isWeilPolynomial_natDegree_eq)). They also obey the coefficient bounds `|P.coeff j| ≤ √q^{n−j} binomial(n, j)` ([`IsWeilPolynomial.abs_coeff_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.IsWeilPolynomial.abs_coeff_le)).

**The reciprocal-root criterion**: over an algebraically closed field of characteristic zero, a polynomial of degree `2g` is `q`-symmetric exactly when its constant term is `q^g` times its leading coefficient and its roots are stable under `α ↦ q/α` ([`isWeilSymmetric_iff_aroots_map_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Reciprocal.html#TauCeti.isWeilSymmetric_iff_aroots_map_div)).

### Notable definitions and infrastructure

**Weil `q`-polynomials**: [`IsWeilPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.IsWeilPolynomial) is the predicate that every layer is phrased in: a monic integer polynomial whose complex roots all have modulus `√q`, with no symmetry or parity imposed.

**The real Weil polynomial and the Weil lift**: [`realWeilPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Symmetric.html#TauCeti.realWeilPolynomial), built from Dickson polynomials, and its inverse [`weilLift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Lift.html#TauCeti.weilLift). Together they turn questions about symmetric polynomials of degree `2g` into questions about real-rooted polynomials of degree `g`.

**Weil powers and virtual counts**: [`weilPower`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Power.html#TauCeti.weilPower) and its trace `weilPowerSum` are the polynomial side of base change. The [virtual curve count](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/PointCount.html#TauCeti.virtualCurveCount) and [virtual abelian-variety count](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/PointCount.html#TauCeti.virtualAbvarCount) are built from them. These are what Layer 2 will identify with `N_r(F)` once `P_F` exists.

### Roadmap coverage

**Layer 1 is partial.**
- **Done:** §§1.1, 1.2 and 1.3.
- **§1.4:** done except for two pieces: the description of the roots of `h_P` as the `α + q/α`, with multiplicities, and the intrinsic label prefix.
- **§1.7:** done except for two pieces: the equivalence of angle rank zero with supersingularity, and the rule for how stored angles transform under powers. That a power preserves the angle rank is done.
- **§1.10:** Weil powers are done. Twists, Weil roots and geometric irreducibility were not found.
- **§1.11:** the definitions, root formulas, power compatibility and bounds are done. Still missing are the nonnegativity of `A_r` for symmetric polynomials, the two count-recovery theorems and Jacobian compatibility.
- **Untouched:** §§1.5, 1.6, 1.8 and 1.9. A separate module characterises [Weil quartics](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic/Basic.html#TauCeti.isWeilPolynomial_symmetricQuartic_iff) and ordinary ones over prime fields, but it does not supply §1.6's general predicates.

**Layers 2 and 3 are untouched.** `FunctionField/Zeta` holds the zeta series and the place, divisor and point counts, but no `L`-polynomial or `P_F`.

**Layer 4 is partial.** The first clause of §4.3 is the [Weil-number characterisation](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.isWeilPolynomial_iff_isWeilNumber_of_one_lt). Its minimal-polynomial form and the elliptic-curve comparisons of §§4.1–4.2 remain.

## The frontier

- **The `±√q` dictionary (§1.5)**: classify the irreducible Weil polynomials with a real root, and split a Weil polynomial into its real-rooted part and the rest. All its inputs are now present, including the root symmetry `α ↦ q/α`.
- **Recovery from abelian counts (§1.11)**: for `q ≥ 2`, show that the positive abelian counts determine a Weil polynomial. The route is the subset-product expansion and Vandermonde, with no external prerequisite. The nonnegativity of `A_r` for symmetric `P` belongs with it. Recovery from the first `g` curve counts needs FunctionFieldArithmetic §5.6's `IsLPolynomialData`, which was not found in the tree.
- **The roots of the real Weil polynomial (§1.4)**: show that the roots of `h_P` are the `α + q/α`, one per reciprocal pair, and define the label prefix. Both now follow from the root symmetry.
- **Newton polygons and `p`-rank (§1.6)**: these are needed for the supersingularity half of §1.7 and for §4.1, and they depend on NewtonPolygons §§2.1 and 3.2–3.3.
- **The Weil polynomial of a function field (Layer 2)**: reverse `L_F` into `P_F`. This needs FunctionFieldArithmetic §5.3's `L`-polynomial, which was not found in the tree. Layer 3 needs, in addition, §5.4's Riemann hypothesis.
