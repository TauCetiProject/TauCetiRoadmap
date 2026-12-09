<!--tauceti-status:v1 {"roadmap":"OrdinaryAutomorphicFormsAndModularityLifting","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"specialise pairing, Hecke adjoints and trace to X(U); t to t+ isomorphism, ordinary perfection, central scaling; sections 1.2 and 1.6","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"}],"readme_sha":"4624a3898f6f510432f8ce70e8b3330a29bf8c5dd0829ae0477e03fb15dedcdc","roadmap":"OrdinaryAutomorphicFormsAndModularityLifting","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: OrdinaryAutomorphicFormsAndModularityLifting

This file documents the status of the OrdinaryAutomorphicFormsAndModularityLifting roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. The ring-theoretic content of §1.1 is proved, and the pairing, Hecke-adjoint and trace statements of §§1.4–1.5 are proved for a general group acting with finitely many orbits. Nothing is yet specialised to the quaternionic class set X(U). This is the roadmap's first report, and nothing in the reported work touches Layers 2–6, so their state, including the Cohen–Macaulay connectedness theorem, the numerical criterion and Washington's theorem, is not established here.

### Named results

- **Skinner and Wiles' exponent reaches the ordinary projector**: in an I-adically precomplete algebra with finite quotients, t^{p^n(p^m−1)} converges to the factorial idempotent lim t^{n!} ([`Ideal.eventually_pow_pow_mul_pow_sub_one_sub_factorialIdempotent_mem`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/FactorialPower.html#Ideal.eventually_pow_pow_mul_pow_sub_one_sub_factorialIdempotent_mem)).
- **The exponent comparison for finite algebras over a complete Noetherian ring**: for a finite, possibly noncommutative algebra, with m governed by the residue fields of R[t], the same limit holds and the idempotent lies in R[t]. This is the form §1.1 states ([`Ideal.eventually_pow_pow_mul_pow_sub_one_sub_factorialIdempotent_mem_of_adjoin`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/FactorialPower.html#Ideal.eventually_pow_pow_mul_pow_sub_one_sub_factorialIdempotent_mem_of_adjoin)).
- **Perfection of the stabiliser-weighted pairing**: with finitely many orbits and unit stabiliser orders, every linear functional on functions on the orbit space is pairing against a unique function ([`TauCeti.existsUnique_stabilizerWeightedPairing_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.existsUnique_stabilizerWeightedPairing_eq)).
- **Hecke adjunction**: ⟨[UgU]f, h⟩ = ⟨f, [Ug⁻¹U]h⟩ under finiteness and unit-stabiliser hypotheses ([`TauCeti.stabilizerWeightedPairing_heckeOperator`](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.stabilizerWeightedPairing_heckeOperator)).
- **Trace–restriction adjunction between levels**: for V ≤ U of finite index, ⟨f, tr h⟩_U = ⟨f|_V, h⟩_V, the weighted adjunction of §1.5 ([`TauCeti.stabilizerWeightedPairing_levelTrace`](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.stabilizerWeightedPairing_levelTrace)).

### Notable definitions and infrastructure

- **The stabiliser-weighted pairing** Σ c(x)⁻¹ f(x)g(x) on functions on an orbit space. It is the carrier for the quaternionic pairing of §1.4 once X(U) is available ([`TauCeti.stabilizerWeightedPairing`](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.stabilizerWeightedPairing)).
- **The double-coset Hecke operator and the level trace** on orbit functions. They are defined by coset sums, with the trace counting the multiplicities c_U(x)/c_V(y) rather than averaging ([`TauCeti.heckeOperator`](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.heckeOperator), [`TauCeti.levelTrace`](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.levelTrace)).
- **Finite-quotient ring facts**: when S/J is finite the [Jacobson radical equals the radical](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/FiniteQuotient.html#Ideal.jacobson_eq_radical_of_finite), so elements of every maximal ideal over I are topologically nilpotent. This is what makes the factor-by-factor argument of §1.1 work.

### Roadmap coverage

Layer 1 is partial. §1.1 is done in abstract form, but its consequence for T₀(p) is not stated. The general-action core of §§1.4–1.5 is done: perfection, Hecke adjunction and trace adjunction. The quaternionic specialisation, the adjoint isomorphism t ↦ t⁺, the ordinary perfect pairing, central scaling, Hecke compatibility of the trace, §1.2 and the arithmetic refinements of §1.6 are not. §1.3 only fixes a supplied identification. For Layers 2–6, covering nearly ordinary representations and Ihara lemmas, local deformation refinements, the commutative algebra, conditional lifting, and Hida families over ℚ, this report has no evidence either way.

## The frontier

- **The pairing on the quaternionic class set**: instantiate the weighted pairing, Hecke operator and level trace on X(U) = D^×\G^D(𝔸_f)/U, then derive t ↦ t⁺ and the perfect pairing eH⁰ × eH⁰⁺ → R. This needs the class set and Hecke algebra from PadicFamilies §§5.2–5.3.
- **Skinner and Wiles' operator equals the ordinary projector**: apply the abstract §1.1 theorem to t = T₀(p) on a finite Hecke algebra over 𝒪. This needs only the supplied Hecke algebra.
- **Central scaling and trace–Hecke compatibility**: the comparison B_X(q*f, q*g) = #C·B_central(f, g) of §1.4, and the commutation of tr(U_b, U_a) with t, t⁺ and e in §1.5.
- **The ordinary projector kills norm-factoring forms (§1.2)**: this depends on §1.6's arithmetic refinements, which have not begun.
- **The commutative-algebra headlines of Layer 4**: the Cohen–Macaulay connectedness theorem (§4.3) and the de Smit–Rubin–Schoof numerical criterion (§4.20) are stated in Suggested.lean and need no automorphic input. Their state is not established here.
