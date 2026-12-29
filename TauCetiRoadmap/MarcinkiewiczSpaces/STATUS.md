<!--tauceti-status:v1 {"roadmap":"MarcinkiewiczSpaces","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the atom and infinite-mass checks of §1.5","state":"partial"},{"id":"Layer 2","remaining":"transport of fully symmetric norms from (0, γ) (§2.2) and the min(t,1) and 1+t checks of §2.6","state":"partial"},{"id":"Layer 3","remaining":"Dedekind completeness of the dual, AL/AM duality, Lemma 2.31, the §3.7 criteria, §3.8 in general, Kühn and Lotz","state":"partial"},{"id":"Layer 4","remaining":"the M_ψ composition automorphism, the Lotz application (§4.2), necessity (§§4.4–4.5), and the transfer beyond weak Lᵖ","state":"partial"}],"readme_sha":"bb4de9698d8b3b3df1f1d1ad5618fef52272be3c5c6771b3695ee0108470170e","roadmap":"MarcinkiewiczSpaces","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: MarcinkiewiczSpaces

This file documents the status of the MarcinkiewiczSpaces roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The analysis of Marcinkiewicz spaces is nearly complete, and under a uniform gap M_ψ is a Banach lattice whose dual norm is order continuous. Layer 3 has Theorem 2.7, Proposition 2.22, Kakutani's representation and the c₀ characterisation of Grothendieck spaces, and weak Lᵖ now transfers from the interval to every σ-finite measure. Kühn's and Lotz's theorems have not begun, so no Marcinkiewicz or weak Lᵖ space is yet known to be Grothendieck. All four layers are partial.

### Named results

- **Order continuity of the dual (thesis Theorem 2.7 and Proposition 2.22).** On a Banach lattice, the dual norm is order continuous exactly when every norm-bounded disjoint sequence is weakly null ([`hasOrderContinuousDualNorm_iff_tendsto_toWeakSpace_zero_of_disjoint`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/DualOrderContinuity.html#TauCeti.hasOrderContinuousDualNorm_iff_tendsto_toWeakSpace_zero_of_disjoint)). In a Grothendieck lattice, decreasing weak-star null sequences of positive functionals are norm null ([`IsGrothendieck.hasSequentiallyOrderContinuousDualNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/Grothendieck/Lattice.html#TauCeti.IsGrothendieck.hasSequentiallyOrderContinuousDualNorm)).
- **Kakutani's representation theorem.** A real Banach lattice with an order-unit norm is isometrically lattice isomorphic to the continuous functions on its compact space of lattice states, with the unit sent to the constant one ([`latticeStateSpaceEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/Kakutani.html#TauCeti.IsOrderUnitNorm.latticeStateSpaceEquiv)).
- **Disjoint sequences in M_ψ.** Under a uniform lower gap, bounded disjoint sequences in M_ψ(μ) are weakly null, so the dual norm is order continuous ([`hasOrderContinuousDualNorm_marcinkiewicz`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz/DisjointSum.html#TauCeti.FunctionNorm.hasOrderContinuousDualNorm_marcinkiewicz)).
- **The Marcinkiewicz norm and the weak-type quantity.** Under a uniform lower gap c ψ(t) ≤ ψ(st), the norm ‖f‖_{M_ψ} is at most ((s − 1)/(c − 1)) sup_t t f*(t)/ψ(t), and the reverse bound holds with constant one ([`marcinkiewicz_le_mul_iSup_mul_decreasingRearrangement_div`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz/WeakType.html#TauCeti.FunctionNorm.marcinkiewicz_le_mul_iSup_mul_decreasingRearrangement_div)). Weak Lᵖ is [linearly isometric to the power Marcinkiewicz space](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/WeakLp.html#TauCeti.WeakLp.linearIsometryEquivMarcinkiewicz).
- **Transfer of weak Lᵖ.** For 1 < p, if weak Lᵖ is Grothendieck on the interval (0, μ(X)), then it is Grothendieck over the σ-finite measure μ ([`WeakLp.isGrothendieck_of_positiveInterval`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/WeakLp/PositiveInterval.html#TauCeti.WeakLp.isGrothendieck_of_positiveInterval)).

### Notable definitions and infrastructure

- **Function norms** ([`FunctionNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm)). Each one cuts out a solid normed lattice with countable interpolation, and that lattice is complete under the Fatou property. The Marcinkiewicz norm is [fully symmetric](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz/Basic.html#TauCeti.FunctionNorm.isFullySymmetric_marcinkiewicz).
- **The dual Banach lattice** ([`LatticeDual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/Lattice/Dual.html#TauCeti.LatticeDual)). This is the real dual with the Riesz–Kantorovich operations and a solid, complete dual norm.
- **The Grothendieck property** ([`IsGrothendieck`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/Grothendieck/Basic.html#TauCeti.IsGrothendieck)). It passes to surjective images, complemented subspaces and retracts. It also has the separable reduction and the [c₀-operator characterisation](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/Grothendieck/ZeroAtInfty.html#TauCeti.isGrothendieck_iff_forall_isWeaklyCompact).

### Roadmap coverage

- **Layer 1 is partial.** §§1.1–1.4 and the indicator checks are done. The atom and infinite-mass checks of §1.5 were not found.
- **Layer 2 is partial.** §§2.1 and 2.3–2.5 are done. Full symmetry is defined, but transporting a fully symmetric norm from (0, γ) to other spaces (§2.2) was not found. Neither were the min(t, 1) and 1 + t checks of §2.6.
- **Layer 3 is partial.** §§3.1–3.2 are done, and so is §3.6 apart from Lemma 2.31. §3.3 lacks Dedekind completeness of the dual. §3.5 has Kakutani's theorem but not AL/AM duality. §§3.7–3.8 have isolated steps, including a C(K) form of dual disjointification. Kühn's and Lotz's theorems (§§3.9–3.10) were not found.
- **Layer 4 is partial.**
  - §4.1 has the [rearrangement comparison](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/DecreasingRearrangement/Band/Gluing.html#MeasureTheory.Measure.exists_mod0MeasureIso_compare_decreasingRearrangement). Its composition automorphism exists only for weak Lᵖ.
  - §4.2 has everything except the Lotz application.
  - §4.3 has the gauge replacement and the norm comparison.
  - §4.5 has the profile inequality.
  - §4.8 has the standard Borel case.
  - §4.11 is done for weak Lᵖ only.
  - §4.4, conditional expectation on L¹ + L^∞ (§4.10) and the general transfer were not found.

## The frontier

- **Kühn's theorem (§3.9).** Theorem 2.7, Proposition 2.22 in both its net and sequential forms, and countable interpolation are all available. What remains is the theorem itself.
- **AL/AM duality and the §3.7 criteria.** Still missing are AL/AM duality, Grothendieck's criterion in the dual of C(K) and the Dunford–Pettis criterion in AL-spaces. The general dual disjointification of §3.8 needs them; so far it has only a [C(K) form](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/ContinuousMap/DisjointNorming.html#TauCeti.exists_disjoint_norming_continuousMap).
- **Lotz's theorem and the Grothendieck conclusions.** These need §§3.8–3.9 and the composition automorphism of M_ψ. Lotz's theorem blocks §4.2, the endpoint criteria of §4.6 and the interval case of weak Lᵖ, which with the transfer above would give Lotz's σ-finite theorem.
- **The necessity side (§§4.4–4.5).** Still needed: the limits ψ(0⁺) = 0 and ψ(∞) = ∞ under dual order continuity, the dyadic profile P, and the failure of the Grothendieck property when a gap fails. None of this needs Lotz's theorem.
- **The general transfer (§§2.2, 4.8–4.11).** Weak Lᵖ is done; for M_ψ and other fully symmetric spaces, the remaining pieces are transport of the norm, the σ-finite measure-algebra classification beyond standard Borel spaces, and conditional expectation on L¹ + L^∞.
