<!--tauceti-status:v1 {"roadmap":"PELModuli","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer M0","remaining":"star-orders, Albert types, discriminants, lattices and PEL data, the similitude group, Hodge structures and signatures, detPoly classification (M0.15), M0.16 onward","state":"partial"},{"id":"Layer M1","state":"untouched"},{"id":"Layer M2","state":"untouched"},{"id":"Layer M3","state":"untouched"},{"id":"Layer M4","state":"untouched"},{"id":"Layer M5","state":"untouched"},{"id":"Layer M6","state":"untouched"}],"readme_sha":"3b4e3aa008604c433743325c0c1664dd72d1eff27798501c3dbe2601b31e8820","roadmap":"PELModuli","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: PELModuli

This file documents the status of the PELModuli roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started at the bottom of Layer M0. Positive involutions (M0.1) are in place except for the star-order structure, and the determinant polynomial (M0.14) is built for finite free modules. The rest of M0, including the module classification theorem, has not begun, and Layers M1–M6 are untouched.

### Named results

- **The centre of a simple algebra with positive involution is totally real or CM** — the centre is a totally real field with the involution acting trivially, or a CM field with the involution acting as complex conjugation ([`PositiveInvolution.center_classification`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution/Center.html#TauCeti.PositiveInvolution.center_classification)). The fixed centre F₀ is therefore always totally real ([`PositiveInvolution.fixedCenter_totallyReal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution/Center.html#TauCeti.PositiveInvolution.fixedCenter_totallyReal)).
- **Classification of positive involutions of a number field** — if Tr(x σ(x)) ≥ 0 for all x, then σ is the identity of a totally real field or the complex conjugation of a CM field ([`isTotallyReal_and_eq_id_or_isCMField_and_eq_complexConj_of_trace_mul_nonneg`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/PositiveInvolution.html#TauCeti.NumberField.isTotallyReal_and_eq_id_or_isCMField_and_eq_complexConj_of_trace_mul_nonneg)).
- **Reduced and regular traces give the same positivity** — an involution is positive for the reduced trace exactly when it is positive for the trace of left multiplication, because on each simple factor the regular trace is a positive multiple of the reduced trace ([`PositiveInvolution.iff_trace_pos`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution.html#TauCeti.PositiveInvolution.iff_trace_pos)).
- **Positivity after extension to ℝ** — an involution of B is positive exactly when its ℝ-linear extension is positive on ℝ ⊗ B. This is the bridge to the real normal forms needed for the Albert types ([`PositiveInvolution.iff_real`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution/Real.html#TauCeti.PositiveInvolution.iff_real)).
- **Multiplicativity of the determinant polynomial** — in a short exact sequence of finite free modules with compatible families of endomorphisms, the determinant polynomial of the middle term is the product of the outer two ([`LinearMap.detPoly_eq_mul_of_exact`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/LinearMap/Polynomial.html#LinearMap.detPoly_eq_mul_of_exact)).

### Notable definitions and infrastructure

- **Positive involutions** ([`PositiveInvolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution.html#TauCeti.PositiveInvolution)) — a star structure on a ℚ-algebra with Trd(x x*) > 0 for x ≠ 0. These are the algebraic input to every PEL datum, and the roadmap's positive and negative examples check it.
- **The reduced trace of a semisimple algebra** ([`semisimpleReducedTrace`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/Trace/Reduced.html#TauCeti.Algebra.semisimpleReducedTrace)) — defined through the isotypic components, compared with the [reduced trace of a central simple algebra](https://taucetiproject.org/docs/TauCeti/Algebra/CentralSimple/ReducedTrace.html#TauCeti.Algebra.reducedTrace) and with the field trace on the centre. This is the trace M0.3's discriminants are meant to use.
- **The determinant polynomial** ([`LinearMap.detPoly`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/LinearMap/Polynomial.html#LinearMap.detPoly)) — the determinant of the generic element of a linear family of endomorphisms. It is shown to be independent of the basis, compatible with base change, homogeneous of degree the rank, and tied to the characteristic polynomial. Kottwitz's determinant condition is stated in terms of it.

### Roadmap coverage

Layer M0 is partial. In M0.1, positive involutions are done: the definition, the regular-trace and real criteria, stability of the centre and central idempotents, the centre classification and the roadmap's examples. Several integral-order checks have also landed: matrix orders, ℚ is not an order, and ℤ[2i] ⊆ ℤ[i] has index two and is an equality away from 2. The `StarOrder` carrier, `StarOrder.orderEquiv` and the checks that depend on them are missing. M0.14 is done for finite free modules over a commutative ring, with all four of the roadmap's checks; the sheaf-level version over a scheme is not built. M0.2–M0.13 and M0.15–M0.27 have nothing yet. Layers M1 through M6 are untouched.

## The frontier

- **The determinant polynomial classifies modules (M0.15)** — `detPoly_classifies` and its characteristic-zero trace version from `Suggested.lean`. The M0.14 inputs are in place; what remains is the reduced-norm irreducibility argument and the recovery of multiplicities by unique factorization.
- **Star-orders (M0.1)** — `StarOrder`, its equivalence `StarOrder.orderEquiv` with star-stable integral orders, and the M₂(ℤ) and ℤ[2i] checks phrased for star-orders. The underlying integral-order results have landed.
- **The Albert types (M0.2)** — the real normal form of B ⊗ ℝ, with type C, D or A on each simple factor. M0.1's real positivity and centre classification are ready; the roadmap takes the normal form from AbelianSchemesAndArithmeticModuli A6.15 `realRosatiDecomposition`.
- **Discriminants and good primes for orders (M0.3)** — `Order.disc` from the Gram determinant of the reduced trace, and maximality at primes not dividing it. The reduced trace and the regular-versus-reduced comparison it needs are now available.
- **Symplectic O-lattices and PEL data (M0.4–M0.7)** — lattices with compatible alternating pairings, integral and rational PEL data, and the similitude group. Nothing has landed yet, and Layer M1's moduli problems depend on them.
