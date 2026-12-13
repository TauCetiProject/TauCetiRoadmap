<!--tauceti-status:v1 {"roadmap":"QuaternionArithmetic","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"quadratic subfields (0.6), most worked symbol algebras (0.7), local-invariant reading and abstract-predicate comparison of ramification (0.2-0.3)","state":"partial"},{"id":"Layer 1","remaining":"discriminants, codifferent and maximality criterion (1.3-1.7), Eichler orders and level (1.8-1.11), lattice products (1.12), A4 quotient of Hurwitz units","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"88dbac3840529013e25be3e3c243919bc80ee141bff84c828fdd2c1cc8294116","roadmap":"QuaternionArithmetic","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: QuaternionArithmetic

This file documents the status of the QuaternionArithmetic roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 has ramification, the discriminant and the definite/indefinite split. It does not yet have quadratic subfields or most worked symbol algebras. In Layer 1 the Hurwitz order is essentially finished, with its units, its Euclidean property, principal ideals and the conjugacy of maximal orders, and unit groups of orders are in place. The general theory of discriminants, the maximality criterion and Eichler orders has not started. Nothing has landed for Layers 2 through 10.

### Named results

- **The unit group of the Hurwitz order is SL₂(𝔽₃)**: the order has [24 units](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Units.html#TauCeti.QuaternionAlgebra.card_units_hurwitzOrder), all of reduced norm 1, and reduction modulo 3 [identifies them with SL₂(𝔽₃)](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Units.html#TauCeti.QuaternionAlgebra.nonempty_units_hurwitzOrder_mulEquiv_specialLinearGroup).
- **Maximal orders of Hamilton's quaternions are conjugate**: the Hurwitz order is [maximal](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Basic.html#TauCeti.QuaternionAlgebra.isMaximalOrder_hurwitzOrder), and a ℤ-order of ℍ[ℚ,−1,−1] is maximal [exactly when it is a conjugate of it](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Ideal.html#TauCeti.QuaternionAlgebra.isMaximalOrder_iff_exists_eq_map_hurwitzOrder). The proof runs through the order being norm-Euclidean on [both](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Basic.html#TauCeti.QuaternionAlgebra.exists_mem_hurwitzOrder_eq_mul_add_normForm_lt) [sides](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Basic.html#TauCeti.QuaternionAlgebra.exists_mem_hurwitzOrder_eq_mul_add_normForm_lt'), and therefore left- and right-principal.
- **Definiteness over ℚ and the parity of the discriminant**: ℍ[ℚ,a,b] is definite [exactly when a, b < 0](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.isTotallyDefinite_rat_iff), and [exactly when D has an odd number of prime factors](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.isTotallyDefinite_iff_odd_card_primeFactors_discNat).
- **The ramification set has even cardinality**: a quaternion algebra over a number field [ramifies at an even number of places](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Basic.html#TauCeti.QuaternionAlgebra.even_card_ramifiedFinitePlaces_add_card_ramifiedRealPlaces), counting both finite and real places. This is Hilbert's product formula.
- **The discriminant detects ramification**: a prime divides the discriminant [exactly when the algebra ramifies there](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Discriminant.html#TauCeti.QuaternionAlgebra.asIdeal_dvd_discIdeal_iff). Over ℚ, D is [the product of the ramified primes](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Discriminant.html#TauCeti.QuaternionAlgebra.discNat_eq_prod_image).

### Notable definitions and infrastructure

- [Ramification at a finite place](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Basic.html#TauCeti.QuaternionAlgebra.IsRamifiedAt), and at a real place, is defined by local Hilbert symbols and shown to mean that the completion is a division algebra. [Total definiteness](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.IsTotallyDefinite) is shown to mean that the field is totally real and the algebra is ramified at every real place.
- [The integer discriminant D](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Discriminant.html#TauCeti.QuaternionAlgebra.discNat) and [the reduced trace pairing](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/ReducedTrace.html#QuaternionAlgebra.reducedTraceForm) are the inputs for the discriminants of orders and the maximality criterion of 1.3–1.7.
- [Conjugacy of maximal orders from principality](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/PrincipalIdealRing.html#TauCeti.IntegralOrder.isMaximalOrder_iff_exists_eq_map_of_isPrincipalIdealRing) is stated for any maximal order with principal left ideals in a division algebra, not only for Hurwitz.

### Roadmap coverage

Layer 0 is partial. Items 0.1, 0.4 and 0.5 are done; for 0.5, total definiteness also gives [a division ring](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.divisionRingOfIsTotallyDefinite) and positive-definite real norm forms. Items 0.2 and 0.3 are done except for two pieces: the comparison with the abstract ramification predicate and the local-invariant reading (inv = 1/2). Item 0.6 (quadratic subfields) has not started. In 0.7 only Hamilton's D = 2 and the split D = 1 are in place.

Layer 1 is partial. Item 1.2 (unit groups) is done. Item 1.13 (the Hurwitz order) is done except for the extension 1 → ±1 → O_H^× → A₄ → 1. Its ideals are principal as ideals of the ring, not yet as fractional lattices. Item 1.1 lacks the comparisons between left and right orders. Items 1.3–1.12 have not started.

Layers 2–10 are untouched.

## The frontier

- **Discriminants of orders and the maximality criterion (1.3–1.7)**: define the trace and reduced discriminants and the codifferent, then prove that O is maximal exactly when discrd O equals the discriminant.
- **Lattice products and invertible lattices (1.12)**: define products, principal and invertible lattices and nrd(I). Then restate Hurwitz principality for right fractional ideals, as the class-number computation of 3.8 needs.
- **Worked symbol algebras (0.7)**: compute D for ℍ[ℚ,−1,−3], ℍ[ℚ,3,−1], ℍ[ℚ,−1,−13] and the rest of the README's list. This needs the dyadic Hilbert symbol values from QuadraticFormInvariants 6C.
- **Quadratic subfields (0.6)**: prove that a quadratic field embeds in B exactly when no ramified place of B splits in it. This needs the Brauer restriction square and splitting by a quadratic extension, both named in the README.
- **The A₄ quotient of the Hurwitz units (1.13)**: the last missing statement of 1.13, the extension of A₄ by ±1.
