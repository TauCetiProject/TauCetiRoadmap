<!--tauceti-status:v1 {"roadmap":"SquaredRectanglesAndElectricalNetworks","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"c1c770d5b73fd8935cfcca7ab249a11f40906a70ff2e89bcbef254157b8dacf4","roadmap":"SquaredRectanglesAndElectricalNetworks","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: SquaredRectanglesAndElectricalNetworks

This file documents the status of the SquaredRectanglesAndElectricalNetworks roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. All three layers are proved, and so are the README's worked examples. These are Moroń's rectangles of orders 9 and 10, the second perfect rectangle of order 9, the quarter turn, the grids and the rational-tile check.

### Named results

- **Dehn's theorem** — a rectangle can be tiled by finitely many squares if and only if the ratio of its sides is rational ([`exists_squared_tiling_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/Commensurable.html#TauCeti.exists_squared_tiling_iff)).
- **The integrality theorem of Brooks, Smith, Stone and Tutte** — take a squared rectangle and scale it so that its width is `C`, the spanning-tree weight of its Smith network. Then its height and every square side are integers ([`exists_nat_mul_eq_of_squares`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/SpanningTree.html#TauCeti.RectTiling.exists_nat_mul_eq_of_squares)). Here `C` is literally the [number of spanning trees of the Smith multigraph](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/Multigraph.html#TauCeti.RectTiling.card_spanningTree_smithMultigraph), one edge per square.
- **The rectangle is a resistor** — between the top and the bottom edge, the Smith network has effective resistance `H/W` ([`effResistance_smithNetwork`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/Resistance.html#TauCeti.RectTiling.effResistance_smithNetwork)). Also, each segment's level is `W` times its voltage ([`level_eq_mul_voltage`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/Resistance.html#TauCeti.RectTiling.level_eq_mul_voltage)).
- **Kirchhoff's count for tiles** — the net width of the tiles between two segments, divided by `W`, is the expected signed crossing of their wire by the top-to-bottom path in the weighted uniform spanning tree ([`sub_div_W_eq_integral_pathCrossing`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/SpanningTree.html#TauCeti.RectTiling.sub_div_W_eq_integral_pathCrossing)).
- **Commensurability** — if every tile has rational aspect ratio, then so does the rectangle, and every tile side is a rational multiple of `W` ([`exists_rat_of_forall_exists_rat`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/Commensurable.html#TauCeti.RectTiling.exists_rat_of_forall_exists_rat)). The statement is proved for any subfield of ℝ in place of ℚ ([`H_div_W_mem`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/Commensurable.html#TauCeti.RectTiling.H_div_W_mem)). The proof uses biadditive functions of width and height that are additive over finite tilings, not the README's forest-formula route.

### Notable definitions and infrastructure

- **The Smith network.** The [Smith network](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/SmithNetwork.html#TauCeti.RectTiling.smithNetwork) is built on the segments of a [rectangle tiling](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/Basic.html#TauCeti.RectTiling). Each tile is a wire of conductance width over height. This is the dictionary that lets Tau Ceti's library of effective resistance, voltage and spanning trees act on tilings. The quotient definition of segments is also shown to agree with the geometric one: segments are [the connected components of the union of horizontal sides](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/Segment.html#TauCeti.RectTiling.isComponentFamily_segmentSet).
- **Kirchhoff's laws for the levels.** The level is [harmonic off the two poles](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/Kirchhoff.html#TauCeti.RectTiling.harmonicAt_level), with [total current `W`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/Kirchhoff.html#TauCeti.RectTiling.sum_cond_mul_level_sub_eq_W) out of the top edge. These are the two facts that turn the library's general resistance theorems into statements about rectangles.
- **Spanning trees of a squared rectangle as a determinant.** The [spanning-tree weight](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/IncMatrix.html#TauCeti.RectTiling.sum_prod_edgeCond_smithNetwork_eq_intCast_det) is an integer determinant built from the incidence matrix of tiles and segments. The Laplacian factors tile by tile through that matrix. In a perfect rectangle no two squares are parallel, so the weight is simply the number of spanning trees. This is what makes the concrete counts in the examples (66, 64, 69, 130) checkable.

### Roadmap coverage

All three layers are done.

- **Layer 1.** §1.1 was already in place. Connectivity of the Smith network, [the poles](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/Poles.html#TauCeti.RectTiling.level_poles), Kirchhoff's node law and the total current are now proved.
- **Layer 2.** The effective resistance `H/W`, levels as voltages and [the area identity](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tiling/Rectangle/Kirchhoff.html#TauCeti.RectTiling.sum_mul_eq_W_mul_H) are proved.
- **Layer 3.** Commensurability, Dehn's theorem, integrality and Kirchhoff's count are proved.
- **Examples.** The README's examples are formalised with the numbers it lists.

## The frontier

- **The roadmap's targets.** Nothing remains. Every target the README names is in the tree index.
- **Duality and the converse construction.** The README places outside its scope two further results. One is the quarter-turn duality between a tiling and its rotated tiling. The other is the construction of a tiling from a planar two-pole network. Both need plane embeddings of graphs. The quarter turn of Moroń's rectangle is checked here only as a worked example, not as a general duality theorem.
- **Small orders and perfect squared squares.** The README also places outside its scope the theorem that no perfect squared rectangle has order below 9, and the existence of perfect squared squares. I found nothing realising either in the tree index.
