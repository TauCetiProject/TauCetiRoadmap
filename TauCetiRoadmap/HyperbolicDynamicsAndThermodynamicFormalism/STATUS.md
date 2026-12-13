<!--tauceti-status:v1 {"roadmap":"HyperbolicDynamicsAndThermodynamicFormalism","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"strong implies weak specification, transitivity and conjugacy invariance of weak specification; remaining checks of 2.1 and 2.2","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","remaining":"equilibrium states of time-t maps and rescaled flows; flow coboundaries","state":"partial"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"shadowing, closing and periodic points (6.2); spectral decomposition, specification, Bowen property and the flow sections 6.3-6.8","state":"partial"},{"id":"Layer 7","remaining":"adapted metrics (7.6); continuity of the flow splitting; eigenvalue criterion for fixed points and periodic orbits","state":"partial"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"unassessed"},{"id":"Layer 11","state":"unassessed"}],"readme_sha":"86db5ff0bb86e66c8cc8f1e115395b01fb4ec1b5a764eb1c399d94bcc5af85ea","roadmap":"HyperbolicDynamicsAndThermodynamicFormalism","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: HyperbolicDynamicsAndThermodynamicFormalism

This file documents the status of the HyperbolicDynamicsAndThermodynamicFormalism roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the linear theory of hyperbolic sets (Layer 7) is in place; adapted metrics and the flow half of continuity are still missing. Topological mixing of flows (§2.1) has its full API. Weak specification (§2.2), abstract hyperbolic dynamics (Layer 6) and time rescaling of flows (Layer 4) are partial. None of the summit theorems has appeared in the supplied material: Bowen's uniqueness criterion, the Bowen–Ruelle theorem and the SRB theorem are all still open.

### Named results

- **Mixing of a flow is mixing of its time-t maps.** A real flow is topologically mixing exactly when its time-t map is, for any one t > 0 ([`isTopologicallyMixing_iff_apply`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/TopologicalMixing.html#Flow.isTopologicallyMixing_iff_apply)).
- **Metric independence of hyperbolicity.** A set that is hyperbolic for one continuous Riemannian metric is hyperbolic for any other, with the same splitting and rate. This holds for diffeomorphisms ([`IsHyperbolicSet.of_riemannianMetric`](https://taucetiproject.org/docs/TauCeti/Dynamics/HyperbolicSet/MetricChange.html#TauCeti.IsHyperbolicSet.of_riemannianMetric)) and for flows ([`IsFlowHyperbolicSet.of_riemannianMetric`](https://taucetiproject.org/docs/TauCeti/Dynamics/HyperbolicSet/MetricChange.html#TauCeti.IsFlowHyperbolicSet.of_riemannianMetric)).
- **Dynamical characterisation of a flow's stable bundle.** A tangent vector lies in E^s exactly when its forward derivative orbit tends to zero, so any two hyperbolic splittings of a flow coincide ([`mem_stable_iff_tendsto_norm_mfderiv`](https://taucetiproject.org/docs/TauCeti/Dynamics/HyperbolicSet/Flow/Uniqueness.html#TauCeti.FlowHyperbolicSplitting.mem_stable_iff_tendsto_norm_mfderiv)).
- **Expansivity from hyperbolic local product structure.** This is Bowen's Lemma 2.3: under axioms (A2) and (A3), two points whose orbits stay close at all integer times are equal ([`exists_isExpansive`](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct.html#Homeomorph.HasHyperbolicLocalProductStructure.exists_isExpansive)).
- **Pressure of time-t maps.** For t > 0, the time-t map of a flow, with the orbit integral F_t as its potential, has t times the flow's pressure ([`topologicalPressure_flow_of_pos`](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Flow/TimeChange.html#TauCeti.topologicalPressure_flow_of_pos)).

### Notable definitions and infrastructure

- **Hyperbolic sets of diffeomorphisms** ([`IsHyperbolicSet`](https://taucetiproject.org/docs/TauCeti/Dynamics/HyperbolicSet/Basic.html#TauCeti.IsHyperbolicSet)). The definition does not require the splitting to be continuous; continuity is proved as a theorem. For a linear automorphism, a supplied hyperbolic splitting can be packaged as data ([`hyperbolicSplittingSingletonZero`](https://taucetiproject.org/docs/TauCeti/Dynamics/HyperbolicSet/Linear.html#ContinuousLinearEquiv.hyperbolicSplittingSingletonZero)). diag(2, 1/2) and the cat map on ℝ² are worked examples.
- **Hyperbolic local product structure** ([`HasHyperbolicLocalProductStructure`](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct.html#Homeomorph.HasHyperbolicLocalProductStructure)). These are Bowen's axioms (A2) and (A3) for homeomorphisms of compact metric spaces. They are the interface through which Layers 7–8 are meant to reach the uniqueness theory of Layer 5.
- **Topological mixing of flows** ([`Flow.IsTopologicallyMixing`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/TopologicalMixing.html#Flow.IsTopologicallyMixing)). It comes with forward transitivity, conjugacy invariance and passage to factors. Layer 9's suspension flows are meant to fail it.

### Roadmap coverage

**Layer 7 is partial.**
- Done: §7.3, §7.7 and the flow half of §7.4.
- §7.1–7.2 have the definitions, restriction to subsets, C¹ conjugacy of flows and linear fixed points with a supplied splitting. The no-eigenvalue-of-modulus-1 criterion is missing.
- §7.5 is done for diffeomorphisms. For flows only closedness of E^s and E^u is in.
- Nothing from §7.6 has appeared.

**Layer 2 is partial.**
- §2.1 has its whole API, including the iterate criterion for continuous maps. Of its checks, only the periodic orbit has landed.
- §2.2 has the short-segment lemma for flows, the swap check and the one-sided full shift's strong specification. Strong ⇒ weak, transitivity and conjugacy invariance have not appeared in the supplied material.

**Layers 6 and 4 are partial.**
- Layer 6: §6.1 is essentially done, §6.2 has only expansivity, and §§6.3–6.8 have not appeared.
- Layer 4: the pressure-rescaling item is done, but equilibrium states and flow coboundaries are not.

**Not assessed.** The supplied material does not allow a judgement on Layers 1, 3, 5 and 8–11.

## The frontier

- **Adapted metrics (§7.6).** The adapted norm on Λ still has to be built by the series/integral construction and then extended to M by partitions of unity. The diffeomorphism-side continuity it needs is in place.
- **Continuity of the flow splitting (§7.5).** Still to prove for flows: closedness of E^s ⊕ ℝX and E^u ⊕ ℝX, local constancy of dimensions and bounded projections.
- **Hyperbolic fixed points and toral automorphisms (§§7.1, 9.1).** The criterion "Df_p has no eigenvalue of modulus 1" is still missing as an equivalence, including the construction of the splitting from generalised eigenspaces. Once it is in place, the linear cat map computations on ℝ² can be lifted to the Anosov automorphism of the torus.
- **Rest of weak specification (§2.2).** Still to prove: strong ⇒ weak, the comparison with ClassicalErgodicTheory's specification, transitivity from weak specification, and conjugacy invariance. The two-sided full shift and the irrational rotation are not yet covered either.
- **Shadowing and closing (§6.2).** Next come shadowing of pseudo-orbits, the closing lemma, and density of periodic points under forward transitivity. The bracket and expansivity they rest on are already in place.
