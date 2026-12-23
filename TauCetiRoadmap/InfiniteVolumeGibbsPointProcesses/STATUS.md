<!--tauceti-status:v1 {"roadmap":"InfiniteVolumeGibbsPointProcesses","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3","ts":"2026-12-17T14:40:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"lawIntensity; cubeEntropy and specificEntropy, compactness under cube-entropy bounds, continuity of mean counts, existence and compact level sets of specific entropy","state":"partial"},{"id":"Layer 2","remaining":"ergodic theorems for counts over cubes and convex windows, the ergodic limit, Palm sums","state":"untouched"},{"id":"Layer 3","remaining":"infLocalEnergy and locality of the DLR weight (3.1); IsInfiniteGibbs, existence, the GNZ equation, hard-core intensity, J-function (3.2-3.5)","state":"partial"},{"id":"Layer 4","remaining":"zero-one law, scaling z_d/(2r)^d, branching lower bound, comparison with bond percolation for d \u003e= 2","state":"partial"},{"id":"Layer 5","remaining":"Poisson domination, uniqueness by disagreement percolation, Widom-Rowlinson uniqueness at low activity and phase transition","state":"partial"},{"id":"Layer 6","remaining":"Takacs-Fiksel contrast and its ergodic limit, consistency of both estimators","state":"untouched"}],"readme_sha":"c17fd481353159ab7a988b55e073c77a7010c1f821281305541316b50e79465c","roadmap":"InfiniteVolumeGibbsPointProcesses","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3"}-->
# Status: InfiniteVolumeGibbsPointProcesses

This file documents the status of the InfiniteVolumeGibbsPointProcesses roadmap up until `56ba3b7` (2026-12-17T14:40:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the summary's headline theorems has landed. Four layers have their opening material: the configuration vocabulary and local convergence of Layer 1, the finite-configuration energies of Layer 3, the Boolean-model threshold with its value `z₁ = ∞` on the line in Layer 4, and the Widom–Rowlinson energy in Layer 5. Layers 2 and 6 have not begun.

### Named results

- **The percolation threshold on the line** — the Poisson Boolean model on `ℝ` does not percolate at any intensity or radius, so `z₁ = ∞`. This is the first of Layer 4's bounds on the threshold ([`criticalIntensity_one`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Line.html#TauCeti.criticalIntensity_one)).
- **Empty sets in a Poisson process** — for a Poisson random measure and disjoint sets whose intensities are bounded by some `a < ∞`, almost surely one of the sets receives no point. This is the probabilistic input to the line result ([`IsPoissonRandomMeasure.ae_exists_eq_zero`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Laplace.html#TauCeti.Probability.IsPoissonRandomMeasure.ae_exists_eq_zero)).
- **The Widom–Rowlinson local energy** — adding a point `ξ` costs the volume `|B(ξ, R) \ ⋃_{η ∈ x} B(η, R)|` that its ball adds to the union. So the energy is nonnegative and has [range `2R`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/WidomRowlinson.html#TauCeti.Probability.isFiniteRange_widomRowlinsonEnergy) ([`localEnergy_widomRowlinsonEnergy`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/WidomRowlinson.html#TauCeti.Probability.localEnergy_widomRowlinsonEnergy)).
- **The Papangelou intensity is a Boltzmann factor** — at a configuration of finite energy, the Papangelou intensity of the Gibbs weight is `e^{−β h}` for the local energy `h`. This links the finite-volume theory to Layer 3's local energies ([`papangelou_boltzmann`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalEnergy.html#TauCeti.Probability.papangelou_boltzmann)).

### Notable definitions and infrastructure

- **The topology of local convergence** — [`lawLocalConvergence`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalConvergence.html#TauCeti.lawLocalConvergence) is the coarsest topology on laws of point processes that makes `P ↦ ∫ F dP` continuous for every [bounded local `F`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalConvergence.html#TauCeti.IsLocalBounded). The probability measures form a closed set in it. The existence theorem of §3.3 will take its cluster points in this topology.
- **Local energy and finite range** — [`localEnergy`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalEnergy.html#TauCeti.Probability.localEnergy) is the cost `H(x ∪ {ξ}) − H(x)` of adding a point. [`IsFiniteRange`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalEnergy.html#TauCeti.Probability.IsFiniteRange) asks for locality only at configurations of finite energy, so hard cores qualify. The DLR weight, the GNZ equation and the estimators are all phrased in terms of local energies.
- **Configurations in a window** — [`localConfig`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Decomposition/Atomic.html#MeasureTheory.Measure.localConfig) is the finite set of atoms of a measure in a set. It is [measurable](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/PointMeasure.html#TauCeti.PointMeasure.measurable_localConfig) as a map from point measures, which removes the stated blocker for `infLocalEnergy`.

### Roadmap coverage

**Layer 1 is partial.** In §1.1, `localConfig` and its measurability are in the tree, though they are defined outside this roadmap's directories, and the cube `[-n, n]^d` has landed with its volume. Only `lawIntensity` is missing. §1.2, bounded local functions and the topology of local convergence, is done. §1.3 is untouched: cube entropies, specific entropy and the compactness and continuity theorems.

**Layer 3 is partial** and confined to §3.1. The finite-configuration definitions are done, but `infLocalEnergy` and the theorem that the DLR weight is local are not. §§3.2–3.5 have not begun.

**Layer 4 is partial.** In §4.1, percolation, the thresholds and measurability are done, but the zero-one law and the scaling law are not. In §4.2, `z₁ = ∞` is done, but the branching bound and the comparison with bond percolation are not.

**Layer 5 is partial.** The Widom–Rowlinson properties are proved as separate theorems, with the Gibbs weight given as `(e^β)^{−|⋃ B|}`. I found no area-interaction density from FiniteGibbsPointProcesses in the index to identify it with. Poisson domination, uniqueness and the phase transition remain.

**Layers 2 and 6 are untouched.** A search for ergodic count limits, Palm sums and Takacs–Fiksel or pseudolikelihood consistency found nothing.

## The frontier

- **The rest of §3.1** — `localConfig` is now available, so `infLocalEnergy` can be defined. The locality of the DLR weight, `dlrWeight_filter_cthickening`, needs FiniteGibbsPointProcesses' `dlrWeight`, which does not appear in the tree index.
- **Boolean percolation zero-one law and scaling** — prove that percolation has probability `0` or `1` and that the threshold for radius `r` is `z_d / (2r)^d`. The first needs ergodicity of the stationary Poisson process (SpatialPointProcessFoundations §7.4). The second needs the Poisson mapping theorem.
- **Bounds on `z_d`** — prove the branching bound `1 / |B(0, 1)| ≤ z_d` from the multivariate Mecke formula, and the upper bound for `d ≥ 2` via Peierls's argument from BernoulliPercolation §6.3.
- **Cube entropies and compactness** — define `cubeEntropy`, `specificEntropy` and `lawIntensity`, then prove compactness under entropy bounds for the topology of local convergence. This drives existence in §3.3.
- **Ergodic theorem for counts** — Layer 2 needs only its suppliers. Its main input is the pointwise ergodic theorem for tempered Følner averages (GeometryOfNumbersAndQuadraticArithmetic §4.2).
