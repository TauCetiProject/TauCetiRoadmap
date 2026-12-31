<!--tauceti-status:v1 {"roadmap":"HadamardProductsAndDFiniteSeries","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"rational series in several variables (2.3)","state":"partial"},{"id":"Layer 3","remaining":"the degree of an algebraic series and derivatives in K(x, f) (3.2)","state":"partial"},{"id":"Layer 4","remaining":"the diagonal theorem for bivariate rational series (4.2)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"algebraic series are D-finite with order bounds (6.2), algebraic substitution (6.3)","state":"partial"}],"readme_sha":"9dfdf720d813917fe4b0f919cf08d08ccc0c4c711a0af4a1f5364d7a52eb2dca","roadmap":"HadamardProductsAndDFiniteSeries","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: HadamardProductsAndDFiniteSeries

This file documents the status of the HadamardProductsAndDFiniteSeries roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 5 are done. Each of the other four layers has its first item proved: rational series and their Hadamard closure (Layer 2), the closure of algebraic series (3.1), rational ⊙ algebraic (4.1), and Hadamard closure of D-finite series (6.1). Still not begun: rational series in several variables, the degree of an algebraic series, the diagonal theorem, and the facts that algebraic series are D-finite and that D-finite series are closed under algebraic substitution.

### Named results

- **Hadamard closure of D-finite series**: Stanley's Theorem 6.4.12, which says the Hadamard product of two series D-finite over `k` is D-finite over `k` ([`PowerSeries.IsDFinite.hadamard`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Hadamard.html#PowerSeries.IsDFinite.hadamard)). Its substance is the termwise product of P-recursive sequences ([`TauCeti.IsPRecursive.mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/PRecursive.html#TauCeti.IsPRecursive.mul)).
- **Rational ⊙ algebraic is algebraic**: over a domain of characteristic `0`, the Hadamard product of a rational series and an algebraic series is algebraic ([`PowerSeries.isAlgebraic_hadamard_of_mul_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Algebraic/Hadamard.html#PowerSeries.isAlgebraic_hadamard_of_mul_eq)). The proof uses partial fractions and the [binomial identity](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#PowerSeries.factorial_smul_hadamard_mk_choose) `m! (∑ C(m + n, m) cⁿ Xⁿ ⊙ f) = (d/dX)ᵐ (Xᵐ f(cX))`.
- **Hadamard products of rational series**: the Hadamard product of two rational series is rational over every commutative ring, not only over a field ([`PowerSeries.IsRational.hadamard`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Rational.html#PowerSeries.IsRational.hadamard)).
- **D-finite iff P-recursive**: a power series is D-finite exactly when its coefficients satisfy a linear recurrence with polynomial coefficients ([`PowerSeries.isDFinite_iff_isPRecursive`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.isDFinite_iff_isPRecursive)). Stanley's other two characterisations sit beside it: [finite dimension of the span of the derivatives](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Span.html#PowerSeries.isDFinite_iff_finiteDimensional_span) over the rational functions, and [an inhomogeneous equation](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.isDFinite_iff_exists_inhomogeneous).
- **Algebraic series are closed under differentiation**: this holds over a domain in every characteristic, not only in characteristic `0` ([`PowerSeries.isAlgebraic_derivative`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Algebraic/Basic.html#PowerSeries.isAlgebraic_derivative)). It is the step that algebraic ⇒ D-finite (6.2) will need.

### Notable definitions and infrastructure

- **Rational power series** ([`PowerSeries.IsRational`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Rational.html#PowerSeries.IsRational)): `f Q = P` with `Q(0)` a unit, over any commutative ring. This is Tau Ceti's own predicate, not the ClassicalArithmeticCompletion `Sequences.IsRational` that the README names. It is characterised by [constant-coefficient recurrences](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Rational.html#PowerSeries.isRational_iff_exists_isSolution) and by [finitely generated shift spans](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Rational.html#PowerSeries.isRational_iff_finite_span_shifts), and these two descriptions unlocked Layers 2 and 4.
- **The Hadamard product as a bilinear map** ([`PowerSeries.hadamardBilin`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#PowerSeries.hadamardBilin)): its identity is the geometric series, and it realises rescaling and the Euler operator. The diagonal of `f(x) g(y)` is the Hadamard product of `f` and `g` ([`MvPowerSeries.diagonal_toMvPowerSeries_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#MvPowerSeries.diagonal_toMvPowerSeries_mul)).
- **The finite-rank criterion** ([`PowerSeries.isDFinite_iff_exists_smul_iterate_mem_span`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.isDFinite_iff_exists_smul_iterate_mem_span)): it is the closing step of the planned routes to 6.2 and 6.3.

### Roadmap coverage

- **Done:** Layers 1 and 5. The last part of Layer 5 was 5.3, and both of its characterisations are now proved.
- **Partial:**
  - Layer 2: 2.1 and 2.2 are proved, with the shift criterion stated for finitely generated submodules. 2.3, rational series in several variables, has nothing in the tree.
  - Layer 3: 3.1 is complete now that [rational series are algebraic](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Rational.html#PowerSeries.IsRational.isAlgebraic). Nothing exists for 3.2 (the degree `algDegree` and derivatives in `K(x, f)`).
  - Layer 4: 4.1 is proved. Nothing exists for 4.2, the diagonal theorem.
  - Layer 6: 6.1 is proved. Searching the tree finds nothing for 6.2 or 6.3.

## The frontier

- **Algebraic series are D-finite (6.2)**: the homogeneous statement and its order bound by the degree in `Y` are open. Every ingredient of the characteristic-`0` route is present: the derivative item of 3.1, the finite-rank criterion, and characteristic `p` from 5.2. The inhomogeneous bound also needs 3.2.
- **The degree of an algebraic series (3.2)**: this means `algDegree` through `minpoly` over `RatFunc K` and derivatives in `K(X)(f)`. None of it exists. 5.3's span characterisation already reads series in `K⸨X⸩` over the rational functions, so the setting is in place.
- **Algebraic substitution (6.3)**: this waits on 6.2.
- **Rational series in several variables (2.3)**: there is no `MvPowerSeries.IsRational` in the tree. It is the prerequisite for 4.2.
- **The diagonal theorem (4.2)**: the diagonal of a bivariate rational series is algebraic over every field. It needs 2.3 and the Weierstrass-preparation route the README describes.
