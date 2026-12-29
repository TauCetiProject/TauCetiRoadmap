<!--tauceti-status:v1 {"roadmap":"CriticalRandomGraphs","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 blocks as components with surplus and ranking; §1.3 adaptive exposure and binomial transition; §1.4 surplus factorization","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"4387ea39e780c20a9f95d2f96c7c03fefec0b291d487f3808ecfb97697f539b7","roadmap":"CriticalRandomGraphs","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: CriticalRandomGraphs

This file documents the status of the CriticalRandomGraphs roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the deterministic start of Layer 1 exists: the exploration of a fixed graph, its walk and the reflection identity (§1.1). Matching blocks to components, the conditional edge laws and everything probabilistic in Layers 2–4 have not begun.

### Named results

- **The reflection identity** — at every step, the number of waiting vertices other than the current one equals the height of the exploration walk above its running minimum ([`SimpleGraph.slots_explorationState`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Exploration/Basic.html#SimpleGraph.slots_explorationState)).
- **Restarts are the strict new minima** — up to the final step, nothing is waiting exactly at the boundaries: the start, the strict descending records of the walk and the final step. At each boundary the minimum falls by exactly one ([`SimpleGraph.waiting_explorationState_eq_empty_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Exploration/Basic.html#SimpleGraph.waiting_explorationState_eq_empty_iff), [`SimpleGraph.explorationWalk_succ_of_isExplorationBoundary`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Exploration/Basic.html#SimpleGraph.explorationWalk_succ_of_isExplorationBoundary)).
- **Each vertex is processed once** — every vertex is the current vertex at exactly one step, and the unseen vertices at step k number n − k − 1 minus the height above the running minimum ([`SimpleGraph.existsUnique_current_explorationState_eq_singleton`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Exploration/Basic.html#SimpleGraph.existsUnique_current_explorationState_eq_singleton), [`SimpleGraph.card_unseen_explorationState`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Exploration/Basic.html#SimpleGraph.card_unseen_explorationState)).

### Notable definitions and infrastructure

- **The exploration state and its step** — a pair of processed and waiting sets. A step processes the least waiting vertex, or restarts from the least unprocessed vertex, and replaces it by its unseen neighbours. Everything after this is a statement about this one process ([`TauCeti.ExplorationState`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Exploration/Basic.html#TauCeti.ExplorationState), [`SimpleGraph.explorationState`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Exploration/Basic.html#SimpleGraph.explorationState)).
- **The exploration walk** — it starts at zero and moves by the number of discoveries minus one, frozen after n steps. This is the integer walk that every later layer rescales ([`SimpleGraph.explorationWalk`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Exploration/Basic.html#SimpleGraph.explorationWalk)).
- **Exploration boundaries** — the initial time together with the strict descending records of the walk. These are the cut points that §1.2 is meant to identify with component boundaries ([`SimpleGraph.IsExplorationBoundary`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Exploration/Basic.html#SimpleGraph.IsExplorationBoundary)).

### Roadmap coverage

Layer 1 is partial. §1.1 is done, including the state recurrences, the monotonicity of processed and discovered sets, the edgeless check and the terminal state at step n. §1.2 has nothing in the tree index: no blocks, no identification with connected components and no surplus or opportunities. §1.3 is also empty, with no histories, adaptive exposure or binomial transition. So is §1.4, the surplus factorization. Layers 2 (fluid limit, critical upper bound, coupling, functional limit, late components), 3 (measurable enumeration, regularity of Brownian motion with parabolic drift, matching blocks to excursions, square summability) and 4 (norm convergence, surplus sampling, the marked critical limit) are untouched. A search of the tree index finds no component-size, edge-probability, fluid-curve or drifted-Brownian declarations that would serve them.

## The frontier

- **Blocks are components (§1.2)** — cut [0,n) at the exploration boundaries, show the blocks are exactly the connected components with size r − l, and prove the edge count (r − l − 1) + surplus. Then rank the blocks and identify rank zero with the maximal component size. This needs the component-size API that the roadmap expects from BranchingProcessesAndRandomGraphs. No such declaration turned up in the tree index.
- **Adaptive exposure (§1.3)** — define histories and prove the history characterisation by tested pairs. Then prove the finite conditioning rule and the binomial transition Bin(|Uₖ|, p) for the discoveries under the binomial random graph, which the tree index provides.
- **Surplus factorization (§1.4)** — given the walk, the surplus counts are independent binomials with the opportunity counts as trials. This waits on §§1.2–1.3.
- **The fluid limit and critical upper bound (§§2.1–2.2)** — these need only Layer 1 and the walk's transition law, so they are the first probabilistic targets once §1.3 is in.
