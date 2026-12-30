<!--tauceti-status:v1 {"roadmap":"HardSphereDynamicsAndKineticLimits","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the good set G (5.5) and the comparison of the incoming path with Deng–Hani–Ma Definition 1.1 (5.4)","state":"partial"},{"id":"Layer 6","remaining":"the step map Φ_δ and its measure preservation (6.2), the iteration bound (6.3) and Alexander's theorem (6.4)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"invariant and canonical measures, grand canonical ensembles, correlation functions, initial chaos and Maxwellians of every mass (9.2–9.7)","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"f8ad2e4a4ada63afaa5a353628487a1ab282b0c3f3836d53b1f4ca472249f8e0","roadmap":"HardSphereDynamicsAndKineticLimits","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: HardSphereDynamicsAndKineticLimits

This file documents the status of the HardSphereDynamicsAndKineticLimits roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–4 are done: flat position spaces, elastic scattering, phase space with free transport, and the two-body problem, which now includes the pair maps. Trajectories (Layer 5) lack only the good set and the Deng–Hani–Ma comparison. Alexander's theorem (Layer 6) has its estimates but not the step map, and the equilibria layer (Layer 9) has only its Maxwellians. The flow, the Liouville equation and the Boltzmann–Grad limit (Layers 7, 8 and 10) have not begun.

### Named results

- **Measure preservation of the two-body map** — for every ε ≥ 0 and s ≥ 0, the relative hard-sphere motion B_s preserves every additive Haar measure on the hard-core region {|a| ≥ ε}. It is injective once the incoming contact states are removed. This is §4.4, the roadmap's analytic core ([`measurePreserving_twoBodyMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/TwoBody/Measure.html#TauCeti.HardSphere.measurePreserving_twoBodyMap)).
- **Measure preservation of the pair maps** — the N-particle pair map P^{ij}_s is measure preserving from its domain onto its image and injective off the incoming contacts. Pair maps of disjoint pairs commute, which is what the step map of Alexander's argument needs ([`measurePreserving_pairMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/PairMap/Measure.html#TauCeti.HardSphere.measurePreserving_pairMap)).
- **Uniqueness and gluing of trajectories** — two trajectories on an interval that agree at one time agree everywhere, for every diameter ([`IsTrajectory.eqOn`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Trajectory/Uniqueness.html#TauCeti.HardSphere.IsTrajectory.eqOn)). Trajectories on [a, b] and [b, c] that agree at b [glue](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Trajectory/Gluing.html#TauCeti.HardSphere.IsTrajectory.glue) to one on [a, c].
- **Time reversal of trajectories** — if Z is a trajectory on J, then t ↦ ℛ(Z(−t)) is a trajectory on −J. Time translation, relabelling, common translations and Galilean boosts preserve trajectories as well ([`IsTrajectory.reversal`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Trajectory/Symmetries.html#TauCeti.HardSphere.IsTrajectory.reversal)).
- **The near-triple estimate and the short-time bound** — configurations with one particle within ε + η of two others have measure bounded by the squared measure of a thin shell (Gallagher–Saint-Raymond–Texier, Lemma 4.1.1, [`volume_nearTripleSet_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Alexander/NearTriple.html#TauCeti.HardSphere.volume_nearTripleSet_le)). It follows that the configurations excluded from a time step of length δ have measure of order δ² ([`volume_sdiff_shortTimeSet_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Alexander/ShortTime.html#TauCeti.HardSphere.volume_sdiff_shortTimeSet_le)).

### Notable definitions and infrastructure

- **Hard-sphere trajectories** — right-continuous paths that move freely between finitely many contacts, have only outgoing contacts and take the contact scattering of their state as left limit. Their [left-continuous counterpart](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Trajectory/LeftContinuous.html#TauCeti.HardSphere.IsLeftContinuousTrajectory) is equivalent to them through the map σ_M ([`IsTrajectory`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Trajectory/Basic.html#TauCeti.HardSphere.IsTrajectory)).
- **The short-time set S_{δ,R}** — the Borel set of configurations on which a time step involves only isolated, non-grazing binary collisions. The step map Φ_δ will be defined on it ([`shortTimeSet`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Alexander/ShortTime.html#TauCeti.HardSphere.shortTimeSet)).
- **The Maxwellian** — M_{β,u} is a probability density, its law is the Gaussian with mean u and covariance β⁻¹, and it is invariant under collisions. It is the input to the ensembles of Layer 9 ([`maxwellian`](https://taucetiproject.org/docs/TauCeti/Dynamics/HardSphere/Maxwellian.html#TauCeti.HardSphere.maxwellian)).

### Roadmap coverage

Layers 1, 2, 3 and 4 are done. Layer 4 closed with the pair maps of §4.5. Layer 5 is partial. §5.1–§5.3 are done, including time translation, gluing and all five symmetries. §5.4 has the left-continuous trajectories, the equivalence in both directions and finiteness of contact times. The index has no comparison with Deng–Hani–Ma's Definition 1.1, and no good set (§5.5). Layer 6 is partial. §6.1 is done. §6.2 has S_{δ,R}, its matching property and the complement bound, but not the step map Φ_δ. §6.3 and §6.4 have nothing. Layer 9 is partial. §9.1, the Maxwellian, is done, but a search finds no canonical or grand canonical ensembles, correlation functions or Maxwellians of general mass (§9.2–§9.7). A search finds no hard-sphere flow, transported densities or Boltzmann–Grad statements, so Layers 7, 8 and 10 are untouched.

## The frontier

- **The step map (§6.2)** — define Φ_δ block by block on S_{δ,R} from the pair maps and one-particle free steps. Then show that it is the time-δ map of a trajectory, injective and measure preserving. All of its inputs are now present: the pair maps, uniqueness and gluing.
- **The good set (§5.5)** — define the set G of configurations through which a trajectory on ℝ passes, and prove its invariance under trajectories, ℛ, relabelling, translations and boosts. The trajectory symmetries it relies on are done.
- **Iteration and Alexander's theorem (§6.3–§6.4)** — the O(δ) bound on configurations that fail a step, then the null exceptional set λ_N(𝒟̄ ∖ G) = 0. This needs the step map and the good set.
- **Maxwellians of every mass (§9.7)** — ρM_{β,u} with its moments, its Galilean shift and collision invariance, and local Maxwellians. It needs only §9.1 and is independent of the flow.
- **The Deng–Hani–Ma comparison (§5.4)** — identify the incoming path with the dynamics of their Definition 1.1 on Euclidean space with d ≥ 2.
