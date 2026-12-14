<!--tauceti-status:v1 {"roadmap":"OrdinaryAutomorphicFormsAndModularityLifting","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"specialise pairing, Hecke adjoints and trace to X(U); t to t+ isomorphism, ordinary perfection, central scaling; sections 1.2 and 1.6","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","remaining":"equality case of the numerical criterion (4.20); Cohen-Macaulay connectedness (4.3) and solvable descent (4.6a) not established","state":"partial"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"}],"readme_sha":"cd261a21018a5146cfa7f4405eb990cd1ae5e950d6f2505660fde0218786eb2d","roadmap":"OrdinaryAutomorphicFormsAndModularityLifting","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: OrdinaryAutomorphicFormsAndModularityLifting

This file documents the status of the OrdinaryAutomorphicFormsAndModularityLifting roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have started, and neither is finished. In Layer 1 the abstract §1.1 projector comparison is proved, and so is the general-action core of the pairing and trace theory, but none of it is yet specialised to the quaternionic class set X(U). In Layer 4 the inequality half of the de Smit–Rubin–Schoof numerical criterion is proved, but its equality case is not. The reports so far give no evidence on Layers 2, 3, 5 and 6, which cover Ihara lemmas, local deformation refinements, the conditional lifting theorems and Hida families over ℚ.

### Named results

- **The inequality of the numerical criterion**: for a surjection R ↠ T of 𝒪-algebras over a discrete valuation ring, with compatible augmentations and finitely generated augmentation ideal in T, the cotangent space of R is at least as long as the congruence module 𝒪/η_T ([`AlgHom.length_quotient_congruenceIdeal_le_length_cotangent_ker_of_surjective`](https://taucetiproject.org/docs/TauCeti/RingTheory/CongruenceModule/Cotangent.html#AlgHom.length_quotient_congruenceIdeal_le_length_cotangent_ker_of_surjective)).
- **Wiles' inequality**: for a single augmentation T → 𝒪 with finitely generated kernel I, ℓ(𝒪/η) ≤ ℓ(I/I²). A companion result places the zeroth Fitting ideal of I/I² inside the congruence ideal ([`AlgHom.length_quotient_congruenceIdeal_le_length_cotangent_ker`](https://taucetiproject.org/docs/TauCeti/RingTheory/CongruenceModule/Cotangent.html#AlgHom.length_quotient_congruenceIdeal_le_length_cotangent_ker)).
- **Skinner and Wiles' exponent gives the factorial projector**: for a finite, possibly noncommutative algebra over a complete Noetherian ring, t^{p^n(p^m−1)} converges to the idempotent lim t^{n!}, which lies in R[t]. This is the form that §1.1 states ([`Ideal.eventually_pow_pow_mul_pow_sub_one_sub_factorialIdempotent_mem_of_adjoin`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/FactorialPower.html#Ideal.eventually_pow_pow_mul_pow_sub_one_sub_factorialIdempotent_mem_of_adjoin)).
- **Perfection of the stabiliser-weighted pairing**: with finitely many orbits and stabiliser orders that are units, every linear functional on orbit functions is given by pairing against a unique function ([`TauCeti.existsUnique_stabilizerWeightedPairing_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.existsUnique_stabilizerWeightedPairing_eq)).
- **Hecke and trace adjunctions**: under the weighted pairing, [UgU] is adjoint to [Ug⁻¹U], and the level trace for V ≤ U is adjoint to restriction ([`TauCeti.stabilizerWeightedPairing_heckeOperator`](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.stabilizerWeightedPairing_heckeOperator), [`TauCeti.stabilizerWeightedPairing_levelTrace`](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.stabilizerWeightedPairing_levelTrace)).

### Notable definitions and infrastructure

- **The stabiliser-weighted pairing** Σ c(x)⁻¹ f(x)g(x) on functions on an orbit space. It carries the quaternionic pairing of §1.4 once X(U) is available ([`TauCeti.stabilizerWeightedPairing`](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.stabilizerWeightedPairing)).
- **Fitting ideals of the conormal module**: I/I² is the [base change of I to T/I](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Cotangent/ExtendScalars.html#Ideal.isBaseChange_toCotangent), so its [Fitting ideals are the images of those of I](https://taucetiproject.org/docs/TauCeti/RingTheory/FittingIdeal/Cotangent.html#Ideal.fittingIdeal_cotangent). Together with a [length bound over a DVR](https://taucetiproject.org/docs/TauCeti/RingTheory/FittingIdeal/Length.html#TauCeti.length_quotient_le_length_of_fittingIdeal_zero_le), this turns congruence-ideal containments into length inequalities.
- **Finite-quotient ring facts**: when S/J is finite, the [Jacobson radical equals the radical](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/FiniteQuotient.html#Ideal.jacobson_eq_radical_of_finite). This is what drives the factor-by-factor argument of §1.1.

### Roadmap coverage

**Layer 1 is partial.** §1.1 is done in abstract form, but its consequence for T₀(p) is not stated. The general-action core of §§1.4–1.5 is done: perfection, Hecke adjunction and trace adjunction. Still missing are the quaternionic specialisation, the adjoint isomorphism t ↦ t⁺, the ordinary perfect pairing, central scaling, the Hecke compatibility of the trace, §1.2, and the arithmetic refinements of §1.6.

**Layer 4 is partial.** §4.20 has its inequality. The characterisation of equality is missing: equality should hold exactly when R → T is an isomorphism of complete intersections. The stated hypotheses are a discrete valuation ring and a finitely generated kernel, not the README's full complete-DVR statement with lengths in ℕ∞. The reports give no evidence either way on the Cohen–Macaulay connectedness theorem (§4.3) or the solvable descent (§4.6a).

**Layers 2, 3, 5 and 6 are unassessed.**

## The frontier

- **Equality case of the numerical criterion**: prove that ℓ(H_R/H_R²) = ℓ(𝒪/η_T) holds exactly when R → T is an isomorphism of complete intersections, matching `numerical_completeIntersection_criterion` in Suggested.lean, including its infinite-length cotangent case. This builds directly on the inequality that has landed.
- **Skinner and Wiles' operator equals the ordinary projector**: apply the abstract §1.1 theorem to t = T₀(p) on a finite Hecke algebra over 𝒪. This needs only the supplied Hecke algebra.
- **The pairing on the quaternionic class set**: instantiate the weighted pairing, Hecke operator and level trace on X(U) = D^×\G^D(𝔸_f)/U, then derive t ↦ t⁺ and the perfect pairing eH⁰ × eH⁰⁺ → R. This needs the class set and Hecke algebra from PadicFamilies §§5.2–5.3.
- **Cohen–Macaulay connectedness (§4.3)**: show that the punctured spectrum of A/(f₁,…,f_r) is connected for r ≤ d − 2, then that components meet in dimension d − r − 1. Suggested.lean states both, and the reports do not establish their state.
- **Central scaling and trace–Hecke compatibility**: prove B_X(q*f, q*g) = #C·B_central(f, g) from §1.4, and show that tr(U_b, U_a) commutes with t, t⁺ and e as required in §1.5.
