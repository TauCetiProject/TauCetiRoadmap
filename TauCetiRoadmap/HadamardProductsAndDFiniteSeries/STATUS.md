<!--tauceti-status:v1 {"roadmap":"HadamardProductsAndDFiniteSeries","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c","ts":"2026-12-10T06:04:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"arbitrary denominators and the shift characterisation (2.1), Hadamard closure (2.2), rational series in several variables (2.3)","state":"untouched"},{"id":"Layer 3","remaining":"closure of algebraic series under rescaling, inversion, substitution, differentiation and coefficient-field extension (3.1)","state":"untouched"},{"id":"Layer 4","remaining":"the binomial identity, rational ⊙ algebraic in characteristic 0 (4.1), and the diagonal theorem for bivariate rational series (4.2)","state":"untouched"},{"id":"Layer 5","remaining":"P-recursive sequences, D-finite iff P-recursive, and the D-finite API in 5.2","state":"untouched"},{"id":"Layer 6","remaining":"D-finite closure under Hadamard products, algebraic series are D-finite, and algebraic substitution","state":"untouched"}],"readme_sha":"496f492bd309e2aa67b70cb4c3337b455cb79b78bd33d8ea118eaaadb19133e6","roadmap":"HadamardProductsAndDFiniteSeries","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c"}-->
# Status: HadamardProductsAndDFiniteSeries

This file documents the status of the HadamardProductsAndDFiniteSeries roadmap up until `8794d86` (2026-12-10T06:04:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the Hadamard product and the diagonal exist with the full API the roadmap asks for, including the two diagonal identities the later proofs need. Nothing has landed for rational, algebraic or D-finite series, so none of the closure theorems has begun.

### Named results

- **Diagonals of separated variables** — the diagonal of `f(x) g(y)` is the Hadamard product of `f` and `g`, the bridge between the two operations ([`MvPowerSeries.diagonal_toMvPowerSeries_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#MvPowerSeries.diagonal_toMvPowerSeries_mul)).
- **Diagonals of a product variable** — the diagonal of `f(x y)` is `f` ([`MvPowerSeries.diagonal_subst_X_mul_X`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#MvPowerSeries.diagonal_subst_X_mul_X)), and more generally the diagonal of `f(x₁ ⋯ x_d)` is `f` ([`MvPowerSeries.diagonal_subst_prod_X`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#MvPowerSeries.diagonal_subst_prod_X)).
- **Rescaling as a Hadamard product** — the Hadamard product with `∑ cⁿ Xⁿ` is `f(cX)` ([`PowerSeries.mk_pow_hadamard`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#PowerSeries.mk_pow_hadamard)); this is how Layer 6 will get D-finiteness of rescalings.
- **The Euler operator as a Hadamard product** — the Hadamard product with `∑ n Xⁿ` is `X d/dX` ([`PowerSeries.mk_natCast_hadamard`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#PowerSeries.mk_natCast_hadamard)).

### Notable definitions and infrastructure

- **The Hadamard product** ([`PowerSeries.hadamard`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#PowerSeries.hadamard)), bundled as a bilinear map ([`PowerSeries.hadamardBilin`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#PowerSeries.hadamardBilin)). It is associative and commutative, with the geometric series `(1 − X)⁻¹` as its identity. The bilinear form is what the planned proof that rational series are closed under Hadamard products uses, by pushing the two finite-dimensional shift spans through it.
- **The diagonal** ([`MvPowerSeries.diagonal`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#MvPowerSeries.diagonal)) in any finite number of variables, with a linear-map version ([`MvPowerSeries.diagonalLinearMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Hadamard.html#MvPowerSeries.diagonalLinearMap)). It is the object of the diagonal theorem in Layer 4.

### Roadmap coverage

Layer 1 is done: every named item of 1.1 and 1.2 has landed in `TauCeti/RingTheory/PowerSeries/Hadamard.lean`. The declaration record does not show whether the README's worked checks, such as `hadamard (1 − 2X)⁻¹ (1 − 3X)⁻¹ = (1 − 6X)⁻¹` or the diagonal `∑ C(2n, n) Xⁿ` of `(1 − x − y)⁻¹`, were also formalised. Layers 2 to 6 are untouched. They are rational series (shift characterisation, Hadamard closure, several variables), algebraic series closure, the two algebraicity theorems, P-recursive sequences with the D-finite API, and the D-finite closure theorems.

## The frontier

- **Rational series and their shifts (2.1)** — prove that arbitrary nonzero denominators suffice, and that a series is rational iff its shifts span a finite-dimensional space. These rest on ClassicalArithmeticCompletion §2.26, and everything else in Layers 2–4 needs them.
- **Hadamard products of rational series (2.2)** — over every field, now that the bilinear Hadamard product exists. It needs only the shift characterisation of 2.1.
- **D-finite iff P-recursive (5.1)** — define P-recursive sequences and prove that a series is D-finite exactly when its coefficient sequence is P-recursive, together with closure under termwise products. Layer 5 does not depend on Layers 1–4, so it can proceed in parallel with Layer 2.
- **The binomial identity (4.1)** — `m! · hadamard (∑ C(m + n, m) aⁿ Xⁿ) g = (d/dX)ᵐ (Xᵐ g(aX))` is a coefficient comparison over any commutative ring. It needs only Layer 1, although the rational ⊙ algebraic theorem it serves also needs Layers 2–3.
- **Rational series in several variables (2.3)** — the predicate, its ring operations, and its agreement with the one-variable notion. Together with Layer 3 this is what the diagonal theorem of 4.2 requires.
