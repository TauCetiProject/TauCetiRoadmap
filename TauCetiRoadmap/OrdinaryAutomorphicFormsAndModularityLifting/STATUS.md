<!--tauceti-status:v1 {"roadmap":"OrdinaryAutomorphicFormsAndModularityLifting","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"instantiate on X(U); t to t+ isomorphism, ordinary perfect pairing, central scaling, trace commuting with e; T0(p) case of 1.1; sections 1.2 and 1.6","state":"partial"},{"id":"Layer 2","remaining":"nearly ordinary comparison, definite Ihara lemmas, Eisenstein inputs, Hilbert cusps and constant terms, ordinary cuspidality","state":"untouched"},{"id":"Layer 3","remaining":"component/dimension count of 3.37 (only the pointwise flag comparison exists); 3.36, Waldschmidt's unit-rank bound 3.38, 3.39","state":"partial"},{"id":"Layer 4","remaining":"equality case of the numerical criterion (4.20); Cohen-Macaulay connectedness (4.3); solvable descent (4.6a)","state":"partial"},{"id":"Layer 5","remaining":"Hypothesis H and Theorem B, Washington's theorem, abelian preparation, lifting conditional on component support","state":"untouched"},{"id":"Layer 6","remaining":"Galois representation of a Hida family over Q, newforms in Hida families, Hilbert Hida eigenfamilies","state":"untouched"}],"readme_sha":"31ac296686da71e202856d4e9269d76dad6f1e2bbe4cc53d019912998bf07b93","roadmap":"OrdinaryAutomorphicFormsAndModularityLifting","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: OrdinaryAutomorphicFormsAndModularityLifting

This file documents the status of the OrdinaryAutomorphicFormsAndModularityLifting roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 4 have started, and neither is finished. In Layer 1, the abstract §1.1 projector comparison is proved. So is the general-action form of the pairing and trace theory of §§1.4–1.5: perfection, Hecke and trace adjunctions, and now the Hecke compatibility of the trace. None of it is yet specialised to the quaternionic class set X(U). Layer 4 has the inequality half of the de Smit–Rubin–Schoof numerical criterion but not its equality case. Layer 3 has only the pointwise core of one comparison. Layers 2, 5 and 6 have not begun.

### Named results

- **The inequality of the numerical criterion**: take a surjection R ↠ T of 𝒪-algebras over a discrete valuation ring, with compatible augmentations and a finitely generated augmentation ideal in T. Then the cotangent space of R is at least as long as the congruence module 𝒪/η_T ([`AlgHom.length_quotient_congruenceIdeal_le_length_cotangent_ker_of_surjective`](https://taucetiproject.org/docs/TauCeti/RingTheory/CongruenceModule/Cotangent.html#AlgHom.length_quotient_congruenceIdeal_le_length_cotangent_ker_of_surjective)).
- **Wiles' inequality**: for a single augmentation T → 𝒪 with finitely generated kernel I, ℓ(𝒪/η) ≤ ℓ(I/I²) ([`AlgHom.length_quotient_congruenceIdeal_le_length_cotangent_ker`](https://taucetiproject.org/docs/TauCeti/RingTheory/CongruenceModule/Cotangent.html#AlgHom.length_quotient_congruenceIdeal_le_length_cotangent_ker)).
- **Skinner and Wiles' exponent gives the factorial projector**: let A be a finite, possibly noncommutative algebra over a complete Noetherian ring. Then t^{p^n(p^m−1)} converges to the idempotent lim t^{n!}, which lies in R[t] ([`Ideal.eventually_pow_pow_mul_pow_sub_one_sub_factorialIdempotent_mem_of_adjoin`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/FactorialPower.html#Ideal.eventually_pow_pow_mul_pow_sub_one_sub_factorialIdempotent_mem_of_adjoin)).
- **Hecke and trace adjunctions**: under the weighted pairing, [UgU] is adjoint to [Ug⁻¹U] ([`TauCeti.stabilizerWeightedPairing_heckeOperator`](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.stabilizerWeightedPairing_heckeOperator)), and the level trace for V ≤ U is adjoint to restriction ([`TauCeti.stabilizerWeightedPairing_levelTrace`](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.stabilizerWeightedPairing_levelTrace)).
- **Hecke operators commute with the level trace**: suppose the cosets of V in VgV match those of U in UgU. Then [UgU] commutes with pullback between the levels and with the trace ([`TauCeti.levelTrace_heckeOperator`](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.levelTrace_heckeOperator)).

### Notable definitions and infrastructure

- **The stabiliser-weighted pairing** Σ c(x)⁻¹ f(x)g(x) on functions on an orbit space. It is [perfect](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.existsUnique_stabilizerWeightedPairing_eq) when the stabiliser orders are units. It will carry the quaternionic pairing of §1.4 ([`TauCeti.stabilizerWeightedPairing`](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.stabilizerWeightedPairing)).
- **The level-trace calculus**. The trace is [transitive](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.levelTrace_levelTrace), the trace of a pullback is multiplication by the index, and pairing pullbacks multiplies the pairing by [U : V]. The transition maps of M_∞ and H_∞ need these identities.
- **Fitting ideals of the conormal module**: I/I² is the [base change of I to T/I](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Cotangent/ExtendScalars.html#Ideal.isBaseChange_toCotangent), so its [Fitting ideals are the images of those of I](https://taucetiproject.org/docs/TauCeti/RingTheory/FittingIdeal/Cotangent.html#Ideal.fittingIdeal_cotangent). This turns congruence-ideal containments into length bounds.

### Roadmap coverage

**Layer 1 is partial.** §1.1 is done in abstract form, but its consequence for T₀(p) is not stated. §§1.4–1.5 are done for a general group action: perfection, the Hecke adjunction, trace adjunction and transitivity, and Hecke compatibility of the trace. Still missing are X(U) itself, the adjoint isomorphism t ↦ t⁺, the ordinary perfect pairing, central scaling, commutation of the trace with t⁺ and e, and §§1.2 and 1.6.

**Layer 3 is partial, barely.** For pairwise distinct characters, the tree has the [equivalence over a field](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/DeterminantOrdinary.html#TauCeti.Deformation.isDetOrdinary_iff_hasOrderedTriangularization) between the determinant-ordinary equations and an ordered flag. That is the pointwise content of §3.37, without its component and dimension count. Searches found nothing for §3.36, for Waldschmidt's unit-rank bound (§3.38) or for §3.39.

**Layer 4 is partial.** §4.20 has its inequality over a discrete valuation ring, with a finitely generated kernel. The equality characterisation is missing, and so are the Cohen–Macaulay connectedness theorem (§4.3) and single-coefficient solvable descent (§4.6a).

**Layers 2, 5 and 6 are untouched.** Searches found no Ihara lemma, nearly ordinary comparison or Eisenstein input; no Hypothesis H, Theorem B or Washington's theorem; and no Hida family. The nearest material is the [cusp ideal](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/CuspIdeal.html#TauCeti.HilbertModular.cuspIdeal) of a Hilbert cusp representative, which §2.13 could build on.

## The frontier

- **Equality case of the numerical criterion**: prove that ℓ(H_R/H_R²) = ℓ(𝒪/η_T) exactly when R → T is an isomorphism of complete intersections, as Suggested.lean states, including infinite-length cotangent spaces.
- **Skinner and Wiles' operator equals the ordinary projector**: apply the abstract §1.1 theorem to t = T₀(p) on a finite Hecke algebra over 𝒪.
- **The pairing on the quaternionic class set**: instantiate the weighted pairing, Hecke operators and level trace on X(U) = D^×\G^D(𝔸_f)/U. Then derive t ↦ t⁺, the perfect pairing eH⁰ × eH⁰⁺ → R, and commutation of the trace with t⁺ and e. This needs PadicFamilies §§5.2–5.3.
- **Cohen–Macaulay connectedness (§4.3)**: show that the punctured spectrum of A/(f₁,…,f_r) is connected for r ≤ d − 2, and that components meet in dimension d − r − 1.
- **Central scaling (§1.4)**: prove B_X(q*f, q*g) = #C·B_central(f, g) from the stabiliser exact sequence, without dividing by #C.
