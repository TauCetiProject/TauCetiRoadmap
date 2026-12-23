<!--tauceti-status:v1 {"roadmap":"HyperbolicDynamicsAndThermodynamicFormalism","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"flow distances d_t, the two-sided sets Γ_ε, and §1.3's consequences of flow expansivity","state":"partial"},{"id":"Layer 2","remaining":"comparison with ClassicalErgodicTheory's specification; irrational rotation check","state":"partial"},{"id":"Layer 3","remaining":"partition formula and upper semicontinuity of measure entropy for expansive flows","state":"untouched"},{"id":"Layer 4","remaining":"equilibrium states of time-t maps, rescaled flows and coboundary perturbations","state":"partial"},{"id":"Layer 5","remaining":"Bowen's criterion for homeomorphisms (§5.2) and for flows (§5.3) under weak specification","state":"partial"},{"id":"Layer 6","remaining":"closing and dense periodic orbits for flows (§6.6), flow Bowen property (§6.7), uniqueness corollaries (§6.8), global stable sets (§6.9)","state":"partial"},{"id":"Layer 7","remaining":"adapted metrics for flows; converse eigenvalue criterion; §§7.8–7.12","state":"partial"},{"id":"Layer 8","remaining":"C¹ graphs in Hadamard–Perron; §§8.2–8.16","state":"partial"},{"id":"Layer 9","remaining":"toral automorphisms as Anosov diffeomorphisms; variable time changes and roofs (§9.2b–c); geodesic flows","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"1ab3397aec0dabe47e166be1e7d2dde81d446d5262b8e7732a60de2a85744414","roadmap":"HyperbolicDynamicsAndThermodynamicFormalism","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: HyperbolicDynamicsAndThermodynamicFormalism

This file documents the status of the HyperbolicDynamicsAndThermodynamicFormalism roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Bowen's abstract hyperbolic dynamics for homeomorphisms is done through §6.4. That covers shadowing, closing, Axiom A\*, spectral decomposition, specification and the Bowen property of Hölder potentials. The flow analogues are in up to expansivity, shadowing and weak specification, and the linear theory of hyperbolic sets is largely in. The uniqueness theory itself has not begun: Bowen's criterion, the Bowen–Ruelle theorem and the SRB theorem are all open.

### Named results

- **Bowen's spectral decomposition** — a homeomorphism of a compact metric space with hyperbolic local product structure and dense periodic points splits into finitely many closed pieces, permuted cyclically, on which the return maps are mixing ([`exists_isSpectralDecomposition`](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct/SpectralDecomposition.html#Homeomorph.HasHyperbolicLocalProductStructure.exists_isSpectralDecomposition)).
- **Bowen's specification property** — for such a map that is also mixing, any finite family of orbit segments with long enough gaps is shadowed by a single periodic point ([`exists_isPeriodicPt_forall_dist_zpow_lt`](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct/Specification.html#Homeomorph.HasHyperbolicLocalProductStructure.exists_isPeriodicPt_forall_dist_zpow_lt)). Transitive maps get weak specification from it, the hypothesis of Bowen's criterion.
- **Hölder potentials have the Bowen property** — under hyperbolic local product structure, Birkhoff sums of a Hölder potential along close orbit segments differ by a bounded amount ([`hasBowenProperty`](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct/BowenProperty.html#Homeomorph.HasHyperbolicLocalProductStructure.hasBowenProperty)).
- **The shadowing and closing lemmas** — every bi-infinite pseudo-orbit is shadowed by a true orbit, unique at small scales ([`existsUnique_forall_dist_zpow_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct/Shadowing.html#Homeomorph.HasHyperbolicLocalProductStructure.existsUnique_forall_dist_zpow_le)), and near-returns are shadowed by periodic points. Shadowing also holds for flows ([`exists_forall_int_dist_apply_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/LocalProduct/Shadowing.html#TauCeti.HasFlowHyperbolicLocalProductStructure.exists_forall_int_dist_apply_le)).
- **The Hadamard–Perron theorem for sequences, Lipschitz form** — perturbed split maps on complete spaces have a unique invariant family of Lipschitz unstable graphs, characterised by backward exponential decay ([`existsUnique_invariantGraphs`](https://taucetiproject.org/docs/TauCeti/Dynamics/HadamardPerron/InvariantFamily.html#TauCeti.HadamardPerron.existsUnique_invariantGraphs)).

### Notable definitions and infrastructure

- **Hyperbolic local product structure**, for [homeomorphisms](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct.html#Homeomorph.HasHyperbolicLocalProductStructure) and for [flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/LocalProduct.html#TauCeti.HasFlowHyperbolicLocalProductStructure). These are Bowen's axioms, from which all of Layer 6 is derived. The two-sided full shift is a verified instance.
- **Weak specification** ([`HasWeakSpecification`](https://taucetiproject.org/docs/TauCeti/Dynamics/Specification/Basic.html#TauCeti.HasWeakSpecification)). It is now derived both for transitive maps and for transitive flows with local product structure, so Bowen's criterion has inputs to apply to.
- **The lower Gibbs property of flows** ([`HasLowerGibbsProperty`](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Flow/LowerGibbs.html#Flow.HasLowerGibbsProperty)). It comes with the passage from large times to all times and to larger scales, positivity on open sets, and invariance under constants and coboundaries. This is the conclusion shape of §5.3.

### Roadmap coverage

- **Layer 6 is partial.** §§6.1–6.5 are done. §6.6 has expansivity, shadowing and weak specification, but not the closing lemma or density of periodic orbits for flows. Nothing was found for §§6.7–6.9: the flow Bowen property, the uniqueness corollaries, and global stable sets.
- **Layer 7 is partial.** §§7.3, 7.5 and 7.7 are done, as is §7.4 for flows. Adapted metrics (§7.6) are in for diffeomorphisms but not for flows. Missing are the converse eigenvalue criterion of §7.1 and all of §§7.8–7.12.
- **Layers 1, 2, 4, 5, 8 and 9 are partial.**
  - Layer 1 now has entropy-expansiveness (§1.2) with Bowen's finiteness theorem. It lacks flow distances d_t, the sets Γ_ε, and §1.3's consequences of flow expansivity.
  - Layer 2 lacks the comparison with ClassicalErgodicTheory's specification and the irrational-rotation check.
  - Layer 4 has pressure rescaling and coboundary invariance, but none of the equilibrium-state statements.
  - Layer 5 has §5.1 only.
  - Layer 8 has §8.1 in Lipschitz form and a local λ-lemma.
  - Layer 9 has §9.2(a): the [suspension of an Anosov diffeomorphism is an Anosov flow](https://taucetiproject.org/docs/TauCeti/Dynamics/HyperbolicSet/Flow/Suspension.html#TauCeti.SmoothMappingTorus.isAnosovFlow_flow_of_isAnosov) and is not mixing.
- **Untouched:** Layers 3, 10 and 11. Searches found none of their milestones.

## The frontier

- **Bowen's criterion for maps (§5.2).** Expansivity, weak specification and the Bowen property are all available, and transitive hyperbolic systems now supply them. What remains is the uniqueness argument itself: the weighted orbit averages, the Gibbs bounds, absolute continuity and ergodicity. §6.8(a) would then follow.
- **Closing for flows (§6.6).** What remains is the closing lemma with a period error and density of periodic orbits for transitive flows. Shadowing is already in.
- **Hölder potentials for flows (§6.7).** This needs the bracket estimate fed into the flow orbit integrals, as was done for maps.
- **C¹ Hadamard–Perron and local manifolds (§§8.1–8.2).** The graphs have to be C¹ with |Dφ_n| < γ, then applied along orbits of a hyperbolic set.
- **Hyperbolic toral automorphisms (§§7.1, 9.1).** Still missing: the converse eigenvalue criterion, and f_A as an Anosov diffeomorphism. Their expansivity is already in.
