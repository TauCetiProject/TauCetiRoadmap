<!--tauceti-status:v1 {"roadmap":"HyperbolicDynamicsAndThermodynamicFormalism","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"almost expansiveness of invariant measures of expansive flows (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"comparison with ClassicalErgodicTheory's specification; irrational rotation check","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Bowen's criterion for flows with weak specification (§5.3)","state":"partial"},{"id":"Layer 6","remaining":"unique equilibrium states for transitive hyperbolic maps and flows (§6.8)","state":"partial"},{"id":"Layer 7","remaining":"§§7.8–7.12: invariant splittings, uniform contraction, dominated splittings, cone fields, partial hyperbolicity","state":"partial"},{"id":"Layer 8","remaining":"C^r and continuity in §8.2; §§8.3–8.16, starting with local manifolds of flows","state":"partial"},{"id":"Layer 9","remaining":"roof-function time changes (§9.2c); geodesic flows (§9.3); local stable sets of toral automorphisms","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"1ab3397aec0dabe47e166be1e7d2dde81d446d5262b8e7732a60de2a85744414","roadmap":"HyperbolicDynamicsAndThermodynamicFormalism","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: HyperbolicDynamicsAndThermodynamicFormalism

This file documents the status of the HyperbolicDynamicsAndThermodynamicFormalism roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Bowen's uniqueness theorem for homeomorphisms with weak specification is proved. The entropy theory of expansive flows (Layer 3) and the time-t and rescaling layer (Layer 4) are done. Abstract hyperbolic dynamics is done except the uniqueness corollaries. Still open are Bowen's criterion for flows, invariant manifolds beyond local stable manifolds of diffeomorphisms, and all of the Bowen–Ruelle and SRB layers.

### Named results

- **Bowen's uniqueness theorem** — an expansive homeomorphism of a compact metric space with weak specification has exactly one equilibrium state for every continuous potential with the Bowen property. It is ergodic and is the unique invariant Gibbs measure ([`exists_forall_isEquilibriumState_iff_eq`](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Gibbs/Ergodic.html#TauCeti.IsExpansive.exists_forall_isEquilibriumState_iff_eq)).
- **Bowen's spectral decomposition** — a homeomorphism with hyperbolic local product structure and dense periodic points splits into finitely many closed pieces, permuted cyclically, on which the return maps are mixing ([`exists_isSpectralDecomposition`](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct/SpectralDecomposition.html#Homeomorph.HasHyperbolicLocalProductStructure.exists_isSpectralDecomposition)).
- **Hölder potentials have the Bowen property** — along close orbit segments, Birkhoff sums or orbit integrals differ by a bounded amount. This holds for [homeomorphisms](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct/BowenProperty.html#Homeomorph.HasHyperbolicLocalProductStructure.hasBowenProperty) and [flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/LocalProduct/BowenProperty.html#TauCeti.HasFlowHyperbolicLocalProductStructure.hasFlowBowenProperty) with hyperbolic local product structure.
- **Local stable and unstable manifolds of hyperbolic sets** — a hyperbolic set of a C¹ diffeomorphism carries families of C¹ local stable and unstable manifolds of uniform size, tangent to the splitting ([`exists_isLocalStableManifoldFamily`](https://taucetiproject.org/docs/TauCeti/Dynamics/HyperbolicSet/LocalManifold/Existence.html#TauCeti.IsHyperbolicSet.exists_isLocalStableManifoldFamily)).
- **Entropy of expansive flows** — the time maps of an expansive flow are entropy-expansive, so small partitions compute their entropy and the entropy map is [upper semicontinuous](https://taucetiproject.org/docs/TauCeti/Dynamics/Expansive/Flow/Entropy.html#TauCeti.IsExpansiveFlow.upperSemicontinuousOn_measureEntropy). Hence every continuous potential has an equilibrium state.

### Notable definitions and infrastructure

- **Hyperbolic local product structure**, for [homeomorphisms](https://taucetiproject.org/docs/TauCeti/Dynamics/LocalProduct.html#Homeomorph.HasHyperbolicLocalProductStructure) and for [flows](https://taucetiproject.org/docs/TauCeti/Dynamics/Flow/LocalProduct.html#TauCeti.HasFlowHyperbolicLocalProductStructure). These are Bowen's axioms, and all of Layer 6 is derived from them.
- **Weak specification** ([`HasWeakSpecification`](https://taucetiproject.org/docs/TauCeti/Dynamics/Specification/Basic.html#TauCeti.HasWeakSpecification)) is the hypothesis of Bowen's theorem. Transitive systems with hyperbolic local product structure have it, which is what will turn Bowen's theorem into unique equilibrium states for hyperbolic systems.
- **Families of local stable manifolds** ([`IsLocalStableManifoldFamily`](https://taucetiproject.org/docs/TauCeti/Dynamics/HyperbolicSet/LocalManifold/Basic.html#TauCeti.IsLocalStableManifoldFamily)) are uniform C¹ plaques, squeezed between the metric local stable sets of comparable radii. Local product structure of hyperbolic sets (§8.4) will be built on them.

### Roadmap coverage

- **Done:** Layers 3 and 4. Layer 4's equilibrium states of time-t maps ([`isFlowEquilibriumState_iff_mem_flowInvariantProbabilities_and_isEquilibriumState_apply`](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Flow/Equilibrium/TimeChange.html#Flow.isFlowEquilibriumState_iff_mem_flowInvariantProbabilities_and_isEquilibriumState_apply)) and of rescaled flows ([`isFlowEquilibriumState_timeChange_iff`](https://taucetiproject.org/docs/TauCeti/Dynamics/Entropy/Pressure/Flow/Equilibrium/TimeChange.html#Flow.isFlowEquilibriumState_timeChange_iff)) are in the tree, although the previous report listed them as missing. Layer 3's roof-one suspension check was not found.
- **Layer 5 is partial.** §§5.1–5.2 are done, including the full-shift and swap checks. §5.3, Bowen's criterion for flows, was not found.
- **Layer 6 is partial.** §§6.1–6.7 and §6.9 are done, and §6.9 now covers global strong and weak stable sets of flows. §6.8 was not found.
- **Layer 1 is partial.** All of it is done except the almost expansiveness of invariant measures of expansive flows.
- **Layer 2 is partial.** Still missing are the comparison with ClassicalErgodicTheory's specification and the check that the irrational rotation has weak specification.
- **Layer 7 is partial.** §§7.1–7.7 are done. Nothing was found for §§7.8–7.12.
- **Layer 8 is partial.** §8.1 is done. §8.2 is done in C¹ form, but neither C^r regularity nor continuous dependence of the plaques on the point was found. §§8.3–8.16 were not found.
- **Layer 9 is partial.** Done are §9.1's Anosov property and §9.2(a–b), including time changes of Anosov flows by positive functions. Missing are roof-function time changes (§9.2c), geodesic flows (§9.3), and the local stable sets of toral automorphisms.
- **Untouched:** Layers 10 and 11.

## The frontier

- **Unique equilibrium states for transitive hyperbolic homeomorphisms (§6.8a).** The inputs are all in: expansivity, weak specification under transitivity, Hölder potentials with the Bowen property, and Bowen's theorem. What remains is assembling them, together with positivity of h_top for infinite spaces.
- **Bowen's criterion for flows (§5.3).** Existence of equilibrium states for expansive flows, the lower Gibbs API and flow weak specification are in. The uniqueness argument for flows remains, and §6.8(b) follows from it.
- **Local manifolds of flows and local product structure (§§8.3–8.5).** Next after §8.2. The strong and weak plaques of hyperbolic sets of flows are needed, and then the bracket of locally maximal hyperbolic sets.
- **Toral automorphisms and roof functions (§9.1, §9.2c).** §8.2 has unblocked the local stable sets of hyperbolic toral automorphisms. Roof-function time changes still need §9.2's construction of h.
- **Dominated splittings and cone fields (§§7.8–7.12).** Nothing has been found for these yet. Partial hyperbolicity (§7.12) depends on them.
