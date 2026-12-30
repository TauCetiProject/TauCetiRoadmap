<!--tauceti-status:v1 {"roadmap":"GromovHausdorffProkhorov","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"5.4 rooted scaling: RootedGHPSpace.scale, scale_toRootedGHPSpace, dist_scale_le and dist_scale_scale_le","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"continuity of RootedGHPSpace.scale (7.1, after 5.4); RootedGHPSpace.isTightMeasureSet_iff (7.2)","state":"partial"}],"readme_sha":"84a67a317d3a52e976c28e635fdf7cd091418b0aa0a182182899c319f7947988","roadmap":"GromovHausdorffProkhorov","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: GromovHausdorffProkhorov

This file documents the status of the GromovHausdorffProkhorov roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 4 and Layer 6 are done. The Gromov–Hausdorff–Prokhorov distance is a metric on the class space, and that space is Polish, with the compactness criterion, scaling and the comparisons with other convergences all in place. Layers 5 and 7 lack only their rooted scaling and rooted tightness items.

### Named results

- **Separation** — two compact spaces are at distance zero exactly when an isometry of one whole carrier onto the other pushes one measure to the other. The first space needs a finite measure and measurable open sets, and the second must be Borel: [`ghpEDist_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Separation.html#TauCeti.ghpEDist_eq_zero_iff).
- **The Gromov–Hausdorff–Prokhorov space is Polish** — the class space is [complete](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Compactness.html#TauCeti.instCompleteSpaceGHPSpace) and second countable, hence Polish: [`GHPSpace.instPolishSpace`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Space/Polish.html#TauCeti.GHPSpace.instPolishSpace). The rooted space is Polish too: [`RootedGHPSpace.instPolishSpace`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Rooted/Polish.html#TauCeti.RootedGHPSpace.instPolishSpace).
- **The compactness criterion** — classes whose carriers have uniformly bounded diameters and uniform finite covers at each scale have compact closure, and the measures need no condition: [`isCompact_closure_range_toGHPSpace_of_uniform_finite_cover`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Compactness.html#TauCeti.isCompact_closure_range_toGHPSpace_of_uniform_finite_cover). Equivalently, forgetting the measure is [a proper map](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Compactness.html#TauCeti.GHPSpace.isProperMap_toGHSpace) to Gromov–Hausdorff space.
- **Convergence in one compact space** — classes converge exactly when some compact space holds isometric copies of all the spaces, with carriers converging in Hausdorff distance and measures converging weakly: [`tendsto_toGHPSpace_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/CommonSpace.html#TauCeti.tendsto_toGHPSpace_iff). The rooted form also holds.
- **Tightness is read on the carriers** — a set of laws on the class space is tight exactly when their images in Gromov–Hausdorff space are: [`GHPSpace.isTightMeasureSet_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Compactness.html#TauCeti.GHPSpace.isTightMeasureSet_iff).

### Notable definitions and infrastructure

- **The class space** — [`GHPSpace`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Space.html#TauCeti.GHPSpace) is the set of measured compact subsets of `ℓ^∞(ℕ, ℝ)` up to measured isometry. Its distance is the distance of any representatives, so theorems about spaces transfer to classes in one step. Its Borel σ-algebra makes random spaces measurable maps into a Polish space.
- **The rooted class space** — [`RootedGHPSpace`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Rooted/Space.html#TauCeti.RootedGHPSpace) is the quotient by root-preserving measured isometries. It is Polish and carries its Borel σ-algebra, and forgetting the root is proper. This is the state space that the roadmaps on random trees will use.
- **Scaling on classes** — [`GHPSpace.scale`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Space/Scaling.html#TauCeti.GHPSpace.scale) multiplies all distances by `|a|` and keeps the measure. It has a computation rule on any presentation and is [jointly continuous](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Space/Scaling.html#TauCeti.GHPSpace.continuous_scale) in the factor and the class, which is what rescaled discrete trees need.

### Roadmap coverage

Layers 1, 2, 3, 4 and 6 are done. Layer 6 includes properness of both forgetful maps, the full-support equivalence with measured Gromov–Hausdorff convergence on supports and both counterexamples. It also includes the README's worked example: trees measured on their leaves converge to their stem for the rooted distance.

Layer 5 is done except one bullet of 5.4: `RootedGHPSpace.scale`, its computation rule and its two bounds are not in the tree. The rooted Polish space of 5.5 is complete, with [compact preimages](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Rooted/Compactness.html#IsCompact.preimage_toGHSpace_forgetRoot) and the rooted compactness criterion.

Layer 7 is partial:
- 7.1 has both Borel structures and continuity of every construction except rooted scaling, which does not exist yet.
- 7.2 has the unrooted tightness criterion but not `RootedGHPSpace.isTightMeasureSet_iff`.
- 7.3 is done.

## The frontier

- **Rooted tightness (7.2)** — what remains is `RootedGHPSpace.isTightMeasureSet_iff`, tightness read on carriers after forgetting both root and measure. Its ingredients are in the tree: the rooted compact preimages, properness of forgetting the root and the unrooted criterion.
- **Rooted scaling (5.4)** — this needs `RootedGHPSpace.scale` with the computation rule `(toRootedGHPSpace X x₀ μ).scale a = toRootedGHPSpace Y (g x₀) (μ.map g)` and the bounds `max a 1 · dist` and `(3/2)|a − b| · diam`. The unrooted construction in `Space/Scaling` is the template.
- **Continuity of rooted scaling (7.1)** — this follows rooted scaling, in the same way the joint continuity of `GHPSpace.scale` followed its two bounds. It is the last piece needed before rescaled random rooted trees become random variables in `RootedGHPSpace`.
