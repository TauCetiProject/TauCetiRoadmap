<!--tauceti-status:v1 {"roadmap":"SingularRicciFlows","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Ricci flow spacetimes with metric and Ricci equation; curvature scale, completeness, canonical neighbourhoods, singular Ricci flows, surgery spacetimes","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"42f28755c8193f46b5ac559f09522a14bef06b0c7acd758a522f73b02d8869b5","roadmap":"SingularRicciFlows","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: SingularRicciFlows

This file documents the status of the SingularRicciFlows roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 1 exists so far: worldlines, survival intervals, bad worldlines and product domains, built on a spacetime that has a clock but no metric yet. The rest of Layer 1 has not begun: Ricci flow spacetimes with their metric, curvature scale, completeness, the canonical neighbourhood assumption, singular Ricci flows and the spacetime of a surgery flow. Neither have Layers 2–7: `κ`-solutions, compactness and existence, the basic theory, uniqueness and stability, families, and long-time behaviour.

### Named results

- **Maximal product domain with a prescribed slice**: inside a time window, the largest product domain with a given slice is what you get by following every point of the slice over their common survival interval ([`isGreatest_productDomain`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Spacetime/Worldline.html#TauCeti.SpacetimeClock.isGreatest_productDomain)). This is the domain half of Bamler–Kleiner 2017, Lemma 2.10.
- **Worldlines are maximal integral curves**: the chosen worldline is an integral curve of `∂_t` on its whole survival interval, with a one-sided derivative at time zero when it survives there ([`isMIntegralCurveOn_worldline`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Spacetime/Worldline.html#TauCeti.SpacetimeClock.isMIntegralCurveOn_worldline)). It is also unique there ([`eqOn_worldline`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Spacetime/Worldline.html#TauCeti.SpacetimeClock.eqOn_worldline)).
- **Characterisation of bad worldlines**: a worldline is born at a positive time exactly when it misses some positive time up to its base time ([`isBadWorldline_iff_exists_notMem`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Spacetime/Worldline.html#TauCeti.SpacetimeClock.isBadWorldline_iff_exists_notMem)). Such a worldline never contains its birth time.

### Notable definitions and infrastructure

- **The spacetime clock** ([`SpacetimeClock`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Spacetime/Worldline.html#TauCeti.SpacetimeClock)): the temporal data of a spacetime, namely a time function without critical points that defines the initial boundary, and a time vector pointing inward along it. Survival, worldline images and product domains are all stated against it. Existence of worldlines on segments needs no Hausdorff assumption.
- **The product spacetime of a classical flow**: the metric `dt² + g(t)` on `M × J` ([`productSpacetimeMetric`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Spacetime/Product/Metric.html#TauCeti.Manifold.productSpacetimeMetric)). On it, the horizontal Ricci equation along worldlines is [equivalent to the slicewise Ricci flow](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Spacetime/Product/Basic.html#TauCeti.Manifold.hasDerivWithinAt_productHorizontalInner_neg_two_mul_ricciTensor_iff). This supplier material is in the tree, but it is not yet connected to the clock above.

### Roadmap coverage

Layer 1 is partial. §1.1 has its worldline, survival, bad-worldline and product-domain items. Still missing from §1.1 are the Ricci flow spacetime with its metric on `ker dt` and Ricci equation, slices as embedded submanifolds, parabolic neighbourhoods, spacetime maps and isometries, the spacetime and quasiparabolic metrics, and the converse "every worldline defined on all of `[0, T)` gives a product spacetime". §§1.2–1.5 have not begun. A search of the tree index found nothing for the curvature scale `ρ`, `r`-completeness, `κ`-solutions in this roadmap's sense, the canonical neighbourhood assumption, singular Ricci flows, continuity of the injectivity radius in the metric, or `r_initial`. Layers 2 through 7 are untouched: there is no Bryant soliton, no `κ`-solution classification, no locally controlled compactness, no harmonic map heat flow between spacetimes, and none of the long-time results owned here. The extinction-time machinery for the width in the tree is Poincare3D's supply, not this roadmap's §7.2 extension.

## The frontier

- **Ricci flow spacetime structure**: equip the clock with a metric on `ker dt` and the equation `L_{∂_t} g = −2 Ric(g)`, then prove slices are embedded three-manifolds and that slabs `𝓜_{[a,∞)}` are spacetimes. Everything after §1.1 waits on this.
- **Lemma 2.10 in full**: identify the maximal product domain over a compact union of slice components with the product spacetime of the maximal Ricci flow. The domain half is proved. The rest needs the structure above and RicciFlow §3.1's maximal flows.
- **Parabolic neighbourhoods and unscathedness**: `P(x, a, b)` as a worldline image of a ball. The worldline-image API should make this short once slices carry distances.
- **Curvature scale and completeness (§1.2)**: `ρ`, its comparison with `|Rm|`, `(r₀, t₀)`-completeness and its equivalence with the `|Rm|` form at `r₀ = 0`.
- **`κ`-solutions and canonical neighbourhoods (§1.3)**: the bridge to Poincare3D §4.1's ancient `κ`-solutions, which is the gate to Layer 2.
