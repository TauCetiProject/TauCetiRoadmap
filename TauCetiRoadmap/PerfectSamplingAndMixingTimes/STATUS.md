<!--tauceti-status:v1 {"roadmap":"PerfectSamplingAndMixingTimes","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c","ts":"2026-12-14T11:04:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 existence of an optimal strong stationary time; 1.3, 1.4 exact separation of the hypercube walk and top-to-random shuffle","state":"partial"},{"id":"Layer 2","remaining":"all of 2.1-2.4; blocked on CouplingFromThePast's coalescence times and its bound P(T \u003e t) \u003c= l d(t)","state":"untouched"},{"id":"Layer 3","remaining":"visitTime, readOnceSample and their independence with law pi (3.1)","state":"untouched"}],"readme_sha":"e27a882fc49514cb3249737ec47edcd6e59dde91907fbbf5d5d087f9d29f9326","roadmap":"PerfectSamplingAndMixingTimes","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c"}-->
# Status: PerfectSamplingAndMixingTimes

This file documents the status of the PerfectSamplingAndMixingTimes roadmap up until `36c3a6a` (2026-12-14T11:04:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has its first milestone: strong stationary times with a halting state are proved optimal. The rest of Layer 1 is open, and so are Layers 2 and 3 (coalescence times and mixing, and read-once coupling from the past), where nothing has landed.

### Named results

- **The halting state criterion** (Levin–Peres, Proposition 6.14). If a strong stationary time `τ` has a halting state, then `P(τ > t)` equals the separation distance `s_x(t)` at every `t`, so no strong stationary time of the same chain has a smaller tail: [`sepDist_eq_of_haltingState`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/HaltingState.html#TauCeti.Probability.IsStrongStationaryTime.sepDist_eq_of_haltingState). The optimality half also holds on its own, needing only a halting state of positive finite mass: [`measureReal_setOf_lt_le_of_haltingState`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/HaltingState.html#TauCeti.Probability.IsStrongStationaryTime.measureReal_setOf_lt_le_of_haltingState).
- **The converse of the criterion.** On a finite space with a positive invariant measure, the separation bound is attained at time `t` exactly when some state is a halting witness at that time: [`sepDist_eq_iff_exists_haltingState`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/HaltingState.html#TauCeti.Probability.IsStrongStationaryTime.sepDist_eq_iff_exists_haltingState). The roadmap does not ask for this.

### Notable definitions and infrastructure

- **Separation distance and strong stationary times.** The roadmap relies on two pieces that already exist upstream: the [separation distance](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Separation.html#ProbabilityTheory.Kernel.sepDist) and the [strong stationary time](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/StrongStationaryTime.html#TauCeti.Probability.IsStrongStationaryTime) structure, together with its upper bound `s_x(t) ≤ P(τ > t)`. The halting state criterion supplies the matching lower bound.
- **The tail accounting identity.** On every measurable set, the excess of the `t`-step law over `P(τ ≤ t)·π` is exactly the mass carried by paths on which `τ` has not yet occurred: [`measureReal_setOf_lt_inter_preimage`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/HaltingState.html#TauCeti.Probability.IsStrongStationaryTime.measureReal_setOf_lt_inter_preimage). This is the identity the route of 1.2 uses to build an optimal time.
- **Backward and forward compositions of random maps.** The [backward composition](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/CouplingFromThePast/Composition.html#TauCeti.Probability.backwardMap) and the forward composition from CouplingFromThePast 1.1 are in the tree, and they are all that Layer 3 takes from that roadmap.

### Roadmap coverage

Layer 1 is partial: 1.1 is done. Nothing in the tree index realises 1.2 (an optimal strong stationary time exists from every start), 1.3 (the exact separation distance of the hypercube walk) or 1.4 (the same for the top-to-random shuffle). Layers 2 and 3 are untouched: the index has no mean coalescence bound, no randomized tail bounds, no separation formula from an extreme state, no `pathUpdate`, and no `readOnceSample`.

## The frontier

- **An optimal strong stationary time (1.2).** Construct, for every starting state, a strong stationary time with `P(τ > t) = s_x(t)` for all `t`. The construction adds independent uniform variables to the chain, and its stopping probabilities come from the increments of `1 − s_x(t)`. Everything it needs from 1.1 and from `sepDist_add_le` is in place.
- **Read-once coupling from the past (3.1).** Define the visit times of the noise to `C` and `readOnceSample`, then prove that the samples are independent, each with law `π`. Its only supplier from CouplingFromThePast is the composition of maps, which exists, so this layer can start now.
- **The hypercube walk and the top-to-random shuffle (1.3, 1.4).** Prove the exact separation distances as counts of words that are surjective, respectively take at least `n − 1` values. Blocker: the index has no `hypercubeWalk` or `topToRandom` chain from MarkovChainMixing 5.3.
- **Coalescence times and mixing (2.1–2.4).** Blocker: the index has no `backwardCoalescenceTime` or `forwardCoalescenceTime`. It also lacks CouplingFromThePast's equal laws of the backward and forward compositions, the reduction to extreme trajectories, and the bound `P(T > t) ≤ ℓ d̄(t)`. Until CouplingFromThePast supplies these, no milestone of Layer 2 can be stated as written.
