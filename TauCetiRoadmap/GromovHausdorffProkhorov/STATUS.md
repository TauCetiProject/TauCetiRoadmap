<!--tauceti-status:v1 {"roadmap":"GromovHausdorffProkhorov","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"ghpEDist and its basic bounds, the triangle inequality, separation, and the class space GHPSpace","state":"untouched"},{"id":"Layer 3","remaining":"all estimates 3.1–3.7; the correspondence estimate 3.1 is nearest, needing only 2.1","state":"untouched"},{"id":"Layer 4","remaining":"4.1–4.4; only measure-limit and compact-union lemmas for the route of 4.1 exist","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"84a67a317d3a52e976c28e635fdf7cd091418b0aa0a182182899c319f7947988","roadmap":"GromovHausdorffProkhorov","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: GromovHausdorffProkhorov

This file documents the status of the GromovHausdorffProkhorov roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the whole-carrier identification, the cost of a metric coupling, gluing, and the passage between correspondences and couplings are all in place. Nothing from Layers 2 through 7 has landed yet. That means the distance `ghpEDist`, the class space `GHPSpace`, the estimates, the Polish structure, the rooted versions, the comparisons and random spaces are all still to come. So no headline theorem of the roadmap is proved yet.

### Named results

- **The gluing bound** — when two metric couplings are glued along a middle space whose open sets are measurable, the cost of the glued coupling is at most the sum of the two costs (Abraham–Delmas–Hoscheit, Lemma 4.2). The triangle inequality of item 2.2 will be built on it: [`ghpCost_comp_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Cost.html#TauCeti.ghpCost_comp_le).
- **Compact realization of a coupling** — a finite metric coupling of two compact spaces is realized by isometries into a compact metric space in the carriers' universe, with cost no larger: [`exists_compact_realization`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Realization.html#TauCeti.exists_compact_realization).
- **The common-embedding bound** — two a.e.-measurable isometric embeddings into a common space with measurable open sets induce a coupling. Its cost is at most the Hausdorff distance of the images plus the Lévy–Prokhorov distance of the pushed measures: [`ghpCost_of_isometry_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Cost.html#TauCeti.ghpCost_of_isometry_le).
- **Correspondences versus couplings** — a relation of distortion at most 2η gives a [metric coupling](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/GromovHausdorff/MetricCoupling.html#TauCeti.isMetricCoupling_biInf_of_distortion_le) with [Hausdorff term at most η](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/GromovHausdorff/MetricCoupling.html#TauCeti.hausdorffEDist_le_of_isCorrespondence). Conversely, a coupling with Hausdorff term below r [gives a correspondence of distortion at most 2r](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/GromovHausdorff/MetricCoupling.html#TauCeti.isCorrespondence_and_distortion_le_two_mul_of_hausdorffEDist_lt). These land under different names from the README's `isMetricCoupling_of_isCorrespondence` and `isCorrespondence_of_hausdorffEDist_lt`.

### Notable definitions and infrastructure

- **Measured isometry of the whole carrier** — [`AreMeasuredIsometric`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/MeasuredIsometric.html#TauCeti.AreMeasuredIsometric) asks for an isometry of one whole carrier onto the other that pushes one measure to the other. It is an equivalence relation, and it preserves the diameter, the support and the Gromov–Hausdorff class. It is the intended setoid of `GHPSpace` and the intended zero set of the distance.
- **The cost of a metric coupling** — [`ghpCost`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Cost.html#TauCeti.ghpCost) is the Hausdorff edistance between the two whole carriers plus the Lévy–Prokhorov edistance between the measures, in the glued space. The distance of Layer 2 is meant to be its infimum. Its Hausdorff term has the [explicit sup-inf formula](https://taucetiproject.org/docs/TauCeti/Topology/EMetricSpace/MetricCoupling.html#TauCeti.IsMetricCoupling.hausdorffEDist_range_inl_inr).
- **The bounded-infimum coupling** — [`isMetricCoupling_biInf_of_edist_edist_le`](https://taucetiproject.org/docs/TauCeti/Topology/EMetricSpace/MetricCoupling/Infimum.html#TauCeti.isMetricCoupling_biInf_of_edist_edist_le) turns any set of pairs whose distances differ by at most 2η into a metric coupling. This construction is what the estimates of Layer 3 will feed correspondences through.

### Roadmap coverage

Layer 1 is done: items 1.1 to 1.4 are proved as the README states them. The rooted clause of 1.3 belongs with the rooted cost of Layer 5. Layers 2 to 7 are untouched. A search of the current tree finds no `ghpEDist`, `GHPSpace`, `rootedGHPEDist` or sampled distance law. Two supporting lemmas for the route of 4.1 have landed, but no Layer 4 milestone has. The first is that a weak limit of measures carried by sets converging in Hausdorff distance to L is [carried by the closure of L](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/ProbabilityMeasure/HausdorffLimit.html#MeasureTheory.ProbabilityMeasure.measure_closure_eq_one_of_tendsto_hausdorffEDist). The second is a compactness criterion for countable unions of compact sets.

## The frontier

- **The distance (2.1)** — define `ghpEDist` as the infimum of `ghpCost` over metric couplings. Then prove symmetry, the common-embedding upper bound and its compact converse (both direct from 1.2), the bound by the Lévy–Prokhorov distance on one carrier, the bound by the larger diameter, and invariance under measured isometry. Every input is now available.
- **The triangle inequality (2.2)** — this is essentially `ghpCost_comp_le` applied to near-optimal couplings. It needs only 2.1.
- **Separation (2.3)** — distance zero exactly when the spaces are measured-isometric, following Abraham–Delmas–Hoscheit through finite nets and a diagonal extraction. This is the first substantial proof of the roadmap. Needs 2.1.
- **The class space (2.4)** — `GHPSpace` as a quotient of measured compact subsets of `ℓ^∞`, with the Kuratowski presentation, the metric structure and the forgetful map to `GHSpace`. Needs 2.1–2.3.
- **The correspondence estimate (3.1)** — bound the distance by `η + max η ε` from a correspondence of distortion at most 2η and a measure coupling that puts mass at most ε off it. The coupling side is ready from 1.4. Needs 2.1.
