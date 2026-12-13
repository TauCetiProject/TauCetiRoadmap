<!--tauceti-status:v1 {"roadmap":"CanonicalModelsAndGonality","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"transcendental case of 1.7 (gonality_eq_of_isAlgClosed), the geometric point-count bound of 1.8, and the hyperelliptic converse of 1.9","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"41b1e4f9fe0c659d7b8b1e2bcdbc8b104b9ffdd90d0da28096f25b1e231b8c1e","roadmap":"CanonicalModelsAndGonality","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: CanonicalModelsAndGonality

This file documents the status of the CanonicalModelsAndGonality roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, gonality, is nearly done. Three pieces remain: the transcendental case of the geometric gonality, the geometric form of the finite-field point-count bound, and the converse for Weierstrass places. Nothing has landed for Layers 2 to 9, which cover models, the canonical map, plane models, Brill–Noether, quotients, low-degree points, Abramovich's bound and schemes.

### Named results

- **The pencil description of gonality** — over an exact constant field, the gonality is the least degree of a divisor whose Riemann–Roch space has dimension at least two, and a divisor of that degree is base-point-free ([`gonality_eq_sInf_degree`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Basic.html#TauCeti.gonality_eq_sInf_degree)).
- **Hyperelliptic means gonality two** — over a perfect field and in genus at least two, Tau Ceti's hyperelliptic predicate is equivalent to gonality two ([`gonality_eq_two_iff_isHyperellipticFunctionField`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Basic.html#TauCeti.gonality_eq_two_iff_isHyperellipticFunctionField)).
- **Poonen's monotonicity under finite maps** — gonality does not drop along a finite extension `F' / F`, and it grows by at most the factor `[F' : F]` ([`gonality_le_gonality_of_finiteDimensional`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Extension.html#TauCeti.gonality_le_gonality_of_finiteDimensional)).
- **The geometric gonality is well defined** — over a perfect field with exact constants, every algebraically closed `K` algebraic over `k` gives the same gonality for `F · K`. Extending the constants never raises the gonality, so `gon_{k̄} ≤ gon_k` ([`gonality_eq_gonality_of_isAlgClosed_of_isAlgebraic`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Geometric.html#TauCeti.gonality_eq_gonality_of_isAlgClosed_of_isAlgebraic), [`gonality_le_gonality_of_constantCompositum_eq_top`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Geometric.html#TauCeti.gonality_le_gonality_of_constantCompositum_eq_top)).
- **The finite-field point-count bound** — over `𝔽_q`, a curve has at most `gon_k(F) · (q + 1)` rational points, and more generally at most `d (q + 1)` for any degree-`d` map to the line ([`card_degree_eq_one_le_gonality`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/PointCount.html#TauCeti.card_degree_eq_one_le_gonality), [`card_degree_eq_one_le`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/PointCount.html#TauCeti.card_degree_eq_one_le)).

The low-genus formulas are also proved. In genus zero the gonality is the index, and in genus one it is `max 2 (index)` ([`gonality_of_genus_eq_one`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Index.html#TauCeti.gonality_of_genus_eq_one)). The formula for disconnected curves, `gon_k = [K : k] · gon_K`, is proved as well ([`gonality_eq_finrank_mul_gonality_algebraicClosure`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/ConstantField.html#TauCeti.gonality_eq_finrank_mul_gonality_algebraicClosure)).

### Notable definitions and infrastructure

- **Gonality** ([`gonality`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Basic.html#TauCeti.gonality)) is defined field-theoretically, never through maps to `ℙ¹`. It is invariant under [semilinear isomorphisms](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/ConstantField.html#TauCeti.gonality_eq_of_ringEquiv), which together with [uniqueness of the constant field extension](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/ConstantExtension/TensorProduct.html#TauCeti.exists_ringEquiv_of_constantCompositum_eq_top) is what makes `gon_{k̄}` independent of choices.
- **The index** ([`index`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Divisor/Index.html#TauCeti.index)) is the least positive degree of a divisor. It divides both the gonality and `2g − 2`, and it separates arithmetic from geometric gonality in low genus.
- **Counting rational places** — [`k(x)` has `#k + 1` rational places](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Place/RatFunc/Basic.html#TauCeti.Place.encard_setOf_degree_eq_one_ratFunc), and [a finite extension with the same constant field multiplies their number by at most its degree](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Place/Extension/Fibre.html#TauCeti.Place.encard_setOf_degree_eq_one_le_finrank_mul). These two counts are the inputs to the finite-field point-count bound.

### Roadmap coverage

Layer 1 is partial. Sections 1.1 to 1.6 and 1.10 are done. Section 1.7 is done for algebraic constant extensions, but invariance under a transcendental extension of algebraically closed fields (`gonality_eq_of_isAlgClosed`) has not landed. Section 1.8 has its arithmetic form, while the geometric form `card_degree_eq_one_le_geometric_gonality` is missing. Section 1.9 has only the bound by a pole number. Layers 2 to 9 are all untouched.

## The frontier

- **The geometric point-count bound (1.8)** — prove `#X(𝔽_q) ≤ gon_{k̄}(F) · (q + 1)`. The proof takes a minimal pencil `z` over a finite constant extension, and `σ(z) − z^q`, with `σ` the Frobenius, vanishes at every rational place. The algebraic half of 1.7 that this needs is now in place.
- **Weierstrass places (1.9)** — over a perfect field in genus at least two, prove that `2` is a pole number at a rational place exactly when the field is hyperelliptic with that place ramified.
- **Transcendental constant extensions (1.7)** — prove `gonality_eq_of_isAlgClosed` for algebraically closed `k' ⊆ K`, such as `ℚ̄ ⊆ ℂ`. This needs geometric integrality from AlgebraicCurves Layer 12, and symmetric powers with semicontinuity of `h⁰` from JacobianChallenge Layer C.
- **Model data (Layer 2)** — define a model with its divisor, degree, homogeneous ideal and Hilbert function, and prove that `p_a` exists (2.3). Layers 3, 4 and 9 build on this.
- **Base points and very ampleness (2.4–2.5)** — prove the `2g` and `2g + 1` theorems. These are the prerequisites for the canonical model and Noether's theorem in Layer 3.
