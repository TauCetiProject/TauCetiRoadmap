<!--tauceti-status:v1 {"roadmap":"HabiroCohomologyFoundations","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 in the stable enhancement; the §0.2 descent equivalence of categories; the étale coefficient lifts E_m(R/A) of §0.3","state":"partial"},{"id":"Layer 1","remaining":"§§1.3–1.4, 1.11–1.21, 1.26–1.28; envelope forms of §§1.8 and 1.10","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the A_inf base of §8.2 and every comparison square, §§8.1 and 8.3–8.19","state":"partial"}],"readme_sha":"fc76244810bcc216e4dc804762249e851a2fe42fce125f9ea032ae036a275c39","roadmap":"HabiroCohomologyFoundations","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: HabiroCohomologyFoundations

This file documents the status of the HabiroCohomologyFoundations roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §0.1 is done in the triangulated derived category: limit formulas, conservativity, and a closed symmetric monoidal category of Habiro-complete objects. Layer 1 has its torus and connection theory and the algebraic denominator estimates, but no global q-de Rham complex. Layer 8 has only its base prism, and Layers 2–7 are untouched.

### Named results

- **The symmetric monoidal Habiro completion.** Habiro-complete objects form a closed symmetric monoidal category under ⊗̂_H with unit L_H(R[X]), and L_H is a [symmetric monoidal functor](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete/Monoidal.html#TauCeti.habiroComplete.instBraidedReflector) into it ([`instSymmetricCategory`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete/Monoidal.html#TauCeti.habiroComplete.instSymmetricCategory)).
- **The limit formulas for the Habiro completion.** L_H(M) is the derived limit of the derived quotients M/P_N ([`habiroCompletionIsoDerivedLimit`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete.html#TauCeti.habiroCompletionIsoDerivedLimit)). It is also the limit of the completions along X^(m_n) − 1 over any cofinal divisibility chain ([`habiroCompletionIsoDerivedLimitCompletionTower`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete/Divisibility.html#TauCeti.habiroCompletionIsoDerivedLimitCompletionTower)).
- **Finite cyclotomic descent for p-complete objects.** For m = p^a·n with p ∤ n, the completion of a p-complete object along X^m − 1 is the sum of its completions along the Φ_(p^i·d), d ∣ n, at any level i ([`isIso_biproduct_lift_derivedCompletionAtMap_cyclotomic_prime_pow_mul_app`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete/FiniteDescent.html#TauCeti.isIso_biproduct_lift_derivedCompletionAtMap_cyclotomic_prime_pow_mul_app)). The [cyclotomic fracture square](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete/FiniteDescent.html#TauCeti.exists_distTriang_derivedCompletionAt_X_pow_sub_one) gives the integral gluing.
- **Bounded denominators for the q-PD envelope.** The universal complete q-PD envelope maps uniquely into power series whose coefficient of (q − 1)^(p−2+i) has denominator at most p^(e_i), e_i = 2(1 + p + ⋯ + p^(i−1)) ([`existsUnique_completeEnvelope_algHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDividedPower/EnvelopeDenominators.html#TauCeti.QCrys.existsUnique_completeEnvelope_algHom)).
- **Torus descent for modified q-connections.** On C = B[x_i^±1], modified q-connections are modules over the skew group ring C ⋊ ℤ^d ([`equivalenceModuleSkewMonoidAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/ModifiedQConnection/Category.html#TauCeti.LaurentRing.ModifiedQConnectionCat.equivalenceModuleSkewMonoidAlgebra)).

### Notable definitions and infrastructure

- **Derived completion at a multiplicative set** ([`derivedCompletionAt`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Localization.html#TauCeti.derivedCompletionAt)) is the general reflection, and L_H is its cyclotomic case. It now has a closed symmetric monoidal target, transitivity and fracture squares. This is what makes descent statements over divisor sets uniform.
- **The monoidal derived category** ([`DerivedCategory.instMonoidalCategory`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Monoidal/KFlat/LeftDerivedTensor/Monoidal.html#DerivedCategory.instMonoidalCategory)) is localized from K-flat complexes and is symmetric when the base is. Every completed tensor in the roadmap now passes through it.
- **q-framings and flat q-connections.** Étale coordinates give a [q-framing](https://taucetiproject.org/docs/TauCeti/RingTheory/QCalculus/Framing/Etale.html#TauCeti.QFraming.ofFormallyEtale) of R⟦q − 1⟧ without inverting integers. The [category of flat q-connections](https://taucetiproject.org/docs/TauCeti/RingTheory/QCalculus/Framing/Category.html#TauCeti.QConnectionCat) on such framings reduces modulo q − 1 to integrable connections.

### Roadmap coverage

**Layer 0 is partial.** §0.1 is done, but only in the triangulated derived category, not in the stable enhancement the README asks for. §0.2 has its object-level content: the [prime-chain index](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/DescentIndex.html#TauCeti.CyclotomicIndex.vertices), fracture squares, the product decompositions, and the agreement of adjacent Φ-completeness on p-complete objects. It lacks the equivalence of categories. §0.3 has generic uniqueness of completed étale lifts, but not the lifts E_m(R/A) of the q-Witt reductions.

**Layer 1 is partial.** §§1.2, 1.9, 1.22, 1.23, 1.24, 1.24a and 1.25 are done. §1.10 holds over ℚ-algebras in étale coordinates, but not for PD and q-PD envelopes. §§1.5–1.8 are proved as estimates in q-PD pairs. Only §1.7's direction has been applied to the q-PD envelope, and §1.8's product equivalence is not proved. Nothing has landed for §§1.3, 1.4, 1.11–1.21 or 1.26–1.28.

**Layer 8 is partial.** From §8.2 it has the δ-structure of the [q-de Rham prism](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDeRham.html#TauCeti.DeltaRing.qDeRham) and the decomposition [p]_q = p·u + (q − 1)^(p−1) ([`cyclotomic_prime_decomposition`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/PrimePow.html#Polynomial.cyclotomic_prime_decomposition)). It has no A_inf base and no comparison square. **Layers 2–7 are untouched**, and Layer 6 is posed as an open problem.

## The frontier

- **Envelope comparisons (§§1.8, 1.4).** The forward bound D → N_n⁻¹·qD/h^n on actual envelopes is still missing, and so is the rationalised product equivalence. §1.4 also needs the local derived q-de Rham complex of §1.3, which has not begun.
- **Framed comparison on envelopes (§§1.10–1.11).** Extend the rational comparison ∇_i = u_i∂_i to framed PD and q-PD envelopes, then show that it agrees with the coordinate-free route.
- **Finite cyclotomic descent as an equivalence (§0.2).** The object-level decompositions are in place. The limit of complete categories needs presentable stable symmetric monoidal categories from EnhancedDerivedSheaves.
- **Étale coefficient lifts (§0.3).** Construct E_m(R/A) over A[q]/f_m from the q-Witt reductions, their Frobenius transition maps, and the static limit E(R/A).
- **Derived torus descent (§§1.26–1.28).** The coherent lattice action on D(C) and its homotopy fixed points are blocked on the enhanced limits of EnhancedDerivedSheaves.
