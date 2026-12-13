<!--tauceti-status:v1 {"roadmap":"MinimumCostFlowsAndWeightedBipartiteMatching","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.4 existence and integrality, 1.5 shortest-path augmentation, 1.6 strong duality (weak duality is done)","state":"partial"},{"id":"Layer 2","remaining":"2.1 transportation integrality and duality, 2.2 Egerváry's theorem; both wait on 1.4 and 1.6","state":"untouched"}],"readme_sha":"568b01526ac407eb2b87e69207e96fdefbd37712d226de94d1a357472d912057","roadmap":"MinimumCostFlowsAndWeightedBipartiteMatching","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: MinimumCostFlowsAndWeightedBipartiteMatching

This file documents the status of the MinimumCostFlowsAndWeightedBipartiteMatching roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The optimality theory of minimum-cost flows has started. The cost, residual-cost and dual-function definitions are in place, and both optimality criteria are proved: no negative residual cycle, and a reduced-cost potential. Existence and integrality, augmentation and strong duality are not yet proved, and the transportation and Egerváry layer has not begun.

### Named results

- **The negative-cycle criterion**: a feasible flow with prescribed excess has least cost exactly when every directed cycle of residual arrows with positive residual capacity has nonnegative residual cost ([`isMinCost_iff_forall_isCycle`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/NegativeCycle.html#TauCeti.isMinCost_iff_forall_isCycle)).
- **Reduced-cost optimality**: the same flow has least cost exactly when some vertex potential gives every residual arrow of positive capacity a nonnegative reduced cost ([`isMinCost_iff_exists_isPotential`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/ReducedCost.html#TauCeti.isMinCost_iff_exists_isPotential)).
- **Weak duality for minimum-cost flows**: the dual value of any potential is at most the cost of any feasible flow, so a flow whose cost reaches some dual value is optimal ([`dualValue_le_flowCost`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Basic.html#TauCeti.dualValue_le_flowCost), [`isMinCost_of_flowCost_le_dualValue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Basic.html#TauCeti.isMinCost_of_flowCost_le_dualValue)).

### Notable definitions and infrastructure

- **Cost, residual cost and minimality**: [`flowCost`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Basic.html#TauCeti.flowCost), [`residualCost`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Basic.html#TauCeti.residualCost) and [`IsMinCost`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Basic.html#TauCeti.IsMinCost). They come with the identities the later routes rely on. Updating a flow by a residual assignment shifts its cost by the residual cost ([`flowCost_residualUpdate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Basic.html#TauCeti.flowCost_residualUpdate)). Pushing along a walk costs the walk's weight ([`flowCost_walkAssignment`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Basic.html#TauCeti.flowCost_walkAssignment)). Cost also splits through reduced costs ([`flowCost_eq_sum_add_flowCost_reweight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Basic.html#TauCeti.flowCost_eq_sum_add_flowCost_reweight)).
- **The dual function** [`dualValue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/MinCost/Basic.html#TauCeti.dualValue): this is the potential-form dual objective. Strong duality (1.6) and the transportation and Egerváry dual pairs of Layer 2 are built from it.
- **Closed walks versus cycles**: a weight is conservative exactly when every directed cycle is nonnegative ([`isConservative_iff_forall_isCycle`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Network/Cycle/Weights.html#TauCeti.isConservative_iff_forall_isCycle)). The residual network is handled as a positive-capacity arrow family. Together these connect the cycle criterion to the shortest-path potentials, and the augmentation and strong-duality routes will need the same link.

### Roadmap coverage

Layer 1 is partial. Section 1.1 (costs, residual costs, the dual function and its three identities), 1.2 (the negative-cycle criterion) and 1.3 (reduced-cost optimality) are proved, and the parallel-arrows Checks of 1.2 and 1.3 are formalised as a worked example. Sections 1.4 (existence and integrality), 1.5 (shortest-path augmentation) and 1.6 (duality) are not proved. Of 1.6, only weak duality is in place. Layer 2 (transportation, and Egerváry's theorem) is untouched.

## The frontier

- **Existence and integrality (1.4)**: show that a least-cost flow exists, and that one takes values in an additive subgroup containing the bounds and excess. This needs only the network library and Mathlib, not the new criteria. The planned route pushes flow around undirected cycles of free arrows until the free arrows form a forest. Everything downstream depends on it.
- **Shortest-path augmentation (1.5)**: show that augmenting a least-cost flow along a least-cost residual path keeps it least-cost. Sections 1.2 and 1.3 are in place, so what remains is the shortest-path potential argument from SpanningTreesAndShortestPaths 3.3.
- **Strong duality in potential form (1.6)**: show that the least cost equals the greatest dual value, attained by a potential in the subgroup of the costs. Weak duality is done, and this waits on 1.4.
- **Transportation integrality and duality (2.1)**: this follows from 1.4 and 1.6 on the bipartite network. It cannot start until those land.
- **Egerváry's theorem (2.2)**: the greatest weight of a matching equals the least total of a nonnegative weighted cover. It uses 1.4 and 1.6 on a network with a hub vertex, and is independent of 2.1.
