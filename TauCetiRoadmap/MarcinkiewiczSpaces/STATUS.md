<!--tauceti-status:v1 {"roadmap":"MarcinkiewiczSpaces","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the atom and infinite-mass checks of §1.5","state":"partial"},{"id":"Layer 2","remaining":"transport of fully symmetric norms (§2.2) and the min(t,1) and 1+t checks of §2.6","state":"partial"},{"id":"Layer 3","remaining":"Dedekind completeness of the dual, AL/AM duality, Lemma 2.31, the §3.7 criteria, §3.8 in general, Kühn and Lotz","state":"partial"},{"id":"Layer 4","remaining":"the M_ψ composition automorphism, the Lotz application (§4.2), necessity (§§4.4–4.5), and the σ-finite classification and transfer","state":"partial"}],"readme_sha":"bf1a2d2356b7b9dc4817b57b10d60f203846121a2348b40fa131313d768a3432","roadmap":"MarcinkiewiczSpaces","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: MarcinkiewiczSpaces

This file documents the status of the MarcinkiewiczSpaces roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The analysis of Marcinkiewicz spaces is nearly complete. Under a uniform gap, M_ψ is a Banach lattice whose dual norm is order continuous. Layer 3 now has Theorem 2.7 in both directions, Kakutani's representation and the c₀ characterisation of Grothendieck spaces. Kühn's and Lotz's theorems have not begun, so no Marcinkiewicz space is yet known to be Grothendieck. All four layers are partial.

### Named results

- **Order continuity of the dual (thesis Theorem 2.7).** On a Banach lattice, the dual norm is order continuous exactly when bounded disjoint positive sequences are weakly null ([`hasOrderContinuousDualNorm_iff_hasWeaklyNullBoundedDisjointPositiveSequences`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/DualOrderContinuity.html#TauCeti.hasOrderContinuousDualNorm_iff_hasWeaklyNullBoundedDisjointPositiveSequences)). Every Grothendieck Banach lattice satisfies these conditions ([`IsGrothendieck.hasOrderContinuousDualNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/Grothendieck/Lattice.html#TauCeti.IsGrothendieck.hasOrderContinuousDualNorm)).
- **Kakutani's representation theorem.** A real Banach lattice with an order-unit norm is isometrically lattice isomorphic to the continuous functions on its compact space of lattice states, with the unit sent to the constant one ([`latticeStateSpaceEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/Kakutani.html#TauCeti.IsOrderUnitNorm.latticeStateSpaceEquiv)).
- **Disjoint sequences in M_ψ.** Under a uniform lower gap, bounded disjoint sequences in M_ψ(μ) are weakly null, so the dual norm is order continuous ([`hasOrderContinuousDualNorm_marcinkiewicz`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz/DisjointSum.html#TauCeti.FunctionNorm.hasOrderContinuousDualNorm_marcinkiewicz)).
- **The Marcinkiewicz norm and the weak-type quantity.** Suppose c ψ(t) ≤ ψ(st) for all t > 0, with s, c > 1. Then ‖f‖_{M_ψ} ≤ ((s − 1)/(c − 1)) sup_t t f*(t)/ψ(t), and the reverse bound holds with constant one ([`marcinkiewicz_le_mul_iSup_mul_decreasingRearrangement_div`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz/WeakType.html#TauCeti.FunctionNorm.marcinkiewicz_le_mul_iSup_mul_decreasingRearrangement_div)). Weak Lᵖ is [linearly isometric to the power Marcinkiewicz space](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/WeakLp.html#TauCeti.WeakLp.linearIsometryEquivMarcinkiewicz).
- **Comparison with the rearrangement.** Take a positive, almost everywhere finite function whose positive superlevel sets have finite measure. After a measure-preserving isomorphism modulo null sets, it is within any factor a > 1 of its rearrangement ([`exists_mod0MeasureIso_compare_decreasingRearrangement`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/DecreasingRearrangement/Band/Gluing.html#MeasureTheory.Measure.exists_mod0MeasureIso_compare_decreasingRearrangement)).

### Notable definitions and infrastructure

- **Function norms** ([`FunctionNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm)). Each one cuts out a solid normed lattice with countable interpolation, and that lattice is complete under the Fatou property.
- **The dual Banach lattice** ([`LatticeDual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/Lattice/Dual.html#TauCeti.LatticeDual)). This is the real dual of a normed lattice, with the Riesz–Kantorovich operations and a solid, complete dual norm.
- **The Grothendieck property** ([`IsGrothendieck`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/Grothendieck/Basic.html#TauCeti.IsGrothendieck)). It passes to surjective images, complemented subspaces and retracts. It has the [separable reduction](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/Grothendieck/Locality.html#TauCeti.isGrothendieck_of_forall_seq_exists_submodule) and the [c₀-operator characterisation](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/Grothendieck/ZeroAtInfty.html#TauCeti.isGrothendieck_iff_forall_isWeaklyCompact).

### Roadmap coverage

- **Layer 1 is partial.** §§1.1–1.4 and the indicator checks are done. Only the atom and infinite-mass checks of §1.5 are missing.
- **Layer 2 is partial.** §§2.1 and 2.3–2.5 are done. Still missing are the transport of fully symmetric norms from (0, γ) (§2.2) and the min(t, 1) and 1 + t checks of §2.6.
- **Layer 3 is partial.**
  - Done: §§3.1–3.2, and §3.6 apart from Lemma 2.31.
  - §3.3 lacks Dedekind completeness of the dual.
  - §3.4 has order continuity only for dual norms.
  - §3.5 has Kakutani's theorem, for order-unit-norm lattices and for principal ideals, but not AL/AM duality.
  - §§3.7–3.8 have isolated steps.
  - Kühn's and Lotz's theorems (§§3.9–3.10) are not found.
- **Layer 4 is partial.**
  - The comparison of §4.1 is in, but its composition automorphism exists only for weak Lᵖ.
  - §4.2 has everything except the Lotz application.
  - §4.3 has the gauge replacement.
  - §4.5 has the profile inequality.
  - §4.8 has the standard Borel case.
  - For weak Lᵖ, §4.11 has the probability-factor descent and the reduction to ℕ × (ℕ → ℝ).
  - §4.4 is not found.

## The frontier

- **Kühn's theorem (§3.9).** Theorem 2.7, Proposition 2.22 and countable interpolation are all available. What remains is the theorem itself: a Banach lattice with countable interpolation is Grothendieck iff its dual norm is order continuous and weak-star null disjoint positive sequences are weakly null.
- **AL/AM duality and the §3.7 criteria.** Kakutani's theorem is done. Still missing are AL/AM duality, Grothendieck's criterion in the dual of C(K) and the Dunford–Pettis criterion in AL-spaces. These feed the general dual disjointification of §3.8, which so far has only a [C(K) form](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/ContinuousMap/DisjointNorming.html#TauCeti.exists_disjoint_norming_continuousMap).
- **Lotz's theorem and the §4.2 conclusion.** These need §§3.8–3.9 and the composition automorphism of M_ψ, which has so far been done only [for weak Lᵖ](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/WeakLp/Pullback.html#TauCeti.WeakLp.linearIsometryEquivOfMod0MeasureIso). Lotz's theorem blocks every Grothendieck conclusion, including the endpoint criteria of §4.6.
- **The necessity side (§§4.4–4.5).** Still needed: the limits ψ(0⁺) = 0 and ψ(∞) = ∞ under dual order continuity, the dyadic profile P, and the non-Grothendieck conclusion when a gap fails. The [profile inequality](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/DecreasingRearrangement.html#MeasureTheory.Measure.sum_integratedDecreasingRearrangement_le_card_mul) is done; none of this needs Lotz's theorem.
- **The transfer chain (§§2.2, 4.8–4.11).** Remaining: transport of fully symmetric norms, the σ-finite measure-algebra classification beyond standard Borel spaces, and conditional expectation on L¹ + L^∞. Weak Lᵖ already [reduces to measures on ℕ × (ℕ → ℝ)](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/WeakLp/StandardBorel.html#TauCeti.WeakLp.isGrothendieck_of_nat_prod_pi_real), but M_ψ does not.
