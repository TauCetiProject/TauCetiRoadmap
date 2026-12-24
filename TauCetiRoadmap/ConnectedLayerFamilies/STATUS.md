<!--tauceti-status:v1 {"roadmap":"ConnectedLayerFamilies","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.2: facet stars, IsNormalComplex, and the two ediam bounds for normal complexes via layering by distance","state":"partial"}],"readme_sha":"bb5e8f4c4a14111796c995d93977c5082b676a76f92b553379f4bab1c9f78ca2","roadmap":"ConnectedLayerFamilies","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: ConnectedLayerFamilies

This file documents the status of the ConnectedLayerFamilies roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–3 are done. Connected layer families, their links and the window families of length `n − d` are in place, and both headline bounds are proved: Larman–Barnette and Kalai–Kleitman. In Layer 4 the corridor bound for arbitrary pure complexes is done. Normal complexes (4.2) have not begun, so neither bound has been carried over to the diameter of a facet graph.

### Named results

- **The Larman–Barnette bound** — a connected layer family of rank `d` and length `N` on `n` points has `2N ≤ (n − 1)·2^d`, for every `d` ([`Finset.IsConnectedLayerFamily.two_mul_length_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/ConnectedLayerFamily/Larman.html#Finset.IsConnectedLayerFamily.two_mul_length_le)).
- **The Kalai–Kleitman bound** — for `d ≥ 1`, the same family has `N + 1 ≤ n^(log₂ d + 1)`, which for large `d` is far smaller than the Larman–Barnette bound ([`Finset.IsConnectedLayerFamily.length_add_one_le_rpow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/ConnectedLayerFamily/KalaiKleitman.html#Finset.IsConnectedLayerFamily.length_add_one_le_rpow)). The recursion behind it is stated on its own ([`Finset.IsConnectedLayerFamily.length_add_one_le_of_half_card`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/ConnectedLayerFamily/KalaiKleitman.html#Finset.IsConnectedLayerFamily.length_add_one_le_of_half_card)).
- **The corridor bound** — any two facets at distance `δ` in the facet graph of a pure complex of rank `d` on `n` points satisfy `(d − 1)·δ + d ≤ C(n, d − 1)`, with no connectivity hypothesis ([`Finset.sub_one_mul_facetGraph_dist_add_le_choose`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/FacetGraph.html#Finset.sub_one_mul_facetGraph_dist_add_le_choose)).
- **The link of a connected layer family** — at an element lying in a member of every layer, the link is a connected layer family of rank one less on the remaining points. This is the induction step of both bounds ([`Finset.IsConnectedLayerFamily.memberSubfamily`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/ConnectedLayerFamily.html#Finset.IsConnectedLayerFamily.memberSubfamily)).
- **Window families** — for `0 < d ≤ n` there is a family of rank `d` and length `n − d` on `Fin n`. Their length is the Hirsch value `n − d`, though some small families are longer ([`TauCeti.exists_isConnectedLayerFamily_length_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/ConnectedLayerFamily.html#TauCeti.exists_isConnectedLayerFamily_length_sub)).

### Notable definitions and infrastructure

- **Connected layer families** — a structure with the README's four conditions: nonempty layers of `d`-subsets of `V`, each set in at most one layer, and the interval condition ([`Finset.IsConnectedLayerFamily`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/ConnectedLayerFamily.html#Finset.IsConnectedLayerFamily)). The link is expressed through Mathlib's `memberSubfamily` rather than a separate `layerLink`.
- **Block restriction** — the union of the first layers ([`TauCeti.blockUnion`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/ConnectedLayerFamily.html#TauCeti.blockUnion)). It is used with truncation, shifting, reversal and change of ground set to cut a family into consecutive blocks that are families in their own right, which is what Santos' block decomposition and the half-split in the Kalai–Kleitman recursion need.
- **The facet graph** — the graph on the members of any family of finite sets in which two members are adjacent when they share all but one element ([`Finset.facetGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/FacetGraph.html#Finset.facetGraph)). 4.2 will layer it by distance.

### Roadmap coverage

Layers 1, 2 and 3 are done. Layer 1 has the definition and the link theorem, Layer 2 the window families, and Layer 3 both 3.1 and 3.2. Layer 4 is partial. 4.1, the facet graph with the corridor bound, is done. 4.2 is not: a search of the documented declarations finds no facet star, no `IsNormalComplex`, and no `ediam` bound for facet graphs.

## The frontier

- **Normal complexes (4.2)** — this is the only milestone left, and nothing now blocks it. Define facet stars and `IsNormalComplex` on top of `Finset.facetGraph`. Then show that layering a normal complex by distance from a facet gives a connected layer family. That yields `2·ediam ≤ (n − 1)·2^d`, and `ediam + 1 ≤ n^(log₂ d + 1)` for nonempty complexes with `d ≥ 1`. The README's route needs only Mathlib's distance and `ediam` API and the two proved bounds.
