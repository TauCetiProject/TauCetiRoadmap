<!--tauceti-status:v1 {"roadmap":"GromovHausdorffProkhorov","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 ghpCost and compact realization, 1.3 gluing bound ghpCost_comp_le, 1.4 metric couplings from correspondences","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"84a67a317d3a52e976c28e635fdf7cd091418b0aa0a182182899c319f7947988","roadmap":"GromovHausdorffProkhorov","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: GromovHausdorffProkhorov

This file documents the status of the GromovHausdorffProkhorov roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundation is in place. The relation that identifies two compact metric probability spaces (item 1.1) is complete. The rest of Layer 1 has not begun, and neither have the Gromov–Hausdorff–Prokhorov distance, its class space, the estimates, the Polish structure, rooted spaces, the comparisons, or random spaces. None of the roadmap's headline theorems has landed yet.

### Notable definitions and infrastructure

- **Measured isometry of the whole carrier** — [`AreMeasuredIsometric`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/MeasuredIsometric.html#TauCeti.AreMeasuredIsometric) holds when an isometry of one whole carrier onto the other pushes one measure to the other. Points outside the support of the measure therefore count, unlike in the Gromov–Prokhorov theory. This relation is the setoid of the future class space `GHPSpace`, and the zero set of the distance in item 2.3 is meant to be exactly this relation (TauCeti#55795).
- **Its basic invariants** — the relation is reflexive, [symmetric for Borel spaces](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/MeasuredIsometric.html#TauCeti.AreMeasuredIsometric.symm) and transitive. It preserves probability measures, the [diameter](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/MeasuredIsometric.html#TauCeti.AreMeasuredIsometric.diam_univ) and the [support](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/MeasuredIsometric.html#TauCeti.AreMeasuredIsometric.exists_image_support) (when source open sets are measurable and the target is Borel). For nonempty compact spaces it [forces equal classes in Mathlib's Gromov–Hausdorff space](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/MeasuredIsometric.html#TauCeti.AreMeasuredIsometric.toGHSpace_eq). Items 2.1 (invariance of the distance) and 2.4 (the forgetful map to `GHSpace`) will consume these facts.

### Roadmap coverage

Layer 1 is partial. Item 1.1 is done as the README states it. Item 1.2 (the cost of a metric coupling, its bound from isometric embeddings and the compact realization) is missing, and so are item 1.3 (gluing along a middle space) and item 1.4 (metric couplings from correspondences). Layers 2 through 7 are untouched: the distance and `GHPSpace`, the estimates, the Polish structure and compactness criterion, the rooted versions, the comparisons with the Gromov–Hausdorff, Gromov–Prokhorov and measured Gromov–Hausdorff notions, and measurability and tightness of random classes.

## The frontier

- **The cost of a metric coupling (1.2)** — define `ghpCost` (the Hausdorff edistance between the carriers plus the Lévy–Prokhorov edistance between the measures, in the glued space). Then prove two things: a pair of isometric embeddings into a common space bounds the cost, and a finite coupling of compact spaces is realized in a compact metric space. Every later layer uses this item.
- **Gluing costs (1.3)** — show that costs add under Tau Ceti's composition of metric couplings, `ghpCost_comp_le`, which feeds the triangle inequality. Needs 1.2.
- **The distance and its basic bounds (2.1–2.2)** — `ghpEDist` as an infimum in `ℝ≥0∞` over metric couplings. It needs symmetry, the bound by the larger diameter, invariance under measured isometry (which uses the item 1.1 facts above) and the triangle inequality. Needs 1.2 and 1.3.
- **Separation (2.3)** — distance zero exactly when the spaces are measured-isometric. This is the first substantial proof of the roadmap, following Abraham–Delmas–Hoscheit through finite nets and a diagonal extraction. Needs 2.1.
- **Correspondences and couplings (1.4)** — build metric couplings from correspondences of bounded distortion, and the converse. Item 1.4 takes `IsCorrespondence` and `distortion` from TopologicalDataAnalysis 5.4. Item 1.4 is the gateway to the estimates of Layer 3.
