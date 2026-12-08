<!--tauceti-status:v1 {"roadmap":"YoungIntegrationAndRoughPaths","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"variation is a control (exists_controlOn_rEVariationOn), the Banach space of finite p-variation paths, interpolation, reparametrisation invariance","state":"partial"},{"id":"Layer 2","remaining":"control form of sewing, Young–Loève estimate, joint continuity, integration by parts, Young differential equations (§2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"02bbe330d8b339d058c548fa144db3e0097f3543b47d6784a7e53f7da134cbf1","roadmap":"YoungIntegrationAndRoughPaths","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: YoungIntegrationAndRoughPaths

This file documents the status of the YoungIntegrationAndRoughPaths roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Hölder-regularity core of the first two layers is in place: r-variation, controls, the sewing lemma and Young's integral for Hölder paths. Both layers are partial, because their p-variation and differential-equation halves are missing. Nothing has landed for signatures, rough paths, rough differential equations, reconstruction or Brownian rough paths (Layers 3–7).

### Named results

- **The sewing lemma, Hölder form**: if the defect of a germ Ξ is bounded by C(t − s)^γ with γ > 1, the limit of its dyadic sums is additive and lies within C/(1 − 2^(1−γ))·(t − s)^γ of Ξ. It is also the limit of Riemann sums along every partition of vanishing mesh, and no other additive map is that close to Ξ. The roadmap's single statement `sewing_spec` arrives as four theorems: [`sewing_add_adjacent`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Sewing.html#TauCeti.sewing_add_adjacent), [`norm_sewing_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Sewing.html#TauCeti.norm_sewing_sub_le), [`hasPartitionLimit_sewing`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Sewing.html#TauCeti.hasPartitionLimit_sewing) and [`eq_sewing`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Sewing.html#TauCeti.eq_sewing).
- **Young's theorem, Hölder form**: for an α-Hölder X and a β-Hölder Y with α + β > 1, the Young integral ∫ Y dX is additive and differs from Y(s)(X(t) − X(s)) by at most Cx·Cy/(1 − 2^(1−α−β))·(t − s)^(α+β) ([`youngIntegral_holder`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/YoungIntegral.html#TauCeti.youngIntegral_holder)).
- **Consistency of the Young integral**: when X is C¹ and Y is continuous, the Young integral equals the Riemann integral of Y against X′ ([`youngIntegral_eq_intervalIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/YoungIntegral.html#TauCeti.youngIntegral_eq_intervalIntegral)). A variant allows X to have a corner at an endpoint.
- **Hölder paths have finite variation**: an α-Hölder path with constant C on [a, b] has 1/α-variation at most C(b − a)^α ([`rEVariationOn_inv_le_of_holderOnWith`](https://taucetiproject.org/docs/TauCeti/Topology/EMetricSpace/RVariation.html#TauCeti.rEVariationOn_inv_le_of_holderOnWith)).
- **Monotonicity of r-variation in the exponent**: for 0 < r ≤ r′ < ∞, the r′-variation is at most the r-variation ([`rEVariationOn_anti`](https://taucetiproject.org/docs/TauCeti/Topology/EMetricSpace/RVariation.html#TauCeti.rEVariationOn_anti)).

### Notable definitions and infrastructure

- **The r-variation** ([`rEVariationOn`](https://taucetiproject.org/docs/TauCeti/Topology/EMetricSpace/RVariation.html#TauCeti.rEVariationOn)) takes values in ℝ≥0∞ and follows the shape the roadmap fixes from the open Mathlib proposal. At r = 1 it is Mathlib's total variation, at r = ⊤ the oscillation, and at r = 0 the number of jumps. Every p-variation statement later in the roadmap is phrased with it.
- **Controls** ([`ControlOn`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Control.html#TauCeti.ControlOn)) come with the length control t − s, sums, powers ω^θ for θ ≥ 1, and products ω₁^a·ω₂^b for a + b ≥ 1. These products are exactly what the Young–Loève estimate uses to combine the variations of X and Y into a single control.
- **The sewing map** ([`sewing`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Sewing.html#TauCeti.sewing)) is defined as a dyadic limit. Partition limits ([`HasPartitionLimit`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Sewing.html#TauCeti.HasPartitionLimit)) are proved unique and identified with it. Every integral in the roadmap, including the rough integral of Layer 4, is meant to be built on this map.

### Roadmap coverage

Layer 1 is partial. The r-variation with its monotonicity, controls with their closure properties, and the Hölder-to-variation bound are done. Still missing: the theorem that the p-th power of the p-variation is a control, the Banach space of paths of finite p-variation, interpolation between exponents, and invariance under reparametrisation. Layer 2 is partial. The Hölder form of the sewing lemma, the Young integral, Young's theorem in Hölder form and C¹ consistency are done. Still missing: the control form of sewing, the Young–Loève estimate, joint continuity and integration by parts, and all of §2.3 on Young differential equations. Layers 3–7 are untouched.

## The frontier

- **Variation is a control** (`exists_controlOn_rEVariationOn`): show that (s, t) ↦ (p-variation on [s, t])^p is a control for p ≥ 1. Superadditivity comes from concatenating partitions. Continuity needs the partition-refinement argument, together with the signed variation in Tau Ceti's `VariationOnFromTo.lean`.
- **Sewing lemma, control form** (`sewing_spec_control`): the defect is bounded by ω(s, t)^θ in place of a power of t − s. The proof uses Young's point-removal argument and then the Friz–Victoir halving lemma for the constant. Controls are already available, so nothing else blocks it.
- **Young–Loève estimate** (`youngIntegral_variation`): the Young integral for paths of finite p- and q-variation with 1/p + 1/q > 1. It needs the two items above. The product-of-powers control it uses already exists.
- **Young differential equations** (`exists_unique_isYoungSolution`): for p < 2, Picard iteration in the space of paths of finite p-variation. This is blocked on the Young–Loève estimate and on the Banach space of finite p-variation paths from Layer 1.
- **Level-2 Hölder rough paths and the controlled rough integral** (Layer 4): the rough integral is a sewing with γ = 3α > 1. The Hölder form of sewing already covers that case, so this layer could start without waiting for the p-variation side.
