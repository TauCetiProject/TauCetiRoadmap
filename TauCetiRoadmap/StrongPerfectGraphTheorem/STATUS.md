<!--tauceti-status:v1 {"roadmap":"StrongPerfectGraphTheorem","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"rest of §2.3 (connectivity, homogeneous sets, dominated vertices, degree two), line graphs of bipartite graphs, double split graphs, IsBasic","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"d538743a8550985796d32f5c74ae5c18bfcfb0656013aedfde61e0fe8b4f931a","roadmap":"StrongPerfectGraphTheorem","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: StrongPerfectGraphTheorem

This file documents the status of the StrongPerfectGraphTheorem roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. This includes the easy direction of the strong perfect graph theorem and the minimal and minimum imperfect graphs that the hard direction argues against. Layer 2 is partial: Trotignon's lemma, clique blow-ups, the star cutset lemma and the antitwin lemma are proved. The rest of §2.3 and the basic classes beyond bipartite graphs are not yet in the tree. Layers 3 to 10, and with them both headline theorems, have not begun.

### Named results

- **Perfect graphs are Berge** — a perfect graph has no induced odd cycle of length at least five and no complement of one. This is the easy direction of the strong perfect graph theorem ([`SimpleGraph.IsPerfect.isBerge`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Berge.html#SimpleGraph.IsPerfect.isBerge)).
- **Chvátal's star cutset lemma** — a minimal imperfect graph cannot be disconnected by deleting a vertex together with some of its neighbours ([`SimpleGraph.IsMinimalImperfect.not_isStarCutset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/StarCutset.html#SimpleGraph.IsMinimalImperfect.not_isStarCutset)).
- **Olariu's antitwin lemma** — a minimal imperfect graph has no two vertices such that every other vertex is adjacent to exactly one of them ([`SimpleGraph.IsMinimalImperfect.not_antitwins`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/Antitwins.html#SimpleGraph.IsMinimalImperfect.not_antitwins)).
- **Trotignon's characterisation of perfection** — a finite graph is perfect exactly when each induced subgraph has a stable set through any prescribed vertex meeting all its maximum cliques, and exactly when each nonempty one has some such stable set ([`SimpleGraph.isPerfect_tfae_exists_isIndepSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/IndepSet.html#SimpleGraph.isPerfect_tfae_exists_isIndepSet)).
- **Lovász's weighted cover theorem** — if every clique of a finite perfect graph has weight at most `k`, then `k` stable sets cover each vertex exactly as often as its weight. It is proved by colouring the clique blow-up, which [stays perfect](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/CliqueBlowup.html#SimpleGraph.IsPerfect.cliqueBlowup) ([`SimpleGraph.IsPerfect.exists_weighted_cover`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/CliqueBlowup.html#SimpleGraph.IsPerfect.exists_weighted_cover)).

### Notable definitions and infrastructure

- **Minimal and minimum imperfect graphs** ([`SimpleGraph.IsMinimalImperfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/MinimalImperfect.html#SimpleGraph.IsMinimalImperfect), [`SimpleGraph.IsMinimumImperfect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/MinimalImperfect.html#SimpleGraph.IsMinimumImperfect)) are both stable under complement. If some Berge graph is imperfect, then [some graph on some `Fin n` is minimum imperfect](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/MinimalImperfect.html#SimpleGraph.IsBerge.exists_isMinimumImperfect). That gives every theorem of Layer 3 onward its standing hypothesis. Gasparian's bound α·ω < |V| is also [in the tree](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Perfect/MinimalImperfect.html#SimpleGraph.IsMinimalImperfect.indepNum_mul_cliqueNum_lt_natCard).
- **Induced paths and holes** ([`SimpleGraph.Walk.IsInducedPath`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Walk/InducedPath.html#SimpleGraph.Walk.IsInducedPath), [`SimpleGraph.Walk.IsHole`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Walk/InducedPath.html#SimpleGraph.Walk.IsHole)) come with the closing-up lemmas and the parity facts for Berge graphs. Every "this gives an odd hole" step of the later layers will go through them.
- **Star cutsets** ([`SimpleGraph.IsStarCutset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Connectivity/StarCutset.html#SimpleGraph.IsStarCutset)) are the first of the decomposition notions. Skew partitions, the central obstruction of Layers 4 to 10, generalise them.

### Roadmap coverage

Layer 1 is done: §1.1 to §1.4 are all in the tree, including every listed fact about minimal and minimum imperfect graphs. Layer 2 is partial. §2.1, §2.2 and §2.4 are done. §2.3 has the star cutset lemma and the antitwin lemma, but searches found no connectivity statement for minimal imperfect graphs or their complements, no result excluding clique cutsets, homogeneous sets or dominated vertices, and no degree-two characterisation. Nothing was found for §2.5 (perfection of line graphs of bipartite graphs), §2.6 (double split graphs) or §2.7 (`IsBasic`). Layers 3 to 10 are untouched: no 2-joins, homogeneous pairs, skew partitions or Roussel–Rubio lemma appear in the tree.

## The frontier

- **The rest of §2.3** — show that a minimal imperfect graph and its complement are connected and that it has no clique cutset. Rule out homogeneous sets and dominated vertices, and prove that a vertex of degree two forces an odd cycle. The homogeneous-set and connectivity routes reduce to the star cutset lemma, which is now in place. The dominated-vertex and degree-two routes use the colourings of `G ∖ {v}` by `ω` colours, also in place.
- **Line graphs of bipartite graphs are perfect (§2.5)** — König's theorem for simple line graphs. An edge-colouring count for line graphs of bipartite multigraphs is in the tree ([`Graph.IsBipartition.chromaticNumber_lineGraph_eq_sup_incidenceCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Matching/EdgeColoring.html#Graph.IsBipartition.chromaticNumber_lineGraph_eq_sup_incidenceCount)). What remains is the transfer to `SimpleGraph.lineGraph` on any vertex type, and the description of its cliques as stars.
- **Double split graphs (§2.6)** — define `doubleSplitGraph`, prove it perfect by the explicit colouring, and show the class is closed under complement.
- **Basic graphs (§2.7)** — define `IsBasic` and prove basic graphs perfect. This needs §2.5 and §2.6 and closes Layer 2.
- **2-joins and homogeneous pairs (§3.1, §3.2)** — the first decompositions of Layer 3, for which the minimum imperfect hypothesis is now available.
