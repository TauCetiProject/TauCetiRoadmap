<!--tauceti-status:v1 {"roadmap":"CompactQuantumMetricSpaces","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"norm completion, the C*-state dictionary, Kadison's affine representation and the order quotients of 0.5","state":"partial"},{"id":"Layer 1","remaining":"the Lip-norm criterion equivalences (a)–(c), the metric, uniformity and separability of 1.5, and the counterexamples of 1.6","state":"partial"},{"id":"Layer 2","remaining":"closure L̄, complete closed presentation, graph norm, full-state recovery, metrics on convex sets, Lipschitz maps and quotients","state":"partial"},{"id":"Layer 3","remaining":"the classical closed Lip-norm, states as probability measures with W1, pushforward, and commutator seminorms of spectral triples","state":"partial"},{"id":"Layer 4","remaining":"the ergodic supplier, the ergodic closed Lip-norm theorem, central kernels and finite approximation, derivative seminorms","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"cf2a4d46bc7d9f1be2d01e45ef051bcc9a32793199432a57a6a9d7702412dca3","roadmap":"CompactQuantumMetricSpaces","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: CompactQuantumMetricSpaces

This file documents the status of the CompactQuantumMetricSpaces roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0's state-space theory and Sections 1.1–1.3 of Layer 1 are proved: order-unit norms, states, the dual-ball identity, extended Lipschitz seminorms, the state distance and the radius identity. Lip-norms and closed Lip-norms are now defined, but Rieffel's criterion is not proved, so no seminorm has yet been shown to be a Lip-norm. Layers 2, 3 and 4 have begun, and Layers 5 and 6 have not.

### Named results

- **Kadison's norm formula**: the norm of an order-unit space is the supremum of |φ(a)| over its states. Together with weak-star compactness and the fact that states detect order, it gives the dual picture everything else rests on ([`norm_eq_iSup_states`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/StateSpace/Basic.html#TauCeti.IsOrderUnitNorm.norm_eq_iSup_states)).
- **The dual-ball identity**: the functionals that vanish at the order unit and have norm at most two are exactly the differences of two states. This is Rieffel's Lemma 2.1, behind every later metric bound ([`stateSpace_sub_stateSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/ScalarQuotient.html#TauCeti.IsOrderUnitNorm.stateSpace_sub_stateSpace)).
- **The radius identity**: the state space has diameter twice the supremum of ‖q(a)‖ over the Lip-unit ball. Its finite-bound form and its radius-zero case are proved too ([`ediam_eq_two_mul_iSup_enorm_quotient_mk`](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/Radius.html#TauCeti.ExtendedLipschitzSeminorm.ediam_eq_two_mul_iSup_enorm_quotient_mk)).
- **Density of Lipschitz functions**: on a compact metric space the Lipschitz functions are norm dense in C(X), by Stone–Weierstrass. This is the dense-domain half of the classical Lip-norm ([`lipschitzStarSubalgebra_topologicalClosure`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/Lipschitz.html#TauCeti.lipschitzStarSubalgebra_topologicalClosure)).
- **Density of Lipschitz elements for compact actions**: when a compact group with a continuous length function acts on a C*-algebra, the elements of finite action seminorm form a norm-dense star subalgebra ([`dense_lipStarSubalgebra`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/LipschitzSeminorm.html#TauCeti.CStarAction.dense_lipStarSubalgebra)).

### Notable definitions and infrastructure

- [`IsOrderUnitNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/OrderUnit.html#TauCeti.IsOrderUnitNorm) is the hypothesis every later theorem is stated under. It is constructed from any Archimedean order unit and verified for ℝ, for C(K, ℝ) and for [self-adjoint parts of C*-algebras](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/OrderUnit.html#TauCeti.isOrderUnitNorm_selfAdjoint_one).
- [`ExtendedLipschitzSeminorm`](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/ExtendedLipschitzSeminorm.html#TauCeti.ExtendedLipschitzSeminorm) and its [state distance](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/StateEDist.html#TauCeti.ExtendedLipschitzSeminorm.stateEDist) take values in [0, ∞] and support finite domains, pullbacks, maxima, rescaling and restriction to unital submodules. The distance is packaged as an [extended metric on the state space](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/Topology.html#TauCeti.ExtendedLipschitzSeminorm.stateEMetricSpace) whose topology is finer than the weak-star topology.
- [`IsLipNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/LipNorm.html#TauCeti.ExtendedLipschitzSeminorm.IsLipNorm) and [`IsClosedLipNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/ClosedLipNorm.html#TauCeti.ExtendedLipschitzSeminorm.IsClosedLipNorm) are the predicates that every Layer 2–6 statement will carry. A Lip-norm has a totally bounded quotient unit ball. A closed Lip-norm is a lower semicontinuous Lip-norm, equivalently one with norm-closed sublevel sets, and its quotient unit ball is [compact](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/ClosedLipNorm.html#TauCeti.ExtendedLipschitzSeminorm.IsClosedLipNorm.isCompact_image_setOf_le_one) when the space is complete.

### Roadmap coverage

- **Layer 0 is partial.** Sections 0.1–0.4 are essentially done: the order-unit norm with its examples, positive maps, states and their compactness and separation, and the dual-ball identity. Still missing are the norm completion, the dictionary with complex states of a C*-algebra, Kadison's affine representation E → Aff_c(S(E)), and the order quotients of 0.5.
- **Layer 1 is partial.** Sections 1.1–1.3 are done. Section 1.4 has the definition of a Lip-norm, and only one direction of the criterion is proved: convergence in state distance implies weak-star convergence. Sections 1.5 and 1.6 are open.
- **Layer 2 is partial.** It has only the definition of a closed Lip-norm, its characterisations and the compactness of its quotient unit ball.
- **Layers 3 and 4 are partial.** Section 3.1 is done, and 3.2 has density and lower semicontinuity. Section 4.1, the action seminorm, is done. The rest of both layers is untouched.
- **Layers 5 and 6 are untouched.**

## The frontier

- **The Lip-norm criterion (1.4–1.5).** Lip-norms are now defined as condition (b). What remains is to prove (b) ⟺ (c), that the centered ball is totally bounded, and (b) ⟺ (a), that the state distance is finite and induces the weak-star topology; the step from (a) to (c) needs Arzelà–Ascoli. After that come the metric, the uniformity and separability. Every Lip-norm conclusion in Layers 3 and 4 waits on this.
- **Closure and full-state recovery (2.1–2.2).** This means the closure L̄ of a Lipschitz seminorm, the complete closed presentation and its uniqueness, and the graph norm. It also means recovering L from the state distance by the bipolar theorem, which runs through the dual-ball identity that is already available.
- **The classical Lip-norm and W₁ (3.2–3.3).** The closed Lip-norm on C(X, ℝ) needs the criterion. Identifying states with probability measures and the state distance with W₁ is still open.
- **The ergodic closed Lip-norm theorem (4.2–4.3).** It needs the compact ergodic supplier from VonNeumannAlgebras V8, compactness of the averaging operators, and the criterion.
- **The rest of Layer 0.** This is Kadison's affine representation and the order quotients by compact convex subsets of the state space, which Sections 2.3 and 2.5 use.
