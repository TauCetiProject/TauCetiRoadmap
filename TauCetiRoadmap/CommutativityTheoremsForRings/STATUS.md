<!--tauceti-status:v1 {"roadmap":"CommutativityTheoremsForRings","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Cartan-Brauer-Hua (1.1), Kaplansky's lemma and theorem (1.3, 1.4), Faith's theorem (1.5), infinite conjugates (1.6)","state":"partial"},{"id":"Layer 2","remaining":"2.3 is unblocked by 1.2; 2.1 and 2.2 wait on Kaplansky's theorem (1.4)","state":"untouched"},{"id":"Layer 3","remaining":"define the alternative laws and nucleus, then Artin's theorem (3.1) and Artin-Zorn (3.2)","state":"untouched"}],"readme_sha":"3940f7e68cc9596af2d8fc47debdbf2e5c928bc81dca05c6232c18d5ff616a10","roadmap":"CommutativityTheoremsForRings","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: CommutativityTheoremsForRings

This file documents the status of the CommutativityTheoremsForRings roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (division rings) has one milestone done: Herstein's commutator theorem, proved for domains and therefore for division rings. The other five division-ring theorems have not landed, and nothing has landed yet for Layer 2 (rings without assumed identity) or Layer 3 (alternative rings).

### Named results

- **Herstein's commutator theorem for domains**: a domain, for example a division ring, in which every commutator `c = xy − yx` satisfies `c^n = c` for some `n ≥ 2` depending on `x` and `y` is commutative. This is milestone 1.2, in a slightly more general form than the roadmap asks for ([`TauCeti.mul_comm_of_commutator_pow_eq_self`](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/PeriodicCommutator.html#TauCeti.mul_comm_of_commutator_pow_eq_self)).
- **Jacobson's theorem for domains**: if every element of a domain satisfies `x^n = x` for some `n ≥ 2`, the domain is commutative. This is the roadmap's Layer 1 example. The general form for rings with zero divisors, such as Boolean rings, is a Layer 2 example and still waits on 2.3 ([`TauCeti.mul_comm_of_pow_eq_self`](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/PeriodicCommutator.html#TauCeti.mul_comm_of_pow_eq_self)).

### Notable definitions and infrastructure

- **An eigenvector for an inner derivation**: if `u` commutes with the image of a finite field `K`, then `x ↦ ux − xu` has a nonzero eigenvector with an eigenvalue in `K`. This lemma replaces Herstein's conjugacy argument ([`TauCeti.exists_ne_zero_mul_sub_mul_eq_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/AdjointAction/FiniteFieldEigenvector.html#TauCeti.exists_ne_zero_mul_sub_mul_eq_mul)).
- **Finite subrings twisted by an element of finite order**: an element of finite order that conjugates a finite subring of a domain into itself commutes with that subring. This is the Wedderburn step at the end of the route to 1.2 ([`Subring.commute_of_isOfFinOrder_of_forall_exists_mul_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/FiniteSubring.html#Subring.commute_of_isOfFinOrder_of_forall_exists_mul_eq)).

### Roadmap coverage

Layer 1 is partial. Milestone 1.2 is done, for domains. The Cartan–Brauer–Hua theorem (1.1), Kaplansky's lemma (1.3), Kaplansky's theorem (1.4), Faith's theorem (1.5) and the infinite-conjugates theorem (1.6) are untouched. Layers 2 and 3 are untouched: Kaplansky's theorem for zero Jacobson radical (2.1), Herstein's central-powers (2.2) and periodic-commutator (2.3) theorems for rings without identity, Artin's theorem (3.1) and the Artin–Zorn theorem (3.2).

## The frontier

- **The Cartan–Brauer–Hua theorem (1.1)**: the README's route is short and uses only the definitions. Once it is in, the infinite-conjugates theorem (1.6) follows from it together with Mathlib's Wedderburn theorem and index lemmas.
- **Herstein's commutator theorem for rings (2.3)**: the division-ring input, 1.2, is now available. What remains is to reduce to rings with identity through the unitization, show that prime images have no nilpotents and only central idempotents, prove that the image of `R` acting on each `R/m` is a division ring, and then kill commutators in the Jacobson radical. This would also give Jacobson's theorem for all rings.
- **Kaplansky's lemma and theorem (1.3, 1.4)**: the lemma is self-contained field theory over Mathlib, with the number-field roots-of-unity step as the hardest part. The theorem then combines it with the Jacobson–Noether theorem and 1.2. Faith's theorem (1.5), Kaplansky's theorem for zero Jacobson radical (2.1) and Herstein's central-powers theorem (2.2) all wait on 1.4.
- **Artin's theorem and the Artin–Zorn theorem (3.1, 3.2)**: these are independent of the other layers. They need the alternative laws and the nucleus to be defined, followed by Banakh's minimal-degree associator argument. The Artin–Zorn theorem then follows from 3.1 and finite-field arguments.
