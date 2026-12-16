<!--tauceti-status:v1 {"roadmap":"HyperbolicDynamicsAndThermodynamicFormalism","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"flow distances d_t, the two-sided sets Γ_ε, entropy-expansiveness (§1.2), and §1.3's consequences of flow expansivity","state":"partial"},{"id":"Layer 2","remaining":"comparison with ClassicalErgodicTheory's specification; the two-sided full shift, irrational rotation and non-mixing flow checks","state":"partial"},{"id":"Layer 3","remaining":"partition formula and upper semicontinuity of measure entropy for expansive flows","state":"untouched"},{"id":"Layer 4","remaining":"equilibrium states of time-t maps and rescaled flows; flow coboundaries","state":"partial"},{"id":"Layer 5","remaining":"lower Gibbs bounds for flows; Bowen's criterion for maps and flows with weak specification","state":"untouched"},{"id":"Layer 6","remaining":"dense periodic points under forward transitivity; spectral decomposition, Bowen property, and the flow sections beyond the definition (§§6.3–6.8)","state":"partial"},{"id":"Layer 7","remaining":"adapted metrics (§7.6); continuity of the flow splitting; sufficiency of the eigenvalue criterion","state":"partial"},{"id":"Layer 8","remaining":"the Hadamard–Perron theorem itself (only cone and rate estimates exist); §§8.2–8.7","state":"partial"},{"id":"Layer 9","remaining":"toral automorphisms as Anosov diffeomorphisms; suspension flows; geodesic flows in negative curvature","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"fcd83a71f07e8fbb4aef2b08d2590dc666965e196b620c3245ad6fea6d6f599b","roadmap":"HyperbolicDynamicsAndThermodynamicFormalism","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: HyperbolicDynamicsAndThermodynamicFormalism

This file documents the status of the HyperbolicDynamicsAndThermodynamicFormalism roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two areas are nearly complete: abstract hyperbolic dynamics for homeomorphisms (§§6.1–6.2: bracket, expansivity, shadowing and closing) and the linear theory of hyperbolic sets (Layer 7). Layer 2 lacks only a comparison and a few checks. The uniqueness theory has not begun: Bowen's criterion, the Bowen–Ruelle theorem and the SRB theorem are all open.

### Named results

- **The shadowing lemma.** For a homeomorphism of a compact space with hyperbolic local product structure, every bi-infinite α-pseudo-orbit is β-shadowed by a true orbit. That orbit is unique below the expansivity scale ([`existsUnique_forall_dist_zpow_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct/Shadowing.html#Homeomorph.HasHyperbolicLocalProductStructure.existsUnique_forall_dist_zpow_le)).
- **The closing lemma.** If a point comes back η-close to itself after m steps, a point of period m ε-shadows its orbit over those m steps ([`exists_isPeriodicPt_forall_dist_iterate_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct/Shadowing.html#Homeomorph.HasHyperbolicLocalProductStructure.exists_isPeriodicPt_forall_dist_iterate_le)).
- **Metric independence of hyperbolicity.** A set that is hyperbolic for one continuous Riemannian metric is hyperbolic for any other, with the same splitting and rate. This holds for diffeomorphisms ([`IsHyperbolicSet.of_riemannianMetric`](https://taucetiproject.org/docs/TauCeti/Dynamics/HyperbolicSet/MetricChange.html#TauCeti.IsHyperbolicSet.of_riemannianMetric)) and for flows.
- **Dynamical characterisation of a flow's stable bundle.** A tangent vector lies in E^s exactly when its forward derivative orbit tends to zero, so any two hyperbolic splittings of a flow coincide ([`mem_stable_iff_tendsto_norm_mfderiv`](https://taucetiproject.org/docs/TauCeti/Dynamics/HyperbolicSet/Flow/Uniqueness.html#TauCeti.FlowHyperbolicSplitting.mem_stable_iff_tendsto_norm_mfderiv)).
- **Mixing of a flow is mixing of its time-t maps.** A real flow is topologically mixing exactly when its time-t map is, for any one t > 0 ([`isTopologicallyMixing_iff_apply`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/TopologicalMixing.html#Flow.isTopologicallyMixing_iff_apply)).

### Notable definitions and infrastructure

- **Hyperbolic local product structure** ([`HasHyperbolicLocalProductStructure`](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct.html#Homeomorph.HasHyperbolicLocalProductStructure)). These are Bowen's axioms (A2)–(A3). Shadowing, closing and expansivity are derived from them. The flow version ([`HasFlowHyperbolicLocalProductStructure`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/LocalProduct.html#TauCeti.HasFlowHyperbolicLocalProductStructure)) is defined and gives a unique time shift and bracket point.
- **Weak specification** ([`HasWeakSpecification`](https://taucetiproject.org/docs/TauCeti/Dynamics/Specification/Basic.html#TauCeti.HasWeakSpecification)). This is the hypothesis of Bowen's criterion in Layer 5, stated for maps and flows. It is implied by strong specification, it gives forward transitivity ([`isTopologicallyTransitive_fromIter`](https://taucetiproject.org/docs/TauCeti/Dynamics/Specification/Basic.html#TauCeti.HasWeakSpecification.isTopologicallyTransitive_fromIter)), and it passes along uniformly continuous surjective semiconjugacies.
- **Hyperbolic sets of diffeomorphisms** ([`IsHyperbolicSet`](https://taucetiproject.org/docs/TauCeti/Dynamics/HyperbolicSet/Basic.html#TauCeti.IsHyperbolicSet)). Continuity of the splitting is a theorem, not an axiom; the cat map on ℝ² is a worked example.

### Roadmap coverage

- **Layer 6 is partial.** §6.1 is done. §6.2 is done except for density of periodic points under forward transitivity. §6.5 has its definition and the unique bracket. §§6.3, 6.4 and 6.6–6.8 have not appeared. A Hölder-to-Bowen criterion from geometric tracking exists ([`hasBowenProperty_of_geometric_tracking`](https://taucetiproject.org/docs/TauCeti/Dynamics/BirkhoffSum/BowenProperty.html#HolderWith.hasBowenProperty_of_geometric_tracking)) but has not been applied to local product structure.
- **Layer 7 is partial.** §§7.3 and 7.7 and the flow half of §7.4 are done, and so is §7.5 for diffeomorphisms. For flows only closedness of E^s and E^u is in. Nothing from §7.6 has appeared. For hyperbolic fixed points, only the necessary direction of the eigenvalue criterion is in: an eigenvalue ±1, or a rotation block, rules out hyperbolicity.
- **Layer 2 is partial.** §2.1 has its whole API. In §2.2, strong ⇒ weak, transitivity and invariance under semiconjugacy (and so under conjugacy) are in. The comparison with ClassicalErgodicTheory's specification is not.
- **Layers 1, 4 and 8 are partial.**
  - Layer 1 has map dynamical distances identified with Bowen balls ([`dynamicalDistance`](https://taucetiproject.org/docs/TauCeti/Dynamics/TopologicalEntropy/DynamicalDistance.html#TauCeti.dynamicalDistance)).
  - Layer 4 has the two pressure-rescaling statements, for time-t maps and for time changes ([`flowTopologicalPressure_timeChange`](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Flow/TimeChange.html#TauCeti.flowTopologicalPressure_timeChange)).
  - Layer 8 has only the cone and rate estimates behind Hadamard–Perron.
- **Untouched:** Layers 3, 5, 9, 10 and 11. Searches found none of their milestones.

## The frontier

- **Density of periodic points (§6.2).** Show that forward transitivity with hyperbolic local product structure gives dense periodic points (Axiom A*). The closing lemma is in place, so what remains is the Baire argument for returns.
- **Spectral decomposition and specification (§6.3), then Bowen property (§6.4).** §6.4 mainly needs the bracket estimate fed into the existing geometric-tracking criterion.
- **Adapted metrics and flow continuity (§§7.5–7.6).** Still missing: the adapted norm, extended from Λ to M; closedness of E^s ⊕ ℝX and E^u ⊕ ℝX; and, for flows, locally constant dimensions and bounded projections.
- **Hyperbolic toral automorphisms (§§7.1, 9.1).** Still missing: the converse eigenvalue criterion, which builds the splitting from generalised eigenspaces, and f_A as an Anosov diffeomorphism. That hyperbolic toral automorphisms are expansive is already in ([`exists_isExpansive_toralAutomorphism`](https://taucetiproject.org/docs/TauCeti/Dynamics/Expansive/Toral.html#TauCeti.exists_isExpansive_toralAutomorphism)).
- **Bowen's criterion (§5.2).** This is the first summit. Its hypotheses (expansivity, weak specification, the Bowen property) are all defined, but the uniqueness argument and the Gibbs bounds are not in the tree. ClassicalErgodicTheory's `HasSpecification`, needed for the §2.2 comparison, does not appear in the tree.
