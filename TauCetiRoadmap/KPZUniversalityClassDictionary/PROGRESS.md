# Progress log: KPZUniversalityClassDictionary

An append-only record of what landed on the KPZUniversalityClassDictionary roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"700b8429c27e78dd275e399fd523b524ba8f3783","prs":[63931],"roadmap":"KPZUniversalityClassDictionary","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
## KPZUniversalityClassDictionary: 2026-12-21 to 2026-12-21 (`700b842` to `02914fb`)

The roadmap's first contribution starts the zero-temperature geometry of Layer 3: directed metrics of negative sign and the Dirichlet metric (TauCeti#63931). A [negative directed metric](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DirectedMetric.html#TauCeti.IsNegativeDirectedMetric) takes extended-real values short of +∞, vanishes on the diagonal and satisfies the reverse triangle inequality. The [space-time extension](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DirectedMetric.html#TauCeti.spaceTimeExtension) takes a real cost on time-increasing pairs, sets it to 0 on the diagonal and to −∞ on every other pair, and [yields a negative directed metric](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DirectedMetric.html#TauCeti.isNegativeDirectedMetric_spaceTimeExtension) once the cost satisfies the reverse triangle inequality on increasing triples. Applied to −(y − x)²/(t − s), this gives the [Dirichlet metric](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DirectedMetric.html#TauCeti.dirichletMetric) on ℝ², and the roadmap's named statement that [it is a directed metric of negative sign](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/DirectedMetric.html#TauCeti.isNegativeDirectedMetric_dirichletMetric) is now proved.

The rest of Layer 3 has not started: the positive-sign notion, closure under sums and infima, the space E of continuous metrics on ℝ⁴↑ and the last passage values. The other half of the Dirichlet statement, that its geodesics are exactly the straight segments, belongs to Layer 4's path-length theory and is still open. No other layer has any declarations yet.
