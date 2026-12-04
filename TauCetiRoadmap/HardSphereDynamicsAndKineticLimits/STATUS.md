<!--tauceti-status:v1 {"roadmap":"HardSphereDynamicsAndKineticLimits","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"connectedness of the flat torus and the covering-map property of its quotient map","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"contact scattering and time reversal (section 3.3); emptiness of hard-core sets past the packing threshold","state":"partial"},{"id":"Layer 4","remaining":"collision map with unit Jacobian, measure preservation of the two-body map, pair maps (sections 4.3-4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"ed0dece076dbb0a0e802532c173bf4ae56e0363811ea5159c9790ead5f21267e","roadmap":"HardSphereDynamicsAndKineticLimits","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: HardSphereDynamicsAndKineticLimits

This file documents the status of the HardSphereDynamicsAndKineticLimits roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Elastic scattering (Layer 2) is done, and the flat position spaces of Layer 1 are done apart from two small torus statements. Configurations and free transport (Layer 3) and the two-body problem (Layer 4) are partial: the two-body map exists, but its unit-Jacobian measure preservation, the analytic core of the roadmap, is not proved yet. Trajectories, Alexander's theorem, the flow, Liouville, the equilibrium ensembles and the Boltzmann–Grad layer (Layers 5–10) have not begun.

### Named results

- **Reversibility of the two-body map** — rerunning the relative two-sphere motion from its final state with the velocity negated returns the initial state, contact cases included ([`twoBodyMap_reverse`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Reversal.html#TauCeti.HardSphere.twoBodyMap_reverse)).
- **The collision time is the first contact** — for an approaching pair with nonnegative discriminant, the smaller root τ is the least nonnegative time at which the separation equals ε ([`isLeast_collisionTimes`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Collision/Time.html#TauCeti.HardSphere.isLeast_collisionTimes)).
- **Pre/post-collisional change of variables** — Θ(v, w, ω) = (σ_ω(v, w), −ω) preserves vol ⊗ vol ⊗ σ_S ([`measurePreserving_collisionScatter_volume`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/CollisionKernel/Scatter.html#TauCeti.HardSphere.measurePreserving_collisionScatter_volume)) and the hard-sphere kernel ((w − v)·ω)₊ ([`collisionKernel_collisionScatter`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/CollisionKernel/Scatter.html#TauCeti.HardSphere.collisionKernel_collisionScatter)).
- **The total cross-section formula** — ∫_{S^{d−1}} ⟨k, ω⟩₊ dσ_S = ω_{d−1}|k| for d ≥ 1 ([`integral_positive_inner_toSphere`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/HaarToSphere/NormalMoment.html#MeasureTheory.integral_positive_inner_toSphere)).
- **The packing bound** — on a flat position space, disjoint half-radius balls bound the number of ε-separated points by the total volume ([`packing_bound`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/PositionSpace/Packing.html#TauCeti.HardSphere.FlatPositionSpace.packing_bound)).

### Notable definitions and infrastructure

- **Flat position spaces** — one class covers Euclidean space and every flat torus through a cover, an injectivity radius and a locally Euclidean measure, so that contact normals and free transport are stated once ([`FlatPositionSpace`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/PositionSpace.html#TauCeti.HardSphere.FlatPositionSpace)).
- **Lattice tori** — the README's `FlatTorus` is realised as [`LatticeTorus`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/PositionSpace/Torus.html#TauCeti.HardSphere.LatticeTorus), with Haar measure of total mass the covolume, integrals of periodic functions over any fundamental domain, and scaling. The unit torus is identified with `UnitAddTorus` by a [measure-preserving map](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/PositionSpace/UnitTorus/Coordinates.html#TauCeti.HardSphere.UnitFlatTorus.measurePreserving_coordEquiv) that is not an isometry.
- **The two-body map** — the right-continuous relative motion B_s, with the [semigroup law](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Map.html#TauCeti.HardSphere.twoBodyMap_add) at nonnegative times; Layers 4 to 6 build on it ([`twoBodyMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Map.html#TauCeti.HardSphere.twoBodyMap)).

### Roadmap coverage

Layer 2 is done, scattering identities and §2.2 included. Layer 1 is done except that the flat torus is not shown to be connected and its quotient map is not stated to be a covering map. The rest is in place, including the unit-torus and 2ℤ × ℤ checks and shells. Layer 3 is partial. Hard-core sets, contacts, contact normals, signed boundary pieces and their null sets, the free flow and its measure preservation, and conservation of momentum and energy under a general matching update are all there. The contact scattering σ_M and the reversal ℛ of §3.3 are not, and neither is emptiness of the hard-core set beyond the packing threshold. In Layer 4, §4.1 and §4.2 are done, and §4.3 has the derivatives of τ and of the contact point. The collision map and its unit Jacobian (§4.3), measure preservation of B_s (§4.4) and the pair maps (§4.5) remain. Layers 5–10 are untouched.

## The frontier

- **Contact scattering and time reversal (§3.3)** — specialise the existing [matching update](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Scattering/Matching.html#TauCeti.HardSphere.matchingVelocityScatter) to the contact matching with normals ν_ij to define σ_M and ℛ. Then prove that they are involutions preserving λ_N, and that ℛ agrees with (X, −V) off a null set.
- **The collision map's unit Jacobian (§4.3)** — define C on the non-grazing incoming region and prove det DC = 1. The derivatives of τ and q are available, along with [determinant one for shears](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Prod.html#LinearMap.det_shear).
- **Measure preservation of the two-body map (§4.4)** — split into colliding and free pieces and apply the change of variables. The [grazing set is already null](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/ExceptionalNull.html#TauCeti.HardSphere.addHaar_grazing_eq_zero). This depends on §4.3.
- **Pair maps (§4.5)** — the pair map P^{ij}_s itself is undefined. Its linear ingredients are in place: the [difference-and-sum change has determinant 2^d](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Prod.html#TauCeti.LinearMap.det_prodSubAdd), and [splitting off a pair preserves product measure](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/Pi.html#MeasureTheory.measurePreserving_piFinPair).
- **Trajectories (Layer 5)** — nothing has landed yet. Trajectories need §3.3 for the collision rule, and Alexander's theorem (Layer 6) needs all of Layer 4.
