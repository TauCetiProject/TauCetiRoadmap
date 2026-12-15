<!--tauceti-status:v1 {"roadmap":"CurvesOverFiniteFields","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§§1.5, 1.6, 1.8, 1.9, 1.11; §1.3 for IsWeilPolynomial; §1.4 root symmetry and prefix; §1.7 supersingular case; §1.10 twists and Weil roots","state":"partial"},{"id":"Layer 2","remaining":"define P_F as reverse L_F with symmetry, roots and point counts; needs FunctionFieldArithmetic §5.3","state":"untouched"},{"id":"Layer 3","remaining":"RH as IsWeilPolynomial q P_F and the Serre and Ihara bounds; needs Layer 2 and FunctionFieldArithmetic §5.4","state":"untouched"},{"id":"Layer 4","remaining":"§4.3 minimal-polynomial form, and the elliptic-curve comparisons of §§4.1–4.2","state":"partial"}],"readme_sha":"ff6a15b9185b13db9be8203bf8efb509ad5a47cd3c862b6d266f86013ec317a2","roadmap":"CurvesOverFiniteFields","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: CurvesOverFiniteFields

This file documents the status of the CurvesOverFiniteFields roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the combinatorics of Weil polynomials on `ℤ[T]`, is well under way. Its basic API, the real Weil polynomial criterion, Weil powers and Frobenius angles are in place. The `±√q` dictionary, Newton polygons, number fields, factorization predicates and point counts have not begun. Layers 2 and 3, which need the function-field `L`-polynomial, have not started. Of Layer 4 only the comparison with Weil numbers is done.

### Named results

**Kronecker's theorem for Weil polynomials**: the Weil `1`-polynomials, the monic integer polynomials whose roots all lie on the unit circle, are exactly the products of cyclotomic polynomials ([`isWeilPolynomial_one_iff_exists_eq_prod_cyclotomic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Cyclotomic.html#TauCeti.isWeilPolynomial_one_iff_exists_eq_prod_cyclotomic)).

**The real Weil polynomial criterion**: for `q > 0`, a monic `q`-symmetric polynomial of genus `g` is a Weil `q`-polynomial exactly when all the roots of its real Weil polynomial are real and lie in `[−2√q, 2√q]` ([`isWeilPolynomial_iff_realWeilPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/RealWeil.html#TauCeti.isWeilPolynomial_iff_realWeilPolynomial)).
**Weil powers preserve Weilness**: for `r > 0`, the `r`-th Weil power of a monic integer polynomial is a Weil `q^r`-polynomial exactly when the polynomial is a Weil `q`-polynomial ([`isWeilPolynomial_weilPower_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Power.html#TauCeti.isWeilPolynomial_weilPower_iff)).

**Frobenius angles determine the polynomial**: a Weil `q`-polynomial is recovered from `q` and its Frobenius angles ([`IsWeilPolynomial.eq_of_frobeniusAngles_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/FrobeniusAngle.html#TauCeti.IsWeilPolynomial.eq_of_frobeniusAngles_eq)).

**The Weil-number characterisation**: for `q > 1`, a polynomial is a Weil `q`-polynomial exactly when it is monic and each of its complex roots is a Weil number of weight one. This links the roadmap's predicate to the Deligne-weights library ([`isWeilPolynomial_iff_isWeilNumber_of_one_lt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.isWeilPolynomial_iff_isWeilNumber_of_one_lt)).

### Notable definitions and infrastructure

**Weil `q`-polynomials**: the predicate [`IsWeilPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.IsWeilPolynomial) asks for a monic integer polynomial whose complex roots all have modulus `√q`. Odd degree is allowed and no symmetry is imposed. Every later layer is phrased in terms of it.

**The real Weil polynomial and the Weil lift**: [`realWeilPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Symmetric.html#TauCeti.realWeilPolynomial) is built from Dickson polynomials with parameter `q`, and [`weilLift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Lift.html#TauCeti.weilLift) inverts it. Together they convert questions about symmetric polynomials of degree `2g` into questions about real-rooted polynomials of degree `g`, with no division by `T`.

**Weil powers and power sums**: [`weilPower`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Power.html#TauCeti.weilPower) and `weilPowerSum` are the characteristic polynomial and the trace of `root^r` on `AdjoinRoot P`. They also come in companion-matrix and resultant forms, and satisfy the identity relating them to the product over the `r`-th roots of unity. They are what the point counts of §1.11 are built from.

### Roadmap coverage

**Layer 1 is partial.**
- **Done:** §1.1 and the product and monic-divisor closure of §1.2. The statement about irreducible factors over `ℚ` follows from these but is not stated separately.
- **§1.4:** symmetry, the real Weil polynomial and the criterion are done. Still missing are the root symmetry `α ↦ q/α`, the description of the roots of `h_P` as `α + q/α`, and the intrinsic label prefix.
- **§1.3:** the Mahler-measure identity is here, and a general finiteness theorem exists in the tree as [`Polynomial.finite_monic_norm_aroots_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MahlerMeasure.html#Polynomial.finite_monic_norm_aroots_eq). It is not restated for `IsWeilPolynomial`, and the coefficient bounds were not found.
- **§1.7:** done except the equivalence of rank zero with supersingularity and the rule for angles under powers.
- **§1.10:** Weil powers are done, but twists, Weil roots and geometric irreducibility are not.
- **Untouched:** §§1.5, 1.6, 1.8, 1.9 and 1.11.

**Layers 2 and 3 are untouched.** `FunctionField/Zeta` holds a zeta series and effective-divisor counts but no `L`-polynomial or `P_F`.

**Layer 4 is partial.** The first clause of §4.3 is the §1.1 comparison. Its minimal-polynomial form, `IsWeilNumber q 1 α ⟺ IsWeilPolynomial q (minpoly ℤ α)`, and §§4.1–4.2 remain.

## The frontier

- **The `±√q` dictionary (§1.5)**: classify the irreducible Weil polynomials that have a real root, and split a Weil polynomial into its real-rooted part and the rest. Its prerequisites §§1.1, 1.2 and 1.4 are present. §1.4's root symmetry `α ↦ q/α` should come first.
- **Point counts (§1.11)**: define the virtual curve and abelian-variety counts from `weilPowerSum` and `weilPower`, and prove their bounds and Jacobian compatibility. Recovery from curve counts needs FunctionFieldArithmetic §5.6.
- **Finiteness (§1.3)**: specialise the existing finiteness theorem for monic polynomials with roots of fixed modulus to Weil `q`-polynomials of degree `n`, and derive the coefficient bounds `|P.coeff j| ≤ binomial(n, j) q^{(n−j)/2}`.
- **Newton polygons and `p`-rank (§1.6)**: these are needed for the supersingularity half of §1.7 and for Layer 4.1's supersingularity comparison. They depend on NewtonPolygons §§2.1 and 3.2–3.3.
- **The Weil polynomial of a function field (Layer 2)**: this means reversing `L_F` into `P_F`. It needs FunctionFieldArithmetic §5.3's `L`-polynomial and functional equation, which was not found in the tree. Layer 3 also needs the Riemann hypothesis from FunctionFieldArithmetic §5.4.
