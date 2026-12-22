<!--tauceti-status:v1 {"roadmap":"CommutativityTheoremsForRings","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Kaplansky's theorem (1.4) and Faith's theorem (1.5)","state":"partial"},{"id":"Layer 2","remaining":"Kaplansky's theorem for zero Jacobson radical (2.1) and Herstein's central-powers theorem (2.2), both waiting on 1.4","state":"partial"},{"id":"Layer 3","remaining":"define the alternative laws and nucleus, then Artin's theorem (3.1) and Artin-Zorn (3.2)","state":"untouched"}],"readme_sha":"3940f7e68cc9596af2d8fc47debdbf2e5c928bc81dca05c6232c18d5ff616a10","roadmap":"CommutativityTheoremsForRings","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: CommutativityTheoremsForRings

This file documents the status of the CommutativityTheoremsForRings roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (division rings) is two-thirds done. The Cartan–Brauer–Hua theorem, Herstein's commutator theorem, Kaplansky's lemma and the infinite-conjugates theorem are proved, but Kaplansky's theorem and Faith's theorem are not. In Layer 2 (rings), Herstein's commutator theorem without identity is proved, and the two theorems built on Kaplansky's theorem are not. Layer 3 (alternative rings) has not begun.

### Named results

- **Herstein's commutator theorem without identity**: a ring, not necessarily unital, in which every commutator `c = xy − yx` satisfies `c^k = c` for some `k ≥ 2` depending on `x` and `y` is commutative. This is milestone 2.3, and it contains milestone 1.2. The unital form for [rings with identity](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/PeriodicCommutator.html#TauCeti.mul_comm_of_commutator_pow_eq_self) is also stated ([`TauCeti.mul_comm_of_commutator_powSucc_eq_self`](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/PeriodicCommutator.html#TauCeti.mul_comm_of_commutator_powSucc_eq_self)).
- **Jacobson's theorem**: a ring, with or without identity, in which every element satisfies `x^n = x` for some `n ≥ 2` is commutative. Boolean rings are a special case ([`TauCeti.mul_comm_of_powSucc_eq_self`](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/PeriodicCommutator.html#TauCeti.mul_comm_of_powSucc_eq_self)).
- **The Cartan–Brauer–Hua theorem**: a division subring that every inner automorphism carries into itself is the whole division ring or lies in the center. This is milestone 1.1 ([`Subfield.cartan_brauer_hua`](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/CartanBrauerHua.html#Subfield.cartan_brauer_hua)).
- **Herstein's infinite-conjugates theorem**: in a division ring, every noncentral element has infinitely many conjugates. This is milestone 1.6 ([`TauCeti.infinite_conjugates_of_notMem_center`](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/Conjugates.html#TauCeti.infinite_conjugates_of_notMem_center)).
- **Kaplansky's lemma**: a proper field extension in which every element has a positive power in the base field has prime characteristic, and is purely inseparable or algebraic over its prime field. This is milestone 1.3, and it is the field-theoretic input to Kaplansky's theorem ([`TauCeti.kaplansky_field_lemma`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RadicalExtension.html#TauCeti.kaplansky_field_lemma)).

### Notable definitions and infrastructure

- **Positive powers without identity**: this is the roadmap's `powSucc`, the product of `n + 1` copies of `x`. It is what lets the Layer 2 statements be made in a non-unital ring ([`TauCeti.powSucc`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Pow.html#TauCeti.powSucc)).
- **Prime images of simple modules**: if `x r y` acts by zero on a simple module for every `r`, then `x` or `y` acts by zero. This is the primeness step in the passage from division rings to rings, and it should also serve Kaplansky's theorem for zero Jacobson radical ([`TauCeti.smul_eq_zero_or_of_mul_mul_smul_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/SimpleModule/Basic.html#TauCeti.smul_eq_zero_or_of_mul_mul_smul_eq_zero)).
- **Central unit groups of finite index**: a division ring whose unit group has a center of finite index is commutative. This is the Wedderburn-and-cosets step behind the infinite-conjugates theorem ([`TauCeti.mem_center_of_finiteIndex`](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/CenterFiniteIndex.html#TauCeti.mem_center_of_finiteIndex)).

### Roadmap coverage

Layer 1 is partial. Milestones 1.1, 1.2, 1.3 and 1.6 are done. Kaplansky's theorem (1.4) and Faith's theorem (1.5) have nothing in the tree. Layer 2 is partial. Herstein's commutator theorem (2.3) is done, and with it the Jacobson example. Kaplansky's theorem for zero Jacobson radical (2.1) and Herstein's central-powers theorem (2.2) are untouched. Layer 3 is untouched: the tree has the alternative laws for Tau Ceti's split octonions, but it has no general alternative-laws predicate, nucleus, Artin's theorem (3.1) or Artin–Zorn theorem (3.2).

## The frontier

- **Kaplansky's theorem (1.4)**: both of its inputs, Herstein's theorem (1.2) and Kaplansky's lemma (1.3), are now proved. What remains is the README's assembly: apply Mathlib's Jacobson–Noether theorem to the extension `Z(D) ⊆ D`, apply the lemma to the field generated by a separable noncentral element, and reduce to periodic elements.
- **Faith's theorem (1.5)**: this waits only on 1.4. The remaining steps are the elementary commutation arguments the README gives for a proper subring.
- **Kaplansky's theorem for zero Jacobson radical (2.1)**: this waits on 1.4. Beyond that it needs the one-dimensionality argument via Jacobson density, which shows that each image of the ring in the endomorphisms of a simple module is a division ring.
- **Herstein's central-powers theorem (2.2)**: this waits on 2.1. It also needs Herstein's central ring of fractions and the Zorn argument on ideals avoiding powers of a commutator.
- **Artin's theorem and the Artin–Zorn theorem (3.1, 3.2)**: these are independent of the other layers. They start from defining the alternative laws and the nucleus for a non-associative ring, then follow Banakh's minimal-degree associator argument.
