<!--tauceti-status:v1 {"roadmap":"CompactQuantumMetricSpaces","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"norm completion, the C*-state dictionary, Kadison's affine representation and the order quotients of 0.5","state":"partial"},{"id":"Layer 1","remaining":"the Lip-norm criterion (IsLipNorm), the metric, uniformity and separability, and the counterexamples of 1.6","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the classical closed Lip-norm, states as probability measures with W1, pushforward, and commutator seminorms of spectral triples","state":"partial"},{"id":"Layer 4","remaining":"the ergodic supplier, the ergodic closed Lip-norm theorem, central kernels and finite approximation, derivative seminorms","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"0fc0d7a7b188e160f0eed7abec576213a04a531da99c35189d1b1f26b78bccdc","roadmap":"CompactQuantumMetricSpaces","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: CompactQuantumMetricSpaces

This file documents the status of the CompactQuantumMetricSpaces roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0's state-space theory and the first half of Layer 1 are proved: extended Lipschitz seminorms, the state distance and the radius identity. Layers 3 and 4 have their opening sections. No Lip-norm is certified yet, because the Lip-norm criterion is missing, and Layers 2, 5 and 6 have not begun.

### Named results

- **Kadison's norm formula**: the norm of an order-unit space is the supremum of |φ(a)| over its states. With weak-star compactness and order detection, it gives the dual picture on which everything else rests ([`norm_eq_iSup_states`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/StateSpace.html#TauCeti.IsOrderUnitNorm.norm_eq_iSup_states)).
- **The dual-ball identity**: the functionals that vanish at the order unit and have norm at most two are exactly the differences of two states. This is Rieffel's Lemma 2.1, behind every later metric bound ([`stateSpace_sub_stateSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/ScalarQuotient.html#TauCeti.IsOrderUnitNorm.stateSpace_sub_stateSpace)).
- **The radius identity**: the state space has diameter twice the supremum of ‖q(a)‖ over the Lip-unit ball. Its finite-bound form and the radius-zero case (radius zero exactly when E = ℝe) are proved too ([`ediam_eq_two_mul_iSup_enorm_quotient_mk`](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/Radius.html#TauCeti.ExtendedLipschitzSeminorm.ediam_eq_two_mul_iSup_enorm_quotient_mk)).
- **Density of Lipschitz functions**: on a compact metric space, the Lipschitz functions are norm dense in C(X), by Stone–Weierstrass. This is the dense-domain half of the classical Lip-norm ([`lipschitzStarSubalgebra_topologicalClosure`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/Lipschitz.html#TauCeti.lipschitzStarSubalgebra_topologicalClosure)).
- **Density of Lipschitz elements for compact actions**: for a compact group with a continuous length function acting on a C*-algebra, the elements of finite action seminorm form a norm-dense star subalgebra ([`dense_lipStarSubalgebra`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/LipschitzSeminorm.html#TauCeti.CStarAction.dense_lipStarSubalgebra)).

### Notable definitions and infrastructure

- [`IsOrderUnitNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/OrderUnit.html#TauCeti.IsOrderUnitNorm) is the hypothesis every later theorem is stated under. It is constructed from any Archimedean order unit and verified for ℝ, for C(K, ℝ) and for [self-adjoint parts of C*-algebras](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/OrderUnit.html#TauCeti.isOrderUnitNorm_selfAdjoint_one).
- [`ExtendedLipschitzSeminorm`](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/ExtendedLipschitzSeminorm.html#TauCeti.ExtendedLipschitzSeminorm) and its [state distance](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/StateEDist.html#TauCeti.ExtendedLipschitzSeminorm.stateEDist) are valued in [0, ∞] and come with finite domains, pullbacks, maxima and rescaling. The state distance is packaged as an [extended metric on the state space](https://taucetiproject.org/docs/TauCeti/Analysis/QuantumMetric/Topology.html#TauCeti.ExtendedLipschitzSeminorm.stateEMetricSpace) whose topology is finer than weak-star.
- The [action seminorm](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/LipschitzSeminorm.html#TauCeti.CStarAction.actionLip) is defined on the whole algebra. It satisfies the Leibniz inequality and the inverse estimate, has norm-closed sublevel sets and vanishes exactly on the fixed points, which is what the ergodic closed Lip-norm theorem consumes.

### Roadmap coverage

- **Layer 0 is partial.** Sections 0.1 through 0.4 are essentially done. That covers the order-unit norm with subspaces and products and the C*-algebra, ℝ and C(K, ℝ) examples. It covers positive maps, which are bounded with ‖T‖ = ‖T(e)‖ and contractive when unital. It covers states: their existence, Hahn–Banach extension and pullback, compactness, convexity, and separation of order and norm. And it covers the quotient-norm formula and the dual-ball identity. Still missing are the norm completion, the dictionary with complex states of a C*-algebra, Kadison's affine representation E → Aff_c(S(E)) with its dual K ≅ S(Aff_c(K)), and the order quotients of 0.5.
- **Layer 1 is partial.** Sections 1.1–1.3 are done. Of 1.4–1.6, only one implication is proved: convergence in state distance gives weak-star convergence.
- **Layer 3 is partial.** Section 3.1 is done, using the Hölder seminorm of exponent one as the classical Lipschitz constant. Section 3.2 has density and lower semicontinuity but not the closed Lip-norm conclusion or the strong inverse law. Sections 3.3–3.6 are untouched.
- **Layer 4 is partial.** Section 4.1 is done; 4.2–4.6 are untouched.
- **Layers 2, 5 and 6 are untouched.**

## The frontier

- **The Lip-norm criterion (1.4–1.5).** What remains is `IsLipNorm` and the equivalence of three conditions: the state distance metrizes the weak-star topology, the quotient Lip-unit ball is totally bounded, and a centered ball is totally bounded. The step from (a) to (c) needs Arzelà–Ascoli. Every Lip-norm conclusion in Layers 3 and 4 waits on this.
- **Closure and full-state recovery (2.1–2.2).** This covers the closure of a Lipschitz seminorm and the recovery of L from the state distance by the bipolar theorem, which runs through the dual-ball identity that is now available.
- **The classical Lip-norm and W₁ (3.2–3.3).** Density and lower semicontinuity are done. The closed Lip-norm needs the criterion. Identifying states with probability measures by Riesz–Markov–Kakutani and the state distance with W₁ by Kantorovich–Rubinstein duality are both still open.
- **The ergodic closed Lip-norm theorem (4.2–4.3).** This needs the compact ergodic supplier from VonNeumannAlgebras V8, compactness of the averaging operators, and the criterion.
- **The rest of Layer 0.** That means Kadison's affine representation and the order quotients by compact convex sets of the state space, which 2.3 and 2.5 consume.
