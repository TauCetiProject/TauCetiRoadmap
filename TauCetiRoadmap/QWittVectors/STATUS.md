<!--tauceti-status:v1 {"roadmap":"QWittVectors","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"V_n substitution and nonunital laws of 1.4a; étale base change 1.6; arithmetic fracture 1.8; the prime-to-p decomposition map Φ_S of 1.10","state":"partial"},{"id":"Layer 2","remaining":"equivalence with special λ-rings 2.1a; prime sets 2.2; perfectly covered Λ-rings 2.4; relative perfection 2.5","state":"partial"},{"id":"Layer 3","remaining":"cyclotomic ideal identity 3.2a, absolute ghosts 3.3, Verschiebung resolution, torsion, completion and Witt injectivity/exactness 3.4–3.7","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the linearization equivalence of 6.1, the cyclotomic completed Frobenius 6.2 and the completed ghost Frobenius 6.3","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"f5ef88889fe20ce448e9175e0daa772751d3555092caa965d56c9cd5646e7d57","roadmap":"QWittVectors","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: QWittVectors

This file documents the status of the QWittVectors roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 1 is done: big Witt rings, Dwork's criterion, the Frobenius–Verschiebung calculus, the p-typical comparison and the power-series comparison, now including its infinite form. Partial work is in place on Layer 2 (arithmetic Λ-rings and their perfection), Layer 3 (the absolute q-Witt rings and their initiality) and Layer 6 (the completed étale Frobenius). The relative theory, the differential graded q-Witt algebras, the framed calculus and the smooth torsion results (Layers 4, 5 and 7 to 10) have not begun.

### Named results

- **Dwork's lemma.** Fix lifts φ_p of the p-th power map modulo p for the primes in S; the lifts need not commute. Then a sequence indexed by S is a ghost sequence exactly when b_n ≡ φ_p(b_(n/p)) modulo p^(v_p(n)) ([`BigWitt.ghost_image`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Ghost.html#TauCeti.BigWitt.ghost_image)).
- **Initiality of q-Witt vectors.** The rings qW_m(R), presented as quotients of W_Div(m)(R)[q], form a q-FV-system with exactly one morphism to every q-FV-system over R ([`QWittVector.instUniqueSystemHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/QWitt/Initial.html#TauCeti.QWittVector.instUniqueSystemHom)).
- **The big Witt power-series comparison.** This is Hesselholt's Proposition 1.14, finite and infinite. The additive group of big Witt vectors is isomorphic to the constant-one units of R[[t]] via (x_d) ↦ ∏(1 − x_d t^d)⁻¹, naturally in R and compatibly with truncation ([`BigWitt.powerSeriesEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/PowerSeries.html#TauCeti.BigWitt.powerSeriesEquiv)).
- **The p-typical comparison.** Big Witt vectors indexed by the powers of p are Mathlib's p-typical Witt vectors, compatibly with ghosts, F, V, Teichmüller representatives and truncation ([`BigWittVector.wittVectorEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/PTypical.html#TauCeti.BigWittVector.wittVectorEquiv)).
- **The completed étale Frobenius.** For a Frobenius lift ψ on A and a formally étale A-algebra R, the p-adic completion of R has a unique Frobenius lift extending ψ. It is semilinear, natural in pairs (A, R), and its iterates are unique too ([`IsFrobeniusLift.eq_completedEtaleFrobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/FrobeniusLift.html#TauCeti.DeltaRing.IsFrobeniusLift.eq_completedEtaleFrobenius)).

### Notable definitions and infrastructure

- **Arithmetic Λ-structures.** An arithmetic Λ-structure is a coalgebra for the [big Witt comonad](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Comonad.html#TauCeti.BigWittVector.comul) ([`ArithmeticLambdaStructure`](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Arithmetic/Basic.html#TauCeti.ArithmeticLambdaStructure)). It comes with Adams operations ψ_n that lift Frobenius at primes. On torsion-free rings, commuting Frobenius lifts determine a [unique such structure](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Arithmetic/FrobeniusLift.html#TauCeti.ArithmeticLambdaStructure.existsUnique_adams_eq). The [arithmetic perfection](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Arithmetic/Perfection.html#TauCeti.ArithmeticLambdaStructure.Perfection) A^perf has its universal property.
- **q-FV-systems.** A [q-FV-system](https://taucetiproject.org/docs/TauCeti/RingTheory/QWitt/System.html#TauCeti.QFVSystem) is a family of rings receiving the truncated big Witt rings, with Frobenius and Verschiebung maps satisfying FV = m/d and VF = [m/d]_{q^d}. The q-Witt rings are initial in this category.
- **Nonunital big Witt vectors.** This is the kernel model over the integral unitization. It carries Layer 1's operators and identities, as the conventions for absolute rings require ([`NonUnitalBigWittVector`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/NonUnital.html#TauCeti.NonUnitalBigWittVector)).

### Roadmap coverage

- **Layer 1 is partial.** Sections 1.1 to 1.5 are done except for two laws of 1.4a: V_n as the substitution t ↦ t^n, and the comparison for rings without identity. Sections 1.6 (étale base change) and 1.8 (arithmetic fracture) are untouched. Section 1.10 (prime-to-p decomposition) has supporting infrastructure, namely [p-typical lengths](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/TruncationSet/PTypicalLength.html#TauCeti.BigWitt.TruncationSet.pTypicalLength) and [kernels of restriction](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/RestrictionKernel.html#TauCeti.BigWittVector.ker_restrict_withoutMultiples), but not the map Φ_S itself.
- **Layer 2 is partial.** Sections 2.1 (arithmetic Λ-rings, including the comonad) and 2.3 (arithmetic perfection) are done. Nothing was found for 2.1a (the equivalence with special λ-rings), 2.2 (prime sets and free Λ_P-rings), 2.4 (perfectly covered rings) or 2.5 (relative perfection).
- **Layer 3 is partial.** Sections 3.1 and 3.2 are done. Sections 3.2a to 3.7 are not: the cyclotomic ideal identity, absolute ghosts, the Verschiebung resolution, torsion, completion, and the exactness theorem.
- **Layer 6 is partial.** The existence, uniqueness, semilinearity and naturality parts of 6.1 are done, in the generality of a Frobenius lift on the base. The linearization equivalence, 6.2 and 6.3 remain.
- **Layers 4, 5 and 7 to 10 are untouched.**

## The frontier

- **Prime-to-p decomposition (1.10).** What remains is the map Φ_S : W_S(R) → ∏ W_(P_S(d))(R) and the proof that it is bijective when the prime-to-p elements of S are units. The inputs to the README's induction are in place.
- **Absolute ghosts and exactness (3.2a–3.7).** The next step is the cyclotomic ideal identity in ℤ[q] and the ghost maps of qW_m(R). They lead to the second main theorem, injectivity of V_n and of W_Div(m)(R) → qW_m(R), and exactness of qW_m.
- **Equivalence with special λ-rings (2.1a).** The infinite power-series comparison it transports through has now landed, and Tau Ceti has special λ-rings ([`PreLambdaStructure.IsSpecial`](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Special.html#TauCeti.PreLambdaStructure.IsSpecial)). The correspondence itself remains.
- **Finishing the power-series comparison (1.4a).** The law γ(V_n x) = γ(x)(t^n) and the nonunital version remain.
- **The linearization equivalence (6.1–6.2).** What remains is that the completed linearization of φ_p is an equivalence, and its cyclotomic variants in 6.2. Both need perfectly covered bases and Adams twists (2.4, 2.5), which have not begun.
