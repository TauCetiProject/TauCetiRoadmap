<!--tauceti-status:v1 {"roadmap":"YoungIntegrationAndRoughPaths","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"variation is a control (exists_controlOn_rEVariationOn), the Banach space of finite p-variation paths, reparametrisation invariance, piecewise-linear approximation","state":"partial"},{"id":"Layer 2","remaining":"Young–Loève estimate (youngIntegral_variation), joint continuity, variation-form integration by parts, Young differential equations (§2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"converse Hölder characterisation, regularity structures, models and reconstruction (§6.2), the Hölder–Besov product (§6.3)","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"02bbe330d8b339d058c548fa144db3e0097f3543b47d6784a7e53f7da134cbf1","roadmap":"YoungIntegrationAndRoughPaths","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: YoungIntegrationAndRoughPaths

This file documents the status of the YoungIntegrationAndRoughPaths roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The sewing lemma is complete in both its Hölder and its control form, and Young integration is in place for Hölder paths. Layers 1 and 2 are still partial: variation is not yet shown to be a control, and the p-variation Young theory and Young equations have not started. Layer 6 has begun with Hölder–Besov spaces. Signatures, rough paths, rough differential equations and Brownian rough paths (Layers 3, 4, 5 and 7) have not begun.

### Named results

- **The sewing lemma, control form**: suppose the defect of a germ Ξ is bounded by ω(s, t)^θ, where ω is a control and θ > 1. Then the dyadic sewing map is additive, lies within 1/(1 − 2^(1−θ))·ω(s, t)^θ of Ξ, and is the limit of Riemann sums along every partition of vanishing mesh ([`sewing_spec_control`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Sewing/Control.html#TauCeti.sewing_spec_control)).
- **The sewing lemma, Hölder form**: this is the same statement with the defect bounded by C(t − s)^γ, γ > 1. It adds uniqueness: every additive map that close to Ξ is the sewing map ([`norm_sewing_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Sewing/Basic.html#TauCeti.norm_sewing_sub_le), [`eq_sewing`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Sewing/Basic.html#TauCeti.eq_sewing)).
- **Young's theorem, Hölder form**: take an α-Hölder X and a β-Hölder Y with α + β > 1. The Young integral ∫ Y dX is additive and differs from Y(s)(X(t) − X(s)) by at most Cx·Cy/(1 − 2^(1−α−β))·(t − s)^(α+β) ([`youngIntegral_holder`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/YoungIntegral.html#TauCeti.youngIntegral_holder)). It agrees with the Riemann integral when X is C¹.
- **Integration by parts for Young integrals**: for real Hölder paths whose exponents sum to more than one, ∫ Y dX + ∫ X dY = X(t)Y(t) − X(s)Y(s) ([`youngIntegral_add_youngIntegral_eq_mul_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/YoungIntegral.html#TauCeti.youngIntegral_add_youngIntegral_eq_mul_sub)).
- **Convergence in higher variation**: a uniformly convergent family with bounded p-variation converges in q-variation for every q > p, via interpolation between variation and oscillation ([`tendsto_rEVariationOn_sub_of_tendstoUniformlyOn`](https://taucetiproject.org/docs/TauCeti/Topology/EMetricSpace/RVariation/Interpolation.html#TauCeti.tendsto_rEVariationOn_sub_of_tendstoUniformlyOn)).

### Notable definitions and infrastructure

- **The r-variation** ([`rEVariationOn`](https://taucetiproject.org/docs/TauCeti/Topology/EMetricSpace/RVariation/Basic.html#TauCeti.rEVariationOn)) takes values in ℝ≥0∞. At r = 1 it is Mathlib's total variation and at r = ⊤ it is the oscillation. It decreases as r grows, and its bounds pass to pointwise limits, which is the lower semicontinuity the Banach-space target needs.
- **Controls** ([`ControlOn`](https://taucetiproject.org/docs/TauCeti/Analysis/RoughPath/Control.html#TauCeti.ControlOn)) are closed under sums and powers. They are also closed under products ω₁^a·ω₂^b with a + b ≥ 1, which is how the Young–Loève estimate will merge the variations of X and Y into one control for the control-form sewing lemma.
- **Hölder–Besov spaces** ([`IsHolderBesov`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/HolderBesov.html#TauCeti.IsHolderBesov)) are defined through the test class [`testBall`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/HolderBesov.html#TauCeti.testBall) and the rescaling relation [`IsRescaled`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/HolderBesov.html#TauCeti.IsRescaled), exactly as the README fixes them. They are the language in which models, reconstruction and the product of Layer 6 will be stated.

### Roadmap coverage

**Layer 1 is partial.**
- Done: the r-variation with its monotonicity, controls and their closure properties, and the bound from Hölder regularity to variation. Interpolation is done, along with convergence in higher variation.
- Missing: the theorem that the p-th power of the p-variation is a control, and the Banach space of paths of finite p-variation. Reparametrisation invariance of the variation and the convergence of piecewise-linear approximations are missing as well.

**Layer 2 is partial.**
- Done: both forms of the sewing lemma. For Hölder paths, done: the Young integral with Young's theorem, linearity, C¹ consistency and integration by parts.
- Missing: the Young–Loève estimate in p-variation, joint continuity, integration by parts for paths of complementary variation, and all of §2.3 on Young differential equations.

**Layer 6 is partial.**
- Done: the definitions of §6.1, and the direction "locally Hölder implies the scaling bound".
- Missing: the converse; regularity structures, models, modelled distributions and reconstruction (§6.2); the Hölder–Besov product (§6.3).

**Layers 3, 4, 5 and 7 are untouched.**

## The frontier

- **Variation is a control** (`exists_controlOn_rEVariationOn`): show that (s, t) ↦ (p-variation on [s, t])^p is a control for p ≥ 1. Superadditivity comes from concatenating partitions. Continuity needs the partition-refinement argument.
- **Young–Loève estimate** (`youngIntegral_variation`): the control-form sewing lemma and the product-of-powers control are both in place, so this waits only on the item above.
- **Hölder characterisation of positive regularity**: prove the converse, that a continuous f satisfying the scaling bound with α ∈ (0, 1) is locally α-Hölder. The README suggests testing against an approximate identity.
- **Level-2 Hölder rough paths and the rough integral** (Layer 4): the rough integral is a sewing with γ = 3α > 1, which the Hölder-form sewing lemma already covers. This layer can start now.
- **Young differential equations** (`exists_unique_isYoungSolution`): these are blocked on the Young–Loève estimate and on the Banach space of finite p-variation paths.
