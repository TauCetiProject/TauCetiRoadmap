<!--tauceti-status:v1 {"roadmap":"MarcinkiewiczSpaces","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the atom and infinite-mass checks of §1.5","state":"partial"},{"id":"Layer 2","remaining":"transport of fully symmetric norms (§2.2) and the min(t,1) and 1+t checks of §2.6","state":"partial"},{"id":"Layer 3","remaining":"c₀ characterisation, Dedekind completeness of the dual, converse of Thm 2.7, AL/AM and Kakutani, §§3.7–3.8, Kühn and Lotz","state":"partial"},{"id":"Layer 4","remaining":"the M_ψ lattice automorphism (§4.1), the Lotz application (§4.2), necessity (§§4.4–4.5), and the σ-finite classification and transfer (§§4.8–4.12)","state":"partial"}],"readme_sha":"bf1a2d2356b7b9dc4817b57b10d60f203846121a2348b40fa131313d768a3432","roadmap":"MarcinkiewiczSpaces","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: MarcinkiewiczSpaces

This file documents the status of the MarcinkiewiczSpaces roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The analytic side is nearly complete. [Marcinkiewicz spaces are Banach lattices](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz/Basic.html#TauCeti.FunctionNorm.instCompleteSpaceSubtypeAEEqFunRealMemSubmoduleSpaceMarcinkiewicz), and weak Lᵖ is one of them. Under a uniform gap, their norm is equivalent to the weak-type quantity and their bounded disjoint sequences are weakly null. Layer 3 has the dual Banach lattice and one direction of the dual-order-continuity theorem. Kühn's and Lotz's theorems have not begun, and no Marcinkiewicz space has yet been proved Grothendieck. All four layers are partial.

### Named results

- **Weak nullity of disjoint sequences in M_ψ.** Under a uniform lower gap, the norm of a disjoint sum is controlled by the larger norm with a factor below two. By the dyadic argument of thesis Lemma 2.8, every norm-bounded disjoint sequence in M_ψ(μ) is then weakly null ([`marcinkiewicz_tendsto_toWeakSpace_zero_of_disjoint`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz/DisjointSum.html#TauCeti.FunctionNorm.marcinkiewicz_tendsto_toWeakSpace_zero_of_disjoint)).
- **The Marcinkiewicz norm and the weak-type quantity.** If c ψ(t) ≤ ψ(st) for all t > 0, with s, c > 1, then ‖f‖_{M_ψ} ≤ ((s − 1)/(c − 1)) sup_t t f*(t)/ψ(t). The reverse bound holds with constant one, so the two are equivalent ([`marcinkiewicz_le_mul_iSup_mul_decreasingRearrangement_div`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz/WeakType.html#TauCeti.FunctionNorm.marcinkiewicz_le_mul_iSup_mul_decreasingRearrangement_div)).
- **Weak Lᵖ as a Marcinkiewicz space.** For 1 < p, weak Lᵖ is linearly isometric to M_ψ with ψ(t) = t^(1−1/p) ([`linearIsometryEquivMarcinkiewicz`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/WeakLp.html#TauCeti.WeakLp.linearIsometryEquivMarcinkiewicz)).
- **Comparison with the rearrangement.** Take a positive, almost everywhere finite function whose positive superlevel sets have finite measure. After a measure-preserving isomorphism modulo null sets, it is within any factor a > 1 of its rearrangement ([`exists_mod0MeasureIso_compare_decreasingRearrangement`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/DecreasingRearrangement/Band/Gluing.html#MeasureTheory.Measure.exists_mod0MeasureIso_compare_decreasingRearrangement)).
- **The rearrangement as a supremum over sets.** On an atomless space, ∫₀ᵗ f* is the supremum of ∫_A f over measurable sets A of measure t ([`integratedDecreasingRearrangement_eq_iSup_setLIntegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/DecreasingRearrangement/SetIntegral.html#MeasureTheory.Measure.integratedDecreasingRearrangement_eq_iSup_setLIntegral)).

### Notable definitions and infrastructure

- **Function norms** ([`FunctionNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm)). Each one cuts out a solid normed lattice with countable interpolation, and that lattice is complete under the Fatou property.
- **The dual Banach lattice** ([`LatticeDual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/Lattice/Dual.html#TauCeti.LatticeDual)). This is the real dual of a normed lattice, with the Riesz–Kantorovich operations and a solid, complete dual norm.
- **The Grothendieck property** ([`IsGrothendieck`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/Grothendieck/Basic.html#TauCeti.IsGrothendieck)). It passes to surjective images, complemented subspaces and retracts, and it has the [separable reduction](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/Grothendieck/Locality.html#TauCeti.isGrothendieck_of_forall_seq_exists_submodule).

### Roadmap coverage

- **Layer 1 is partial.** §§1.1–1.4 and the indicator checks are done. The only remaining items are the atom and infinite-mass checks of §1.5.
- **Layer 2 is partial.** §§2.1 and 2.3–2.5 are done. §2.5 is done in Lorentz form. Still missing: the transport of fully symmetric norms from (0, γ) to general measure spaces (§2.2), and the min(t, 1) and 1 + t checks of §2.6.
- **Layer 3 is partial.** Not found: the c₀ characterisation and check (§§3.1–3.2), Dedekind completeness of the dual (§3.3), order continuity of the norm (§3.4), AL/AM duality and Kakutani's representation (§3.5), the converse of Theorem 2.7 and Lemma 2.31 (§3.6), and Kühn's and Lotz's theorems. §§3.7–3.8 have isolated steps.
- **Layer 4 is partial.**
  - §4.1 has the comparison but not the induced lattice automorphism of M_ψ.
  - §4.2 has the disjoint-sum estimate and weak nullity, but not the Lotz application.
  - §4.3 has the gauge replacement on bounded intervals.
  - §4.8 has only the standard Borel case.
  - §4.11 has only the probability-factor descent for weak Lᵖ.
  - The necessity results of §§4.4–4.5 were not found, and no Grothendieck conclusion exists from §4.2 onward.

## The frontier

- **Dual order continuity for M_ψ.** Weak nullity of bounded disjoint sequences in M_ψ can be fed into [direction (ii) ⇒ (i) of Theorem 2.7](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/DualOrderContinuity.html#TauCeti.hasOrderContinuousDualNorm_of_hasWeaklyNullBoundedDisjointPositiveSequences). That should give an order continuous dual norm under a uniform gap. The corollary is not stated.
- **Kakutani representation and the §3.7 criteria.** What remains is Kakutani's theorem for the principal ideal, AL/AM duality, Grothendieck's criterion and the Dunford–Pettis criterion in AL-spaces. The [weak compactness of order intervals in the dual of C(K)](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/ContinuousMapDualOrderInterval.html#PositiveContinuousLinearMap.isCompact_closure_toWeakSpace_image_setOf_abs_le) is one step.
- **Kühn's and Lotz's theorems (§§3.9–3.10).** These need the converse of Theorem 2.7 and §3.8. Lotz's theorem blocks the first Grothendieck conclusion in §4.2, and with it the endpoint criteria of §4.6.
- **The necessity side (§§4.4–4.5).** Still needed: the limits ψ(0⁺) = 0 and ψ(∞) = ∞ under dual order continuity, and the disjoint-profile inequality ∑ ∫₀^τ h_n* ≤ ∫₀^{Nτ} (∑ h_n)*. Neither depends on Lotz's theorem.
- **The transfer chain (§§2.2, 4.8–4.11).** Remaining: transport of fully symmetric norms, and the σ-finite measure-algebra classification beyond the standard Borel case. The probability case [is available](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/MeasureAlgebraHom/UnitInterval.html#TauCeti.exists_isMeasureAlgebraHom_unitInterval_surjective_modNull_iff). Also remaining: conditional expectation on L¹ + L^∞. Averaging over a probability factor exists only on Lᵖ and weak Lᵖ.
