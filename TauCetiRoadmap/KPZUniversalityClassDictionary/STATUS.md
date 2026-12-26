<!--tauceti-status:v1 {"roadmap":"KPZUniversalityClassDictionary","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the −(4π(t−s))^(−1/2) blow-up of the extended Airy kernel as t ↓ s","state":"partial"},{"id":"Layer 2","remaining":"measurability of the avoiding law in its data, weakly ordered data, and the Brownian Gibbs property (2.2)","state":"partial"},{"id":"Layer 3","remaining":"positive-sign directed metrics, closure under sums, scaling and suprema or infima, and the space E","state":"partial"},{"id":"Layer 4","remaining":"the Airy sheet, the directed landscape, restriction and concatenation of geodesics, geodesic networks","state":"partial"},{"id":"Layer 5","remaining":"white noise and the Walsh integral (5.1–5.2), measure and function forms, agreement with the Malliavin divergence","state":"partial"},{"id":"Layer 6","remaining":"the small-time bound on ∫₀ᵀ∫ p_r² and uniform convergence of the Robin heat flow to H¹ data as r → 0","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"Hopf–Cole solutions (8.1) and the KPZ one-point laws (8.2)","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"30c6d5c4c92405475616c9b5b751be08f5c7e58aea2033db1acd92b687d43624","roadmap":"KPZUniversalityClassDictionary","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: KPZUniversalityClassDictionary

This file documents the status of the KPZUniversalityClassDictionary roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The following are done: the Airy one-point law, the Robin heat kernel theorem, positivity of the avoiding-bridge acceptance, both pinning statements, and last passage values. Layers 1, 3 and 6 are nearly done. The Skorokhod headline is only half proved. Nothing has started on space-time white noise, the Walsh integral, the Brownian Gibbs property, the Airy sheet, the directed landscape, the stochastic heat equation, Hopf–Cole solutions or the polymer.

### Named results

- **The Airy one-point law** — at every time, the top curve of a stationary Airy line ensemble has the GUE Tracy–Widom law, P(A₁(t) ≤ s) = F₂(s). Companion statements give F₂(s + t²) for the [parabolic](https://taucetiproject.org/docs/TauCeti/Probability/LineEnsemble/Airy.html#TauCeti.IsStationaryAiryLineEnsemble.measure_parabolicAiry_le) ensemble and F₂(√2 s + t²) for the rate-one ensemble ([`IsStationaryAiryLineEnsemble.measure_le`](https://taucetiproject.org/docs/TauCeti/Probability/LineEnsemble/Airy.html#TauCeti.IsStationaryAiryLineEnsemble.measure_le)).
- **The Robin heat kernel theorem** — for every L > 0 and all real μ, ν, the eigenfunction series converges uniformly for t ≥ t₁ > 0 to a continuous kernel. That kernel does not depend on the eigenbasis, satisfies Chapman–Kolmogorov, and multiplies e^(cx) by e^(c²t/2) when μ = ν = c. ([`IsRobinEigenbasis.robinHeatKernel_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Robin/HeatKernel.html#TauCeti.IsRobinEigenbasis.robinHeatKernel_eq), [`tendstoUniformlyOn_robinHeatKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Robin/HeatKernel.html#TauCeti.IsRobinEigenbasis.tendstoUniformlyOn_robinHeatKernel)).
- **Positivity of the avoiding-bridge acceptance** — take independent Brownian bridges whose strictly ordered end values sit strictly between continuous barriers g < f. With positive probability they stay strictly ordered and strictly between the barriers ([`brownianBridgeEnsembleMeasure_avoidingEvent_pos`](https://taucetiproject.org/docs/TauCeti/Probability/LineEnsemble/AvoidingBridge.html#TauCeti.brownianBridgeEnsembleMeasure_avoidingEvent_pos)). The docstrings leave unclear whether the README's extended-real barriers are covered.
- **The Dirichlet metric's geodesics are the straight segments** — a path is a geodesic of −(y − x)²/(t − s) exactly when it is affine ([`isDirectedGeodesic_dirichletMetric_iff`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DirectedMetric/Geodesic.html#TauCeti.isDirectedGeodesic_dirichletMetric_iff)). With the earlier negative-sign result, this pinning statement is complete.
- **Integrability of the Hariya–Yor weight** — for all L > 0 and all real u, v, the weight has finite mean ([`integrable_hariyaYorWeight`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/HariyaYor/Weight.html#TauCeti.integrable_hariyaYorWeight)) and positive mean ([`integral_hariyaYorWeight_pos`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/HariyaYor/Weight.html#TauCeti.integral_hariyaYorWeight_pos)) under independent Brownian motions. This is the second pinning statement.

### Notable definitions and infrastructure

- **Stationary Airy line ensembles** ([`IsStationaryAiryLineEnsemble`](https://taucetiproject.org/docs/TauCeti/Probability/LineEnsemble/Airy.html#TauCeti.IsStationaryAiryLineEnsemble)). This is a predicate on a law: strictly ordered curves whose multi-time point measures are determinantal for the [extended Airy kernel](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/ExtendedKernel.html#TauCeti.extendedAiryKernel). The Airy sheet will be stated against it.
- **The semidiscrete last passage metric** ([`semidiscreteMetric`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/LastPassage/Semidiscrete.html#TauCeti.LastPassage.semidiscreteMetric)). It is a directed metric of negative sign, with its recursion and joint continuity in the lines, and it is measurable for random lines.
- **The L¹ Skorokhod integral** ([`IsSkorokhodIntegral`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Skorokhod.html#TauCeti.IsSkorokhodIntegral)). It is defined by duality against test functionals and needs only integrable integrands. It is [unique](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Skorokhod.html#TauCeti.IsSkorokhodIntegral.ae_eq), and it obeys the rule that [a past functional times an orthogonal future vector](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Skorokhod.html#TauCeti.IsIsonormal.isSkorokhodIntegral_mul) integrates to F·W(h). Lean states that rule for integrable F, where the README asked for bounded F.

### Roadmap coverage

**Layer 1** is done apart from the −(4π(t − s))^(−1/2) blow-up of the extended kernel as t ↓ s.

**Layer 3** has all of 3.2. From 3.1 it still lacks the positive sign, the closure properties and the space E.

**Layer 6** lacks only the small-time bounds.

**Layer 2** has the avoiding law of 2.1 with positivity and its almost-sure properties. Measurability in the data, weakly ordered data and the whole of 2.2 are missing.

**Layer 4** has path length, directed geodesics and the Dirichlet geodesics. It has nothing for the Airy sheet, the directed landscape, the restriction and concatenation of geodesics, or geodesic networks.

**Layer 5** has only 5.3, without the comparison with the divergence or the measure and function forms.

**Layer 8** has all of 8.3, the Hariya–Yor law, but neither 8.1 nor 8.2.

**Layers 7 and 9** are untouched.

## The frontier

- **The rest of 3.1.** This is the positive-sign notion, closure of both signs under sums, nonnegative scaling and nonempty suprema or infima, and the space E. All elementary.
- **The Airy sheet (4.1).** Nothing exists yet, but both prerequisites, the Airy line ensemble (1.2) and last passage values (3.2), are now in place.
- **Space-time white noise and the Walsh integral (5.1–5.2).** This is the bottleneck of the positive-temperature strand. Mild solutions (7.1), Hopf–Cole solutions (8.1) and the polymer (9.1) all wait on it, and so does the Walsh half of the Skorokhod headline.
- **The Brownian Gibbs property (2.2).** It first needs the avoiding law to be measurable in its data, the open strand of 2.1.
- **Skorokhod and the Malliavin divergence (5.3).** It remains to show the L¹ integral agrees with the divergence on its domain when the noise generates the σ-algebra. The measure and function forms are also still to do.
