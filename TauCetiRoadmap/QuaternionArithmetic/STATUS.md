<!--tauceti-status:v1 {"roadmap":"QuaternionArithmetic","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"quadratic subfields (0.6), most worked symbol algebras (0.7), the topological and finite-adelic API of 0.8, local-invariant reading of ramification","state":"partial"},{"id":"Layer 1","remaining":"discriminant ideals, codifferent and maximality criterion (1.3-1.7), Eichler theory and level (1.8-1.11), star comparison, compatibility and nrd(I) (1.1, 1.12), A4 quotient","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"99a94926ac32a201c1be28ad35336d205f8c0844593d1f105bd353ebea795f4e","roadmap":"QuaternionArithmetic","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: QuaternionArithmetic

This file documents the status of the QuaternionArithmetic roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 has ramification, the discriminant and the definite/indefinite split. It lacks quadratic subfields, most of the worked symbol algebras, and the topological and finite-adelic API of 0.8. Layer 1 has a finished Hurwitz order, unit groups of orders, and now right orders with principal and invertible lattices. The discriminant theory of quaternion orders, the maximality criterion and most of the Eichler-order theory are still missing. Nothing has landed for Layers 2 through 10.

### Named results

- **The unit group of the Hurwitz order is SL₂(𝔽₃)**: the order has [24 units](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Units.html#TauCeti.QuaternionAlgebra.card_units_hurwitzOrder), all of reduced norm 1, and reduction modulo 3 [identifies them with SL₂(𝔽₃)](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Units.html#TauCeti.QuaternionAlgebra.nonempty_units_hurwitzOrder_mulEquiv_specialLinearGroup).
- **Maximal orders of Hamilton's quaternions are conjugate**: a ℤ-order of ℍ[ℚ,−1,−1] is maximal [exactly when it is a conjugate of the Hurwitz order](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Ideal.html#TauCeti.QuaternionAlgebra.isMaximalOrder_iff_exists_eq_map_hurwitzOrder). The proof goes through the Hurwitz order being norm-Euclidean on both sides, hence left- and right-principal.
- **Definiteness over ℚ and the parity of the discriminant**: ℍ[ℚ,a,b] is definite [exactly when a, b < 0](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.isTotallyDefinite_rat_iff), and [exactly when D has an odd number of prime factors](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.isTotallyDefinite_iff_odd_card_primeFactors_discNat).
- **Hilbert's product formula for quaternion algebras**: a quaternion algebra over a number field [ramifies at an even number of places](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Basic.html#TauCeti.QuaternionAlgebra.even_card_ramifiedFinitePlaces_add_card_ramifiedRealPlaces), finite and real together.
- **The discriminant detects ramification**: a prime divides the discriminant [exactly when the algebra ramifies there](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Discriminant.html#TauCeti.QuaternionAlgebra.asIdeal_dvd_discIdeal_iff). Over ℚ, D is [the product of the ramified primes](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Discriminant.html#TauCeti.QuaternionAlgebra.discNat_eq_prod_image).

### Notable definitions and infrastructure

- [Ramification at a finite place](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Basic.html#TauCeti.QuaternionAlgebra.IsRamifiedAt), and at a real place, is defined by local Hilbert symbols. It is shown to mean that the completion is a division algebra, and it underlies the discriminant and the definiteness criteria.
- [Invertible lattices](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Invertible.html#Submodule.IsInvertibleLattice) and principal lattices are built on left and right orders, with [principal lattices invertible](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Invertible.html#Submodule.IsPrincipalLattice.isInvertibleLattice). They are the carrier that the ideal classes of Layer 3 and the Brandt matrices of Layer 7 will need.
- [Conjugacy of maximal orders from principality](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/PrincipalIdealRing.html#TauCeti.IntegralOrder.isMaximalOrder_iff_exists_eq_map_of_isPrincipalIdealRing) holds for any maximal order with principal left ideals in a division algebra, not only for the Hurwitz order.

### Roadmap coverage

Layer 0 is partial. Items 0.1, 0.4 and 0.5 are done. Items 0.2 and 0.3 are done except for the comparison with the abstract ramification predicate and the local-invariant reading inv = 1/2. Item 0.6 (quadratic subfields) has not started. In 0.7 only Hamilton's D = 2 and the split D = 1 are in place. The new item 0.8 has its supplied base: trace, norm, coefficient change, base change and the matrix comparisons. Its own API, which includes the topology on ℍ[A,a,b] and B̂ as a restricted product of the B_v, is not in the tree.

Layer 1 is partial. Items 1.2 and 1.13 are done, except for the A₄ quotient of the Hurwitz units. Item 1.1 is done except for the quaternion comparison O_L(star I) = star O_R(I). Item 1.12 is done for products, principal and invertible lattices and their transport, but compatibility, local principality, nrd(I) and invariance under conjugation are missing. Items 1.3–1.11 have general tools but none of their quaternion statements. The general tools are [the regular discriminant with its index-square law over ℤ](https://taucetiproject.org/docs/TauCeti/RingTheory/Discriminant/Regular.html#Subring.regularDiscr_eq_relIndex_sq_mul), [maximal orders of M_n(F) over a PID as the conjugates of M_n(R)](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Matrix.html#TauCeti.IntegralOrder.isMaximalOrder_iff_exists_eq_map_innerAut_bot_matrix), and [Eichler orders](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Eichler.html#TauCeti.IntegralOrder.IsEichlerOrder) with their [local form over a DVR](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Eichler.html#TauCeti.IntegralOrder.isEichlerOrder_iff_exists_eq_map_innerAut_map_M2O0_maximalIdeal_pow). The ideal-valued and reduced discriminants, the codifferent, the maximality criterion and the level are all missing.

Layers 2–10 are untouched.

## The frontier

- **Discriminants of orders and the maximality criterion (1.3–1.7)**: the basis-level regular discriminant exists. The trace and reduced discriminant ideals, the codifferent, and the criterion that O is maximal exactly when discrd O = disc B all remain to be built.
- **Completing 1.12 and starting 3.1**: prove invertibility invariant under I ↦ star I, with 1.1's O_L(star I) = star O_R(I). Then define compatibility, local principality and nrd(I), and restate Hurwitz principality for right fractional ideals.
- **Eichler orders (1.8–1.9)**: the definition and the local form are present. Still to prove: being Eichler is local, superorders of Eichler orders are Eichler, the normalizer quotient is ℤ/2, and the hereditary criterion. The level waits on the reduced discriminant.
- **Worked symbol algebras (0.7)**: compute D for ℍ[ℚ,3,−1], ℍ[ℚ,−1,−3] and the rest of the README's list. This needs the dyadic Hilbert symbol values from QuadraticFormInvariants 6C.
- **Quadratic subfields (0.6)**: prove that a quadratic field embeds in B exactly when no ramified place of B splits in it. This needs the Brauer restriction square named in the README.
