<!--tauceti-status:v1 {"roadmap":"InfiniteVolumeGibbsPointProcesses","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"lawIntensity; cubeEntropy and specificEntropy, compactness under cube-entropy bounds, continuity of mean counts, existence and compact level sets of specific entropy","state":"partial"},{"id":"Layer 2","remaining":"ergodic theorems for counts over cubes and convex windows, the ergodic limit, Palm sums","state":"untouched"},{"id":"Layer 3","remaining":"infLocalEnergy (3.1); IsInfiniteGibbs and simplicity, existence, the GNZ equation, hard-core intensity, J-function (3.2-3.5)","state":"partial"},{"id":"Layer 4","remaining":"zero-one law, scaling z_d/(2r)^d, branching lower bound, comparison with bond percolation for d \u003e= 2","state":"partial"},{"id":"Layer 5","remaining":"identification with the area-interaction density, Poisson domination, uniqueness by disagreement percolation, Widom-Rowlinson phase transition","state":"partial"},{"id":"Layer 6","remaining":"Takacs-Fiksel contrast and its ergodic limit, consistency of both estimators","state":"untouched"}],"readme_sha":"c17fd481353159ab7a988b55e073c77a7010c1f821281305541316b50e79465c","roadmap":"InfiniteVolumeGibbsPointProcesses","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: InfiniteVolumeGibbsPointProcesses

This file documents the status of the InfiniteVolumeGibbsPointProcesses roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the summary's headline theorems has landed. Four layers have their opening material. Layer 1 has the configuration vocabulary and local convergence, and Layer 3 has §3.1 except `infLocalEnergy`. Layer 4 has the Boolean-model threshold with `z₁ = ∞` on the line, and Layer 5 has the Widom–Rowlinson energy. Layers 2 and 6 have not begun.

### Named results

- **The DLR weight is local** — for a hereditary energy of finite range `R` and an outer configuration of finite energy outside `Δ`, the weight of an inner configuration depends on the outside only through its points in the closed `R`-thickening of `Δ`. This is the main theorem of §3.1 ([`dlrWeight_filter_cthickening`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/DLR.html#TauCeti.Probability.dlrWeight_filter_cthickening)).
- **The percolation threshold on the line** — the Poisson Boolean model on `ℝ` does not percolate at any intensity or radius, so `z₁ = ∞` ([`criticalIntensity_one`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/Line.html#TauCeti.criticalIntensity_one)).
- **Empty sets in a Poisson process** — for a Poisson random measure and disjoint sets whose intensities are bounded by some `a < ∞`, almost surely one of the sets receives no point. This is the probabilistic input to the line result ([`IsPoissonRandomMeasure.ae_exists_eq_zero`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Laplace.html#TauCeti.Probability.IsPoissonRandomMeasure.ae_exists_eq_zero)).
- **The Widom–Rowlinson local energy** — adding a point `ξ` costs the volume `|B(ξ, R) \ ⋃_{η ∈ x} B(η, R)|` that its ball adds to the union. So the energy is nonnegative and has [range `2R`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/WidomRowlinson.html#TauCeti.Probability.isFiniteRange_widomRowlinsonEnergy) ([`localEnergy_widomRowlinsonEnergy`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/WidomRowlinson.html#TauCeti.Probability.localEnergy_widomRowlinsonEnergy)).
- **The Papangelou intensity is a Boltzmann factor** — at a configuration of finite energy, the Papangelou intensity of the Gibbs weight is `e^{−β h}` for the local energy `h` ([`papangelou_boltzmann`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalEnergy.html#TauCeti.Probability.papangelou_boltzmann)).

### Notable definitions and infrastructure

- **The topology of local convergence** — [`lawLocalConvergence`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalConvergence.html#TauCeti.lawLocalConvergence) is the coarsest topology on laws of point processes that makes `P ↦ ∫ F dP` continuous for every bounded local `F`. The existence theorem of §3.3 will take its cluster points in this topology.
- **Local energy and finite range** — [`localEnergy`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalEnergy.html#TauCeti.Probability.localEnergy) is the cost `H(x ∪ {ξ}) − H(x)` of adding a point. [`IsFiniteRange`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalEnergy.html#TauCeti.Probability.IsFiniteRange) asks for locality only at configurations of finite energy, so hard cores qualify.
- **The DLR weight** — [`dlrWeight`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/DLR.html#TauCeti.Probability.dlrWeight) is `z^{n(y)} e^{−β (H(y ∪ x_{Δᶜ}) − H(x_{Δᶜ}))}`, the conditional density that the DLR equations of §3.2 will be written with.

### Roadmap coverage

**Layer 1 is partial.** In §1.1, `localConfig` and its [measurability](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/PointMeasure.html#TauCeti.PointMeasure.measurable_localConfig) are in the tree, and so is the cube `[-n, n]^d` with its volume. Only `lawIntensity` is missing. §1.2 is done. §1.3 is untouched: cube entropies, specific entropy and their compactness and continuity theorems.

**Layer 3 is partial.** §3.1 is done except `infLocalEnergy`. §§3.2–3.5 have not begun. I searched the index and found no `IsInfiniteGibbs`, stationarised Gibbs measures, infinite-volume GNZ equation, hard-core intensity or J-function.

**Layer 4 is partial.** Percolation, the thresholds, measurability and `z₁ = ∞` are done. The zero-one law, the scaling `z_d / (2r)^d`, the branching lower bound and the comparison with bond percolation are not.

**Layer 5 is partial.** The Widom–Rowlinson properties are separate theorems. The Gibbs weight is given as [`(e^β)^{−|⋃ B|}`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/WidomRowlinson.html#TauCeti.Probability.gibbsWeight_widomRowlinsonEnergy). An [area-interaction density](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Finite/AreaInteraction.html#TauCeti.Probability.areaInteractionDensity) is now in the tree, but no theorem identifies the two. Poisson domination, uniqueness and the phase transition remain.

**Layers 2 and 6 are untouched.** I searched for ergodic count limits, Palm sums and the Takacs–Fiksel and pseudolikelihood consistency theorems and found nothing.

## The frontier

- **`infLocalEnergy`** — define the local energy of a point added to an infinite configuration as `localEnergy H (localConfig μ (B(ξ, R))) ξ`. With `localConfig` measurable, nothing blocks it, and it closes §3.1.
- **Infinite-volume Gibbs measures and simplicity** — `dlrWeight` and its locality are now available, so `IsInfiniteGibbs` (§3.2) can be stated. `ae_isSimple_of_isInfiniteGibbs` follows from the DLR equation applied to multiple points.
- **Boolean percolation zero-one law and scaling** — prove that percolation has probability `0` or `1`, and that the threshold for radius `r` is `z_d / (2r)^d`. The first needs ergodicity of the stationary Poisson process (SpatialPointProcessFoundations §7.4), and the second the Poisson mapping theorem.
- **Bounds on `z_d`** — prove the branching bound `1 / |B(0, 1)| ≤ z_d` from the multivariate Mecke formula, and the upper bound for `d ≥ 2` via Peierls's argument from BernoulliPercolation §6.3.
- **Cube entropies and compactness** — define `cubeEntropy`, `specificEntropy` and `lawIntensity`, then prove compactness under cube-entropy bounds. This drives existence in §3.3.
