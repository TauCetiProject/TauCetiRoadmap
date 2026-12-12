<!--tauceti-status:v1 {"roadmap":"LangevinAndHamiltonianMonteCarlo","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"acceptance ratio from densities (1.2), involutive proposals with the Jacobian form (1.3), auxiliary-variable kernels (1.4)","state":"partial"},{"id":"Layer 2","remaining":"determinant-one Jacobian and symplecticity (2.2), modified energy for quadratic potentials (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"0598805af46c03904811a0920ac3fbc6a78ad597ff18f1964e4f3ff0fa6e4e8c","roadmap":"LangevinAndHamiltonianMonteCarlo","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: LangevinAndHamiltonianMonteCarlo

This file documents the status of the LangevinAndHamiltonianMonteCarlo roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations of the first two layers are in: the general Metropolis–Hastings kernel with its Markov and reversibility criteria (item 1.1), and the many-step reversibility and volume preservation of the leapfrog map (item 2.1). None of the four headline theorems is complete; the rest of Layers 1 and 2 is open, and nothing has begun on Hamiltonian flow (Layer 3), Hamiltonian Monte Carlo (Layer 4) or the Langevin algorithms (Layer 5).

### Named results

- **Reversibility of Metropolis–Hastings** — a Metropolis–Hastings kernel is reversible exactly when its accepted part is, which reduces detailed balance for the full kernel to the proposal weighted by the acceptance function ([`isReversible_metropolisHastings_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/MetropolisHastings.html#ProbabilityTheory.Kernel.isReversible_metropolisHastings_iff)).
- **The Markov criterion for Metropolis–Hastings** — the kernel is Markov exactly when its accepted part has mass at most one at every state, so in particular whenever the proposal is Markov and the acceptance weights are at most one ([`isMarkovKernel_metropolisHastings_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/MetropolisHastings.html#ProbabilityTheory.Kernel.isMarkovKernel_metropolisHastings_iff)).
- **Detailed balance on disjoint sets** — a kernel is reversible if and only if the flows between any two disjoint measurable sets agree, a general-purpose reduction for every reversibility proof to come ([`isReversible_iff_on_disjoint`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Invariance.html#ProbabilityTheory.Kernel.isReversible_iff_on_disjoint)).
- **Reversibility of the leapfrog integrator** — any number of leapfrog steps followed by the momentum flip is an involution of phase space ([`involutive_momentumFlip_comp_iterate_leapfrogStep`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Leapfrog.html#TauCeti.involutive_momentumFlip_comp_iterate_leapfrogStep)).
- **Volume preservation of the leapfrog integrator** — for a measurable drift, that same composite preserves Lebesgue measure on phase space, and more generally the square of any right-invariant, negation-invariant measure ([`measurePreserving_momentumFlip_comp_iterate_leapfrogStep`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Leapfrog.html#TauCeti.measurePreserving_momentumFlip_comp_iterate_leapfrogStep)).

### Notable definitions and infrastructure

- [`metropolisHastings`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/MetropolisHastings.html#ProbabilityTheory.Kernel.metropolisHastings) is the roadmap's `mhKernel` under another name: the accepted proposal plus the rejected mass left at the current state, on an arbitrary measurable space. Hamiltonian Monte Carlo and the Metropolis-adjusted Langevin algorithm are both meant to be built on it.
- [`leapfrogStepHomeomorph`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/Leapfrog.html#TauCeti.leapfrogStepHomeomorph) packages one leapfrog step, for a continuous drift, as a homeomorphism of phase space whose inverse is the step with the opposite step size.

### Roadmap coverage

Layer 1 is partial: item 1.1 (the kernel, its transition formula, the Markov property and the reversibility equivalence) is done, while the acceptance ratio from densities (1.2), deterministic involutive proposals with the Jacobian form (1.3) and auxiliary-variable kernels (1.4) remain. Layer 2 is partial: item 2.1 is done in the form the samplers use, with iterates, inverses, the involution property, volume preservation of the flipped iterate and the homeomorphism; the determinant-one Jacobian and symplecticity (2.2) and the modified energy for quadratic potentials (2.3) remain. Layers 3, 4 and 5 are untouched.

## The frontier

- **Acceptance ratios from densities (1.2)** — define the acceptance `min 1 (p y q y x / (p x q x y))` and prove the resulting kernel reversible for the unnormalized target; it needs only the kernel above and Tonelli's theorem.
- **Involutive and auxiliary-variable proposals (1.3, 1.4)** — the involution criterion, its Jacobian form, and reversibility of a kernel that draws and then forgets an auxiliary variable. Together with the leapfrog facts already in place, these are all that Hamiltonian Monte Carlo reversibility (4.1) waits on.
- **Jacobian and quadratic potentials (2.2, 2.3)** — determinant one and symplecticity of the leapfrog derivative, and the conserved modified energy for a symmetric linear drift; self-contained.
- **The unadjusted Langevin contraction (5.1, 5.2)** — the kernel and its one-step Wasserstein contraction by `1 − h m` under strong convexity; independent of every other layer.
- **Hamiltonian flow (Layer 3)** — energy conservation, time reversal, leapfrog error bounds and Liouville's theorem, the prerequisite for exact Hamiltonian Monte Carlo (4.2).
