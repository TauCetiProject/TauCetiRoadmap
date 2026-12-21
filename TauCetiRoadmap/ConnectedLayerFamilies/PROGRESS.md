# Progress log: ConnectedLayerFamilies

An append-only record of what landed on the ConnectedLayerFamilies roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"5a309293f3896f625e8834d29eb152e18db175a9","prs":[59502],"roadmap":"ConnectedLayerFamilies","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
## ConnectedLayerFamilies: 2026-12-14 to 2026-12-14 (`5a30929` to `12b6876`)

The roadmap's first result is the corridor bound for arbitrary pure complexes ([`Finset.sub_one_mul_facetGraph_dist_add_le_choose`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/FacetGraph.html#Finset.sub_one_mul_facetGraph_dist_add_le_choose), TauCeti#59502): if every facet is a `d`-element subset of an `n`-element set `V`, any two facets at distance `δ` in the facet graph satisfy `(d − 1)·δ + d ≤ C(n, d − 1)`, with no connectivity assumed. This is the counting argument from Santos' corridor estimate, and it is milestone 4.1 of the roadmap in full.

It comes with the [facet graph](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/FacetGraph.html#Finset.facetGraph) itself, on the members of any family of finite sets, with two members adjacent when each has exactly one element outside the other. For a family of `d`-element sets this is adjacency through a shared `(d − 1)`-set ([`Finset.facetGraph_adj_iff_of_card_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/FacetGraph.html#Finset.facetGraph_adj_iff_of_card_eq)), and an extra embedding identifies the facet graph with the induced subgraph of a Johnson graph. The rest of the roadmap has not started. Nothing yet defines connected layer families, links, stars or normal complexes, so the Larman–Barnette and Kalai–Kleitman bounds and their transfer to normal complexes are still ahead.
