<!--tauceti-status:v1 {"roadmap":"PadicDifferentialEquationsAndRigidCohomologyPartII","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer MS.0","remaining":"Lemma A.1(2) beyond algebraically closed residue fields; C̄, E_η → E_α embeddings and M_η; bounded solutions, bounded quotient, splitting, PBQ","state":"partial"},{"id":"Layer MS.1","state":"untouched"},{"id":"Layer MS.2","state":"untouched"},{"id":"Layer MS.3","state":"untouched"},{"id":"Layer MS.4","state":"untouched"},{"id":"Layer MS.5","state":"untouched"},{"id":"Layer MS.6","state":"untouched"}],"readme_sha":"6549e8f76e9b0c77372ab2adc43031beab69245bc9f0fa442cdb2f736afd52f1","roadmap":"PadicDifferentialEquationsAndRigidCohomologyPartII","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: PadicDifferentialEquationsAndRigidCohomologyPartII

This file documents the status of the PadicDifferentialEquationsAndRigidCohomologyPartII roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work is still confined to the bottom of Layer MS.0. Part (1) of Tsuzuki's Lemma A.1 on the Frobenius-fixed coefficient field is proved, and part (2) only for an algebraically closed residue field. The completed generic field `E_η` of a curve has its Frobenius lift, its extended derivations and now its coordinate derivation `d/dx`. The rest of MS.0 has not begun: bounded solutions, the maximally bounded quotient, bounded splitting and PBQ modules. Layers MS.1 to MS.6 are untouched.

### Named results

- **Tsuzuki's Lemma A.1(1)** — if the valuation ring of `K` is a discrete valuation ring, the field `K^σ` fixed by a `q`-Frobenius lift is [a finite extension of ℚ_p](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/FrobeniusFixedField.html#RingHom.finiteDimensional_padicFixedField). It is complete and discretely valued, with at most `q` residue classes.
- **Tsuzuki's Lemma A.1(2), algebraically closed case** — for `K` complete with algebraically closed residue field and `σ` norm-preserving, `K^σ` has [residue field 𝔽_q](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/FrobeniusFixedField.html#RingHom.natCard_residueField_padicFixedField) and [the value group of `K`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Valued/FrobeniusLift.html#RingHom.exists_apply_eq_self_and_norm_eq).
- **Lang's theorem for a Frobenius lift** — under the same hypotheses the [equation `σ(c) = u·c` has solutions](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Valued/FrobeniusLift.html#RingHom.exists_apply_eq_mul_and_norm_sub_le), with control on their norms. This is the engine behind part (2).
- **Riesz's theorem for nonarchimedean fields** — a field whose valuation ring is a discrete valuation ring with finite residue field is [finite-dimensional over any complete normed field](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Valued/DiscreteValuationRing.html#Valued.integer.finiteDimensional_of_finite_residueField) acting continuously on it.
- **Uniqueness of `d/dx` on `E_η`** — for a coordinate whose reduction has nonzero differential, [`d/dx` is the unique derivation preserving the valuation ring that sends `x` to 1](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/CompletedGenericField/Coordinate.html#TauCeti.AdicCompletion.eq_completedGenericFieldCoordinateDerivation). Changing coordinate [rescales it by the inverse of `dx/dy`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/CompletedGenericField/Coordinate.html#TauCeti.AdicCompletion.completedGenericFieldCoordinateDerivation_eq_inv_smul).

### Notable definitions and infrastructure

- [The Frobenius-fixed field `K^σ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/FrobeniusFixedField.html#RingHom.padicFixedField) is an intermediate field of `K/ℚ_p`. Slopes will be normalised by twisting with its constants.
- **Derivations on `E_η`.** [Derivations extend uniquely to adic completions](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/AdicCompletion.html#Derivation.liftAdicCompletion). This gives [the derivation of the completed generic field](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/CompletedGenericField/Derivation.html#TauCeti.AdicCompletion.completedGenericFieldDerivation), which preserves the valuation ring and agrees with derivations of the weak completion `A†_C`. With [the coordinate derivation](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/CompletedGenericField/Coordinate.html#TauCeti.AdicCompletion.completedGenericFieldCoordinateDerivation), every continuous derivation is a multiple of `d/dx`. This is the `∂_x` that the Taylor map of MS.0.2 will use.
- [Maps of completed generic rings](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/CompletedGenericField/Map.html#TauCeti.AdicCompletion.completedGenericIntegersMap) are induced by ring maps, and are functorial and local. They come with injectivity and bijectivity criteria, and an extended `q`-Frobenius lift reduces to the `q`-th power map on the residue field.

### Roadmap coverage

MS.0 is partial. In MS.0.3, part (1) is done and part (2) is done only for an algebraically closed residue field. MS.0.1 has `E_η` as a complete discretely valued field with residue field `k(C)`, with Frobenius, derivation extensions, the coordinate derivation and its change-of-coordinate rule. Three pieces of MS.0.1 are missing: the projective model `C̄`, the local fields `E_α` with their embeddings, and the functor `M† ↦ M_η`. MS.0.2 and MS.0.4–MS.0.11 have not started. MS.1 to MS.6 are untouched.

## The frontier

- **The rest of MS.0.1** — two pieces remain: the isometric embeddings `E_η → E_α` compatible with `φ` and `d`, sending `∂_x` to `(dx/dx_α)⁻¹·∂_(x_α)`, and the exact tensor functor `M† ↦ M_η`. [The Amice field](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Amice/Field.html#TauCeti.AmiceRing.isField) and the bounded Robba ring with its embedding into it are now in the library. No `(φ,∇)`-modules over these carriers appear in the library yet. The projective model `C̄` needs AlgebraicCurves Layer 12.
- **Lemma A.1(2) in general** — three pieces remain. One is the finite unramified extension `K′` for arbitrary residue field. Another is the decomposition `(K′)^σ ⊗ W(k′) ≅ K′` for perfect `k`. The third is the constant twist that makes rank-one `(φ,∇)`-modules unit-root.
- **Generic bounded solutions (MS.0.2)** — the solution spaces `Sol` and `Sol_0` through the Taylor map in the coordinate derivation, built on the existing bounded and open-disc power-series rings. They wait on `(φ,∇)`-modules over `E_η`.
- **The maximally bounded quotient and bounded splitting (MS.0.5–MS.0.7)** — these lead to the PBQ definition (MS.0.9), on which every later layer depends.
