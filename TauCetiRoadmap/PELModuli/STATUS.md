<!--tauceti-status:v1 {"roadmap":"PELModuli","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer M0","remaining":"Albert types, discriminants, M0.4's self-duality/multi-rank/polarization type, PEL data and similitude group, M0.15 over C ⊗ K, Hodge and reflex fields","state":"partial"},{"id":"Layer M1","state":"untouched"},{"id":"Layer M2","state":"untouched"},{"id":"Layer M3","state":"untouched"},{"id":"Layer M4","state":"untouched"},{"id":"Layer M5","state":"untouched"},{"id":"Layer M6","state":"untouched"}],"readme_sha":"bd5a883e04d56a736732fa5f73ed98e0ef5a444aa84789248b860a1ed2494ed7","roadmap":"PELModuli","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: PELModuli

This file documents the status of the PELModuli roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All work so far is in Layer M0. Positive involutions and star-orders (M0.1) are in place. The determinant polynomial (M0.14) and the same-field form of its classification theorem (M0.15) are proved, and the core of the symplectic O-lattice API (M0.4) has landed. PEL data, the similitude group, discriminants, Hodge structures and reflex fields have not begun, and Layers M1–M6 are untouched.

### Named results

- **The determinant polynomial classifies representations**: over a field k, two finite-dimensional representations of a semisimple k-algebra are isomorphic exactly when their determinant polynomials agree, with no separability hypothesis on the centre. Kottwitz's determinant condition rests on this ([`AlgHom.detPoly_toLinearMap_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/DetPoly.html#AlgHom.detPoly_toLinearMap_eq_iff)).
- **Traces classify representations in characteristic zero**: equal traces at every element force isomorphism. This fails in characteristic p, where k^p and 0 both have zero trace ([`AlgHom.forall_trace_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/Trace/Basic.html#AlgHom.forall_trace_eq_iff)).
- **The centre of a simple algebra with positive involution is totally real or CM**: the involution acts trivially on a totally real centre or as complex conjugation on a CM centre ([`PositiveInvolution.center_classification`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution/Center.html#TauCeti.PositiveInvolution.center_classification)).
- **Classification of positive involutions of a number field**: if Tr(x σ(x)) ≥ 0 for all x, then σ is either the identity of a totally real field or the complex conjugation of a CM field ([`isTotallyReal_and_eq_id_or_isCMField_and_eq_complexConj_of_trace_mul_nonneg`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/PositiveInvolution.html#TauCeti.NumberField.isTotallyReal_and_eq_id_or_isCMField_and_eq_complexConj_of_trace_mul_nonneg)).
- **The dual index detects self-duality**: a symplectic O-lattice has finite index in its dual, the index is the order of the discriminant module, and it is one exactly when the lattice is self-dual. This is the index that enters the bad primes ([`SymplecticOLattice.dualIndex_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticOLattice/Basic.html#TauCeti.SymplecticOLattice.dualIndex_eq_one_iff)).

### Notable definitions and infrastructure

- **Positive involutions** ([`PositiveInvolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution.html#TauCeti.PositiveInvolution)): a star structure on a ℚ-algebra with Trd(x x*) > 0 for x ≠ 0, testable equally with the regular trace or after extending to ℝ. Every PEL datum takes this as its algebraic input.
- **The determinant polynomial** ([`LinearMap.detPoly`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/LinearMap/Polynomial.html#LinearMap.detPoly)): the determinant of the generic element of a linear family of endomorphisms. It is basis-independent, compatible with base change, multiplicative in short exact sequences, and recovers each characteristic polynomial. Kottwitz's determinant condition is stated in terms of it.
- **Symplectic O-lattices** ([`SymplecticOLattice`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticOLattice/Basic.html#TauCeti.SymplecticOLattice)): O-stable lattices with an integral alternating form for which b and b* are adjoint. They come with an O-stable dual, identified with the integer linear dual through the pairing, and a [scalar extension to any commutative ring](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticOLattice/Basic.html#TauCeti.SymplecticOLattice.baseChange) that stays alternating and adjoint over nonflat rings. With star-orders, they are the two carriers an integral PEL datum needs.

### Roadmap coverage

Layer M0 is partial. M0.1 is done: besides positive involutions and their checks, the tree now has [star-orders](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Star/Basic.html#TauCeti.IntegralOrder.StarOrder) with their [equivalence to star-stable orders](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Star/Basic.html#TauCeti.IntegralOrder.StarOrder.orderEquiv) and matrix star-orders. An earlier report listed these as missing. M0.2 has the real normal forms of positive involutions on real, complex and quaternionic matrix algebras (for example [`AlgEquiv.exists_posDef_map_star_eq_real`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution/Matrix.html#AlgEquiv.exists_posDef_map_star_eq_real)), but the Albert-type theorem and `I_bad` are not stated. In M0.4 the carrier, dual, dual index, scalar extension and the plane and zero checks are done. Self-duality at a prime, the multi-rank, the polarization type and the rank-four check with dual index d² are not. M0.14 is done for finite free modules. M0.15 has its same-field and characteristic-zero forms but lacks the scalar-extension statement and the inseparable-centre example. A search of the tree found nothing yet for M0.3, M0.5–M0.13 or M0.16–M0.28. Layers M1 through M6 are untouched.

## The frontier

- **Finish M0.4**: `IsSelfDualAt` (self-duality at every p not dividing the dual index), the multi-rank, the polarization type for O = ℤ, and the weight-(1, d) rank-four lattice with dual index d². The dual of the weight-d plane is already computed.
- **Integral PEL data (M0.5)**: both carriers it needs, star-orders and symplectic O-lattices, now exist. What remains is the complex structure h with its adjointness and positivity conditions, the Siegel and zero examples, and the wrong-sign check.
- **Scalar-extension form of M0.15**: classify modules over C ⊗ₖ K by determinant polynomials when the centre of C is separable, by showing C ⊗ₖ K is semisimple and applying the same-field theorem. The 𝔽_p(t) inseparable-centre example also remains.
- **The Albert types (M0.2)**: assemble the existing real matrix normal forms into `albertTypes`, with constancy of the type on each simple factor and `I_bad`.
- **Discriminants and good primes for orders (M0.3)**: `Order.disc` from the Gram determinant of the reduced trace, and maximality at primes not dividing it.
