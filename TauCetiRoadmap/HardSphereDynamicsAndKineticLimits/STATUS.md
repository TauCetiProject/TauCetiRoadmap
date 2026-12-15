<!--tauceti-status:v1 {"roadmap":"HardSphereDynamicsAndKineticLimits","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"connectedness of the flat torus and the covering-map property of its quotient map","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"measure preservation of the two-body map B_s (section 4.4) and the pair maps (section 4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"short time steps, iteration and Alexander's theorem itself (sections 6.2-6.4)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"ed0dece076dbb0a0e802532c173bf4ae56e0363811ea5159c9790ead5f21267e","roadmap":"HardSphereDynamicsAndKineticLimits","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: HardSphereDynamicsAndKineticLimits

This file documents the status of the HardSphereDynamicsAndKineticLimits roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Elastic scattering (Layer 2) and configurations, contacts and free transport (Layer 3) are done. Flat position spaces (Layer 1) are done apart from two torus statements. The two-body problem (Layer 4) has its unit-Jacobian collision map, but measure preservation of the two-body map and the pair maps are still to come. Alexander's theorem (Layer 6) has only its near-triple estimate. Trajectories, the flow, Liouville, the ensembles and the Boltzmann–Grad layer (Layers 5 and 7–10) have not begun.

### Named results

- **Unit Jacobian of the collision map** — on the non-grazing incoming region, the map sending a relative state to its post-collision free motion has derivative of determinant one ([`det_fderiv_collisionMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Collision/Map.html#TauCeti.HardSphere.det_fderiv_collisionMap)). It follows that the two-body map at a fixed time has unit Jacobian on states colliding before that time ([`det_fderiv_twoBodyMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Collision/FixedTime.html#TauCeti.HardSphere.det_fderiv_twoBodyMap)).
- **The near-triple estimate** — configurations with one particle within ε + η of two others have measure bounded by the squared measure of a thin shell, as in Gallagher–Saint-Raymond–Texier Lemma 4.1.1 ([`volume_nearTripleSet_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Alexander/NearTriple.html#TauCeti.HardSphere.volume_nearTripleSet_le)).
- **The reversal is velocity negation almost everywhere** — ℛ(X, V) = (X, −σ_M V) agrees with (X, −V) off a null set, so it can replace naive time reversal in the measure-theoretic arguments ([`reversal_ae_eq_negVelocities`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Configurations/Contact/Measure.html#TauCeti.HardSphere.reversal_ae_eq_negVelocities)).
- **Pre/post-collisional change of variables** — Θ(v, w, ω) = (σ_ω(v, w), −ω) preserves vol ⊗ vol ⊗ σ_S ([`measurePreserving_collisionScatter_volume`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/CollisionKernel/Scatter.html#TauCeti.HardSphere.measurePreserving_collisionScatter_volume)).
- **Reversibility of the two-body map** — rerunning the relative motion from its final state with the velocity negated returns the initial state ([`twoBodyMap_reverse`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Reversal.html#TauCeti.HardSphere.twoBodyMap_reverse)).

### Notable definitions and infrastructure

- **Flat position spaces** — one class covers Euclidean space and every [lattice torus](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/PositionSpace/Torus.html#TauCeti.HardSphere.LatticeTorus), so contacts, packing and free transport are stated once ([`FlatPositionSpace`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/PositionSpace.html#TauCeti.HardSphere.FlatPositionSpace)).
- **The two-body map** — the right-continuous relative motion B_s, which equals [free transport after the collision map](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Collision/Map.html#TauCeti.HardSphere.twoBodyMap_eq_collisionMap) once a collision has occurred; Layers 4 to 6 build on it ([`twoBodyMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Map.html#TauCeti.HardSphere.twoBodyMap)).
- **Contact scattering** — σ_M scatters every touching pair along its contact normal when the contacts form a matching. It is the collision rule that trajectories in Layer 5 will use, and it underlies the [reversal](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Configurations/Contact/Scatter.html#TauCeti.HardSphere.reversal) ([`contactScatter`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Configurations/Contact/Scatter.html#TauCeti.HardSphere.contactScatter)).

### Roadmap coverage

Layers 2 and 3 are done. Layer 3's last pieces are now in: contact scattering and reversal are involutions that commute with relabelling and preserve phase volume on the hard-core set. σ_M exchanges the incoming and outgoing boundary pieces and conserves momentum and energy, and hard-core sets on a lattice torus are empty past the packing threshold. Layer 1 is done except that the flat torus is not shown to be connected and its quotient map is not stated to be a covering map. In Layer 4, §4.1–§4.3 are done, including smoothness, injectivity and Haar-measure preservation of the collision map. §4.4 (measure preservation of B_s) is proved only in the README's one-dimensional rectangle example, and §4.5 (pair maps) has not started. In Layer 6, §6.1 is done and §6.2–§6.4 are untouched. Layers 5 and 7–10 are untouched.

## The frontier

- **Measure preservation of the two-body map (§4.4)** — split into colliding and free pieces, show that their images are disjoint and that they cover the target up to a null set, and conclude. Most of the inputs are in place: [Haar preservation by the collision map](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Collision/Volume.html#TauCeti.HardSphere.addHaar_image_collisionMap), its injectivity, and the [null grazing set](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/ExceptionalNull.html#TauCeti.HardSphere.addHaar_grazing_eq_zero).
- **Pair maps (§4.5)** — define P^{ij}_s and prove that it preserves measure as a skew product. The linear changes of variables are available; the step itself waits on §4.4.
- **Trajectories (Layer 5)** — nothing has landed. The collision rule (§3.3) it needed is now available.
- **Short time steps to Alexander's theorem (§6.2–§6.4)** — the near-triple estimate is ready, but the step map needs the pair maps (§4.5) and the trajectory uniqueness and gluing of §5.2.
- **Flat torus topology (Layer 1)** — connectedness of the flat torus and the covering-map property of its quotient map.
