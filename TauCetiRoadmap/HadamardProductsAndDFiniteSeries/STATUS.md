<!--tauceti-status:v1 {"roadmap":"HadamardProductsAndDFiniteSeries","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"arbitrary denominators and the shift characterisation (2.1), Hadamard closure (2.2), rational series in several variables (2.3)","state":"untouched"},{"id":"Layer 3","remaining":"closure of algebraic series under rescaling, inversion, substitution, differentiation and coefficient-field extension (3.1)","state":"untouched"},{"id":"Layer 4","remaining":"the binomial identity and rational ⊙ algebraic in characteristic 0 (4.1), the diagonal theorem for bivariate rational series (4.2)","state":"untouched"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Hadamard closure of D-finite series (6.1), algebraic series are D-finite with the order bound (6.2), algebraic substitution (6.3)","state":"partial"}],"readme_sha":"496f492bd309e2aa67b70cb4c3337b455cb79b78bd33d8ea118eaaadb19133e6","roadmap":"HadamardProductsAndDFiniteSeries","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: HadamardProductsAndDFiniteSeries

This file documents the status of the HadamardProductsAndDFiniteSeries roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (Hadamard products and diagonals) and Layer 5 (P-recursive sequences and the D-finite API) are done. Layer 6 has the rescaling of D-finite series but none of its three closure theorems. Rational and algebraic series (Layers 2–4) have not begun.

### Named results

- **D-finite iff P-recursive** — a power series is D-finite over `k` exactly when its coefficient sequence satisfies a polynomial-coefficient linear recurrence, over every field `k` and every commutative `k`-algebra `K` ([`PowerSeries.isDFinite_iff_isPRecursive`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.isDFinite_iff_isPRecursive)).
- **Termwise products of P-recursive sequences** — Stanley's Theorem 6.4.12: the termwise product of two P-recursive sequences is P-recursive ([`TauCeti.IsPRecursive.mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/PRecursive.html#TauCeti.IsPRecursive.mul)). Together with the equivalence above, this is all of the substance of Hadamard closure for D-finite series.
- **Melczer's order bounds** — if `f` and `g` satisfy equations of orders `r` and `s`, then `f + g` satisfies one of order at most `r + s` ([`PowerSeries.exists_equation_add_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.exists_equation_add_le)) and `f g` one of order at most `r s` ([`PowerSeries.exists_equation_mul_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.exists_equation_mul_le)).
- **Diagonals of separated variables** — the diagonal of `f(x) g(y)` is the Hadamard product of `f` and `g`, the bridge between the two operations ([`MvPowerSeries.diagonal_toMvPowerSeries_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#MvPowerSeries.diagonal_toMvPowerSeries_mul)).
- **Rescaling as a Hadamard product** — the Hadamard product with `∑ cⁿ Xⁿ` is `f(cX)` ([`PowerSeries.mk_pow_hadamard`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#PowerSeries.mk_pow_hadamard)).

### Notable definitions and infrastructure

- **The Hadamard product** ([`PowerSeries.hadamard`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#PowerSeries.hadamard)) is bundled as a bilinear map ([`PowerSeries.hadamardBilin`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#PowerSeries.hadamardBilin)), with the geometric series as its identity. The diagonal is available in any finite number of variables ([`MvPowerSeries.diagonal`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#MvPowerSeries.diagonal)). The bilinear form is what the planned proof of rational Hadamard closure pushes the two shift spans through.
- **P-recursive sequences** ([`TauCeti.IsPRecursive`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#TauCeti.IsPRecursive)) are closed under shifts, tails and partial sums. In positive characteristic every sequence is P-recursive. This turns D-finite questions into coefficient recurrences, which is how 6.1 is meant to go.
- **The D-finite subalgebra** ([`PowerSeries.dfiniteSubalgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Subalgebra.html#PowerSeries.dfiniteSubalgebra)) is the natural place to state closure under Hadamard products. It is supported by the finite-rank criterion ([`PowerSeries.isDFinite_iff_exists_smul_iterate_mem_span`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.isDFinite_iff_exists_smul_iterate_mem_span)), which 6.2 and 6.3 both end with.

### Roadmap coverage

Layer 1 is done, as before. Layer 5 is done. Every named item of 5.1 is in the tree. So is every item of 5.2: positive characteristic, the subalgebra and both order bounds, with integration given by the fact that [differentiation preserves and reflects D-finiteness](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.isDFinite_derivative_iff). Layer 6 is partial. [Rescaling of D-finite series](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DFinite/Basic.html#PowerSeries.IsDFinite.rescale), one of the prose consequences of 6.1, exists. The tree has no Hadamard closure, no algebraic-implies-D-finite and no algebraic substitution. Layers 2, 3 and 4 are untouched. Searching the tree finds no arbitrary-denominator or shift characterisation of rational series, no rational series in several variables, no closure of algebraic series, no binomial identity and no diagonal theorem. The record does not show whether the README's numerical Checks, such as the Catalan or harmonic-number recurrences, were formalised.

## The frontier

- **Hadamard closure of D-finite series (6.1)** — state and prove `PowerSeries.IsDFinite.hadamard`. All three ingredients are present: the Hadamard coefficient formula, the P-recursive equivalence and termwise products. Closure of the D-finite subalgebra under Hadamard products follows.
- **Rational series and their shifts (2.1)** — arbitrary nonzero denominators, and rationality as finite-dimensionality of the shift span. This rests on ClassicalArithmeticCompletion §2.26, whose `Sequences.IsRational` does not appear in the tree index. Everything else in Layers 2–4 needs it.
- **Hadamard products of rational series (2.2)** — over every field, through the bilinear Hadamard product, once 2.1 is in place.
- **Closure of algebraic series (3.1)** — rescaling, inversion, substitution, differentiation in characteristic `0`, and coefficient-field extension. This is the prerequisite for 6.2, 6.3 and Layer 4.
- **The binomial identity (4.1)** — `m! · hadamard (∑ C(m + n, m) aⁿ Xⁿ) g = (d/dX)ᵐ (Xᵐ g(aX))`, a coefficient comparison that needs only Layer 1.
