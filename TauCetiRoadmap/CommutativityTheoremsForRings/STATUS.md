<!--tauceti-status:v1 {"roadmap":"CommutativityTheoremsForRings","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Faith's theorem (1.5), now unblocked by Kaplansky's theorem","state":"partial"},{"id":"Layer 2","remaining":"Kaplansky's theorem for zero Jacobson radical (2.1), then Herstein's central-powers theorem (2.2)","state":"partial"},{"id":"Layer 3","state":"done"}],"readme_sha":"3940f7e68cc9596af2d8fc47debdbf2e5c928bc81dca05c6232c18d5ff616a10","roadmap":"CommutativityTheoremsForRings","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: CommutativityTheoremsForRings

This file documents the status of the CommutativityTheoremsForRings roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 (alternative rings) is done: Artin's theorem and the Artin–Zorn theorem are proved. Layer 1 (division rings) is done except for Faith's theorem, now that Kaplansky's theorem has landed. Layer 2 (rings) has Herstein's commutator theorem without identity, but neither of the two theorems that build on Kaplansky's theorem.

### Named results

- **Kaplansky's theorem**: a division ring in which every element has a positive power in the center is commutative. This is milestone 1.4. It brings together Herstein's commutator theorem, Kaplansky's lemma and Mathlib's Jacobson–Noether theorem ([`TauCeti.mul_comm_of_pow_mem_center`](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/Kaplansky.html#TauCeti.mul_comm_of_pow_mem_center)).
- **The Artin–Zorn theorem**: a finite alternative ring in which multiplication by each nonzero element is bijective on both sides is associative and commutative. This is milestone 3.2, and Wedderburn's theorem is its associative case. A variant assumes only that there are no zero divisors ([`TauCeti.artin_zorn`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/Alternative/Artin.html#TauCeti.artin_zorn)).
- **Artin's theorem**: in an alternative ring, the nucleus together with any two elements generates an associative subring. This is milestone 3.1 ([`TauCeti.artin`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/Alternative/Artin.html#TauCeti.artin)).
- **Herstein's commutator theorem without identity**: a ring, not necessarily unital, in which every commutator `c` satisfies `c^k = c` for some `k ≥ 2` is commutative. This is milestone 2.3, and it contains Jacobson's theorem `x^n = x` ([`TauCeti.mul_comm_of_commutator_powSucc_eq_self`](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/PeriodicCommutator.html#TauCeti.mul_comm_of_commutator_powSucc_eq_self)).
- **The Cartan–Brauer–Hua theorem**: a division subring that every inner automorphism carries into itself is the whole division ring or lies in the center. This is milestone 1.1. It yields Herstein's theorem that noncentral elements have infinitely many conjugates, milestone 1.6 ([`Subfield.cartan_brauer_hua`](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/CartanBrauerHua.html#Subfield.cartan_brauer_hua)).

### Notable definitions and infrastructure

- **The alternative laws and the associative nucleus**: these are the Layer 3 definitions, `(x x) y = x (x y)` and `(y x) x = y (x x)`, and the set of elements that associate in every position. The associator calculus built on them carries Banakh's minimal-degree argument. The octonions satisfy these laws ([`TauCeti.AlternativeLaws`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/Alternative/Basic.html#TauCeti.AlternativeLaws), [`TauCeti.associativeNucleus`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/Alternative/Basic.html#TauCeti.associativeNucleus)).
- **Positive powers without identity**: this is the roadmap's `powSucc`, the product of `n + 1` copies of `x`. It is what lets the Layer 2 statements be made in a non-unital ring, and Herstein's central-powers theorem will need it too ([`TauCeti.powSucc`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Pow.html#TauCeti.powSucc)).
- **Prime images of simple modules**: if `x r y` acts by zero on a simple module for every `r`, then `x` or `y` acts by zero. This is the primeness step in passing from division rings to rings ([`TauCeti.smul_eq_zero_or_of_mul_mul_smul_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/SimpleModule/Basic.html#TauCeti.smul_eq_zero_or_of_mul_mul_smul_eq_zero)).

### Roadmap coverage

- **Layer 3 is done.** Artin's theorem (3.1) and the Artin–Zorn theorem (3.2) are proved. The step to "hence a field" is a separate [promotion of a finite associative ring without zero divisors to a field](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/Finite.html#TauCeti.fieldOfFiniteOfAssoc).
- **Layer 1 is partial.** Milestones 1.1, 1.2, 1.3, 1.4 and 1.6 are done. Faith's theorem (1.5) has nothing in the tree.
- **Layer 2 is partial.** Herstein's commutator theorem (2.3) is done. Kaplansky's theorem for zero Jacobson radical (2.1) and Herstein's central-powers theorem (2.2) have nothing in the tree.

## The frontier

- **Faith's theorem (1.5)**: its only prerequisite, Kaplansky's theorem, is now proved. What remains is the README's elementary argument: show that the proper subring is a division subring, run the commutation steps for elements inside and outside it, and apply 1.4 to the division subring generated by two elements.
- **Kaplansky's theorem for zero Jacobson radical (2.1)**: this is now unblocked by 1.4. It still needs the one-dimensionality argument via Jacobson density, which makes each image of the ring acting on a simple module `R/m` a division ring. After that comes the assembly through the maximal left ideals.
- **Herstein's central-powers theorem (2.2)**: this waits on 2.1. It also needs Herstein's central ring of fractions and the Zorn argument on ideals that avoid the powers of a commutator.
