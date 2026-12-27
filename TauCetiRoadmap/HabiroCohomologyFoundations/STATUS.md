<!--tauceti-status:v1 {"roadmap":"HabiroCohomologyFoundations","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"associator and symmetry of the completed tensor (§0.1); finite cyclotomic descent beyond its index (§0.2); étale coefficient lifts (§0.3)","state":"partial"},{"id":"Layer 1","remaining":"§§1.3–1.4, 1.7, 1.11–1.21, 1.26–1.28; envelope forms of §§1.5–1.8 and 1.10; integral framings for §1.22","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"89f7e906f37a1edc7f9dc2bf446b913aca6080620de196fd4543d322dee74581","roadmap":"HabiroCohomologyFoundations","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: HabiroCohomologyFoundations

This file documents the status of the HabiroCohomologyFoundations roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §0.1 is done except for the associativity and symmetry coherences of the completed tensor ⊗̂_H. Layer 1 has its heart-level torus theory complete through §1.25, the framed comparison of §1.10 over ℚ-algebras, and the denominator estimates of §§1.5–1.8 in algebraic form, but none of the global q-de Rham complex. Layers 2–8 are untouched.

### Named results

- **The limit formulas for the Habiro completion** — L_H(M) is the derived limit of the derived quotients M/P_N with P_N = (X − 1)⋯(X^N − 1) ([`habiroCompletionIsoDerivedLimit`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete.html#TauCeti.habiroCompletionIsoDerivedLimit)). It is equally the derived limit of the completions along X^(m_n) − 1 over any cofinal divisibility chain, for instance the factorials ([`habiroCompletionIsoDerivedLimitCompletionTower`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete/Divisibility.html#TauCeti.habiroCompletionIsoDerivedLimitCompletionTower)).
- **Cyclotomic conservativity** — a Habiro-complete object on which every Φ_d(X) acts invertibly is zero, and the same test detects isomorphisms and vanishing one degree at a time ([`isZero_of_habiroComplete_of_isIso_cyclotomic_smul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete.html#TauCeti.isZero_of_habiroComplete_of_isIso_cyclotomic_smul)).
- **The completed tensor sees only completions** — L_S(M ⊗^L N) ≅ L_S(L_S M ⊗^L L_S N), naturally in both variables ([`completedDerivedTensorAtCompletionIso`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/TensorProduct.html#TauCeti.completedDerivedTensorAtCompletionIso)). Its completion along X^m − 1 is the completed tensor of the X^m − 1 completions.
- **Torus descent for modified q-connections** — modified q-connections on C = B[x_i^±1] are modules over the skew group ring C ⋊ ℤ^d ([`equivalenceModuleSkewMonoidAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/ModifiedQConnection/Category.html#TauCeti.LaurentRing.ModifiedQConnectionCat.equivalenceModuleSkewMonoidAlgebra)).
- **The rational framed comparison** — over a ℚ-algebra with coordinates dual to commuting derivations, ∇_i = u_i ∂_i with u_i an invertible logarithmic series. The Koszul twist lemma then identifies the Koszul complexes of the ∂_i and of the ∇_i ([`ofDerivationsKoszulIso`](https://taucetiproject.org/docs/TauCeti/RingTheory/QCalculus/Framing/Rational.html#TauCeti.QFraming.ofDerivationsKoszulIso)).

### Notable definitions and infrastructure

- **Derived completion at a multiplicative set** ([`derivedCompletionAt`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Localization.html#TauCeti.derivedCompletionAt)) is the general reflection onto the objects with RHom(S⁻¹A, M) = 0, and L_H is its cyclotomic case. It now has a recognition principle, a derived-limit description and a closed completed tensor product.
- **q-framings and flat q-connections** ([`QConnection`](https://taucetiproject.org/docs/TauCeti/RingTheory/QCalculus/Framing/Connection.html#TauCeti.QConnection)) are coordinates with commuting q-shifts on an algebra, together with modules carrying the twisted Leibniz rule. On derived (q − 1)-complete modules they are congruent families of shifts Γ = id + (q − 1)x∇, and this gives §1.24a for the completed torus ([`completedConnectionEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/Completed/QConnection.html#TauCeti.LaurentRing.completedConnectionEquiv)).
- **The prime-independent denominator** N_n = ∏_{ℓ ≤ n} ℓ^(2(1+ℓ+⋯+ℓ^(n−1))) ([`uniformDenominator`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDividedPower/Denominators.html#TauCeti.QCrys.uniformDenominator)) clears the denominators of iterated divided powers in every q-PD pair at once.

### Roadmap coverage

**Layer 0 is partial.** §0.1 lacks only the associator and symmetry of ⊗̂_H. §0.2 has only its combinatorial [prime-chain index](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/DescentIndex.html#TauCeti.CyclotomicIndex.vertices) of singletons and p-power chains, not the descent equivalence. §0.3 has not begun. Everything sits in the triangulated derived category, not the stable enhancement.

**Layer 1 is partial.** Done: §§1.2, 1.9, 1.23, 1.24 (now with duals, internal Homs and base change), 1.24a and 1.25. §1.10 holds over ℚ-algebras in formally étale coordinates, but not for PD and q-PD envelopes. §§1.5, 1.6 and 1.8 are proved as abstract estimates in q-PD pairs, but have not been applied to envelopes. §1.22 has flat q-connections on any q-framed algebra, while framings of S⟦h⟧ are constructed only rationally, and in general only their uniqueness is proved. Nothing has landed for §§1.3, 1.4, 1.7, 1.11–1.21 or 1.26–1.28.

**Layers 2 through 8 are untouched.** Layer 6 is posed as an open problem.

## The frontier

- **Coherences of ⊗̂_H (§0.1).** The units and the completion isomorphism exist; the associator and symmetry do not. Full symmetric monoidal coherence likely needs more than the triangulated derived category.
- **Denominators on envelopes (§§1.5–1.8, 1.4).** The q-PD pair estimates need to be specialised to the rationalised q-PD envelope of P ↠ S. The reverse expansion of §1.7 has to be proved. Then N_n has to be used for the equivalence of rationalised products in §1.8 and for §1.4.
- **Integral framings (§§1.10, 1.22).** Construct q-framings of S⟦h⟧ for étale-framed smooth A-algebras without inverting integers, and extend the rational framed comparison to PD and q-PD envelopes.
- **Finite cyclotomic descent (§0.2).** The index is in place, but the limit of complete categories over it is not. That step needs presentable stable symmetric monoidal categories from EnhancedDerivedSheaves.
- **Derived torus descent (§§1.26–1.28).** Construct the coherent lattice action on D(C) and its homotopy fixed points. This is blocked on the enhanced limits of EnhancedDerivedSheaves.
