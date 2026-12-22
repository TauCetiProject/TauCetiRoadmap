<!--tauceti-status:v1 {"roadmap":"KPZUniversalityClassDictionary","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"line ensembles, the extended Airy kernel, the stationary Airy line ensemble and its one-point law F₂","state":"untouched"},{"id":"Layer 2","remaining":"avoiding Brownian bridge laws, positivity of acceptance, the Brownian Gibbs property","state":"untouched"},{"id":"Layer 3","remaining":"positive-sign directed metrics and closure properties, the space E, and last passage values (3.2)","state":"partial"},{"id":"Layer 4","remaining":"Airy sheet, directed landscape, path length, geodesics including the Dirichlet geodesics","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"30c6d5c4c92405475616c9b5b751be08f5c7e58aea2033db1acd92b687d43624","roadmap":"KPZUniversalityClassDictionary","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: KPZUniversalityClassDictionary

This file documents the status of the KPZUniversalityClassDictionary roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only just begun. The first part of the directed-metric section of Layer 3 is in place: negative directed metrics, the space-time extension and the Dirichlet metric. The rest of Layer 3 and all of Layers 1, 2 and 4–9, including all four headline theorems in the README's summary, have not started.

### Named results

- **The Dirichlet metric is a directed metric of negative sign.** Extending −(y − x)²/(t − s) by 0 on the diagonal and by −∞ on pairs that do not advance in time gives a function on ℝ² that obeys the reverse triangle inequality ([`isNegativeDirectedMetric_dirichletMetric`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DirectedMetric.html#TauCeti.isNegativeDirectedMetric_dirichletMetric)). This is half of one of the README's two "pinning" statements. The other half, that the Dirichlet metric's geodesics are exactly the straight segments, is not yet proved.

### Notable definitions and infrastructure

- **Negative directed metrics** ([`IsNegativeDirectedMetric`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DirectedMetric.html#TauCeti.IsNegativeDirectedMetric)). These take values in the extended reals short of +∞, vanish on the diagonal and satisfy the reverse triangle inequality. This is the sign convention the directed landscape and last passage values will be stated in.
- **The space-time extension** ([`spaceTimeExtension`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DirectedMetric.html#TauCeti.spaceTimeExtension)). This turns a real cost on time-increasing pairs into a function on all of ℝ² × ℝ², and a [general criterion](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DirectedMetric.html#TauCeti.isNegativeDirectedMetric_spaceTimeExtension) says the result is a negative directed metric as soon as the cost satisfies the reverse triangle inequality on increasing triples. It is the route by which the Airy sheet and the directed landscape will become metrics on space-time.

### Roadmap coverage

Layer 3 is partial. Section 3.1 has negative directed metrics, the extension rule and the Dirichlet metric. Still missing from 3.1 are the positive-sign notion, closure under sums, scaling and suprema or infima, and the space E of continuous reverse-triangle functions on ℝ⁴↑ with its topology. Section 3.2, last passage values, has nothing yet. A search of the current tree finds no declarations for line ensembles or the Airy line ensemble (Layer 1), avoiding bridges or the Brownian Gibbs property (Layer 2), the Airy sheet, the directed landscape or geodesics (Layer 4), space-time white noise or the Walsh and Skorokhod integrals (Layer 5), Robin heat kernels (Layer 6), mild solutions of the stochastic heat equation (Layer 7), the KPZ equation, Hopf–Cole solutions or the Hariya–Yor law (Layer 8), or the continuum directed random polymer (Layer 9). All of these are untouched. Several suppliers named in the README are already present, including the [Tracy–Widom distribution function](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/TracyWidom.html#TauCeti.tracyWidomTwo) with its Fredholm series, [determinantal point processes](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/PointProcess.html#TauCeti.IsDeterminantal), the [standard Brownian bridge law](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Bridge/Standard.html#TauCeti.standardBrownianBridgeMeasure) and [isonormal processes](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Isonormal.html#TauCeti.IsIsonormal).

## The frontier

- **The rest of 3.1.** This means the positive-sign notion and the closure of both signs under sums, nonnegative scaling and nonempty suprema or infima, plus the space E with uniform convergence on bounded subsets of ℝ⁴↑. All of it is elementary given what has landed.
- **Last passage values (3.2).** The semidiscrete last passage value is needed, with its composition inequality, which makes it a negative directed metric through the new space-time machinery, along with its recursion and its continuity in the lines. These need only 3.1 and compactness.
- **Dirichlet geodesics (4.3).** This needs path length along partitions and geodesics for a directed metric, and then the characterisation of the Dirichlet metric's geodesics as affine paths. The proof runs through the equality case of the Cauchy–Schwarz step already used for the reverse triangle inequality.
- **The Airy one-point law (1.2).** First come line ensembles, the extended Airy kernel and the stationary Airy line ensemble. Then P(A₁(t) ≤ s) = F₂(s) follows from the void-probability series of the determinantal supplier. F₂, the Airy function and determinantal point processes are all available.
- **Avoiding bridges (2.1).** The open strand here is the avoiding Brownian bridge law and positivity of its acceptance probability. This rests on the full support of Wiener measure from StochasticCalculus, which this report has not checked.
