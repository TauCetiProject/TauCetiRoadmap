<!--tauceti-status:v1 {"roadmap":"LangevinAndHamiltonianMonteCarlo","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the acceptance ratio from densities against a reference measure and its reversibility (1.2)","state":"partial"},{"id":"Layer 2","remaining":"determinant-one Jacobian and symplecticity of the leapfrog map (2.2), modified energy for quadratic potentials (2.3)","state":"partial"},{"id":"Layer 3","remaining":"Hamilton's equations: energy conservation, time reversal, leapfrog error bounds, Liouville's theorem","state":"untouched"},{"id":"Layer 4","remaining":"exact-flow Hamiltonian Monte Carlo and its reversibility (4.2), which needs Layer 3","state":"partial"},{"id":"Layer 5","remaining":"Gaussian density of the kernel (5.1), existence, uniqueness and moments of the invariant law (5.3), MALA (5.5)","state":"partial"}],"readme_sha":"0598805af46c03904811a0920ac3fbc6a78ad597ff18f1964e4f3ff0fa6e4e8c","roadmap":"LangevinAndHamiltonianMonteCarlo","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: LangevinAndHamiltonianMonteCarlo

This file documents the status of the LangevinAndHamiltonianMonteCarlo roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Leapfrog Hamiltonian Monte Carlo is now done: it is proved reversible for every measurable potential and drift. The unadjusted Langevin algorithm has its Wasserstein contraction and its convergence bound. Still open are the acceptance ratio from densities, the leapfrog Jacobian and quadratic-potential facts, the invariant law of the Langevin algorithm, and the Metropolis-adjusted Langevin algorithm. Nothing has begun on Hamilton's equations (Layer 3), and exact-flow Hamiltonian Monte Carlo waits on them.

### Named results

- **Reversibility of Hamiltonian Monte Carlo** — this holds for every measurable potential `U` and drift `g`, every step size and every number of leapfrog steps. The kernel satisfies detailed balance with respect to the measure with density `exp(−U)`, which need not be normalized and need not have `g = ∇U` ([`isReversible_hmcKernel`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/HamiltonianMonteCarlo.html#TauCeti.isReversible_hmcKernel)).
- **Involutive Metropolis–Hastings** — with a measurable involution as deterministic proposal, the kernel is reversible exactly when the target weighted by the acceptance probability is invariant under the involution ([`isReversible_deterministicMetropolisHastings_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/MetropolisHastings.html#ProbabilityTheory.Kernel.isReversible_deterministicMetropolisHastings_iff)). There is also a Jacobian-factor form, and for differentiable involutions against Haar measure the factor is `|det f′|` ([`isReversible_deterministicMetropolisHastings_of_differentiable`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/MetropolisHastings/Jacobian.html#ProbabilityTheory.Kernel.isReversible_deterministicMetropolisHastings_of_differentiable)).
- **Reversibility of Metropolis–Hastings** — a Metropolis–Hastings kernel is reversible exactly when its accepted part is ([`isReversible_metropolisHastings_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/MetropolisHastings.html#ProbabilityTheory.Kernel.isReversible_metropolisHastings_iff)).
- **Wasserstein contraction of the unadjusted Langevin algorithm** — suppose `U` is `m`-strongly convex with `L`-Lipschitz gradient, `0 ≤ h` and `h(m + L) ≤ 2`. Then one step multiplies the Wasserstein distance between any two probability measures by at most `1 − hm` ([`wassersteinEDist_ulaKernel_le`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/UnadjustedLangevin.html#TauCeti.wassersteinEDist_ulaKernel_le)).
- **Convergence up to the one-step defect** — after `k` steps, the distance to any probability measure `ν` is at most the contracted initial distance plus the one-step defect of `ν` divided by `hm` ([`wassersteinEDist_ulaKernel_pow_le`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/UnadjustedLangevin.html#TauCeti.wassersteinEDist_ulaKernel_pow_le)).

### Notable definitions and infrastructure

- [`metropolisHastings`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/MetropolisHastings.html#ProbabilityTheory.Kernel.metropolisHastings) is the roadmap's `mhKernel`, on an arbitrary measurable space. Its deterministic-proposal specialisation [`deterministicMetropolisHastings`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/MetropolisHastings.html#ProbabilityTheory.Kernel.deterministicMetropolisHastings) is the roadmap's `involutiveKernel`.
- [`auxiliaryVariable`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/AuxiliaryVariable.html#ProbabilityTheory.Kernel.auxiliaryVariable) is the roadmap's `auxKernel`: it draws an auxiliary variable, moves, and forgets the variable. Reversibility on the product space passes down to the first factor, and this is how Hamiltonian Monte Carlo reduces to phase space.
- Any number of leapfrog steps followed by the momentum flip is an [involution](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Leapfrog.html#TauCeti.involutive_momentumFlip_comp_iterate_leapfrogStep) that [preserves Lebesgue measure](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Leapfrog.html#TauCeti.measurePreserving_momentumFlip_comp_iterate_leapfrogStep). These are exactly the facts the Hamiltonian Monte Carlo proposal needs.

### Roadmap coverage

- **Layer 1** is done except for item 1.2: the acceptance ratio `min 1 (p y q y x / (p x q x y))` built from densities, and its reversibility.
- **Layer 2** has item 2.1 done. The determinant-one Jacobian and symplecticity (2.2) and the modified energy for quadratic potentials (2.3) remain.
- **Layer 3** is untouched. Only the separable Hamiltonian `H` itself is defined; there is no Hamiltonian vector field, energy conservation, time reversal, error bound or Liouville theorem.
- **Layer 4** has item 4.1 done: the Markov property, reversibility and invariance, with passage to scalar multiples of the target. Exact Hamiltonian Monte Carlo (4.2) remains.
- **Layer 5** has item 5.2 and the main bound of 5.4 done.
  - Item 5.1 is done except for the Gaussian density of the kernel for `h > 0`.
  - The two consequences in 5.4 are proved for an invariant law taken as a hypothesis, because 5.3 is open: the existence and uniqueness of the invariant law and its second-moment bound.
  - The Metropolis-adjusted Langevin algorithm (5.5) has not started.

## The frontier

- **The invariant law of the Langevin algorithm (5.3)** — prove that there is exactly one invariant probability measure, that it has the moment identity, and that its second moment is at most `d(m + L)/(mL)`. The pieces exist: the Wasserstein space is [complete](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Wasserstein/Complete.html#TauCeti.WassersteinSpace.instCompleteSpace), and a [Lipschitz kernel acts Lipschitzly on it](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/Wasserstein/Kernel/Space.html#TauCeti.WassersteinSpace.lipschitzWith_comp). This would make the two 5.4 consequences unconditional.
- **Acceptance ratios from densities (1.2)** — the last missing piece of Layer 1. It needs only the general kernel and Tonelli's theorem.
- **The Metropolis-adjusted Langevin algorithm (5.5)** — this needs 1.2 and the Gaussian density of the Langevin kernel (the missing part of 5.1). It also needs the identity with one-step Hamiltonian Monte Carlo, which can now be stated because both kernels exist.
- **Jacobian and quadratic potentials (2.2, 2.3)** — the leapfrog derivative has determinant one and is symplectic, and a symmetric linear drift conserves the modified energy. These are self-contained.
- **Hamilton's equations and Liouville's theorem (Layer 3)** — energy conservation, time reversal, explicit leapfrog error bounds and volume preservation of the flow. These are the prerequisite for exact Hamiltonian Monte Carlo (4.2).
