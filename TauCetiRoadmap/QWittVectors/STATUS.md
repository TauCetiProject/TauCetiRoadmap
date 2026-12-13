<!--tauceti-status:v1 {"roadmap":"QWittVectors","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"F_nV_n = n, F_aV_b and projection formula; power-series comparison 1.4a; p-typical comparison 1.5; étale base change 1.6; arithmetic fracture 1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"d217fbeef5e3749abad84b4a7463e0303ae1741cf5ef8f39197a862cc9f68c8c","roadmap":"QWittVectors","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: QWittVectors

This file documents the status of the QWittVectors roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of Layer 1 is in place. That covers truncation sets, Dwork's ghost-image criterion, the big Witt ring W_S(R) (with an inverse-limit description and a model for rings without identity), and Frobenius, Verschiebung and Teichmüller maps. Layer 1 is still partial: the mixed F–V relations are missing, and so are its comparison, base-change and fracture sections. Layers 2 to 10, the arithmetic Λ-rings and everything built from q-Witt rings, have not begun.

### Named results

- **Dwork's lemma** — given lifts of the p-th power map modulo p for each prime in S (lifts that need not commute), a sequence indexed by S is a ghost sequence exactly when it satisfies the congruences b_n ≡ φ_p(b_(n/p)) modulo p^(v_p(n)). This is the first headline theorem of the roadmap ([`BigWitt.ghost_image`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Ghost.html#TauCeti.BigWitt.ghost_image)).
- **Ghost injectivity and bijectivity** — a big Witt vector is determined by its ghost components when no prime in S is a zero-divisor, and every sequence is a ghost sequence of exactly one vector when every index in S is a unit ([`ghostMap_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Basic.html#TauCeti.BigWittVector.ghostMap_injective), [`ghostMap_bijective_of_isUnit`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Basic.html#TauCeti.BigWittVector.ghostMap_bijective_of_isUnit)).
- **The inverse-limit description** — W_S(R) is the limit of its finite subtruncations, so ring maps into it are exactly compatible families of maps into the finite stages ([`BigWittVector.liftEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Limit.html#TauCeti.BigWittVector.liftEquiv)).
- **Injectivity of the Verschiebung** — every V_n : W_(S/n)(R) → W_S(R) is injective, with no hypothesis on R ([`verschiebung_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Verschiebung.html#TauCeti.BigWittVector.verschiebung_injective)).
- **The Teichmüller expansion** — on each finite restriction, a big Witt vector equals the sum of V_d τ(x_d) over the indices d in S ([`sum_verschiebung_teichmuller_eq_restrict`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Teichmuller.html#TauCeti.BigWittVector.sum_verschiebung_teichmuller_eq_restrict)).

### Notable definitions and infrastructure

- **Big Witt structure polynomials.** These are the integral polynomials φ_n whose ghost images are prescribed, obtained from Dwork's lemma over a torsion-free polynomial ring. Every ring operation on [`BigWittVector`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Basic.html#TauCeti.BigWittVector) and every operator is built from them and then specialised, which is how the identities get proved ([`BigWitt.wittStructure`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/StructurePolynomial.html#TauCeti.BigWitt.wittStructure)).
- **Nonunital big Witt vectors.** These are defined as the kernel of the map from the Witt ring of the integral unitization, and they agree with the usual ring when R has an identity. Restriction, functoriality, Frobenius, Verschiebung and Teichmüller all carry over, as the roadmap's convention on absolute rings requires ([`NonUnitalBigWittVector`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/NonUnital.html#TauCeti.NonUnitalBigWittVector), [`unitalEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/NonUnital.html#TauCeti.NonUnitalBigWittVector.unitalEquiv)).
- **Truncation sets.** S/n, Div(m) and finite subtruncations are the indexing data every later layer uses ([`BigWitt.TruncationSet`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/TruncationSet.html#TauCeti.BigWitt.TruncationSet)).

### Roadmap coverage

Layer 1 is partial. Sections 1.1 (truncation sets and ghost polynomials), 1.2 (the ghost-image criterion) and 1.3 (big Witt rings, restriction, functoriality, the inverse limit and the unitization-kernel model) are done. Section 1.4 is partial. Its proved parts are F_a F_b = F_ab, V_a V_b = V_ab, the ghost formulas for F, V and τ, F_n τ(r) = τ(r^n), and the Teichmüller expansion. Still missing are F_n V_n = n, the gcd formula for F_a V_b and the projection formula x·V_n(y) = V_n(F_n(x)·y). Sections 1.4a (power series), 1.5 (p-typical comparison), 1.6 (étale base change) and 1.8 (arithmetic fracture) are untouched. Layers 2 to 10 are untouched.

## The frontier

- **The mixed F–V relations (1.4).** F_n V_n = n, F_a V_b = c·V_(b/c) F_(a/c) for c = gcd(a, b), and the projection formula remain. The ghost formulas for F and V are already proved, so the universal-polynomial argument should give them directly. Layers 2.1 and 3.1 depend on Layer 1.4, and the q-FV axioms in 3.1 are built on F V = m/d.
- **Comparison with p-typical Witt vectors (1.5).** Show that W_Div(p^a)(R) is isomorphic to Mathlib's truncated Witt vectors of length a + 1 and that the full p-power truncation gives Mathlib's Witt vectors, compatibly with ghosts, F, V and τ. This needs only the 1.4 operators.
- **The power-series comparison (1.4a).** Identify (W_(S_N)(R), +) with constant-one truncated power series via ∏(1 − a_d t^d)⁻¹, natural in R and compatible with V_n and τ. This relies on KTheoryFiniteLocalFields for its series groups.
- **Arithmetic Λ-rings (2.1).** Layer 2 can open once 1.4 is complete. It defines rings with a big-Witt coaction and Adams operations ψ_n, and it is the entry point for the relative theory.
- **Étale base change and arithmetic fracture (1.6, 1.8).** These depend on external suppliers: SchemeAndStackFoundations for the étale lifting, and EnhancedDerivedSheaves, DerivedModuleAlgebra and BordismFormalGroups for the derived fracture square.
