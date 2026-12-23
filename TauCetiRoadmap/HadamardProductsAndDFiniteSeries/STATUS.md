<!--tauceti-status:v1 {"roadmap":"HadamardProductsAndDFiniteSeries","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"arbitrary denominators and the shift characterisation (2.1), Hadamard closure (2.2), rational series in several variables (2.3)","state":"untouched"},{"id":"Layer 3","remaining":"rational series are algebraic (3.1, awaits a rationality predicate); the degree of an algebraic series and derivatives in K(x, f) (3.2)","state":"partial"},{"id":"Layer 4","remaining":"the binomial identity and rational ⊙ algebraic in characteristic 0 (4.1), the diagonal theorem for bivariate rational series (4.2)","state":"untouched"},{"id":"Layer 5","remaining":"the span-of-derivatives and inhomogeneous-equation characterisations of D-finiteness (5.3)","state":"partial"},{"id":"Layer 6","remaining":"Hadamard closure of D-finite series (6.1), algebraic series are D-finite with order bounds (6.2), algebraic substitution (6.3)","state":"partial"}],"readme_sha":"9dfdf720d813917fe4b0f919cf08d08ccc0c4c711a0af4a1f5364d7a52eb2dca","roadmap":"HadamardProductsAndDFiniteSeries","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: HadamardProductsAndDFiniteSeries

This file documents the status of the HadamardProductsAndDFiniteSeries roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (Hadamard products and diagonals) is done. The P-recursive core of Layer 5 is done, but the roadmap has since added two characterisations (5.3) that do not exist yet. The closure of algebraic series under the operations in 3.1 has landed. None of Layer 6's three closure theorems is proved, and rational series (Layer 2) and the algebraicity theorems (Layer 4) have not begun.

### Named results

- **D-finite iff P-recursive**: a power series is D-finite over `k` exactly when its coefficient sequence satisfies a linear recurrence with polynomial coefficients. This holds over every field `k` and every commutative `k`-algebra `K` ([`PowerSeries.isDFinite_iff_isPRecursive`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.isDFinite_iff_isPRecursive)).
- **Termwise products of P-recursive sequences**: this is Stanley's Theorem 6.4.12, and it supplies all the substance of Hadamard closure for D-finite series ([`TauCeti.IsPRecursive.mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/PRecursive.html#TauCeti.IsPRecursive.mul)).
- **Algebraic series are closed under differentiation**: the derivative of an algebraic series over a domain is algebraic in every characteristic, not only in characteristic `0` ([`PowerSeries.isAlgebraic_derivative`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Algebraic.html#PowerSeries.isAlgebraic_derivative)). Its companions give closure under [substitution](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Algebraic.html#PowerSeries.isAlgebraic_subst), [inversion](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Algebraic.html#PowerSeries.isAlgebraic_inv) and [rescaling](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Algebraic.html#PowerSeries.isAlgebraic_rescale).
- **Melczer's order bounds**: if `f` and `g` satisfy equations of orders `r` and `s`, then `f + g` satisfies one of order at most `r + s` ([`PowerSeries.exists_equation_add_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.exists_equation_add_le)) and `f g` one of order at most `r s` ([`PowerSeries.exists_equation_mul_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.exists_equation_mul_le)).
- **Diagonals of separated variables**: the diagonal of `f(x) g(y)` is the Hadamard product of `f` and `g`, and this is the bridge between the two operations ([`MvPowerSeries.diagonal_toMvPowerSeries_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#MvPowerSeries.diagonal_toMvPowerSeries_mul)).

### Notable definitions and infrastructure

- **The Hadamard product as a bilinear map** ([`PowerSeries.hadamardBilin`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#PowerSeries.hadamardBilin)) has the geometric series as its identity and realises rescaling and the Euler operator. The planned proof of rational Hadamard closure pushes the two shift spans through this map.
- **The D-finite subalgebra** ([`PowerSeries.dfiniteSubalgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Subalgebra.html#PowerSeries.dfiniteSubalgebra)) is the natural place to state Hadamard closure. It is backed by the finite-rank criterion ([`PowerSeries.isDFinite_iff_exists_smul_iterate_mem_span`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.isDFinite_iff_exists_smul_iterate_mem_span)), which is the final step of the proofs of both 6.2 and 6.3.
- **The chain rule for a polynomial in a series**, `(P(X, g))′ = Q(X, g) + P_Y(X, g) g′` ([`PowerSeries.derivative_aeval_polynomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Derivative.html#PowerSeries.derivative_aeval_polynomial)), is the identity behind the derivative item of 3.1. The routes of 6.2 and 6.3 rely on the same identity.

### Roadmap coverage

Layer 1 is done.

Layer 3 is partial:
- Every item of 3.1 is proved except the claim that rational series are algebraic, which needs a rationality predicate. The coefficient-ring item is proved for torsion-free algebras over a domain, which covers the roadmap's field extensions.
- The tree has nothing for 3.2, the degree of an algebraic series and the membership of its derivatives in `K(x, f)`.

Layer 5 is partial:
- 5.1 and 5.2 are complete. Integration is given by the fact that [differentiation preserves and reflects D-finiteness](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.isDFinite_derivative_iff).
- The README has added 5.3: D-finiteness as finite dimension of the `K(X)`-span of the derivatives, and as an inhomogeneous equation. Neither is in the tree.

Layer 6 is partial. Only the [rescaling of D-finite series](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.IsDFinite.rescale) exists, and that is a prose consequence of 6.1. The tree has no Hadamard closure, no proof that algebraic series are D-finite, and no algebraic substitution.

Layers 2 and 4 are untouched. Searching the tree finds no rationality predicate for one-variable series, no rational series in several variables, no binomial identity and no diagonal theorem.

## The frontier

- **Hadamard closure of D-finite series (6.1)**: `PowerSeries.IsDFinite.hadamard` remains to be stated and proved. All three ingredients are present: the Hadamard coefficient formula, the P-recursive equivalence and termwise products.
- **Algebraic series are D-finite (6.2)**: the homogeneous statement and its order bound by the degree in `Y` are open. Characteristic `p` is already covered by 5.2. The route in characteristic `0` uses the derivative item of 3.1 and the finite-rank criterion, and both are now in place. The inhomogeneous bound also needs 3.2.
- **The degree of an algebraic series (3.2) and the spans of derivatives (5.3)**: both read series in `K⸨X⸩` over `RatFunc K`, and none of these statements exists yet.
- **Rational series and their shifts (2.1)**: arbitrary denominators and the shift characterisation. This rests on ClassicalArithmeticCompletion §2.26, whose `Sequences.IsRational` does not appear in the tree index. Layer 2, the rational item of 3.1 and all of Layer 4 wait on it.
- **The binomial identity (4.1)**: `m! · hadamard (∑ C(m + n, m) aⁿ Xⁿ) g = (d/dX)ᵐ (Xᵐ g(aX))`. It is a comparison of coefficients that needs only Layer 1.
