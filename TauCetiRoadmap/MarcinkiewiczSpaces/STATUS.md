<!--tauceti-status:v1 {"roadmap":"MarcinkiewiczSpaces","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the supremum over sets of prescribed measure (§1.4) and the atom and infinite-mass checks of §1.5","state":"partial"},{"id":"Layer 2","remaining":"the M_ψ norm comparison (§2.4), transport of fully symmetric norms (§2.2), the min(t,1) and 1+t checks of §2.6","state":"partial"},{"id":"Layer 3","remaining":"c₀ characterisation, Dedekind completeness of the dual, converse of Thm 2.7, AL/AM and Kakutani, §§3.7–3.8, Kühn and Lotz","state":"partial"},{"id":"Layer 4","remaining":"the M_ψ lattice automorphism (§4.1), the Lotz application in §4.2, and all Grothendieck conclusions and transfer of §§4.3–4.12","state":"partial"}],"readme_sha":"bf1a2d2356b7b9dc4817b57b10d60f203846121a2348b40fa131313d768a3432","roadmap":"MarcinkiewiczSpaces","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: MarcinkiewiczSpaces

This file documents the status of the MarcinkiewiczSpaces roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The analytic side is largely in place. Marcinkiewicz spaces are Banach lattices, weak Lᵖ is one of them, and under a uniform gap their bounded disjoint sequences are weakly null. Layer 3 has the dual Banach lattice and one direction of the dual-order-continuity theorem. Kühn's and Lotz's theorems have not begun, and no Marcinkiewicz space has yet been proved Grothendieck. All four layers are partial.

### Named results

- **Completeness of Marcinkiewicz spaces.** The Marcinkiewicz norm is fully symmetric and has the Fatou property, so M_ψ(μ) is a Banach lattice ([`instCompleteSpace…Marcinkiewicz`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz/Basic.html#TauCeti.FunctionNorm.instCompleteSpaceSubtypeAEEqFunRealMemSubmoduleSpaceMarcinkiewicz)).
- **Weak Lᵖ as a Marcinkiewicz space.** For 1 < p, weak Lᵖ is linearly isometric to M_ψ with ψ(t) = t^(1−1/p). Its norm is within a factor p/(p−1) of the weak Lorentz quasi-norm ([`linearIsometryEquivMarcinkiewicz`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/WeakLp.html#TauCeti.WeakLp.linearIsometryEquivMarcinkiewicz)).
- **The dilation-gap characterisation.** A uniform lower gap of the gauge is equivalent to a power bound ψ(λt) ≤ C λ^α ψ(t) with 0 < α < 1, and to a bound on the gauge integral ([`hasLowerDilationGap_principal_Ioi_iff_exists_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/DilationGap.html#TauCeti.hasLowerDilationGap_principal_Ioi_iff_exists_rpow)).
- **Weak nullity of disjoint sequences in M_ψ.** Under a uniform lower gap, the norm of a disjoint sum is controlled by the larger norm with a factor below two. By the dyadic argument of thesis Lemma 2.8, every norm-bounded disjoint sequence in M_ψ(μ) is then weakly null ([`marcinkiewicz_tendsto_toWeakSpace_zero_of_disjoint`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz/DisjointSum.html#TauCeti.FunctionNorm.marcinkiewicz_tendsto_toWeakSpace_zero_of_disjoint)).
- **Comparison with the rearrangement.** Take a positive, almost everywhere finite function with finite positive superlevel sets. After a measure-preserving isomorphism modulo null sets, it is within any factor a > 1 of its rearrangement ([`exists_mod0MeasureIso_compare_decreasingRearrangement`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/DecreasingRearrangement/Band/Gluing.html#MeasureTheory.Measure.exists_mod0MeasureIso_compare_decreasingRearrangement)).

### Notable definitions and infrastructure

- **Function norms** ([`FunctionNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm)). Each cuts out a solid normed lattice with countable interpolation, and the lattice is complete under the Fatou property. Kühn's and Lotz's theorems need exactly this order setting.
- **The dual Banach lattice** ([`LatticeDual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/Lattice/Dual.html#TauCeti.LatticeDual)). The real dual of a normed lattice, with the Riesz–Kantorovich operations, a solid and complete dual norm, and |x′(u)| ≤ |x′|(|u|).
- **The Grothendieck property** ([`IsGrothendieck`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/Grothendieck/Basic.html#TauCeti.IsGrothendieck)). It passes to surjective images, complemented subspaces and retracts, and has the [separable reduction](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/Grothendieck/Locality.html#TauCeti.isGrothendieck_of_forall_seq_exists_submodule).

### Roadmap coverage

- **Layer 1 is partial.** §§1.1–1.3 and the indicator checks are done. Not found: the supremum over sets of prescribed measure (§1.4), and the atom and infinite-mass checks of §1.5.
- **Layer 2 is partial.**
  - Done: §§2.1 and 2.3.
  - §2.5 is done in Lorentz form: the [distribution-function formula](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lorentz.html#TauCeti.eLorentzNorm_top_eq_iSup_mul_measure_rpow) and the [2^(1/p) quasi-triangle inequality](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lorentz.html#TauCeti.eLorentzNorm_add_le) exist, though earlier reports listed them as missing.
  - §2.4 lacks only the comparison ‖f‖_{M_ψ} ≤ C‖f‖′.
  - Missing: transport of fully symmetric norms (§2.2), and the min(t, 1) and 1 + t checks of §2.6.
- **Layer 3 is partial.**
  - §3.1 lacks only the c₀-operator characterisation. §3.2 has the reflexive check but not the check on c₀.
  - §3.3 lacks only Dedekind completeness.
  - §3.6 has the sub-2 criterion and direction (ii) ⇒ (i) of Theorem 2.7, but not the converse or Lemma 2.31.
  - §3.5 has complete principal ideals with order-unit norm, but no AL/AM duality and no Kakutani representation.
  - §§3.7–3.8 have isolated steps.
  - Order continuity of the norm itself (§3.4), and Kühn's and Lotz's theorems (§§3.9–3.10), were not found.
- **Layer 4 is partial.**
  - §4.1 has the comparison but not the lattice automorphism.
  - §4.2 has the disjoint-sum estimate and weak nullity, but not the Lotz application.
  - §4.11 has only the probability-factor descent for weak Lᵖ.
  - No Grothendieck conclusion from §4.2 onward exists.

## The frontier

- **Dual order continuity for M_ψ.** Weak nullity of bounded disjoint sequences in M_ψ, fed into [direction (ii) ⇒ (i) of Theorem 2.7](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/DualOrderContinuity.html#TauCeti.hasOrderContinuousDualNorm_of_hasWeaklyNullBoundedDisjointPositiveSequences), should give an order continuous dual norm under a uniform gap. That corollary is not yet stated.
- **Kakutani representation and the §3.7 criteria.** What remains is Kakutani's theorem for the principal ideal, AL/AM duality, Grothendieck's criterion and the Dunford–Pettis criterion in AL-spaces. The [weak compactness of order intervals in the dual of C(K)](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/ContinuousMapDualOrderInterval.html#PositiveContinuousLinearMap.isCompact_closure_toWeakSpace_image_setOf_abs_le) is one step. Together they would give the dual disjointification of §3.8.
- **Kühn's and Lotz's theorems (§§3.9–3.10).** These need the converse of Theorem 2.7 and §3.8. Lotz's theorem blocks the first Grothendieck conclusion in §4.2.
- **The Marcinkiewicz norm comparison (§2.4).** Integrate f*(u) ≤ ‖f‖′ ψ(u)/u against the gauge-integral bound. Both ingredients are present.
- **The transfer chain (§§1.4, 2.2, 4.8–4.11).** Remaining: transport of fully symmetric norms, the supremum over sets of prescribed measure, and the measure-algebra classification. Averaging over a probability factor exists only on Lᵖ and weak Lᵖ, not yet on fully symmetric spaces.
