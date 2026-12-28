<!--tauceti-status:v1 {"roadmap":"HardSphereDynamicsAndKineticLimits","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the pair maps P^{ij}_s and their measure preservation (section 4.5)","state":"partial"},{"id":"Layer 5","remaining":"gluing and time translation, symmetries of trajectories (5.3), the incoming path (5.4) and the good set (5.5)","state":"partial"},{"id":"Layer 6","remaining":"the step map and its measure preservation (6.2), the iteration (6.3) and Alexander's theorem itself (6.4)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"ed0dece076dbb0a0e802532c173bf4ae56e0363811ea5159c9790ead5f21267e","roadmap":"HardSphereDynamicsAndKineticLimits","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: HardSphereDynamicsAndKineticLimits

This file documents the status of the HardSphereDynamicsAndKineticLimits roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Flat position spaces, elastic scattering and phase space with free transport (Layers 1–3) are done. The two-body problem (Layer 4) lacks only the pair maps. Trajectories (Layer 5) now have their definition and uniqueness theorem, and Alexander's theorem (Layer 6) has its near-triple estimate and the short-time set. The flow, Liouville, the ensembles and the Boltzmann–Grad layer (Layers 7–10) have not begun.

### Named results

- **Measure preservation of the two-body map** — for every ε ≥ 0 and s ≥ 0, the relative hard-sphere motion B_s preserves every additive Haar measure on the hard-core region {|a| ≥ ε}, and it is injective once the incoming contact states are removed. This is the roadmap's analytic core, §4.4 ([`measurePreserving_twoBodyMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Measure.html#TauCeti.HardSphere.measurePreserving_twoBodyMap)).
- **Uniqueness of hard-sphere trajectories** — two trajectories on an interval of times that agree at one time agree on the whole interval, for every diameter. This is §5.2, and the flow of Layer 7 will be defined from it ([`IsTrajectory.eqOn`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Trajectory/Uniqueness.html#TauCeti.HardSphere.IsTrajectory.eqOn)).
- **Unit Jacobian of the collision map** — on the non-grazing incoming region, the map sending a relative state to its post-collision free motion has derivative of determinant one ([`det_fderiv_collisionMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Collision/Map.html#TauCeti.HardSphere.det_fderiv_collisionMap)).
- **The near-triple estimate and the short-time bound** — configurations with one particle within ε + η of two others have measure bounded by the squared measure of a thin shell (Gallagher–Saint-Raymond–Texier, Lemma 4.1.1, [`volume_nearTripleSet_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Alexander/NearTriple.html#TauCeti.HardSphere.volume_nearTripleSet_le)). It follows that the configurations excluded from a time step of length δ have measure of order δ² ([`volume_sdiff_shortTimeSet_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Alexander/ShortTime.html#TauCeti.HardSphere.volume_sdiff_shortTimeSet_le)).
- **Pre/post-collisional change of variables** — Θ(v, w, ω) = (σ_ω(v, w), −ω) preserves vol ⊗ vol ⊗ σ_S ([`measurePreserving_collisionScatter_volume`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/CollisionKernel/Scatter.html#TauCeti.HardSphere.measurePreserving_collisionScatter_volume)).

### Notable definitions and infrastructure

- **Hard-sphere trajectories** — paths that move freely between finitely many contact times, are right-continuous, have only outgoing contacts and have the contact scattering of their state as left limit. They come with restriction, free motion between contacts and conservation of momentum and energy ([`IsTrajectory`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Trajectory/Basic.html#TauCeti.HardSphere.IsTrajectory)).
- **The short-time set S_{δ,R}** — the Borel set of configurations on which a time step involves only isolated, non-grazing binary collisions. The step map Φ_δ of Alexander's argument will be defined on it ([`shortTimeSet`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Alexander/ShortTime.html#TauCeti.HardSphere.shortTimeSet)).
- **Flat position spaces** — a single class covers Euclidean space and every lattice torus, and its cover is now [a covering map](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/PositionSpace/Covering.html#TauCeti.HardSphere.FlatPositionSpace.isCoveringMap_cover). As a result, contacts, packing and free transport only need to be stated once ([`FlatPositionSpace`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/PositionSpace.html#TauCeti.HardSphere.FlatPositionSpace)).

### Roadmap coverage

Layers 1, 2 and 3 are done. Layer 1's last two gaps closed: the lattice-torus projection [is a covering map](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/PositionSpace/Torus/Covering.html#TauCeti.HardSphere.LatticeTorus.isCoveringMap_mk), and the torus is path-connected as a quotient of a path-connected group. Layer 4 is done except §4.5: the index has nothing for the pair maps P^{ij}_s. Layer 5 is partial. §5.1 is done apart from time translation, and §5.2 has uniqueness but not gluing. The index finds nothing for the symmetries of trajectories (§5.3), the incoming path (§5.4) or the good set (§5.5), though relabelling, boosts and reversal already commute with contact scattering at the level of configurations. Layer 6 is partial. §6.1 is done. §6.2 has the set S_{δ,R}, its matching property and the complement bound, but not the step map or its measure preservation. §6.3 and §6.4 are untouched. A search finds no flow, densities, ensembles or Boltzmann–Grad statements, so Layers 7–10 are untouched.

## The frontier

- **Pair maps (§4.5)** — define P^{ij}_s and prove that it is measure preserving as a skew product over B_s. All of its inputs are present, and it blocks the step map.
- **Symmetries and gluing of trajectories (§5.2–§5.3)** — the remaining parts are gluing, time translation, time reversal through ℛ, relabelling, translations and boosts for trajectories. The configuration-level commutation lemmas exist.
- **The step map (§6.2)** — define Φ_δ block by block on S_{δ,R} from the pair maps and free steps. Then show that it is the time-δ map of a trajectory and is measure preserving. This needs §4.5 and the uniqueness already proved.
- **The good set (§5.5)** — define the configurations through which a trajectory on ℝ passes, with their invariances. Together with §6.3 this sets up Alexander's theorem (§6.4).
- **The incoming-path convention (§5.4)** — the left-continuous reformulation and its comparison with Deng–Hani–Ma. It is independent of the rest and could be done in parallel.
