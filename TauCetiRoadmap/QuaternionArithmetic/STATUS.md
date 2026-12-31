<!--tauceti-status:v1 {"roadmap":"QuaternionArithmetic","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"sufficiency in 0.6 (quadratic subfields), the topology and finite-adelic API of 0.8, the abstract ramification comparison in 0.2","state":"partial"},{"id":"Layer 1","remaining":"global criterion discrd O = disc B (1.7), e(B/F) and local discrd (1.6), [O^♯:O] and δ(I) (1.4-1.5), quaternion Eichler theory (1.8-1.11), star in 1.1/1.12","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"99a94926ac32a201c1be28ad35336d205f8c0844593d1f105bd353ebea795f4e","roadmap":"QuaternionArithmetic","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: QuaternionArithmetic

This file documents the status of the QuaternionArithmetic roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 has ramification, read through Hilbert symbols and through local invariants, together with the discriminant, the definite/indefinite split and the worked examples. It lacks the converse half of the quadratic-subfield theorem and the topological and finite-adelic API of 0.8. Layer 1 has the Hurwitz order, lattice arithmetic, discriminants and trace duality, and now both local cases of the maximality criterion. The global criterion, the local discriminant data and the quaternion Eichler theory are still missing. Nothing has landed for Layers 2 through 10.

### Named results

- **The local maximality criterion, split case**: over a principal ideal domain, an order of a quaternion algebra isomorphic to M₂(F) [is maximal exactly when its trace discriminant is R](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Maximal.html#TauCeti.QuaternionAlgebra.isMaximalOrder_iff_latticeDiscr_eq_one).
- **The unique maximal order of a local quaternion division algebra**: over a complete DVR it [is {x : nrd(x) ∈ R}](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/DivisionAlgebra.html#TauCeti.QuaternionAlgebra.isMaximalOrder_iff_forall_mem_iff), and every unit of the algebra normalizes it.
- **The trace discriminant of an order is the square of its reduced discriminant**: over a PID, [disc O = discrd(O)²](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/ReducedDiscriminant.html#TauCeti.QuaternionAlgebra.latticeDiscr_eq_latticeCubic_sq_of_isOrder), through the identity [disc(1, x, y, z) = −m(x, y, z)²](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/CubicForm.html#QuaternionAlgebra.discr_eq_neg_cubicForm_sq).
- **The unit group of the Hurwitz order is SL₂(𝔽₃)**: the order's 24 units are [identified with SL₂(𝔽₃) by reduction modulo 3](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Units.html#TauCeti.QuaternionAlgebra.nonempty_units_hurwitzOrder_mulEquiv_specialLinearGroup), and its conjugates are [all the maximal orders](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz/Ideal.html#TauCeti.QuaternionAlgebra.isMaximalOrder_iff_exists_eq_map_hurwitzOrder) of ℍ[ℚ,−1,−1].
- **Hilbert's product formula for quaternion algebras**: a quaternion algebra over a number field [ramifies at an even number of places](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Basic.html#TauCeti.QuaternionAlgebra.even_card_ramifiedFinitePlaces_add_card_ramifiedRealPlaces), counting finite and real places together.

### Notable definitions and infrastructure

- The [valuation ring of a division algebra](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/DivisionAlgebra.html#TauCeti.IntegralOrder.integralElements) over a henselian DVR is the set of integral elements, and it [has a uniformizer](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Uniformizer.html#TauCeti.IntegralOrder.exists_isUniformizer_integralElements). It is what the ramification index e(B/F) needs.
- The [trace dual](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/TraceDual.html#TauCeti.QuaternionAlgebra.traceDual) is an involution on full lattices over a Dedekind domain. A lattice with trace discriminant R [is self-dual](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Maximal.html#TauCeti.QuaternionAlgebra.traceDual_eq_of_latticeDiscr_eq_one), and this drives the split maximality criterion.
- [Invertible lattices](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Invertible.html#Submodule.IsInvertibleLattice) and the [reduced norm of a lattice](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/ReducedNorm.html#Submodule.latticeNrd) are the carrier that Layer 3's ideal classes will need.

### Roadmap coverage

**Layer 0** is partial. Items 0.1, 0.4, 0.5 and 0.7 are done. 0.3 is done now that ramification is [local invariant 1/2](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Invariant.html#TauCeti.QuaternionAlgebra.isRamifiedAt_iff_finiteInvAt_eq_half), at finite and at real places. 0.2 lacks only the comparison with the transfer roadmap's abstract ramification predicate, and no declaration realising it was found. In 0.6, the embedding-iff-splitting step and necessity are done, but sufficiency is not. In 0.8, the matrix-presentation facts are done (2, a and b are units, and the trace becomes the matrix trace), but the topology and finite-adelic API are not in the tree.

**Layer 1** is partial. 1.2 and 1.13 are done, except for the A₄ quotient. 1.3 is now done except for the determinant reduced discriminant δ(I), since disc M₂(R) = R landed, and the index laws are proved only over ℤ. 1.4 lacks disc O = [O^♯ : O]. 1.5 lacks δ(I) for general lattices. In 1.6 the split criterion and the division maximal order are done, but B^×/(F^×O^×) ≅ ℤ/e and discrd O = 𝔭 at local fields are not. 1.7, the global criterion, is not proved. For 1.8–1.11 only general Eichler-order tools exist, such as [their local form](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Eichler.html#TauCeti.IntegralOrder.isEichlerOrder_iff_exists_eq_map_innerAut_map_M2O0). 1.10 lacks discrd(ℤ + fO) = f³ discrd O. 1.1 and 1.12 lack the conjugation statements, compatibility and local principality.

**Layers 2–10** are untouched.

## The frontier

- **The global maximality criterion (1.7)**: both local cases are now in place. What remains is to pass from them to O maximal iff discrd O = disc B over 𝓞 F. This needs discrd O = 𝔭 for the division maximal order over a local field, together with a localisation of maximality for quaternion orders.
- **The local division algebra (1.6)**: the uniformizer exists. What remains is to prove B^×/(F^×O^×) cyclic of order e(B/F) ∈ {1, 2}, and that e = 2 when the residue field is finite.
- **Quadratic subfields (0.6)**: prove that K embeds when no ramified place of B splits in K. The route restricts local invariants to the completions of K.
- **The codifferent index and general lattices (1.4–1.5)**: prove disc O = [O^♯ : O], define δ(I) and the scalar ideal, and extend the index laws beyond ℤ.
- **Eichler orders and conjugation (1.8–1.9, 1.12)**: prove that being Eichler is local and passes to superorders, the ℤ/2 normalizer quotient, and the hereditary criterion. Then prove O_L(star I) = star O_R(I) and the invariance of invertibility under I ↦ star I.
