<!--tauceti-status:v1 {"roadmap":"HardSphereDynamicsAndKineticLimits","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"connectedness of the lattice torus and the covering-map property of its quotient map","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the pair maps P^{ij}_s and their measure preservation (section 4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"short time steps, iteration and Alexander's theorem itself (sections 6.2-6.4)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"ed0dece076dbb0a0e802532c173bf4ae56e0363811ea5159c9790ead5f21267e","roadmap":"HardSphereDynamicsAndKineticLimits","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
# Status: HardSphereDynamicsAndKineticLimits

This file documents the status of the HardSphereDynamicsAndKineticLimits roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The geometry and the two-body problem are almost complete. Elastic scattering and phase space with free transport (Layers 2 and 3) are done. The two-body problem (Layer 4) now has its measure-preservation theorem and lacks only the pair maps. Flat position spaces (Layer 1) are missing two torus statements. Alexander's theorem (Layer 6) has only its near-triple estimate, and trajectories, the flow, Liouville, the ensembles and the Boltzmann–Grad layer (Layers 5 and 7–10) have not begun.

### Named results

- **Measure preservation of the two-body map** — for every ε ≥ 0 and s ≥ 0, the relative hard-sphere motion B_s preserves every additive Haar measure on the hard-core region {|a| ≥ ε}, and it is injective once the incoming contact states are removed. This is the roadmap's analytic core, §4.4 ([`measurePreserving_twoBodyMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Measure.html#TauCeti.HardSphere.measurePreserving_twoBodyMap)).
- **Unit Jacobian of the collision map** — on the non-grazing incoming region, the map sending a relative state to its post-collision free motion has derivative of determinant one, and so does the two-body map at a fixed time on states that have already collided ([`det_fderiv_collisionMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Collision/Map.html#TauCeti.HardSphere.det_fderiv_collisionMap)).
- **The near-triple estimate** — the configurations in which one particle lies within ε + η of two others have measure bounded by the squared measure of a thin shell, as in Gallagher–Saint-Raymond–Texier Lemma 4.1.1 ([`volume_nearTripleSet_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Alexander/NearTriple.html#TauCeti.HardSphere.volume_nearTripleSet_le)).
- **Pre/post-collisional change of variables** — Θ(v, w, ω) = (σ_ω(v, w), −ω) preserves vol ⊗ vol ⊗ σ_S ([`measurePreserving_collisionScatter_volume`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/CollisionKernel/Scatter.html#TauCeti.HardSphere.measurePreserving_collisionScatter_volume)).
- **The reversal is velocity negation almost everywhere** — ℛ(X, V) = (X, −σ_M V) agrees with (X, −V) off a null set, so it can replace naive time reversal in measure-theoretic arguments ([`reversal_ae_eq_negVelocities`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Configurations/Contact/Measure.html#TauCeti.HardSphere.reversal_ae_eq_negVelocities)).

### Notable definitions and infrastructure

- **Flat position spaces** — a single class covers Euclidean space and every [lattice torus](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/PositionSpace/Torus.html#TauCeti.HardSphere.LatticeTorus), so contacts, packing and free transport only need to be stated once ([`FlatPositionSpace`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/PositionSpace.html#TauCeti.HardSphere.FlatPositionSpace)).
- **The two-body map** — the right-continuous relative motion B_s, equal to free transport after the collision map once a collision has occurred, and [reversible](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Reversal.html#TauCeti.HardSphere.twoBodyMap_reverse). The pair maps and Alexander's short time steps are to be built from it ([`twoBodyMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Map.html#TauCeti.HardSphere.twoBodyMap)).
- **Contact scattering** — σ_M scatters every touching pair along its contact normal when the contacts form a matching. It is the collision rule that Layer 5's trajectories will use, and the time reversal is built on it ([`contactScatter`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Configurations/Contact/Scatter.html#TauCeti.HardSphere.contactScatter)).

### Roadmap coverage

Layers 2 and 3 are done. Layer 4 is done except §4.5. Collision time, the two-body map, the collision map with its unit Jacobian, and now measure preservation and injectivity of B_s (§4.1–§4.4) are all proved. The pair maps P^{ij}_s (§4.5) have not started. Layer 1 is done except that the roadmap's lattice torus is not shown to be connected, and its quotient map is not shown to be a covering map. The library's separate integer torus ℝⁿ/ℤⁿ does [have the covering property](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/FlatTorus/Basic.html#TauCeti.FlatTorus.isCoveringMap_mk), but it is a different type. In Layer 6, §6.1 is done and §6.2–§6.4 are untouched. A search of the index finds nothing for trajectories, the good set, the flow, densities, the ensembles or the Boltzmann–Grad statements, so Layers 5 and 7–10 are untouched.

## The frontier

- **Pair maps (§4.5)** — define P^{ij}_s and prove that it is measure preserving as a skew product over B_s. Its inputs are now all present: §4.4, the linear changes of variables, and the shear and reflection lemmas on products.
- **Trajectories (Layer 5)** — nothing has landed. This means the definition of a trajectory, its uniqueness (§5.2), its symmetries and the good set. The collision rule it needs (§3.3) is available.
- **Short time steps to Alexander's theorem (§6.2–§6.4)** — the near-triple estimate is ready. The step map needs the pair maps (§4.5), and the iteration needs the trajectory uniqueness and gluing of §5.2.
- **Flat torus topology (Layer 1)** — prove that the lattice torus is connected and that its quotient map is a covering map. The proofs for the integer torus ℝⁿ/ℤⁿ elsewhere in the library may adapt.
