<!--tauceti-status:v1 {"roadmap":"PELModuli","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer M0","remaining":"star-orders (M0.1), sheaf-level detPoly, M0.15 over scalar extensions, Albert types, discriminants, lattices and PEL data, similitude group, M0.16 onward","state":"partial"},{"id":"Layer M1","state":"untouched"},{"id":"Layer M2","state":"untouched"},{"id":"Layer M3","state":"untouched"},{"id":"Layer M4","state":"untouched"},{"id":"Layer M5","state":"untouched"},{"id":"Layer M6","state":"untouched"}],"readme_sha":"98f7b27df3b004bbec018430ffcbbcdf73fe08ed5223d1ee7cff2d8c91caad2d","roadmap":"PELModuli","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: PELModuli

This file documents the status of the PELModuli roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work is confined to Layer M0. Positive involutions (M0.1) are in place except for star-orders. The determinant polynomial (M0.14) is built for finite free modules, and its classification theorem (M0.15) is proved over a single field but not yet after scalar extension. The rest of M0 has not begun, and Layers M1–M6 are untouched.

### Named results

- **The determinant polynomial classifies representations** — over a field k, two finite-dimensional representations of a semisimple k-algebra are isomorphic exactly when their determinant polynomials agree, with no separability hypothesis on the centre. This is the fact behind Kottwitz's determinant condition ([`AlgHom.detPoly_toLinearMap_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/DetPoly.html#AlgHom.detPoly_toLinearMap_eq_iff); module form [`IsSemisimpleModule.nonempty_linearEquiv_iff_detPoly_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/DetPoly.html#IsSemisimpleModule.nonempty_linearEquiv_iff_detPoly_eq)).
- **Traces classify representations in characteristic zero** — over a field of characteristic zero, equal traces at every element force the two representations to be isomorphic. In characteristic p this fails, as the k^p versus 0 example shows ([`AlgHom.forall_trace_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/Trace/Basic.html#AlgHom.forall_trace_eq_iff)).
- **The centre of a simple algebra with positive involution is totally real or CM** — the involution acts trivially on a totally real centre or as complex conjugation on a CM centre, so the fixed centre F₀ is always totally real ([`PositiveInvolution.center_classification`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution/Center.html#TauCeti.PositiveInvolution.center_classification)).
- **Classification of positive involutions of a number field** — if Tr(x σ(x)) ≥ 0 for all x, then σ is the identity of a totally real field or the complex conjugation of a CM field ([`isTotallyReal_and_eq_id_or_isCMField_and_eq_complexConj_of_trace_mul_nonneg`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/PositiveInvolution.html#TauCeti.NumberField.isTotallyReal_and_eq_id_or_isCMField_and_eq_complexConj_of_trace_mul_nonneg)).
- **Positivity after extension to ℝ** — an involution of B is positive exactly when its extension to ℝ ⊗ B is. This is the bridge to the real normal forms behind the Albert types ([`PositiveInvolution.iff_real`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution/Real.html#TauCeti.PositiveInvolution.iff_real)).

### Notable definitions and infrastructure

- **Positive involutions** ([`PositiveInvolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution.html#TauCeti.PositiveInvolution)) — a star structure on a ℚ-algebra with Trd(x x*) > 0 for x ≠ 0. They are the algebraic input to every PEL datum.
- **The reduced trace of a semisimple algebra** ([`semisimpleReducedTrace`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/Trace/Reduced.html#TauCeti.Algebra.semisimpleReducedTrace)) — defined factor by factor and compared with the reduced trace of a central simple algebra and with the regular trace. It is the trace that M0.3's discriminants are meant to use.
- **The determinant polynomial** ([`LinearMap.detPoly`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/LinearMap/Polynomial.html#LinearMap.detPoly)) — the determinant of the generic element of a linear family of endomorphisms. It is basis-independent, compatible with base change, multiplicative in short exact sequences, and [recovers each characteristic polynomial](https://taucetiproject.org/docs/TauCeti/Algebra/Module/LinearMap/Polynomial.html#LinearMap.aeval_detPoly_eq_charpoly). Kottwitz's determinant condition is stated in terms of it.

### Roadmap coverage

Layer M0 is partial. In M0.1, positive involutions are done, along with their roadmap examples and several integral-order checks, but the `StarOrder` carrier and its equivalence with star-stable orders are missing. M0.14 is done for finite free modules over a commutative ring; the sheaf-level version over a scheme is not built. In M0.15, the same-field classification, its characteristic-zero trace form, the characteristic-p counterexample and the M₂ generic-determinant check have landed. The scalar-extension statement over C ⊗ₖ K and the inseparable-centre example have not. M0.2–M0.13 and M0.16–M0.27 have nothing yet. Layers M1 through M6 are untouched.

## The frontier

- **Scalar-extension form of M0.15** — classify modules over C ⊗ₖ K by determinant polynomials when the centre of C is separable, by applying the same-field theorem once C ⊗ₖ K is shown to be semisimple; then add the inseparable-centre check over 𝔽_p(t).
- **Star-orders (M0.1)** — `StarOrder`, its equivalence `StarOrder.orderEquiv` with star-stable integral orders, and the M₂(ℤ) and ℤ[2i] checks phrased for star-orders. The underlying integral-order results are in place.
- **The Albert types (M0.2)** — the real normal form of B ⊗ ℝ, with type C, D or A on each simple factor. Real positivity and the centre classification are ready; the roadmap takes the normal form from AbelianSchemesAndArithmeticModuli A6.15.
- **Discriminants and good primes for orders (M0.3)** — `Order.disc` from the Gram determinant of the reduced trace, and maximality at primes not dividing it. The reduced trace is available.
- **Symplectic O-lattices and PEL data (M0.4–M0.7)** — lattices with compatible alternating pairings, integral and rational PEL data, and the similitude group. Nothing has landed, and Layer M1's moduli problems and M0.16's reflex field depend on them.
