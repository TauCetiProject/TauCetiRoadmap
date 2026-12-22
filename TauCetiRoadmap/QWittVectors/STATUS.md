<!--tauceti-status:v1 {"roadmap":"QWittVectors","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"naturality, restriction, V_n, infinite and nonunital laws of 1.4a; étale base change 1.6; arithmetic fracture 1.8; prime-to-p decomposition 1.10","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"f5ef88889fe20ce448e9175e0daa772751d3555092caa965d56c9cd5646e7d57","roadmap":"QWittVectors","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: QWittVectors

This file documents the status of the QWittVectors roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 1 is in place. That covers the big Witt rings W_S(R) with Dwork's ghost-image criterion, the full Frobenius–Verschiebung–Teichmüller calculus, the comparison with Mathlib's p-typical Witt vectors and the finite power-series comparison. Layer 1 is still partial. The rest of the power-series section, étale base change, arithmetic fracture and the new prime-to-p decomposition are missing. Layers 2 to 10, the arithmetic Λ-rings and everything built from q-Witt rings, have not begun.

### Named results

- **Dwork's lemma** — given lifts of the p-th power map modulo p for each prime in S (lifts that need not commute), a sequence indexed by S is a ghost sequence exactly when b_n ≡ φ_p(b_(n/p)) modulo p^(v_p(n)) ([`BigWitt.ghost_image`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Ghost.html#TauCeti.BigWitt.ghost_image)).
- **The Frobenius–Verschiebung interchange formula** — F_a V_b = c·V_(b/c) F_(a/c) for c = gcd(a, b), so in particular F_n V_n = n. Together with the projection formula V_n(F_n(x)·y) = x·V_n(y), it holds for rings with or without identity ([`BigWittVector.frobenius_verschiebung_gcd`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Identities.html#TauCeti.BigWittVector.frobenius_verschiebung_gcd), [`verschiebung_frobenius_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Identities.html#TauCeti.BigWittVector.verschiebung_frobenius_mul)).
- **The big Witt power-series comparison** — Hesselholt's Proposition 1.14 for finite N: big Witt vectors indexed by {1, …, N}, under addition, are isomorphic to the constant-one units of R[t]/(t^(N+1)) via (a_d) ↦ ∏(1 − a_d t^d)⁻¹, and τ(r) goes to (1 − rt)⁻¹ ([`BigWitt.truncatedPowerSeriesEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/PowerSeries.html#TauCeti.BigWitt.truncatedPowerSeriesEquiv)).
- **The p-typical comparison** — big Witt vectors indexed by the powers of p are Mathlib's p-typical Witt vectors, and those indexed by Div(p^a) are the truncated ones of length a + 1. The comparison respects ghosts, F_p, V_p, Teichmüller representatives and truncation ([`BigWittVector.wittVectorEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/PTypical.html#TauCeti.BigWittVector.wittVectorEquiv), [`truncatedWittVectorEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/PTypical.html#TauCeti.BigWittVector.truncatedWittVectorEquiv)).
- **Ghost injectivity and the inverse limit** — a big Witt vector is determined by its ghost components when no prime in S is a zero-divisor. W_S(R) is also the limit of its finite subtruncations ([`ghostMap_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Basic.html#TauCeti.BigWittVector.ghostMap_injective), [`BigWittVector.liftEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Limit.html#TauCeti.BigWittVector.liftEquiv)).

### Notable definitions and infrastructure

- **Big Witt structure polynomials.** These are the integral polynomials with prescribed ghost images, obtained from Dwork's lemma over a torsion-free polynomial ring. Every ring operation and operator on W_S(R) is built from them, and identities are proved universally and then specialised ([`BigWitt.wittStructure`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/StructurePolynomial.html#TauCeti.BigWitt.wittStructure)).
- **Nonunital big Witt vectors.** This model is the kernel of the map from the Witt ring of the integral unitization, and it agrees with the usual ring when R has an identity. Restriction, F, V, τ and now the mixed F–V relations all carry over, as the roadmap's convention on absolute rings requires ([`NonUnitalBigWittVector`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/NonUnital.html#TauCeti.NonUnitalBigWittVector)).
- **Logarithmic derivatives of power series.** A series is determined by its logarithmic derivative and constant term when positive integers divide uniquely. This drives the power-series comparison and should drive its remaining laws ([`PowerSeries.eq_of_X_mul_derivative_eq_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Derivative.html#PowerSeries.eq_of_X_mul_derivative_eq_mul)).

### Roadmap coverage

Layer 1 is partial. Sections 1.1 to 1.5 are done except within 1.4a. That covers truncation sets, the ghost-image criterion, big Witt rings with restriction, the inverse limit and the unitization model, all of 1.4, and the p-typical comparison. Section 1.4a has the finite isomorphism γ_N and its Teichmüller law. Its naturality in R, its compatibility with reduction modulo t^(M+1), the V_n substitution law, the infinite comparison γ_∞ and the nonunital version have not landed. Sections 1.6 (étale base change), 1.8 (arithmetic fracture) and the newly added 1.10 (prime-to-p decomposition) are untouched. Layers 2 to 10 are untouched.

## The frontier

- **Prime-to-p decomposition (1.10).** For R in which the prime-to-p elements of S are units, the map W_S(R) → ∏ W_(P_S(d))(R) built from F_d and restriction should be an isomorphism. Its inputs from 1.3 to 1.5, including the gcd formula, are now all in place, and the README sketches the induction on #S.
- **Completing the power-series comparison (1.4a).** What remains is naturality of γ_N in R, reduction to smaller N, the law γ_N(V_n x) = γ_L(x)(t^n), the infinite comparison with series of constant term 1, and the unitization-kernel version for rings without identity.
- **Arithmetic Λ-rings (2.1).** These are rings with a big-Witt coaction and Adams operations ψ_n. The Layer 1 operator identities they rely on are now proved, so Layer 2 can open.
- **Étale base change (1.6).** What remains is that W_S is étale with the F_n tensor square for finite S, and that W_Div(ab) ≅ W_Div(a)∘W_Div(b) for coprime a, b. It needs the étale lifting inputs from SchemeAndStackFoundations §0.23a and §0.29.
- **Arithmetic fracture (1.8).** The derived pullback square for M over ℤ is untouched. It depends on EnhancedDerivedSheaves, DerivedModuleAlgebra and BordismFormalGroups.
