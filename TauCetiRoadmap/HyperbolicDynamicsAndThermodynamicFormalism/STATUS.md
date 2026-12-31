<!--tauceti-status:v1 {"roadmap":"HyperbolicDynamicsAndThermodynamicFormalism","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: entropy-expansiveness of time-t maps for d_|t| and almost expansiveness of invariant measures","state":"partial"},{"id":"Layer 2","remaining":"comparison with ClassicalErgodicTheory's specification; irrational rotation check","state":"partial"},{"id":"Layer 3","remaining":"partition formula and upper semicontinuity of measure entropy for expansive flows","state":"untouched"},{"id":"Layer 4","remaining":"equilibrium states of time-t maps (t ≠ 1) and of rescaled flows","state":"partial"},{"id":"Layer 5","remaining":"uniqueness and ergodicity in Bowen's theorem for maps (§5.2); Bowen's criterion for flows (§5.3)","state":"partial"},{"id":"Layer 6","remaining":"uniqueness corollaries (§6.8); global strong and weak stable sets of flows (§6.9)","state":"partial"},{"id":"Layer 7","remaining":"§§7.8–7.12: invariant splittings, uniform contraction, dominated splittings, cone fields, partial hyperbolicity","state":"partial"},{"id":"Layer 8","remaining":"§§8.2–8.16, starting with local stable and unstable manifolds of hyperbolic sets","state":"partial"},{"id":"Layer 9","remaining":"variable time changes and roofs (§9.2b–c); geodesic flows (§9.3); local stable sets of toral automorphisms","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"1ab3397aec0dabe47e166be1e7d2dde81d446d5262b8e7732a60de2a85744414","roadmap":"HyperbolicDynamicsAndThermodynamicFormalism","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: HyperbolicDynamicsAndThermodynamicFormalism

This file documents the status of the HyperbolicDynamicsAndThermodynamicFormalism roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Bowen's abstract hyperbolic dynamics (Layer 6) is done for maps and flows except the uniqueness corollaries and global stable sets of flows. The linear theory of hyperbolic sets is done through §7.7, and Hadamard–Perron is in C¹ form. The uniqueness theory is open: only the existence half of Bowen's criterion is in, and the Bowen–Ruelle and SRB layers have not begun.

### Named results

- **Bowen's spectral decomposition and specification** — a homeomorphism of a compact metric space with hyperbolic local product structure and dense periodic points splits into finitely many closed pieces, permuted cyclically, on which the return maps are mixing ([`exists_isSpectralDecomposition`](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct/SpectralDecomposition.html#Homeomorph.HasHyperbolicLocalProductStructure.exists_isSpectralDecomposition)). On a mixing system, a single periodic point shadows any well-spaced orbit segments ([`exists_isPeriodicPt_forall_dist_zpow_lt`](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct/Specification.html#Homeomorph.HasHyperbolicLocalProductStructure.exists_isPeriodicPt_forall_dist_zpow_lt)).
- **The closing lemma, for maps and flows** — a near-return is shadowed by a periodic orbit. For homeomorphisms it comes with unique shadowing of pseudo-orbits ([`existsUnique_forall_dist_zpow_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct/Shadowing.html#Homeomorph.HasHyperbolicLocalProductStructure.existsUnique_forall_dist_zpow_le)); for flows the period of the closing orbit is within ε of the return time ([`exists_mem_periods_forall_dist_apply_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/LocalProduct/Closing.html#TauCeti.HasFlowHyperbolicLocalProductStructure.exists_mem_periods_forall_dist_apply_le)).
- **Hölder potentials have the Bowen property** — Birkhoff sums, or orbit integrals, along close orbit segments differ by a bounded amount, for [homeomorphisms](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct/BowenProperty.html#Homeomorph.HasHyperbolicLocalProductStructure.hasBowenProperty) and [flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/LocalProduct/BowenProperty.html#TauCeti.HasFlowHyperbolicLocalProductStructure.hasFlowBowenProperty) with hyperbolic local product structure.
- **The Hadamard–Perron theorem for sequences** — C¹ perturbations of split linear maps have a unique invariant family of C¹ unstable graphs through 0, with slope below γ, characterised by backward exponential decay ([`exists_isHadamardPerronFamily`](https://taucetiproject.org/docs/TauCeti/Dynamics/HadamardPerron/OrthogonalSum.html#TauCeti.HadamardPerron.exists_isHadamardPerronFamily)).
- **Hyperbolic toral automorphisms are Anosov** — an invertible integer matrix acts on the torus as an Anosov diffeomorphism, for any continuous metric, exactly when it has no eigenvalue of modulus 1 ([`isAnosov_constSmul_iff`](https://taucetiproject.org/docs/TauCeti/Dynamics/HyperbolicSet/Toral.html#TauCeti.isAnosov_constSmul_iff)).

### Notable definitions and infrastructure

- **Hyperbolic local product structure**, for [homeomorphisms](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct.html#Homeomorph.HasHyperbolicLocalProductStructure) and for [flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/LocalProduct.html#TauCeti.HasFlowHyperbolicLocalProductStructure): Bowen's axioms, from which all of Layer 6 is derived.
- **Weak specification** ([`HasWeakSpecification`](https://taucetiproject.org/docs/TauCeti/Dynamics/Specification/Basic.html#TauCeti.HasWeakSpecification)), the hypothesis of Bowen's criterion, which transitive hyperbolic systems have. For expansive homeomorphisms it already gives a Gibbs equilibrium state for every potential with the Bowen property ([`exists_isGibbsMeasure_isEquilibriumState`](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Gibbs/Specification.html#TauCeti.IsExpansive.exists_isGibbsMeasure_isEquilibriumState)).
- **The flow Bowen property** ([`HasFlowBowenProperty`](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/BowenProperty.html#TauCeti.HasFlowBowenProperty)), invariant under reversal, constant time changes and coboundaries: with the lower Gibbs property of flows, the hypothesis and conclusion of §5.3.

### Roadmap coverage

- **Layer 6 is partial.** §§6.1–6.7 are done. §6.9 is done for maps, including stable sets of finite invariant sets and their description by local ones under local product structure; global stable sets of flows were not found. §6.8 waits on Layer 5.
- **Layer 7 is partial.** §§7.1–7.7 are done, including the converse eigenvalue criterion and adapted metrics for flows. Nothing was found for §§7.8–7.12.
- **Layer 8 is partial.** §8.1 is done, with a local λ-lemma at hyperbolic fixed points. §§8.2–8.16 have not begun.
- **Layers 1, 2, 4, 5 and 9 are partial.**
  - Layer 1 now has flow [dynamical distances](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/DynamicalDistance.html#Flow.dynamicalDistance) and two-sided Bowen balls. For expansive flows these balls are short orbit segments with zero entropy, and fixed points are isolated. Not found: entropy-expansiveness of time-t maps for d_|t| and almost expansiveness.
  - Layer 2 lacks the comparison with ClassicalErgodicTheory's specification and the irrational-rotation check.
  - Layer 4 has pressure rescaling and the invariance of pressure and [equilibrium states](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Flow/Equilibrium/Coboundary.html#Flow.isFlowEquilibriumState_add_coboundary_add_const_iff) under constants and coboundaries. Equilibrium states of time-t maps for t ≠ 1, and of rescaled flows, are missing.
  - Layer 5 has §5.1, and from §5.2 only the existence of a Gibbs equilibrium state.
  - Layer 9 has §9.1's Anosov property with its splitting and checks, and §9.2(a). Missing are §9.2(b–c) and §9.3, and §9.1's local stable sets, which wait on §8.2.
- **Untouched:** Layers 3, 10 and 11. Searches found none of their milestones.

## The frontier

- **Bowen's uniqueness theorem for maps (§5.2).** The Gibbs equilibrium state exists; what remains is its uniqueness, via absolute continuity of every equilibrium state, and its ergodicity. §6.8(a) would follow.
- **Bowen's criterion for flows (§5.3).** Its inputs are all in: expansivity, weak specification, the flow Bowen property and the lower Gibbs API. The uniqueness argument remains, then §6.8(b).
- **Local stable and unstable manifolds (§8.2).** With the C¹ Hadamard–Perron theorem and adapted metrics in, what remains is applying it in charts along orbits of a hyperbolic set.
- **Entropy of expansive flows (Layer 3).** The zero entropy of two-sided Bowen balls is in. Still needed: the partition formula for h_μ(g^1) and upper semicontinuity, which rely on ArithmeticDynamics' ergodic decomposition.
- **Global stable sets of flows (§6.9).** Strong and weak global stable sets of flows; only local ones and the rest-point case exist.
