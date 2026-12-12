# Progress log: CommutativityTheoremsForRings

An append-only record of what landed on the CommutativityTheoremsForRings roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"7d83e20abde74c53adac6a9987af5846b5e398c1","prs":[55421],"roadmap":"CommutativityTheoremsForRings","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
## CommutativityTheoremsForRings: 2026-12-08 to 2026-12-08 (`7d83e20` to `d5573ad`)

The roadmap's first result is [Herstein's commutator theorem](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/PeriodicCommutator.html#TauCeti.mul_comm_of_commutator_pow_eq_self): a domain in which every commutator `c = xy − yx` satisfies `c^n = c` for some `n ≥ 2` is commutative (TauCeti#55421). It is stated for domains, which covers the division rings of milestone 1.2. As a corollary, [Jacobson's theorem](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/PeriodicCommutator.html#TauCeti.mul_comm_of_pow_eq_self) also holds in that setting: if every element satisfies `x^n = x` for some `n ≥ 2`, the domain is commutative. Rings with zero divisors are not covered yet. Herstein's theorem for arbitrary rings without identity (2.3), which would give Jacobson's theorem in general, is still open.

The supporting lemmas follow the roadmap's route. They include an [eigenvector lemma](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/AdjointAction/FiniteFieldEigenvector.html#TauCeti.exists_ne_zero_mul_sub_mul_eq_mul) for the inner derivation `x ↦ ux − xu` over a finite field commuting with `u`, which replaces Herstein's conjugacy step. A [finite-subring lemma](https://taucetiproject.org/docs/TauCeti/RingTheory/Commutativity/FiniteSubring.html#Subring.commute_of_isOfFinOrder_of_forall_exists_mul_eq) plays the role of the closing appeal to Wedderburn's theorem. A third lemma shows that a ring without zero divisors [whose commutators are all central](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/Commutator.html#TauCeti.mul_comm_of_forall_commutator_commute) is commutative.
