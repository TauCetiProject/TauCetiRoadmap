<!--tauceti-status:v1 {"roadmap":"BrownianMap","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 tree-distance identification and rerooting equivariance; all of §1.2 (measurability, existsUnique_starMap) and §1.3 (measured quotient, Brownian map law)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"08ed31e019d3e4b5a2eb421c905e5bad7cdc1a2cb319170864599080394e9b17","roadmap":"BrownianMap","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: BrownianMap

This file documents the status of the BrownianMap roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun. The chain distance $D^*$ of §1.1 exists, with its maximality characterisation, the radial bound and continuity in the times. The rest of Layer 1 has not landed: the tree-distance identification, rerooting, measurability, the measured quotient and the Brownian map law. Layers 2–6 have not begun.

### Named results

- **Maximality of the chain distance** — $D^*_{g,z}$ is the greatest function below the arc cost $A_z$ that satisfies the triangle inequality and vanishes between times coding the same vertex of $T_g$. This is the roadmap's `star_greatest` ([`TauCeti.isGreatest_chainDist`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMap/ChainDistance.html#TauCeti.isGreatest_chainDist)).
- **The radial bound** — for labels constant on tree vertices, $|z(s)-z(t)|\le D^*(s,t)$ ([`TauCeti.abs_sub_le_chainDist`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMap/ChainDistance.html#TauCeti.abs_sub_le_chainDist)). Equality holds when $z$ is smallest at $t$ between the two times ([`TauCeti.chainDist_eq_sub_of_forall_le`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMap/ChainDistance.html#TauCeti.chainDist_eq_sub_of_forall_le)). This is the content of `star_radial` at the first minimum.
- **Continuity of the chain distance** — $D^*$ is jointly continuous in the two times ([`TauCeti.continuous_chainDist`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMap/ChainDistance.html#TauCeti.continuous_chainDist)). It follows from a general principle: a function that satisfies the triangle inequality and is bounded by a continuous cost vanishing on the diagonal is continuous ([`TauCeti.continuous_uncurry_of_triangle_of_le`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Pseudo/TriangleBound.html#TauCeti.continuous_uncurry_of_triangle_of_le)).

### Notable definitions and infrastructure

- **The arc cost** $A_z(s,t)$ ([`TauCeti.arcCost`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMap/ChainDistance.html#TauCeti.arcCost)) is the cost of travelling along whichever contour arc reaches the higher minimum. It is jointly continuous in labels and times, homogeneous, invariant under translation and $4$-Lipschitz in the labels. These are exactly the estimates that §1.2 and Layer 2 will need when labels converge uniformly.
- **The chain distance** $D^*_{g,z}$ ([`TauCeti.chainDist`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMap/ChainDistance.html#TauCeti.chainDist)) is an infimum over the fixed-length cost sets [`TauCeti.chainCosts`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMap/ChainDistance.html#TauCeti.chainCosts). It is symmetric and satisfies the triangle inequality, and it shares the arc cost's homogeneity and translation invariance. Its fixed-$k$ presentation is the form that the compactness argument in §1.2 needs.

### Roadmap coverage

Layer 1 is partial. The part of §1.1 that concerns the chain construction is done: arc cost estimates, `chainCosts`, the infimum, maximality, the radial bound and continuity in the times. Two items of §1.1 remain. One is the identification of $D^*$ on a compatible labelled excursion with the minimum arc cost over vertex representatives (U §2.4). The other is equivariance under cyclic rerooting with recentering; rerooting of the coded tree itself is available ([`TauCeti.codingDist_reroot`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/RealTree/Reroot.html#TauCeti.codingDist_reroot)). Neither §1.2 nor §1.3 has begun. A search of the tree index finds nothing that would realise the closed sublevel sets, `existsUnique_starMap`, the measured quotient or `IsBrownianMapLaw`. Layers 2–6 are untouched. No declarations in the tree index realise the cut successor path, the grid interpolants, the subsequential limits, rerooting of limits, geodesic classification, traversal estimates or the identification $D=D^*$.

## The frontier

- **Measurability of $D^*$ (§1.2)** — closedness of the fixed-$k$ joint sublevel sets in $(g,z,s,t)$ and Borel measurability into $C(I^2,\mathbb R)$, ending with `existsUnique_starMap`. The fixed-$k$ chain costs and the continuity estimates of §1.1 are what this needs.
- **Rest of §1.1** — equivariance of $D^*$ under cyclic rerooting with recentering, which can build on coded-tree rerooting, and the identification with the labelled-tree distance via minimal arc cost over representatives.
- **The measured quotient and the Brownian map law (§1.3)** — the metric quotient, the 1-Lipschitz class map, `IsBrownianMapLaw` and its existence and uniqueness. This depends on §1.2 and on the GromovHausdorffProkhorov and BrownianSnake roadmaps.
- **Cutting along a successor path (§2.1)** — the cut map and `cut_bounds` in the CVS encoding. This is the entry point of Layer 2, and it depends on the PlanarMaps bijection.
