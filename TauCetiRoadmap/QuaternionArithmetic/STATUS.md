<!--tauceti-status:v1 {"roadmap":"QuaternionArithmetic","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"quadratic subfields (0.6), the topological and finite-adelic API of 0.8, local-invariant reading of ramification","state":"partial"},{"id":"Layer 1","remaining":"maximality criterion and local discriminants (1.6-1.7), codifferent index and general delta(I) (1.4-1.5), Eichler theory and level (1.8-1.11), star and compatibility in 1.12","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"99a94926ac32a201c1be28ad35336d205f8c0844593d1f105bd353ebea795f4e","roadmap":"QuaternionArithmetic","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: QuaternionArithmetic

This file documents the status of the QuaternionArithmetic roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 has ramification, the discriminant, the definite/indefinite split and all of the README's worked examples. It lacks quadratic subfields and the topological and finite-adelic API of 0.8. Layer 1 has the Hurwitz order, unit groups, lattice arithmetic with reduced norms, and now trace and reduced discriminants and trace duality. The maximality criterion, the local discriminant theory and most of the Eichler-order theory are still missing. Nothing has landed for Layers 2 through 10.

### Named results

- **The unit group of the Hurwitz order is SL₂(𝔽₃)**: the order has [24 units](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Units.html#TauCeti.QuaternionAlgebra.card_units_hurwitzOrder), and reduction modulo 3 [identifies them with SL₂(𝔽₃)](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Units.html#TauCeti.QuaternionAlgebra.nonempty_units_hurwitzOrder_mulEquiv_specialLinearGroup).
- **Maximal orders of Hamilton's quaternions are conjugate**: a ℤ-order of ℍ[ℚ,−1,−1] is maximal [exactly when it is a conjugate of the Hurwitz order](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Ideal.html#TauCeti.QuaternionAlgebra.isMaximalOrder_iff_exists_eq_map_hurwitzOrder).
- **The trace discriminant of an order is the square of its reduced discriminant**: over a PID, [disc O = discrd(O)²](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/ReducedDiscriminant.html#TauCeti.QuaternionAlgebra.latticeDiscr_eq_latticeCubic_sq_of_isOrder). Here discrd is the cubic ideal, and the proof goes through the identity [disc(1, x, y, z) = −m(x, y, z)²](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/CubicForm.html#QuaternionAlgebra.discr_eq_neg_cubicForm_sq). The [Hurwitz order has reduced discriminant 2](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Basic.html#TauCeti.QuaternionAlgebra.latticeCubic_hurwitzOrder).
- **Hilbert's product formula for quaternion algebras**: a quaternion algebra over a number field [ramifies at an even number of places](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Basic.html#TauCeti.QuaternionAlgebra.even_card_ramifiedFinitePlaces_add_card_ramifiedRealPlaces), finite and real together.
- **The discriminant detects ramification**: a prime divides the discriminant [exactly when the algebra ramifies there](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Discriminant.html#TauCeti.QuaternionAlgebra.asIdeal_dvd_discIdeal_iff). Over ℚ, ramification at 2 is [decided by Serre's dyadic formula](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Prime.html#TauCeti.QuaternionAlgebra.isRamifiedAtPrime_two_iff), so D can be computed explicitly.

### Notable definitions and infrastructure

- [Ramification at a finite place](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Basic.html#TauCeti.QuaternionAlgebra.IsRamifiedAt), and at a real place, is defined by local Hilbert symbols. It is shown to mean that the completion is a division algebra.
- The [trace dual](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/TraceDual.html#TauCeti.QuaternionAlgebra.traceDual) is [an involution on full lattices](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/TraceDual.html#TauCeti.QuaternionAlgebra.traceDual_traceDual) over a Dedekind domain. It gives the codifferent that the maximality criterion and Layer 2 need.
- [Invertible lattices](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Invertible.html#Submodule.IsInvertibleLattice), principal lattices and the [reduced norm of a lattice](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/ReducedNorm.html#Submodule.latticeNrd) are the carrier that the ideal classes of Layer 3 and the Brandt matrices of Layer 7 will need.

### Roadmap coverage

**Layer 0** is partial:

- Done: items 0.1, 0.4, 0.5 and 0.7. ℍ[ℚ,1,7] is covered by the general ℍ[ℚ,1,b].
- Done except for some comparisons: 0.2 and 0.3 still lack the earlier-noted comparison with the abstract ramification predicate and the local-invariant reading inv = 1/2.
- Not started: 0.6, the quadratic subfields.
- Partial: 0.8 has its supplied base, but its topology and finite-adelic API are not in the tree.

**Layer 1** is partial:

- Done: 1.2 and 1.13, except for the A₄ quotient of the Hurwitz units.
- Done except one comparison: 1.1 lacks O_L(star I) = star O_R(I).
- 1.3 is done for the trace discriminant and the cubic ideal. The determinant reduced discriminant δ(I) and disc M₂(R) = R are missing, and the index law is proved only over ℤ.
- 1.4 is done except for disc O = [O^♯ : O].
- 1.5 is done for orders. The general-lattice δ(I) and the scalar ideal are missing.
- 1.10 has its basis beginning with 1 and the index law, but not discrd(ℤ + fO) = f³ discrd O.
- 1.12 now has nrd(I). Compatibility, local principality and invariance under I ↦ star I are missing.
- Only general tools exist for 1.6–1.9 and 1.11: maximal orders of M_n(F) over a PID, and [Eichler orders](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Eichler.html#TauCeti.IntegralOrder.IsEichlerOrder) with their local form. Their quaternion statements are unproved.

**Layers 2–10** are untouched.

## The frontier

- **The maximality criterion (1.6–1.7)**: the reduced discriminant now exists. Still to prove: over a DVR an order of M₂(F) is maximal exactly when its trace discriminant is R, then O is maximal iff discrd O = disc B, and the Hurwitz and O₆ checks through it.
- **The codifferent index and general lattices (1.4–1.5)**: prove disc O = [O^♯ : O]. Define the determinant reduced discriminant δ(I) and the scalar ideal, with δ(I) = (I ∩ F)cubic(I). Extend the index laws beyond ℤ.
- **Completing 1.12**: prove invariance of invertibility under I ↦ star I, with 1.1's O_L(star I) = star O_R(I). Define compatibility and local principality.
- **Eichler orders (1.8–1.9)**: still to prove that being Eichler is local, that superorders of Eichler orders are Eichler, that the normalizer quotient is ℤ/2, and the hereditary criterion. The level discrd O / D waits on 1.7.
- **Quadratic subfields (0.6)**: prove that a quadratic field embeds in B exactly when no ramified place of B splits in it. This needs the Brauer restriction square named in the README.
