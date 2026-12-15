<!--tauceti-status:v1 {"roadmap":"QWittVectors","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"F_nV_n = n, F_aV_b and projection formula (1.4); naturality, restriction, V_n, infinite and nonunital laws of 1.4a; étale base change 1.6; fracture 1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"d217fbeef5e3749abad84b4a7463e0303ae1741cf5ef8f39197a862cc9f68c8c","roadmap":"QWittVectors","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: QWittVectors

This file documents the status of the QWittVectors roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 1 is in place: the big Witt rings W_S(R) with Dwork's ghost-image criterion, their operators, the comparison with Mathlib's p-typical Witt vectors, and the finite power-series comparison. Layer 1 is still partial. The mixed F–V relations, the rest of the power-series section, étale base change and arithmetic fracture are missing. Layers 2 to 10, the arithmetic Λ-rings and everything built from q-Witt rings, have not begun.

### Named results

- **Dwork's lemma** — given lifts of the p-th power map modulo p for each prime in S (lifts that need not commute), a sequence indexed by S is a ghost sequence exactly when b_n ≡ φ_p(b_(n/p)) modulo p^(v_p(n)) ([`BigWitt.ghost_image`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Ghost.html#TauCeti.BigWitt.ghost_image)).
- **The big Witt power-series comparison** — Hesselholt's Proposition 1.14 for finite N: big Witt vectors indexed by {1, …, N}, under addition, are isomorphic to the constant-one units of R[t]/(t^(N+1)) via (a_d) ↦ ∏(1 − a_d t^d)⁻¹, and τ(r) goes to (1 − rt)⁻¹ ([`BigWitt.truncatedPowerSeriesEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/PowerSeries.html#TauCeti.BigWitt.truncatedPowerSeriesEquiv), [`truncatedPowerSeriesEquiv_teichmuller_inv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/PowerSeries.html#TauCeti.BigWitt.truncatedPowerSeriesEquiv_teichmuller_inv)).
- **The p-typical comparison** — big Witt vectors indexed by the powers of p are Mathlib's p-typical Witt vectors, and those indexed by Div(p^a) are the truncated ones of length a + 1. The comparison respects ghosts, F_p, V_p, Teichmüller representatives and truncation ([`BigWittVector.wittVectorEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/PTypical.html#TauCeti.BigWittVector.wittVectorEquiv), [`truncatedWittVectorEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/PTypical.html#TauCeti.BigWittVector.truncatedWittVectorEquiv)).
- **Ghost injectivity and bijectivity** — a big Witt vector is determined by its ghost components when no prime in S is a zero-divisor. When every index in S is a unit, every sequence is the ghost sequence of exactly one vector ([`ghostMap_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Basic.html#TauCeti.BigWittVector.ghostMap_injective), [`ghostMap_bijective_of_isUnit`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Basic.html#TauCeti.BigWittVector.ghostMap_bijective_of_isUnit)).
- **The inverse-limit description** — W_S(R) is the limit of its finite subtruncations, so ring maps into it are compatible families of maps into the finite stages ([`BigWittVector.liftEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Limit.html#TauCeti.BigWittVector.liftEquiv)).

### Notable definitions and infrastructure

- **Big Witt structure polynomials.** These are the integral polynomials with prescribed ghost images, obtained from Dwork's lemma over a torsion-free polynomial ring. Every ring operation and operator on W_S(R) is built from them, and identities are proved universally and then specialised ([`BigWitt.wittStructure`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/StructurePolynomial.html#TauCeti.BigWitt.wittStructure)).
- **Nonunital big Witt vectors.** These are the kernel of the map from the Witt ring of the integral unitization, and they agree with the usual ring when R has an identity. Restriction, F, V and τ all carry over, as the roadmap's convention on absolute rings requires ([`NonUnitalBigWittVector`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/NonUnital.html#TauCeti.NonUnitalBigWittVector)).
- **Logarithmic derivatives of power series.** A series is determined by its logarithmic derivative and constant term when positive integers divide uniquely. Together with the formula for the logarithmic derivative of an Euler product, this is the engine of the power-series comparison and of its remaining laws ([`PowerSeries.eq_of_X_mul_derivative_eq_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Derivative.html#PowerSeries.eq_of_X_mul_derivative_eq_mul)).

### Roadmap coverage

Layer 1 is partial. Sections 1.1 to 1.3 are done: truncation sets, the ghost-image criterion, and big Witt rings with restriction, functoriality, the inverse limit and the unitization model. Section 1.5, the p-typical comparison, is done. Section 1.4 is done except for F_n V_n = n, the gcd formula for F_a V_b and the projection formula x·V_n(y) = V_n(F_n(x)·y). Section 1.4a has the finite isomorphism γ_N and its Teichmüller law. Still to come are its naturality in R, its compatibility with reduction modulo t^(M+1), the V_n substitution law, the infinite comparison γ_∞ and the nonunital version. Sections 1.6 (étale base change) and 1.8 (arithmetic fracture) are untouched. Layers 2 to 10 are untouched.

## The frontier

- **The mixed F–V relations (1.4).** F_n V_n = n, F_a V_b = c·V_(b/c) F_(a/c) for c = gcd(a, b), and the projection formula remain. The ghost formulas for F and V are proved, so the universal-polynomial argument should give them. Layers 2.1 and 3.1 depend on them.
- **Completing the power-series comparison (1.4a).** What remains is naturality of γ_N in R, reduction to smaller N, the law γ_N(V_n x) = γ_L(x)(t^n), the infinite comparison with series of constant term 1, and the unitization-kernel version for rings without identity.
- **Arithmetic Λ-rings (2.1).** Layer 2 can open once 1.4 is complete. It defines rings with a big-Witt coaction and Adams operations ψ_n.
- **Étale base change (1.6).** Its Layer 1 prerequisite, the p-typical comparison, is now in place. What remains is that W_S is étale with the F_n tensor square for finite S, and that W_Div(ab) ≅ W_Div(a)∘W_Div(b) for coprime a, b. It needs the étale lifting inputs from SchemeAndStackFoundations §0.23a and §0.29.
- **Arithmetic fracture (1.8).** The derived pullback square for M over ℤ is untouched. It depends on EnhancedDerivedSheaves, DerivedModuleAlgebra and BordismFormalGroups.
