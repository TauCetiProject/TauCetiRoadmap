<!--tauceti-status:v1 {"roadmap":"FormalLagrangeInversion","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the antiderivative API, the linear equation Dy = a y, and existence and uniqueness for Dy = F(x, y)","state":"untouched"},{"id":"Layer 3","remaining":"the Jacobian at the origin, and the formal inverse and implicit function theorems","state":"untouched"},{"id":"Layer 4","remaining":"the solution operator lagrangeSolution, then Lagrange inversion in first, second, Laurent and residue forms","state":"untouched"},{"id":"Layer 5","remaining":"Raney's cycle lemma, the plane-tree and forest expansions, and the weighted cycle lemma","state":"untouched"},{"id":"Layer 6","remaining":"the multivariate solution of f_i = x_i φ_i(f) and Good's formula","state":"untouched"},{"id":"Layer 7","remaining":"the Fuss–Catalan series, the tree function T = X e^T, and the count of rooted forests","state":"untouched"}],"readme_sha":"4b14a36f927fee5b046cdff612d7605bfcf5524b180f78a1744ec1d5e61b6068","roadmap":"FormalLagrangeInversion","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: FormalLagrangeInversion

This file documents the status of the FormalLagrangeInversion roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: formal powers of series with constant coefficient `1`, the binomial series and unique roots. Layers 2–7 have not begun. That includes the formal differential equations and several-variable theorems, the solution operator for `f = X φ(f)`, the Lagrange inversion formula in all its forms, the cycle lemma and tree expansions, Good's formula, and the Fuss–Catalan and tree-function applications.

### Named results

- **Newton's binomial series** — over a `ℚ`-algebra, the coefficient of `Xⁿ` in `(1 + X)^a` is `a(a − 1)⋯(a − n + 1)/n!` for every exponent `a` of the ring ([`PowerSeries.coeff_powOf_one_add_X`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/PowOf.html#PowerSeries.coeff_powOf_one_add_X)).
- **Uniqueness of roots** — for `m ≠ 0`, a series with constant coefficient `1` has exactly one `m`-th root with constant coefficient `1`, and it is `f^(1/m)` ([`PowerSeries.existsUnique_pow_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/PowOf.html#PowerSeries.existsUnique_pow_eq), [`PowerSeries.powOf_inv_natCast_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/PowOf.html#PowerSeries.powOf_inv_natCast_pow)).
- **The exponent laws** — `f^(a + b) = f^a f^b`, `f^(ab) = (f^a)^b`, `f^(−a)` is the inverse of `f^a`, and `f^n` at a natural-number exponent is the ordinary power ([`PowerSeries.powOf_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/PowOf.html#PowerSeries.powOf_add), [`PowerSeries.powOf_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/PowOf.html#PowerSeries.powOf_mul)).
- **The derivative of a power** — `f D(f^a) = a f^a Df`, the identity the linear differential equation of Layer 2 and the binomial recurrence are built on ([`PowerSeries.derivative_powOf`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/PowOf.html#PowerSeries.derivative_powOf)).
- **Powers over binomial rings** — when the coefficient ring is also a binomial ring, `f^a` is Mathlib's binomial series evaluated at `f − 1`, so the two theories agree ([`PowerSeries.powOf_eq_subst_binomialSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/PowOf.html#PowerSeries.powOf_eq_subst_binomialSeries)).

### Notable definitions and infrastructure

- **Formal powers** `f^a = exp(a log f)` ([`PowerSeries.powOf`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/PowOf.html#PowerSeries.powOf)) give arbitrary exponents to series with constant coefficient `1`. They are characterised as the unique such series whose logarithm is `a log f` ([`PowerSeries.eq_powOf_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/PowOf.html#PowerSeries.eq_powOf_iff)). Powers also commute with substitution, which Layer 7 needs for the powers of the Fuss–Catalan series. The downstream EulerAndNorlundPolynomials roadmap uses them as well.
- **Logarithm under substitution**: the formal logarithm commutes with substituting a series without constant term ([`PowerSeries.logOf_subst`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Log/Basic.html#PowerSeries.logOf_subst)). Every substitution law for powers is reduced to this fact.

### Roadmap coverage

Layer 1 is done. All the named targets of 1.1 (normalization, exponent laws, products, derivatives and substitution), 1.2 (Newton's binomial series and the binomial-ring comparison) and 1.3 (unique roots) are proved. Layers 2 through 7 are untouched. Nothing has landed for the antiderivative or for the linear and nonlinear differential equations. The same goes for the Jacobian at the origin and the inverse and implicit function theorems, the solution operator and the Lagrange inversion formula in its first, second, Laurent and residue forms, and Raney's cycle lemma and the plane-tree expansions. Multivariate inversion with Good's formula has not started either, nor have the Fuss–Catalan series, the tree function and the count of rooted forests.

## The frontier

- **The solution operator (4.1)** — define `lagrangeSolution φ` and prove that it is the unique `f` with `f(0) = 0` and `f = X φ(f)` for every `φ` over a commutative ring. It has no prerequisites inside the roadmap, and every later layer except 2 and 3 runs through it.
- **Lagrange–Bürmann over a field (4.2)** — the residue form for the compositional inverse. It depends only on Mathlib, Tau Ceti and the Laurent residue calculus of [FormalLaurentPuiseux]. Together with 4.1 it gives the Lagrange inversion formula of 4.3.
- **The linear differential equation (2.2)** — `Dy = a y`, `y(0) = c` if and only if `y = c exp(∫ a)`. Its Layer 1 input is now in place. It still needs the one-variable antiderivative facts of 2.1, which the README derives from Tau Ceti's termwise primitive.
- **The formal inverse and implicit function theorems (3.2, 3.3)** — both rest only on the Jacobian at the origin (3.1) and Mathlib's multivariate substitution. The inverse function theorem is a prerequisite for Good's formula in Layer 6.
- **Raney's cycle lemma (5.1)** — a list of integers with sum `1` has exactly one cyclic shift with all partial sums positive. This is pure list combinatorics, using Mathlib's `List.rotate` and [BienaymeGaltonWatsonTrees] 2.4.
