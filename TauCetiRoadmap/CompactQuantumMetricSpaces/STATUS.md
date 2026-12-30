<!--tauceti-status:v1 {"roadmap":"CompactQuantumMetricSpaces","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the C*-state dictionary, Kadison's affine representation E → Aff_c(S(E)), and the state-space maps and order quotients of 0.5","state":"partial"},{"id":"Layer 1","remaining":"criterion direction (a) ⟹ (b) via Arzelà–Ascoli, the finite metric, uniformity, compactness and separability of 1.5, and the counterexamples of 1.6","state":"partial"},{"id":"Layer 2","remaining":"the closure L̄ as a seminorm, complete closed presentation, graph norm, metrics on convex sets, Lipschitz maps and quotients","state":"partial"},{"id":"Layer 3","remaining":"the classical closed Lip-norm, states as probability measures with W1, pushforward, and commutator seminorms of spectral triples","state":"partial"},{"id":"Layer 4","remaining":"the ergodic supplier, the ergodic closed Lip-norm theorem, central kernels and finite approximation, derivative seminorms","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"a00d3585e0ebcf08a0d9e6e089455e8cf515b2cf79d520d2dd21f892d5d96523","roadmap":"CompactQuantumMetricSpaces","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: CompactQuantumMetricSpaces

This file documents the status of the CompactQuantumMetricSpaces roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0 is proved, and so are Sections 1.1–1.3 of Layer 1. Rieffel's Lip-norm criterion now holds in every direction except (a) ⟹ (b), and full-state recovery for lower semicontinuous seminorms has opened Layer 2. Layers 3 and 4 have only their first sections. No concrete seminorm has yet been shown to be a Lip-norm, and Layers 5 and 6 have not begun.

### Named results

- **Rieffel's Lip-norm criterion, (b) ⟺ (c) and (b) ⟹ (a).** Total boundedness of the quotient unit ball is [equivalent](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/LipNorm.html#TauCeti.ExtendedLipschitzSeminorm.isLipNorm_iff_totallyBounded_centeredUnitBall) to total boundedness of the centered unit ball at any state. For a Lip-norm, the state metric has finite diameter and [induces the weak-star topology](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/LipNorm.html#TauCeti.ExtendedLipschitzSeminorm.IsLipNorm.stateEMetricSpace_toTopologicalSpace_eq), with the two notions of convergence agreeing along arbitrary filters.
- **Full-state recovery** — a lower semicontinuous extended Lipschitz seminorm is the supremum of |φ(a) − ψ(a)| / ρ(φ, ψ) over pairs of states, and lower semicontinuity is exactly the condition for this recovery. This is Rieffel's Theorem 4.1 ([`iSup_edist_div_stateEDist_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/Recovery.html#TauCeti.ExtendedLipschitzSeminorm.iSup_edist_div_stateEDist_eq)).
- **The dual-ball identity** — the functionals that vanish at the order unit and have norm at most two are exactly the differences of two states. This is Rieffel's Lemma 2.1 ([`stateSpace_sub_stateSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/ScalarQuotient.html#TauCeti.IsOrderUnitNorm.stateSpace_sub_stateSpace)).
- **The radius identity** — the state space has diameter twice the supremum of ‖q(a)‖ over the Lip-unit ball ([`ediam_eq_two_mul_iSup_enorm_quotient_mk`](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/Radius.html#TauCeti.ExtendedLipschitzSeminorm.ediam_eq_two_mul_iSup_enorm_quotient_mk)).
- **Kadison's norm formula** — the norm of an order-unit space is the supremum of |φ(a)| over its states ([`norm_eq_iSup_states`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/StateSpace/Basic.html#TauCeti.IsOrderUnitNorm.norm_eq_iSup_states)).

### Notable definitions and infrastructure

- [`IsOrderUnitNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/OrderUnit.html#TauCeti.IsOrderUnitNorm) is the hypothesis behind every theorem. It is built from any Archimedean order unit, verified for ℝ, C(K, ℝ) and [self-adjoint parts of C*-algebras](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/OrderUnit.html#TauCeti.isOrderUnitNorm_selfAdjoint_one), and stable under subspaces, products and [norm completion](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/StateSpace/Completion.html#TauCeti.IsOrderUnitNorm.completion).
- [`ExtendedLipschitzSeminorm`](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/ExtendedLipschitzSeminorm.html#TauCeti.ExtendedLipschitzSeminorm) and its [state distance](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/StateEDist.html#TauCeti.ExtendedLipschitzSeminorm.stateEDist) take values in [0, ∞] and have dense finite domains. The distance is packaged as an [extended metric on the state space](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/Topology.html#TauCeti.ExtendedLipschitzSeminorm.stateEMetricSpace).
- [`IsLipNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/LipNorm.html#TauCeti.ExtendedLipschitzSeminorm.IsLipNorm) and [`IsClosedLipNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/ClosedLipNorm.html#TauCeti.ExtendedLipschitzSeminorm.IsClosedLipNorm) are the predicates that Layers 2–6 will carry. The norm closure of a sublevel set is [described by state inequalities](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/Recovery.html#TauCeti.ExtendedLipschitzSeminorm.mem_closure_setOf_le_iff_forall_mem_stateSpace), which is the ingredient the closure L̄ of Section 2.1 needs.

### Roadmap coverage

- **Layer 0 is partial.** Sections 0.1–0.4 are done, including the completion. Three things are missing: the dictionary between complex states of a C*-algebra and states of its self-adjoint part, Kadison's affine representation E → Aff_c(S(E)), and Section 0.5 beyond the pullback of states, meaning the induced maps on state spaces and the order quotients.
- **Layer 1 is partial.** Sections 1.1–1.3 are done. Section 1.4 lacks only (a) ⟹ (b). Section 1.5 has finite diameter, the weak-star topology and filter convergence, but not the finite metric, its uniformity, completeness and compactness, or separability. Section 1.6 is open.
- **Layer 2 is partial.** It has closed Lip-norms, compactness of their quotient unit ball and full-state recovery (2.2). The closure L̄ as a seminorm, the complete closed presentation, the graph norm and Sections 2.3–2.5 are open.
- **Layers 3 and 4 are partial.** Section 3.1 is done, and 3.2 has density of Lipschitz functions. Section 4.1, the action seminorm with its dense Lipschitz subalgebra, is done. The rest of both layers is untouched.
- **Layers 5 and 6 are untouched.**

## The frontier

- **The converse of the criterion (1.4–1.5).** The step (a) ⟹ (b) embeds the centered ball into C(S(E), ℝ) as 1-Lipschitz functions and applies Arzelà–Ascoli. Section 1.5 also still needs the finite metric, its uniformity, compactness of (S(E), ρ) and separability of E.
- **The classical Lip-norm (3.2).** With (b) ⟺ (c) in place, showing that the Lipschitz constant is a closed Lip-norm on C(X, ℝ) reduces to total boundedness of a centered ball. Identifying states with probability measures and ρ with W₁ (3.3) is still open.
- **Closure and the complete closed presentation (2.1).** The closure of sublevel sets is now characterized by states, but L̄ has not been packaged as a seminorm. Its kernel under finite radius, its extension to the completion, uniqueness of the presentation and the graph norm are all still to do.
- **The ergodic closed Lip-norm theorem (4.2–4.3).** It needs the compact ergodic supplier from VonNeumannAlgebras V8 and compactness of the averaging operators. The criterion direction (b) ⟹ (a) it uses is now available.
- **The rest of Layer 0.** This is the C*-state dictionary, Kadison's affine representation and the order quotients of 0.5. Lipschitz maps (2.4) and quotients (2.5) wait on these.
