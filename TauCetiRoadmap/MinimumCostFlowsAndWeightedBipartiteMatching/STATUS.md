<!--tauceti-status:v1 {"roadmap":"MinimumCostFlowsAndWeightedBipartiteMatching","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2 Egerváry's theorem (matching weight, nonnegative weighted covers, min-max with integral covers); the assignment-problem and 3x3 Examples","state":"partial"}],"readme_sha":"568b01526ac407eb2b87e69207e96fdefbd37712d226de94d1a357472d912057","roadmap":"MinimumCostFlowsAndWeightedBipartiteMatching","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
# Status: MinimumCostFlowsAndWeightedBipartiteMatching

This file documents the status of the MinimumCostFlowsAndWeightedBipartiteMatching roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the optimality theory of minimum-cost flows, is done: both optimality criteria, existence with integrality, shortest-path augmentation and strong duality are proved. Layer 2 is half done: transportation integrality and duality are proved, and Egerváry's theorem on weighted bipartite matchings has not begun.

### Named results

- **Strong duality for minimum-cost flows** — when a feasible flow exists, its least cost equals the greatest dual value of a vertex potential, and costs in an additive subgroup give an optimal potential in that subgroup ([`isLeast_flowCost_isGreatest_dualValue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Duality.html#TauCeti.isLeast_flowCost_isGreatest_dualValue)).
- **Existence and integrality of minimum-cost flows** — if a feasible flow exists, a least-cost one does, and integer bounds and excess (more generally, values in an additive subgroup) give an integer one, whatever the costs ([`exists_isMinCost_mem`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Integrality.html#TauCeti.exists_isMinCost_mem)).
- **The negative-cycle criterion** — a feasible flow has least cost exactly when no directed cycle of residual arrows of positive capacity has negative cost ([`isMinCost_iff_forall_isCycle`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/NegativeCycle.html#TauCeti.isMinCost_iff_forall_isCycle)); its potential form, [reduced-cost optimality](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/ReducedCost.html#TauCeti.isMinCost_iff_exists_isPotential), is proved alongside.
- **Shortest-path augmentation** — pushing any amount up to the bottleneck along a least-cost residual path keeps a flow optimal for the correspondingly shifted supplies and demands ([`isMinCost_residualUpdate_walkAssignment`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Augmentation.html#TauCeti.isMinCost_residualUpdate_walkAssignment)).
- **Transportation integrality and duality** — over any linearly ordered commutative ring, the least cost of a shipment matrix with given row and column sums equals the greatest value of a feasible pair of prices ([`isLeast_transportCost_isGreatest`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Transportation.html#TauCeti.Transportation.isLeast_transportCost_isGreatest)); integral marginals give an [integral optimal plan](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Transportation.html#TauCeti.Transportation.exists_isMinOn_transportCost_mem), and integral costs give [integral optimal prices](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Transportation.html#TauCeti.Transportation.IsTransportPlan.exists_tight_prices_mem).

### Notable definitions and infrastructure

- **Cost of a flow and its residual counterpart** — [`flowCost`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Basic.html#TauCeti.flowCost) and [`residualCost`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Basic.html#TauCeti.residualCost), with the identities that an update along a residual walk shifts the cost by the walk's weight. Every route in Layer 1 reduces a cost comparison to these.
- **The dual function** — [`dualValue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Basic.html#TauCeti.dualValue), the potential-form dual objective, together with [complementary slackness](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Basic.html#TauCeti.flowCost_eq_dualValue_excessAt): a flow at its lower bound on arrows of positive reduced cost and its upper bound on arrows of negative reduced cost has cost equal to the dual value. This is what turns the optimality criteria into duality, and what the transportation prices are read off from.
- **Matrices with prescribed marginals** — [`Matrix.HasMarginals`](https://taucetiproject.org/docs/TauCeti/Data/Matrix/Marginals.html#Matrix.HasMarginals) and the [transport polytope](https://taucetiproject.org/docs/TauCeti/Data/Matrix/Marginals.html#Matrix.transportPolytope), on which a cost of the form row term plus column term depends only on the marginals. This is the setting of the transportation results.

### Roadmap coverage

Layer 1 is done: sections 1.1 to 1.6 are all proved. The parallel-arrows example formalises the Checks of 1.2, 1.3 and 1.6, including the [failure of strong duality without a feasible flow](https://taucetiproject.org/docs/TauCeti/Examples/Combinatorics/Network/MinCostParallelArrows.html#TauCeti.Examples.MinCostParallelArrows.not_bddAbove_dualValue_oneAtTrue). Layer 2 is partial. Section 2.1, transportation integrality and duality, is proved with both integrality conclusions. Section 2.2, Egerváry's theorem, is untouched: a search of the current library finds no matching weight, weighted cover or Egerváry statement. Neither of the layer's two Examples, the assignment problem and the three-by-three Egerváry instance, is formalised.

## The frontier

- **Egerváry's theorem (2.2)** — define the weight of a partial matching and nonnegative weighted covers, and prove that the greatest matching weight equals the least cover total, with an integral cover for integer weights. Everything it needs is in place: the planned route applies integrality and strong duality to a network with one hub vertex.
- **The assignment problem** — the Layer 2 Example that, with unit supplies and demands, some optimal transport plan is a permutation matrix. It should follow directly from the integral optimal plan of 2.1.
- **The Egerváry example** — the complete bipartite graph with three vertices on each side and unit weights, where both sides equal 3. It waits on 2.2.
