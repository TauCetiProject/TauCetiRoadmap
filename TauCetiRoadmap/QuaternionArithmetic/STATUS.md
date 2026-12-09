<!--tauceti-status:v1 {"roadmap":"QuaternionArithmetic","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"definite/indefinite (0.5), quadratic subfields (0.6), most worked symbol algebras (0.7), local-invariant reading of ramification","state":"partial"},{"id":"Layer 1","remaining":"discriminants, codifferent and maximality criterion (1.3-1.7), Eichler orders and level (1.8-1.11), lattice products (1.12), Hurwitz units and ideals","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"a5d76981e08103edf0f638bdf12351550cd4b866230186111021d4e2ae5e8a4b","roadmap":"QuaternionArithmetic","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: QuaternionArithmetic

This file documents the status of the QuaternionArithmetic roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is mostly built. Ramification, its parity and the discriminant are proved, and the reduced trace pairing is in place, but definiteness, quadratic subfields and most worked examples are not. Layer 1 has the unit groups of orders and the Hurwitz order, but it has no discriminants of orders, no maximality criterion and no Eichler orders. Nothing has landed for Layers 2 through 10.

### Named results

- **Maximality of the Hurwitz order** — the Hurwitz order of ℍ[ℚ,−1,−1] is [a maximal order](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz.html#TauCeti.QuaternionAlgebra.isMaximalOrder_hurwitzOrder) and [the only order properly containing the Lipschitz order](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz.html#TauCeti.QuaternionAlgebra.eq_hurwitzOrder_of_standardOrder_lt), which has index 2 in it. Maximality is proved by the trace argument, not by a discriminant criterion.
- **The Hurwitz order is right norm-Euclidean** — for α, β in the order with β ≠ 0, there are μ and ρ in the order with [α = βμ + ρ and nrd ρ < nrd β](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Hurwitz.html#TauCeti.QuaternionAlgebra.exists_mem_hurwitzOrder_eq_mul_add_normForm_lt). This rests on every quaternion lying within reduced norm 1/2 of the order.
- **The ramification set has even cardinality** — a quaternion algebra over a number field [ramifies at an even number of finite and real places](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Basic.html#TauCeti.QuaternionAlgebra.even_card_ramifiedFinitePlaces_add_card_ramifiedRealPlaces), which is Hilbert's product formula.
- **The discriminant detects ramification** — a prime divides the discriminant [exactly when the algebra ramifies there](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Discriminant.html#TauCeti.QuaternionAlgebra.asIdeal_dvd_discIdeal_iff). The discriminant is [squarefree](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Discriminant.html#TauCeti.QuaternionAlgebra.squarefree_discIdeal) and invariant under isomorphism.
- **Units of an order are detected by the reduced norm** — an element of an order is a unit [exactly when its reduced norm is a unit](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Units.html#TauCeti.IntegralOrder.IsOrder.isUnit_iff_reducedNorm_isUnit). Over ℤ, the norm-one group has index [2 exactly when a unit of norm −1 exists](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Units.html#TauCeti.IntegralOrder.IsOrder.relIndex_normOne_units_eq_two_iff), and otherwise index 1.

### Notable definitions and infrastructure

- [Ramification at a finite place](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Basic.html#TauCeti.QuaternionAlgebra.IsRamifiedAt) and at a real place are defined by local Hilbert symbols on the symbol carrier. Each is shown equivalent to the completion being a division algebra, and invariant under swapping or rescaling the parameters by squares.
- [The discriminant ideal](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Discriminant.html#TauCeti.QuaternionAlgebra.discIdeal) over a number field and [the integer discriminant D](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Ramification/Discriminant.html#TauCeti.QuaternionAlgebra.discNat) over ℚ are the targets the maximality criterion of 1.7 and the level of 1.9 will compare against.
- [The reduced trace pairing](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/ReducedTrace.html#QuaternionAlgebra.reducedTraceForm) has its Gram matrix, dual basis and nondegeneracy computed, and it is transported along algebra isomorphisms. Combined with the integrality criterion through trace and norm, this is the input for trace duals, codifferents and discriminants of orders.

### Roadmap coverage

Layer 0 is partial. Item 0.1 is done, and so is 0.4, with Hamilton's D = 2 and the split D = 1 as its examples. Items 0.2 and 0.3 are done except for the comparison with the abstract-algebra ramification predicate and the local-invariant reading (inv = 1/2). Items 0.5 (definite and indefinite), 0.6 (quadratic subfields) and most worked symbol algebras of 0.7 have not been started.

Layer 1 is partial. Item 1.2 (unit groups) is done. Item 1.1 has the standard order R⟨i, j⟩, the integrality of its trace and norm, the converse criterion and stability under conjugation, but not the comparisons between left and right orders. Item 1.13 has order, index and maximality, plus the Euclidean property, but not the 24 units, principal right ideals or the conjugacy of maximal orders. Items 1.3–1.12 have not been started.

Layers 2–10 are untouched.

## The frontier

- **Hurwitz units and ideals (1.13)** — prove that the unit group has order 24 and is isomorphic to SL₂(𝔽₃). From the Euclidean property already proved, derive that every right ideal is principal and that every maximal order is conjugate to the Hurwitz order. The ideal statements need the lattice products and invertibility of 1.12.
- **Definite and indefinite (0.5)** — over ℚ, "definite" should mean a < 0 and b < 0 and match the parity of the number of prime factors of D. Over a number field, total definiteness should imply a division algebra.
- **Worked symbol algebras (0.7)** — compute D for ℍ[ℚ,−1,−3], ℍ[ℚ,3,−1], ℍ[ℚ,−1,−13] and the rest of the README's list. This needs the dyadic Hilbert symbol values from QuadraticFormInvariants 6C.
- **Discriminants of orders and the maximality criterion (1.3–1.7)** — define the trace and reduced discriminants and the codifferent, then prove that O is maximal exactly when discrd O equals the discriminant ideal.
- **Quadratic subfields (0.6)** — prove that a quadratic field K embeds in B exactly when no ramified place of B splits in K. This needs the Brauer restriction square and splitting by a quadratic extension, both named in the README.
