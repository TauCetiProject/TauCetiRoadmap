<!--tauceti-status:v1 {"roadmap":"SubcriticalBooleanPercolation","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"booleanLaw, superposition and coupling (2.1), the Boolean-model comparison (2.2), one-ball covering laws (2.3), the covering dichotomy (2.4)","state":"untouched"},{"id":"Layer 3","remaining":"the renormalisation inequality (3.1), the decade recursion in the library (3.2, proved only in Suggested.lean), annulus-crossing comparison (3.3)","state":"untouched"},{"id":"Layer 4","remaining":"Gouéré's criterion with explicit constant, positivity of the critical intensity, moment theorems, openness of the annulus-subcritical set","state":"untouched"}],"readme_sha":"d9b0001627de3db75951501cfb7907b5218ca9e76fc7d3aa2cfb5b963fd3cca5","roadmap":"SubcriticalBooleanPercolation","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: SubcriticalBooleanPercolation

This file documents the status of the SubcriticalBooleanPercolation roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the ball union of a configuration, its clusters, and the measurability of every event and cluster quantity the later layers need. There is no Poisson model yet, so Layers 2–4 have not begun. That leaves the covering dichotomy, the renormalisation inequality, Gouéré's criterion and the moment theorems still to come.

### Named results

- **Components of the ball union** — in a second countable real normed space, two points lie in one component of the ball union exactly when a finite chain of support points with consecutive balls meeting joins them. This is result 1.1 of the roadmap ([`mem_connectedComponentIn_ballUnion_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/BallUnion/Basic.html#MeasureTheory.Measure.mem_connectedComponentIn_ballUnion_iff)), and for a sum of Dirac masses it reads as chains of atoms ([`mem_connectedComponentIn_ballUnion_sum_dirac_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/BallUnion/Basic.html#MeasureTheory.Measure.mem_connectedComponentIn_ballUnion_sum_dirac_iff)).
- **Components of a union of open preconnected sets** — the general topological fact behind 1.1: the component of a point is reached by chains of meeting sets ([`TauCeti.mem_connectedComponentIn_iUnion_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/OverlapChain.html#TauCeti.mem_connectedComponentIn_iUnion_iff)).
- **Measurability of percolation** — the event that the cluster of the origin is unbounded is a measurable set of configurations ([`measurableSet_setOf_percolates`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/BallUnion/Cluster.html#MeasureTheory.Measure.measurableSet_setOf_percolates)). Annulus crossings and covering the whole space ([`measurableSet_setOf_ballUnion_eq_univ`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/BallUnion/Cluster.html#MeasureTheory.Measure.measurableSet_setOf_ballUnion_eq_univ), in a σ-compact space) are measurable too.
- **Measurability of the cluster quantities** — the diameter, the volume and the ball count of the origin's cluster are measurable functions of the configuration, completing result 1.2 ([`measurable_clusterVolume`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/BallUnion/Cluster.html#MeasureTheory.Measure.measurable_clusterVolume)).

### Notable definitions and infrastructure

- **The ball union** ([`ballUnion`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/BallUnion/Basic.html#MeasureTheory.Measure.ballUnion)) is the set of points covered by a positive mass of open balls of a configuration on `E × ℝ`. It equals the union of the balls of the support, it is open, and it is additive over sums. Stating it for arbitrary measures rather than point processes is what makes every later event a measurable set of configurations, with no Poisson hypothesis.
- **The cluster of the origin and its quantities** ([`originCluster`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/BallUnion/Cluster.html#MeasureTheory.Measure.originCluster), with `Percolates`, `CrossesAnnulus`, `clusterDiam`, `clusterVolume`, `clusterBallCount`) follow the README's conventions. Each is monotone in the configuration, which is the input for the monotone coupling of 2.1.
- **Worked checks.** The README's checks are proved as examples: tangent open balls in ℝ do not connect ([`two_notMem_originCluster`](https://taucetiproject.org/docs/TauCeti/Examples/Probability/Percolation/BallUnion.html#TauCeti.two_notMem_originCluster)), and unit balls along a line percolate.

### Roadmap coverage

Layer 1 (1.1 and 1.2, with their checks) is done. It is stated more generally than the README asks, on a normed space `E` rather than `Eucl d`. Layers 2, 3 and 4 are untouched in the library. The tree index has no `booleanLaw`, `criticalIntensity`, `annulusSubcriticalSet`, `radiusTail`, renormalisation event or `subcriticalConstant`. The decade recursion 3.2 is proved only in the roadmap's own `Suggested.lean` and has not landed in the library.

## The frontier

- **The Boolean law and superposition (2.1)** — define `booleanLaw` as the Poisson law of `γ λ_d ⊗ ν`, prove superposition and translation invariance, and derive the monotone coupling for upward-closed events. The Tau Ceti Poisson random measure API (mapping, superposition, `hasLaw_poissonLaw`) is the supplier.
- **The decade recursion (3.2)** — the deterministic lemma turning `f(α) ≤ f(α/10)² + g(α)` into decay. It is already proved in `Suggested.lean` and needs only Mathlib, so moving it into the library is the cheapest next step.
- **One ball covering a ball and the covering dichotomy (2.3, 2.4)** — the balls cover `ℝ^d` almost surely when `γ > 0` and `m_d = ∞`, and with probability `0` otherwise. Both need 2.1. The measurability of the covering event is already in place.
- **Comparison with the supplier's Boolean model (2.2)** — show that the ball model agrees with the supplier's Boolean model where both apply. The supplier's model is already in the tree as [`TauCeti.IsBooleanModel`](https://taucetiproject.org/docs/TauCeti/Probability/RandomClosedSet/BooleanModel/Basic.html#TauCeti.IsBooleanModel), so the only prerequisite is 2.1.
- **The renormalisation inequality (3.1)** — the core estimate behind Gouéré's criterion. It needs 2.1 and all of Layer 1, and blocks Layer 4.
