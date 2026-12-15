<!--tauceti-status:v1 {"roadmap":"ConnectedLayerFamilies","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"IsConnectedLayerFamily, layerLink, and the theorem that the link at a common element is a family of rank d on V \\ {e}","state":"untouched"},{"id":"Layer 2","remaining":"the window family of length n − d on Fin n (2.1)","state":"untouched"},{"id":"Layer 3","remaining":"the Larman–Barnette bound 2N ≤ (n − 1)·2^d and the Kalai–Kleitman bound N + 1 ≤ n^(log₂ d + 1)","state":"untouched"},{"id":"Layer 4","remaining":"4.2: facet stars, IsNormalComplex, and the two ediam bounds for normal complexes via layering by distance","state":"partial"}],"readme_sha":"bb5e8f4c4a14111796c995d93977c5082b676a76f92b553379f4bab1c9f78ca2","roadmap":"ConnectedLayerFamilies","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: ConnectedLayerFamilies

This file documents the status of the ConnectedLayerFamilies roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first half of Layer 4 has landed: the facet graph of a family of finite sets and the corridor bound for arbitrary pure complexes. Connected layer families (Layers 1–3), and the normal complexes of 4.2 that depend on them, have not begun. That leaves both headline bounds, Larman–Barnette and Kalai–Kleitman, unproved.

### Named results

- **The corridor bound** — if every facet of a pure complex is a `d`-element subset of an `n`-element set, any two facets at distance `δ` in the facet graph satisfy `(d − 1)·δ + d ≤ C(n, d − 1)`, with no connectivity hypothesis. Facets in different components have distance `0`, and the bound still holds there. This is the count behind Santos' corridor estimate ([`Finset.sub_one_mul_facetGraph_dist_add_le_choose`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/FacetGraph.html#Finset.sub_one_mul_facetGraph_dist_add_le_choose)).

### Notable definitions and infrastructure

- **The facet graph** — a simple graph on the members of any family of finite sets, with two members adjacent when each has exactly one element outside the other. For `d`-element facets this means they are distinct and share `d − 1` elements ([`Finset.facetGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/FacetGraph.html#Finset.facetGraph), [`Finset.facetGraph_adj_iff_of_card_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/FacetGraph.html#Finset.facetGraph_adj_iff_of_card_eq)). 4.2 will layer this graph by distance from a facet.
- **The Johnson-graph embedding** — for a family of `k`-element sets, the facet graph is the induced subgraph of the Johnson graph `J(|α|, k)` on its members ([`Finset.facetGraphEmbedding`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/FacetGraph.html#Finset.facetGraphEmbedding)). This goes beyond what the README asks for.

### Roadmap coverage

Layer 4 is partial: 4.1 (the facet graph and the corridor bound) is done, and 4.2 (stars, normality and the diameter bounds for normal complexes) is not. Layers 1, 2 and 3 are untouched. A search of the documented declarations finds no connected layer family, link, window family, or Larman–Barnette or Kalai–Kleitman bound.

## The frontier

- **Connected layer families and links (1.1)** — the definition `IsConnectedLayerFamily` and the link `layerLink e L` are still needed, along with the proof that the link at an element common to every layer is a family of rank one less on `V \ {e}`. All of Layers 2–3 and 4.2 rest on this, and it needs only Mathlib finite sets.
- **Windows (2.1)** — once 1.1 exists, a connected layer family of length `n − d` on `Fin n` for `1 ≤ d ≤ n`, from consecutive intervals. This is a short check.
- **The Larman–Barnette form (3.1)** — `2N ≤ (n − 1)·2^d` for every family, by induction on rank through Santos' block decomposition. It needs 1.1.
- **The Kalai–Kleitman form (3.2)** — `N + 1 ≤ n^(log₂ d + 1)` for `d ≥ 1`, by strong induction on `n` with the real-power estimate the README spells out. It needs 1.1.
- **Normal complexes (4.2)** — define stars and `IsNormalComplex` on top of the existing facet graph. Then prove that layering a normal complex by distance from a facet gives a connected layer family, so that 3.1 and 3.2 bound `ediam` of the facet graph. It is blocked on 3.1 and 3.2.
