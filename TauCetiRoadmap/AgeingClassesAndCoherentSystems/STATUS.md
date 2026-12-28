<!--tauceti-status:v1 {"roadmap":"AgeingClassesAndCoherentSystems","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"dual, minimal paths and cuts, parallel system, system lifetime; the Esary–Proschan bounds and the S-shape","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"7cc0779b74d92e522387b193a424fa8e340fb9a75417a496bc1af43f1a6facf5","roadmap":"AgeingClassesAndCoherentSystems","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: AgeingClassesAndCoherentSystems

This file documents the status of the AgeingClassesAndCoherentSystems roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has its systems, the reliability function and its link to lifetimes, the monotonicity results of §1.2, and now the power and product inequalities of §§1.4 and 1.5. Duality, paths and cuts, the system lifetime, the Esary–Proschan bounds and the S-shape are still missing. Layers 2 and 3 (the ageing classes and their closure under systems) have not begun.

### Named results

- **The power inequality** — For a family of working sets closed upwards, p ∈ [0, 1]^ι and 0 < α ≤ 1, h(p)^α ≤ h(p^α). This is the system-side half of IFRA closure ([`rpow_reliability_le`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/PowerProduct.html#TauCeti.Reliability.rpow_reliability_le)).
- **The product inequality** — For a family closed upwards and p, q ∈ [0, 1]^ι, h(pq) ≤ h(p) h(q). This is the system-side half of NBU closure ([`reliability_mul_le`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/PowerProduct.html#TauCeti.Reliability.reliability_mul_le)).
- **The reliability identity for lifetimes** — With independent component lifetimes and any family of working sets, the probability that the set of components alive at time t is a working set equals the reliability function at the component survival probabilities ([`measureReal_aliveSet_mem`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/AliveSet.html#TauCeti.Reliability.measureReal_aliveSet_mem)).
- **Pivotal decomposition** — h(p) = pᵢ h(1ᵢ, p) + (1 − pᵢ) h(0ᵢ, p) for every real vector p, so h is affine in each coordinate. Every inequality so far is an induction through it ([`reliability_eq_mul_update_one_add_mul_update_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/CoherentSystem.html#TauCeti.Reliability.reliability_eq_mul_update_one_add_mul_update_zero)).
- **Monotonicity of reliability** — For a family closed upwards, h is nondecreasing on the unit cube ([`reliability_mono`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/CoherentSystem.html#TauCeti.Reliability.reliability_mono)). For a coherent system it is strictly increasing in each coordinate when the others lie in (0, 1) ([`reliability_update_zero_lt_one`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/CoherentSystem.html#TauCeti.Reliability.reliability_update_zero_lt_one)).

### Notable definitions and infrastructure

- **Monotone and coherent systems** ([`IsMonotoneSystem`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/CoherentSystem.html#TauCeti.Reliability.IsMonotoneSystem), [`IsCoherent`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/CoherentSystem.html#TauCeti.Reliability.IsCoherent)) — Systems are finsets of working sets, as in the README's conventions. A coherent system on a nonempty set of components is shown to be monotone.
- **The reliability function** ([`reliability`](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/CoherentSystem.html#TauCeti.Reliability.reliability)) — A polynomial on all of ℝ^ι, bounded in [0, 1] on the unit cube. At [indicator vectors](https://taucetiproject.org/docs/TauCeti/Probability/Reliability/CoherentSystem.html#TauCeti.Reliability.reliability_indicator_one) it is the structure function of the system.
- **Enger's two-number inequality** ([`Real.rpow_mul_add_mul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Pow/Bounds.html#Real.rpow_mul_add_mul_le)) — (λa + (1 − λ)b)^α ≤ λ^α a^α + (1 − λ^α) b^α for 0 ≤ b ≤ a, λ ∈ [0, 1] and 0 ≤ α ≤ 1. This is the induction step of the power inequality, and the S-shape argument will reuse the power inequality itself.

### Roadmap coverage

Layer 1 is partial. §1.2, §1.4 and §1.5 are done. §1.1 has its theorem but not all its definitions: a search of the tree index finds no `dual`, `minimalPaths`, `minimalCuts`, `parallelSystem` or system `lifetime`. §1.3 (the Esary–Proschan bounds) and §1.6 (the S-shape) are not proved. Layer 2 is untouched: the index holds no IFR, IFRA, NBU, NBUE or DFR classes. Layer 3, the IFRA and NBU closure theorems and the parallel-exponential example, is untouched.

## The frontier

- **Duality, paths and cuts, system lifetime** — Still needed: `dual`, `minimalPaths`, `minimalCuts` and `lifetime`, with the identity h_dual(p) = 1 − h(1 − p) and the event identity t < lifetime W x ⇔ aliveSet t x ∈ W for monotone systems. The S-shape, the Esary–Proschan bounds and all of Layer 3 depend on them.
- **The S-shape (§1.6)** — The power inequality is now in place. What remains is duality, the up-set and down-set arguments, and the polynomial argument that h(p) = p cannot hold identically for a coherent system with at least two components.
- **The IFR ⇒ IFRA ⇒ NBU ⇒ NBUE chain (§§2.1, 2.2)** — Remaining: the five class definitions, the IFR characterisation by conditional survival and the three implications. They need only [`TauCeti.LogConcave`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/LogConcave.html#TauCeti.LogConcave) and Mathlib, and with the system lifetime they would unlock the IFRA and NBU closure theorems of Layer 3, whose system-side inequalities are now proved.
- **Convolution and mixtures (§§2.3, 2.4)** — The mixture theorem for DFR has no external blocker. The convolution theorem waits on StochasticOrders 3.4: the index has the [hazard-rate order](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/HazardRate.html#TauCeti.HazardRateLE) but no `HazardRateLE.conv`.
- **Esary–Proschan bounds (§1.3)** — Blocked on Harris's inequality for product measures (ImportanceSamplingAndVarianceReduction 4.1, `covariance_nonneg_of_monotone`). A search of the tree index did not find it.
