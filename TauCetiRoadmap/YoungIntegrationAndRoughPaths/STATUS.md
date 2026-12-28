<!--tauceti-status:v1 {"roadmap":"YoungIntegrationAndRoughPaths","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"variation is a control (exists_controlOn_rEVariationOn), piecewise-linear approximation in q-variation","state":"partial"},{"id":"Layer 2","remaining":"Young–Loève estimate in p-variation norms, joint continuity, variation-form integration by parts, Young differential equations (§2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"geodesic approximation, rough path space completeness, controlledDist, stability and consistency (§4.3), Lipschitz composition and products (§4.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"converse Hölder characterisation, regularity structures, models and reconstruction (§6.2), the Hölder–Besov product (§6.3)","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"02bbe330d8b339d058c548fa144db3e0097f3543b47d6784a7e53f7da134cbf1","roadmap":"YoungIntegrationAndRoughPaths","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: YoungIntegrationAndRoughPaths

This file documents the status of the YoungIntegrationAndRoughPaths roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The sewing lemma is complete. Young integration covers Hölder paths and paths bounded by controls. Layer 4 has Gubinelli's rough integral and composition with smooth maps. Layers 1, 2, 4 and 6 are partial: variation is not yet shown to be a control, Young equations have not started, and the rough integral has no stability theory. Layers 3, 5 and 7 (signatures, rough differential equations, Brownian rough paths) have not begun.

### Named results

- **Gubinelli's theorem** — take α > 1/3, an α-Hölder rough path and a controlled integrand. The rough integral is additive, it lies within C(t − s)^(3α) of the compensated germ, with C depending only on α and d, and it is again a controlled path ([`roughIntegral_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/RoughIntegral.html#TauCeti.roughIntegral_spec), [`IsControlled.roughIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/RoughIntegral.html#TauCeti.IsControlled.roughIntegral)).
- **Composition of controlled paths with smooth maps** — if (Y, Y′) is controlled by an α-Hölder X and φ has a bounded second derivative, then φ(Y) is controlled by X with Gubinelli derivative Dφ(Y)Y′ (Friz–Hairer, Lemma 7.3; [`IsControlled.comp`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Composition.html#TauCeti.IsControlled.comp)).
- **The Young–Loève estimate with controls** — take X and Y whose increments are bounded by ωX^α and ωY^β for controls ωX and ωY, with α + β > 1. Then the Young integral exists with the Young–Loève bound, it is the limit of Riemann–Stieltjes sums, and its indefinite integral has finite 1/α-variation ([`youngIntegral_control`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/YoungIntegral/Control.html#TauCeti.youngIntegral_control)).
- **The sewing lemma** — take a germ whose defect is bounded by C(t − s)^γ, or by ω(s, t)^θ for a control ω, with γ, θ > 1. It has an additive sewing within 1/(1 − 2^(1−γ)) times that bound, which is the limit of Riemann sums and, in the Hölder form, unique ([`sewing_spec_control`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Sewing/Control.html#TauCeti.sewing_spec_control), [`norm_sewing_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Sewing/Basic.html#TauCeti.norm_sewing_sub_le)).
- **The Banach space of finite p-variation paths** — the continuous paths of finite p-variation form a complete normed space under ‖X(a)‖ + V_p(X), and the inclusions as p increases are continuous (Lyons–Caruana–Lévy, Proposition 1.7; [`PVariationSpace.instCompleteSpace`](https://taucetiproject.org/docs/TauCeti/Topology/EMetricSpace/RVariation/Space.html#TauCeti.PVariationSpace.instCompleteSpace)).

### Notable definitions and infrastructure

- **Level-2 Hölder rough paths** ([`IsHolderRoughPath`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/HolderRoughPath.html#TauCeti.IsHolderRoughPath)) impose Chen's relation at all triples of times. They come with the [rough path distance](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/HolderRoughPath.html#TauCeti.roughPathDist) and with canonical lifts of C¹ paths, which [are weakly geometric rough paths](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/HolderRoughPath.html#TauCeti.isHolderRoughPath_canonicalLift). Geometric rough paths are defined as limits of canonical lifts and are [shown to be weakly geometric](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/HolderRoughPath.html#TauCeti.IsGeometric.isWeaklyGeometric).
- **Controls** ([`ControlOn`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Control.html#TauCeti.ControlOn)) are closed under sums, powers and products of powers, and a path whose increments are bounded by a control [has finite variation](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Control.html#TauCeti.rEVariationOn_inv_le_of_controlOn).
- **Hölder–Besov spaces** ([`IsHolderBesov`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/HolderBesov.html#TauCeti.IsHolderBesov)) are defined through the test classes 𝓑_r and rescaling.

### Roadmap coverage

- **Layer 1 is partial.** Done: the r-variation, controls, interpolation, the Banach space of finite p-variation paths, and [invariance under nondecreasing reparametrisation](https://taucetiproject.org/docs/TauCeti/Topology/EMetricSpace/RVariation/Reparametrization.html#TauCeti.rEVariationOn.comp_eq_of_monotoneOn). Missing: the theorem that the p-th power of the p-variation is a control, and convergence of piecewise-linear approximations.
- **Layer 2 is partial.** Done: both forms of sewing, Young integration in Hölder and control form, C¹ consistency, and integration by parts for Hölder paths. Missing: the Young–Loève estimate stated with p-variation norms, joint continuity, integration by parts in variation form, and all of §2.3 on Young equations.
- **Layer 4 is partial.** Done: §4.1 up to "geometric implies weakly geometric", all of §4.2, and the composition theorem of §4.4. Missing: geodesic approximation, completeness and the comparison with p-rough paths in §4.1; all of §4.3 (controlled distance, stability, consistency); Lipschitz continuity of composition and products of controlled paths in §4.4.
- **Layer 6 is partial.** Done: the §6.1 definitions and the direction that Hölder functions satisfy the scaling bound. Missing: the converse, all of §6.2 (regularity structures, models and reconstruction), and the product of §6.3.
- **Layers 3, 5 and 7 are untouched.**

## The frontier

- **Variation is a control** (`exists_controlOn_rEVariationOn`): prove that (s, t) ↦ V_p(X; [s, t])^p is a control. The p-variation Young–Loève estimate would then follow from [`youngIntegral_control`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/YoungIntegral/Control.html#TauCeti.youngIntegral_control).
- **Controlled distance and stability of the rough integral** (§4.3): define `controlledDist`, then prove the Lipschitz estimate `roughIntegral_lipschitz` and consistency for canonical lifts. With composition in place, this is what the Layer 5 fixed point still needs.
- **Young differential equations** (`exists_unique_isYoungSolution`): Picard iteration in the p-variation Banach space still needs the Young estimate in p-variation, which waits on the first item.
- **Signatures** (Layer 3): Chen's identity for `sigCoord` needs only additivity of the Young integral, so this layer could start now.
- **Hölder characterisation of positive regularity** (Layer 6): show that a continuous function satisfying the scaling bound with α ∈ (0, 1) is locally α-Hölder.
