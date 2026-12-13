<!--tauceti-status:v1 {"roadmap":"PadicDifferentialEquationsAndRigidCohomologyPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer MS.0","remaining":"Lemma A.1(2) beyond algebraically closed residue fields; E_eta to E_alpha embeddings and M_eta; bounded solutions, bounded quotient, splitting, PBQ","state":"partial"},{"id":"Layer MS.1","state":"untouched"},{"id":"Layer MS.2","state":"untouched"},{"id":"Layer MS.3","state":"untouched"},{"id":"Layer MS.4","state":"untouched"},{"id":"Layer MS.5","state":"untouched"},{"id":"Layer MS.6","state":"untouched"}],"readme_sha":"7cfd78246b41372cb7707c4a163192f052acd240c19237de114c9d81cdbfd532","roadmap":"PadicDifferentialEquationsAndRigidCohomologyPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: PadicDifferentialEquationsAndRigidCohomologyPartII

This file documents the status of the PadicDifferentialEquationsAndRigidCohomologyPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started at the bottom of Layer MS.0. Part (1) of Tsuzuki's Lemma A.1 on the Frobenius-fixed coefficient field is proved, part (2) is proved only when the residue field is algebraically closed, and the completed generic field of a curve now carries extended derivations and Frobenius lifts. The rest of MS.0 has not begun: bounded solutions, the maximally bounded quotient, bounded splitting and PBQ modules. Layers MS.1 to MS.6 are untouched.

### Named results

- **Tsuzuki's Lemma A.1(1)**: if the valuation ring of `K` is a discrete valuation ring, the field `K^σ` fixed by a `q`-Frobenius lift is [a finite extension of ℚ_p](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/FrobeniusFixedField.html#RingHom.finiteDimensional_padicFixedField). It is also complete and discretely valued, with at most `q` residue classes.
- **Tsuzuki's Lemma A.1(2), algebraically closed case**: for `K` complete with algebraically closed residue field and `σ` norm-preserving, `K^σ` has [residue field 𝔽_q](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/FrobeniusFixedField.html#RingHom.natCard_residueField_padicFixedField) and [the value group of `K`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Valued/FrobeniusLift.html#RingHom.exists_apply_eq_self_and_norm_eq).
- **Lang's theorem for a Frobenius lift**: under the same hypotheses the [equation `σ(c) = u·c` has solutions](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Valued/FrobeniusLift.html#RingHom.exists_apply_eq_mul_and_norm_sub_le), with control on their norms. This is the engine behind part (2).
- **Riesz's theorem for nonarchimedean fields**: a field whose valuation ring is a discrete valuation ring with finite residue field is [finite-dimensional over any complete normed field](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Valued/DiscreteValuationRing.html#Valued.integer.finiteDimensional_of_finite_residueField) acting continuously on it.
- **Derivations extend to adic completions**: an `R`-derivation into an adically complete module over the completion [extends to the completion](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/AdicCompletion.html#Derivation.liftAdicCompletion), and [the extension is unique](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/AdicCompletion.html#Derivation.eq_liftAdicCompletion).

### Notable definitions and infrastructure

- [The Frobenius-fixed field `K^σ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/FrobeniusFixedField.html#RingHom.padicFixedField) is an intermediate field of `K/ℚ_p`. Slopes will be normalised by twisting with its constants.
- [The derivation of the completed generic field](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/CompletedGenericField/Derivation.html#TauCeti.AdicCompletion.completedGenericFieldDerivation) extends a derivation of the generic local ring to `E_η` and preserves the valuation ring. Derivations of the weak completion `A†_C` agree with it, which is the start of `d` on `E_η` for the connections of MS.0.2.
- [Maps of completed generic rings](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/CompletedGenericField/Map.html#TauCeti.AdicCompletion.completedGenericIntegersMap) are induced by ring maps, and are functorial and local. They come with injectivity and bijectivity criteria, and an extended `q`-Frobenius lift reduces to the `q`-th power map on the residue field. Together this is what MS.0.1 needs for extending `φ` and for comparing lifts.

### Roadmap coverage

MS.0 is partial. In MS.0.3, part (1) is done and part (2) is done only for an algebraically closed residue field. MS.0.1 has `E_η` with its Frobenius and derivation extensions, but lacks three things: the projective model `C̄`, the local fields `E_α` with their embeddings, and the functor `M† ↦ M_η`. MS.0.2 and MS.0.4–MS.0.11 have not started. Those cover bounded solutions, the opposite slope rank bound, the maximally bounded quotient, bounded splitting, base change and PBQ modules. MS.1 to MS.6 are untouched: local PBQ filtrations, curves, saturation, the curve rank and specified-map theorems, dagger hulls and finite fields.

## The frontier

- **Lemma A.1(2) in general**: what remains is the finite unramified extension `K′` for arbitrary residue field, the decomposition `(K′)^σ ⊗ W(k′) ≅ K′` for perfect `k`, and the constant twist making rank-one `(φ,∇)`-modules unit-root. The algebraically closed case and Lang's theorem should carry most of the weight.
- **The rest of MS.0.1**: two pieces remain. One is the isometric embeddings `E_η → E_α`, compatible with `φ` and `d`. The other is the exact tensor functor `M† ↦ M_η`. The Amice and bounded Robba fields and `(φ,∇)`-modules come from the parent roadmap, and the README notes Tau Ceti does not yet have them. The projective model `C̄` needs AlgebraicCurves Layer 12.
- **Generic bounded solutions (MS.0.2)**: the solution spaces `Sol` and `Sol_0` through the Taylor map, using the existing bounded and open-disc power-series rings. This is blocked on the same parent inputs.
- **The maximally bounded quotient and bounded splitting (MS.0.5–MS.0.7)**: these lead to the PBQ definition (MS.0.9), on which every later layer depends.
