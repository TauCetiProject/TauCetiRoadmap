<!--tauceti-status:v1 {"roadmap":"GibbsMeasuresAndTheIsingModel","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"prose targets only: tail functions a.s. constant for extreme measures, uniqueness of the decomposing measure","state":"done"},{"id":"Layer 2","remaining":"2.2: potentials, Hamiltonian, Gibbs kernel and the quasilocal Gibbsian specification of an absolutely summable potential","state":"partial"},{"id":"Layer 3","remaining":"oscillation bound and high-temperature corollary for potentials; uniqueness in one dimension (3.2)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"980d1aa38f37343823cd41e6bcd6ae494c2f320aa65c0e2c42117cd35acffaad","roadmap":"GibbsMeasuresAndTheIsingModel","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: GibbsMeasuresAndTheIsingModel

This file documents the status of the GibbsMeasuresAndTheIsingModel roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the general theory of extremal Gibbs measures, is done. Layers 2 and 3 are each half done: existence by compactness and Dobrushin's uniqueness theorem are proved, but the potentials that would feed them are missing. The Ising model and its phase diagram (Layers 4 and 5) have not begun.

### Named results

- **Dobrushin's uniqueness theorem**: a quasilocal specification on the full shift over countably many sites with a finite alphabet has exactly one Gibbs measure when its interdependence coefficients satisfy `sup_i ∑_j c_ij < 1` ([`existsUnique_isGibbs_of_dobrushin`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Dobrushin.html#TauCeti.Specification.existsUnique_isGibbs_of_dobrushin)).
- **The extremal decomposition**: on a finite-alphabet subshift over a countable index set, one tail-measurable kernel splits every finite Gibbs measure into extreme ones, which is the kernel form of Friedli–Velenik's Theorem 6.72 ([`exists_extremalDecomposition`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Decomposition.html#TauCeti.Specification.exists_extremalDecomposition)).
- **Extremal means tail-trivial**: a Gibbs probability measure is an extreme point of the Gibbs measures exactly when every tail event has measure 0 or 1 ([`mem_extremePoints_gibbsMeasures_iff_measure_eq_zero_or_one`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Tail.html#TauCeti.Specification.mem_extremePoints_gibbsMeasures_iff_measure_eq_zero_or_one)).
- **Existence of Gibbs measures**: every quasilocal specification on a nonempty finite-alphabet subshift over a countable index set has a Gibbs probability measure ([`exists_isGibbs_of_isQuasilocal`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Existence.html#TauCeti.Specification.exists_isGibbs_of_isQuasilocal)).
- **Uniqueness as boundary insensitivity**: a quasilocal specification has a unique Gibbs measure exactly when the finite-volume kernels converge to it on cylinder events for every boundary condition and every exhaustion ([`isGibbs_unique_iff_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Existence.html#TauCeti.Specification.isGibbs_unique_iff_tendsto)).

### Notable definitions and infrastructure

- **Dobrushin's interdependence coefficient** measures, in total variation, how far the law of the spin at `i` moves when the boundary condition changes only at `j`. It is the input that the oscillation bound and the high-temperature corollary for potentials will estimate ([`dobrushinCoeff`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Dobrushin.html#TauCeti.dobrushinCoeff)).
- **Site oscillation** `δ_j(h)` measures how much a function changes when only the spin at `j` changes. The contraction argument behind Dobrushin's theorem is phrased in terms of it ([`siteOscillation`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Dobrushin.html#TauCeti.siteOscillation)).
- **Subshifts are standard Borel**. This provides the regular conditional law given the tail σ-algebra, which both the almost-sure limits and the extremal decomposition are built from ([`instStandardBorelSpace`](https://taucetiproject.org/docs/TauCeti/Dynamics/SymbolicDynamics/Subshift/StandardBorel.html#TauCeti.Subshift.instStandardBorelSpace)).

### Roadmap coverage

**Layer 1 is done.** Every named target is proved:
- Gibbs densities are tail-measurable.
- The tail determines a Gibbs measure.
- Extremality is equivalent both to tail triviality and to short-range correlations.
- Distinct extreme measures are singular.
- Extreme measures are almost-sure limits of the finite-volume kernels.
- The extremal decomposition holds.

Extremality is phrased through the extreme points of the set of Gibbs measures rather than a separate `IsExtremalGibbs` predicate. The prose-only targets are not established: almost-sure constancy of tail functions, and uniqueness of the decomposing measure.

**Layer 2 is partial.** Section 2.1 is done, including the fact that weak limit points of finite-volume Gibbs measures are Gibbs. Nothing from 2.2 has landed: no potentials, Hamiltonians, Gibbs kernels or the Gibbsian specification.

**Layer 3 is partial.** Dobrushin's coefficient and his uniqueness theorem are proved. The oscillation bound for a potential, the high-temperature corollary and both one-dimensional theorems (3.2) are not.

**Layers 4 and 5 are untouched.**

## The frontier

- **Potentials and their specifications (2.2)**: define potentials, absolute summability, the Hamiltonian, the partition function and the Gibbs kernel. Then prove that an absolutely summable potential gives a quasilocal specification. Nearly everything else that remains depends on this.
- **Dobrushin's criterion for potentials (3.1)**: bound the coefficient by the oscillation of the potential (`c_ij ≤ ½ ∑_{B ∋ i,j} δ(Φ_B)`) and derive uniqueness at high temperature. The abstract theorem is in place, so this needs only 2.2.
- **Uniqueness in one dimension (3.2)**: prove uniqueness under a bounded boundary interaction, then for finite-range potentials. The Layer 1 inputs it uses (singularity of distinct extreme measures and almost-sure limits) are now proved. It still needs 2.2.
- **Ising monotonicity (4.1)**: define the Ising potential and kernels, then prove FKG and monotonicity in the boundary condition and in the volume. The route goes through Mathlib's `fkg` and `holley` once 2.2 supplies the kernels.
- **Remaining prose targets of Layers 1–2**: almost-sure constancy of tail-measurable functions for extreme measures, uniqueness of the decomposing measure, and the description of the Gibbs measures as the closed convex hull of the limits of the finite-volume kernels.
