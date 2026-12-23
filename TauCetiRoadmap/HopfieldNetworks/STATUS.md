<!--tauceti-status:v1 {"roadmap":"HopfieldNetworks","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"IsStableState and its sign characterisation (§1.2); the corollary that a global energy minimiser is stable","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"e8e0ab012cdadc441fef4c248ffb64a4b9e1fd2f80df0ffc4e9a73ba34f65d39","roadmap":"HopfieldNetworks","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: HopfieldNetworks

This file documents the status of the HopfieldNetworks roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly done. The local field, the Hopfield energy, the single-unit update and strict energy descent are all proved, but the stability predicate of §1.2 has not been defined. Nothing has begun on asynchronous trajectories, the synchronous period-two theorem, Hebbian storage or the modern Hopfield network.

### Named results

- **Energy descent for single-unit updates.** For symmetric weights with a nonnegative self-coupling at the updated unit, every update that changes the configuration strictly lowers the energy. This is the §1.3 target, with the diagonal condition needed only at the updated unit: [`Matrix.IsSymm.hopfieldEnergy_asyncUpdate_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/Hopfield/Energy.html#Matrix.IsSymm.hopfieldEnergy_asyncUpdate_lt).
- **The flip formula.** For symmetric weights, flipping unit `i` changes the energy by `2 s_i h_i − 2 W i i`, with the spin and field taken before the flip. This is the step of §1.1 that the descent theorem uses: [`Matrix.IsSymm.hopfieldEnergy_bitFlip_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/Hopfield/Energy.html#Matrix.IsSymm.hopfieldEnergy_bitFlip_sub).

### Notable definitions and infrastructure

- **The Hopfield energy and local field**, defined on Tau Ceti's spins and Ising energy as the Conventions prescribe, with the diagonal term included in the field: [`Matrix.hopfieldEnergy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/Hopfield/Energy.html#Matrix.hopfieldEnergy) and [`Matrix.localField`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/Hopfield/Energy.html#Matrix.localField).
- **The single-unit update with the keep-on-a-tie rule.** It is characterised by [`Matrix.asyncUpdate_eq_self_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/Hopfield/Energy.html#Matrix.asyncUpdate_eq_self_iff): an update leaves a configuration fixed exactly when the field vanishes or agrees in sign with the spin. This is the unit-by-unit content of the stability criterion in §1.2, and every later layer is stated in terms of this update: [`Matrix.asyncUpdate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/Hopfield/Energy.html#Matrix.asyncUpdate).

### Roadmap coverage

Layer 1 is partial. §1.1 (field, energy, flip formula) and §1.3 (energy descent) are proved, and so is the update of §1.2. Still missing from that layer are the predicate `IsStableState` with its characterisation, and the corollary that a global energy minimiser is stable. Layers 2 (asynchronous trajectories and convergence under fair schedules), 3 (the synchronous period-two theorem), 4 (Hebbian weights and retrieval) and 5 (the modern Hopfield network) are untouched. A search of the tree index finds no `asyncTraj`, `syncUpdate`, `hebb`, `modernEnergy` or `modernUpdate`. The suppliers that Layer 5 names from Tau Ceti, the soft maximum with its derivative and its bound by the largest term, are present.

## The frontier

- **Stable configurations (§1.2).** Define `IsStableState` and prove that it holds exactly when every unit's field is zero or has the sign of its spin. This is almost immediate from `asyncUpdate_eq_self_iff`. Then derive the corollary of §1.3 that a global energy minimiser is stable, which closes Layer 1.
- **Finitely many changes (§2.1).** Define the trajectory `asyncTraj` along a schedule and bound the number of change times by `2ⁿ − 1`. Energy descent is already in place, so what remains is the counting over distinct configurations.
- **Convergence under fair schedules (§2.2).** This follows from §2.1 and the stability predicate, and needs nothing further.
- **The period-two theorem (§3.1).** Define `syncUpdate` and prove that every orbit has eventual period one or two for symmetric weights, by the Goles–Olivos Lyapunov argument with the perturbed weights `W + εI`. It needs only Layer 1.
- **Modern Hopfield network (§§5.1–5.3).** The energy, the update and its derivative, then descent with the quadratic gain. This layer is independent of the binary layers, and its Tau Ceti suppliers are already present.
