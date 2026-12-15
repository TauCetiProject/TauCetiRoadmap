<!--tauceti-status:v1 {"roadmap":"AgeingClassesAndCoherentSystems","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"dual, minimal paths and cuts, system lifetime; Esary–Proschan bounds, power and product inequalities, S-shape","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"7cc0779b74d92e522387b193a424fa8e340fb9a75417a496bc1af43f1a6facf5","roadmap":"AgeingClassesAndCoherentSystems","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: AgeingClassesAndCoherentSystems

This file documents the status of the AgeingClassesAndCoherentSystems roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has its definitions of systems and the reliability function, the identity linking reliability to component lifetimes, and the monotonicity results of §1.2. Its four headline inequalities have not been proved. Layers 2 and 3 (the ageing classes and their closure under systems) have not begun.

### Named results

- **The reliability identity for lifetimes** — Take independent component lifetimes and any family of working sets. The probability that the set of components still alive at time t is a working set equals the reliability function at the component survival probabilities ([`measureReal_aliveSet_mem`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/AliveSet.html#TauCeti.Reliability.measureReal_aliveSet_mem)).
- **Pivotal decomposition** — For every real vector p, h(p) = pᵢ h(1ᵢ, p) + (1 − pᵢ) h(0ᵢ, p). The reliability function is therefore affine in each coordinate, and this is the induction step the remaining Layer 1 inequalities are built on ([`reliability_eq_mul_update_one_add_mul_update_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/CoherentSystem.html#TauCeti.Reliability.reliability_eq_mul_update_one_add_mul_update_zero)).
- **Monotonicity of reliability** — For a family of working sets closed upwards, h is nondecreasing on [0, 1]^ι ([`reliability_mono`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/CoherentSystem.html#TauCeti.Reliability.reliability_mono)).
- **Strict monotonicity for coherent systems** — If the other coordinates lie in (0, 1), setting a coordinate to 1 gives strictly higher reliability than setting it to 0 ([`reliability_update_zero_lt_one`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/CoherentSystem.html#TauCeti.Reliability.reliability_update_zero_lt_one)).

### Notable definitions and infrastructure

- **Monotone and coherent systems** ([`IsMonotoneSystem`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/CoherentSystem.html#TauCeti.Reliability.IsMonotoneSystem), [`IsCoherent`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/CoherentSystem.html#TauCeti.Reliability.IsCoherent)) — Systems are finsets of working sets, as in the README's conventions, and coherent systems are shown to be monotone when there is at least one component.
- **The reliability function** ([`reliability`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/CoherentSystem.html#TauCeti.Reliability.reliability)) — Defined as a polynomial on all of ℝ^ι, with bounds in [0, 1] on the unit cube. This is the object every inequality of Layers 1 and 3 is about.
- **The alive set** ([`aliveSet`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/AliveSet.html#TauCeti.Reliability.aliveSet)) — The set of components still alive at time t. The lifetimes giving a fixed alive set form a box, which is how product measures enter.

### Roadmap coverage

Layer 1 is partial. §1.1 has its theorem but not all its definitions: `dual`, `minimalPaths`, `minimalCuts`, `parallelSystem` and the system `lifetime` do not appear in the tree index. §1.2 is done. §§1.3–1.6 (the Esary–Proschan bounds, the power inequality, the product inequality and the S-shape) are not proved. Layer 2 is untouched: the index holds no IFR, IFRA, NBU, NBUE or DFR classes. Layer 3, the IFRA and NBU closure theorems and the parallel-exponential example, is untouched.

## The frontier

- **Power and product inequalities (§§1.4, 1.5)** — h(p)^α ≤ h(p^α) and h(pq) ≤ h(p) h(q) for families closed upwards. Both are inductions on the number of components through the pivotal decomposition, which is already in place. The remaining work is that induction and the two-variable inequality for real powers.
- **Duality, paths and cuts, system lifetime** — `dual`, `minimalPaths`, `minimalCuts` and `lifetime`, together with the identity h_dual(p) = 1 − h(1 − p) and the event identity for the lifetime of a monotone system. The S-shape, the Esary–Proschan bounds and all of Layer 3 need these.
- **The S-shape (§1.6)** — This needs §1.4 and duality, then the polynomial argument that h(p) = p cannot hold identically for a coherent system with at least two components.
- **Ageing classes (Layer 2)** — The IFR characterisation by conditional survival and the chain IFR ⇒ IFRA ⇒ NBU ⇒ NBUE need only [`TauCeti.LogConcave`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/LogConcave.html#TauCeti.LogConcave) and Mathlib. The convolution theorem waits on StochasticOrders 3.4. The tree index has the [hazard-rate order](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.HazardRateLE) but no `HazardRateLE.conv`. The mixture theorem for DFR has no external blocker.
- **Esary–Proschan bounds (§1.3)** — These are blocked on Harris's inequality for product measures (ImportanceSamplingAndVarianceReduction 4.1, `covariance_nonneg_of_monotone`), which a search of the tree index did not find.
